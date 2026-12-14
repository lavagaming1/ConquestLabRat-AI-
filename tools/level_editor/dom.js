// Small helpers for building the page.

/** h('div', { class: 'box', onclick: fn }, 'text', otherElement) -> a new element.  Attributes: class, text, style (object), dataset (object),
 *  on<event> (function), everything else is set as a property (value, disabled, checked ...) or as an attribute. */
export function h(tag, attrs = {}, ...children) {
  const el = document.createElement(tag);
  for (const [key, value] of Object.entries(attrs || {})) {
    if (value === undefined || value === null || (value === false && key !== 'checked' && key !== 'disabled')) continue;
    if (key === 'class') el.className = value;
    else if (key === 'text') el.textContent = value;
    else if (key === 'style') Object.assign(el.style, value);
    else if (key === 'dataset') Object.assign(el.dataset, value);
    else if (key.startsWith('on') && typeof value === 'function') el.addEventListener(key.slice(2), value);
    else if (key in el) el[key] = value;
    else el.setAttribute(key, value);
  }
  for (const child of children.flat()) {
    if (child === null || child === undefined || child === false) continue;
    el.append(child.nodeType ? child : document.createTextNode(String(child)));
  }
  return el;
}

export function clear(el) {
  while (el.firstChild) el.removeChild(el.firstChild);
  return el;
}

/** a canvas of a given size, with crisp (not blurred) pixels when it is shown bigger */
export function canvas(w, h2, className = '') {
  const c = document.createElement('canvas');
  c.width = w;
  c.height = h2;
  if (className) c.className = className;
  return c;
}

/** draws RGBA pixels (Uint8ClampedArray) into a new canvas */
export function canvasFromRgba(rgba, w, h2) {
  const c = canvas(w, h2);
  c.getContext('2d').putImageData(new ImageData(rgba, w, h2), 0, 0);
  return c;
}

export function pixelContext(c) {
  const ctx = c.getContext('2d');
  ctx.imageSmoothingEnabled = false;
  return ctx;
}

// ---- little form controls ---------------------------------------------------------------------------------------------------------
export function button(label, onclick, attrs = {}) {
  return h('button', { type: 'button', onclick, ...attrs }, label);
}

export function checkbox(label, checked, onChange, title = '') {
  const input = h('input', { type: 'checkbox', checked, title });
  input.addEventListener('change', () => onChange(input.checked));
  const el = h('label', { class: 'inline', title }, input, label);
  el.input = input;
  return el;
}

/** A row of buttons of which one is pressed: options = [[value, label, title?]] */
export function segmented(options, current, onPick) {
  const el = h('span', { class: 'segs', role: 'group' });
  for (const [value, label, title] of options) {
    el.append(h('button', { type: 'button', class: 'seg', 'aria-pressed': String(value === current), title: title || '', onclick: () => onPick(value) }, label));
  }
  return el;
}

export function select(options, current, onChange, attrs = {}) {
  const el = h('select', attrs);
  for (const [value, label] of options) el.append(h('option', { value: String(value), selected: String(value) === String(current) }, label));
  el.addEventListener('change', () => onChange(el.value));
  return el;
}

/** sets an input's value without disturbing someone who is typing in it */
export function setValue(input, value) {
  if (document.activeElement !== input && input.value !== String(value)) input.value = String(value);
}

// ---- pictures from files ----------------------------------------------------------------------------------------------------------
/** a picture file (PNG, GIF, BMP, JPEG ...) -> { width, height, data: RGBA } with the colours exactly as stored */
export async function decodeImage(blob) {
  let bitmap;
  try {
    bitmap = await createImageBitmap(blob, { colorSpaceConversion: 'none', premultiplyAlpha: 'none' });
  } catch (err) {
    bitmap = await createImageBitmap(blob);
  }
  const c = canvas(bitmap.width, bitmap.height);
  const ctx = c.getContext('2d', { willReadFrequently: true });
  ctx.drawImage(bitmap, 0, 0);
  bitmap.close();
  const data = ctx.getImageData(0, 0, c.width, c.height);
  return { width: data.width, height: data.height, data: data.data };
}

/** lets the person download a canvas as a PNG file */
export function downloadCanvas(c, fileName) {
  c.toBlob((blob) => {
    const a = document.createElement('a');
    a.href = URL.createObjectURL(blob);
    a.download = fileName;
    document.body.append(a);
    a.click();
    a.remove();
    setTimeout(() => URL.revokeObjectURL(a.href), 4000);
  }, 'image/png');
}

/** a small checkerboard fill (for see-through pixels) */
export function checkerFill(ctx, x, y, w, size = 8) {
  for (let yy = 0; yy < w; yy += size) for (let xx = 0; xx < w; xx += size) {
    ctx.fillStyle = ((xx + yy) / size) % 2 ? '#2a313b' : '#343c48';
    ctx.fillRect(x + xx, y + yy, size, size);
  }
}
