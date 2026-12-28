import * as T from './three.js'

export const ink='#201d20', gold='#c08b39', chalk='#f4ecda', red='#c52b28', blue='#1f568c'
const V=T.Vector3, tau=Math.PI*2, Y=new V(0,1,0), Z=new V(0,0,1)
export const pt=([x,y,z=0])=>new V(x,-y,z)
export const clamp=(x,lo,hi)=>Math.min(hi,Math.max(lo,x))
export const lerp=(a,b,t)=>a+(b-a)*t
export function disposeGroup(node){
  const unique=new Set()
  node.traverse(o=>{if(o.geometry)unique.add(o.geometry)})
  for(const g of unique)g.dispose()
  node.removeFromParent()
}

// Author in coordinates of the painted surface. The third coordinate measures the
// relief towards the observer, in exactly the same units as the other two axes.
export function bench(engine,spec,simple=false){
  const root=new T.Group()
  const [cx,cy,length]=spec.frame
  const unit=10/length
  const world=p=>pt(p).sub(pt([cx,cy])).multiplyScalar(unit)
  root.scale.setScalar(unit)
  root.position.copy(world([0,0]))
  engine.scene.add(root)
  let parent=root, inactive=false
  const far=simple===2
  const sphere=new T.SphereGeometry(1,far?14:simple?24:64,far?8:simple?16:44)
  const small=new T.SphereGeometry(1,far?8:simple?12:32,far?6:simple?8:22)
  function group(fn){
    const next=new T.Group()
    const last=parent
    parent.add(next);parent=next
    fn(next)
    parent=last
    return next
  }
  function decoration(fn){
    inactive=true
    const g=group(fn)
    inactive=false
    return g
  }
  function place(geometry,p,color=ink,style='silk',alpha){
    const m=engine.paint(color,style,alpha)
    const o=new T.Mesh(geometry,m)
    o.position.copy(pt(p))
    if(inactive||style==='veil'||style==='ink')o.layers.set(1)
    o.userData.ignore=inactive
    parent.add(o)
    return o
  }
  function ball(p,r,col,style='lacquer',alpha){
    const m=place(r*unit>.32?sphere:small,p,col,style,alpha)
    m.scale.setScalar(r)
    m.userData.radius=r*unit
    return m
  }
  function rod(a,b,r=.7,col=ink,style='wire',end=r){
    const u=pt(a),v=pt(b),d=v.clone().sub(u)
    const len=d.length()
    const geo=new T.CylinderGeometry(end,r,len,far?3:simple?5:r*unit>.04?28:9)
    const m=place(geo,[0,0],col,style)
    m.position.lerpVectors(u,v,.5)
    m.quaternion.setFromUnitVectors(Y,d.normalize())
    return m
  }
  function wire(points,r=.7,col=ink,style='wire'){
    return group(()=>points.slice(1).forEach((p,i)=>rod(points[i],p,r,col,style)))
  }
  function bow(points,r=2,col=ink,style='lacquer',cubic=false,closed=false){
    const nodes=points.map(pt)
    const curve=cubic?new T.CubicBezierCurve3(...nodes):new T.CatmullRomCurve3(nodes,closed)
    return place(new T.TubeGeometry(curve,Math.max(cubic&&!far?96:24,nodes.length*(far?3:simple?5:10)),r,far?4:simple?5:r*unit>.055?24:12,closed),[0,0],col,style)
  }
  function loop(p,r,t,col=ink,style='wire',start=0,arc=360){
    const geo=new T.TorusGeometry(r,t,far?4:simple?5:t*unit>.048?24:10,Math.max(10,Math.round((far?28:simple?52:164)*arc/360)),arc*tau/360)
    const m=place(geo,p,col,style)
    m.rotation.z=-tau*(start+arc)/360
    return m
  }
  function polygon(points,z,d,col,style='pigment',bevel,alpha){
    const [x,y]=points[0]
    const shape=new T.Shape(points.map(([a,b])=>new T.Vector2(a-x,y-b)))
    return cut(shape,[x,y,z],d,col,style,bevel,alpha)
  }
  function cut(shape,pos,d,col,style='pigment',bevel,alpha){
    const b=bevel??Math.min(d*.17,.014/unit)
    const geo=new T.ExtrudeGeometry(shape,{depth:simple?d:Math.max(d-2*b,.01),curveSegments:far?8:simple?12:48,
      bevelEnabled:!simple&&b>0,bevelThickness:b,bevelSize:b,bevelSegments:3})
    geo.translate(0,0,-d/2+(simple?0:b))
    const o=place(geo,pos,col,style,alpha)
    geo.computeBoundingSphere()
    const center=geo.boundingSphere.center.clone()
    geo.translate(-center.x,-center.y,-center.z)
    o.position.add(center)
    return o
  }
  function tile(p,w,h,d,col,angle=0,style='silk',b){
    const o=polygon([[-w/2,-h/2],[w/2,-h/2],[w/2,h/2],[-w/2,h/2]],0,d,col,style,b)
    o.position.copy(pt(p))
    o.rotation.z=-angle*tau/360
    return o
  }
  function disc(p,r,d,col,style='silk',start=0,arc=360,inner=0,alpha){
    const path=new T.Shape()
    const a=-(start+arc)*tau/360,b=-start*tau/360
    path.absarc(0,0,r,a,b,false)
    if(inner>0&&arc===360){
      const hole=new T.Path()
      hole.absarc(0,0,inner,0,tau,true)
      path.holes.push(hole)
    }else if(inner>0)path.absarc(0,0,inner,b,a,true)
    else if(arc<360)path.lineTo(0,0)
    path.closePath()
    return cut(path,p,d,col,style,Math.min(d*.17,r*.015,.017/unit),alpha)
  }
  // Revolve a cross section of a turned metal or resin moulding around the z axis.
  function turn(p,profile,col,style='lacquer',start=0,arc=360){
    const outline=profile.map(([r,z])=>new T.Vector2(r,z))
    const geo=new T.LatheGeometry(outline,Math.max(40,Math.ceil((simple?68:224)*arc/360)),0,tau*arc/360)
    geo.rotateX(Math.PI/2)
    geo.rotateZ((90-start-arc)*tau/360)
    return place(geo,p,col,style)
  }
  // Loft a band of varying width and depth. Sections run from one edge to the other.
  function loft(sections,thick,col,style='pigment',alpha){
    const verts=[],ids=[]
    const left=new T.CatmullRomCurve3(sections.map(s=>pt(s[0]))),right=new T.CatmullRomCurve3(sections.map(s=>pt(s[1])))
    const steps=(sections.length-1)*(far?3:simple?6:14)
    for(let i=0;i<=steps;i++){
      const a=left.getPoint(i/steps),b=right.getPoint(i/steps)
      const n=b.clone().sub(a).cross(left.getTangent(i/steps)).normalize().multiplyScalar(thick/2)
      for(const [v,s] of [[a,1],[b,1],[b,-1],[a,-1]]){
        const w=v.clone().addScaledVector(n,s)
        verts.push(w.x,w.y,w.z)
      }
      if(i)for(let j=0;j<4;j++){
        const k=4*i+j,m=4*i+(j+1)%4
        ids.push(k-4,m-4,k,k,m-4,m)
      }
    }
    const e=4*steps
    ids.push(0,2,1,0,3,2,e,e+1,e+2,e,e+2,e+3)
    const g=new T.BufferGeometry()
    g.setAttribute('position',new T.Float32BufferAttribute(verts,3))
    g.setIndex(ids);g.computeVertexNormals()
    return place(g,[0,0],col,style,alpha)
  }
  function grid(p,rows,cols,step,angle,fill,depth=4){
    const a=angle*tau/360
    return group(()=>{
      for(let j=0;j<rows;j++)for(let i=0;i<cols;i++){
        const cell=fill(i,j)
        if(cell){
          const [col,h=0,style='silk']=Array.isArray(cell)?cell:[cell]
          const x=p[0]+(i*Math.cos(a)-j*Math.sin(a))*step
          const y=p[1]+(i*Math.sin(a)+j*Math.cos(a))*step
          tile([x,y,p[2]+h],step*.97,step*.97,depth,col,angle,style,step*.012)
        }
      }
    })
  }
  return {engine,root,unit,world,group,decoration,place,ball,rod,wire,bow,loop,
    polygon,cut,disc,tile,turn,loft,grid,dispose(){disposeGroup(root);sphere.dispose();small.dispose()}}
}
export function normalTo(mesh,v){
  mesh.quaternion.setFromUnitVectors(Z,v.clone().normalize())
  return mesh
}
