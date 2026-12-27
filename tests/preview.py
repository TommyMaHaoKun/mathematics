import sys,threading,os,time
from pathlib import Path
sys.stdout.reconfigure(encoding='utf-8')
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(root/'tools'))
if not os.getenv("TARGET_URL"):
 import serve
 server=serve.ThreadingHTTPServer(('127.0.0.1',0),serve.Static)
 threading.Thread(target=server.serve_forever,daemon=True).start()
 base="http://127.0.0.1:"+str(server.server_port)
else:base=os.environ['TARGET_URL'].rstrip('/')
pw=sync_playwright().start()
browser=pw.chromium.launch(headless=True)
p=browser.new_page(viewport={"width":1366,"height":860},device_scale_factor=1,reduced_motion='reduce')
p.set_default_timeout(20000 if os.getenv("TARGET_URL") else 5500)
errors=[]
def error(x):
 errors.append(str(x))
 print("ERROR",str(x)[:200])
p.on("pageerror",error)
p.on("console",lambda m:error(m.text) if m.type=='error' else None)
p.on("response",lambda r:error(f'{r.status} {r.url}') if r.status>=400 else None)
q=p.locator
def wait():
 q('body.ready main>div:not(.loader)').first.wait_for()
 q('.loader').first.wait_for(state='detached')
 p.evaluate('document.fonts.ready')
 p.wait_for_timeout(130)
def shot(name):
 p.screenshot(path=str(root/'tests/shots'/(name+'.png')))
def size(width,height=840):
 p.set_viewport_size({"width":width,"height":height})
 p.wait_for_timeout(120)
def goto(path):
 p.goto(base+path)
 wait()
def check(path,filename=None):
 goto(path)
 print(path, p.title(),p.evaluate('document.documentElement.scrollWidth - innerWidth'),q('body').inner_text()[:60])
 if filename:shot(filename)
def end():
 browser.close();pw.stop()
 if not os.getenv("TARGET_URL"):server.shutdown()
if __name__=='__main__':
 for path,filename in [('/','tree'),('/network/fourier-analysis','net'),('/read/fourier-analysis','folio'),('/path/fourier-analysis','path'),('/read/addition','add'),('/recent','recent'),('/read/pythagorean-theorem','pyth'),('/research','msc')]:
  check(path,filename)
 size(390,844)
 for path,filename in [('/','tree-m'),('/network/fourier-analysis','net-m'),('/read/fourier-analysis','folio-m'),('/path/fourier-analysis','path-m')]:
  check(path,filename)
 end()
 assert not errors,errors
