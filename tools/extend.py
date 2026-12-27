"""Attach supplementary readings without invalidating the main prose chunks."""
from entry import *
import gzip
root=Path('public/data')
def read_pack(stem):return json.load(gzip.open(root/(stem+'.bin')))
def encode(obj):return json.dumps(obj,ensure_ascii=False,separators=(',',':')).encode()
def write(stem,obj):(root/(stem+'.bin')).write_bytes(gzip.compress(encode(obj),compresslevel=7,mtime=0))
atlas=read_pack('atlas')
items=atlas['items']
groups={x['id']:x for x in items}
bodies={}
for num in set(x.get('part',0) for x in items):
 bodies.update(read_pack('p'+str(num)))
pack={};pid=0;size=0;count=0
for x in items:
 x.pop('supp',None)
 rec=bodies[x['id']]
 if rec['sections'] or rec['original']:continue
 t=x.get('wiki',x['name'])
 if not safe_title(t):continue
 parts,_=full(t)
 if not parts:continue
 if size>220000:
  write('s'+str(pid),pack);pack={};pid+=1;size=0
 size+=len(encode(parts))
 pack[x['id']]=parts
 x['supp']=pid
 count+=1
if size:write('s'+str(pid),pack)
write('atlas',atlas)
print(count,'supplements',pid+1,'chunks')

