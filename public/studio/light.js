import * as T from './three.js'

// Coordinates stay in the sculpture's space when the eye moves. A parallel light records
// the nearest surface in a second camera. The gap to that surface sets the penumbra.
const shade = `
uniform mat4 fromLight;
uniform sampler2D atlas;
uniform sampler2D paper;
uniform float relief;
uniform float live;
uniform float inside;
uniform vec2 pixels;
float grain(vec2 xy) {
  return texture2D(paper,xy).r - 0.5;
}
float shadeAt(vec3 world,float bias) {
  if(relief<.001) return 0.;
  vec3 p=(fromLight*vec4(world,1.)).xyz*.5+.5;
  if(any(greaterThan(abs(p.xy-.5),vec2(.5)))) return 0.;
  #ifdef ECONOMY
  if(live>.5){
    vec2 d=vec2(.0014,0.);
    float depth=p.z-bias;
    return .25*(
      step(texture2D(atlas,p.xy+d.xy).x,depth)+step(texture2D(atlas,p.xy-d.xy).x,depth)+
      step(texture2D(atlas,p.xy+d.yx).x,depth)+step(texture2D(atlas,p.xy-d.yx).x,depth));
  }
  #endif
  float phase=6.2831853*fract(52.982*fract(dot(gl_FragCoord.xy,vec2(.06711056,.00583715))));
  vec2 axis=vec2(sin(phase),cos(phase));
  mat2 spin=mat2(-.737369,.67549,-.67549,-.737369);
  float spread=0., hits=0.;
  float front=p.z-bias;
  for(int i=0;i<6;i++){
    vec2 o=axis*(float(i)*.004);
    float d=front-texture2D(atlas,p.xy+o).x;
    if(d>0.){spread+=min(d,.24);hits+=1.;}
    axis=spin*axis;
  }
  float radius=clamp(.39*spread/max(1.,hits),.00068,.063);
  float count=live>.5?7.:18.;
  float covered=0.;
  for(int i=0;i<18;i++){
    if(float(i)>=count) break;
    vec2 coord=p.xy+axis*(radius*sqrt((float(i)+.5)/count));
    float z=texture2D(atlas,coord).x;
    covered+=smoothstep(0.,.0006,front-z);
    axis=spin*axis;
  }
  return covered/count;
}
`

const vertexShader=`
varying vec3 vWorld;
varying vec3 vNormal;
varying vec3 vModel;
void main(){
  vec4 p=modelMatrix*vec4(position,1.);
  vWorld=p.xyz;
  vModel=position;
  vNormal=normalize(normalMatrix*normal);
  gl_Position=projectionMatrix*viewMatrix*p;
}
`

