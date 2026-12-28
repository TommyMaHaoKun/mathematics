import {circles} from './circles.js'
import {transverse} from './transverse.js'
import {orange} from './orange.js'
import {spectrum} from './spectrum.js'
import {tension} from './tension.js'
import {upward} from './upward.js'

// frame = the center and height in local pigment coordinates. Entry points are in
// gallery units, with z towards the visitor and angles in radians.
export const works=[
  {slug:'circles-in-a-circle',title:'Circles in a Circle',year:1923,model:circles,
   frame:[221,218,402],ratio:1,angle:[-.43,.167],entry:[-2.92,-.75,3.68,-.56,.13],
   tint:'#f4eee1',url:'https://www.philamuseum.org/objects/51019',
   question:'When do the spheres touch?',lesson:'collision'},
  {slug:'transverse-line',title:'Transverse Line',year:1923,model:transverse,
   frame:[267,185,361],ratio:1.5,angle:[.27,.138],entry:[.6,-1.42,4,.4,.2],
   tint:'#f3eee0',url:'https://sammlung.kunstsammlung.de/de/werke/65',
   question:'How long is the chord?',lesson:'chord'},
  {slug:'orange',title:'Orange',year:1923,model:orange,
   frame:[921,1015,1700],ratio:1,angle:[-.46,.15],entry:[2,-.68,3.8,.44,.14],
   tint:'#f3ebda',url:'https://www.centrepompidou.fr/en/ressources/oeuvre/ck4K6ed',
   question:'Which squares outnumber the others?',lesson:'parity'},
  {slug:'yellow-red-blue',title:'Yellow–Red–Blue',year:1925,model:spectrum,
   frame:[278,177,358],ratio:1.57,angle:[-.32,.16],entry:[-.41,-1.8,4.6,-.21,.27],
   tint:'#f2eadb',url:'https://www.centrepompidou.fr/en/ressources/oeuvre/cEpEKE',
   question:'How does a curve take shape?',lesson:'bezier'},
  {slug:'delicate-tension',title:'Delicate Tension',year:1923,model:tension,
   frame:[186,264,494],ratio:.76,angle:[-.53,.173],entry:[-2.42,-.21,3.1,-.47,.05],
   tint:'#f3f1e9',url:'https://www.museothyssen.org/en/collection/artists/kandinsky-wassily/delicate-tension-no-85',
   question:'How steep is the line?',lesson:'slope'},
  {slug:'upward',title:'Upward',year:1929,model:upward,
   frame:[237,317,595],ratio:.69,angle:[.59,.135],entry:[-2.5,-1.9,2.89,-.59,.27],
   tint:'#c6dad0',url:'https://www.guggenheim-venice.it/en/art/works/upward/',
   question:'How much of a circle?',lesson:'sector'}
]
