// Rebuild the gallery-only browser dependency. Run npm ci and npm run studio in source/.
import {build} from 'esbuild'
import {copyFile} from 'node:fs/promises'

const exports = `
  WebGLRenderer WebGLRenderTarget DepthTexture NearestFilter ShaderMaterial MeshBasicMaterial
  Color Scene Group Matrix4 Quaternion Vector2 Vector3 Vector4 PerspectiveCamera
  OrthographicCamera Shape ExtrudeGeometry Mesh SphereGeometry PlaneGeometry TorusGeometry
  CylinderGeometry CatmullRomCurve3 CubicBezierCurve3 TubeGeometry
  BufferGeometry Float32BufferAttribute Raycaster DoubleSide FrontSide
  DataTexture RepeatWrapping LinearMipmapLinearFilter LinearFilter LatheGeometry Path
`.trim().split(/\s+/)
await build({
  stdin: { contents: 'export {' + exports.join(',') + '} from "three"', resolveDir:process.cwd() },
  outfile: '../public/studio/three.js', bundle:true, format:'esm', minify:true, target:'es2020',
  banner:{js:'/*! Three.js r180 | Copyright 2010-2025 three.js authors | MIT | See three-LICENSE.txt */'}
})
await copyFile('node_modules/three/LICENSE', '../public/studio/three-LICENSE.txt')
