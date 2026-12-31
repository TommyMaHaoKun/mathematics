import {bench,disposeGroup,ink,red,blue,gold,chalk,pt,normalTo,lerp} from './forms.js'
import {inkCurve} from './spectrum.js'

const nice=x=>Number(x.toFixed(2)).toString().replace('-','−')
const relation=x=>Math.abs(+x.toFixed(2)-x)<1e-8?' = ':' ≈ '
const at=(p,q,t)=>p.map((x,i)=>lerp(x,q[i],t))
const teal='#167575',black='#201d27',yellow='#df971c'
const deg=Math.PI/180
function connection(b,p,q,r=.026,col=ink){
  if(pt(p).distanceTo(pt(q))>.001)b.rod(p,q,r,col)
}

// Lengths are in the local units of each experiment. The numeric display and
// the construction always share the same parameter.
const collision={
  label:'Depth gap',min:0,max:6,step:.1,start:4,frame:[1.6,0,11.8],yaw:-.71,pitch:.24,
  read:['pythagorean-theorem','Pythagorean theorem'],
  lead:'The radii are 3 and 2. Seen head-on, the centers are 4 units apart. What depth gap makes the distance between them exactly 5?',
  build(b,h){
    const A=[0,0,-h/2],B=[4,0,h/2],C=[4,0,-h/2]
    const d=Math.hypot(4,h), v=pt(B).sub(pt(A)).normalize()
    b.ball(A,3,'#b4112c','lens',.43)
    b.ball(B,2,'#f1641f','lens',.49)
    b.loop(A,3,.022,'#801425')
    b.loop(B,2,.022,'#983613')
    for(const p of [A,B])b.ball(p,.1,ink)
    connection(b,A,C,.028);connection(b,C,B,.028,teal)
    connection(b,A,B,.047,black)
    if(h>.35)b.wire([[3.69,0,C[2]],[3.69,0,C[2]+.31],[4,0,C[2]+.31]],.018,ink)
    if(h<3){
      const k=(d*d+9-4)/(2*d)
      const center=at(A,B,k/d), radius=Math.sqrt(Math.max(0,9-k*k))
      normalTo(b.loop(center,radius,.068,teal,'enamel'),v)
    }else if(h===3)b.ball(at(A,B,.6),.154,'#117970','enamel')
    return ['d = √(4² + '+nice(h)+'²)'+relation(d)+nice(d),
      h<3?'The surfaces intersect in a circle.':h===3?'The spheres touch at one point.':
      'The spheres are separate. In 2D their circles overlap.']
  }
}

const chord={
  label:'Distance from center',min:0,max:5,step:.1,start:2.4,frame:[0,0,11.9],yaw:-.27,pitch:.22,
  read:['chord-geometry','Chords'],
  lead:'A line cuts a circle of radius 4. A perpendicular from the center bisects the chord, making two right triangles.',
  build(b,h){
    const p=(x,y,z=0)=>[x*.8-y*.6,-x*.6-y*.8,z]
    b.disc([0,0,-.31],4,.5,'#264973','pigment')
    b.loop([0,0,.02],4,.053,gold,'brass')
    b.rod(p(-5,h,.075),p(5,h,.075),.056,black)
    b.ball([0,0,.13],.109,chalk)
    connection(b,p(0,0,.12),p(0,h,.12),.032,h>4?black:chalk)
    if(h>.32)b.wire([p(.31,h,.13),p(.31,h-.3,.13),p(0,h-.3,.13)],.018,yellow)
    if(h>4)return ['d > 4','The line misses the circle.']
    const x=Math.sqrt(16-h*h)
    connection(b,p(-x,h,.14),p(x,h,.14),.064,'#f5a82c')
    connection(b,p(0,0,.14),p(x,h,.14),.028,chalk)
    for(const u of x===0?[0]:[-x,x])b.ball(p(u,h,.17),.13,red,'enamel')
    return ['L = 2√(4² − '+nice(h)+'²)'+relation(2*x)+nice(2*x),
      h===4?'One point of contact makes a tangent.':h===0?'The longest chord is a diameter.':
      'Half the chord measures '+x.toFixed(2)+' units, rounded to two decimals.']
  }
}

const parity={
  label:'Squares per side',min:2,max:13,step:1,start:7,frame:[0,0,11.4],yaw:-.49,pitch:.34,
  read:['parity-mathematics','Parity'],
  lead:'Start with a black corner. Pair each black square with its white neighbor along a row. What changes when you add a row and a column?',
  build(b,n){
    const size=8/n
    b.grid([-4+size/2,-4+size/2,-.22],n,n,size,0,(i,j)=>
      (i+j)%2?[chalk,-.3]:[black,.38],.43)
    const blackCount=Math.ceil(n*n/2),white=n*n-blackCount
    return [blackCount+' black + '+white+' white = '+n+'²',n%2?
      'One black square is left over. Every other row starts and ends in black.':
      'Every row has equal numbers of black and white squares.']
  }
}

