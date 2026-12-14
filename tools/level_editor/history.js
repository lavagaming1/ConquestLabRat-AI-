// Undo / redo.  An edit is a "transaction": everything it changes is written through it, so it can be taken back exactly.
//
//     const tx = history.begin('Draw pixels');
//     tx.set(tiles, 'px', 5 * 64 + 3, 7);          // tiles.px[323] = 7  (remembers the old value)
//     tx.replace(tiles, 'px', biggerArray);          // swaps a whole array (a tile was added)
//     tx.commit();                                   // now it is one step in the undo list
//
// What changed is reported to the listeners as `touched`: a Map of resource -> Set of the tile / block / chunk numbers that
// changed (or the word 'all' when a whole array was swapped), so the pictures that depend on them can be redrawn.
import { UNIT } from './model.js';

/** A request the editor refuses (the message is shown to the person). */
export class EditError extends Error {}

class Transaction {
  constructor(history, label) {
    this.history = history;
    this.label = label;
    this.log = [];                      // [resource, field, index (-1: the whole field), old value, new value]
    this.finished = false;
  }

  set(res, field, index, value) {
    const arr = res[field];
    const old = arr[index];
    if (old === value) return;
    arr[index] = value;
    if (arr[index] !== old) this.log.push([res, field, index, old, arr[index]]);
  }

  replace(res, field, value) {
    const old = res[field];
    if (old === value) return;
    res[field] = value;
    this.log.push([res, field, -1, old, value]);
  }

  /** keep the edit as one undo step (does nothing when it changed nothing) */
  commit() {
    if (this.finished) return false;
    this.finished = true;
    this.history.open = null;
    if (!this.log.length) return false;
    this.history.past.push(this);
    if (this.history.past.length > this.history.limit) this.history.past.shift();
    this.history.future.length = 0;
    this.history.notify(this, 'edit');
    return true;
  }

  /** throw the edit away, as if it never happened */
  cancel() {
    if (this.finished) return;
    this.finished = true;
    this.history.open = null;
    for (let k = this.log.length - 1; k >= 0; k--) apply(this.log[k], 3);
    this.log.length = 0;
  }
}

function apply(entry, which) {            // which: 3 = put back the old value, 4 = put the new one
  const [res, field, index] = entry;
  if (index < 0) res[field] = entry[which];
  else res[field][index] = entry[which];
}

export class History {
  constructor(limit = 300) {
    this.limit = limit;
    this.past = [];
    this.future = [];
    this.open = null;
    this.listeners = new Set();
  }

  onChange(fn) { this.listeners.add(fn); return () => this.listeners.delete(fn); }

  begin(label) {
    if (this.open) this.open.commit();
    this.open = new Transaction(this, label);
    return this.open;
  }

  /** run `fn(tx)` as one edit: committed when it returns, taken back when it throws */
  run(label, fn) {
    const tx = this.begin(label);
    try {
      const result = fn(tx);
      tx.commit();
      return result;
    } catch (err) {
      tx.cancel();
      throw err;
    }
  }

  get canUndo() { return this.past.length > 0; }
  get canRedo() { return this.future.length > 0; }
  get undoLabel() { return this.past.length ? this.past[this.past.length - 1].label : ''; }
  get redoLabel() { return this.future.length ? this.future[this.future.length - 1].label : ''; }

  undo() {
    if (this.open) this.open.commit();
    const tx = this.past.pop();
    if (!tx) return false;
    for (let k = tx.log.length - 1; k >= 0; k--) apply(tx.log[k], 3);
    this.future.push(tx);
    this.notify(tx, 'undo');
    return true;
  }

  redo() {
    if (this.open) this.open.commit();
    const tx = this.future.pop();
    if (!tx) return false;
    for (const entry of tx.log) apply(entry, 4);
    this.past.push(tx);
    this.notify(tx, 'redo');
    return true;
  }

  clear() {
    this.past.length = 0;
    this.future.length = 0;
  }

  notify(tx, how) {
    const touched = touchedBy(tx.log);
    for (const fn of this.listeners) fn({ touched, label: tx.label, how });
  }
}

/** Map(resource -> Set of tile / block / chunk numbers, or 'all') for a list of log entries */
export function touchedBy(log) {
  const touched = new Map();
  for (const [res, , index] of log) {
    if (touched.get(res) === 'all') continue;
    if (index < 0) { touched.set(res, 'all'); continue; }
    let set = touched.get(res);
    if (!set) touched.set(res, (set = new Set()));
    set.add(Math.floor(index / (UNIT[res.kind] || 1)));
  }
  return touched;
}
