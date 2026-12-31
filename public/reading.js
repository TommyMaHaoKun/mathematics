// Display strings only. Keep source titles, destinations and search keys intact.
export const citation = name => name.replaceAll(' · ', ', ')
const capitalize = s => s.replace(/^(?:a |[a-z]{2,}\b)/, word=>word[0].toUpperCase()+word.slice(1))

export function fieldName(s){
 return s.replaceAll('and/or','or')
  .replace('spans/cospans','spans, cospans').replace('Polycategories/dioperads','Polycategories, dioperads')
  .replace('AdS/CFT','AdS–CFT').replace('gauge/gravity','gauge–gravity')
  .replace('for/in','in').replace('Control/observation','Control and observation').replace('control/observation','control and observation')
}

const genericSystem=/^(?:(?:un)?named |undisclosed |unspecified )?(?:(?:generative )?AI(?:[- ]assisted)?(?: (?:agents?|models?|tools?|systems?|system\(s\)|assistant))?|(?:public )?LLMs?|(?:large )?language models?)(?: \([^)]*\))?$/i
export function systemName(s=''){
 const names=citation(s).replace(/; (?:unnamed|unspecified)\)/g,')')
  .replace('AI agents (Codex and others)','Codex').replace('AI system not named (first proof); ','')
  .replace(/ \((?:openai\/)?math release\)| \((?:not named|unnamed|models not disclosed)\)/g,'')
  .replace(' (unreleased, unnamed)',' (unreleased)').replace('language model, not named','')
  .split(/;\s*/).map(n=>n.trim()).filter(n=>n&&!genericSystem.test(n)&&!/^(?:n\/a|unknown|not disclosed|not named\b.*|AI systems not named\b.*)$/i.test(n))
 return [...new Set(names)].map(n=>n.replace(/^unnamed /i,'').replaceAll('/',', ')).join(', ')
}

