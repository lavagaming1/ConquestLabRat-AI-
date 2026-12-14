// Little form controls used by several views.
import { h } from './dom.js';

/** A labelled whole-number box.  onInput(value) runs on every valid change.  The element has `.input` for setting the value later. */
export function numberField(label, value, onInput, { min = 0, max = 99999, title = '', width = 0, name = '' } = {}) {
  const input = h('input', { type: 'number', value: String(value), min, max, step: 1, title, name });
  if (width) input.style.width = width + 'px';
  input.addEventListener('input', () => {
    const v = parseInt(input.value, 10);
    if (Number.isFinite(v)) onInput(Math.max(min, Math.min(max, v)));
  });
  const el = h('label', { class: 'inline', title }, label, input);
  el.input = input;
  return el;
}

export function checkField(label, checked, onChange, title = '') {
  const input = h('input', { type: 'checkbox', checked, title });
  input.addEventListener('change', () => onChange(input.checked));
  const el = h('label', { class: 'inline', title }, input, label);
  el.input = input;
  return el;
}

/** A row of buttons of which one is pressed: options = [[value, label, title?]] */
export function segmented(options, current, onPick) {
  const el = h('span', { class: 'row tight', style: { gap: '0' }, role: 'group' });
  for (const [value, label, title] of options) {
    el.append(h('button', { type: 'button', class: 'seg', 'aria-pressed': String(value === current), title: title || '', onclick: () => onPick(value) }, label));
  }
  return el;
}

/** sets an input's value without disturbing someone who is typing in it */
export function setValue(input, value) {
  if (document.activeElement !== input && input.value !== String(value)) input.value = String(value);
}

export const hex = (rgb) => '#' + rgb.map((v) => v.toString(16).padStart(2, '0')).join('');
export const fromHex = (text) => [1, 3, 5].map((i) => parseInt(text.slice(i, i + 2), 16));
