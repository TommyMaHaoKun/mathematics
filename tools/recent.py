"""Build the Recent work archive from frozen public research catalogues."""
import json, re, gzip, sys, html
from pathlib import Path
from collections import Counter
from datetime import date,datetime
from urllib.parse import urlparse,quote
sys.stdout.reconfigure(encoding="utf-8")
sys.path.insert(0,'source/deps/papers')
from pylatexenc.latex2text import LatexNodes2Text
from pylatexenc.latexwalker import LatexWalkerParseError
d=Path('source/recent')
def read(f):return (d/f).read_text('utf8')
def js(f):return json.loads(read(f))
def key(t):return re.sub('[^a-z0-9]','',t.lower())
def avoid(t):
 return re.search(r'\b(?:lattice[- ]based|LWE|RSA|SVP|RLWE|NTRU|AES|ML-KEM|LPN|SIS|quantum algorithms?|secret key|private key|subexponential.time|exponential time hypothesis|VP and VNP|VP ≠ VNP|integer factorization|discrete log|shortest vector|key exchange|hash function|Diffie|openSSL)|cryptanaly|cryptograph|break.*cipher|factoring (?:large |the )?integers|learning with errors|post.quantum|lattice reduction|polynomial hierarchy|quantum speedup|fast factoring|lattice problems|integer.factorisation|polynomial.time algorithm for sat|attack on|secure computation',t,re.I)
def compact(t):
 t=re.sub('<[^>]{1,15}>','',html.unescape(t))
 t=t.replace('$' + chr(96),'$').replace(chr(96) + '$','$').replace(chr(96),'')
 def tex(m):
  try:return LatexNodes2Text(strict_latex_spaces=False).latex_to_text(m[0])
  except (LatexWalkerParseError,ValueError):return m[0].strip('$')
 if '$' in t:t=re.sub(r'\$[^$]+\$',tex,t)
 t=re.sub(r'\[([^\]]+)\]\([^\)]+\)',r'\1',t)
 return re.sub(r'\s+',' ',t).strip()
def field(t):
 for pattern,v in fields:
  if re.search(pattern,t,re.I) and v in topics:return v
 return ''
fields=[
 ('Reconstruction of Simple Graphs|graphs?|erdős|rainbow|graph|extremal|ramsey|hamiltonian cycle','graph-theory'),
 ('riemann hypoth|zeta|zero.free|dirichlet|prime numbers','number-theory'),
 ('elliptic curve|diophant|congruence|arithmetic progress|primes?|number.theo|perfect powers|partition function|irrational|class group|abundance of number','number-theory'),
 ('operator|Hilbert space|Banach space|normed|Banach algebra','functional-analysis'),
 ('polytop|euclidean|geometry|convex|sphere packing|triangl','euclidean-geometry'),
 ('probab|random |Brownian|martingale|distribution','probability'),
 ('differential equation|stokes|euler equation|wave equation|equations|schrödinger','differential-equations'),
 ('geometric measure|Hausdorff|Lebesgue|measur','measure-theory'),
 ('Fourier|smoothing|restriction conjecture|harmonic analysis','fourier-analysis'),
 ('homotop|topolog|manifold|knot|homeomorph|poincaré','topology'),
 ('group theory|groups?|subgroup','group-theory'),
 ('algebraic |variet|Hodge|scheme|rationality|moduli|Chow|bundle','algebraic-geometry'),
 ('matrix|matrices|eigenvalue|determinant|linear algebra','linear-algebra'),
 ('coloring|colouring|combinator|permutation|partitions|Erdos|conjecture on sets','combinatorics'),
 ('set theory|choice|cardinal|ordinal','set-theory'),
 ('inequalit|series|analytic functions?|integral|derivative|analysis|harmonic','real-analysis'),
 ('optim|linear programming|simplex|convex games','optimization')]
topics={i['id']:i for i in json.load(gzip.open('public/data/atlas.bin'))['items']}
oa='OpenAI'
ant='Anthropic'
gd='Google DeepMind'
gr='Google Research'
ax='Axiom Math'
meta='Meta'
hm='Harmonic'
systems=[(oa,r'openai|gpt|codex|o[34]-pro'),(ant,r'claude|anthropic|opus [45]|fable 5|mythos'),(gd,r'gemini|deepmind|alphaproof|aletheia|antigravity|alphaevolve'),(gr,'cogentic'),(ax,'axiomprover|axiom math|axiomprover|axiom ai'),(meta,'muse spark|meta superintelligence'),(hm,'aristotle|harmonic'),('DeepSeek','deepseek'),('MiniMax','minimax'),('Tencent','hunyuan|tencent'),('Shanghai AI Laboratory','intern-s2'),('Math, Inc.',r'math,? inc|\bgauss\b'),('DoubleAI','doubleai|double agent'),('Aleph','aleph prover'),('Trellis','trellis'),('Principia Math','principia math'),('Alibaba','qwen|alibaba'),('ByteDance','bytedance|seed.prover'),('xAI',r'\bgrok\b'),('Mistral AI','mistral'),('Z.ai',r'\bglm-\d')]
def labnames(s):
 return [a for a,pat in systems if re.search(pat,s,re.I)] or ['Other systems']
