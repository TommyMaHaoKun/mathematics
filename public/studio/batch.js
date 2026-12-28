import {BufferGeometry,Float32BufferAttribute,Group,Mesh,Vector3} from './three.js'
import {bench,disposeGroup} from './forms.js'

// Bake static pieces that use the same finish into a single draw. Keep glass
// independent so it can be sorted back to front as the visitor walks past it.
function bake(node){
  node.updateWorldMatrix(true,true)
  const batches=new Map()
  const output=new Group()
  const v=new Vector3(),n=new Vector3()
  node.traverse(o=>{
    if(!o.isMesh)return
    const mat=o.material
    const key=mat.transparent?o.uuid:mat.uuid+'/'+o.layers.mask
    if(!batches.has(key))batches.set(key,{mat,mask:o.layers.mask,points:[],normals:[],triangles:[]})
    const {points,normals,triangles}=batches.get(key)
    const g=o.geometry, {position,normal}=g.attributes
    const start=points.length/3
    for(let i=0;i<position.count;i++){
      v.fromBufferAttribute(position,i).applyMatrix4(o.matrixWorld)
      n.fromBufferAttribute(normal,i).transformDirection(o.matrixWorld)
      points.push(v.x,v.y,v.z)
      normals.push(n.x,n.y,n.z)
    }
    if(g.index){
      const index=g.index.array
      for(let i=0;i<index.length;i++)triangles.push(start+index[i])
    }else for(let i=0;i<position.count;i++)triangles.push(start+i)
  })
  for(const {mat,mask,points,normals,triangles} of batches.values()){
    const geom=new BufferGeometry()
    geom.setAttribute('position',new Float32BufferAttribute(points,3))
    geom.setAttribute('normal',new Float32BufferAttribute(normals,3))
    geom.setIndex(triangles)
    geom.computeBoundingSphere()
    const mesh=new Mesh(geom,mat)
    mesh.layers.mask=mask
    mesh.matrixAutoUpdate=false
    output.add(mesh)
  }
  return output
}

export function previewModel(engine,work){
  const b=bench(engine,work,true)
  work.model(b)
  return compact(engine,b)
}

export function compact(engine,b){
  const root=bake(b.root)
  b.dispose()
  engine.scene.add(root)
  return {root,dispose(){disposeGroup(root)}}
}
