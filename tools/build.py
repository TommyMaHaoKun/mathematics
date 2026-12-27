"""Build the static reading index, extracted MathML and per-topic reference collections."""
from collect import *
import csv,gzip,unicodedata,shutil,collections
from bs4.element import NavigableString,Comment
out=Path('public/data');out.mkdir(parents=True,exist_ok=True)
def data(v):return json.dumps(v,ensure_ascii=False,separators=(',',':')).encode()
def emit(name,v): (out/(name+'.bin')).write_bytes(gzip.compress(data(v),compresslevel=7,mtime=0))
for family,styles in [('eb-garamond',['400-normal','400-italic']),('dm-sans',['400-normal','500-normal'])]:
 src=base/'node_modules/@fontsource'/family
 for style in styles:shutil.copy(src/'files'/(family+'-latin-'+style+'.woff2'),Path('public')/(family+'-'+style+'.woff2'))
 shutil.copy(src/'LICENSE',Path('public')/(family+'-LICENSE.txt'))
from entry import *
groups=[];roots=[];byid={};alias={};links={};detail={};extra={};bycode={};rootsrc={}
def identify(name):return alias.get(name.lower()) or alias.get(slug(name))
def bind(name,k):
 if name:
  alias.setdefault(name.lower(),k);alias.setdefault(slug(name),k)
def register(k,name,w,par,code,kind,short='',rev=0):
 byid[k]={'id':k,'name':name,'wiki':w,'parent':par,'code':code,'type':kind,'desc':short,'rev':rev,'pre':[],'rel':[]}
 bind(name,k);bind(w,k);bind(k,k)
def unique(title):
 k=slug(title)
 if k in byid:k+='-'+hashlib.md5(title.encode()).hexdigest()[:5]
 return k
rows=[]
for row in Path('tools/subjects.txt').read_text(encoding='utf8').splitlines():
 if not row:continue
 if row.startswith('# '):
  groups.append([row[2:],[]]);continue
 t,n,c,pr,rel,desc,ls=row.split('|')
 title=n or t
 k=unique(title)
 w,lead,rev=read(t)
 register(k,title,w,'',c,'branch',desc,rev)
 bind(t,k);roots.append(k);rootsrc[k]=t
 groups[-1][1].append(k)
 bycode.setdefault(c,k)
 links[k]=(pr.split(';'),rel.split(';'))
 rows.append((k,t,ls.split(';')))
for i,g in enumerate(groups):
 if not identify(g[0]):bind(g[0],g[1][0])
for name,ref in [('Surfaces','Surfaces'),('Similarity','Triangles'),('Geometry','Euclidean geometry'),('Number','Natural numbers'),('Algebra','Equations'),('Analysis','Real analysis'),('Algebraic number','Algebraic number theory'),('Fraction (mathematics)','Fractions')]:bind(name,identify(ref))
for keys,ref in [('00 01 97','Foundations'),('16 17','Rings'),('19','Category theory'),('22','Group theory'),('31 32 33','Complex analysis'),('39','Dynamical systems'),('41','Real analysis'),('43 44','Fourier analysis'),('45','Differential equations'),('47','Functional analysis'),('58','Manifolds'),('74 76 78 80 82 83 85 86','Mathematical physics'),('92','Modeling')]:
 for c in keys.split():bycode[c]=identify(ref)
def more(t,parent,c,kind='concept'):
 if not t or not safe_title(t) or identify(t):return
 title,body,rev=read(t)
 if not body or not safe_title(title) or len(source_text(body))<62:return
 plain=source_text(body)
 if re.search(r'cryptanalys|attacks? on |cryptograph|private key|plaintext|malware|code execution|injection attack',plain,re.I):return
 if re.search(r'\b(mathematician|politician|physicist|statistician|researcher|author|engineer|artist|programmer|economist|philosopher|computer scientist|educator)\b',plain[:185]) and re.search(r' (is|was) (an? |the |best known)',plain[:170]) and re.search(r'\d{4}',plain[:170]):return
 if re.search(r'^(List of|Index of|Table of|Outline of)| software|programming language|software package|software library|company|journal published|textbook|university press|open.source library',title+' '+plain[:150],re.I):return
 if identify(title):
  bind(t,identify(title));return
 if re.search(r'\b(born|politician|footballer|singer|film directed|television series|surname|first name|computer virus|cryptographic|cryptanalysis|hacking|vulnerability|exploit code|attack algorithm)\b',source_text(body)[:400],re.I):return
 if re.search('proof of|proofs of',title,re.I):kind='proof'
 elif re.search('conjecture|hypothesis|unsolved problem',title,re.I):kind='conjecture'
 elif re.search('theorem|lemma|inequality|law of |principle|formula|identity',title,re.I):kind='result'
 k=unique(title)
 register(k,title,title,parent,c,kind,'',rev)
 bind(t,k);extra[k]=t