rows={}
def ref(t,u):return [compact(t),u.strip()]
def add(slug,day,labs,title,desc,kind,refs,sections=(),topic='',link='',**kw):
 slug=re.sub("[^a-z0-9-]+","-",slug.lower()).strip("-")
 if slug in rows: raise ValueError(slug)
 assert re.fullmatch('[a-z0-9-]+',slug),slug
 assert '2026-06-01'<=day<='2026-12-27',day
 date.fromisoformat(day)
 title=compact(title)
 assert len(title)>2 and refs,(slug,title)
 if not topic:topic=field(title)
 r=dict(id=slug,date=day,labs=labs,name=title,desc=compact(desc),kind=kind,refs=refs,sections=list(sections),topic=topic,link=link,**kw)
 rows[slug]=r
 return r
def report(r,t,b):
 if b and b.strip():r['sections'].append([t,compact(b)])
op='https://github.com/openai/math/'
formals=set(re.findall(r'(?m)^\s+id: \.\./(preprints/[^\n]+)',read('formal.yaml')))
matched={}
mgroup={}
blocked=set()
start={79:'10-26',378:'10-26',379:'11-24',380:'11-24',381:'12-04',382:'12-12',383:'12-12',384:'12-12',385:'12-14',386:'12-19'}
groups=re.split(r'(?m)^(?:<a name="family-\d+"></a>)?\*\*(\d{3})\. ',read('contents.md'))[1:]
assert len(groups)==762
for num,block in zip(groups[::2],groups[1::2]):
 title,rest=block.split('**',1)
 title=title.rstrip('.')
 desc=rest.split('</td>')[0].strip()
 papers=re.findall(r'(?m)^&emsp;\[(.*?)\]\((preprints/[^\n]+)\)',block)
 assert papers,(num,title)
 if num=='379':
  papers=[t for t in papers if re.search('sunflower|euclidean geometry|matrix multiplication|fourier transform|tensor prices',t[0],re.I)]
  title='Tensor geometry and combinatorics'
  desc='The papers connect the geometry of tensors with faster matrix multiplication and an exponential bound for sunflowers.'
 if avoid(block) and num!='379':
  blocked.add(num);continue
 paths=[]
 for name,url in papers:
  paths.append([compact(name),op+'blob/main/'+quote(url,safe='/-_.'),url in formals])
  matched[url.split('/')[1]]=num
 lean=any(p[-1] for p in paths)
 lead=compact(desc)
 if lead.startswith(('Proves ','Disproves ','Shows ','Establishes ','Gives ','Resolves ','Constructs ','Obtains ','Confirms ','Provides ','Settles ','Derives ','Introduces ','Extends ','Determines ','Finds ')):lead='The model '+lead[0].lower()+lead[1:]
 lead=lead.replace('The model proves that ', 'The model proposes a proof that ').replace('The model proves ', 'The model proposes a proof of ').replace('The model disproves ', 'The model reports a disproof of ')
 day='2026-'+start.get(int(num),'10-06')
 refs=[ref('OpenAI mathematics collection',op+'blob/main/CONTENTS.md'+('#family-'+num if int(num)>=379 else '')),ref('Release history',op+'blob/main/history.md')]
 if lean:refs.insert(0,ref('OpenAI Lean catalogue',op+'blob/main/lean/formalization.yaml'))
 mgroup[num]=add('openai-'+num,day,[oa],title,lead,'Research',refs,papers=paths,origin='OpenAI mathematics collection',lean=lean)
print('OpenAI groups',len(mgroup),'manuscripts',sum(len(r['papers']) for r in mgroup.values()),'with Lean listings',sum(r['lean'] for r in mgroup.values()))

