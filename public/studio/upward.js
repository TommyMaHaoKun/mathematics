import {ink,chalk,gold} from './forms.js'

export function upward(b){
  const {tile,disc,loop,polygon,rod,ball,group,turn}=b
  const ebon='#181821',stone='#e2c780',amber='#d07214', jade='#95c6b5',blush='#db9b8c'
  const spine=[216,278,0]
  // The face is split about a common axle. Curved backs give the two plates
  // different silhouettes when seen from the side.
  const face=group(()=>{
    const crescent=Array.from({length:95},(_,i)=>{
      const a=(110+140*i/94)*Math.PI/180
      return [268+155*Math.cos(a),213+155*Math.sin(a)]
    })
    polygon(crescent,-47,51,amber,'silk',1.8)
    polygon([[216,68],[216,358],[193,347],[193,80]],-20,12,'#d58023')
    loop([268,213,-22],155,1.6,ink,'wire',111,138)
    disc(spine,158,17,ink,'lacquer',270,180)
    disc([216,278,14],156,11,jade,'silk',270,90)
    disc([216,278,15],156,14,blush,'silk',0,90)
    turn([216,278,-6],[[0,-94],[52,-88],[90,-80],[125,-56],[147,-33],[155,-15],[158,0],[0,0]],
      '#698f88','silk',270,180)
    loop([216,278,22],157,.95,ink,'wire',270,180)
    loop([216,278,18],159,1.05,gold,'brass',270,180)
    tile([295,278,23],158,2.5,5,ink)
    tile([204,199,4],22,160,46,'#f5df95',0,'silk',1.3)
    tile([204,357,5],22,154,47,'#b65b33',0,'silk',1.3)
    tile([204,278,29],22,1.8,2,ink,0,'wire',.14)
    rod([215.5,68,28],[215.5,436,28],1.6,ink)
    rod([192.5,119,28],[192.5,434,28],1.05,ink)
    rod([215,121,28],[193,121,28],1.3,ink)
  })
  face.userData.study=true
  ball([273,212,32],8.8,ebon,'enamel')
  loop([273,212,24],10,.76,gold,'brass')
  tile([154,381,10],122,5.8,46,'#102c38',0,'lacquer',.8)
  tile([173,404,13],86,10,64,'#922c1e',0,'lacquer',.8)
  tile([202,381,40],22,6,6,'#725342')
  tile([203,404,50],22,10.5,4,'#461820')
  polygon([[215,438],[215,600],[132,600],[132,501]],-3,78,stone,'silk',1.4)
  polygon([[217,438],[286,481],[242,481],[242,501],[305,501],[305,532],
    [235,532],[235,560],[307,560],[307,600],[217,600]],8,61,ebon,'lacquer',1.2)
  for(const [y,w] of [[502,58],[561,71],[598,89]])tile([216+w/2,y,-28],w,1.3,2,gold,0,'brass')
  tile([218,602,3],174,3,94,'#233634',0,'wire')
  ball([216,436,2],4,ink)
  const z=-65
  tile([386,77,z],7,114,10,ebon)
  tile([405,131,z],43,5,10,ebon)
  tile([402,68,z],32,13,10,'#243236')
  tile([412,50,z],50,2,10,'#dab657',-2,'brass')
  tile([44,617,50],18,31,22,ink)
  tile([44,617,62],16,28,3,blush)
  tile([44,617,64],14,26,1,'#b56765')
  // A pale enamel detail in the joint stays visible from behind.
  disc([216,436,-40],4,7,chalk,'enamel')
  return face
}
