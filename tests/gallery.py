"""Exercise the live 3D gallery with a browser, keyboard, mouse and two touches."""
from math import dist
from time import monotonic
from urllib.parse import urlparse
from playwright.sync_api import expect
from preview import p, q, browser, base, goto, end, wait, size, errors

cases = [
    ('circles-in-a-circle', 'pythagorean-theorem', [(0, 'intersect in a circle'), (3, 'one point'), (6, 'separate')]),
    ('transverse-line', 'chord-geometry', [(0, 'diameter'), (2.4, '6.4'), (4, 'tangent'), (5, 'misses')]),
    ('orange', 'parity-mathematics', [(2, '2 black + 2 white'), (7, '25 black + 24 white'), (13, '85 black + 84 white')]),
    ('yellow-red-blue', 'bezier-curve', [(0, 'starts'), (.5, '50%'), (1, 'reaches')]),
    ('delicate-tension', 'slope', [(-45, '−1'), (0, 'zero'), (45, '= 1'), (90, 'undefined')]),
    ('upward', 'area-of-a-circle', [(0, '0%'), (90, 'one fourth'), (180, 'half'), (360, '100%')]),
]

# Read the position of the actual camera just before each screen draw.
observe = """async ()=>{
  const {Scene,Vector3}=await import('/studio/three.js')
  const before=Scene.prototype.onBeforeRender
  window.views=[]
  Scene.prototype.onBeforeRender=function(renderer,scene,eye,...other){
    if(eye.isPerspectiveCamera&&!renderer.getRenderTarget()){
      const center=new Vector3((203.2-221)*10/402,(218-205.6)*10/402,88*10/402).project(eye)
      window.views.push({p:eye.position.toArray(),q:eye.quaternion.toArray(),fov:eye.fov,
        xy:[(1+center.x)/2,(1-center.y)/2],ortho:eye.projectionMatrix.elements[15]===1})
    }
    return before.call(this,renderer,scene,eye,...other)
  }
}"""


def view(page=p):
    return page.evaluate('window.views.at(-1)')


def until(page, predicate, timeout=12):
    # Poll through Playwright without evaluating a string inside the page's CSP.
    deadline = monotonic() + timeout
    while not predicate():
        if monotonic() > deadline:
            raise AssertionError(('Timed out in gallery', page.url, page.viewport_size))
        page.wait_for_timeout(50)


def ok(page=p):
    result = page.evaluate("""()=>{
      const rect=e=>e.getBoundingClientRect(), failures=[]
      if(document.documentElement.scrollWidth>innerWidth+1)failures.push('overflow')
      for(const selector of ['header nav','.g-works','.g-depth','.g-enter','.g-caption','.g-source',
          '.g-question','.g-tools','.g-experiment','.g-leave','.g-lift','.g-pad']){
        const el=document.querySelector(selector)
        if(!el || !el.offsetWidth)continue
        const box=rect(el)
        if(box.left< -1||box.right>innerWidth+1) failures.push(selector)
      }
      for(const [a,b] of [['.g-works','.g-depth'],['.g-question','.g-tools'],['.g-leave','.g-tools'],
                         ['.g-depth','.g-enter'],['.g-experiment','.g-depth'],['.g-works','.g-enter'],
                         ['.g-close','.g-tools']]){
        const u=rect(document.querySelector(a)),v=rect(document.querySelector(b))
        if(Math.min(u.bottom,v.bottom)-Math.max(u.top,v.top)>1 &&
           Math.min(u.right,v.right)-Math.max(u.left,v.left)>1)failures.push(a+' and '+b)
      }
      return failures
    }""")
    assert not result, (page.url, page.viewport_size, result)


def frame(page=p):
    page.locator('.g-ready canvas').wait_for()
    until(page, lambda: view(page))


def walk(page=p):
    page.locator('.g-enter').click()
    until(page, lambda: view(page)['fov'] >= 68)
    assert page.locator('.inside').is_visible()
    ok(page)


def hold(key, ms=340):
    p.keyboard.down(key)
    p.wait_for_timeout(ms)
    p.keyboard.up(key)
    p.wait_for_timeout(180)