pc=js('catalogue.json')
posts={}
duplicate={'openai-birch-swinnerton':386,'openai-beal-conjecture':385,'karagila-openai-partition':244,'hodge-conjecture-cm-abelian':32,'openai-release-3d-restriction':78,'openai-sunflower':379,'openai-exotic-four-spheres':381,'openai-local-smoothing':79,'harary-hill-zara':165,'openai-baum-connes':285,'openai-deligne-drinfeld':8,'openai-hadwiger':157,'openai-hilbert-sixteenth':143,'openai-hilbert-tenth':4,'openai-kaplansky-zero':196,'openai-plane-not':158,'quasi-riemann-hypothesis-openai':3,'openai-bsd-low':2,'openai-falconer':73,'openai-hot-spots':369,'openai-log-abundance':34}
labposts={'claude-formalizes-fermats':'Anthropic','claude-riemann-zeta':'Anthropic','anthropic-claude-invariant':'Anthropic','meta-muse-spark':'Meta','deepmind-cohen-lenstra':'Google DeepMind','deepmind-cryptids':'Google DeepMind','alphaproof-nexus':'Google DeepMind','axiom-':'Axiom Math'}
def attach(rec,i):
 rec['pc']=i['postcutoff']
 rec['state']=i['status']
 rec['system']=compact(i['ai_system'])
 if i['primary_source'] not in [a[1] for a in rec['refs']]:rec['refs'].insert(0,ref('Primary source',i['primary_source']))
 report(rec,'Human contribution',i['human_role'])
 report(rec,'Verification',i['verification'])
 if i['open_since']:rec['since']=str(i['open_since'])
 if i['lean']=='yes':rec['hasLean']=True
 posts[i['id'][11:]]=rec
protected={'anthropic-claude-invariant':'invariant-subspace-counterexample','alpoge-claude-riemann-hypothesis-proof':'riemann-hypothesis'}
for i in pc['results']:
 if not '2026-06-01'<=i['date']<='2026-12-27':continue
 slug=i['id'][11:]
 if avoid(str(i)):continue
 if slug.startswith(('openai-math-release-722','openai-twelve-manuscripts','serfaty-ai-generated-proofs-commentary')):continue
 u=i['primary_source']
 num=matched.get(u.split('/preprints/')[-1].split('/')[0]) if '/openai/math/' in u else None
 for k,v in duplicate.items():
  if slug.startswith(k):num='%03d'%v;break
 if num in mgroup:
  rec=mgroup[num]
  if rec.get('pc'):rec['refs'].append(ref('Further reading',i['postcutoff']));continue
  rec['desc']=compact(i['result'])
  attach(rec,i)
  continue
 labs=labnames(i['ai_system'])
 origin=next((v for k,v in labposts.items() if slug.startswith(k)),'')
 if origin and origin not in labs:labs.insert(0,origin)
 k='Formalization' if re.search(r'formaliz|formalise|in lean|library of Lean|translation into lean',i['result'][:105],re.I) else 'Research'
 if re.search(r'competition|olympiad|benchmark',i['problem'],re.I):k='Competition' if 'benchmark' not in i['problem'].lower() else 'Benchmark'
 short=next((v for a,v in protected.items() if slug.startswith(a)),'')
 rec=add(i['id'],i['date'],labs,i['problem'],i['result'],k,[ref('Primary source',u)],link=short,origin=origin)
 attach(rec,i)
def post(slug):
 return next(r for s,r in posts.items() if s.startswith(slug))
def extraRef(slug,name,url):
 r=post(slug)
 if url not in [t[1] for t in r['refs']]:r['refs'].append(ref(name,url))
 return r
mgroup['386']['link']='birch-and-swinnerton-dyer-conjecture'
mgroup['386']['desc']='OpenAI released a proposed proof of the rank formula for elliptic curves over the rationals. The full leading coefficient formula remains a separate question.'
mgroup['386']['refs'].append(ref('Clay Mathematics Institute','https://www.claymath.org/news/millennium-prize-problems-update-2/'))
post('alpoge-claude-riemann-hypothesis-proof')['refs'].append(ref('Clay Mathematics Institute','https://www.claymath.org/news/millennium-prize-problems-update-2/'))
post('alpoge-claude-riemann-hypothesis-proof')['name']='The Riemann hypothesis'
post('anthropic-claude-invariant')['name']='A counterexample on Hilbert space'
post('claude-formalizes-fermats')['kind']='Formalization'
post('poincare-conjecture-lean')['kind']='Formalization'
anth='https://github.com/anthropics/formal-math/tree/main/'
extraRef('anthropic-claude-invariant','Anthropic · paper and Lean project',anth+'isp-hilbert-spaces')
extraRef('claude-riemann-zeta','Anthropic · Lean project',anth+'zeta23')
add('anthropic-three-sum','2026-10-06',[ant],'Faster 3SUM and all-pairs shortest paths','A Lean formalization covers running-time bounds in a word RAM model, including a subquadratic bound for 3SUM and a subcubic bound for shortest paths.','Formalization',[ref('Anthropic · statements and proofs',anth+'3sum-apsp'),ref('Alman and Vassilevska Williams','https://arxiv.org/abs/2610.06783')],topic='algorithms',origin=ant,hasLean=True)
add('anthropic-permanent','2026-11-23',[ant],'Separating VP from VNP','Claude’s project formalizes lower bounds for circuits computing the Hamiltonian cycle polynomial. The permanent is treated over fields of characteristic other than two.','Research',[ref('Anthropic · paper and Lean project',anth+'vp-vnp')],topic='polynomials',origin=ant,hasLean=True)
add('extremal-cycles','2026-10-20',[oa],'Extremal graphs with forbidden cycles','Hu and Zhang study the maximum number of edges in graphs with no cycle whose length is divisible by four. Their acknowledgments describe the proof contribution from GPT.','Research',[ref('Hu and Zhang','https://arxiv.org/abs/2610.28225')],link='extremal-graphs-without-fourfold-cycles',topic='graph-theory')
add('poincare-formalization','2026-10-06',[oa,ant],'Formalizing the Poincaré conjecture','Zhang and collaborators describe a machine-checked proof in Lean of the characterization of the three-sphere.','Formalization',[ref('Zhang et al.','https://arxiv.org/abs/2610.08329')],link='poincare-formalization',topic='topology',hasLean=True)
for i in pc['roundups']:
 if i['date']<'2026-06-01' or avoid(str(i)):continue
 title,sep,desc=i['title'].partition(': ')
 if not sep or len(title)<8:title=i['title'];desc=''
 add(i['postcutoff'].rstrip('/').split('/')[-1],i['date'],[],title,desc[:1].upper()+desc[1:],'Reading list',[ref('Post-Cutoff',i['postcutoff'])],pc=i['postcutoff'],origin='Post-Cutoff')
