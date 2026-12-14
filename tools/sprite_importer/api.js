// Talking to tools/sprite_importer.py (the little server behind this page).  Every request carries the secret token from the
// page's own address (?t=...).
const token = new URLSearchParams(location.search).get('t') || '';

async function request(method, path, body) {
  let response;
  try {
    response = await fetch(path + (path.includes('?') ? '&' : '?') + 't=' + encodeURIComponent(token), {
      method,
      headers: body === undefined ? {} : { 'Content-Type': 'application/json' },
      body: body === undefined ? undefined : JSON.stringify(body),
      cache: 'no-store',
    });
  } catch (err) {
    throw new Error('The importer does not answer - was it closed?  Start it again with:  python tools/sprite_importer.py');
  }
  if (response.status === 404 && method === 'GET') return null;
  const isJson = path.split('?')[0].endsWith('.json') || path.startsWith('/api/') || method === 'POST';
  if (!response.ok) {
    let message = 'The importer said no (' + response.status + ')';
    try { message = (await response.json()).error || message; } catch (err) { /* keep the short message */ }
    if (response.status === 403) message += ' - this page is from an older run of the importer; reload the address it printed.';
    throw new Error(message);
  }
  return isJson ? response.json() : response.blob();
}

export const info = () => request('GET', '/api/info');
/** a picture / json of the game: root is "assets" or "assets_custom".  null when it does not exist. */
export const gameFile = (root, dir, file) => request('GET', '/game/' + root + '/' + dir + '/' + file);
export const save = (payload) => request('POST', '/api/save', payload);
export const revert = (dir, name) => request('POST', '/api/revert', { dir, name });
export const quit = () => request('POST', '/api/quit', {});