const fragmentShader=shade+`
varying vec3 vWorld;
varying vec3 vNormal;
varying vec3 vModel;
uniform vec3 pigment;
uniform vec4 finish; // polished surface, metal, opacity, paper tooth
uniform float glint;
uniform float focus;
uniform vec3 lightDir;
float lobe(vec3 R,vec3 l,float strength) {
  return pow(max(dot(R,normalize(l)),0.),strength);
}
void main(){
  if(inside>.99&&vWorld.y< -5.72)discard;
  vec3 N=normalize(vNormal);
  if(!gl_FrontFacing) N=-N;
  vec3 E=normalize((viewMatrix*vec4(cameraPosition-vWorld,0.)).xyz);
  vec3 L=normalize(mix(vec3(-.54,.71,.83),mat3(viewMatrix)*lightDir,inside));
  vec3 R=reflect(-E,N);
  float f=max(dot(N,E),0.);
  float polish=finish.x, metal=finish.y;
  float fresnel=pow(1.-f,3.);
  float diffuse=max(dot(N,L),0.);
  float rim=lobe(R,vec3(1.,.18,-.45),7.);
  float side=lobe(R,vec3(-1.,.52,-.32),5.);
  float rough=grain((vWorld.xy+vWorld.z*vec2(.6,-.77))*.49);
  float wear=grain((vModel.xz+vModel.y*vec2(.5,-.73))*.043);
  float noise=grain(gl_FragCoord.xy/256.);
  float occlusion=shadeAt(vWorld,.00038+.00094*(1.-diffuse));
  float visible=1.-occlusion;
  float top=.5+.5*mix(N.y,dot(N,viewMatrix[1].xyz),inside);
  vec3 sky=mix(vec3(.48,.36,.26),vec3(.62,.73,.86),top);
  vec3 fill=sky*(.72+.13*f)*(.78+.22*visible);
  vec3 key=vec3(1.,.96,.88)*(.72*diffuse*visible);
  vec3 albedo=pigment*(1.+finish.w*(.08*rough+.042*wear));
  vec3 base=albedo*(fill+key+.08)+(.04+.14*metal)*sky*(1.-f);
  base+=albedo*vec3(1.,.52,.31)*.24*pow(max(-N.y,0.),3.);
  vec3 lamp=vec3(1.,.98,.89);
  float shine=.17*lobe(R,L,7.)+.51*lobe(R,L,68.)+.28*lobe(R,L,245.);
  float strip=pow(max(0.,dot(normalize(R.xz),normalize(vec2(-.62,.75)))),53.)*
              pow(max(0.,1.-abs(R.y-.39)),3.);
  vec3 spec=lamp*(shine+.45*strip)*visible+vec3(.73,.85,1.)*rim*.46+lamp*side*.3;
  vec3 alloy=vec3(.53,.62,.71)*smoothstep(-.38,.7,R.y);
  alloy+=.72*lamp*pow(max(0.,1.-abs(R.y-.61)),8.);
  alloy+=.17*vec3(1.,.6,.25)*pow(max(0.,-R.y),4.);
  base=mix(base,(base*.55+alloy*pigment),metal);
  base+=spec*polish*mix(vec3(1.),pigment+.18,metal);
  base+=vec3(.6,.7,.9)*(.055+.21*polish)*fresnel;
  base+=smoothstep(.83,.995,f)*glint*.10;
  vec3 pigmentOnly=pigment*(1.+rough*.07);
  vec3 color=mix(pigmentOnly,base,relief);
  color+=noise*(.022+.034*finish.w);
  color+=fresnel*vec3(.98,.62,.24)*focus*.61;
  float opacity=mix(finish.z,min(1.,finish.z+fresnel*.44),relief);
  if(inside>0.){
    float D=length(cameraPosition-vWorld);
    float mist=smoothstep(3.,46.,D);
    vec3 haze=mix(vec3(1.,.949,.86),vec3(.74,.81,.85),smoothstep(.0,1.,(vWorld.y-cameraPosition.y)/max(.01,D)));
    color=mix(color,haze,inside*mist*.83);
    if(finish.z<1.)opacity*=1.-.4*inside;
  }
  gl_FragColor=vec4(color,opacity);
}
`

