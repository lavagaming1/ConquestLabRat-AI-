// Choosing several cells of a chunk (the "Select" tool of the Chunks screen).  Cells are numbered 0-63 row by row (x = number & 7, y = number >> 3).
// Only the choosing is in here - which cells a drag covers and how a new rectangle joins what was chosen before; what is done to the chosen cells
// (solidity, collision shapes, filling) is in ops.js.  Pure functions, so the Node tests can run them.

/** the cells of the rectangle between two cells (any two opposite corners): a Set of numbers 0-63 */
export function rectCells(a, b) {
  const x0 = Math.min(a & 7, b & 7), x1 = Math.max(a & 7, b & 7), y0 = Math.min(a >> 3, b >> 3), y1 = Math.max(a >> 3, b >> 3);
  const out = new Set();
  for (let y = y0; y <= y1; y++) for (let x = x0; x <= x1; x++) out.add(y * 8 + x);
  return out;
}

/** a rectangle joined to the cells chosen before: 'replace' = only the rectangle, 'add' = both, 'toggle' = the cells that are in just one of the two */
export function combineSelection(before, rect, mode) {
  if (mode === 'add') return new Set([...before, ...rect]);
  if (mode === 'toggle') {
    const out = new Set(before);
    for (const i of rect) if (!out.delete(i)) out.add(i);
    return out;
  }
  return new Set(rect);
}

/** what a drag does, from the keys held: Ctrl (or Cmd) toggles, Shift adds, nothing replaces */
export const selectionMode = (e) => (e.ctrlKey || e.metaKey ? 'toggle' : e.shiftKey ? 'add' : 'replace');

export const allCells = () => new Set(Array.from({ length: 64 }, (_, i) => i));

/** a Set of cells as a sorted list of numbers */
export const cellList = (set) => [...set].sort((a, b) => a - b);
