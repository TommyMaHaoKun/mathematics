"""Collect English open encyclopedia leads in small batches, retaining safe math notation."""
import sys,requests,re,html,json,time,hashlib
from bs4 import BeautifulSoup
from pathlib import Path
from urllib.parse import unquote
from concurrent.futures import ThreadPoolExecutor
sys.stdout.reconfigure(encoding='utf-8',line_buffering=True)
base=Path('source')
store=base/'articles'
store.mkdir(exist_ok=True)
headers={'User-Agent':'MathematicsAtlas/1.0 (educational mathematics reference; https://vercel.com/tommymahaokuns-projects)'}
def dest(x):return store/(hashlib.sha256(x.encode()).hexdigest()[:20]+'.json')
def safe_title(t):
 return 1<len(t.strip())<82 and not re.search(r'(^List |^Lists |^Outline |^Glossary |^History of |^Table of |^Index |^Proofs? of the |^Famous |:|/|\||^Timeline |^Wikipedia|^Mathematician|^Notation |^Mathematics$|[Cc]rypt|[Cc]ipher|[Pp]assword|[Pp]rimality test|[Ff]actorization algorithm|[Ii]nteger factorization|[Sh]or.s algorithm|[Dd]iscrete logarithm|[Ss]hortest vector|[Hh]ash function|[Dd]iffie|[Ll]attice reduction|[Cc]odebreaking|[Pp]ublic.key|[Tt]uring award|[Ss]ecurity|[Bb]itcoin|[Cc]omputer virus|[Ww]eapon|[Hh]acking|[Qq]uantum algorithm|RSA|AES|[Cc]ryptanalysis|[Mm]alware|[Bb]iology|[Vv]irus|^Wikipedia|[Dd]isambiguation|[Bb]iograph)',t)
def download(url,params=None):
 for i in range(3):
  try:
   r=requests.get(url,headers=headers,params=params,timeout=18)
   if r.status_code==200:return r
   if r.status_code in (404,400,414):return None
   if r.status_code==429:time.sleep(12)
  except requests.RequestException:pass
  time.sleep(i+1.5)
 return None
def getbatch(rows):
 params={'action':'query','format':'json','formatversion':2,'prop':'extracts|pageprops|info','ppprop':'disambiguation','exintro':1,'exlimit':20,'redirects':1,'titles':'|'.join(rows)}
 r=download('https://en.wikipedia.org/w/api.php',params)
 if not r:return 0
 try:q=r.json()['query']
 except Exception:return 0
 redirects={a['from']:a['to'] for k in ('normalized','redirects') for a in q.get(k,[])}
 pages={x['title']:x for x in q.get('pages',[])}
 n=0
 for t in rows:
  title=t
  for j in range(3):title=redirects.get(title,title)
  a=pages.get(title,{})
  if not a:continue
  text=a.get('extract','') if not 'disambiguation' in a.get('pageprops',{}) and safe_title(title) else ''
  dest(t).write_text(json.dumps([title,text,a.get('lastrevid',0)],ensure_ascii=False),encoding='utf8')
  if text:n+=1
 return n
def run(ts):
 ts=list(dict.fromkeys(t for t in ts if not dest(t).exists() and safe_title(t)))
 print('Fetching',len(ts))
 n=0
 for i in range(0,len(ts),20):
  n+=getbatch(ts[i:i+20])
  if i%200==0: print(i,n,'leads',time.strftime('%H:%M:%S'))
  time.sleep(.47)
 print('Saved',n)
def tag(a):
 if a and a.has_attr('title') and a.has_attr('href') and '/wiki/' in a['href'] and safe_title(a['title']):return a['title']
def theorem_list():
 s=BeautifulSoup((base/'theorems.html').read_bytes(),'lxml')
 # Sections mirror MSC, excluding the classes missing in the source index.
 codes='03 05 06 08 11 12 13 14 15 16 17 18 19 20 22 26 28 30 32 33 34 35 37 39 40 41 42 43 44 45 46 47 49 51 52 53 54 55 57 58 60 62 65 68 70 74 76 78 80 81 82 83 85 90 91 92 93 94'.split()
 topics={}
 for h,code in zip(s.select('h2')[1:],codes):
  for x in h.find_parent('section').select('li'):
   a=x.select_one('a[rel="mw:WikiLink"][title]')
   if tag(a):topics.setdefault(tag(a),code)
 (base/'thm.json').write_text(json.dumps(topics,ensure_ascii=False),encoding='utf8')
 return list(topics)
