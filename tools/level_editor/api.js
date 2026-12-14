// Talking to tools/level_editor.py (the little server behind this page).  Every request carries the secret token from the page's own
// address (?t=...).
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
    throw new Error('The editor does not answer - was it closed?  Start it again with:  python tools/level_editor.py');
  }
  if (!response.ok) {
    let message = 'The editor said no (' + response.status + ')';
    try { message = (await response.json()).error || message; } catch (err) { /* keep the short message */ }
    if (response.status === 403) message += ' - this page is from an older run of the editor; reload the address it printed.';
    throw new Error(message);
  }
  return response.json();
}

export const info = () => request('GET', '/api/info');
export const zone = (name) => request('GET', '/api/zone?zone=' + encodeURIComponent(name));
export const save = (payload) => request('POST', '/api/save', payload);
export const check = (payload) => request('POST', '/api/check', payload);     // what a save would do, without writing anything
export const revert = (paths) => request('POST', '/api/revert', { paths });
export const quit = () => request('POST', '/api/quit', {});