def test_desktop():
    goto('/')
    assert not p.evaluate("""performance.getEntriesByType('resource').some(r=>r.name.includes('/studio/'))""")
    p.evaluate(observe)
    q('a[data-mode="gallery"]').click()
    frame()
    assert q('.g-works a').count() == len(cases)
    until(p, lambda: q('.g-works img').evaluate_all("imgs=>imgs.every(img=>img.naturalWidth>0)"))
    assert q('header [aria-current]').inner_text() == 'Gallery'
    ok()
    first = view()
    canvas = q('.g-view')
    box = canvas.bounding_box()
    canvas.click(position={'x': first['xy'][0]*box['width'], 'y': first['xy'][1]*box['height']})
    q('.g-experiment').wait_for()
    q('#g-param').fill('3')
    q('.g-reading').click()
    wait()
    assert p.url.endswith('/read/pythagorean-theorem')
    p.go_back()
    q('.g-experiment').wait_for()
    assert q('#g-param').input_value() == '3'
    p.keyboard.press('Escape')
    q('.g-experiment').wait_for(state='hidden')
    q('[data-depth="0"]').click()
    until(p, lambda: view()['ortho'])
    q('[data-depth="1"]').click()
    until(p, lambda: not view()['ortho'])
    p.mouse.move(680, 455)
    p.mouse.down()
    p.mouse.move(881, 481, steps=4)
    p.mouse.up()
    assert dist(view()['q'], first['q']) > .12
    before = view()
    p.mouse.wheel(0, -316)
    until(p, lambda: dist(view()['p'], [0,0,0]) < dist(before['p'], [0,0,0])*.9)
    q('.g-reset').click()
    p.wait_for_timeout(220)
    assert dist(view()['q'], first['q']) < .01
    q('.g-full').click()
    until(p, lambda: p.evaluate("!!(document.fullscreenElement || document.querySelector('.expanded'))"))
    q('.g-full').click()
    until(p, lambda: p.evaluate("!document.fullscreenElement&&!document.querySelector('.expanded')"))
    for i, (slug, article, checks) in enumerate(cases):
        q('.g-works a').nth(i).click()
        q(f'.g-works [href="/gallery/{slug}"][aria-current]').wait_for()
        assert p.url.endswith('/gallery/'+slug)
        assert urlparse(q('.g-source').get_attribute('href')).scheme == 'https'
        assert q('h1').inner_text() == q('.g-works [aria-current] img').get_attribute('alt')
        q('.g-question').click()
        assert q('.g-reading').get_attribute('href') == '/read/'+article
        for value, expected in checks:
            q('#g-param').fill(str(value))
            expect(q('.g-result')).to_contain_text(expected)
            ok()
        q('.g-close').click()
        walk()
        before = view()
        hold('e')
        assert view()['p'][1] > before['p'][1]+.08
        hold('q')
        q('.g-reset').click()
        p.wait_for_timeout(160)
        assert dist(view()['p'],before['p']) < .02
        hold('w')
        assert dist(view()['p'],before['p']) > .2
        if not i:
            hold('a')
            mid = view()
            hold('ArrowRight')
            assert dist(view()['q'],mid['q']) > .025
            p.keyboard.press('Escape')
        else:
            q('.g-leave').click()
        q('.inside').wait_for(state='detached')
        assert not q('body>header').evaluate('h=>h.inert')
        print(slug, 'study and walk passed')
    for width,height in [(320,568),(360,640),(390,844),(593,352),(768,1024),(820,1180),(932,430),(1024,768),(1030,700),(1366,768),(1920,1080)]:
        size(width,height)
        ok()
        q('.g-question').click()
        ok()
        q('.g-close').click()
    size(1366)
    q('[data-mode=network]').click()
    wait()
    assert not q('.g-view').count() and q('canvas.space').count()==1
    p.go_back()
    frame()
    assert q('.g-caption h1').inner_text()=='Upward'