print('Cross-referenced',len(posts))

from bs4 import BeautifulSoup
# Include each release once. Supplement human-led papers with the associated formalization.
def project(name):
 return 'https://github.com/'+name
cohen=project('google-deepmind/superhuman/tree/main/cohen_lenstra')
cog=project('google-research/google-research/tree/master/cogentic_research_papers/')
r=extraRef('deepmind-cohen-lenstra','Google DeepMind · papers and Lean formalizations',cohen)
r.update(name='Two Cohen–Lenstra predictions for quadratic fields',origin='Google DeepMind and Google Research',hasLean=True)
r['papers']=[['Average 5-torsion in imaginary quadratic class groups',cohen.replace('/tree/','/blob/')+'/average_5_torsion.pdf',True],['The second moment of 3-torsion in quadratic class groups',cohen.replace('/tree/','/blob/')+'/second_moment_3_torsion.pdf',True]]
r['desc']='In imaginary quadratic fields, the average size of the 5-torsion subgroup is 2. A companion result bounds the second moment of the 3-torsion size in quadratic fields.'
report(r,'Formal verification','The team has published Lean proofs for both main statements. Its repository specifies the toolchains and the axioms used.')
google=[
 ('11-25','logrank_conjecture','The log-rank conjecture','Cogentic reports a communication bound improving the square-root dependence on matrix rank.'),
 ('11-25','edge_reconstruction','Edge reconstruction for graphs of linear density','Can a graph be recovered from the collection of graphs obtained by deleting each of its edges in turn? This paper treats simple graphs in a linear density range.'),
 ('11-23','subadditive_prophet_inequalities','Prophet inequalities for combinatorial auctions','For subadditive valuations, the authors report an approximation factor growing as a triple logarithm in the number of items.'),
 ('11-23','fictitious_play_convergence','Convergence of fictitious play','The paper bounds how convergence in repeated play depends on the dimension of the game. The dependence in the bound is polynomial.'),
 ('11-18','vc_sample_compression','Sample compression for VC classes','A compression scheme keeps enough labeled examples to recover a consistent hypothesis. The paper gives a near-quadratic size bound in the VC dimension.'),
 ('10-30','ce_convex_games','Approximate correlated equilibria in convex games','The authors study the computational difficulty of approximating correlated equilibria even when only two players take part.')]
for dt,n,t,b in google:
 add('google-'+n.replace('_','-'),'2026-'+dt,[gr],t,b,'Research',[ref('Google Research · manuscript',cog+n),ref('Cogentic','https://arxiv.org/abs/2609.40324')],origin=gr,system='Cogentic')
formal=project('google-deepmind/formal-papers')
papers=sorted([(x['name'].split('formal-papers-')[1],x['html_url']) for x in js('google.json') if x['name'].startswith('formal-papers-') and x['name']!='formal-papers-2027'],reverse=True)
add('google-formal-papers','2026-12-04',[gd],'Formal Papers and PaperLib','Google DeepMind released a shared Lean library and a collection of AI-generated formalizations of published mathematics. Each period has its own public directory.','Formalization',[ref('Formal Papers and PaperLib',formal)]+[ref('Works from '+n.replace('pre1500','before 1500'),u) for n,u in papers],
 [('How to read a formalization','Each paper has its own formal statement. Compare it with the original theorem and inspect the listed assumptions. PaperLib tracks dependencies on large theorems that are included as axioms pending a formal proof.')],origin=gd,hasLean=True)
