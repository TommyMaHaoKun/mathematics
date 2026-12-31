"""Exercise the shipped graph, camera controls, topic directories and history."""
import gzip
import json
from preview import p, q, goto, wait, end, errors, root, base, size

atlas = json.load(gzip.open(root / 'public/data/atlas.bin'))
items = {x['id']: x for x in atlas['items']}
edges = {tuple(sorted((k, j))) for k, x in items.items()
         for field in ('pre', 'children', 'rel') for j in x.get(field, []) if k != j}
degree = lambda k: sum(k in pair for pair in edges)

def click(selector):
    q(selector).first.click()
    wait()

def back():
    p.go_back()
    wait()

def position():
    return p.evaluate('window.projected')

def draw_network():
    goto('/network/fourier-analysis')
    assert q('canvas.space').is_visible()
    assert q('.inspector .topic-link').count() == degree('fourier-analysis')
    assert q('.selection h1').inner_text() == 'Fourier analysis'

goto('/topics/counting')
assert p.url.endswith('/read/counting')
assert q('.directory .topic-link').count() == len(items['counting']['children'])
goto('/read/statistics')
assert q('.directory .topic-link').count() == len(items['statistics']['children'])
q('.directory .filter').fill('beta finance')
assert q('.directory .topic-link:visible').count() == 1
click('.directory .topic-link:visible')
assert p.url.endswith('/read/beta-finance')
assert q('.directory [aria-current]').inner_text() == 'Beta (finance)'
back()
assert p.url.endswith('/read/statistics')
assert q('.directory .filter').input_value() == 'beta finance'
q('.directory .filter').fill('')
q('.topic-list').evaluate('e=>e.scrollTop=1600')
click('.pageback a:last-child')
back()
assert abs(q('.topic-list').evaluate('e=>e.scrollTop')-1600) < 2
goto('/read/beta-finance')
click('[data-mode="tree"]')
assert p.url.endswith('/tree/statistics')
assert q('.feature h1').inner_text() == q('.subject.active').inner_text() == 'Statistics'
goto('/tree/beta-finance')
assert p.url.endswith('/tree/statistics')
click('[data-mode="path"]')
assert q('.before .step').count() == len(items['statistics']['pre'])
assert q('.after .step').count()
q('.directory .filter').fill('beta finance')
click('.directory .topic-link:visible')
assert q('.steps').count() == 0
assert q('.paths .feature h1').inner_text() == items['beta-finance']['name']
assert q('.paths .read-link').get_attribute('href') == '/read/beta-finance'
click('.pageback a:first-child')
assert p.url.endswith('/path/statistics')
print('Article and prerequisite navigation passed')

# Observe the renderer at the canvas boundary without exporting application state.
p.add_init_script("""
const gl=WebGLRenderingContext.prototype
const arrays=gl.drawArrays, elements=gl.drawElements, upload=gl.bufferData
window.draws=[]
gl.drawArrays=function(mode,start,count){
 if(mode===this.POINTS)draws.push(['points',count])
 return arrays.apply(this,arguments)
}
gl.drawElements=function(mode,count){
 if(mode===this.LINES)draws.push(['lines',count])
 return elements.apply(this,arguments)
}
gl.bufferData=function(target,data){
 if(target===this.ARRAY_BUFFER && data instanceof Float32Array)window.projected=Array.from(data.slice(0,21))
 return upload.apply(this,arguments)
}
""")
draw_network()
report = p.evaluate("""async () => {
 const {buildNetwork}=await import('/network.js')
 const response=await fetch('/data/atlas.bin')
 const {items,groups}=await new Response(response.body.pipeThrough(new DecompressionStream('gzip'))).json()
 const g=buildNetwork(items,groups),visited=new Set([0])
 for(const i of visited)for(const j of g.neighbors[i])visited.add(j)
 const unique=new Set()
 for(const arr of [g.local,g.cross])for(let i=0;i<arr.length;i+=2){
  const a=arr[i],b=arr[i+1]
  if(a===b||!g.neighbors[a].includes(b)||!g.neighbors[b].includes(a))throw Error('Invalid edge')
  unique.add(Math.min(a,b)*items.length+Math.max(a,b))
 }
 const count=g.index.get('counting'),[x,y,z]=g.nodes[count].pos
 const {width:w,height:h}=document.querySelector('.space').getBoundingClientRect()
 const scale=Math.min(w/2.98,(h-42)/1.97)*4/(4-z)
 return {nodes:g.nodes.length,reachable:visited.size,unique:unique.size,edges:(g.local.length+g.cross.length)/2,
         distinct:new Set(g.nodes.map(n=>n.pos.join(','))).size, point:[w/2+x*scale,h/2+4+y*scale],draws:draws.slice(-3)}
}""")
assert report['nodes'] == report['distinct'] == report['reachable'] == len(items), report
assert report['unique'] == report['edges'] == len(edges), report
assert sum(n for kind,n in report['draws'] if kind=='lines') == 2*len(edges), report
assert report['draws'][-1] == ['points', len(items)]
print('Full WebGL graph', report)
bbox = q('.space').bounding_box()
start = position()
x, y = bbox['x']+bbox['width']*.5, bbox['y']+bbox['height']*.5
p.mouse.move(x, y)
p.mouse.wheel(0,-230)
p.wait_for_function('before=>window.projected[2]>before',arg=start[2])
magnified = position()
p.mouse.down()
p.mouse.move(x+140,y+50,steps=5)
p.mouse.up()
wait()
assert position()[0] != magnified[0] and p.url.endswith('/network/fourier-analysis')
click('[data-tool="reset"]')
assert start == position()
px,py=report['point']
p.mouse.click(bbox['x']+px,bbox['y']+py)
wait()
assert p.url.endswith('/network/counting'), p.url
assert q('.selection h1').inner_text() == 'Counting'
click('[data-tool="in"]')
prev = position()
p.keyboard.press('Control+k')
assert q('#locate').evaluate('e=>document.activeElement===e')
q('#locate').fill('beta finance')
q('#locate').press('Enter')
wait()
assert p.url.endswith('/network/beta-finance')
assert q('.inspector .topic-link').count()+1 == degree('beta-finance')
back()
assert p.url.endswith('/network/counting') and prev == position()
q('#locate').fill('fractions')
q('#locate').press('ArrowDown')
p.keyboard.press('Enter')
wait()
assert p.url.endswith('/network/fractions'), p.url
click('.inspector .read-link')
assert p.url.endswith('/read/fractions')
back()
assert p.url.endswith('/network/fractions')
size(390,844)
q('#locate').fill('statistics')
click('#suggestions a')
assert p.url.endswith('/network/statistics')
assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
print('Picking, zoom, rotation, history, mobile and search passed')
p.add_init_script("""
const context=HTMLCanvasElement.prototype.getContext
HTMLCanvasElement.prototype.getContext=function(name,...args){
 return name==='webgl'?null:context.call(this,name,...args)
}
""")
draw_network()
assert q('.space').evaluate("c=>c.getContext('2d').getImageData(0,0,c.width,c.height).data.some(n=>n>0)")
q('#locate').fill('addition')
q('#locate').press('Enter')
wait()
assert p.url.endswith('/network/addition')
print('Software renderer passed', base)
end()
assert not errors,errors