const wallShader=shade+`
uniform mat4 worldRay;
uniform float distanceToWall;
uniform vec3 ground;
uniform sampler2D reflection;
float lineAt(float d,float w){
  float pixel=max(.0004,fwidth(d));
  return 1.-smoothstep(w-.5*pixel,w+.5*pixel,abs(d));
}
vec3 space(vec3 ray, vec2 uv, float grainValue){
  vec3 dir=normalize(ray);
  float altitude=clamp(dir.y*1.2,0.,1.);
  vec3 fog=vec3(.99,.954,.887);
  vec3 sky=mix(fog,vec3(.51,.68,.75),sqrt(altitude)*.86);
  sky+=.23*pow(max(dot(dir,normalize(vec3(-.65,.55,.64))),0.),9.);
  float t=(-5.72-cameraPosition.y)/min(-.0003,dir.y);
  vec3 p=cameraPosition+dir*t;
  vec2 x=p.xz+vec2(0.,14.);
  float radius=length(x);
  float bearing=atan(x.x,x.y);
  vec3 floorColor=vec3(.896,.842,.747);
  float seam=max(lineAt(mod(x.x+1.25,2.5)-1.25,.007),lineAt(mod(x.y+1.25,2.5)-1.25,.007));
  floorColor-=seam*.072*(1.-smoothstep(12.,24.,t));
  float jade=lineAt(radius-14.,.55)*.56;
  float amber=lineAt(length(x-vec2(9.,6.))-11.,.69)*.66;
  float garnet=lineAt(length(x+vec2(13.,-10.))-17.,.17);
  floorColor=mix(floorColor,vec3(.17,.48,.5),jade);
  floorColor=mix(floorColor,vec3(.95,.65,.2),amber);
  floorColor=mix(floorColor,vec3(.73,.21,.15),garnet*.88);
  float border=max(lineAt(radius-13.2,.021),lineAt(radius-14.8,.021));
  float ticks=lineAt(radius-14.,.82)*lineAt(sin(36.*bearing),.059);
  floorColor=mix(floorColor,vec3(.17,.157,.153),max(border,ticks*.55)*.88);
  float shadow=shadeAt(p,.0006);
  floorColor*=1.-shadow*vec3(.37,.34,.29);
  float level=1.+(live<.5?1.:0.)+clamp(t*.04,0.,2.);
  vec4 reflected=texture2D(reflection,vec2(uv.x,1.-uv.y),level);
  float amount=(.105+.25*pow(1.+min(dir.y,0.),2.));
  #ifdef ECONOMY
  if(live>.5) amount=0.;
  #endif
  floorColor=mix(floorColor,vec3(.94,.91,.85),.075);
  floorColor+=amount*(reflected.rgb-reflected.a*floorColor);
  floorColor+=.015*grain(p.xz*.075);
  vec3 col=mix(floorColor,fog,smoothstep(17.,63.,t));
  return (dir.y>=0.?sky:col)+grainValue;
}
void main(){
  vec2 uv=gl_FragCoord.xy/pixels;
  vec2 xy=uv*2.-1.;
  vec3 direction=(worldRay*vec4(xy,1.,1.)).xyz;
  vec3 p=cameraPosition+direction*distanceToWall;
  float shadow=shadeAt(p,.0007)*relief;
  vec2 q=uv-.5;
  float edge=dot(q,q);
  float threads=grain(gl_FragCoord.xy*vec2(.0008,.0036));
  float fibres=grain(gl_FragCoord.xy*vec2(.0027,.00053));
  float tooth=grain(gl_FragCoord.xy/256.);
  float wash=grain(xy*.038)+.54*grain(xy*.084);
  vec3 wall=ground+vec3(.028,.025,.013)*(.44+uv.y-uv.x)-edge*.056;
  wall+=.014*wash+.012*threads+.009*fibres+.033*tooth;
  wall*=1.-shadow*vec3(.155,.177,.17);
  if(inside>.0001)wall=mix(wall,space(direction,uv,.029*tooth+.01*wash),inside);
  gl_FragColor=vec4(wall,1.);
}
`

function grainTexture(){
  const pixels=new Uint8Array(256*256*4)
  let x=4325551
  for(let i=0;i<pixels.length;i+=4){
    x^=x<<13;x^=x>>>17;x^=x<<5
    pixels[i]=x&255
    pixels[i+3]=255
  }
  const tex=new T.DataTexture(pixels,256,256)
  tex.wrapS=tex.wrapT=T.RepeatWrapping
  tex.magFilter=T.LinearFilter
  tex.minFilter=T.LinearMipmapLinearFilter
  tex.generateMipmaps=true
  tex.needsUpdate=true
  return tex
}

const swatch=c=>new T.Color(c).convertLinearToSRGB()
const V=T.Vector3
export const settings={
 lacquer:[.56,.07,1,.67], silk:[.32,.04,1,.84], enamel:[.77,.06,1,.32],
 brass:[.87,.78,1,.31], wire:[.39,.38,1,.42], pigment:[.11,0,1,1.5],
 lens:[.67,.02,.62,.36], veil:[.12,0,.52,1.3], ink:[0,0,1,.12]
}

