import assert from 'node:assert/strict'
import {readFileSync,readdirSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {citation,excerpt,fieldName,resultText,sectionText,synopsis,systemName} from '../public/reading.js'

const dir=new URL('../public/data/',import.meta.url)
const data=name=>JSON.parse(gunzipSync(readFileSync(new URL(name+'.bin',dir))))
const works=data('work'),refs=data('references'),fields=data('msc')
const check=s=>assert.doesNotMatch(s,/[·/]/u)
for(const [,name] of fields)check(fieldName(name))
let removed=0
for(const item of works){
 const ref=refs[item.id]
 check(resultText(item.name))
 check(synopsis(item))
 check(systemName(item.system))
 if(item.desc)assert(synopsis(item))
 for(const [title] of ref.refs.concat(ref.papers||[]))check(resultText(citation(title)))
 for(const [heading,body] of ref.sections){
  const text=sectionText(heading,body,item.state)
  check(text)
  if(!text)removed++
  if(item.state==='disputed'&&heading==='Verification')assert(text)
 }
}
assert.equal(sectionText('Verification','Unrefereed arXiv preprint','pending'),'')
assert.match(sectionText('Verification','Unrefereed preprint; contradicts a published theorem','pending'),/contradicts a published theorem/i)
assert.equal(resultText('88/88 checks, 3/6 kernels'),'88 of 88 checks, 3 of 6 kernels')
assert.equal(resultText('5/16'),'5 ÷ 16')
assert.equal(resultText('n^3/2'),'n^(3 ÷ 2)')
assert.equal(resultText('c·n'),'c × n')
assert.equal(excerpt('<a data-w="Input/output">input/output</a>'),'<a data-w="Input/output">input and output</a>')

const math=s=>s.match(/<math\b[\s\S]*?<\/math>/g)||[]
const balance=s=>(s.match(/<a /g)||[]).length-(s.match(/<\/a>/g)||[]).length
let count=0
for(const file of readdirSync(dir).filter(f=>/^[ps]\d+\.bin$/.test(f))){
 for(const item of Object.values(data(file.slice(0,-4)))){
  const before=(item.intro||'')+(item.sections||item).map(([,s])=>s).join('')
  const after=excerpt(before)
  assert.deepEqual(math(after),math(before))
  assert.equal(balance(after),balance(before))
  assert.doesNotMatch(after,/ⓘ|\[citation needed\]/i)
  count++
 }
}
console.log(works.length,'records,',fields.length,'classification labels,',count,'article bundles checked,',removed,'redundant sections omitted')
