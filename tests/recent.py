"""Navigate the published archive, article links and search on wide and small screens."""
from preview import *
p.set_default_timeout(20000)
def count():
    return q('.recent-list .report').count()
def choose(name,value):
    q('select[aria-label="'+name+'"]').select_option(value)
def click(s):
    q(s).first.click()
    wait()
def fits():
    assert p.evaluate('document.documentElement.scrollWidth-innerWidth')<=1, p.url
goto('/recent')
assert count()==36
goto('/recent?org=OpenAI&type=company')
q('.work-tools input').fill('Synthetic arithmetic cohomology')
assert q('a[href^="/recent/openai-387"]').count()==1
click('a[href^="/recent/openai-387"]')
assert q('.work-text .sources').first.locator('a').count()==8
assert q('.work-text a[href="https://math.mit.edu/~drew/full-bsd/"]').count()==1
assert 'Birch and Swinnerton-Dyer' in p.title()
fits()
goto('/recent')
choose('All organizations','OpenAI')
choose('All months','2026-12')
choose('All types','company')
search=q('.work-tools input')
search.fill('Birch')
assert q('a[href^="/recent/openai-386"]').count()==1
before=p.url
click('a[href^="/recent/openai-386"]')
assert q('.work-text .sources').first.locator('a').count()==4
assert q('.work-meta').inner_text().startswith('OpenAI')
fits()
click('.record .pageback a')
assert p.url==before and search.input_value()=='Birch'
search.fill('No such work 42qyz')
assert count()==0 and q('.recent-list').inner_text()=='No matching topics.'
search.fill('')
choose('All months','')
choose('All organizations','Google')
assert count()>=9
search.fill('Cogentic')
assert count()>=6
search.fill('PaperLib')
click('.report')
assert q('.work-text .sources a').count()>30
goto('/recent?org=Anthropic&month=2026-09')
search.fill('fermat')
assert count()>=1
click('.report')
assert 'Anthropic' in q('.work-meta').inner_text()
goto('/recent?month=2026-06')
click('.work-all')
assert count()>=50
fits()
choose('All months','')
choose('All types','Reading list')
assert count()>20
click('.report')
assert q('.work-text .sources a').first.get_attribute('href').startswith('https://')
for w in (320,390,768,1024,1440):
    size(w)
    goto('/recent?org=Google')
    fits()
    click('.report')
    fits()
    p.go_back()
    wait()
    assert q('select').first.input_value()=='Google'

    goto('/recent/2026-12-29-anonymous-lean-langlands-reciprocity-gln-grand-riemann-hypothesis')
    assert q('.work-meta .work-tag').all_inner_texts()==['Other systems','Research','Pending review','Not disclosed']
    assert q('.work-tag').first.evaluate('(el)=>getComputedStyle(el).borderRadius')=='999px'
    assert q('.work-tag').first.evaluate('(el)=>getComputedStyle(el).backgroundColor')=='rgb(228, 228, 225)'
    assert 'Review status follows' not in q('main').inner_text()
    assert q('.sidebar .desc').count()==0
    fits()
    print('Archive passed',w)
p.keyboard.press('Control+k')
q('#query').fill('PaperLib')
click('.matches a[href="/recent/google-formal-papers"]')
assert '/recent/google-formal-papers' in p.url
end()
assert not errors,errors
print('Recent work passed',base)
