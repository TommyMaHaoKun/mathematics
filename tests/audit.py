"""Integrity checks for every shipped entry, not just an interactive sample."""
from collections import Counter
from pathlib import Path
import json,gzip,re
root=Path(__file__).resolve().parent.parent
def load(f):return json.load(gzip.open(root/'public/data'/(f+'.bin')))
dataset=load('atlas')
ids={i['id']:i for i in dataset['items']}
assert len(ids)==len(dataset['items'])
packs={j:load('p'+str(j)) for j in set(i.get('part',0) for i in ids.values())}
supps={i:load('s'+str(i)) for i in set(x['supp'] for x in ids.values() if 'supp' in x)}
records={}
for k,i in ids.items():
 assert re.fullmatch('[a-z0-9-]+',k)
 assert i.get('parent','') in ids or i['type']=='branch'
 if i.get('parent'):assert k in ids[i['parent']]['children']
 for x in ('pre','rel','children'):
  assert set(i.get(x,[])).issubset(ids.keys()),(k,x)
  assert k not in i.get(x,[])
 rec=packs[i.get('part',0)][k]
 if 'supp' in i:rec['sections']=supps[i['supp']][k]
 records[k]=rec
 assert rec['intro'].strip() or rec.get('original'),k
 assert not re.search(r'<(script|style|iframe|img|object|embed|form|input|button|base|svg)\b|\son(?:click|error|load)\s*=',rec['intro']+str(rec['sections']),re.I),k
 for sec in rec['sections']:
  assert len(sec)==2 and sec[0].strip() and sec[1].strip()
def check(k,path):
 assert k not in path,(k,path)
 for a in ids[k].get('pre',[]):check(a,path+[k])
for k in ids:check(k,[])
roots=[k for _,r in dataset['groups'] for k in r]
assert len(set(roots))==len(roots)
assert all(k in ids for k in roots)
assert all(k in roots or ids[k]['parent'] in roots for k in ids)
msc=dict(load('msc'))
assert len(msc)==len(load('msc')) and sum(k.endswith('-XX') for k in msc)==63
assert all(k[:2]+'-XX' in msc for k in msc)
print('Fields',len(dataset['groups']),'branches',len(roots),'MSC',len(msc),'records',len(records))
print('Long form',sum(bool(v['sections']) for v in records.values()),'original',sum(bool(v['original']) for v in records.values()),'prerequisite edges',sum(len(x.get('pre',[])) for x in ids.values()),'related',sum(len(x.get('rel',[])) for x in ids.values()))
print(Counter(i['type'] for i in ids.values()))
print('Passed all structural checks.')

