import {buildNetwork,mountNetwork,networkStage} from './network.js'
import {picture,control,diagram,valueText} from './figures.js'

const $=(s,r=document)=>r.querySelector(s)
const all=(s,r=document)=>[...r.querySelectorAll(s)]
const page=$('#page'), dialog=$('#lookup'), input=$('#query'), matches=$('.matches')
const esc=v=>String(v??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]))
const arrow=(reverse=false)=>'<svg viewBox="0 0 24 14" width="23" height="14" aria-hidden="true" '+(reverse?'style="transform:rotate(180deg)"':'')+'><path d="M1 7H22M16 1L22 7L16 13" fill="none" stroke="currentColor" stroke-width="1.45"/></svg>'
const jump='<span aria-hidden="true">↗</span>'
const link=(url,txt,cl='')=>'<a href="'+esc(url)+'" class="'+cl+'">'+txt+'</a>'
const out=(url,txt)=>'<a href="'+esc(url)+'" target="_blank" rel="noopener noreferrer">'+esc(txt)+' '+jump+'</a>'
const norm=s=>String(s).normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase().replace(/['’]/g,'').replace(/[^\p{L}\p{N}]+/gu,' ').trim()
const uniq=a=>[...new Set(a.filter(Boolean))]
const wiki=w=>'https://en.wikipedia.org/wiki/'+encodeURIComponent(w.replaceAll(' ','_'))
const inline=(s,klass='desc')=>'<p class="'+klass+'">'+esc(s)+'</p>'
const home='fourier-analysis'
const releases={
 'birch-and-swinnerton-dyer-conjecture':{date:'2026-12-19',name:'The Birch and Swinnerton-Dyer rank conjecture',desc:'OpenAI released a proposed proof of the rank statement for elliptic curves over the rationals. The general leading-coefficient formula remains a separate question.'},
 'riemann-hypothesis':{date:'2026-11-20',name:'A formal proof of the Riemann hypothesis',desc:'Levent Alpöge announced a formally verified proof. The Clay Mathematics Institute is following the work to understand the argument.'}
}
const cache=new Map()
function load(key){
 if(!cache.has(key)){
  let data=fetch('/data/'+key+'.bin').then(async res=>{
   if(!res.ok)throw Error('Missing data '+key)
   const bytes=await res.arrayBuffer()
   if(new Uint8Array(bytes)[0]!==31)return JSON.parse(new TextDecoder().decode(bytes))
   return new Response(new Blob([bytes]).stream().pipeThrough(new DecompressionStream('gzip'))).json()
  }).catch(error=>{cache.delete(key);throw error})
  cache.set(key,data)
  if(cache.size>14)cache.delete([...cache.keys()].find(k=>/^[ps][0-9]/.test(k)))
 }
 return cache.get(key)
}
let groups,items,data,msc=[],subjects,byWord,focusId=home,view='tree',revision=0,preserve=null
const get=id=>data?.get(id)
const entry=k=>get(k)?.name||k
const family=k=>get(k)?.parent||k
const prose=async k=>(await load('p'+(get(k).part??0)))[k]
const pic=(k,small=false)=>picture(k,family(k),small)
const glyph=(k,small=false)=>'<div class="engraving">'+pic(k,small)+'</div>'
const where=k=>subjects.get(family(k))??0
const route=(mode,id)=>'/'+mode+'/'+id
const label=(k,type='read',cl='')=>link(route(type,k),esc(entry(k)),cl)
const flow=(a,mode='read')=>a.map(k=>label(k,mode)).join('')
let searchList=[]
async function boot(){
 loadBookDetails()
 const dataset=await load('atlas')
 groups=dataset.groups;items=dataset.items
 data=new Map(items.map(i=>[i.id,i]))
 subjects=new Map(groups.flatMap(([g,ids],n)=>ids.map(k=>[k,n])))
 byWord=new Map()
 for(const x of items){
  x.pre=x.pre||[];x.rel=x.rel||[];x.children=x.children||[];x.after=[];x.incoming=[]
  if(releases[x.id])x.date=releases[x.id].date
  if(x.id==='riemann-hypothesis')x.desc='Where do the nontrivial zeros of the zeta function lie? Their positions are intimately linked to the distribution of primes.'
  for(let t of [x.name,x.wiki,x.id])if(t&&!byWord.has(norm(t)))byWord.set(norm(t),x.id)
  x.search=norm(x.name+' '+(x.wiki||''))
  x.canonical=norm(x.name)
 }
 for(const x of items){
  for(let k of x.pre)get(k)?.after.push(x.id)
  for(let k of x.rel)get(k)?.incoming.push(x.id)
 }
 searchList=items.slice().sort((a,b)=>a.name.localeCompare(b.name,'en'))
 document.body.classList.add('ready')
 if(view==='gallery')header()
}
function related(k){
 const x=get(k)
 return uniq([...x.rel,...x.pre,...x.after,...x.incoming,x.parent,...x.children]).filter(z=>get(z)&&z!==k)
}
function wikiAttribution(x){
 const name=x.wiki||x.name
 return '<div class="credit">'+out(wiki(name),'Wikipedia contributors · '+name)+'<span>Edited excerpts, '+out('https://creativecommons.org/licenses/by-sa/4.0/','CC BY-SA 4.0')+'</span></div>'
}
let gallery=null
function header(){
 const current=['tree','network','path','gallery'].includes(view)?view:''
 for(let a of all('header nav a')){
  const id=a.dataset.mode
  a.href=id==='gallery'?'/gallery':route(id,id==='tree'?family(focusId):focusId)
  if(id===current)a.setAttribute('aria-current','page');else a.removeAttribute('aria-current')
 }
 $('.recent').classList.toggle('current',view==='recent')
 const theme=view==='network'?'#101d24':view==='read'?'#f7f8fb':'#f8f6f0'
 $('meta[name=theme-color]').content=theme
}
const downIcon='<svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 3v12m-5-5 5 5 5-5M4 16v4h16v-4"/></svg>'
let textbooks={}
async function loadBookDetails(){
 try{
  const response=await fetch('/textbooks/index.json')
  if(!response.ok)return
  const entries=Object.entries(await response.json())
  textbooks=Object.fromEntries(entries.filter(([,b])=>
   Array.isArray(b?.ages)&&b.ages.length===2&&b.ages.every(Number.isInteger)&&
   Number.isInteger(b.pages)&&Number.isInteger(b.lessons)))
 }catch{return}
 for(const a of all('.volume-link')){
  const id=a.download.slice(0,-4),b=textbooks[id]
  if(!b)continue
  a.title=bookTitle(id,b)
  a.setAttribute('aria-label',a.title)
  if(a.matches('.details,.named'))$('span',a).insertAdjacentHTML('beforeend',bookSize(b))
 }
}
const ageBand=b=>'Ages '+b.ages.join('–')
const bookFacts=b=>[ageBand(b),b.lessons+' lessons',b.pages+' pages'].join(' · ')
const bookSize=b=>'<small>'+ageBand(b)+' · '+b.pages+' pages</small>'
const bookTitle=(id,b)=>'Download '+entry(id)+' textbook (PDF)'+(b?', '+bookFacts(b):'')
function downloadBook(k,style='inline'){
 const id=family(k),b=textbooks[id]
 if(!subjects.has(id))return ''
 const name=entry(id)
 const short=id===k&&style!=='named'
 const text=(short?'Textbook':esc(name)+' textbook')+' PDF'
 const info=b&&(style==='details'||style==='named')?bookSize(b):''
 const title=bookTitle(id,b)
 return '<a class="volume-link '+style+'" href="/textbooks/'+id+'.pdf" download="'+id+'.pdf" aria-label="'+esc(title)+'" title="'+esc(title)+'">'+downIcon+'<span>'+text+info+'</span></a>'
}
function footer(){
 return '<footer>'+link('/index','All topics')+link('/research','Research fields')+link('/credits','Sources')+'</footer>'
}
function shell(body,klass='paper'){
 page.innerHTML='<div class="'+klass+'">'+body+'</div>'+footer()
}
function headline(title,prev='',right=''){
 return '<div class="pageback">'+prev+right+'</div><h1>'+esc(title)+'</h1>'
}
function back(k,text='Subjects',type='tree'){
 return link(route(type,k),arrow(true)+esc(text),'backlink')
}
function noMatch(){
 shell(headline('Topic not found',link('/',arrow(true)+' Subjects','backlink'))+'<button class="act find">Search mathematics '+arrow()+'</button>')
}
function routeError(error){
 console.error(error)
 shell(headline('Could not load this page',link('/',arrow(true)+' Subjects','backlink'))+'<button class="act retry">Try again '+arrow()+'</button>')
}
async function render(){
 const token=++revision
 const parts=location.pathname.split('/').filter(Boolean)
 // Models load independently. A late response for the tree must not replace a walk in progress.
 if(parts[0]!=='gallery'&&!data){
  const error=await atlasReady
  if(token!==revision)return
  if(error)throw error
 }
 view=parts[0]||'tree'
 if(parts[1]&&get(parts[1])&&!['research','gallery'].includes(view))focusId=parts[1]
 else if(!parts.length)focusId=home
 if(graph&&(view!=='network'||!get(parts[1]))){graph.destroy();graph=null}
 if(gallery&&view!=='gallery'){gallery.destroy();gallery=null}
 const treeChild=view==='tree'&&get(focusId)?.parent&&(!parts[1]||get(parts[1]))
 const oldDirectory=view==='topics'&&get(parts[1])&&!new URLSearchParams(location.search).has('show')
 if(treeChild||oldDirectory){
  if(treeChild)focusId=family(focusId)
  else view='read'
  history.replaceState(history.state,'',route(view,focusId))
 }
 document.body.dataset.view=view
 header()
 document.title=parts.length?({gallery:'Gallery',recent:'Recent work',index:'All topics',research:'Research fields',credits:'Sources'}[view]||entry(focusId))+' — mathematics':'mathematics'
 if(['path','tree','read','network','topics'].includes(view)&&parts[1]&&!get(parts[1]))return noMatch()
 const item=get(focusId)
 if(!item&&view!=='gallery')return noMatch()
 if(view==='tree')showTree(item)
 else if(view==='gallery'){
  if(!gallery){
   page.innerHTML='<div class="loader" role="status" aria-label="Opening gallery"></div>'
   const {mountGallery}=await import('./studio/gallery.js')
   if(token!==revision)return
   gallery=mountGallery(page)
  }
  gallery.select(parts[1],history.state?.gallery)
 }
 else if(view==='path')showPath(item)
 else if(view==='network')showNetwork(item)
 else if(view==='read')await showArticle(item,token)
 else if(view==='topics')showTopics(item)
 else if(view==='index')showIndex()
 else if(view==='recent')await showRecent(parts[1],token)
 else if(view==='research')await research(parts[1],token)
 else if(view==='credits')credits()
 else noMatch()
 if(token!==revision)return
 layout()
 if(preserve!==null){scrollTo(0,preserve);preserve=null}
}
function go(path,keep=false){
 const y=window.scrollY
 if(dialog.open)dialog.close()
 const same=location.pathname+location.search===path
 if(same&&graph){graph.select(focusId);return}
 history.replaceState({top:y,filter:$('.directory .filter')?.value,listTop:$('.topic-list')?.scrollTop,camera:graph?.camera(),gallery:gallery?.snapshot()},'',location.href)
 if(!same)history.pushState({top:0},'',path)
 preserve=keep?y:0
 render().catch(routeError)
}
history.scrollRestoration='manual'
window.addEventListener('popstate',e=>{
 if(dialog.open)dialog.close()
 preserve=e.state?.top??0
 render().catch(routeError)
})
document.addEventListener('click',ev=>{
 if(ev.defaultPrevented||ev.button!==0||ev.ctrlKey||ev.metaKey||ev.shiftKey||ev.altKey)return
 const a=ev.target.closest('a')
 if(a&&a.origin===location.origin&&!a.target&&!a.hash&&!a.hasAttribute('download')){
  ev.preventDefault()
  const subject=a.classList.contains('subject')
  go(a.pathname+a.search,a.classList.contains('twig')&&view==='tree')
  if(subject&&innerWidth<=760)requestAnimationFrame(()=>$('.feature')?.scrollIntoView({block:'nearest',behavior:matchMedia('(prefers-reduced-motion: reduce)').matches?'instant':'smooth'}))
  return
 }
 if(ev.target.closest('.find,#search'))openSearch()
 if(ev.target.closest('.close'))dialog.close()
 if(ev.target.closest('.retry'))location.reload()
})
function cards(k){
 const x=get(k),title=esc(x.name)
 return '<article class="feature">'+link('/read/'+k,glyph(k)+'<h1>'+title+'</h1>','hero-link')+'<p class="summary" data-desc="'+k+'">'+esc(x.desc||'')+'</p><div class="feature-links">'+link('/read/'+k,'Read article '+arrow(),'read-link')+downloadBook(k)+'</div></article>'
}
async function describe(x){
 if(x.desc)return
 const p=$('[data-desc]')
 if(!p)return
 try{
 const body=await prose(x.id)
 const temp=document.createElement('div');temp.innerHTML=body.intro
 const lead=temp.querySelector('p')||temp
 // Preserve fractions and powers. A MathML fraction rendered as text would lose its bar.
 if(lead.querySelector('math,sup,sub')){
  if(p.isConnected){p.replaceChildren();for(const el of lead.childNodes){
    if(p.textContent.length>125){p.append('…');break}
    if(el.nodeName==='A')p.append(el.textContent)
    else if(el.textContent.length>175)p.append(el.textContent.slice(0,152).replace(/\s+\S*$/,'')+'…')
    else p.append(el.cloneNode(true))
   }}
  return
 }
 const s=lead.textContent.trim().replace(/\s+/g,' ')
 const first=s.match(/^.{35,162}?[.!?](?:\s|$)/u)?.[0]
 if(p.isConnected)p.textContent=first|| (s.length>145?s.slice(0,140).replace(/\s+\S*$/,'')+'…':s)
 }catch{if(p.isConnected)p.textContent=entry(family(x.id))}
}
const svgWire='<svg class="wire" aria-hidden="true"></svg>'
function showTree(x){
 const g=where(x.id),root=family(x.id)
 const first=groups.map(([n,ids],i)=>'<a class="twig field'+(i===g?' active':'')+'" href="/tree/'+(i===g?root:i===5?home:ids[0])+'" '+(i===g?'aria-current="true"':'')+'>'+esc(n)+'</a>').join('')
 const second=groups[g][1].map(k=>'<a class="twig subject'+(k===root?' active':'')+'" href="/tree/'+k+'" '+(k===root?'aria-current="true"':'')+'>'+esc(entry(k))+'</a>').join('')
 shell('<div class="atlas">'+svgWire+'<div class="fields">'+first+'</div><div class="subjects" style="--amount:'+groups[g][1].length+'">'+second+'</div>'+cards(x.id)+'</div>','map-shell')
 describe(x)
}
function coords(e,c){
 const a=e.getBoundingClientRect(),r=c.getBoundingClientRect()
 return {l:a.left-r.left,r:a.right-r.left,y:a.top-r.top+a.height/2,h:a.height,w:a.width,x:a.left-r.left+a.width/2}
}
const dot=(x,y,size,color)=>'<circle cx="'+x+'" cy="'+y+'" r="'+size+'" fill="'+color+'"/>'
function bridge(x,y,a,b,on){
 const w=(a-x)*.52
 return '<path d="M'+x+' '+y+'C'+(x+w)+' '+y+' '+(a-w)+' '+b+' '+a+' '+b+'" fill="none" stroke="var(--'+(on?'accent':'line')+')" stroke-width="'+(on?1.6:1)+'"/>'
}
function treeLines(c){
 const mobile=innerWidth<=760,mid=coords($('.fields',c),c),ox=c.clientWidth*.026,oy=mid.y
 let d=''
 for(let k of ['.field','.subject']){
  const a=coords($('.field.active',c),c)
  const start=k==='.field'?[ox,oy]:[a.r+4,a.y]
  if(k==='.subject'){
   const gap=Math.min(coords($('.subject',c),c).l-15,Math.max(...all('.field',c).map(e=>coords(e,c).r))+4)
   if(gap>start[0]){
    d+=bridge(start[0],a.y,gap,a.y,true)
    start[0]=gap
   }
  }
  all(k,c).sort((a,b)=>Number(a.classList.contains('active'))-Number(b.classList.contains('active'))).forEach(el=>{
   const b=coords(el,c)
   d+=bridge(...start,b.l,b.y,el.classList.contains('active'))
  })
 }
 if(!mobile){
  const s=coords($('.subject.active',c),c),end=coords($('.engraving',c),c)
  const x=end.x-Math.min(end.w*.475,end.h*.6)-4
  const bend=Math.max(s.r+5,Math.min(x-15,Math.max(...all('.subject',c).map(e=>coords(e,c).r))+4))
  if(bend<x)d+=bridge(s.r+3,s.y,bend,s.y,true)+bridge(bend,s.y,x,end.y,true)+dot(x,end.y,2.7,'var(--accent)')
 }
 d+=dot(ox,oy,4,'var(--accent)')+'<circle cx="'+ox+'" cy="'+oy+'" r="8" fill="none" stroke="var(--accent)" opacity=".37"/>'
 $('.wire',c).innerHTML=d
}
function directory(x,mode,keys=get(family(x.id)).children){
 const network=mode==='network'
 const title=network?'Connections':x.parent?label(x.parent,mode):'Topics'
 const filter=keys.length>12?'<input class="filter" type="search" aria-label="Filter topics" placeholder="Filter topics" autocomplete="off">':''
 const links=keys.map(k=>k===x.id?'<span class="topic-link" aria-current="page">'+esc(x.name)+'</span>':label(k,mode,'topic-link')).join('')
 return '<aside class="directory">'+(mode==='read'?downloadBook(x.id,'details'):'')+'<h2>'+title+'</h2>'+filter+'<div class="topic-list">'+links+'</div><p class="nomatch" hidden>No matching topics.</p></aside>'
}
function connectDirectory(){
 const dir=$('.directory'),list=$('.topic-list',dir),filter=$('.filter',dir)
 if(filter){
  const rows=all('.topic-link',dir).map(a=>[a,norm(a.textContent)])
  filter.oninput=()=>{
   const terms=norm(filter.value).split(' ')
   let count=0
   for(const [a,name] of rows){
    a.hidden=!terms.every(t=>name.includes(t))
    if(!a.hidden)count++
   }
   $('.nomatch',dir).hidden=!!count
   list.scrollTop=0
  }
  if(history.state?.filter){filter.value=history.state.filter;filter.oninput()}
 }
 const current=$('[aria-current]',list)
 if(history.state?.listTop!=null)list.scrollTop=history.state.listTop
 else if(current){
  const alignRow=()=>{
   if(!current.isConnected||current.hidden)return
   const top=current.offsetTop-list.clientHeight/3
   let first=current
   while(first.previousElementSibling?.offsetTop>=top)first=first.previousElementSibling
   list.scrollTop=first.offsetTop
  }
  alignRow()
  const initial=list.scrollTop
  document.fonts.ready.then(()=>{if(list.scrollTop===initial&&!filter?.value)alignRow()})
 }
}
function pathColumn(words,keys,side){
 const more=keys.length>8?link('/topics/'+focusId+'?show='+side,'View all '+arrow(),'more-step'):''
 return '<section class="steps '+side+'"><h2>'+words+'</h2>'+keys.slice(0,8).map(k=>label(k,'path','step')).join('')+more+'</section>'
}
function showPath(x){
 const root=family(x.id)
 const prev=x.pre.length?pathColumn('Builds on',x.pre,'before'):''
 const next=x.after.length?pathColumn('Leads to',x.after,'after'):''
 const nav='<div class="pageback">'+back(root,x.parent?entry(root):groups[where(root)][0],x.parent?'path':'tree')+link('/network/'+x.id,'Connections '+arrow(),'backlink')+'</div>'
 const context=!prev&&!next?'<p class="path-empty">No prerequisites or next topics listed.</p>':''
 const diagram='<div class="paths">'+svgWire+prev+cards(x.id)+next+'</div>'
 shell('<div class="study"><div class="journey">'+nav+diagram+context+'</div>'+directory(x,'path')+'</div>','learning')
 connectDirectory()
 describe(x)
}
function pathLines(c){
 if(innerWidth<=940){$('.wire',c).innerHTML='';return}
 const m=coords($('.engraving',c),c)
 let d=''
 for(let side of ['before','after']){
  const left=side==='before',x=m.x+(left?-1:1)*(Math.min(.47*m.w,.64*m.h)+6)
  for(let el of all('.'+side+' .step',c)){
   const a=coords(el,c),p=left?a.r+11:a.l-11
   const end=left?x:p,y=left?m.y:a.y
   d+=bridge(x,m.y,p,a.y,false)+dot(left?p:x,left?a.y:m.y,2.6,'var(--accent)')+
    '<path d="M'+(end-5)+' '+(y-4)+'l5 4-5 4" stroke="var(--accent)" fill="none" stroke-width="1.4"/>'
  }
 }
 $('.wire',c).innerHTML=d
}
let graph,model
function showNetwork(x){
 const first=!graph
 if(first){
  model??=buildNetwork(items,groups)
  shell(networkStage()+'<div class="inspector"></div>','universe')
  graph=mountNetwork($('.stage'),model,id=>go('/network/'+id,true),searchTopics)
 }
 const up=x.parent?label(x.parent,'network','parent'):link('/tree/'+x.id,esc(groups[where(x.id)][0]),'parent')
 const list=model.neighbors[model.index.get(x.id)].map(i=>items[i].id).filter(k=>k!==x.parent)
 const ordered=uniq([...x.children,...x.pre,...x.after,...x.rel,...list]).filter(k=>k!==x.parent&&k!==x.id)
 $('.inspector').innerHTML='<div class="selection'+(x.name.length>29?' long-title':'')+'">'+up+'<h1>'+esc(x.name)+'</h1><div class="selection-links">'+link('/read/'+x.id,'Read article '+arrow(),'read-link')+downloadBook(x.id)+'</div></div>'+(ordered.length?directory(x,'network',ordered):'')
 if(ordered.length)connectDirectory()
 graph.select(x.id,first,history.state?.camera)
}
function layout(){
 const c=$('.atlas,.paths')
 if(!c)return
 if(c.matches('.atlas'))treeLines(c)
 if(c.matches('.paths'))pathLines(c)
}
new ResizeObserver(layout).observe(page)
document.fonts.ready.then(layout);window.addEventListener('resize',layout)

function sectionList(title,ids,n=9,more=''){
 if(!ids.length)return ''
 return '<section class="related"><h2>'+esc(title)+'</h2><div>'+flow(ids.slice(0,n))+(ids.length>n&&more?link(more,'View all '+arrow(),'more'):'')+'</div></section>'
}
function readingLinks(x){
 const show='/topics/'+x.id+'?show='
 const proof=x.children.filter(k=>get(k).type==='proof')
 const research=items.filter(a=>a.date&&(a.parent===x.id||a.pre.includes(x.id))).map(a=>a.id)
 const shown=new Set([...x.pre,...x.after,...x.children,...research,x.parent])
 const others=related(x.id).filter(k=>!shown.has(k))
 return sectionList('Proofs',proof,10,show+'proofs')+sectionList('Recent work',research)+sectionList('Prerequisites',x.pre,10,show+'before')+sectionList('Next topics',x.after,6,show+'after')+sectionList('Related topics',others,8,show+'related')
}
const priority={
 'riemann-hypothesis':'The nontrivial zeros of the Riemann zeta function lie on the line with real part ½. Their locations are closely tied to the distribution of primes.',
 'fourier-analysis':'A piano string vibrates at several frequencies at once. Add its harmonics together to see the shape of the sound wave.'
}
function corrections(x){
 const latest={
 'riemann-hypothesis':['On 20 November 2026, Levent Alpöge announced a formally verified proof. In its December update, the Clay Mathematics Institute described the continuing work to understand the argument.','Clay Mathematics Institute · 23 December 2026','https://www.claymath.org/news/millennium-prize-problems-update-2/'],
 'invariant-subspace-problem':['A counterexample on the Hilbert space ℓ² was announced in December 2026.','Terence Tao · December 2026','https://arxiv.org/abs/2612.21477']
 }
 if(x.id==='birch-and-swinnerton-dyer-conjecture')return '<aside class="update">'+inline(releases[x.id].desc)+'<div class="credit">'+out('https://github.com/openai/math/blob/main/history.md','OpenAI · research archive, 19 December 2026')+out('https://www.claymath.org/news/millennium-prize-problems-update-2/','Clay Mathematics Institute · 23 December 2026')+'</div></aside>'
 const a=latest[x.id]
 return a?'<aside class="update">'+inline(a[0])+out(a[2],a[1])+'</aside>':''
}
function wireArticle(el){
 for(let a of all('a[data-w]',el)){
  const t=a.dataset.w,k=byWord.get(norm(t))
  if(k&&k!==focusId)a.href='/read/'+k
  else if(!k){a.href=wiki(t);a.target='_blank';a.rel='noopener noreferrer'}
  else a.replaceWith(...a.childNodes)
 }
}
function essayMarkup(o){
 return o.sections.map(([title,...pars])=>'<section><h2>'+esc(title)+'</h2>'+pars.map(t=>inline(t,t.includes(' = ')&&t.length<60?'eq':'')).join('')+'</section>').join('')
}
const sectionMarkup=parts=>parts.map(([head,body])=>'<details><summary>'+esc(head)+'</summary><div class="prose">'+body+'</div></details>').join('')
async function additionalSections(x,obj,reader,token){
 const indicator=$('.sections-pending',reader)
 const controller=new AbortController()
 const timeout=setTimeout(()=>controller.abort(),16000)
 try{
  const res=await fetch('/api/sections?id='+encodeURIComponent(x.id),{signal:controller.signal})
  if(!res.ok)return
  const parts=await res.json()
  if(!Array.isArray(parts)||!parts.length)return
  obj.sections=parts
  if(token!==revision||!indicator.isConnected)return
  indicator.insertAdjacentHTML('beforebegin',sectionMarkup(parts))
  wireArticle(reader)
 }catch{
  // The lead, attribution and original source are already visible.
 }finally{
  clearTimeout(timeout)
  indicator.remove()
 }
}
async function showArticle(x,token){
 const k=x.id,parent=family(k),isRoot=parent===k
 const top=back(isRoot?k:parent,isRoot?groups[where(k)][0]:entry(parent),isRoot?'tree':'read')
 const nav='<div class="pageback">'+top+link('/network/'+k,'Connections '+arrow(),'backlink')+'</div>'
 const param=control(k)
 const slider=param?'<div class="experiment"><label for="variable">'+param.label+'<output for="variable">'+valueText(param,param.start)+'</output></label><input id="variable" type="range" min="'+param.min+'" max="'+param.max+'" value="'+param.start+'"></div>':''
 let title=esc(x.name)
 let split=x.name.lastIndexOf(' ')
 if(split>0&&x.name.length<=23)title=esc(x.name.slice(0,split))+' <i>'+esc(x.name.slice(split+1))+'</i>'
 const illustrated=param||isRoot
 const cover=illustrated?'<section class="cover'+(x.name.length>21?' long-title':'')+'"><div class="covercopy"><h1>'+title+'</h1>'+inline(priority[k]||x.desc||'')+slider+'</div><div class="figure" aria-hidden="true">'+(param?diagram(k,param.start):pic(k))+'</div></section>':'<div class="shorttitle"><h1>'+title+'</h1>'+(x.desc?inline(x.desc):'')+'</div>'
 const links=readingLinks(x)
 const content='<div class="article-body"><div class="reader"><div class="loader" role="status" aria-label="Loading article"></div></div>'+(links?'<aside class="sidebar">'+links+'</aside>':'')+'</div>'
 shell('<div class="study"><div class="article-head">'+nav+cover+'</div>'+directory(x,'read')+content+'</div>','folio')
 connectDirectory()
 if(param){
  const knob=$('#variable'),output=$('output'),figure=$('.figure')
  const draw=()=>{
   const value=Number(knob.value)
   output.textContent=valueText(param,value)
   knob.style.setProperty('--amount',100*(value-param.min)/(param.max-param.min)+'%')
   knob.setAttribute('aria-valuetext',output.textContent)
   figure.innerHTML=diagram(k,value)
  }
  knob.oninput=draw;draw()
 }
 const obj=await prose(x.id)
 if(x.supp!=null&&!obj.sections.length){
  try{obj.sections=(await load('s'+x.supp))[x.id]||[]}catch{ /* The independently stored lead and source remain readable. */ }
 }
 if(token!==revision)return
 const reader=$('.reader')
 const titleClass=param?'story visual-story':'story'
 const attribution=obj.intro?wikiAttribution(x):''
 const citations=obj.original?'<div class="sources"><h2>References</h2>'+obj.original.refs.map(([name,url])=>out(url,name)).join('')+'</div>':''
 const extend=!obj.original&&!obj.sections.length&&x.supp==null&&!x.full
 const sections=extend?'<div class="loader sections-pending" role="status" aria-label="Loading article"></div>':sectionMarkup(obj.sections)
 const body=(obj.original?'<div class="essay prose">'+essayMarkup(obj.original)+'</div>':'')+corrections(x)+(obj.intro?'<div class="prose lead">'+obj.intro+'</div>':'')+sections+attribution+citations
 reader.innerHTML='<article class="'+titleClass+'">'+body+'</article>'
 wireArticle(reader)
 if(extend)additionalSections(x,obj,reader,token)
 if(param&&!x.desc&&obj.intro){
  const first=$('.lead p')
  if(first&&first.textContent.length<380&&!first.querySelector('math')){$('.covercopy .desc').textContent=first.textContent; if(all('.lead p').length>1)first.remove()}
 }
}
const linkRow=(x,mode,sub='')=>link('/'+mode+'/'+x.id,'<span>'+esc(x.name)+'</span>'+(sub?'<small>'+esc(sub)+'</small>':'')+arrow(),'row')
function subname(x){
 return x.parent?entry(x.parent):groups[where(x.id)][0]
}
function showTopics(x){
 const kind=new URLSearchParams(location.search).get('show')
 const choices={before:['Prerequisites',x.pre,'path'],after:['Next topics',x.after,'path'],related:['Connections',related(x.id),'network'],proofs:['Proofs',x.children.filter(k=>get(k).type==='proof'),'read']}
 const [heading,keys,mode]=choices[kind]||choices.related
 const listing=uniq(keys).map(get).filter(Boolean)
 shell(headline(heading,back(x.id,x.name,mode==='path'?'path':'read'))+(listing.length>18?'<input class="filter" type="search" aria-label="Filter topics" placeholder="Filter topics">':'')+'<div class="list">'+listing.map(o=>linkRow(o,mode)).join('')+'</div><p class="nomatch" hidden>No matching topics.</p>','paper topics')
 const filter=$('.filter')
 if(filter)filter.oninput=()=>{
  const key=norm(filter.value)
  let count=0
  for(const a of all('.row')){a.hidden=!norm(a.textContent).includes(key);if(!a.hidden)count++}
  $('.nomatch').hidden=count!==0
 }
}
function showIndex(){
 const letters=Array.from('ABCDEFGHIJKLMNOPQRSTUVWXYZ')
 const n=new URLSearchParams(location.search).get('letter')||'A'
 const letter=letters.includes(n)?n:'#'
 const initial=x=>/^[a-z]/.test(x.canonical)?x.canonical[0].toUpperCase():'#'
 const pageItems=searchList.filter(x=>initial(x)===letter)
 shell(headline('All topics',back(focusId),link('/research','Research fields '+arrow(),'backlink'))+'<nav class="abc" aria-label="Topic initials">'+[...letters,'#'].map(l=>link('/index?letter='+encodeURIComponent(l),l,l===letter?'chosen':'')).join('')+'</nav><div class="list">'+pageItems.map(x=>linkRow(x,'read',subname(x))).join('')+'</div>')
}
const month=(s)=>new Intl.DateTimeFormat('en',{month:'long',year:'numeric',day:s.length>7?'numeric':undefined,timeZone:'UTC'}).format(new Date(s+(s.length===7?'-01':'')))
let archive=[]
async function workIndex(){
 if(archive.length)return archive
 const [records,refs]=await Promise.all([load('work'),load('references')])
 for(const w of records){
  w.labs=w.labs||[]
  w.search=norm([w.name,w.desc,w.system,w.kind,w.origin,...w.labs,w.id,...(refs[w.id]?.papers||[]).map(p=>p[0]),w.labs.includes('Anthropic')?'Claude':'',w.labs.includes('OpenAI')?'OpenAI':'',w.labs.includes('Axiom Math')?'AxiomProver':'',w.topic?entry(w.topic):''].join(' '))
 }
 archive=records
 return archive
}
const workRoute=x=>'/recent/'+x.id
const sourceName=x=>x.labs.join(', ')||x.origin||'Post-Cutoff'
const evidence=x=>x.state==='disputed'?'Disputed':x.state==='retracted'?'Retracted':x.state==='confirmed'?'Confirmed by Post-Cutoff':x.state==='pending'?'Pending review':x.origin==='OpenAI mathematics collection'?'Research manuscript':''
const landingCredit=()=>'<div class="credit">'+out('https://github.com/icyklop/ai-math-catalogue','Post-Cutoff')+out('https://creativecommons.org/licenses/by/4.0/','Adapted research records · CC BY 4.0')+link('/credits','Sources '+arrow())+'</div>'
function workOptions(title,opts,selected){
 return '<select aria-label="'+esc(title)+'"><option value="">'+esc(title)+'</option>'+opts.map(([value,label])=>'<option value="'+esc(value)+'"'+(value===selected?' selected':'')+'>'+esc(label)+'</option>').join('')+'</select>'
}
function reportRow(x,query){
 const text=x.desc||''
 const excerpt=text.length>218?text.slice(0,215).replace(/\s+\S*$/,'')+'…':text
 const state=x.state==='disputed'||x.state==='retracted'?evidence(x):x.kind==='Research'?(x.state==='pending'?'Pending review':x.origin==='OpenAI mathematics collection'?'Manuscript':''):x.kind
 const org=sourceName(x)
 const date='<time datetime="'+x.date+'">'+month(x.date)+'<small>'+esc(org)+'</small>'+(state?'<small class="work-type">'+esc(state)+'</small>':'')+'</time>'
 const copy='<div><h2>'+esc(x.name)+'</h2>'+(excerpt?inline(excerpt):'')+'</div>'
 return link(workRoute(x)+query,date+copy+arrow(),'report')
}
async function showRecent(slug,token){
 const params=new URLSearchParams(location.search)
 const list=await workIndex()
 if(token!==revision)return
 if(slug){
  const w=list.find(x=>x.id===slug)
  if(!w)return noMatch()
  const ref=(await load('references'))[w.id]
  if(token!==revision)return
  showRecord({...w,...ref})
  return
 }
 const order=['OpenAI','Anthropic','Google','Google DeepMind','Google Research','Axiom Math','Harmonic','Meta']
 const labs=uniq(list.flatMap(x=>x.labs)).sort((a,b)=>a.localeCompare(b))
 const orgs=order.concat(labs.filter(n=>!order.includes(n)))
 const dates=uniq(list.map(x=>x.date.slice(0,7))).map(v=>[v,month(v)])
 const kinds=[['Research','Research'],['Formalization','Formalizations'],['Competition','Competitions'],['Benchmark','Benchmarks'],['company','Company releases'],['lean','Lean projects'],['Reading list','Reading lists']]
 const controls='<div class="work-tools"><input aria-label="Search recent work" type="search" placeholder="Search recent work" value="'+esc(params.get('q'))+'">'+workOptions('All organizations',orgs.map(x=>[x,x]),params.get('org'))+workOptions('All months',dates,params.get('month'))+workOptions('All types',kinds,params.get('type'))+'</div>'
 shell(headline('Recent work',back(focusId))+controls+'<div class="recent-list"></div><button type="button" class="act work-all">View all '+arrow()+'</button>'+landingCredit(),'paper archive')
 const [query,org,period,kind]=all('.work-tools input,.work-tools select')
 const more=$('.work-all'),box=$('.recent-list')
 function display(expand=false,reset=true){
  const terms=norm(query.value).split(' ').filter(Boolean)
  const filters=new URLSearchParams()
  for(const [k,input] of [['q',query],['org',org],['month',period],['type',kind]])if(input.value)filters.set(k,input.value)
  if(expand)filters.set('all','1')
  const suffix=filters.size?'?'+filters:''
  const workBack='/recent'+suffix
  if(reset)history.replaceState({top:0},'',workBack)
  const selected=list.filter(x=>{
   if(period.value&&!x.date.startsWith(period.value))return false
   if(org.value&&!(org.value==='Google'?x.labs.some(n=>n.startsWith('Google ')):x.labs.includes(org.value)))return false
   if(kind.value==='lean'){if(!(x.lean||x.hasLean))return false}
   else if(kind.value==='company'){if(!x.source||x.kind==='Reading list')return false}
   else if(kind.value?x.kind!==kind.value:x.kind==='Reading list')return false
   return terms.every(t=>x.search.includes(t))
  })
  more.hidden=expand||selected.length<=36
  if(!more.hidden)more.innerHTML='View all '+selected.length+' '+arrow()
  box.innerHTML=selected.length?(expand?selected:selected.slice(0,36)).map(x=>reportRow(x,suffix)).join(''):'<p class="desc">No matching topics.</p>'
 }
 query.addEventListener('input',()=>display())
 for(const el of [org,period,kind])el.addEventListener('change',()=>display())
 more.onclick=()=>{const y=window.scrollY;display(true);scrollTo(0,y)}
 display(params.get('all')==='1',false)
}
function showRecord(x){
 document.title=x.name+' — mathematics'
 const backURL='/recent'+location.search
 const title=headline(x.name,link(backURL,arrow(true)+' Recent work','backlink'),'<time datetime="'+x.date+'">'+month(x.date)+'</time>')
 const meta=uniq([sourceName(x),x.kind,evidence(x)]).map(esc).join(' · ')
 const summary=x.desc?inline(x.desc,'result-lead'):''
 const sections=x.sections.map(([name,text])=>'<section><h2>'+esc(name)+'</h2>'+inline(text,'paragraph')+'</section>').join('')
 const authors=x.system&&x.system!==sourceName(x)?'<p class="systems">'+esc(x.system)+'</p>':''
 const paperList=x.papers?.length?'<section class="sources"><h2>Manuscripts</h2>'+x.papers.map(([title,url,formal])=>out(url,title+(formal?' · Lean':''))).join('')+'</section>':''
 const related=uniq([x.link,x.topic]).filter(k=>get(k))
 const books=uniq(related.map(family)).map(id=>downloadBook(id,'named')).join('')
 const reading=related.length?sectionList('Related reading',related)+books:''
 const extra=x.pc&&x.kind!=='Reading list'?out(x.pc,'Post-Cutoff · record and sources'):''
 const refs='<div class="sources"><h2>References</h2>'+x.refs.map(([name,url])=>out(url,name)).join('')+extra+'</div>'
 const credit=x.pc?'<div class="credit">'+out('https://postcutoff.com/','Post-Cutoff')+out('https://creativecommons.org/licenses/by/4.0/','Adapted record · CC BY 4.0')+'</div>':''
 const links=x.labs.filter(v=>v!=='Other systems').map(lab=>link('/recent?org='+encodeURIComponent(lab),esc(lab)+' '+arrow(),'backlink')).join('')
 const dates=x.repo?'<p class="desc">The date is the creation date of the public repository.</p>':''
 const status=x.origin==='OpenAI mathematics collection'&&x.lean?'<p class="desc">OpenAI groups related manuscripts by result. A Lean label marks a paper in its formalization catalogue.</p>':''
 const notes=x.pc&&x.kind!=='Reading list'?'<p class="desc">Review status follows the cited Post-Cutoff record; verification notes describe the scope of reported checks.</p>':''
 const body='<article class="story work-text"><div class="prose">'+summary+(x.origin==='Erdős Problems'&&x.sections.length===1?'':sections)+'</div>'+paperList+refs+credit+'</article>'
 shell(title+'<p class="work-meta">'+meta+'</p>'+authors+'<div class="reading"><div class="reader">'+body+'</div><aside class="sidebar">'+reading+dates+status+notes+links+'</aside></div>','paper record')
}
async function catalog(){
 if(!msc.length)msc=await load('msc')
 return msc
}
const fieldlink=([code,t])=>link('/research/'+code,'<small>'+code+'</small><span>'+esc(t)+'</span>'+arrow(),'row msc')
const groupCode=code=>code.length===5&&code.endsWith('-XX')
function mscParent(c){
 if(!c||groupCode(c))return ''
 if(c.endsWith('xx')||c[2]==='-')return c.slice(0,2)+'-XX'
 let sub=c.slice(0,3)+'xx'
 return msc.some(([k])=>k===sub)?sub:c.slice(0,2)+'-XX'
}
async function research(code,token){
 const list=await catalog()
 if(token!==revision)return
 const current=list.find(x=>x[0]===code)
 if(code&&!current)return noMatch()
 const parent=mscParent(code),above=list.find(x=>x[0]===parent)
 const terms=code?list.filter(([k])=>mscParent(k)===code):list.filter(([k])=>groupCode(k))
 const up=code?link('/research'+(parent?'/'+parent:''),arrow(true)+esc(above?above[1]:'Research fields'),'backlink'):back(focusId)
 const name=current?.[1]||'Research fields'
 const foot='<div class="credit">'+out('https://msc2020.org/','MSC2020 · Mathematical Reviews and zbMATH')+out('https://creativecommons.org/licenses/by-nc-sa/4.0/','Adapted classification · CC BY-NC-SA')+'</div>'
 let connections=''
 if(code){
  const tokens=norm(name).split(' ').filter(z=>z.length>3&&!['other','theory','general','topics','with','from','using','applications','related','various','special','mathematical','methods','their','involving'].includes(z)).map(t=>t.replace(/s$/,''))
  const ranked=items.map(v=>{
   const score=tokens.filter(t=>v.canonical.includes(t)).length
   return [v.id,score>0?score*8+(v.code===code.slice(0,2)?4:0)+(v.type==='branch'?1:0):0]
  }).filter(z=>z[1]).sort((a,b)=>b[1]-a[1]).slice(0,7).map(v=>v[0])
  const nearby=items.filter(x=>x.code===code.slice(0,2)&&x.type==='branch').map(a=>a.id)
  if(ranked.length)connections=sectionList('Related reading',ranked)
  else if(nearby.length)connections=sectionList('In this field',nearby)
  const courses=uniq(ranked.map(family)).filter(id=>nearby.includes(id))
  const matching=courses.length?courses:nearby.length===1?nearby:[]
  connections+=matching.slice(0,2).map(id=>downloadBook(id,'named')).join('')
  connections+='<div class="sources">'+out('https://zbmath.org/?q='+encodeURIComponent('cc:'+code.replace(/-XX|xx/g,'*')),'Find publications in zbMATH')+'</div>'
 }
 shell(headline(name,up,code?'<span>'+esc(code)+'</span>':link('/index','All topics '+arrow(),'backlink'))+'<div class="list">'+terms.map(fieldlink).join('')+'</div>'+connections+foot,'paper research')
}
function credits(){
 shell(headline('Sources',back(focusId))+'<div class="prose"><h2>Articles</h2><p>English Wikipedia contributors provide the credited article excerpts. Each source link leads to the article and its contributor history. Excerpts have been selected, condensed, reformatted and linked across topics. Figures, tables and some citations have been omitted. The adapted text is available under '+out('https://creativecommons.org/licenses/by-sa/4.0/','Creative Commons Attribution–ShareAlike 4.0')+'. Follow the source for the full text, illustrations, revision history and bibliography.</p><p>The topic index draws on '+out(wiki('Lists of mathematics topics'),'Lists of mathematics topics')+' and '+out(wiki('List of theorems'),'List of theorems')+'. Research notes and individual proofs cite their sources directly.</p><h2>Research fields</h2><p>The research directory reproduces subject names and codes from '+out('https://msc2020.org/','Mathematics Subject Classification 2020')+' by Mathematical Reviews and zbMATH. Names are reformatted for display. The adapted classification retains its '+out('https://creativecommons.org/licenses/by-nc-sa/4.0/','CC BY-NC-SA license')+'.</p><h2>Recent work</h2><p>Dates refer to the release, competition or source record. The organization filter includes work by researchers using that organization’s models. Company releases are grouped separately. The list of manuscripts follows the '+out('https://github.com/openai/math','OpenAI mathematics collection')+'. Titles and summaries have been adapted. Formalization links refer to the '+out('https://github.com/openai/math/blob/main/lean/formalization.yaml','Lean catalogue')+'. The applicable '+out('/research-LICENSE.txt','Apache 2.0 license')+' accompanies the collection.</p><p>Additional research metadata, summaries, human contributions and verification notes are adapted from '+out('https://postcutoff.com/','Post-Cutoff')+' under '+out('https://creativecommons.org/licenses/by/4.0/','CC BY 4.0')+'. Its '+out('https://github.com/icyklop/ai-math-catalogue','catalogue')+' distinguishes announcements, independent checks and disputes. The June entries draw on '+out('https://github.com/teorth/erdosproblems/wiki/AI-contributions-to-Erd%C5%91s-problems','AI contributions to Erdős problems')+' and the '+out('https://github.com/teorth/erdosproblems','Erdős problems index')+'.</p><h2>Typography</h2><p>'+out('/eb-garamond-LICENSE.txt','EB Garamond')+' and '+out('/dm-sans-LICENSE.txt','DM Sans')+' are distributed under the SIL Open Font License.</p></div>')
}
function searchTopics(q){
 q=norm(q)
 const terms=q.split(' ')
 const defaults=['counting','addition','pythagorean-theorem','fourier-analysis','riemann-hypothesis','graph-theory']
 const score=x=>x.canonical===q?0:byWord.get(q)===x.id?1:x.canonical.startsWith(q)?2:x.canonical.includes(' '+q)?3:4
 return q?items.filter(x=>(x.search.includes(q)||terms.every(t=>x.canonical.includes(t)))||byWord.get(q)===x.id).sort((a,b)=>score(a)-score(b)||a.name.length-b.name.length).slice(0,12):defaults.map(get)
}
function openSearch(){
 if(graph){graph.search();return}
 if(!data)return
 input.value=''
 dialog.showModal()
 input.focus()
 updateSearch()
 catalog().then(()=>{if(dialog.open)updateSearch()}).catch(()=>{})
 workIndex().then(()=>{if(dialog.open)updateSearch()}).catch(()=>{})
}
function updateSearch(){
 const q=norm(input.value),code=input.value.trim().toUpperCase()
 const picks=searchTopics(q)
 const fields=q?msc.filter(([k,t])=>k.toUpperCase().startsWith(code)||norm(t).includes(q)).slice(0,5):[]
 const results=q.length>2?archive.filter(x=>x.kind!=='Reading list'&&x.search.includes(q)).sort((a,b)=>Number(norm(b.name).includes(q))-Number(norm(a.name).includes(q))).slice(0,5):[]
 const found=results.length?'<h3>Recent work</h3>'+results.map(x=>linkRow(x,'recent',sourceName(x))).join('')+link('/recent?q='+encodeURIComponent(input.value),'View all '+arrow(),'dir'):''
 matches.innerHTML=picks.map(x=>linkRow(x,'read',subname(x))).join('')+found+(fields.length?'<h3>Research fields</h3>'+fields.map(fieldlink).join(''):'')+(!q?link('/index','All topics '+arrow(),'dir')+link('/research','Research fields '+arrow(),'dir'):'')+(!picks.length&&!fields.length&&!results.length?'<p>No matching topics.</p>':'')
 matches.scrollTop=0
}
input.oninput=updateSearch
$('#search-form').onsubmit=e=>{e.preventDefault();$('.matches a')?.click()}
dialog.addEventListener('click',e=>{if(e.target===dialog&&!(e.clientX>=dialog.getBoundingClientRect().left&&e.clientX<=dialog.getBoundingClientRect().right&&e.clientY>=dialog.getBoundingClientRect().top&&e.clientY<=dialog.getBoundingClientRect().bottom))dialog.close()})
document.addEventListener('keydown',e=>{
 if(!data)return
 if(((e.metaKey||e.ctrlKey)&&e.key.toLowerCase()==='k')||(e.key==='/'&&!e.target.closest('input'))){e.preventDefault();if(!dialog.open)openSearch();else input.focus()}
 if(dialog.open&&['ArrowDown','ArrowUp'].includes(e.key)){
  e.preventDefault()
  const links=all('.matches a'),i=links.indexOf(document.activeElement)
  if(i<=0&&e.key==='ArrowUp')input.focus()
  else links[Math.min(links.length-1,i+(e.key==='ArrowDown'?1:-1))]?.focus()
 }
})
const atlasReady=boot().catch(error=>error)
render().catch(routeError)



