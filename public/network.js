// Field centers, depth, spread and color. Branches occupy distinct volumes within each field.
const fields=[
 [-1.13,-.08, .08,.15,'#ffce8f','counting'],
 [-.91, .18,-.24,.16,'#eeb588','addition'],
 [-.78,-.36,-.07,.31,'#dda9ff','number-theory'],
 [-.25,-.46, .18,.37,'#8cb5ff','group-theory'],
 [ .39,-.42,-.18,.44,'#68d6d5','euclidean-geometry'],
 [ .01, .02, .36,.36,'#ffcb8c','fourier-analysis'],
 [ .77,-.11, .37,.21,'#cde698','differential-equations'],
 [-.59, .46, .14,.32,'#f394a8','graph-theory'],
 [ .38, .48, .11,.38,'#83d7fc','statistics'],
 [ .93,-.35,-.34,.32,'#72e1be','topology'],
 [-.48, .03,-.37,.31,'#e89ad5','logic'],
 [ .96, .28,-.07,.31,'#c2b7ff','numerical-analysis']
]
const clamp=(n,lo,hi)=>Math.min(hi,Math.max(lo,n))
function random(id){
 let n=2166136261
 for(let i=0;i<id.length;i++)n=Math.imul(n^id.charCodeAt(i),16777619)
 return ()=>{n^=n<<13;n^=n>>>17;n^=n<<5;return (n>>>0)/4294967296}
}
export function buildNetwork(items,groups){
 const index=new Map(items.map((x,i)=>[x.id,i]))
 const branches=new Map(),anchors=[]
 for(const [f,[,ids]] of groups.entries()){
  const [x,y,z,r,color,anchor]=fields[f]
  const ordered=[...ids].sort((a,b)=>Number(b===anchor)-Number(a===anchor))
  anchors.push(index.get(ordered[0]))
  ordered.forEach((k,j)=>{
   const angle=2.4*j+f*1.7,spread=r*Math.sqrt(j/ordered.length)*.94
   const center=[x+Math.cos(angle)*spread,y+Math.sin(angle)*spread,z+.7*spread*Math.sin(3.7*angle)]
   const radius=.043+.013*Math.sqrt(items[index.get(k)].children?.length||0)
   branches.set(k,{center,radius,field:f,color})
  })
 }
 const neighbors=items.map(()=>[]),edges=[],seen=new Set()
 const nodes=items.map((x,i)=>{
  for(const id of [...x.pre||[],...x.rel||[],...x.children||[],x.parent]){
   const j=index.get(id)
   if(j==null||j===i)continue
   const pair=Math.min(i,j)*items.length+Math.max(i,j)
   if(seen.has(pair))continue
   seen.add(pair)
   neighbors[i].push(j);neighbors[j].push(i);edges.push(i,j)
  }
  const {center,radius,field,color}=branches.get(x.parent||x.id)
  const rng=random(x.id),angle=rng()*2*Math.PI,h=2*rng()-1
  const r=x.parent?radius*(.13+Math.pow(rng(),.62)*1.21):0
  const w=Math.sqrt(1-h*h)*r
  const pos=[center[0]+w*Math.cos(angle),center[1]+w*Math.sin(angle),center[2]+r*h]
  return {id:x.id,name:x.name,root:!x.parent,field,color,pos}
 })
 // Draw connected topics a little closer, retaining stable positions across visits.
 const original=nodes.map(n=>n.pos)
 const local=[],cross=[]
 for(let e=0;e<edges.length;e+=2){
  const a=edges[e],b=edges[e+1]
  const links=nodes[a].field===nodes[b].field?local:cross
  links.push(a,b)
 }
 for(const [i,n] of nodes.entries()){
  const adj=neighbors[i]
  if(!n.root&&adj.length){
   const pull=.05+random(n.id+'-pull')()**3*.31
   n.pos=n.pos.map((p,k)=>p+(adj.reduce((s,j)=>s+original[j][k],0)/adj.length-p)*pull)
  }
  n.size=n.root?3.55:clamp(.62+.23*Math.log2(1+adj.length),.75,2.85)
 }
 const priority=[...index.values()].sort((a,b)=>nodes[b].size-nodes[a].size||neighbors[b].length-neighbors[a].length)
 return {nodes,index,neighbors,anchors,priority,local:new Uint16Array(local),cross:new Uint16Array(cross)}
}