m=post('meta-muse-spark')
m['name']='Six collaborations with Muse Spark'
metaurl='https://research.meta.ai/blog/solving-open-research-problems-together'
heads=[l for l in BeautifulSoup(read('meta.html'),'lxml').select('h2,h3,h4') if ': ' in l.get_text()]
assert len(heads)==6
expl=['The team studies the threshold at which random Gaussian points can lie on a common ellipsoid.','The paper gives conditions for a radial solution with negative energy to develop a singularity in finite time.','A counterexample separates semiabelian groups from the class of monomial groups.','The authors examine when a cycle relaxation gives the exact feasible region for a family of optimization problems.','A calculation connects a two-point function in string theory with an arithmetic height.','An example in the theory of evolution algebras tests a conjecture about solvability.']
for h,para in zip(heads,expl):
 area,name=h.get_text(' ',strip=True).split(': ',1)
 author=h.find_next('p').get_text(' ',strip=True).split(' with Muse')[0]
 report(m,area,name+'. '+author+' collaborated with Muse Spark. '+para)
m['refs']=[ref('Meta · research papers and reviews',metaurl)]
for repo,label,lab in [('AxiomMath/IMO2026','AxiomProver',ax),('Boundless-Intuition/IMO2026','Dirac','Boundless Intuition'),('pramaana-labs/imo2026-lean','Pramaana','Pramaana Labs')]:
 add('imo-2026-'+key(label),'2026-07-16',[lab],label+' at the 2026 International Mathematical Olympiad','The team released Lean proofs for all six problems from the Shanghai competition. The date is the second contest day.','Competition',[ref(lab+' · solutions and formal statements',project(repo))],origin=lab,system=label,hasLean=True)
add('first-proof-second-batch','2026-06-10',[oa],'First Proof, second batch','In tests on ten previously unpublished research problems, seven received at least one passing solution across four systems. The organizers obtained 39 solutions for expert review.','Benchmark',[ref('First Proof · grading report','https://1stproof.org/assets/docs/report.pdf'),ref('Questions and solutions','https://1stproof.org/second-batch.html')],[('Evaluation','ProofCouncil, the UCLA Moonshot Harness, ChatGPT 5.5 Pro and Princeton Momus were tested. At least two experts graded each submission. Solutions that were essentially correct or required only minor revisions passed.')],system='ProofCouncil, UCLA Moonshot, ChatGPT 5.5 Pro, Princeton Momus',origin='First Proof')
# Group released formalizations with the original work where both sources exist.
mergeax={'CFSG':'axiom-cfsg','CFSG-applications':'axiom-cfsg','DedekindZetaZeroFree':'cureton-thorner','Stacks':'axiom-stacks','Weil':'axiom-weil','BandMatrixQUE':'band-matrix','RamanujanPetersson':'axiom-ramanujan','MMP':'axiom-minimal','AbcDConjecture':'granville-abcd','Zeta5Irrational':'zeta-5-irrational'}
skipax={'lean-openssl','lean-metrics','nanoda','PrimeNumberTheoremAnd','IMO2026','RogersRamanujan-artifacts','ZetaZeros','HigherDyson','HigherDyson2','erh-preprint'}
axtitles={'BCHM':'Existence of minimal models','PrimeGapsLib':'Bounded gaps between primes','BGP212':'A bound of 212 for gaps between consecutive primes','ClusterAlgebras':'Introduction to cluster algebras','Zeta5Irrational':'Irrationality of ζ(5)','LeanEval-solutions':'Eleven LeanEval problems','QSeriesLib':'A library for q-series','HJOa3Small':'Small cases of the HJO problem at a = 3','erdos-public':'AxiomProver on Erdős problems','LatentError':'Estimation error in latent variable models','PrincipalComponentError':'Principal component estimation error','CFSGCorollary':'Two generators for every finite simple group','AnalyticRankExpDecay':'Exponential tails for analytic ranks of quadratic twists','progression-destroying-permutations':'Progression-destroying permutations','PartitionZheng':"Zheng’s lower bound on odd values of the partition function",'EvenExponentDihedralMonotonicity':'Even-exponent dihedral monotonicity','GranvilleMoore':'Prime divisibility of the Moore determinant','NewmanParity':'Prescribing the parity of partition numbers','EnumerativeCombinatorics':'Enumerative Combinatorics, volumes I and II'}
for i in js('axiom.json'):
 n=i['name'];u=i['html_url']
 if i['created_at']<'2026-06' or i['created_at']>'2026-12-27' or n in skipax or i['fork'] or avoid(str(i.get('description'))):continue
 if n=='AreaLaw2D':
  mgroup['265']['refs'].append(ref('Axiom Math · formal proof',u))
  mgroup['265']['labs'].append(ax)
  mgroup['265']['hasLean']=True
  continue
 if n in mergeax:
  r=extraRef(mergeax[n],'Axiom Math · '+n,u)
  if ax not in r['labs']:r['labs'].append(ax)
  r['hasLean']=True
  if n not in ('AbcDConjecture','Zeta5Irrational'):r['kind']='Formalization'
  continue
 desc=(i['description'] or '').strip()
 if not desc:
  fname='ax-'+n+'.md'
  if not (d/fname).exists():continue
  m=re.search('(?m)^# (.*)',read(fname))
  if m:desc=m[1]
 title=axtitles.get(n) or re.sub(r'^(?:a )?lean(?: 4)? (?:formalizations?|proof|verification|statement) (?:for|of) (?:the (?:main results? of |paper |proof of )?)?', '',desc,flags=re.I).strip('" .')
 title=title[:1].upper()+title[1:]
 other={'RogersRamanujan':['RogersRamanujan-artifacts'],'ZetaZerosV2':['ZetaZeros'],'HigherDyson3':['HigherDyson','HigherDyson2'],'erh-totally-real':['erh-preprint']}
 refs=[ref('Axiom Math · '+n,u)]+[ref(k,project('AxiomMath/'+k)) for k in other.get(n,[])]
 islean=n!='progression-destroying-permutations'
 if key(title) in key(desc) and len(desc)-len(title)<57:desc=''
 if n=='BCHM':desc='A formal proof of the existence of minimal models in the setting of the first main theorem formalized by the project, Theorem 1.2 of Birkar, Cascini, Hacon and McKernan.'
 if n=='Zeta5Irrational':desc='The project formalizes Aabir Fauzan’s proof concerning the value of the Riemann zeta function at 5.'
 if n=='LatentError' or n=='PrincipalComponentError':desc=read('ax-'+n+'.md').split('# ',1)[1].split('\n\n')[0]
 add('axiom-'+key(n),i['created_at'][:10],[ax],title,desc,'Formalization' if islean else 'Research',refs,origin=ax,hasLean=islean,repo=True)

