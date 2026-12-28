import {studies,buildStudy} from '../public/studio/studies.js';
import {Scene, MeshBasicMaterial} from '../public/studio/three.js';
import {inkCurve} from '../public/studio/spectrum.js';
import {CubicBezierCurve3,Vector3} from '../public/studio/three.js';
import assert from 'node:assert/strict';
// Check repeated linear interpolation against an independent evaluation of the cubic.
const curve=new CubicBezierCurve3(...inkCurve.map(([x,y,z])=>new Vector3((x-355)/15,(268-y)/15,(z-55)/15)));
const material=new MeshBasicMaterial();
let count=0;
for(let low of [true,false]){
 const engine={scene:new Scene(),low,paint:()=>material,dirty(){}};
 for(const [key,study] of Object.entries(studies)){
  const sample=buildStudy(engine,study);
  let checks=0;
  const start=study.min, steps=Math.round((study.max-start)/study.step);
  for(let i=0;i<=steps;i++){
   const x=+(start+study.step*i).toFixed(4);
   const [math,text]=sample.update(x);
   assert(!math.includes('NaN') && !math.includes('Infinity') && text.length>12);
   let meshes=0, marker;
   sample.root.updateMatrixWorld(true);
   sample.root.traverse(o=>{
    if(!o.isMesh)return;
    meshes++;
    if(key==='bezier' && o.scale.x===.265)marker=o.position;
    assert(o.matrixWorld.elements.every(Number.isFinite));
    for (const attr of Object.values(o.geometry.attributes))assert(attr.array.every(Number.isFinite));
   });
   assert(meshes>2);
   if(key==='bezier')assert(marker.distanceTo(curve.getPoint(x))<1e-9);
   const approx=v=>+v.toFixed(2);
   const numeral=()=>+math.split(' ').at(-1).replace('−','-');
   if(key==='chord' && x<=4)assert.equal(numeral(),approx(Math.sqrt(64-4*x*x)));
   if(key==='collision')assert.equal(numeral(),approx(Math.sqrt(x*x+16)));
   if(key==='parity')assert.equal(+math.split(' ')[0],Math.ceil(x*x*.5));
   if(key==='sector')assert.equal(numeral(),approx(x/360*Math.PI*9));
   if(key==='slope' && Math.abs(x)!==90)assert.equal(numeral(),approx(Math.tan(x*Math.PI/180)));
   checks++; count++;
  }
  sample.dispose();
  assert.equal(engine.scene.children.length,0);
  console.log(low?'lite':'full',key,checks);
 }
}
console.log(count,'combinations verified');