const fractions={'1/2':'½','1/3':'⅓','2/3':'⅔','1/4':'¼','3/4':'¾','1/5':'⅕','2/5':'⅖','3/5':'⅗','4/5':'⅘','1/6':'⅙','5/6':'⅚','1/8':'⅛','3/8':'⅜','5/8':'⅝','7/8':'⅞','1/10':'⅒'}
export function resultText(s){
 if(!s||!/[·/]/.test(s))return s
 return s.replace(/·/g,' × ')
  .replace(/(\d[\d,]*)\/(\d[\d,]*)(?= (?:checks|replayed|compare|Comparator|kernels|IMO))/g,'$1 of $2')
  .replace(/ *\/ *(?=(?:periods|planar|Solecki|Mori|arcs|AW|Hayman|abundance|Witsenhausen|Weizmann)\b)/g,', ')
  .replace(/\/(?=(?:Faltings|Perkins|Nagata|Kakeya|Poincaré|Astra|PKU|GP|Mathlib|hyperkähler|LQG|interface)(?![\p{L}]))/gu,'–')
  .replace(/\/(?=(?:opacity|Artin-group|log-concavity|[Cc]overing|Codex|constructions|free|Horn-clause|AI)\b)/g,' and ')
  .replace('theory/sentence','theory or sentence').replace('ChatGPT 5.6/6','ChatGPT 5.6 and 6')
  .replace('2006/2008','2006, 2008').replace('v2/v3','v2 and v3').replace('50/50','50–50')
  .replace(/\b0\/1\b/g,'zero-one').replace(/\/(?=#\d)/g,', ')
  .replace(/ \((?:tadamcz\/erdos571|openai\/ten-proofs)\)/g,'')
  .replace(/repo (?:7pocheR|tadamcz)\//g,'repo ')
  .replace('E/ℚ','E over ℚ').replace('Ω_{S/k}','Ω_{S over k}')
  .replace(/(Z|S³|K\^M_[12]|BP_\*)\/(?=p|Γ|ℓ|\(p,)/g,'$1 mod ')
  .replace(/\b([TnH])([13]\/[236])\b/g,'$1^$2')
  .replace(/\^(n\/\(2\(n\+1\)\)|-?[1-9]\/(?:\d+|[kn])(?:[-+]ε(?:_0)?|\+o\(1\))?)/g,'^($1)')
  .replace(/(?<![\d.])\d+\/\d+(?!\d|\.\d)/g,f=>fractions[f]||f)
  .replace(/\s*\/\s*/g,' ÷ ')
}

export function synopsis(w){
 let s=w.desc||''
 if(w.state==='pending'||w.state==='confirmed'){
  s=s.replace(/^Claimed:?\s+(?!by\b|in\b|for\b)/, '')
     .replace(/; not formally verified and not yet reviewed$/,'')
     .replace(' This does not undo positive results for paths.','')
  if(s!==w.desc)s=capitalize(s)
 }
 return resultText(s)
}

const noReview=/^(?:not (?:yet )?(?:peer-reviewed|formali[sz]ed(?: in Lean)?|independently verified(?: \(stated by the author\))?)|no (?:expert (?:check|assessment|review)|human verification|Lean (?:proof|formali[sz]ation|for these results)|formal proof)(?: (?:reported|found)(?: as of .+)?)?|preprint only|authors' detailed check pending)\.?$/i
const genericReview=/^(?:unverified claim:? *)?(?:(?:unrefereed|unverified|preliminary|single-author|arXiv|Hexagon|Zenodo|on|preprints?|deposits?|manuscripts?|papers?|posting|drafts?|GitHub|note|unpublished|not refereed|no (?:formal (?:proof|check|verification)|formalization|Lean|human check)(?: reported| claimed)?|no correctness review|unreviewed)\b[ ,().]*)+$/i
export function sectionText(heading,text,state){
 if(heading==='Verification'&&state==='pending'){
  const parts=text.split(/;\s*(?![^()]*\))/).map(s=>s.trim()
   .replace('Unverified claim, no expert review (anonymous author): ','Anonymous author, ')
   .replace(/^Unverified claim(?:, no expert review)?: /i,'')
   .replace(/^(?:unrefereed |unverified )?(?:arXiv |Hexagon )?preprints?(?: \(\d+ pages\))?(?:, | with |: )/i,'')
   .replace(/(?:, | \+ )(?:unrefereed(?: arXiv preprint)?|not refereed)$/i,'')
  ).filter(s=>s&&!genericReview.test(s)&&!noReview.test(s))
  text=parts.join('; ').replace(/^Unrefereed /,'')
  if(/^two pages; no formalization announced$/i.test(text))return ''
  if(/^(?:arXiv |Hexagon )?(?:preprint|note|manuscript)s? (?:of [\w-]+ pages|by (?:a |two )?(?:leading |established )?(?:specialists?|experts?|number theorist|group theorists)(?: in the (?:field|area)| of the field)?|\([^)]*\))$/i.test(text))return ''
  if(/^arXiv preprint \(Hexagon|^preprint \(Hexagon; arXiv|^arXiv preprint of eight pages; no assessment/i.test(text))return ''
  if(/^Unverified claim \(Hexagon deposits?, (?:not refereed, no formal check|no human check, no Lean)\)$/i.test(text))return ''
  text=capitalize(text.replace(/^no Lean formalization listed for families 077–080; /i,''))
 }
 if(heading==='Human contribution'){
  if(/^Varies; stated per item|^The proof author is anonymous; neither model nor human/.test(text))return ''
  text=text.replace(/; (?:OpenAI marks the release's review status as unchecked|the exact split of work is not described|the human role is not described|human roles in selection and checking are not described|human role not described beyond the project)\.?$/i,'')
   .replace(' (extent not stated)','')
   .replace(' under its fixed procedure (README)','')
 }
 if(heading==='How to read a formalization')text=text.replace('Each paper has its own formal statement. Compare it with the original theorem and inspect the listed assumptions. ','')
 if(heading==='How to interpret the scores')text=text.replace('These are grades assigned in a separate experiment with competition problems. ','').replace(' The dashboard records the attempts separately.','')
 return resultText(text)
}

// Remove pronunciation guides before extracting the same lead for a topic preview.
export function excerpt(html){
 return html.replace(/, \/ˈziː\.roʊ\//g,'')
  .replace(/ \((?:\/[^()]{0,15}?[ːˈəɔʊ]|<a data-w="British English">UK<\/a>: \/)[^()]{0,190}\)/gu,'')
  .replace(' (/ˈreɪ.ʃ(i.)oʊ/)','')
  .replace(/ \((?:; |, | <i>REE-chee<\/i>, )?(?:(?:Polish pronunciation|German|Danish|Italian): )?\[[^\]]*ˈ[^\]]*\]\s*\)/g,'')
  .replace(/; (?:German: |pronounced )\[[^\]]*ˈ[^\]]*\]/g,'')
  .replace(/German: \[[^\]]+ˈ[^\]]+\] , meaning /g,'')
  .replace(/ \(i\.e\. \/ˌsoʊkəˈtoʊə\/ SOH-kə-TOH-ə, similar to Krakatoa\)/g,'')
  .replace(/ French pronunciation: \[[^\]]+\]/g,'')
  .replace(/<sup>ⓘ<\/sup>|\[(?:citation needed|clarification needed|edit)\]/gi,'')
  .replace(/<math\b[^>]*>[\s\S]*?<\/math>|<[^>]+>|[^<]+/g,t=>t.startsWith('<')?t:proseText(t))
}

// Technical names and mathematical notation are not word pairs.
const words=new Map()
for(const [join,pairs] of [
 ['per','meters/second watts/litre'],
 ['and',`inclusive/exclusive input/output hardware/software before/after sine/cosine initial/final
  start/end highest/lowest smaller/larger add/subtract proof/disproof compression/decompression
  coding/data coding/error scaling/units models/assumptions generalizations/extensions time/frequency
  variance/autocovariance optimization/search psychology/neuroscience surface/edge counting/generation
  arm/shoulder risk/benefit convergence/divergence stabilization/destabilization forward/backward
  place/transition mechatronics/control history/cliometrics race/ethnicity approximation/interpolation`],
 ['or',`yes/no true/false success/failure up/down right/left open/closed heads/tails extension/generalization
  he/she his/her known/proven describe/create vertices/nodes digit/figure distribution/law given/assumed
  adapt/manage success/yes failure/no solution/answer horizontal/vertical left/right convergent/divergent
  positive/negative over/under objects/figures vectors/points cluster/accumulation in/on on/in male/female
  pass/fail employed/unemployed agree/disagree scaled/stretched direction/angle slit/aperture boundary/area`]
])for(const pair of pairs.split(/\s+/))words.set(pair,join)

function proseText(t){
 if(!t.includes('/'))return t
 return t.replace(/\b(?:and\/or|or\/and)\b/g,'or').replace(/\b[a-z]+\/[a-z]+\b/gi,pair=>{
  const join=words.get(pair.toLowerCase())
  return join?pair.replace('/',' '+join+' '):pair
 })
}