const icon=path=>'<svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">'+path+'</svg>'
const tool=(action,name,d)=>'<button type="button" data-tool="'+action+'" title="'+name+'" aria-label="'+name+'">'+icon(d)+'</button>'
export function networkStage(){
 return '<div class="stage"><canvas class="space" aria-label="Mathematics network"></canvas><canvas class="annotations" aria-hidden="true"></canvas>'+
 '<div class="locate">'+icon('<circle cx="10" cy="10" r="7"/><path d="m15 15 6 6"/>')+
 '<input id="locate" type="search" placeholder="Search network" aria-label="Search network" autocomplete="off" spellcheck="false" aria-controls="suggestions"><div id="suggestions" hidden></div></div>'+
 '<div class="tools">'+tool('in','Zoom in','<path d="M4 12h16M12 4v16"/>')+tool('out','Zoom out','<path d="M4 12h16"/>')+
 tool('focus','Center selected topic','<circle cx="12" cy="12" r="7"/><circle cx="12" cy="12" r="1"/><path d="M12 2v3m0 14v3M2 12h3m14 0h3"/>')+
 tool('reset','Show full network','<path d="M3 9V3h6m6 0h6v6m0 6v6h-6M9 21H3v-6"/>')+'</div></div>'
}

// The same projected vertices drive hardware rendering, the software fallback and picking.
function renderer(canvas,model,vertices){
 const gl=canvas.getContext('webgl',{alpha:true,antialias:true,depth:false})
 if(!gl)return software(canvas,model,vertices)
 const program=gl.createProgram()
 function shader(type,source){
  const s=gl.createShader(type)
  gl.shaderSource(s,source);gl.compileShader(s)
  gl.attachShader(program,s);gl.deleteShader(s)
 }
 shader(gl.VERTEX_SHADER, 'attribute vec4 point; attribute vec3 color; varying lowp vec4 tint; uniform vec2 viewport; uniform float pixel; void main(){gl_Position=vec4(point.xy/viewport*vec2(2.,-2.)+vec2(-1.,1.),0.,1.); gl_PointSize=point.z*2.*pixel; tint=vec4(color,point.w);}')
 shader(gl.FRAGMENT_SHADER, 'precision mediump float; varying lowp vec4 tint; uniform float opacity; void main(){if(opacity>0.){gl_FragColor=vec4(tint.rgb,opacity);}else{float r=length(gl_PointCoord-0.5);gl_FragColor=vec4(tint.rgb,tint.a*(1.-smoothstep(0.27,0.5,r)));}}')
 gl.linkProgram(program)
 if(!gl.getProgramParameter(program,gl.LINK_STATUS))throw Error(gl.getProgramInfoLog(program))
 gl.useProgram(program)
 const buffers=[]
 function buffer(target,data){
  const b=gl.createBuffer();buffers.push(b);gl.bindBuffer(target,b)
  if(data)gl.bufferData(target,data,gl.STATIC_DRAW)
  return b
 }
 const points=buffer(gl.ARRAY_BUFFER)
 for(const [name,length,offset] of [['point',4,0],['color',3,16]]){
  const a=gl.getAttribLocation(program,name)
  gl.enableVertexAttribArray(a);gl.vertexAttribPointer(a,length,gl.FLOAT,false,28,offset)
 }
 const links=[model.cross,model.local].map(arr=>[buffer(gl.ELEMENT_ARRAY_BUFFER,arr),arr.length])
 const uniform=name=>gl.getUniformLocation(program,name)
 const viewport=uniform('viewport'),opacity=uniform('opacity'),pixel=uniform('pixel')
 gl.enable(gl.BLEND)
 gl.blendFuncSeparate(gl.SRC_ALPHA,gl.ONE_MINUS_SRC_ALPHA,gl.ONE,gl.ONE_MINUS_SRC_ALPHA)
 return {
  draw(width,height,dpr,zoom){
   gl.viewport(0,0,canvas.width,canvas.height)
   gl.clear(gl.COLOR_BUFFER_BIT)
   gl.uniform2f(viewport,width,height);gl.uniform1f(pixel,dpr)
   gl.bindBuffer(gl.ARRAY_BUFFER,points)
   gl.bufferData(gl.ARRAY_BUFFER,vertices,gl.DYNAMIC_DRAW)
   links.forEach(([b,count],i)=>{
    gl.bindBuffer(gl.ELEMENT_ARRAY_BUFFER,b)
    gl.uniform1f(opacity,(i ? .062 : .017)*Math.min(1.26,Math.sqrt(zoom))*Math.min(1.5,dpr))
    gl.drawElements(gl.LINES,count,gl.UNSIGNED_SHORT,0)
   })
   gl.uniform1f(opacity,0);gl.drawArrays(gl.POINTS,0,model.nodes.length)
  },
  destroy(){buffers.forEach(b=>gl.deleteBuffer(b));gl.deleteProgram(program)}
 }
}
function software(canvas,model,v){
 const ctx=canvas.getContext('2d')
 const batches=fields.map(()=>[])
 model.nodes.forEach((n,i)=>batches[n.field].push(i*7))
 return {draw(w,h,dpr,zoom){
  ctx.setTransform(dpr,0,0,dpr,0,0)
  ctx.clearRect(0,0,w,h)
  ctx.lineWidth=.72
  for(const edges of [model.cross,model.local]){
   ctx.strokeStyle=edges===model.cross?'#aacef408':'#aacef41b'
   for(let e=0;e<edges.length;e+=600){
    ctx.beginPath()
    for(let i=e;i<Math.min(e+600,edges.length);i+=2){
     const a=edges[i]*7,b=edges[i+1]*7
     if(zoom>1&&((v[a]<0&&v[b]<0)||(v[a]>w&&v[b]>w)||(v[a+1]<0&&v[b+1]<0)||(v[a+1]>h&&v[b+1]>h)))continue
     ctx.moveTo(v[a],v[a+1]);ctx.lineTo(v[b],v[b+1])
    }
    ctx.stroke()
   }
  }
  for(const [f,batch] of batches.entries()){
   ctx.fillStyle=fields[f][4]
   for(const a of batch){
    const x=v[a],y=v[a+1]
    if(x<0||y<0||x>w||y>h)continue
    ctx.globalAlpha=v[a+3]
    ctx.beginPath();ctx.arc(x,y,v[a+2]*.85,0,2*Math.PI);ctx.fill()
   }
  }
  ctx.globalAlpha=1
 },destroy(){}}
}