export function positionEye(eye,{depth,zoom,yaw,pitch,aim,fit,offX,offY,walk,aspect},mix){
  // Move the eye back and narrow the lens by the same factor for the flat view.
  const span=fit/zoom, focal=1.81/(.006+.994*depth)
  const radius=span*focal
  eye.aspect=aspect
  eye.fov=(1-mix)*2*Math.atan(.5/focal)*180/Math.PI+mix*(aspect<1?80:69)
  eye.far=radius+80
  eye.near=mix>0 ? .034 : Math.max(.018,radius*.005,radius-36)
  eye.updateProjectionMatrix()
  eye.projectionMatrix.elements[8]=-offX*(1-mix)
  eye.projectionMatrix.elements[9]=-offY*(1-mix)
  if(depth===0){
    const x=span*aspect/2, y=span/2
    eye.projectionMatrix.makeOrthographic(-x*(1+offX),x*(1-offX),y*(1-offY),-y*(1+offY),eye.near,eye.far)
  }
  eye.projectionMatrixInverse.copy(eye.projectionMatrix).invert()
  const a=yaw*depth, b=pitch*depth
  eye.position.set(Math.sin(a)*Math.cos(b), Math.sin(b), Math.cos(a)*Math.cos(b))
  eye.position.multiplyScalar(radius).add(aim)
  eye.lookAt(aim)
  if(walk){
    eye.position.lerp(walk.position,mix)
    eye.quaternion.slerp(walk.quaternion,mix)
  }
  eye.updateMatrixWorld(true)
}

