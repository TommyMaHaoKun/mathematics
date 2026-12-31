const pi=Math.PI, tau=2*pi, {sin,cos,exp,pow,sqrt}=Math;
const fmt=v=>Math.round(v*100)/100;
const path=(n,f,from=0,to=tau)=>{
  let d='';
  for(let j=0;j<=n;j++){
    const [x,y]=f(from+(to-from)*j/n,j);
    d+=(j?'L':'M')+fmt(x)+' '+fmt(y);
  }
  return d
};
const stroke=(d,w=1,o=1,c='currentColor')=>'<path fill="none" d="'+d+'" stroke="'+c+'" stroke-width="'+w+'" stroke-linejoin="round" stroke-linecap="round" opacity="'+o+'"/>';
const dot=(x,y,r,c='currentColor',o=1)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'" opacity="'+o+'"/>';
const art=(d,box='-120 -98 240 196',cls='mp-drawing')=>'<svg class="'+cls+'" viewBox="'+box+'" aria-hidden="true">'+d+'</svg>';
const cache=new Map();
function glyph(id,small=false){
 const key=id+(small?'s':'b');
 if(cache.has(key))return cache.get(key);
 let d='';
 const ink=(line,w=1,o=1)=>{d+=stroke(line,w*(small?1.75:1),o)};
 const repeat=(n,fn)=>{for(let i=0;i<n;i++)fn(i/(n-1),i)};
 const curve=(f,w=1,a=1,l=0,r=tau,n=130)=>ink(path(n,f,l,r),w,a);
 const circle=(x,y,r,w=1,a=1)=>curve(t=>[x+r*cos(t),y+r*sin(t)],w,a,0,tau,72);
 const count=small?11:25;
 if(id===7){
  repeat(small?21:52,(u)=>{
    curve(t=>{
     const a=t*2.55*pi+.09+u*2.2;
     const s=sin(a)+.39*sin(2*a-1.6*u)+.23*sin(3*a+2*u)+.14*cos(4*a+.45);
     return [t*91+(u-.5)*43,-s*51*pow(cos(.5*pi*t),.76)-t*16+(u-.5)*59]
    },.95,.92,-1,1,188)
  })
 }else if(id===0){
  repeat(small?9:16,u=>{
    let a=65,b=48,z=56;
    const P=(x,y,v)=>[x*a-y*b,(x*26+y*34)-v*z];
    [[P(u,0,0),P(u,1,0),P(u,1,1),P(u,0,1)],[P(0,u,0),P(1,u,0),P(1,u,1),P(0,u,1)],[P(0,0,u),P(1,0,u),P(1,1,u),P(0,1,u)]].forEach(ps=>ink('M'+ps.map(([x,y])=>[fmt(1.43*(x-8.5)),fmt(1.43*(y-2))].join(' ')).join('L')+'Z',.9,.73))
  })
 }else if(id===1||id===3||id===12){
  if(id===1){repeat(small?9:22,(u,i)=>{const a=pi*u/2;curve(t=>[84*cos(t+a),84*sin(t+a)],1,.93,0,tau,4)})}
  if(id===3){circle(0,0,84);repeat(7,(_,i)=>circle(i?42*cos(i*pi/3):0,i?42*sin(i*pi/3):0,42,1.5));repeat(2,(_,i)=>curve(t=>[84*cos(t+pi*i/3),84*sin(t+pi*i/3)],1.1,1,0,tau,3))}
  if(id===12){repeat(count,u=>{const k=.2+.8*u;curve(t=>[85*Math.sign(cos(t))*pow(Math.abs(cos(t)),k),85*Math.sign(sin(t))*pow(Math.abs(sin(t)),k)],1,.92)})}
 }else if(id===2||id===6){
  if(id===2)repeat(count,u=>curve(x=>[96*x,190*x*(1.1*u-x*x)],1,.89,-1,1));
  else{
   const f=x=>.011*x*x-42;
   for(let i=-90;i<90;i+=small?12:6){let k=small?12:6;ink('M'+i+' 58V'+f(i)+'h'+k+'V58',1)}
   ink('M-107 58H107M0 78V-82',1.4);
   curve(x=>[x,f(x)],2,1,-103,103);
  }
 }else if(id===4||id===13){
  repeat(count,u=>{
   const a=tau*u;
   if(id===4)curve(t=>[90*cos(t*2+u*.9),70*sin(3*t)],.95,.85,0,tau,212);
   else curve(t=>[30*(sin(t)+2*sin(2*t))+8*sin(3*t+a),30*(cos(t)-2*cos(2*t))+7*cos(3*t+a)],1,.84,0,tau,210);
  })
 }else if(id===5||id===14){
  const point=(a,b)=>{
    let r=id===5?68+33*cos(b):86*cos(b),z=id===5?33*sin(b):86*sin(b);
    return [r*cos(a),.51*r*sin(a)+.84*z]
  };
  repeat(count,(u)=>curve(t=>point(t,(id===5?tau:pi)*(u-.5)),.86,.84));
  repeat(count,(u)=>curve(t=>point(u*tau,t),.86,.78,0,id===5?tau:pi));
 }else if(id===10){
  repeat(small?17:30,u=>curve(t=>[t*95,62-140*exp(-8*(t+.42-.84*u)**2)],.99,.94,-1,1))
 }else if(id===8){
  repeat(small?18:36,u=>curve(x=>{
    const z=(u-.5)*3.4, r=x*x+z*z;
    return [x*37+24*z,38+z*17-x*9-121*exp(-.98*r)]
  },1.18,.95,-2,2));
  if(id===8)repeat(small?9:18,u=>curve(z=>{
   const x=(u-.5)*4;
   return [x*37+24*z,38+z*17-x*9-121*exp(-.98*(x*x+z*z))]
  },.7,.63,-1.7,1.7))
 }else if(id===9){
  let seed=33;
  repeat(count,()=>{let y=0;curve((x,j)=>{seed=seed*16807%2147483647;y+=j?(seed%2?5:-5):0;return [x,1.03*y]},1,.83,-99,99,36)})
 }else if(id===11){
  repeat(count,u=>curve(x=>[x*40,66-(143-90*u)*exp(-x*x/(.26+1.63*u))],1.15,.95,-2.55,2.55))
 }else if(id===15||id===16){
  let n=id===16?7:11;
  let points=Array.from({length:n},(_,i)=>[85*sin(tau*i/n),-85*cos(tau*i/n)]);
  points.forEach(([x,y],i)=>{for(let j=0;j<i;j++)ink('M'+x+' '+y+'L'+points[j].join(' '),.91,.71);d+=dot(x,y,4)});
 }else{
  repeat(small?9:15,(u,i)=>{const x=169*u-84;const v=(i*7+3)%(small?9:15);const y=169*v/(small?8:14)-84;ink('M-83 '+x+'C0 '+x+' 0 '+y+' 83 '+y,1.6);d+=dot(-83,x,3)+dot(83,y,3)})
 }
 const svg=art(d);
 cache.set(key,svg);
 return svg
}
function plateArt(i,v){
 let d='';
 if(i===1){
  const point=(t,z,y)=>[t*183+z*115,105+z*(-230)+37*t-74*y];
  const wave=(t,k)=>sin((1.22*t+.06)*pi*k)/Math.pow(k,.89);
  const sum=t=>{let y=0;for(let j=1;j<=v;j++)y+=wave(t,j);return y};
  const project=(f,z)=>path(288,t=>point(t,z,f(t)),-1,1);
  const hair=(p,q)=>stroke('M'+p.join(' ')+' L'+q.join(' '),.78,.27);
  for(let m=-1;m<=1;m+=.1)d+=hair(point(m,-.5,0),point(m,.99,0));
  for(let k=v;k>=1;k--){
   const z=(k-1)/Math.max(1,v-1);
   const base=project(()=>0,z);
   const profile=project(t=>wave(t,k),z);
   const poly=profile+'L'+point(1,z,0).join(' ')+'L'+point(-1,z,0).join(' ')+'Z';
   d+='<path d="'+poly+'" fill="currentColor" opacity=".09"/>';
   for(let b=0;b<=118;b++){const t=2*b/118-1;d+=hair(point(t,z,0),point(t,z,wave(t,k)))}
   d+=stroke(base,1,.46)+stroke(profile,1.6,.98);
  }
  d+=stroke(project(()=>0,-.51),1,.35);
  for(let m=1;m<=17;m++)d+=stroke(project(t=>sum(t),-.51+.012*m),.84,1-.035*m);
  d+=stroke(project(sum,-.51),2.9);
  return art(d,'-258 -208 584 578','mp-engraving')
 }
 if(i===0){
  for(let r=0;r<44;r++){
   const u=r/43;
   d+=stroke(path(680,t=>{
    const k=233*(1-.53*u)*cos(v*t);
    return [cos(t+.42*u)*k,sin(t+.42*u)*k]
   }),1.24,.92);
  }
  return art(d,'-245 -245 490 490','mp-engraving')
 }
 const s=.52+v/80;
 for(let r=0;r<74;r++){
  const y=-2.9+r*5.8/73;
  const curve=path(160,x=>[x*55+26*y,47+22*y-x*13-110/s*exp(-(x*x+y*y)/(2*s))],-3.1,3.1);
  d+='<path d="'+curve+'l0 270h-344Z" fill="var(--paper)"/>'+stroke(curve,1.36,.95)
 }
 return art(d,'-260 -245 520 460','mp-engraving')
}

