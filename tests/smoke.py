from preview import *
def click(s):
 q(s).first.click()
 wait()
def nav(path):
 goto(path)
 assert not q('.retry').count()
 assert 'Topic not found' not in q('body').inner_text(),path
def search(s):
 p.keyboard.press('Control+k')
 q('#query').fill(s)
 q('.matches a').first.wait_for()
 p.keyboard.press('Enter')
 wait()
def ok():
 diff=p.evaluate('document.documentElement.scrollWidth-innerWidth')
 assert diff<=1,(p.url,diff)
 assert p.evaluate("!Array.from(document.querySelectorAll('svg path')).some(e=>/NaN|undefined/.test(e.getAttribute('d')))")
nav('/')
ok()
assert q('.field').count()==12
click('a.field[href="/tree/counting"]')
assert q('h1').inner_text()=='Counting'
click('.read-link')
assert q('h1').inner_text()=='Counting'
q('input[type=range]').press('End')
assert q('.figure circle').count()==20
click('a[data-mode=path]')
click('.after a[href="/path/addition"]')
assert q('h1').inner_text()=='Addition'
click('a[data-mode=network]')
q('#locate').fill('fractions')
q('#locate').press('Enter')
wait()
assert p.url.endswith('/network/fractions')
click('.inspector .read-link')
assert '/read/' in p.url
search('pythagorean theorem')
assert p.url.endswith('/read/pythagorean-theorem') and q('.prose math').count()>0,p.url
q('details summary').first.click()
assert q('details[open]').count()==1
click('.sidebar a[href="/read/proof-by-similarity"]')
assert q('.reader').inner_text().find('cp')!=-1
q('#variable').press("End")
ok()
nav('/read/proof-by-rearrangement')
assert q('.essay').count()==1
nav('/recent')
assert q('.report').count()>=5
q('input[aria-label="Search recent work"]').fill('Formalizing the Poincaré conjecture')
click('.report[href^="/recent/poincare-formalization"]')
click('.sidebar a[href="/read/poincare-formalization"]')
assert q('.sources a').count()>=2
nav('/research')
assert q('a.msc').count()==63
click('a[href="/research/42-XX"]')
click('a[href="/research/42Axx"]')
click('a[href="/research/42A38"]')
assert q('h1').inner_text()
nav('/index?letter=L')
click('a[href="/read/lebesgue-integral"]')
nav('/read/fourier-analysis')
q('.filter').fill('transform')
assert q('.topic-link:visible').count()>=2
click('.topic-link[href="/read/fourier-transform"]')
assert q('article.story').count()
nav('/read/fourier-analysis')
s=q('.figure').inner_html()
q('#variable').press('End')
assert s!=q('.figure').inner_html()
p.reload()
wait()
assert q('.figure svg').count()
for width in [320,390,768,1024,1440]:
 size(width)
 for path in ['/','/tree/counting','/path/addition','/network/fourier-analysis','/network/invariant-subspace-counterexample','/read/pythagorean-theorem','/read/addition','/read/heat-equation','/recent']:
  nav(path)
  ok()
  if q('details').count():
   p.evaluate("document.querySelectorAll('details').forEach(el=>el.open=true)")
   ok()
 print('Viewport passed',width)
print('Flow passed',base)
end()
assert not errors,errors
