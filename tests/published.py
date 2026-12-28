"""Check the anonymous production response of each site asset and representative routes."""
from concurrent.futures import ThreadPoolExecutor
from os import environ
from pathlib import Path
import requests, time
base = environ['TARGET_URL'].rstrip('/')
public = Path(__file__).resolve().parent.parent / 'public'
routes = ['/', '/tree/counting', '/path/addition', '/network/fourier-analysis',
          '/read/pythagorean-theorem', '/recent', '/research/42A38', '/index?letter=B', '/credits']
routes += ['/recent/openai-386','/recent/google-formal-papers','/recent?org=Anthropic','/recent?type=company']
routes += ['/gallery'] + ['/gallery/' + p.stem[:-6] for p in (public/'studio/plates').glob('*-thumb.webp')]
assets = {'/' + p.relative_to(public).as_posix(): p for p in public.rglob('*') if p.is_file()}
checks = [(k, f) for k,f in assets.items() if k != '/index.html']
checks += [(k,public/'index.html') for k in routes]
def verify(check):
    path, local = check
    for attempt in range(3):
        try:
            response = requests.get(base + path, timeout=18)
            if response.status_code == 200 and response.content == local.read_bytes():
                return None
            reason = str(response.status_code) + ' response differs from ' + local.name
        except requests.RequestException as e:
            reason = str(e)
        if attempt < 2:
            time.sleep(1 + attempt)
    return path, reason
with ThreadPoolExecutor(5) as pool:
    failures = [f for f in pool.map(verify, checks) if f]
print(base, len(checks) - len(failures), 'of', len(checks), 'checks passed')
if failures:
    for failure in failures:
        print(failure)
    raise SystemExit(1)