def harvest(code,name):
 path=base/('list-'+name.replace(' ','-')+'.html')
 title='List of '+name+(' topics' if not name.endswith(('articles','proofs','inequalities','identities','lemmas','distributions','conjectures','axioms','sequence','sets','fractals','equations')) else '')
 if not path.exists():
  r=download('https://en.wikipedia.org/wiki/'+title.replace(' ','_'))
  if not r:return []
  path.write_bytes(r.content)
 s=BeautifulSoup(path.read_bytes(),'lxml')
 results=[]
 for a in s.select('section li a[rel="mw:WikiLink"][title],section table.wikitable td a[rel="mw:WikiLink"][title]'):
  t=tag(a)
  if not t or len(t)<3 or a.find_parent(['nav','sup']) or a.find_parent(class_=['navbox','sidebar','reflist']):continue
  h=a.find_previous(['h2','h3'])
  if h and re.search(r'References|See also|Further reading|People|Notable|External|Mathematicians|History|Books|Journals|Publications|Bibliography|Names|Related|Scientists',h.get_text()):continue
  if re.search(r'^[A-Z][a-z]+ [A-Z][a-z]+( [A-Z][a-z]+)?$',t) or re.search(r'^[0-9]|^Links |algorithm for|^Glossary|^International|^Category:',t):continue
  results.append(t)
 return list(dict.fromkeys(results))
def lists():
 corpus={}
 entries="""26 calculus
51 geometry
51 trigonometry
15 linear algebra
11 number theory
60 probability
62 statistics articles
05 graph theory
08 abstract algebra
54 topology
03 mathematical logic
03 set theory
30 complex analysis
26 real analysis
53 differential geometry
20 group theory
34 dynamical systems and differential equations
65 numerical analysis
42 Fourier analysis
46 functional analysis
14 algebraic geometry
52 convexity
35 partial differential equation
60 stochastic processes
28 integration and measure theory
60 probability distributions
18 category theory
13 commutative algebra
20 representation theory
51 triangle
57 knot theory
55 algebraic topology
54 general topology
51 circle
51 curves
11 algebraic number theory
03 Boolean algebra
26 multivariable calculus
37 fractal
42 harmonic analysis
22 Lie groups
68 computability and complexity
94 information theory
40 mathematical series
05 combinatorial computational geometry
26 trigonometric identities
11 conjectures
00 mathematical proofs
26 inequalities
00 lemmas""".splitlines()
 for row in entries:
  code,name=row.split(' ',1)
  ls=harvest(code,name)
  print(name,len(ls))
  corpus[name]=[code,ls]
  time.sleep(.5)
 (base/'topics.json').write_text(json.dumps(corpus,ensure_ascii=False),encoding='utf8')
def main():
 if 'lists' in sys.argv:lists();return
 if 'theorems' in sys.argv: run(theorem_list())
 if 'core' in sys.argv:
  rows=[x.split('|') for x in Path('tools/subjects.txt').read_text(encoding='utf8').splitlines() if x and not x.startswith('#')]
  run([r[0] for r in rows]+[t for r in rows for t in r[6].split(';') if t])
  folder=base/'full'
  folder.mkdir(exist_ok=True)
  for r in rows:
   title=r[0]
   path=folder/(dest(title).stem+'.html')
   if path.exists():continue
   response=download('https://en.wikipedia.org/wiki/'+requests.utils.quote(title.replace(' ','_')))
   if response and response.ok:path.write_bytes(response.content)
   time.sleep(.5)
 if 'more' in sys.argv:
  corpus=json.loads((base/'topics.json').read_text(encoding='utf8'))
  run([ls[i] for i in range(375) for c,ls in corpus.values() if i<len(ls)])
if __name__=='__main__':main()