// Each figure is drawn from its defining numbers or curves at the displayed scale.
const icons=[
 'linear-algebra vectors coordinates equations matrix-mathematics mechanics',
 'symmetry group-theory rings fields category-theory order-theory',
 'polynomials functions real-analysis regression mathematical-physics',
 'euclidean-geometry circles triangles shapes discrete-geometry measurement geometry',
 'curves trigonometry logarithms complex-analysis differential-equations polar-coordinate-system',
 'differential-geometry surfaces functional-analysis calculus-of-variations',
 'calculus optimization integration derivative integral numerical-analysis',
 'fourier-analysis fourier-transform fourier-series waves series signal-processing',
 'heat-equation distributions mathematical-model modeling',
 'random-walks stochastic-process',
 'probability statistics sorting-data',
 'limit-theorems inference measure-theory',
 'topology sequences algebraic-geometry',
 'knots algebraic-topology algebraic-number-theory',
 'manifolds infinity',
 'graph-theory algorithms foundations logic proof',
 'combinatorics natural-numbers number-theory set-theory counting',
 'patterns integers game-theory'
].map(row=>row.split(' '))
const spec={}
function plot(keys,label,min,max,start,draw,unit=''){
 for(const id of keys.split(' '))spec[id]={label,min,max,start,draw,unit}
}
const seg=(x,y,X,Y,w=1.4,o=1)=>stroke('M'+x+' '+y+'L'+X+' '+Y,w,o)
const repeat=(n,f)=>Array.from({length:n},(_,i)=>f(i)).join('')
const text=(x,y,s,size=14)=>'<text x="'+x+'" y="'+y+'" font-size="'+size+'" fill="currentColor" text-anchor="middle">'+s+'</text>'
const loops=(n,f)=>repeat(n,i=>stroke(path(170,t=>f(t,i/(n-1))),.84,.9))
const halo=(x,y,r)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="none" stroke="currentColor"/>'
const row=(n,y,w=19,r=6,o=1)=>repeat(n,i=>dot((i-(n-1)/2)*w,y,r,'currentColor',o))
plot('fourier-analysis fourier-series waves','Harmonics',1,12,6,v=>plateArt(1,v))
plot('curves rose-mathematics','Frequency',1,9,3,v=>plateArt(0,v))
plot('heat-equation','Time',1,90,22,v=>plateArt(2,v),'tenths')
plot('counting natural-numbers cardinality tally-marks subitizing','Objects',1,20,7,n=>art(repeat(n,i=>dot(((i%5)-2)*36,Math.floor(i/5)*34-50,10))+text(0,91,n,23)))
plot('addition','Add',1,8,3,n=>art(row(2,-57,20)+row(n,-25,20,6,.57)+seg(-92,2,92,2)+repeat(2+n,i=>dot((i-(1+n)/2)*20,29,6,'currentColor',i<2?1:.57))+text(0,78,'2 + '+n+' = '+(n+2),21)))
plot('subtraction','Take away',0,9,3,n=>art(repeat(9,i=>dot((i-4)*23,0,7,'currentColor',i>=9-n?.21:1)+(i>=9-n?seg((i-4)*23-8,11,(i-4)*23+8,-11):''))+text(0,56,'9 − '+n+' = '+(9-n),21)))
plot('multiplication','Rows',1,8,4,n=>art(repeat(n,i=>row(5,17*(i-(n-1)/2)-12,30,6))+text(0,85,n+' × 5 = '+5*n,19)))
plot('division','Groups',1,6,3,n=>art(repeat(n,i=>{
 let k=(i-(n-1)/2)*38,m=Math.floor(12/n)
 return repeat(m,j=>dot(k,(j-(m-1)/2)*12-11,4.4))+seg(k-13,57,k+13,57)
})+row(12%n,65,20,4.5,.55)+text(0,88,'12 ÷ '+n+' = '+Math.floor(12/n)+(12%n?' remainder '+12%n:''),17)))
plot('fractions percentages decimals ratios','Tenths',0,10,4,n=>art(repeat(10,i=>{
 const a=tau*i/10-pi/2,b=a+pi/5
 return '<path d="M0 -12 L'+72*cos(a)+' '+(-12+72*sin(a))+'A72 72 0 0 1 '+72*cos(b)+' '+(-12+72*sin(b))+'Z" fill="currentColor" fill-opacity="'+(i<n?.79:.08)+'" stroke="var(--paper)" stroke-width="1.5"/>'
})+text(0,88,n+' ÷ 10 = '+(n/10).toFixed(1)+' = '+10*n+'%',18)))
plot('number-line integers comparing-amounts zero','Value',-5,5,2,n=>art(seg(-110,0,110,0)+repeat(11,i=>seg((i-5)*20,-4,(i-5)*20,4)+text((i-5)*20,23,i-5,12))+dot(n*20,0,5)+text(0,-38,n+(n<0?' < ':n>0?' > ':' = ')+'0',23)))
plot('patterns','Repeat',1,6,4,n=>art(repeat(n,i=>{
 const x=(i-(n-1)/2)*36
 return dot(x-10,0,7)+halo(x+6,0,7)+seg(x-18,21,x+14,21,1,.48)
})))
plot('shapes polygon','Sides',3,14,5,n=>art(stroke(path(n,t=>[83*sin(t),-83*cos(t)]),2)+repeat(n,i=>dot(83*sin(tau*i/n),-83*cos(tau*i/n),3.6))))
plot('sorting-data statistics arithmetic-mean mean','Last observation',1,9,6,n=>{
 let a=[3,6,2,4,n],m=(15+n)/5,y=62-16*m
 return art(repeat(5,i=>'<rect x="'+(i*39-92)+'" y="'+(62-a[i]*16)+'" width="28" height="'+a[i]*16+'" fill="currentColor" opacity="'+(i===4?1:.5)+'"/>')+seg(-109,y,109,y,1.25)+text(0,89,'Mean = '+m.toFixed(1),16))
})
plot('measurement area rectangle','Width',1,10,7,n=>art(repeat(n*5,i=>'<rect fill="none" stroke="currentColor" x="'+(20*(i%n)-10*n)+'" y="'+(20*Math.floor(i/n)-60)+'" width="20" height="20"/>')+text(0,72,n+' × 5 = '+n*5,18)))
plot('primes number-theory','Upper bound',10,100,53,n=>art(repeat(n,i=>{
 let p=i>0
 for(let d=2;d*d<=i+1;d++)if((i+1)%d===0)p=false
 return '<g opacity="'+(p?1:.24)+'">'+text((i%10-4.5)*22,Math.floor(i/10)*19-81,i+1,13)+'</g>'
})))
plot('sequences fibonacci-sequence','Terms',2,12,9,n=>{
 let a=[1,1];while(a.length<n)a.push(a.at(-1)+a.at(-2))
 return art(a.map((x,i)=>{let y=63-125*x/a.at(-1),X=195*(i/(n-1)-.5);return seg(X,64,X,y,1)+dot(X,y,3.4)+text(X,y-10,x,10)}).join('')+seg(-108,64,108,64))
})
plot('modular-arithmetic','Steps',0,36,16,n=>art(halo(0,0,67)+repeat(12,i=>text(84*sin(i*pi/6),5-84*cos(i*pi/6),i))+seg(0,0,64*sin(n*pi/6),-64*cos(n*pi/6),2.7)+dot(0,0,4)))
plot('pythagorean-theorem proof-by-similarity proof-by-rearrangement triangles right-triangle pythagorean-triple','Base length',1,9,3,(n,id)=>{
 const x=n*13,y=52,c=Math.sqrt(n*n+16),h=x*y/(x*x+y*y)
 if(id==='proof-by-rearrangement'){
  const a=n*156/(n+4),b=156-a
  return art('<g transform="translate(-78 -86)"><rect width="156" height="156" fill="none" stroke="currentColor"/><polygon points="'+a+',0 156,'+a+' '+b+',156 0,'+b+'" fill="currentColor" fill-opacity=".18" stroke="currentColor" stroke-width="1.6"/>'+text(78,84,'c²',18)+'</g>'+text(0,91,n+'² + 4² = '+(16+n*n),16))
 }
 const s=180/(x+2*y),d= id==='proof-by-similarity'
 const sq=(p)=>'<polygon points="'+p+'" stroke="currentColor" fill="currentColor" fill-opacity=".12" stroke-width=".9"/>'
 let f=seg(0,0,x,0)+seg(0,0,0,-y)+seg(0,-y,x,0)+seg(0,-6,6,-6,.9)+seg(6,0,6,-6,.9)
 if(d)f+=seg(0,0,h*y,-h*x,1.5)+text(x+6,10,'B',11)+text(-7,10,'C',11)+text(0,-y-5,'A',11)+text(h*y+6,-h*x-4,'D',11)
 else f+=sq('0,0 '+x+',0 '+x+','+x+' 0,'+x)+sq('0,0 0,-52 -52,-52 -52,0')+sq('0,-52 '+x+',0 '+(x+52)+','+(-x)+' 52,'+(-x-52))
 return art('<g transform="translate('+(-x*(d?1.45:s)/2)+' '+(d?30:8)+') scale('+(d?1.45:s)+')">'+f+'</g>'+text(0,92,'c = √'+(n*n+16)+' ≈ '+c.toFixed(2),15))
})
plot('circles circle trigonometry sine-and-cosine unit-circle complex-number eulers-formula','Angle',0,360,42,n=>{
 const a=n*pi/180,x=76*cos(a),y=-76*sin(a)
 return art(halo(0,0,76)+seg(-108,0,108,0,1,.4)+seg(0,-90,0,90,1,.4)+seg(0,0,x,y,2)+seg(x,0,x,y)+dot(x,y,4)+stroke(path(50,t=>[23*cos(t),-23*sin(t)],0,a)))
},'°')
plot('linear-algebra vectors vector-addition','Shear',-7,7,4,n=>art(repeat(11,i=>{let z=(i-5)*13;return seg(z-6*n,-65,z+6*n,65,1,.74)+seg(-65+z*n/11,z,65+z*n/11,z,1,.74)})+seg(0,0,52,0,3)+seg(0,0,-52*n/11,-52,3)+dot(52,0,4)+dot(-52*n/11,-52,4)))
plot('calculus derivative polynomials functions real-analysis quadratic-equation','Point of contact',-16,16,7,n=>{
 const a=n*5
 return art(seg(-115,52,115,52,1,.5)+seg(0,-83,0,76,1,.5)+stroke(path(110,t=>[t,52-t*t/82],-104,104),2)+seg(a-34,52-a*a/82+68*a/82,a+34,52-a*a/82-68*a/82,1.45)+dot(a,52-a*a/82,4.5))
})
plot('integral riemann-integral fundamental-theorem-of-calculus measure-theory','Rectangles',2,40,9,n=>art(repeat(n,i=>{
 let w=204/n,x=i*w-102,y=106*Math.pow((i+.5)/n,2)
 return '<rect x="'+x+'" y="'+(56-y)+'" width="'+w+'" height="'+y+'" stroke="currentColor" stroke-width=".8" fill="currentColor" fill-opacity=".13"/>'
})+seg(-110,56,110,56)+stroke(path(110,t=>[t*204-102,56-106*t*t],0,1),2)))
plot('probability distributions normal-distribution limit-theorems','Spread',8,40,21,s=>art(seg(-110,65,110,65)+repeat(15,i=>stroke(path(140,x=>[x,65-1230/(s+i*1.4)*exp(-.5*(x/(s+i*1.4))**2)],-108,108),1,1-i*.052))))
plot('probability-distribution binomial-distribution combinatorics','Coin tosses',1,18,8,n=>{
 let a=1
 return art(repeat(n+1,i=>{const h=255*a/Math.pow(2,n),w=205/(n+1),x=w*i-102.5;a=a*(n-i)/(i+1);return '<rect x="'+x+'" width="'+(w-1)+'" height="'+h+'" y="'+(57-h)+'" fill="currentColor" fill-opacity=".73"/>'+text(x+w*.5,72,i,10)}))
})
plot('random-walks brownian-motion','Steps',3,65,35,n=>{
 let seed=11
 return art(repeat(18,i=>{let y=0;return stroke(path(n,(t,j)=>{seed=seed*16807%2147483647;if(j)y+=seed%2?5:-5;return [t,y]},-106,106),i?1:2.35,i?.43:1)}))
})
plot('graph-theory complete-graph network','Vertices',3,18,8,n=>art(repeat(n,i=>{
 const P=k=>[82*cos(tau*k/n),82*sin(tau*k/n)]
 return repeat(i,j=>seg(...P(i),...P(j),1,.72))+dot(...P(i),4)
})))
plot('fractals sierpinski-triangle','Iterations',0,6,4,n=>{
 const tri=(x,y,s,k)=>k?tri(x,y,s/2,k-1)+tri(x+s/2,y,s/2,k-1)+tri(x+s/4,y-.433*s,s/2,k-1):'<path d="M'+x+' '+y+'h'+s+'l'+(-s/2)+' '+(-s*.866)+'Z" fill="currentColor"/>'
 return art(tri(-100,85,200,n))
})
plot('topology continuity homeomorphism','Deformation',0,100,42,n=>art(loops(18,(t,u)=>{
 const k=1-.95*(n/100)*(.32+.68*u)
 return [77*Math.sign(cos(t))*pow(Math.abs(cos(t)),k),77*Math.sign(sin(t))*pow(Math.abs(sin(t)),k)]
})),'%')
plot('knots knot-mathematics trefoil-knot','Twist',1,9,3,n=>art(loops(32,(t,u)=>{
 let r=59+23*cos(n*t)+10*cos(tau*u)
 return [r*cos(t*2),r*sin(t*2)+8*sin(tau*u)]
})))
plot('group-theory symmetry cyclic-group','Rotations',2,12,6,n=>art(repeat(n,i=>'<g transform="rotate('+360*i/n+')">'+stroke('M0 -88 Q84 -40 0 0 Q-20 -57 0 -88',1.3)+stroke('M0 -88 Q45 -38 0 0',.9)+'</g>')))
plot('dynamical-systems logistic-map','Growth rate',200,400,364,n=>{
 let x=.144
 return art(stroke(path(110,(t,i)=>{x=n/100*x*(1-x);return[t,74-148*x]},-104,104),1.15))
},'hundredths')
plot('series geometric-series','Terms',1,10,5,n=>{
 let w=152,x=-76,y=-76,h=152
 return art(repeat(n,i=>{
  if(i%2)h/=2;else w/=2
  const p='<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="currentColor" fill-opacity="'+(.26+.07*i)+'" stroke="var(--paper)"/>'
  if(i%2)y+=h;else x+=w
  return p
 })+text(0,93,'1 − 1/'+(2**n),14))
})
export function control(id){return spec[id]}
export function valueText(s,v){
 return s.unit==='tenths'?(v/10).toFixed(1)+' s':s.unit==='hundredths'?(v/100).toFixed(2):v+s.unit
}
export function diagram(id,n){return spec[id].draw(n,id)}
export function picture(id,parent,mini=false){
 const key=icons.findIndex(l=>l.includes(id))
 if(['fourier-analysis','heat-equation','random-walks','linear-algebra','calculus','curves','group-theory','topology','symmetry','knots','probability'].includes(id))return glyph(key,mini)
 if(spec[id])return diagram(id,spec[id].start)
 if(key!==-1)return glyph(key,mini)
 let k=icons.findIndex(l=>l.includes(parent))
 if(k<0) k=Array.from(id).reduce((s,c)=>s+c.charCodeAt(0),0)%18
 return glyph(k,mini)
}
