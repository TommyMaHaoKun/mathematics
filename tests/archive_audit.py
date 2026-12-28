"""Verify the generated records and manuscript paths against the local release snapshot."""
import json, gzip, re, sys
from collections import Counter
from pathlib import Path
from urllib.parse import urlsplit, unquote
from datetime import date
root=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(root/'tools'))
from recent_updates import today
AS_OF=today()
def data(name):
    return json.load(gzip.open(root/'public/data'/(name+'.bin')))
works=data('work')
refs=data('references')
ids={r['id'] for r in works}
assert len(works)==len(ids) and set(refs)==ids
topics={x['id'] for x in data('atlas')['items']}
tree=json.loads((root/'source/recent/preprints.json').read_bytes())
assert not tree['truncated']
paths={p['path'] for p in tree['tree']}
assert sorted(x['date'] for x in works)[::-1]==[x['date'] for x in works]
total=0
for x in works:
    key=x['id']
    record=refs[key]
    assert re.fullmatch('[a-z0-9-]+',key)
    assert date(2026,6,1)<=date.fromisoformat(x['date'])<=AS_OF
    for k in ('topic','link'):
        if x.get(k):assert x[k] in topics
    assert x['name'].strip() and record['refs']
    assert x['kind']=='Reading list' or x.get('labs') and x.get('desc')
    if x.get('state'):assert record['pc'].startswith('https://postcutoff.com/')
    for label,url,*flags in record['refs']+record.get('papers',[]):
        u=urlsplit(url)
        assert u.scheme in ('http','https') and u.hostname and label and not re.search('[\\x00-\\x20]',url), (key,url)
        if flags and u.path.startswith('/openai/math/blob/main/preprints/'):
            total+=1
            assert unquote(u.path.split('/preprints/')[1]) in paths,key
    assert all(len(n)==2 and all(n) for n in record['sections'])
print(len(works),'records,',total,'OpenAI manuscripts confirmed in release tree')
print(Counter(x['kind'] for x in works))
print(sum(1 for x in works if x.get('source') and x['kind']!='Reading list'),'company releases')
print('Archive audit passed.')
