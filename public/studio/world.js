import * as T from './three.js'
import {bench,clamp,ink,gold} from './forms.js'
import {works} from './works.js'
import {compact} from './batch.js'

const pi=Math.PI
const V=T.Vector3
export const Y=new V(0,1,0)
const X=new V(1,0,0)

export function eyePose(spec){
  const [x,y,z,yaw,pitch]=spec.entry
  const walk={yaw,pitch,position:new V(x,y,z),quaternion:new T.Quaternion(),mix:0}
  look(walk,0,0)
  return walk
}
export function look(w,dx,dy){
  w.yaw-=dx
  w.pitch=clamp(w.pitch-dy,-1.545,1.545)
  w.quaternion.setFromAxisAngle(Y,w.yaw).multiply(new T.Quaternion().setFromAxisAngle(X,w.pitch))
}

// The band inlaid in the floor has radius 14. Consecutive works sit one sixth
// of a turn apart. The first one stays exactly where it was in the close view.
export function promenade(engine,first,main){
  const obstacles=[],places=[],neighbors=[]
  function locate(work,origin,node){
    places.push({work,origin})
    node.updateWorldMatrix(true,true)
    node.traverse(o=>{
      const r=o.userData.radius
      if(r>.26)obstacles.push([o.getWorldPosition(new V()),r+.072])
    })
  }
  locate(first,new V(),main.root)
  const start=works.indexOf(first)
  for(let i=1;i<works.length;i++){
    const work=works[(start+i)%works.length]
    const a=i*2*pi/works.length
    const origin=new V(14*Math.sin(a),0,14*(Math.cos(a)-1))
    function make(detail){
      const b=bench(engine,work,detail)
      work.model(b)
      b.root.rotation.y=pi+a
      b.root.position.applyAxisAngle(Y,pi+a).add(origin)
      if(detail===2)locate(work,origin,b.root)
      return compact(engine,b)
    }
    neighbors.push({origin,make,levels:[null,null,make(2)],visible:2})
  }
  const outer=bench(engine,{frame:[0,0,10]},2)
  // The silhouettes at the horizon recall the pairs of arcs, fans and diagonal
  // strokes in the paintings. Gaps between them keep the six paths unobstructed.
  const {ball,loop,rod,bow,decoration,polygon}=outer
  const point=(a,r,y)=>[Math.sin(a)*r,-y,Math.cos(a)*r-14]
  const palette=['#dd7b25','#206d77','#cf3f30','#152838','#d69338','#376584']
  decoration(()=>{
    for(let i=0;i<6;i++){
      const a=(i+.48)*pi/3
      const c=palette[i],s=point(a,28,-3)
      for(let k=0;k<(i%2?3:2);k++){
        const ring=loop(s,10+(i%3)*1.7+k*.75,k===0?.24:.045,k===0?ink:gold,'wire')
        ring.rotation.y=a+i*.32
        ring.rotation.x=i%2?.17:-.28
      }
      const u=point(a-.22,22,6+i*.64)
      ball(u,1.25+(i%3)*.64,c,'silk')
      ball(point(a+.18,23,5+i*.36),i%2?.62:.41,ink)
      if(i%2)rod(point(a-.45,25,-5.7),point(a+.21,26,12),.36,ink,'wire',.025)
      else{
        const p=point(a+.33,26,2.8),q=point(a+.1,23,11.3),r=point(a-.32,24,1.1)
        polygon([p,q,r],p[2],.09,c,'veil',.025,.45)
      }
      for(let j=0;j<3;j++){
        const h=8.4+j*.38
        bow([point(a-.31,26,1),point(a-.33,16,h),point(a+.56,5,h+.44),point(a+1,16,h-2)],.035+j*.009,
          j===1?'#bd4926':ink,'wire',true)
      }
    }
  })
  const horizon=compact(engine,outer)
  engine.dirty()
  function nearest(p){
    return places.reduce((a,b)=>a.origin.distanceToSquared(p)<b.origin.distanceToSquared(p)?a:b)
  }
  // A distant composition occupies only a small fraction of the screen. Use the
  // original mouldings and bevels again when the visitor reaches that sculpture.
  function detail(position,live){
    for(const item of neighbors){
      const distance=position.distanceTo(item.origin)
      const fast=engine.low&&live
      const lod=distance<8?(fast?1:0):fast||distance>26?2:1
      if(lod===item.visible)continue
      item.levels[lod]??=item.make(lod)
      item.levels[item.visible].root.visible=false
      item.levels[lod].root.visible=true
      item.visible=lod
    }
  }
  // Slide around the larger orbs, but let the visitor cross a wash of colour or
  // a fine wire. Substeps stop a quick wheel gesture from jumping through a ball.
  function move(p,delta){
    const steps=Math.max(1,Math.ceil(delta.length()/.16))
    const off=new V()
    for(let j=0;j<steps;j++){
      p.addScaledVector(delta,1/steps)
      for(const [c,r] of obstacles){
        if(p.distanceToSquared(c)<r*r){
          off.subVectors(p,c)
          if(!off.lengthSq())off.z=1
          p.copy(c).addScaledVector(off.normalize(),r)
        }
      }
      p.y=clamp(p.y,-5.35,12)
      const r=Math.hypot(p.x,p.z+14)
      if(r>33){p.x*=33/r;p.z=(p.z+14)*33/r-14}
    }
  }
  function dispose(){
    for(const item of neighbors)for(const other of item.levels)other?.dispose()
    horizon.dispose()
    engine.dirty()
  }
  return {move,nearest,dispose,detail}
}