def test_touch():
    phone=browser.new_page(viewport={'width':390,'height':844},is_mobile=True,has_touch=True,reduced_motion='reduce')
    phone.on('pageerror',lambda e:errors.append(str(e)))
    phone.on('console',lambda m:errors.append(m.text) if m.type=='error' else None)
    phone.on('requestfailed',lambda r:errors.append((r.url,r.failure)) if '/studio/' in r.url else None)
    pending=[]
    phone.route('**/data/atlas.bin',lambda route:pending.append(route))
    phone.goto(base+'/')
    phone.evaluate(observe)
    phone.locator('[data-mode=gallery]').tap()
    frame(phone)
    walk(phone)
    assert len(pending)==1 and not phone.locator('body.ready').count()
    pending.pop().continue_()
    phone.locator('body.ready').wait_for()
    assert phone.locator('.gallery.inside').is_visible()
    box=phone.locator('.g-pad').bounding_box()
    assert box
    x,y=box['x']+box['width']/2,box['y']+box['height']/2
    cdp=phone.context.new_cdp_session(phone)
    def touch(name,pts):
        cdp.send('Input.dispatchTouchEvent',dict(type=name,touchPoints=[dict(x=X,y=Y,id=i) for i,(X,Y) in enumerate(pts)]))
    before=view(phone)
    touch('touchStart',[(x,y)])
    touch('touchMove',[(x,y-25)])
    phone.wait_for_timeout(290)
    touch('touchStart',[(x,y-25),(211,331)])
    touch('touchMove',[(x,y-25),(288,364)])
    phone.wait_for_timeout(240)
    touch('touchEnd',[])
    phone.wait_for_timeout(200)
    current=view(phone)
    assert dist(before['p'],current['p'])>.15 and dist(before['q'],current['q'])>.04,(before,current)
    phone.set_viewport_size({'width':844,'height':390})
    phone.wait_for_timeout(200)
    ok(phone)
    up=phone.locator('[data-rise="1"]').bounding_box()
    touch('touchStart',[(up['x']+22,up['y']+22)])
    phone.wait_for_timeout(330)
    touch('touchEnd',[])
    phone.wait_for_timeout(190)
    assert view(phone)['p'][1]>current['p'][1]+.15
    phone.locator('.g-leave').tap()
    phone.locator('.g-enter').wait_for()
    phone.close()
    print('Early entry, late atlas, mobile joystick, simultaneous look, rotation and elevation passed')


def test_software():
    page=browser.new_page(viewport={'width':960,'height':684},reduced_motion='reduce')
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.add_init_script("""const get=HTMLCanvasElement.prototype.getContext
        HTMLCanvasElement.prototype.getContext=function(k,...args){
            return k==='webgl2'?null:get.call(this,k,...args)
        }""")
    page.goto(base+'/gallery/orange')
    page.wait_for_selector('.gallery.g-ready')
    def signature():
        return page.locator('canvas').evaluate("""canvas=>{
          const data=canvas.getContext('2d').getImageData(0,0,canvas.width,canvas.height).data
          let total=0,dark=0
          for(let i=0;i<data.length;i+=268){total+=data[i];if(data[i]<105)dark++}
          return [total,dark]
        }""")
    assert signature()[1]>20
    page.locator('.g-question').click()
    page.locator('#g-param').fill('8')
    assert '32 black + 32 white' in page.locator('.g-result').inner_text()
    page.locator('.g-close').click()
    page.locator('.g-works a').first.click()
    page.locator('.g-enter').click()
    page.locator('.inside').wait_for()
    page.wait_for_timeout(340)
    before=signature()
    page.keyboard.down('Shift')
    page.keyboard.down('w')
    expect(page.locator('.g-leave span')).not_to_have_text('Circles in a Circle',timeout=9000)
    page.keyboard.up('w')
    page.keyboard.up('Shift')
    page.wait_for_timeout(300)
    assert signature()!=before
    next_work=page.locator('.g-leave span').text_content()
    page.locator('.g-leave').click()
    page.locator('.g-enter').wait_for()
    assert page.locator('.g-caption h1').inner_text()==next_work
    page.close()
    print('Software renderer crossed the gallery and opened', next_work)


try:
    test_desktop()
    test_touch()
    test_software()
    assert not errors,errors
    print('Gallery passed',base)
finally:
    end()
