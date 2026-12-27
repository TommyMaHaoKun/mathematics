"""Read additional article sections for a known article in the mathematics index."""
import gzip
import json
import re
from http.server import BaseHTTPRequestHandler
from pathlib import Path
from urllib.parse import quote, urlsplit
import requests
from mathtext import extract

ROOT = Path(__file__).resolve().parents[1]
with gzip.open(ROOT / 'public/data/atlas.bin') as f:
    TITLES = {
        x['id']: x.get('wiki') or x['name'] for x in json.load(f)['items']
        if x.get('type') != 'research' and not x.get('full') and 'supp' not in x
        and x['id'] not in ('proof-by-rearrangement', 'proof-by-similarity')
    }
HEADERS = {
    'User-Agent': 'MathematicsAtlas/1.0 (https://mathematics-henna.vercel.app/credits)',
    'Accept': 'text/html',
}

def sections(title):
    page = quote(title.replace(' ', '_'), safe='')
    url = 'https://en.wikipedia.org/w/rest.php/v1/page/' + page + '/html'
    with requests.get(url, headers=HEADERS, timeout=(3, 6), allow_redirects=False, stream=True) as response:
        if response.status_code != 200 or 'text/html' not in response.headers.get('content-type', ''):
            return None
        buf = bytearray()
        for chunk in response.iter_content(65536):
            buf.extend(chunk)
            if len(buf) > 4_000_000:
                return None
    parts, _ = extract(bytes(buf))
    result = json.dumps(parts, ensure_ascii=False, separators=(',', ':')).encode('utf-8')
    return result if len(result) <= 2_000_000 else None

def respond(http):
    match = re.fullmatch(r'id=([a-z0-9-]+)', urlsplit(http.path).query)
    name = TITLES.get(match[1]) if match else None
    result = None
    if name:
        try:
            result = sections(name)
        except (requests.RequestException, ValueError, RecursionError):
            pass
    http.send_response(200 if name else 404)
    http.send_header('Content-Type', 'application/json; charset=utf-8')
    http.send_header('X-Content-Type-Options', 'nosniff')
    if result is not None:
        http.send_header('Cache-Control', 'public, max-age=3600')
        http.send_header('Vercel-CDN-Cache-Control', 'public, s-maxage=604800, stale-while-revalidate=86400')
    else:
        http.send_header('Cache-Control', 'no-store')
    body = result or b'[]'
    http.send_header('Content-Length', str(len(body)))
    http.end_headers()
    http.wfile.write(body)

class handler(BaseHTTPRequestHandler):
    def do_GET(self):
        respond(self)