add('imo-2026-comparison','2026-07-16',[ant,oa,'Moonshot AI',meta,'DeepSeek','xAI'],'An independent comparison on the six IMO problems','The experiment records nine runs with seven models on the Shanghai papers. Claude Fable 5, GPT-5.6 Sol and Kimi K3 reached 42 points in at least one run.','Benchmark',[ref('Model runs and grading',project('deedy/imo-2026')),ref('Attempts and repair rounds',project('deedy/imo-2026/blob/main/REPORT.md'))],[('How to interpret the scores','These are grades assigned in a separate experiment with competition problems. Some runs included repair rounds after initial grading. The dashboard records the attempts separately.'),('Other runs','GPT-5.6 Sol Pro scored 37. Other runs of GPT-5.6 Sol scored 30 and 28. Muse Spark 1.1 scored 26, DeepSeek V4 Pro scored 19 and Grok 4.5 scored 13.')],system='Claude Fable 5, GPT-5.6 Sol, Kimi K3, GPT-5.6 Sol Pro, Muse Spark 1.1, DeepSeek V4 Pro, Grok 4.5')
# The June snapshot separates original work, variants, joint work and formalization.
ep=dict(re.findall(r'(?ms)^- number: "(\d+)".*?^  tags: (\[[^\n]*\])',read('ep.yaml')))
wiki=project('teorth/erdosproblems/wiki/AI-contributions-to-Erd%C5%91s-problems')
eprows={}
for line in read('erdoswiki.md').splitlines():
 if line.startswith('| Problem '):columns=[s.strip() for s in line.strip(' |').split('|')];continue
 if not line.startswith('| [[') or 'Jun, 2026' not in line:continue
 values=[v.strip() for v in line.strip(' |').split('|')]
 entry=dict(zip(columns,values))
 hit=re.search(r'(\d+) Jun, 2026',entry['Date'])
 if not hit:continue
 day='2026-06-%02d'%int(hit[1])
 no=re.search(r'\d+',entry['Problem'])[0]
 system=entry['AI systems']
 if system=='Unspecified':continue
 outcome=re.sub(r'^[^a-zA-Z]+','',entry.get('Outcome','Formalization of an existing proof'))
 if 'Literature' in entry and 'literature' not in outcome.lower():outcome+=' with a literature match'
 author=entry.get('Humans','')
 if no not in eprows:eprows[no]=[]
 eprows[no].append((day,system,outcome,author))
