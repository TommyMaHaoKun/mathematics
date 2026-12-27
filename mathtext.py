"""Extract readable HTML and MathML from MediaWiki pages."""
import html,re
from bs4 import BeautifulSoup
from bs4.element import NavigableString,Comment

allow=set('b i em strong sub sup small var code p ul ol li dl dd dt blockquote math mrow mi mn mo mtext mspace mstyle mpadded mphantom mfenced menclose mfrac msqrt mroot msub msup msubsup munder mover munderover mmultiscripts mprescripts none mtable mtr mtd semantics'.split())
attrs=set('stretchy mathvariant mathsize mathcolor displaystyle scriptlevel columnalign rowalign colspan rowspan fence separator accent accentunder linethickness width height depth lspace rspace display'.split())
skip=set('img svg script style noscript meta annotation annotation-xml annotation_xml figure table nav form link iframe button audio video'.split())
def render(node):
 if isinstance(node,Comment):return ''
 if isinstance(node,NavigableString):return html.escape(re.sub(r'\s+',' ',str(node)),quote=False)
 name=node.name
 if name in skip:return ''
 cl=node.get('class',[])
 if any(x in cl for x in ['mw-editsection','mw-ref','reference','noprint','navbox','hatnote','mw-empty-elt','error','mw-cite-backlink','reflist','mw-ext-cite-error','mw-indicators','metadata','mw-reflink-text','shortdescription','mw-cite-fedlink','sistersitebox','sidebar','toc','ambox','mw-file-element','mw-editsection-bracket']):return ''
 if name=='br':return '<br>'
 children=''.join(render(x) for x in node.children)
 if name=='a' and children.strip():
  href=node.get('href','')
  if (href.startswith('/wiki/') or href.startswith('./')) and ':' not in node.get('title','') and node.get('title'):
   return '<a data-w="'+html.escape(node['title'],quote=True)+'">'+children+'</a>'
 if name not in allow:return children
 at=''
 if name.startswith('m'):
  for k,v in node.attrs.items():
   if k in attrs and isinstance(v,str) and re.fullmatch(r'[- +.\w%]{1,40}',v):at+=' '+k+'="'+v+'"'
  if name=='math' and 'mwe-math-element-block' in cl and 'display=' not in at:at+=' display="block"'
 if not children.strip() and name not in ['mspace','mtd','none','mprescripts','mrow']:return ''
 return '<'+name+at+'>'+children+'</'+name+'>'
def clean(s):
 x=BeautifulSoup(s,'lxml')
 for z in x.select('sup'):
  if re.match(r'^\[.+\]$',z.get_text(strip=True)): z.decompose()
 return ''.join(render(el) for el in (x.body or x).children).strip()
def source_text(x):
 return re.sub(r'\s+',' ',html.unescape(re.sub('<[^>]+>','',x))).strip()
def summary(x):
 t=source_text(re.sub('<math.*?</math>',lambda m:source_text(m[0]),x,flags=re.S))
 t=re.sub(r'\s+([,.;])',r'\1',t)
 return t[:t.rfind(' ',0,165)].rstrip(' ,;:')+'…' if len(t)>172 else t
def extract(document):
 soup=BeautifulSoup(document,'lxml',from_encoding='utf-8')
 sections=[];intro=''
 for h in soup.select('section h2'):
  h=h.find_parent('section')
  heading=h.select_one('h2').get_text().strip()
  if not heading or re.search(r'^(External|Notes|See also|Further|Citations|Footnotes|References|Sources|Selected|Bibliography|Publications|General references|Reading|Literature|Appendix|Gallery|Additional|Related articles|Works cited|Further resources|Other resources)',heading,re.I):continue
  content=''
  for el in h.select('h3,h4,p,dl,ol,ul,blockquote'):
   if el.find_parent(['figure','table','ul','ol','dl','blockquote','nav','aside','footer']):continue
   if el.name in ['h3','h4']:
    content+='<h4>'+html.escape(el.get_text(' ',strip=True))+'</h4>';continue
   if el.find_parent(class_=['reflist','navbox','mw-references-wrap','thumb','sidebar','hatnote']):continue
   content+=render(el)
  if len(source_text(content))>70 and len(content)<240000 and not re.search('cryptanal|cracking|attacks on|cryptographic attack|key recovery|brute.force attack|factoring algorithm',source_text(content),re.I):
   sections.append([heading,content])
 if soup.select_one('section'):
  intro=''.join(render(p) for p in soup.select_one('section').find_all('p',recursive=False))
 return sections,intro
