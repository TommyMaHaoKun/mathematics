"""Render the small painting selectors and WebGL-free browsing views from the local meshes."""
import base64
from pathlib import Path
import sys
import threading

from playwright.sync_api import sync_playwright
import serve

root = Path(__file__).resolve().parents[1] / 'public' / 'studio'
path = root / 'plates'
path.mkdir(exist_ok=True)
server = serve.ThreadingHTTPServer(('127.0.0.1', 0), serve.Static)
threading.Thread(target=server.serve_forever, daemon=True).start()
try:
    with sync_playwright() as pw:
        browser = pw.chromium.launch(headless=True)
        p = browser.new_page()
        errors = []
        p.on('pageerror', lambda e: errors.append(str(e)))
        p.on('console', lambda m: errors.append(m.text) if m.type == 'error' else None)
        p.goto('http://127.0.0.1:%d/' % server.server_port)
        p.wait_for_selector('body.ready')
        names = p.evaluate("""async ()=>{
          const {works}=await import('/studio/works.js')
          const {studio}=await import('/studio/light.js')
          const {bench}=await import('/studio/forms.js')
          const canvas=document.createElement('canvas')
          const engine=studio(canvas,canvas.getContext('webgl2',{antialias:true,alpha:false,preserveDrawingBuffer:true}))
          window.capture=(slug,depth,small)=>{
            const spec=works.find(x=>x.slug===slug), b=bench(engine,spec)
            spec.model(b)
            engine.tint(spec.tint)
            const width=small?156:Math.round(1060*spec.ratio), height=small?156:1060
            engine.draw({width,height,aspect:width/height,depth,zoom:1,
              yaw:spec.angle[0],pitch:spec.angle[1],aim:b.world(spec.frame.slice(0,2)),
              fit:small?Math.max(10.75,spec.ratio*8.9):11.76,offX:0,offY:0,live:false})
            const image=canvas.toDataURL('image/webp',small?.87:.83)
            b.dispose()
            engine.free()
            return image.split(',')[1]
          }
          return works.map(w=>w.slug)
        }""")
        for name in names:
            if len(sys.argv) > 1 and name not in sys.argv[1:]:
                continue
            for mode, depth, small in [('thumb', 0, True), ('flat', 0, False), ('space', 1, False)]:
                data = p.evaluate('options=>window.capture(...options)', [name, depth, small])
                assert not errors, errors
                (path / (name + '-' + mode + '.webp')).write_bytes(base64.b64decode(data))
            print(name)
        browser.close()
finally:
    server.shutdown()
    server.server_close()