for no,entries in eprows.items():
 latest=max(x[0] for x in entries)
 tags=json.loads(ep.get(no,'[]'))
 labs=sorted({lab for _,s,_,_ in entries for lab in labnames(s)})
 if len(labs)>1 and 'Other systems' in labs:labs.remove('Other systems')
 refs=[ref('Erdős Problems · problem '+no,'https://www.erdosproblems.com/'+no),ref('AI contributions to Erdős problems · June archive',wiki)]
 kind='Formalization' if all(x[2].startswith('Formalization') for x in entries) else 'Research'
 title='Erdős problem '+no+(' — '+', '.join(tags[:2]) if tags else '')
 rec=add('erdos-'+no,latest,labs,title,'',kind,refs,topic=field(' '.join(tags)) or 'combinatorics',origin='Erdős Problems',hasLean=kind=='Formalization' or any('Lean' in x[2] for x in entries))
 for dt,ai,outcome,author in sorted(entries,reverse=True):
  report(rec,outcome,ai+(' with '+author if author else '')+' ('+str(int(dt[-2:]))+' June 2026).')
 rec['desc']=rec['sections'][0][0]+'. '+rec['sections'][0][1]
 rec['system']=' · '.join(dict.fromkeys(x[1] for x in entries))
notes=dict(s.split('|',1) for s in """etapowers|The collection traces parity questions for partition numbers through the arithmetic of powers of the Dedekind eta function.
tasepschubert|The proof connects a random particle process on a ring with positivity in a family of Schubert polynomials.
kpzjtgravity|This formalization relates a stochastic growth equation on a domain with boundaries to a two-dimensional theory of gravity.
eulerianmodularity|When can an Eulerian series be treated as a modular form? The project translates Ken Ono’s work on this question into Lean.
analyticrankexpdecay|The estimates concern how quickly the proportion of quadratic twists with large analytic rank falls as the rank threshold increases.
newmanparity|The formalization studies how to prescribe whether partition counts are even or odd.
erhtotallyreal|The proof treats zeros of Dedekind zeta functions attached to totally real number fields. Three earlier theorems enter the Lean project as assumptions.
stableadams|This development translates Theorem 5.12 of Kitchloo into Lean, working at one prime at a time.
mordell|A smooth projective curve of genus at least two over a number field has only finitely many rational points. The project follows the Bombieri–Vojta approach.
supersingularcongruences|The project formalizes congruences from Ken Ono’s work linking modular forms with chromatic homotopy theory.
lognarayana|The question concerns when a transformation of a sequence preserves log-concavity and how that property governs counts in stack sorting.
higherdyson3|Three related projects formalize the use of elliptic corrections to study modular behavior in generating functions for partition ranks.
clusteralgebras|The project brings foundational results on cluster algebras into Lean. These algebras use a rule called mutation to pass between sets of generators.
riemannjensen|This project translates a criterion for the generalized Riemann hypothesis into the language of roots of families of polynomials.
ternarypoly|The proof concerns relations between polynomials in three variables and integrals associated with cusp forms.
collatzpositivedensity|The formalization gives an explicit positive lower bound on the proportion of starting integers that reach 1 within a logarithmic number of steps. The conjecture for every starting value remains separate.
bsdtamagawa|The project considers local factors in the Birch and Swinnerton-Dyer formula from a statistical perspective.
bondalthomsen|The Lean development studies when the objects in a Bondal–Thomsen collection form an exceptional collection.
cyclecutoff|Neighboring positions on a ring exchange their contents at random. The cutoff phenomenon describes a sharp transition to an almost uniform shuffle.
browningsawin|The coefficients defining the hypersurface are chosen from two signs. The Lean development studies a conjecture about this random family.
hjo|The argument translates geometric information about the equation Xᵃ = Yᵇ into identities for infinite series and products.
zetazerosv2|A second formal development studies the proportion of zeta zeros that occur with multiplicity one on the critical line.
partitionzheng|Qi-Yang Zheng’s bound guarantees at least a constant times √N odd partition numbers among indices up to N, for sufficiently large N.
partitionparity|The project studies even and odd values of the partition function when its argument follows a quadratic progression.
zerofree|The problem asks which columns of a symmetric group’s character table contain no zero entries.
lyonswhite|The project examines how changes in jump rates affect distances from equilibrium in continuous-time random walks.
evenexponentdihedralmonotonicity|For random walks on symmetry groups of regular polygons, the proof studies how increasing jump rates changes distances measured with even exponents.
paucity|The formal proof establishes a counting estimate comparing families of triangles with vertices on a lattice.
primegapslib|This development formalizes results about the recurring appearance of primes separated by a bounded distance.
berkovichuncu|A bijection pairs the two sets of partitions counted by the theorem and explains why their counts agree.
rra3|The argument uses point counts on curves to obtain new identities relating infinite series and products.
qbinomialtrace|The question extends Gaussian binomial coefficients beyond their usual integer parameters. The project formalizes a conjecture of Han and Xiong.
recordcompositions|This work uses noncommutative symmetric functions to describe how record values divide alternating permutations into blocks.
tanarctan|Start with the inverse tangents of the integers from 1 through n, add them, then take the tangent. The paper studies how often this gives an integer.
partitionelliptic|The formalization relates the arithmetic of integer partitions to elliptic curves.
rogersramanujan|The Lean project develops identities between infinite sums and products and includes companion materials for the proofs.
zetah123|The formalization treats three hypotheses on sums of powers of polynomials whose coefficients lie in a finite field.
kaprekar4|Arrange the same four digits in decreasing and increasing order and subtract the two numbers. The result describes what happens when this operation is repeated in odd bases.
challenge3|The work studies which roots dominate a polynomial family arising from integer partitions.
andrewsdharproblem|This formal development addresses a counting question posed by Andrews and Dhar about ways to write an integer as a sum of positive integers.""".splitlines())
for n,desc in notes.items():rows['axiom-'+n]['desc']=desc
rows['axiom-etapowers']['name']='Partition parity and powers of the eta function'
rows['axiom-mordell']['name']='Faltings’ theorem on rational points'
rows['axiom-erhtotallyreal']['name']='A conditional formalization of the extended Riemann hypothesis for totally real fields'
rows['axiom-hjo']['name']='Rogers–Ramanujan identities from the geometry of Xᵃ = Yᵇ'
rows['axiom-rra3']['name']='Modularity of point counts and new Rogers–Ramanujan identities'
rows['axiom-latenterror']['desc']='The project studies estimation in a high-dimensional model whose common factors cannot be observed directly.'
rows['axiom-principalcomponenterror']['desc']='The project formalizes estimates for the error in the directions of sample principal components in a latent factor model.'
mgroup['386']['topic']='algebraic-number-theory'
mgroup['379']['name']='Sunflowers, matrix multiplication and the geometry of tensors'
mgroup['379']['desc']='The group includes a proposed exponential bound for sunflowers, a result on the exponent of matrix multiplication and a study of finite Fourier transforms.'
for rec in rows.values():
 if len(rec['labs'])>1 and 'Other systems' in rec['labs']:rec['labs'].remove('Other systems')
 if rec['id'].endswith('-listing'):rec['kind']='Reading list'
 if rec.get('state') and rec.get('origin')!='Erdős Problems':
  for section in rec['sections']:
   section[1]=section[1].replace('by us','by the cataloguers').replace('our check','the catalogue check').replace('we have not','the cataloguers have not').replace('we did not','the cataloguers did not')