const bezier={
  label:'Position t',min:0,max:1,step:.01,start:.42,frame:[0,0,12.8],yaw:-.31,pitch:.28,
  read:['bezier-curve','Bézier curves'],
  lead:'Take the same fraction of the way along each line. Join the three new points, then repeat twice. The last point traces the black curve.',
  build(b,t){
    const controls=inkCurve.map(([x,y,z])=>[(x-355)/15,(y-268)/15,(z-55)/15])
    b.bow(controls,.103,black,'lacquer',true)
    let points=controls
    for(let pass=0;pass<4;pass++){
      const col=[ink,blue,yellow,red][pass]
      const next=[]
      for(const [i,p] of points.entries()){
        b.ball(p,[.095,.127,.155,.265][pass],col,'enamel')
        if(!i)continue
        const other=points[i-1]
        connection(b,other,p,.023+.011*pass,col)
        next.push(at(other,p,t))
      }
      points=next
    }
    return ['P(t) = (1 − t)A + tB',t===0?'The point starts at the first end of the stroke.':
      t===1?'The point reaches the other end of the stroke.':
      'At each step the point is '+nice(t*100)+'% of the way from A to B.']
  }
}

const slope={
  label:'Inclination',unit:'°',min:-90,max:90,step:1,start:73,frame:[0,0,11.2],yaw:-.23,pitch:.16,
  read:['slope','Slope'],
  lead:'Turn the black line. Its slope is the vertical change divided by the horizontal change, measured in the plane of the painting.',
  build(b,a){
    const x=3.96*Math.cos(a*deg),y=3.96*Math.sin(a*deg)
    const A=[-x,y,0],B=[x,-y,0],C=[x,y,0]
    connection(b,A,C,.048,blue)
    connection(b,C,B,.048,red)
    if(Math.min(x,Math.abs(y))>.19){
      const k=.34*Math.sign(y)
      b.wire([[x-.34,y,0],[x-.34,y-k,0],[x,y-k,0]],.026,ink)
    }
    b.rod(A,B,.19,ink,'lacquer',.025)
    b.rod(at(A,B,.3),at(A,B,.58),.163,gold,'brass',.113)
    b.ball(at(A,B,.77),.153,blue,'enamel')
    b.ball(A,.12,ink);b.ball(B,.1,red)
    b.loop(A,.87,.027,ink,'wire',Math.min(-a,0),Math.max(.01,Math.abs(a)))
    connection(b,A,[A[0]+1.38,A[1],0],.02)
    if(Math.abs(a)===90)return ['Slope undefined','A vertical line has no horizontal change.']
    const m=Math.tan(a*deg)
    return ['m = tan('+nice(a)+'°)'+relation(m)+nice(m),
      a===0?'A horizontal line has slope zero.':a<0?'The line falls from left to right.':'The line rises from left to right.']
  }
}

const sector={
  label:'Central angle',unit:'°',min:0,max:360,step:5,start:180,frame:[0,0,11],yaw:.49,pitch:.17,
  read:['area-of-a-circle','Area of a circle'],
  lead:'The face in Upward uses two quarters of a disk. Open the angle to see how much of a disk of radius 3 the sector covers.',
  build(b,a){
    b.disc([0,0,-.31],3,.5,'#dec8a0','silk')
    b.loop([0,0,-.05],3,.045,ink)
    const front=a>90?90:a
    if(a>0)b.disc([0,0,.01],2.98,.26,'#7bada2','silk',270,front)
    if(a>90)b.disc([0,0,.01],2.98,.26,'#d38a7f','silk',0,a-90)
    b.rod([0,0,.18],[0,-3,.18],.038,ink)
    if(a>=90)b.rod([0,0,.18],[3,0,.18],.031,ink)
    const end=[3*Math.sin(a*deg),-3*Math.cos(a*deg),.18]
    b.rod([0,0,.18],end,.039,ink)
    b.ball([0,0,.2],.095,black)
    b.ball(end,.11,gold,'brass')
    if(a>0)b.loop([0,0,.16],.6,.027,ink,'wire',270,a)
    const area=Math.PI*a/40
    return ['A = ('+a+' ÷ 360) × 9π'+relation(area)+nice(area),
      a===180?'A semicircle covers half the disk.':a===90?'A quarter turn covers one fourth of the disk.':
      'The sector covers '+nice(a/3.6)+'% of the disk.']
  }
}

export const studies={collision,chord,parity,bezier,slope,sector}

export function buildStudy(engine,spec){
  const b=bench(engine,spec,engine.low)
  let parts
  return {...b,update(x){
    if(parts)disposeGroup(parts)
    let text
    parts=b.group(()=>{text=spec.build(b,x)})
    engine.dirty()
    return text
  }}
}
