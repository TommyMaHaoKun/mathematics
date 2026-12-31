import {studio} from './light.js'
import {raster} from './raster.js'
import {bench} from './forms.js'
import {camera} from './camera.js'
import {works} from './works.js'
import {studies,buildStudy} from './studies.js'

const paths={
  arrow:'M2 12h19m-6-6 6 6-6 6',
  back:'M22 12H3m6-6-6 6 6 6',
  reset:'M3.5 9a9 9 0 1 1 .2 6M3.5 3v6h6',
  full:'M3 9V3h6m6 0h6v6M3 15v6h6m6 0h6v-6',
  shrink:'M9 3v6H3m12-6v6h6M3 15h6v6m6 0v-6h6',
  close:'m5 5 14 14M5 19 19 5',
  up:'M12 20V4m-7 7 7-7 7 7',down:'M12 4v16m-7-7 7 7 7-7',
  link:'M5 19 19 5M7 5h12v12',
  lock:'M12 2v5m0 10v5M2 12h5m10 0h5M4 12a8 8 0 1 0 16 0 8 8 0 1 0-16 0'
}
const icon=(name,w=21)=>'<svg aria-hidden="true" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linejoin="round" stroke-linecap="round" viewBox="0 0 24 24" width="'+w+'" height="'+w+'"><path d="'+paths[name]+'"/></svg>'
const button=(type,label,art=type)=>'<button class="g-'+type+'" title="'+label+'" aria-label="'+label+'">'+icon(art)+'</button>'
const plate=(work,view)=>'/studio/plates/'+work.slug+'-'+view+'.webp'
const html=`
  <canvas class="g-view" tabindex="0"></canvas>
  <img class="g-still" hidden alt="">
  <div class="g-caption">
    <h1></h1>
    <a class="g-source" rel="noopener noreferrer" target="_blank"></a>
    <button class="g-question" aria-controls="g-experiment" aria-expanded="false"></button>
  </div>
  <aside id="g-experiment" class="g-experiment" hidden aria-labelledby="g-prompt">
    ${button('close','Back to painting')}
    <h2 id="g-prompt"></h2>
    <p class="g-lead"></p>
    <div class="g-param"><label for="g-param"></label><output for="g-param"></output></div>
    <input id="g-param" type="range">
    <div class="g-result" aria-live="polite"><div></div><p></p></div>
    <a class="g-reading"></a>
  </aside>
  <div class="g-rail">
    <nav class="g-works" aria-label="Paintings">${works.map(w=>
      '<a title="'+w.title+'" href="/gallery/'+w.slug+'"><img width="56" height="56" draggable="false" src="'+plate(w,'thumb')+'" alt="'+w.title+'"></a>').join('')}</nav>
    <div class="g-depth">
      <button data-depth="0">2D</button>
      <input aria-label="Depth" type="range" min="0" max="100" value="100" step="1">
      <button data-depth="1">3D</button>
    </div>
    <button class="g-enter">Enter painting ${icon('arrow',24)}</button>
  </div>
  <div class="g-tools">
    ${button('lock','Mouse look')}
    ${button('reset','Reset view')}
    ${button('full','Full screen')}
  </div>
  <button class="g-leave">${icon('back')} <span></span></button>
  <div class="g-directions">
    <span><kbd>W</kbd><kbd>A</kbd><kbd>S</kbd><kbd>D</kbd> Move</span>
    <span><kbd>Q</kbd> Down</span>
    <span><kbd>E</kbd> Up</span>
    <span><kbd>Shift</kbd> Faster</span>
    <span class="g-drag">Drag to look</span>
    <span><kbd>Esc</kbd> <span class="g-escape">Exit</span></span>
  </div>
  <div class="g-pad" role="group" aria-label="Move"><div></div></div>
  <div class="g-lift">
    <button aria-label="Move up" data-rise="1">${icon('up')}</button>
    <button aria-label="Move down" data-rise="-1">${icon('down')}</button>
  </div>
`

function range(input,v){
  const next=String(v)
  if(input.value!==next)input.value=next
  const ratio=((+v-input.min)/(input.max-input.min))*100+'%'
  if(input.style.getPropertyValue('--amount')!==ratio)input.style.setProperty('--amount',ratio)
}

