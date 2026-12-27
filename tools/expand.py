"""Collect additional explanatory sections for entries with the shortest leads."""
from collect import *
from pathlib import Path
import gzip
root=Path('public/data')
db={k:v for f in root.glob('p*.bin') for k,v in json.load(gzip.open(f)).items()}
names={x['id']:x.get('wiki',x['name']) for x in json.load(gzip.open(root/'atlas.bin'))['items']}
extra=[k for k,v in db.items() if not v['original'] and not v['sections'] and len(re.sub('<[^>]*>','',v['intro']).strip())<150]
extra+=['natural-logarithm','matrix-mathematics','vector-space','quadratic-equation','trigonometric-functions','complex-number','set-mathematics','euclidean-distance','factorial','binomial-coefficient','circle','permutation','eulers-formula','power-series','taylors-theorem','taylor-series','mean-value-theorem','chain-rule','limit-of-a-function','e-mathematical-constant','prime-number-theorem','cauchys-integral-formula','normal-distribution','bayesian-inference','group-mathematics','probability-space','fibonacci-sequence','newtons-method','eigenvalues-and-eigenvectors','cayley-hamilton-theorem','real-number','rational-number','gradient-descent','sample-space','expectation','partial-differential-equation','cotangent','sine-and-cosine','sphere','riemann-zeta-function','lagrange-multiplier','lebesgue-integral','lebesgue-measure','riemann-integral','triangle-inequality','area','distance','angle','triangle','square','decimal-separator','integers','subitizing','number','pigeonhole-principle']
for idx,k in enumerate(dict.fromkeys(extra)):
 if k not in names or db[k]['sections']:continue
 t=names[k]
 if not safe_title(t):continue
 f=base/'full'/(dest(t).stem+'.html')
 if f.exists():continue
 r=download('https://en.wikipedia.org/wiki/'+requests.utils.quote(t.replace(' ','_')))
 if r and r.ok:f.write_bytes(r.content)
 if idx%12==0:print(idx,t)
 time.sleep(.48)
print('complete')
