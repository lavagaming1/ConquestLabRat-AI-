// Packing frames into one atlas picture - the same simple "shelf" packing as tools/sprite_tools.py pack_atlas():
// tallest frames first, left to right, a new shelf when the row is full.

/**
 * items: [{ name, w, h }].  Returns { width, height, places: { name: {x, y} } }.
 * `width` is the widest the atlas may get (it grows if one frame is wider); the result is cut down to what is really used.
 */
export function shelfPack(items, width = 1024, pad = 1) {
  const widest = items.reduce((m, it) => Math.max(m, it.w), 1);
  const limit = Math.max(width, widest);
  const order = items.slice().sort((a, b) => b.h - a.h || (a.name < b.name ? -1 : a.name > b.name ? 1 : 0));
  const places = {};
  let x = 0, y = 0, shelf = 0, usedW = 1;
  for (const it of order) {
    if (x + it.w > limit) { x = 0; y += shelf + pad; shelf = 0; }
    places[it.name] = { x, y };
    x += it.w + pad;
    usedW = Math.max(usedW, x - pad);
    shelf = Math.max(shelf, it.h);
  }
  return { width: usedW, height: Math.max(1, y + shelf), places };
}