# Stable metadata for source attribution and search.
aliases={'deepmind':'Google DeepMind','openai':'OpenAI','claude':'Anthropic'}
for item in rows.values():
 if item['topic'] and item['topic'] not in topics:raise ValueError(item['topic'])
 if item['link'] and item['link'] not in topics:raise ValueError(item['link'])
 for title,url,*etc in item['refs']+item.get('papers',[]):
  assert urlparse(url).scheme in ['http','https'] and urlparse(url).netloc,(item['id'],url)
 if item.get('origin')=='OpenAI mathematics collection':item['source']='OpenAI'
 elif item.get('origin') in item['labs'] or item.get('origin')=='Google DeepMind and Google Research':item['source']=item['origin']
 elif item.get('origin')=='Post-Cutoff':item['source']='Post-Cutoff'
 if item.get('repo') and not item['desc']:item['desc']=''
 if item.get('pc') and item['kind']=='Reading list':item['labs']=[]
 if item.get('pc') and item['kind']!='Reading list' and not item['labs']:raise ValueError(item)
 if item.get('papers'):assert all(p[0] for p in item['papers'])
records=sorted(rows.values(),key=lambda x:(x['date'],x['kind']!='Reading list',bool(x.get('link')),bool(x.get('origin')),bool(x.get('papers'))),reverse=True)
print('Snapshot records',len(records),'Erdős',len(eprows),'By type',Counter(r['kind']for r in records))
print('Organization tags',Counter(x for r in records for x in r['labs']))
print('Months',Counter(r['date'][:7]for r in records))
print('Links',len(set(a[1]for r in records for a in r['refs']+r.get('papers',[]))))
def encode(o):return json.dumps(o,separators=(',',':'),ensure_ascii=False).encode()
def emit(k,o):Path('public/data/'+k+'.bin').write_bytes(gzip.compress(encode(o),compresslevel=8,mtime=0))
# Two independent requests keep the home page and normal encyclopedia articles lightweight.
work = [{k:v for k,v in r.items() if v and k not in ('refs','papers','sections','pc','since')} for r in records]
references = {r['id']:{k:v for k,v in r.items() if k in ('refs','papers','sections','pc','since')} for r in records}
# Merge reviewed post-snapshot entries before writing either output.
from recent_updates import merge, load_updates, today
work, references = merge(work, references, load_updates(), topics, today())
print('Final records',len(work))
emit('work',work)
emit('references',references)