function bindSearch(stage,searchTopics,open){
 const input=stage.querySelector('input'),box=stage.querySelector('#suggestions')
 function close(){box.hidden=true;input.value='';input.blur()}
 function update(){
  const q=input.value.trim()
  box.hidden=!q
  box.replaceChildren()
  if(!q)return
  for(const x of searchTopics(q)){
   const a=document.createElement('a')
   a.href='/network/'+x.id;a.textContent=x.name
   a.onclick=e=>{
    if(e.ctrlKey||e.metaKey||e.shiftKey||e.altKey)return
    e.preventDefault();close();open(x.id)
   }
   box.append(a)
  }
  if(!box.childElementCount)box.textContent='No matching topics.'
  box.scrollTop=0
 }
 input.oninput=update
 input.onfocus=update
 const wrap=stage.querySelector('.locate')
 wrap.onfocusout=e=>{if(!wrap.contains(e.relatedTarget))box.hidden=true}
 wrap.onkeydown=e=>{
  if(e.key==='Escape'){close();return}
  if(e.key==='Enter'&&e.target===input){box.firstElementChild?.click();return}
  if(!['ArrowDown','ArrowUp'].includes(e.key))return
  e.preventDefault()
  const links=[input,...box.children],i=links.indexOf(e.target)
  links[clamp(i+(e.key==='ArrowDown'?1:-1),0,links.length-1)]?.focus()
 }
 return {close,focus(){input.focus();input.select()}}
}