for k,t,ls in rows:
 for title in ls:more(title,k,byid[k]['code'])
for title,c in json.loads((base/'thm.json').read_text(encoding='utf8')).items():
 more(title,bycode.get(c,'foundations'),c,'result')
target={'calculus':'Calculus','geometry':'Euclidean geometry','trigonometry':'Trigonometry','abstract algebra':'Group theory','set theory':'Set theory','probability distributions':'Distributions','stochastic processes':'Random walks','Fourier analysis':'Fourier analysis','circle':'Circles','triangle':'Triangles','curves':'Curves','fractal':'Fractals','topology':'Topology','mathematical proofs':'Proof','conjectures':'Number theory','lemmas':'Proof','inequalities':'Equations','differential geometry':'Differential geometry','Lie groups':'Group theory','real analysis':'Real analysis','algebraic number theory':'Algebraic number theory','knot theory':'Knots','information theory':'Information theory','computability and complexity':'Algorithms','mathematical logic':'Logic','trigonometric identities':'Trigonometry','numerical analysis':'Numerical analysis','graph theory':'Graph theory','commutative algebra':'Rings','Boolean algebra':'Logic','general topology':'Topology','partial differential equation':'Differential equations'}
for name,(code,ts) in json.loads((base/'topics.json').read_text(encoding='utf8')).items():
 parent=identify(target.get(name,name))
 if parent not in roots:parent=bycode.get(code,'foundations')
 for title in ts:more(title,parent,code)
# Additional articles have a distinct proof or result, even when linked to an existing subject.
custom=json.loads(Path('tools/essays.json').read_text(encoding='utf8'))
for k,it in custom.items():
 if k not in byid:register(k,it['title'],'',it['parent'],byid[it['parent']]['code'],it.get('type','proof'),it['desc'])
 if 'pre' in it:links[k]=(it['pre'],it.get('rel',[]))
 if 'date' in it:byid[k]['date']=it['date']
def refs(seq,k):return list(dict.fromkeys(identify(a) for a in seq if a and identify(a) and identify(a)!=k))
for k,(pr,rel) in links.items():
 byid[k]['pre']=refs(pr,k);byid[k]['rel']=refs(rel,k)
 if any(x and not identify(x) for x in pr):print('unknown prerequisites',k,pr)
for k,t,ls in rows:
 byid[k]['children']=refs(ls,k)
for k,item in byid.items():
 if item['parent'] and k not in byid[item['parent']].setdefault('children',[]):byid[item['parent']]['children'].append(k)
for row in Path('tools/prerequisites.txt').read_text(encoding='utf8').splitlines():
 if not row or row.startswith('#'):continue
 a,bb=row.split('|')
 for s in bb.split(';'):
  k=identify(s)
  if k and k not in roots and k not in custom:byid[k]['pre']=refs(a.split(';'),k)
allkeys=list(byid)
# Only explicit links in an article or recognized terms from its lead become additional network connections.
terms=sorted([(v['wiki'].lower(),k)for k,v in byid.items() if 4<=len(v['wiki'])<=42 and not '(' in v['wiki'] and not re.match(r'^(zero|data|shape|pattern|unit|type|root|real|general|degree|area|order|form|point|element|sign|image|event|line|series|limit|function|field|action|closed|value|normal|space|positive|negative|set|simple|multiple|open|group|right|graph|one|class|constant|system|first|natural|number|distance|entire|rate|measure|ordinary|factor)$',v['wiki'],re.I)],key=lambda x:-len(x[0]))
trie=collections.defaultdict(list)
for w,k in terms:trie[w.split(' ')[0]].append((w,k))
def seealso(text,key):
 lower=text.lower()
 matches=[]
 for m in re.finditer(r"(?<![\w'-])[\w’'-]+",lower):
  for w,k in trie.get(m.group(),[]):
   if k!=key and k not in matches and lower.startswith(w,m.start()) and not lower[m.start()+len(w):m.start()+len(w)+1].isalpha():
    matches.append(k);break
  if len(matches)>=10:break
 return matches