export function studio(canvas,context){
  const renderer=new T.WebGLRenderer({canvas,context,antialias:true,alpha:false})
  const info=context.getExtension('WEBGL_debug_renderer_info')
  const low=info&&/swiftshader|llvmpipe|software/i.test(context.getParameter(info.UNMASKED_RENDERER_WEBGL))
  const defines=low?{ECONOMY:1}:{}
  const size=low?1024:2048
  const map=new T.WebGLRenderTarget(size,size)
  map.depthTexture=new T.DepthTexture(size,size)
  map.depthTexture.minFilter=map.depthTexture.magFilter=T.NearestFilter
  const light=new T.OrthographicCamera(-9,9,9,-9,.1,40)
  const mirror=new T.PerspectiveCamera()
  mirror.layers.enable(1)
  const reflection=new T.WebGLRenderTarget(1,1,{generateMipmaps:true,minFilter:T.LinearMipmapLinearFilter})
  const mask=new T.MeshBasicMaterial({side:T.DoubleSide,colorWrite:false})
  const scene=new T.Scene(), eye=new T.PerspectiveCamera(32,1,.035,2600)
  eye.layers.enable(1)
  const paper=grainTexture()
  const shared={
    fromLight:{value:new T.Matrix4()},atlas:{value:map.depthTexture},paper:{value:paper},
    relief:{value:1},pixels:{value:new T.Vector2()},live:{value:0},distanceToWall:{value:26},
    worldRay:{value:new T.Matrix4()},ground:{value:swatch('#f2ecde')},inside:{value:0},
    reflection:{value:reflection.texture},lightDir:{value:new V(-.45,.76,.52).normalize()}
  }
  const backdrop=new T.Mesh(new T.PlaneGeometry(2,2),new T.ShaderMaterial({
    defines,uniforms:shared,vertexShader:'void main(){gl_Position=vec4(position.xy,.999,1.);}',
    fragmentShader:wallShader,depthWrite:false,depthTest:false
  }))
  backdrop.frustumCulled=false
  backdrop.renderOrder=-1000
  backdrop.layers.set(1)
  scene.add(backdrop)
  const materials=new Map()
  function paint(color,style='silk',alpha){
    const k=[color,style,alpha].join(':')
    if(materials.has(k))return materials.get(k)
    const f=settings[style]
    const opacity=alpha??f[2]
    const material=new T.ShaderMaterial({
      defines,vertexShader,fragmentShader,transparent:opacity<1,depthWrite:opacity===1,
      side:style==='lens'?T.FrontSide:T.DoubleSide,forceSinglePass:true,
      uniforms:{...shared,pigment:{value:swatch(color)},finish:{value:new T.Vector4(f[0],f[1],opacity,f[3])},
        focus:{value:0},glint:{value:style==='lens'?1:0}}
    })
    materials.set(k,material)
    return material
  }
  let shadowDirty=true
  const previous=new T.Quaternion(0,0,0,0)
  let wasIn=false
  function draw({width,height,aspect,depth,zoom,yaw,pitch,aim,fit,offX,offY,live,walk}){
    const r=Math.min(devicePixelRatio||1,2.15,Math.sqrt((low?1850000:3880000)/(width*height)))*
      (live?(low?.46:.87):1)
    const w=Math.max(1,Math.round(width*r)), h=Math.max(1,Math.round(height*r))
    if(w!==canvas.width||h!==canvas.height)renderer.setSize(w,h,false)
    shared.pixels.value.set(w,h)
    shared.relief.value=depth
    shared.live.value=live?1:0
    const mix=walk?.mix||0
    shared.inside.value=mix
    positionEye(eye,{depth,zoom,yaw,pitch,aim,fit,offX,offY,walk,aspect},mix)
    const toView=new T.Matrix4().makeRotationFromQuaternion(eye.quaternion)
    const ray=new T.Matrix4().copy(eye.projectionMatrixInverse)
    shared.worldRay.value.multiplyMatrices(toView,ray)
    shared.distanceToWall.value=Math.max(1,eye.matrixWorldInverse.elements[14]*-1+5.7)
    if(depth>.0001&&(shadowDirty||wasIn!==(mix>0)||(!mix&&Math.abs(previous.dot(eye.quaternion))<.9999999))){
      wasIn=mix>0
      const s=mix?27:9
      Object.assign(light,{right:s,left:-s,top:s,bottom:-s,far:mix?90:40})
      light.updateProjectionMatrix()
      if(mix){
        light.position.copy(shared.lightDir.value).multiplyScalar(46)
        light.position.z-=14
        light.lookAt(0,0,-14)
      }else{
        light.position.set(-.26,.38,1).normalize().multiplyScalar(18).applyQuaternion(eye.quaternion)
        light.lookAt(0,0,0)
      }
      light.updateMatrixWorld(true)
      shared.fromLight.value.multiplyMatrices(light.projectionMatrix,light.matrixWorldInverse)
      scene.overrideMaterial=mask
      renderer.setRenderTarget(map)
      renderer.render(scene,light)
      renderer.setRenderTarget(null)
      scene.overrideMaterial=null
      previous.copy(eye.quaternion)
      shadowDirty=false
    }
    if(mix>0&&!(low&&live)){
      const m=Math.min(1,(live?290:650)/Math.max(w,h))
      const rw=Math.max(1,Math.round(w*m)),rh=Math.max(1,Math.round(h*m))
      if(reflection.width!==rw||reflection.height!==rh)reflection.setSize(rw,rh)
      mirror.copy(eye,false)
      mirror.position.y=-11.44-eye.position.y
      mirror.quaternion.x*=-1
      mirror.quaternion.z*=-1
      backdrop.visible=false
      renderer.setClearColor(0,0)
      renderer.setRenderTarget(reflection)
      renderer.render(scene,mirror)
      renderer.setRenderTarget(null)
      backdrop.visible=true
    }
    renderer.render(scene,eye)
  }
  function free(){
    for(const mat of materials.values())mat.dispose()
    materials.clear()
    shadowDirty=true
  }
  function dispose(){
    free()
    map.dispose();paper.dispose();mask.dispose();reflection.dispose()
    backdrop.material.dispose();backdrop.geometry.dispose()
    renderer.dispose()
  }
  return {eye,scene,draw,paint,dispose,free,low,dirty(){shadowDirty=true},
    tint(col){shared.ground.value.copy(swatch(col))}}
}
