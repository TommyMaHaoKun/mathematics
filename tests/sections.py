"""Integration check for cached reading, supplementary reading and graceful fallback."""
from preview import *
p.set_default_timeout(22000)
for path in ['/read/cauchy-sequence','/read/polynomial-ring','/read/exponential-function']:
    goto(path)
    n = q('details').count()
    print(path, n, 'sections')
    assert n and q('.reader math').count() > 0
    assert q('.reader script, .reader img, .reader iframe, .reader style').count() == 0
    assert q('.reader .credit a').count() >= 2
    size(360)
    p.evaluate('document.querySelectorAll("details").forEach(el=>el.open=true)')
    assert p.evaluate('document.documentElement.scrollWidth-innerWidth')<=1
    size(1320)
p.route('**/api/sections?id=*', lambda r: r.fulfill(status=200, content_type='application/json', body='[]'))
goto('/read/cauchy-sequence')
assert q('.lead').inner_text() and q('.credit a').first.get_attribute('href').endswith('Cauchy_sequence')
assert not q('details').count()
goto('/read/counting')
assert q('details').count()
end()
assert not errors, errors
print('Stored chapters and unavailable source fallback passed.')