for n,k in enumerate(allkeys):
 item=byid[k];parts=[];intro='';lead=''
 if k in rootsrc:
  sections,intro=full(rootsrc[k]);parts=sections
  lead=clean(read(rootsrc[k])[1])
  if len(intro)>120:lead=intro
 elif k in extra:
  lead=clean(read(extra[k])[1])
  if k in ['fourier-series','fourier-transform','poincare-conjecture','invariant-subspace-problem','derivative','integral','quadratic-formula','right-triangle','pi','herons-formula','cantors-theorem','euclids-theorem','bayes-theorem','binomial-theorem','prime-number-theorem','fermats-last-theorem','fundamental-theorem-of-calculus']:
   parts,_=full(extra[k])
 if k not in roots and k not in custom:
  item['desc']=summary(lead)
  item['rel']=seealso(source_text(lead),k)
 if not item['desc']:print('empty',k)
 if parts:item['full']=True
 detail[k]={'intro':lead,'sections':parts,'original':custom.get(k)}
 if n%2000==0:print(n,'processed')
# Keep a stable index, but load prose and full sections only on demand.
packs=[];pack={};size=0
for k,obj in detail.items():
 s=len(data(obj))
 if size+s>270000 and pack:packs.append(pack);pack={};size=0
 byid[k]['part']=len(packs);pack[k]=obj;size+=s
if pack:packs.append(pack)
for i,part in enumerate(packs):emit('p'+str(i),part)
# Registry keeps compact pointers. Full summaries are stored with the prose.
index=[]
for k,item in byid.items():
 for key in list(item):
  if (not item[key] and key!='part') or (key=='desc' and k not in roots and k not in custom) or (key=='wiki' and item['wiki']==item['name']):del item[key]
 if k not in roots and k not in custom:item.pop('rev',None)
 index.append(item)
emit('atlas',{'groups':groups,'items':index})
mscs=[]
for row in csv.DictReader((base/'msc.tsv').open(encoding='cp1252'),delimiter='\t'):
 c=row['code'];name=row['text'].replace('\\(','').replace('\\)','').replace('\\{','{').replace('\\}','}').replace('\\&','&')
 name=re.sub(r'\\(text|mathbb|mathcal|mathrm)\{([^}]+)\}',r'\2',name)
 for x,y in {'\\infty':'∞','\\ell':'ℓ','\\partial':'∂','\\pi':'π','\\theta':'θ','\\alpha':'α','\\beta':'β','\\sigma':'σ','\\tau':'τ','\\eta':'η','\\lambda':'λ','\\Omega':'Ω','\\Delta':'Δ','\\mu':'μ','\\geq':'≥','\\leq':'≤','\\times':'×','\\ge':'≥','\\le':'≤','\\colon':':','\\text{-}':'-'}.items():name=name.replace(x,y)
 for k,v in {'dots':'…','ne':'≠','delta':'δ','gamma':'γ','Gamma':'Γ','phi':'φ','chi':'χ','zeta':'ζ','subset':'⊂','varepsilon':'ε','mbox':'','overline':''}.items():name=name.replace(chr(92)+k,v)
 name=name.replace('{','').replace('}','')
 mscs.append([c,name])
emit('msc',mscs)
(base/'audit.json').write_bytes(data({'parts':len(packs),'articles':len(index),'extended':sum(bool(v['sections']) for v in detail.values()),'sources':len(rootsrc)+len(extra),'branches':len(roots),'msc':len(mscs),'empty':[k for k,o in detail.items()if not o['intro'] and not o['original']]}))
print((base/'audit.json').read_text()[:900])
print('Atlas bytes',(out/'atlas.bin').stat().st_size, 'total',sum(x.stat().st_size for x in out.glob('*.bin')))