export function mountGallery(page){
  if(!document.querySelector('link[href="/studio/gallery.css"]')){
    const style=document.createElement('link')
    style.rel='stylesheet'
    style.href='/studio/gallery.css'
    document.head.append(style)
  }
  const frame=document.createElement('div')
  frame.className='gallery'
  frame.innerHTML=html
  page.replaceChildren(frame)
  const find=s=>frame.querySelector(s)
  const canvas=find('canvas'), still=find('.g-still'),title=find('h1')
  const question=find('.g-question'),experiment=find('.g-experiment')
  const slider=find('.g-depth input'),parameter=find('#g-param')
  const full=find('.g-full'),lock=find('.g-lock')
  const thumbnails=[...find('.g-works').children]
  const context=canvas.getContext('webgl2',{antialias:true,alpha:false})
  const cpu=context?null:canvas.getContext('2d',{alpha:false})
  const engine=context?studio(canvas,context):cpu?raster(canvas,cpu):null
  let work,model,sample,lesson,prior,idleTimer,closed=false,switching=false,flat=false
  function bounds(w,h){
    if(frame.classList.contains('inside'))return {x:w/2,y:h/2,w:w*.92,h:h*.78}
    const mobile=matchMedia('(max-width:799px) and (min-height:465px)').matches
    let minX=0,maxX=w,minY=Math.min(50,h*.065),maxY=find('.g-rail').offsetTop-10
    const wide=work.ratio>1.26
    if(mobile){
      minY=find('.g-caption').offsetHeight+24
      if(lesson)maxY=experiment.offsetTop-6
      else maxY-=8
      minX=13;maxX=w-13
    }else if(lesson){
      maxX=experiment.offsetLeft-15
      minX=18
      minY+=50
    }else{
      const cap=find('.g-caption')
      const left=cap.offsetLeft+cap.offsetWidth
      const rail=Math.min(w*.17,180)
      const use=Math.min(w*(wide?.245:.27),left+8)
      if(wide||w/h<1.5){minX=use;maxX=w-rail*.49}
      else{minX=26;maxX=w-26}
    }
    return {w:Math.max(60,maxX-minX),h:Math.max(90,maxY-minY-10),
      x:(minX+maxX)/2,y:(minY+maxY)/2+3}
  }
  function rendered(state){
    const d=Math.round(state.depth*100)
    frame.classList.toggle('g-detail',state.zoom>1.1||state.aim?.lengthSq()>.05)
    range(slider,d)
    for(const btn of frame.querySelectorAll('[data-depth]'))btn.classList.toggle('active',+btn.dataset.depth===Math.round(d/100))
    frame.classList.add('g-ready')
  }
  function near(w){
    find('.g-leave span').textContent=w.title
    find('.g-leave').setAttribute('aria-label','Return to '+w.title)
  }
  function activity(){
    if(!frame.classList.contains('quiet'))idleTimer??=setTimeout(()=>{idleTimer=null;frame.classList.add('quiet')},4300)
  }
  function walk(on,w){
    frame.classList.toggle('inside',on)
    document.body.classList.toggle('in-painting',on)
    document.querySelector('body > header').inert=on
    frame.classList.remove('quiet')
    clearTimeout(idleTimer);idleTimer=null
    near(w)
    if(!on&&!closed&&!switching){
      if(w!==work)thumbnails[works.indexOf(w)].click()
      else find('.g-enter').focus({preventScroll:true})
    }
  }
  function locked(isLocked){
    frame.classList.toggle('locked',isLocked)
    find('.g-escape').textContent=isLocked?'Release mouse':'Exit'
    lock.setAttribute('aria-pressed',String(isLocked))
    frame.classList.remove('quiet')
    clearTimeout(idleTimer);idleTimer=null
  }
  function pad(x,y){
    find('.g-pad div').style.transform='translate('+x*29+'px,'+y*29+'px)'
  }
  const nav=engine&&camera(frame,canvas,engine,{bounds,rendered,near,walk,locked,pad,activity,open:openStudy,close:closeStudy})
  nav?.pad(find('.g-pad'))
  frame.classList.toggle('g-static',!nav)
  canvas.hidden=!nav
  still.hidden=!!nav
  lock.hidden=!canvas.requestPointerLock
  function showPlate(){
    still.src=plate(work,flat?'flat':'space')
    still.alt=work.title
    rendered({depth:flat?0:1})
  }
  function clear(){
    sample?.dispose();model?.dispose()
    model=sample=lesson=null
    engine?.free()
    experiment.hidden=true
    question.setAttribute('aria-expanded','false')
    frame.classList.remove('studying')
  }
  function select(slug,saved){
    switching=true
    nav?.leave(true)
    switching=false
    clear()
    work=works.find(x=>x.slug===slug)||works[0]
    title.textContent=work.title
    document.title=work.title+' — mathematics'
    const label='Wassily Kandinsky, '+work.year
    find('.g-source').href=work.url
    find('.g-source').innerHTML=label+icon('link',14)
    question.innerHTML=work.question+icon('arrow',19)
    canvas.setAttribute('aria-label',work.title+' in three dimensions')
    thumbnails.forEach((a,i)=>{
      if(works[i]===work)a.setAttribute('aria-current','page')
      else a.removeAttribute('aria-current')
    })
    frame.classList.toggle('wide-art',work.ratio>1.26)
    frame.style.setProperty('--tint',work.tint)
    if(nav){
      engine.tint(work.tint)
      model=bench(engine,work)
      work.model(model)
      nav.set(work,model,saved?.pose)
      if(saved?.study)openStudy(saved)
    }else showPlate()
  }
  function refreshStudy(){
    const x=Number(parameter.value)
    range(parameter,x)
    find('.g-param output').textContent=x+(lesson.unit||'')
    const [math,text]=sample.update(x)
    find('.g-result div').textContent=math
    find('.g-result p').textContent=text
    nav.refresh()
  }
  function openStudy(saved){
    if(lesson||!nav)return
    prior=nav.snapshot()
    lesson=studies[work.lesson]
    model.root.visible=false
    sample=buildStudy(engine,lesson)
    experiment.hidden=false
    question.setAttribute('aria-expanded','true')
    frame.classList.add('studying')
    find('#g-prompt').textContent=work.question
    find('.g-lead').textContent=lesson.lead
    find('.g-param label').textContent=lesson.label
    find('.g-reading').href='/read/'+lesson.read[0]
    find('.g-reading').innerHTML=lesson.read[1]+icon('arrow',20)
    for(const key of ['min','max','step'])parameter[key]=lesson[key]
    parameter.value=saved?.x??lesson.start
    nav.set(work,sample,saved?.camera,lesson)
    refreshStudy()
    parameter.focus({preventScroll:true})
  }
  function closeStudy(){
    if(!lesson)return
    sample.dispose()
    sample=lesson=null
    frame.classList.remove('studying')
    experiment.hidden=true
    question.setAttribute('aria-expanded','false')
    model.root.visible=true
    nav.set(work,model,prior)
    engine.dirty()
    question.focus({preventScroll:true})
  }
  function setFull(){
    const active=document.fullscreenElement===frame||frame.classList.contains('expanded')
    full.title=active?'Exit full screen':'Full screen'
    full.setAttribute('aria-label',full.title)
    full.innerHTML=icon(active?'shrink':'full')
    nav?.queue()
  }
  function toggleExpand(){
    frame.classList.toggle('expanded')
    setFull()
  }
  full.onclick=()=>{
    if(document.fullscreenElement)document.exitFullscreen()
    else if(frame.classList.contains('expanded'))toggleExpand()
    else if(frame.requestFullscreen)frame.requestFullscreen().catch(toggleExpand)
    else toggleExpand()
  }
  lock.onclick=()=>{
    if(document.pointerLockElement===canvas)document.exitPointerLock()
    else canvas.requestPointerLock?.()?.catch(()=>{lock.hidden=true})
  }
  const handleEscape=e=>{
    if(e.key!=='Escape'||document.querySelector('dialog[open]'))return
    if(lesson){e.preventDefault();closeStudy()}
    else if(!nav?.walking&&frame.classList.contains('expanded'))toggleExpand()
  }
  document.addEventListener('fullscreenchange',setFull)
  document.addEventListener('keydown',handleEscape)
  find('.g-reset').onclick=()=>{
    if(lesson){parameter.value=lesson.start;refreshStudy()}
    nav?.reset()
  }
  find('.g-leave').onclick=()=>nav?.leave()
  find('.g-enter').onclick=()=>nav?.enter()
  question.onclick=()=>openStudy()
  find('.g-close').onclick=closeStudy
  parameter.oninput=refreshStudy
  slider.oninput=()=>nav?.depth(Number(slider.value)/100,true)
  for(const btn of frame.querySelectorAll('[data-depth]')){
    btn.onclick=()=>{
      if(nav)nav.depth(+btn.dataset.depth)
      else{flat=btn.dataset.depth==='0';showPlate()}
    }
  }
  canvas.addEventListener('webglcontextlost',e=>{
    e.preventDefault()
    frame.classList.add('g-static')
    nav?.leave(true)
    canvas.hidden=true
    still.hidden=false
    showPlate()
  })
  canvas.addEventListener('webglcontextrestored',()=>{
    frame.classList.remove('g-static')
    canvas.hidden=false
    still.hidden=true
    nav?.refresh()
  })
  const snapshot=()=>lesson?{pose:prior,study:true,x:+parameter.value,camera:nav.snapshot()}:{pose:nav?.snapshot()}
  function destroy(){
    closed=true
    nav?.destroy()
    clear()
    engine?.dispose()
    clearTimeout(idleTimer)
    document.removeEventListener('fullscreenchange',setFull)
    document.removeEventListener('keydown',handleEscape)
  }
  document.fonts.ready.then(()=>{if(!closed)nav?.queue()})
  return {select,destroy,snapshot}
}
