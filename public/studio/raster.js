// Keep the same meshes and camera on browsers without a WebGL 2 context.
// A small CPU rasterizer clips against the near plane and depth-tests each sample.
import * as T from './three.js'
import {settings,positionEye} from './light.js'

const rgb=hex=>new T.Color(hex).convertLinearToSRGB().toArray().map(c=>c*255)

export function raster(canvas,context){
  const eye=new T.PerspectiveCamera(),scene=new T.Scene()
  const transform=new T.Matrix4(),mvp=new T.Matrix4()
  const surfaces=new Map()
  const center=new T.Vector3()
  let image,zBuffer,pixels,width=0,height=0,ground=rgb('#f2ecde')
  let coords=new Float32Array(1024),color,alpha,polish,water,relief,glass
  function paint(hex,style='silk',opacity){
    const name=[hex,style,opacity].join('/')
    if(surfaces.has(name))return surfaces.get(name)
    const [spec,,a]=settings[style]
    const material=new T.MeshBasicMaterial({color:hex,opacity:opacity??a,side:T.DoubleSide})
    material.transparent=material.opacity<1
    material.userData={rgb:rgb(hex),spec,lens:style==='lens'}
    surfaces.set(name,material)
    return material
  }
  function background(mix){
    const a=eye.matrixWorld.elements,px=eye.position.x,py=eye.position.y,pz=eye.position.z
    const u=1/eye.projectionMatrix.elements[0],v=1/eye.projectionMatrix.elements[5]
    const row=width*4
    for(let j=0;j<height;j++){
      const y=(1-2*j/height)*v
      const dy=y*a[5]-a[9]
      const t=mix&&dy<-.001?(-5.72-py)/dy:0
      const far=Math.min(1,Math.max(0,(t-15)/43))
      const sky=Math.sqrt(Math.min(1,Math.max(dy,0)))
      const shade=5-11*j/height
      const r=ground[0]+shade,g=ground[1]+shade,b=ground[2]+shade
      const hazeR=t?230+21*far:251-78*sky
      const hazeG=t?216+23*far:239-42*sky
      const hazeB=t?194+27*far:221-12*sky
      for(let i=0,k=j*row;i<width;i++,k+=4){
        let R=hazeR,G=hazeG,B=hazeB
        if(t>0&&t<58){
          const x=(2*i/width-1)*u
          const X=px+t*(x*a[0]+y*a[4]-a[8]),Z=14+pz+t*(x*a[2]+y*a[6]-a[10])
          const circle=X*X+Z*Z
          if(circle>181&&circle<212){R-=98*(1-far);G-=37*(1-far);B-=24*(1-far)}
          if(Math.abs((X-9)**2+(Z-6)**2-121)<15){R+=6*(1-far);G-=38*(1-far);B-=95*(1-far)}
          if(Math.abs((X+13)**2+(Z+10)**2-289)<6){R-=40*(1-far);G-=128*(1-far);B-=125*(1-far)}
        }
        pixels[k]=r+mix*(R-r);pixels[k+1]=g+mix*(G-g);pixels[k+2]=b+mix*(B-b);pixels[k+3]=255
      }
    }
  }
  // Every vertex stores screen x,y, projected z, lighting and homogeneous w.
  function triangle(a,b,c){
    const v=coords
    const ax=v[a],ay=v[a+1],bx=v[b],by=v[b+1],cx=v[c],cy=v[c+1]
    const area=(bx-ax)*(cy-ay)-(by-ay)*(cx-ax)
    if(Math.abs(area)<.00001||glass&&area>0)return
    const x0=Math.max(0,Math.ceil(Math.min(ax,bx,cx))),x1=Math.min(width-1,Math.floor(Math.max(ax,bx,cx)))
    const y0=Math.max(0,Math.ceil(Math.min(ay,by,cy))),y1=Math.min(height-1,Math.floor(Math.max(ay,by,cy)))
    if(x1<x0||y1<y0)return
    const au=(by-cy)/area,av=(cx-bx)/area,bu=(cy-ay)/area,bv=(ax-cx)/area
    const az=v[a+2],bz=v[b+2],cz=v[c+2],al=v[a+3],bl=v[b+3],cl=v[c+3]
    const sign=area>0?-1:1
    for(let y=y0;y<=y1;y++){
      let s=(x0-cx)*au+(y-cy)*av,t=(x0-cx)*bu+(y-cy)*bv
      for(let x=x0,k=y*width+x0;x<=x1;x++,k++,s+=au,t+=bu){
        const w=1-s-t
        if(s<0||t<0||w<0)continue
        const z=az*s+bz*t+cz*w
        if(z>zBuffer[k]||z< -1)continue
        const diffuse=Math.max(0,sign*(al*s+bl*t+cl*w))
        const L=1+relief*(-.51+.65*diffuse)
        const S=polish*relief*Math.max(0,1-(1-diffuse)*13)**3*86
        const coverage=1-alpha
        const q=k*4
        for(let d=0;d<3;d++){
          const col=color[d]*L+S
          pixels[q+d]=pixels[q+d]*coverage+(col+water*(239-col))*alpha
        }
        if(alpha===1)zBuffer[k]=z
      }
    }
  }
  function clip(a,b,c,k,near){
    const v=coords
    const point=(i,j,out)=>{
      const w=v[i+4],u=v[j+4],f=(near-w)/(u-w)
      for(let d=0;d<2;d++)v[out+d]=(w*v[i+d]*(1-f)+u*v[j+d]*f)/near
      v[out+2]=-1
      v[out+3]=v[i+3]+f*(v[j+3]-v[i+3])
    }
    let previous=c,len=0
    const indices=[]
    for(const i of [a,b,c]){
      if((v[i+4]>=near)!==(v[previous+4]>=near)){
        point(previous,i,k)
        indices[len++]=k;k+=5
      }
      if(v[i+4]>=near)indices[len++]=i
      previous=i
    }
    for(let i=2;i<len;i++)triangle(indices[0],indices[i-1],indices[i])
  }
  function mesh(o,mix){
    const g=o.geometry,m=o.material
    const p=g.attributes.position,n=g.attributes.normal
    const needed=p.count*5
    if(needed+10>coords.length)coords=new Float32Array(needed+10)
    const v=coords
    transform.multiplyMatrices(eye.matrixWorldInverse,o.matrixWorld)
    mvp.multiplyMatrices(eye.projectionMatrix,transform)
    const a=mvp.elements,b=transform.elements
    const scale=1/Math.hypot(b[0],b[1],b[2])
    const a0=(-.4*b[0]+.58*b[1]+.71*b[2])*scale
    const a1=(-.4*b[4]+.58*b[5]+.71*b[6])*scale
    const a2=(-.4*b[8]+.58*b[9]+.71*b[10])*scale
    let xmin=width,xmax=0,ymin=height,ymax=0
    let cut=false
    const near=eye.projectionMatrix.elements[15]===1?-Infinity:eye.near
    for(let i=0,k=0;i<p.count;i++,k+=5){
      const x=p.getX(i),y=p.getY(i),z=p.getZ(i)
      const w=a[3]*x+a[7]*y+a[11]*z+a[15]||1e-9
      const X=((a[0]*x+a[4]*y+a[8]*z+a[12])/w+1)*width*.5-.5
      const Y=(1-(a[1]*x+a[5]*y+a[9]*z+a[13])/w)*height*.5-.5
      v[k]=X;v[k+1]=Y;v[k+2]=(a[2]*x+a[6]*y+a[10]*z+a[14])/w
      v[k+3]=n.getX(i)*a0+n.getY(i)*a1+n.getZ(i)*a2
      v[k+4]=w
      if(w<near)cut=true
      xmin=Math.min(xmin,X);xmax=Math.max(xmax,X)
      ymin=Math.min(ymin,Y);ymax=Math.max(ymax,Y)
    }
    if(!cut&&(xmax<0||xmin>width||ymax<0||ymin>height))return
    color=m.userData.rgb;alpha=m.opacity;polish=m.userData.spec;glass=m.userData.lens
    water=mix*Math.min(.8,Math.max(0,(-o.userData.viewZ-6)*.022))
    const idx=g.index?.array
    const count=idx?idx.length:p.count
    for(let i=0;i<count;i+=3){
      const a=(idx?idx[i]:i)*5,b=(idx?idx[i+1]:i+1)*5,c=(idx?idx[i+2]:i+2)*5
      if(!cut||v[a+4]>=near&&v[b+4]>=near&&v[c+4]>=near)triangle(a,b,c)
      else if(v[a+4]>=near||v[b+4]>=near||v[c+4]>=near)clip(a,b,c,needed,near)
    }
  }
  function draw(state){
    const mix=state.walk?.mix||0
    positionEye(eye,state,mix)
    relief=state.depth
    const ratio=Math.min(state.live?.69:1.6,Math.sqrt((state.live?154000:1330000)/(state.width*state.height)))
    const w=Math.round(state.width*ratio),h=Math.round(state.height*ratio)
    if(width!==w||height!==h){
      canvas.width=width=w;canvas.height=height=h
      image=context.createImageData(width,height);pixels=image.data
      zBuffer=new Float32Array(width*height)
    }
    zBuffer.fill(1)
    background(mix)
    scene.updateMatrixWorld()
    const solid=[],clear=[]
    scene.traverseVisible(o=>{
      if(!o.isMesh)return
      const geo=o.geometry
      if(!geo.boundingSphere)geo.computeBoundingSphere()
      center.copy(geo.boundingSphere.center).applyMatrix4(o.matrixWorld).applyMatrix4(eye.matrixWorldInverse)
      const size=geo.boundingSphere.radius*o.matrixWorld.getMaxScaleOnAxis()
      if(center.z-size>0)return
      o.userData.viewZ=center.z
      if(o.material.transparent)clear.push(o)
      else solid.push(o)
    })
    solid.sort((a,b)=>b.userData.viewZ-a.userData.viewZ)
    clear.sort((a,b)=>a.userData.viewZ-b.userData.viewZ)
    for(const o of solid)mesh(o,mix)
    for(const o of clear)mesh(o,mix)
    context.putImageData(image,0,0)
  }
  function free(){
    for(const mat of surfaces.values())mat.dispose()
    surfaces.clear()
  }
  return {eye,scene,draw,paint,low:true,dirty(){},free,tint(hex){ground=rgb(hex)},dispose:free}
}