export function mountNetwork(stage,model,open,searchTopics){
 const canvas=stage.querySelector('.space'),overlay=stage.querySelector('.annotations'),ctx=overlay.getContext('2d')
 const {nodes,neighbors,index,priority,anchors}=model
 const v=new Float32Array(nodes.length*7),depth=new Float32Array(nodes.length)
 nodes.forEach(({color},i)=>{
  for(let j=0;j<3;j++)v[i*7+j+4]=parseInt(color.slice(1+2*j,3+2*j),16)/255
 })
 let draw=renderer(canvas,model,v)
 const lookup=bindSearch(stage,searchTopics,open)
 const home=()=>({target:[0,0,0],zoom:1,yaw:0,pitch:0,panX:0,panY:0})
 let cam=home(),selected=0,hover=-1,adjacent=new Set(),labels=[]
 let width=1,height=1,dpr=1,frame=0,flight=null,alive=true
 function schedule(){
  if(!frame&&alive)frame=requestAnimationFrame(paint)
 }
 canvas.addEventListener('webglcontextlost',e=>e.preventDefault())
 canvas.addEventListener('webglcontextrestored',()=>{draw=renderer(canvas,model,v);schedule()})
 function resize(){
  width=stage.clientWidth;height=stage.clientHeight;dpr=Math.min(2,devicePixelRatio)
  for(const c of [canvas,overlay]){c.width=Math.round(width*dpr);c.height=Math.round(height*dpr)}
  ctx.setTransform(dpr,0,0,dpr,0,0)
  schedule()
 }
 const observer=new ResizeObserver(resize)
 observer.observe(stage);resize()
 document.fonts.ready.then(schedule)

 function project(){
  const {target,zoom,yaw,pitch,panX,panY}=cam
  const cy=Math.cos(yaw),sy=Math.sin(yaw),cp=Math.cos(pitch),sp=Math.sin(pitch)
  const tall=height>width*1.19
  const scale=zoom*(tall?Math.min(width/1.99,(height-55)/3.1):Math.min(width/2.98,(height-42)/1.97))
  const centerX=width/2+panX*width,centerY=height/2+panY*height+(width<600?12:4)
  const growth=Math.pow(zoom,.48)*clamp(width/900,.79,1.24)
  for(let i=0;i<nodes.length;i++){
   const n=nodes[i],p=n.pos,b=i*7
   const a=p[0]-target[0],b0=p[1]-target[1],z=p[2]-target[2]
   const x=tall?-b0:a,y=tall?a:b0
   const x1=x*cy-z*sy,z1=z*cy+x*sy
   const y1=y*cp-z1*sp,z2=y*sp+z1*cp
   const perspective=4/(4-z2)
   const near=adjacent.has(i)
   depth[i]=z2
   v[b]=centerX+x1*scale*perspective
   v[b+1]=centerY+y1*scale*perspective
   v[b+2]=clamp(n.size*growth*perspective+(near ? .45 : 0),.86,n.root?9:6)
   v[b+3]=near||n.root ? .98 : clamp(.73+z2*.39-(zoom>1.6 ? .15 : 0),.25,.98)
  }
 }
 function visible(i){
  return v[7*i]>=0&&v[7*i]<=width&&v[7*i+1]>=0&&v[7*i+1]<=height
 }
 function highlight(i,active){
  const x=v[7*i],y=v[7*i+1],size=v[7*i+2],many=neighbors[i].length
  const color=active?'255,208,138':'205,233,255'
  ctx.beginPath()
  for(const j of neighbors[i]){
   ctx.moveTo(x,y);ctx.lineTo(v[j*7],v[j*7+1])
  }
  ctx.strokeStyle='rgba('+color+','+(many>140 ? .09 : many>35 ? .23 : .72)+')'
  ctx.lineWidth=many>70 ? .72 : 1.05;ctx.stroke()
  if(!visible(i))return
  const radius=Math.max(10,size+5),glow=ctx.createRadialGradient(x,y,1,x,y,radius*2.5)
  glow.addColorStop(0,'rgba('+color+',.66)');glow.addColorStop(1,'rgba('+color+',0)')
  ctx.fillStyle=glow;ctx.fillRect(x-radius*3,y-radius*3,radius*6,radius*6)
  ctx.fillStyle=active?'#ffdb9d':'#fff'
  ctx.beginPath();ctx.arc(x,y,Math.max(4,size),0,Math.PI*2);ctx.fill()
  ctx.beginPath();ctx.arc(x,y,radius,0,Math.PI*2)
  ctx.strokeStyle='#101d24b0';ctx.lineWidth=3;ctx.stroke()
  ctx.strokeStyle=ctx.fillStyle;ctx.lineWidth=1.4;ctx.stroke()
 }
 function captions(){
  labels=[]
  const small=width<630,limit=clamp(Math.round(width*height/51000),7,24)
  const used=new Set()
  function caption(i,important=false){
   if(used.has(i)||!visible(i)||(!important&&labels.length>=limit))return
   used.add(i)
   const n=nodes[i],x=v[7*i],y=v[7*i+1],active=i===selected
   const fs=important?(small?18:22):n.root?(small?14:17):14
   ctx.font=(important||n.root?fs+'px EB, Georgia, serif':fs+'px DM, Arial, sans-serif')
   let text=n.name
   if(!important&&text.length>29)return
   const maxWidth=Math.min(width-28,390)
   if(ctx.measureText(text).width>maxWidth){
    let part=text
    while(part&&ctx.measureText(part+'…').width>maxWidth)part=part.slice(0,-1)
    text=part.trimEnd()+'…'
   }
   const w=Math.ceil(ctx.measureText(text).width)
   const left=clamp(x-w/2,10,width-w-10),top=y<fs+31?y+13:y-fs-10
   const rect={i,left,right:left+w,top,bottom:top+fs}
   if(!important&&((top<65&&left<300)||(left<200&&top>height-83)||labels.some(r=>r.left<rect.right+25&&r.right>left-25&&r.top<rect.bottom+16&&r.bottom>top-(r.i===selected||r.i===hover?35:16))))return
   labels.push(rect)
   ctx.lineJoin='round';ctx.lineWidth=2.6;ctx.strokeStyle='#0c1a23dd'
   ctx.shadowColor='#07151d';ctx.shadowBlur=5
   ctx.textBaseline='middle'
   ctx.strokeText(text,left,top+fs*.53,w)
   ctx.fillStyle=active?'#ffdda3':important?'#fff':'#e1eae9'
   ctx.fillText(text,left,top+fs*.53,w)
   ctx.shadowBlur=0
  }
  if(hover>=0&&hover!==selected)caption(hover,true)
  if(hover===selected||hover<0||Math.hypot(v[7*hover]-v[7*selected],v[7*hover+1]-v[7*selected+1])>100)caption(selected,true)
  if(cam.zoom>1.45){
   const nearby=neighbors[selected].filter(visible).sort((a,b)=>depth[b]-depth[a])
   for(const i of nearby)caption(i)
  }
  for(const i of anchors)caption(i)
  for(const i of priority){
   if(labels.length>=limit||(!nodes[i].root&&cam.zoom<1.45))break
   caption(i)
  }
 }
 function paint(time){
  frame=0
  if(flight){
   const {start,from,to}=flight,t=clamp((time-start)/440,0,1),f=t*t*(3-2*t)
   for(const key of ['zoom','yaw','pitch','panX','panY'])cam[key]=from[key]+f*(to[key]-from[key])
   cam.target=from.target.map((val,k)=>val+f*(to.target[k]-val))
   if(t<1)schedule();else flight=null
  }
  project()
  draw.draw(width,height,dpr,cam.zoom)
  ctx.clearRect(0,0,width,height)
  highlight(selected,true)
  if(hover>=0&&hover!==selected)highlight(hover,false)
  captions()
 }
 function move(to,instant=false){
  hover=-1;flight=null
  if(instant||matchMedia('(prefers-reduced-motion: reduce)').matches)cam=to
  else flight={start:performance.now(),from:{...cam},to}
  schedule()
 }
 function focus(){
  move({...cam,target:nodes[selected].pos,panX:0,panY:0,zoom:clamp(cam.zoom,nodes[selected].root?2.1:3.6,7)})
 }
 function select(id,first=false,restored=null){
  selected=index.get(id);adjacent=new Set(neighbors[selected])
  lookup.close()
  if(restored)move(restored,true)
  else if(first)move(home(),true)
  else focus()
 }
 function magnify(amount,x=width/2,y=height/2){
  hover=-1;flight=null
  const z=clamp(cam.zoom*amount,.38,28),r=z/cam.zoom
  cam.panX=(cam.panX-(x/width-.5))*r+(x/width-.5)
  cam.panY=(cam.panY-(y/height-.5))*r+(y/height-.5)
  cam.zoom=z
  schedule()
 }
 stage.querySelector('.tools').onclick=e=>{
  const k=e.target.closest('button')?.dataset.tool
  if(k==='reset')move(home())
  if(k==='focus')focus()
  if(k==='in'||k==='out')magnify(k==='in'?1.46:1/1.46)
 }
 function pick(x,y,touch=false){
  for(const r of labels)if(x>=r.left&&x<=r.right&&y>=r.top&&y<=r.bottom)return r.i
  let best=Infinity,id=-1
  for(let i=0;i<nodes.length;i++){
   const dx=x-v[7*i],dy=y-v[7*i+1],dist=dx*dx+dy*dy,r=v[7*i+2]
   if(dist>(r+(touch?12:4))**2)continue
   const rank=dist/(r+1)-depth[i]*.14
   if(rank<best){best=rank;id=i}
  }
  return id
 }
 const pointers=new Map()
 let dragged=false
 const point=e=>{
  const rect=canvas.getBoundingClientRect()
  return [e.clientX-rect.left,e.clientY-rect.top]
 }
 canvas.onwheel=e=>{
  e.preventDefault()
  const amount=e.deltaY*(e.deltaMode?18:1)
  magnify(Math.exp(-clamp(amount*.0016,-.65,.65)),...point(e))
 }
 canvas.oncontextmenu=e=>e.preventDefault()
 canvas.onpointerdown=e=>{
  flight=null;hover=-1
  const xy=point(e),picked=pick(...xy,e.pointerType==='touch')
  pointers.set(e.pointerId,{start:xy,xy,picked})
  dragged=pointers.size>1||e.button!==0
  canvas.setPointerCapture(e.pointerId)
  canvas.style.cursor='grabbing'
  schedule()
 }
 canvas.onpointermove=e=>{
  const [x,y]=point(e),p=pointers.get(e.pointerId)
  if(!p){
   const i=pick(x,y)
   if(i!==hover){hover=i;schedule()}
   canvas.style.cursor=i<0?'grab':'pointer'
   return
  }
  if(!dragged&&Math.hypot(x-p.start[0],y-p.start[1])<4)return
  dragged=true
  const [px,py]=p.xy,dx=x-px,dy=y-py
  const other=[...pointers.values()].find(q=>q!==p)
  if(other){
   const [u,w]=other.xy
   magnify(Math.hypot(x-u,y-w)/Math.max(1,Math.hypot(px-u,py-w)),(px+u)/2,(py+w)/2)
   cam.panX+=dx/(2*width);cam.panY+=dy/(2*height)
  }else if(e.shiftKey||e.buttons>1){
   cam.panX+=dx/width;cam.panY+=dy/height
  }else{
   cam.yaw-=dx*.006;cam.pitch=clamp(cam.pitch-dy*.006,-1.55,1.55)
  }
  p.xy=[x,y];schedule()
 }
 canvas.onpointerup=e=>{
  const p=pointers.get(e.pointerId)
  pointers.delete(e.pointerId)
  if(!dragged&&p?.picked>=0)open(nodes[p.picked].id)
  canvas.style.cursor='grab'
 }
 canvas.onpointercancel=canvas.onlostpointercapture=e=>pointers.delete(e.pointerId)
 canvas.onpointerleave=()=>{hover=-1;schedule()}
 return {select,search:lookup.focus,camera:()=>flight?.to||cam,destroy(){
  alive=false;observer.disconnect();cancelAnimationFrame(frame);draw.destroy()
 }}
}
