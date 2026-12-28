import {Vector2,Vector3,Raycaster} from './three.js'
import {clamp,lerp} from './forms.js'
import {eyePose,look,promenade} from './world.js'
import {previewModel} from './batch.js'

const V=Vector3
const reduce=matchMedia('(prefers-reduced-motion: reduce)')
const tau=Math.PI*2
const movement=['KeyW','KeyS','KeyA','KeyD','KeyQ','KeyE','ShiftLeft','ShiftRight']
const orbitKeys=['ArrowLeft','ArrowRight','ArrowDown','ArrowUp','Equal','Minus','NumpadAdd','NumpadSubtract','Home','KeyR']
function pose(work,saved){
  return {yaw:saved?.yaw??work.angle[0],pitch:saved?.pitch??work.angle[1],
    zoom:saved?.zoom??1,depth:saved?.depth??1,aim:new V(...(saved?.aim||[0,0,0]))}
}
function copy(p){return {...p,aim:p.aim.clone()}}

export function camera(frame,canvas,engine,ui){
  const pointers=new Map(),held=new Set()
  const hooks=new AbortController()
  const on=(el,k,fn,o={})=>el.addEventListener(k,fn,{...o,signal:hooks.signal})
  const mouse=new Vector2(),ray=new Raycaster(),stick=new Vector2()
  const delta=new V(),side=new V(),forward=new V(),coast=new V()
  let spec,model,current,target,home,walk,world,closest,study=false,selected=null,lightweight
  let pending=0,stamp=0,settle=0,lastWheel=0,lastTouch=0,heldMove=0
  let drag=null,lookDrag=false,fit=11,enabled=true,exiting=false
  const queue=()=>{if(!pending&&enabled)pending=requestAnimationFrame(tick)}
  const resize=new ResizeObserver(()=>queue())
  resize.observe(frame)
  const heldKey=key=>Number(held.has(key))
  function stop(){
    pointers.clear()
    held.clear()
    stick.set(0,0)
    coast.set(0,0,0)
    drag=null;heldMove=0;lookDrag=false
    ui.pad(0,0)
    canvas.classList.remove('grabbing')
    queue()
  }
  function reset(){
    selected=null
    if(walk)Object.assign(walk,eyePose(spec),{mix:1})
    else target=copy(home)
    stop()
  }
  function set(work,b,saved,lab){
    lightweight?.dispose()
    lightweight=null
    spec=work;model=b;study=!!lab
    home=pose(work,lab)
    current=pose(work,saved||lab)
    target=copy(current)
    selected=null;closest=work
    stop()
    stamp=0
  }
  function depth(t,instant=false){
    if(walk)return
    target.depth=t
    if(instant)current.depth=t
    if(!t){target.aim.copy(home.aim);target.zoom=1;selected=null}
    if(t===1&&!current.depth){target.yaw=home.yaw;target.pitch=home.pitch}
    queue()
  }
  function enter(){
    if(walk||study)return
    stop()
    if(current.depth<.35)current.depth=.35
    target.depth=1
    world=promenade(engine,spec,model)
    walk=eyePose(spec)
    closest=spec
    exiting=false
    ui.walk(true,spec)
    canvas.focus({preventScroll:true})
    queue()
  }
  function done(){
    if(document.pointerLockElement===canvas)document.exitPointerLock?.()
    if(!walk)return
    world.dispose()
    world=null;walk=null;exiting=false
    stop()
    ui.walk(false,closest)
  }
  function leave(instant=false){
    if(!walk)return
    stop()
    if(document.pointerLockElement===canvas)document.exitPointerLock?.()
    if(instant||reduce.matches||closest!==spec||walk.position.length()>11){
      done()
    }else{
      exiting=true
      queue()
    }
  }
  function snapshot(){
    const {yaw,pitch,zoom,depth,aim}=target
    return {yaw,pitch,zoom,depth,aim:aim.toArray()}
  }
  function zoom(factor){
    target.zoom=clamp(target.zoom*factor,.61,11)
    if(target.zoom<1.08){target.aim.copy(home.aim);selected=null}
    queue()
  }
  function pan(dx,dy){
    const unit=fit/(frame.clientHeight*target.zoom)
    side.set(-dx,dy,0).multiplyScalar(unit).applyQuaternion(engine.eye.quaternion)
    target.aim.add(side).clampLength(0,8)
    queue()
  }
  function turn(x,y){
    if(walk){
      look(walk,x,y)
      ui.activity()
    }else{
      if(target.depth<.3)depth(1)
      target.yaw-=x
      target.pitch=clamp(target.pitch+y,-1.53,1.53)
    }
    queue()
  }
  function pick(x,y){
    if(walk||study||!model)return
    const bounds=canvas.getBoundingClientRect()
    mouse.set((x-bounds.left)/bounds.width*2-1,1-2*(y-bounds.top)/bounds.height)
    if(current.depth===0){
      ray.ray.origin.set(mouse.x,mouse.y,-1).unproject(engine.eye)
      engine.eye.getWorldDirection(ray.ray.direction)
    }else ray.setFromCamera(mouse,engine.eye)
    const hit=ray.intersectObject(model.root,true).find(x=>!x.object.userData.ignore)
    if(!hit||selected===hit.object){reset();return}
    selected=hit.object
    for(let n=selected;n;n=n.parent){
      if(n.userData.study){ui.open();return}
    }
    target.depth=1
    target.aim.copy(hit.point)
    const r=selected.userData.radius||.5
    if(selected.userData.radius)selected.getWorldPosition(target.aim)
    target.zoom=clamp(2.7/Math.max(.62,r),1.85,4.7)
    queue()
  }
  on(canvas,'contextmenu',ev=>ev.preventDefault())
  on(canvas,'pointerdown',ev=>{
    if(document.pointerLockElement===canvas)return
    if(ev.button!==0&&ev.button!==2&&ev.button!==1)return
    canvas.setPointerCapture(ev.pointerId)
    canvas.focus({preventScroll:true})
    pointers.set(ev.pointerId,new Vector2(ev.clientX,ev.clientY))
    if(pointers.size===1)drag={x:ev.clientX,y:ev.clientY,pan:ev.button!==0||ev.shiftKey,tap:!ev.button&&!ev.shiftKey}
    else if(drag)drag.tap=false
    canvas.classList.add('grabbing')
    lookDrag=true;queue()
  })
  on(canvas,'pointermove',ev=>{
    const prev=pointers.get(ev.pointerId)
    if(!prev||!drag)return
    const dx=ev.clientX-prev.x,dy=ev.clientY-prev.y
    if(drag.tap&&Math.hypot(ev.clientX-drag.x,ev.clientY-drag.y)<5)return
    drag.tap=false
    const px=ev.pointerType==='touch'?.005:.004
    if(pointers.size===2){
      const other=[...pointers.values()].find(p=>p!==prev)
      const dist=prev.distanceTo(other)
      const next=Math.hypot(ev.clientX-other.x,ev.clientY-other.y)
      if(dist>10&&next>10){
        if(walk)push(Math.log(next/dist)*3)
        else{zoom(next/dist);pan(dx*.5,dy*.5)}
      }
    }else if(drag.pan&&!walk)pan(dx,dy)
    else turn(dx*px,dy*px)
    prev.set(ev.clientX,ev.clientY)
  })
  function end(ev){
    if(!pointers.has(ev.pointerId))return
    pointers.delete(ev.pointerId)
    if(!pointers.size){
      canvas.classList.remove('grabbing')
      if(drag?.tap&&ev.type==='pointerup')pick(ev.clientX,ev.clientY)
      lookDrag=false
      drag=null
      queue()
    }
  }
  for(const k of ['pointercancel','pointerup','lostpointercapture'])on(canvas,k,end)
  on(document,'mousemove',e=>{
    if(document.pointerLockElement===canvas&&walk)turn(e.movementX*.0023,e.movementY*.0023)
  })
  on(document,'pointerlockchange',()=>{stop();ui.locked(document.pointerLockElement===canvas)})
  on(window,'blur',stop)
  on(document,'visibilitychange',()=>{if(document.hidden)stop()})
  function push(distance){
    if(!walk)return
    forward.set(0,0,-distance).applyQuaternion(walk.quaternion)
    world.move(walk.position,forward)
    ui.activity()
    queue()
  }
  on(canvas,'wheel',e=>{
    e.preventDefault()
    const dy=clamp(e.deltaY*(e.deltaMode?16:1),-320,320)
    if(walk)push(-dy*.0072)
    else zoom(Math.exp(-dy*(e.ctrlKey?.008:.00134)))
    lastWheel=performance.now()
    queue()
  },{passive:false})
  const canUse=e=>!document.querySelector('dialog[open]')&&!e.target.closest('input,textarea,select,[contenteditable]')
  on(window,'keydown',e=>{
    if(e.ctrlKey||e.metaKey||e.altKey||!canUse(e))return
    if(e.code==='Escape'){
      if(walk){leave();e.preventDefault()}
      else if(study){ui.close();e.preventDefault()}
      return
    }
    if(movement.includes(e.code)&&!e.code.startsWith('Shift')&&!walk&&!study&&
        (e.target===document.body||e.target===canvas||frame.contains(e.target))){enter()}
    if(!walk&&!orbitKeys.includes(e.code))return
    if(!movement.includes(e.code)&&!orbitKeys.includes(e.code))return
    if(e.code==='Home'||e.code==='KeyR'){e.preventDefault();reset();return}
    if(!e.code.startsWith('Shift'))e.preventDefault()
    held.add(e.code)
    if(walk)ui.activity()
    queue()
  })
  on(window,'keyup',e=>{held.delete(e.code);queue()})
  function drive(dt){
    const horizontal=heldKey('ArrowRight')-heldKey('ArrowLeft')
    const vertical=heldKey('ArrowDown')-heldKey('ArrowUp')
    if(horizontal||vertical)turn(horizontal*dt*1.7,vertical*dt*1.4)
    const advance=heldKey('Equal')+heldKey('NumpadAdd')-heldKey('Minus')-heldKey('NumpadSubtract')
    if(!walk){
      if(advance)zoom(Math.exp(advance*dt*1.45))
      return !!(horizontal||vertical||advance)
    }
    if(exiting)return false
    const x=heldKey('KeyD')-heldKey('KeyA')+stick.x
    const z=heldKey('KeyW')-heldKey('KeyS')-stick.y+advance
    const y=heldKey('KeyE')-heldKey('KeyQ')+heldMove
    const speed=(held.has('ShiftLeft')||held.has('ShiftRight'))?8.3:3.75
    delta.set(x,0,-z).applyQuaternion(walk.quaternion)
    delta.y+=y
    delta.clampLength(0,1).multiplyScalar(speed)
    coast.lerp(delta,reduce.matches?1:1-Math.exp(-16*dt))
    if(coast.lengthSq()<.0009)coast.set(0,0,0)
    if(coast.lengthSq()){
      world.move(walk.position,delta.copy(coast).multiplyScalar(dt))
      ui.activity()
    }
    const work=world.nearest(walk.position).work
    if(work!==closest){closest=work;ui.near(work)}
    return !!(horizontal||vertical||x||z||y||coast.lengthSq())
  }
  function tick(t){
    pending=0
    if(!enabled||!model)return
    const dt=clamp((t-stamp)*.001,.004,.085)
    stamp=t
    const w=frame.clientWidth,h=frame.clientHeight
    if(!w||!h)return
    const moving=drive(dt)
    let changed=false
    function blend(a,b){
      if(Math.abs(b-a)<.0007||reduce.matches)return b
      changed=true
      return lerp(a,b,1-Math.exp(-dt*(lookDrag?33:12)))
    }
    if(Math.abs(target.yaw-current.yaw)>Math.PI)current.yaw+=tau*Math.round((target.yaw-current.yaw)/tau)
    for(const k of ['zoom','yaw','pitch','depth'])current[k]=blend(current[k],target[k])
    for(const k of ['x','y','z'])current.aim[k]=blend(current.aim[k],target.aim[k])
    if(walk){
      walk.mix=reduce.matches?(exiting?0:1):clamp(walk.mix+(exiting?-1:1)*dt*1.22,0,1)
      if(exiting&&walk.mix===0){done();return}
      if(walk.mix!==1)changed=true
    }
    const box=ui.bounds(w,h)
    fit=Math.max(10*h/box.h,10*h/box.w*(study?1:spec.ratio))
    const live=moving||changed||lookDrag||t-lastWheel<100||t-lastTouch<90
    const mix=walk?.mix
    const pose=walk?{...walk,mix:mix*mix*(3-2*mix)}:null
    if(walk)world.detail(walk.position,live)
    if(!study&&engine.low&&live)lightweight??=previewModel(engine,spec)
    if(lightweight){
      if(model.root.visible===live)engine.dirty()
      lightweight.root.visible=live
      model.root.visible=!live
    }
    engine.draw({...current,width:w,height:h,aspect:w/h,fit,
      offX:box.x*2/w-1,offY:1-box.y*2/h,live,walk:pose})
    ui.rendered(current,engine.eye)
    if(moving||changed)queue()
    if(live&&!pending){
      clearTimeout(settle)
      if(!lookDrag)settle=setTimeout(queue,128)
    }
  }
  function pad(el){
    let id,origin
    on(el,'pointerdown',ev=>{
      id=ev.pointerId
      el.setPointerCapture(id)
      const box=el.getBoundingClientRect()
      origin=[box.x+box.width/2,box.y+box.height/2]
      slide(ev)
    })
    function slide(ev){
      if(ev.pointerId!==id)return
      stick.set((ev.clientX-origin[0])/29,(ev.clientY-origin[1])/29).clampLength(0,1)
      ui.pad(stick.x,stick.y)
      queue()
    }
    on(el,'pointermove',slide)
    on(el,'lostpointercapture',()=>{id=null;stick.set(0,0);ui.pad(0,0);queue()})
    for(const btn of frame.querySelectorAll('[data-rise]')){
      on(btn,'pointerdown',e=>{
        btn.setPointerCapture(e.pointerId)
        heldMove=Number(btn.dataset.rise)
        queue()
      })
      on(btn,'lostpointercapture',()=>{heldMove=0;queue()})
    }
  }
  return {set,enter,leave,reset,snapshot,depth,pad,queue,
    refresh(){engine.dirty();lastTouch=performance.now();queue()},
    get walking(){return !!walk},
    get nearest(){return closest},
    destroy(){
      enabled=false
      done()
      lightweight?.dispose()
      hooks.abort();resize.disconnect()
      cancelAnimationFrame(pending);clearTimeout(settle)
    }}
}
