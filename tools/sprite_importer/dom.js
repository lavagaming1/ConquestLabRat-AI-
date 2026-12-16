// Small helpers for building the page and for moving pictures between plain pixel data and canvases / PNG files.
import { newPicture } from './pixels.js';

/** h('div', { class: 'box', onclick: fn }, 'text', otherElement) -> a new element.  Attributes: class, text, html (trusted strings only),
 *  style (object), dataset (object), on<event> (function), everything else is set as a property (value, disabled, checked ...) or attribute. */
export function h(tag, attrs = {}, ...children) {
  const el = document.createElement(tag);
  for (const [key, value] of Object.entries(attrs || {})) {
    if (value === undefined || value === null || value === false && key !== 'checked' && key !== 'disabled') continue;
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

export const svg = (tag, attrs = {}) => {
  const el = document.createElementNS('http://www.w3.org/2000/svg', tag);
  for (const [k, v] of Object.entries(attrs)) el.setAttribute(k, v);
  return el;
};

export function clear(el) {
  while (el.firstChild) el.removeChild(el.firstChild);
  return el;
}

// ---- pictures <-> canvases ----------------------------------------------------------------------------------------------------
const canvasCache = new WeakMap();

/** A canvas showing the picture.  The same canvas comes back for the same picture object (do not draw on it). */
export function canvasOf(picture) {
  let canvas = canvasCache.get(picture);
  if (!canvas) {
    canvas = document.createElement('canvas');
    canvas.width = picture.width;
    canvas.height = picture.height;
    canvas.getContext('2d').putImageData(new ImageData(picture.data, picture.width, picture.height), 0, 0);
    canvasCache.set(picture, canvas);
  }
  return canvas;
}

/** a NEW canvas with its own copy of the picture - for showing it somewhere (a thumbnail ...) */
export function canvasCopy(picture, cssW, cssH) {
  const canvas = document.createElement('canvas');
  canvas.width = picture.width;
  canvas.height = picture.height;
  canvas.getContext('2d').drawImage(canvasOf(picture), 0, 0);
  if (cssW) canvas.style.width = cssW + 'px';
  if (cssH) canvas.style.height = cssH + 'px';
  return canvas;
}

/** a NEW canvas with the picture painted over with `rgb` ([r, g, b]) at `strength` (0..1): the shape stays, its colours turn toward the tint */
export function tintedCanvas(picture, rgb, strength, cssW, cssH) {
  const canvas = canvasCopy(picture, cssW, cssH);
  const ctx = canvas.getContext('2d');
  ctx.globalCompositeOperation = 'source-atop';
  ctx.fillStyle = 'rgba(' + rgb.join(',') + ',' + strength + ')';
  ctx.fillRect(0, 0, canvas.width, canvas.height);
  return canvas;
}

/** A thumbnail: the picture scaled to fit a box of `size` CSS pixels. */
export function thumb(picture, size, className = 'thumb') {
  const zoom = Math.max(1 / 8, Math.min(size / picture.width, size / picture.height));
  const scale = zoom >= 2 ? Math.floor(zoom) : zoom;           // (whole-number zoom keeps pixels even; between 1 and 2 an uneven one is better than none)
  const canvas = canvasCopy(picture, Math.max(1, Math.round(picture.width * scale)), Math.max(1, Math.round(picture.height * scale)));
  canvas.className = className;
  return canvas;
}

export function pictureFromCanvas(canvas) {
  const ctx = canvas.getContext('2d', { willReadFrequently: true });
  const data = ctx.getImageData(0, 0, canvas.width, canvas.height);
  return { width: data.width, height: data.height, data: data.data };
}

/** decoded picture of an image file or blob (PNG, GIF, BMP, WebP, JPEG).  Colours are taken exactly as stored in the file. */
export async function decodeImage(blob) {
  let bitmap;
  try {
    bitmap = await createImageBitmap(blob, { colorSpaceConversion: 'none', premultiplyAlpha: 'none' });
  } catch (err) {
    bitmap = await createImageBitmap(blob);
  }
  const canvas = document.createElement('canvas');
  canvas.width = bitmap.width;
  canvas.height = bitmap.height;
  const ctx = canvas.getContext('2d', { willReadFrequently: true });
  ctx.drawImage(bitmap, 0, 0);
  bitmap.close();
  return pictureFromCanvas(canvas);
}

/** a picture as a base64 PNG (for the server) */
export async function encodePng(picture) {
  const blob = await new Promise((resolve, reject) => canvasOf(picture).toBlob((b) => (b ? resolve(b) : reject(new Error('could not make the PNG'))), 'image/png'));
  const bytes = new Uint8Array(await blob.arrayBuffer());
  let text = '';
  for (let i = 0; i < bytes.length; i += 0x8000) text += String.fromCharCode.apply(null, bytes.subarray(i, i + 0x8000));
  return btoa(text);
}

/** copies `picture` into `target` at (x, y) (both plain pictures; no blending - the pixels are simply written) */
export function paste(target, picture, x, y) {
  for (let row = 0; row < picture.height; row++) {
    const from = row * picture.width * 4;
    target.data.set(picture.data.subarray(from, from + picture.width * 4), ((y + row) * target.width + x) * 4);
  }
}

export { newPicture };
