#import "../press.typ": *
#show: course.with("measurement", 7, 10, [Can the same table be six hands long for one person and eight hands long for another?])
#start[You can count, add small numbers and compare them. Bring a sheet of paper, a pencil, a ruler and a box. Try the measuring games with a partner.][Choose a unit, use a scale, find how much fits inside a space and plan a stall where the cloth, boxes and opening times all fit.]
#import "../harbor.typ": *
#let tiles(w,h,shade:true,size:24pt)=grid(columns:w,gutter:0pt,..range(w*h).map(i=>rect(
  width:size,height:size,fill:if shade and calc.rem(calc.rem(i,w),2)==0 {wash} else {white},stroke:.6pt+muted)))
#let rule-strip(start,stop,first:0,last:10)={
  let x(n)=20+32*n
  let marks=range(first,last+1).map(n=>"<path d='M"+str(x(n))+" 46v13'/><text x='"+str(x(n))+"' y='77' fill='#193946' stroke='none' font-size='14' font-family='DM Sans 9pt' text-anchor='middle'>"+str(n)+"</text>").join("")
  let halves=range(first,last).map(n=>"<path d='M"+str(x(n)+16)+" 46v7' stroke-width='1'/>").join("")
  let strip=("<rect x='"+str(x(first)-11)+"' y='45' width='"+str(x(last)-x(first)+22)+"' height='38' fill='#f9d995'/><rect x='"+str(x(start))+"' y='13' width='"+str(x(stop)-x(start))+"' height='22' fill='#9dd1c8'/><path d='M"+str(x(start))+" 35v9 M"+str(x(stop))+" 35v9' stroke='#a24423'/>")
  graphic(360,90,strip+marks+halves,"A strip lined up above a ruler with its two ends on the scale")
}

= A fair start

Mina has two strips of cloth. She needs the longer one to go across the front of her stall. Point to the one you think is longer.

#plate[
 #graphic(350,80,"<path d='M18 19H233' stroke='#00645f' stroke-width='19' stroke-linecap='butt'/><path d='M149 60H336' stroke='#a24423' stroke-width='19' stroke-linecap='butt'/>","Two strips with their left ends in different places",width:340pt)
][The lower strip reaches farther to the right.]

#worked[Line up one end][
  Slide the lower strip left until both strips start at the same place.
  #align(center)[#graphic(350,80,"<path d='M20 19H235' stroke='#00645f' stroke-width='19' stroke-linecap='butt'/><path d='M20 60H207' stroke='#a24423' stroke-width='19' stroke-linecap='butt'/><path d='M20 2V78'/>","The same strips with a common starting line",width:340pt)]
  Now the top one sticks out. It is longer. The lower one started farther along the table.
]

#pagebreak(weak:true)
== Compare things far apart

Which is wider, a window or a desk? You may need a helper. Lay a strip of paper or string across the desk. Mark both ends. Keep it straight and take it to the window.

#idea[Carry a length][Two marks can carry a length from place to place. Match one mark to the start. Look where the other mark lands.]

#practice[
+ Compare your pencil with the short edge of a page. Describe how you made the comparison fair.
+ A string reaches just across a box. At a second box, it hangs over the end. Which box is longer along the edges tested?
+ A friend lays a ribbon in little waves beside a straight ribbon. Both reach the same spot from the same start. Which is longer when straight?
+ Could two strips finish at the same mark and be different lengths? Draw an example.
][
+ Align the ends. The one that reaches farther is longer.
+ The first. The same length of string is more than the second box needs.
+ The wavy one. Straighten it and it reaches farther.
+ Yes. For instance, draw one strip from 1 to 6 and another from 3 to 6. They share the end but the first one starts earlier.
]

= Use one unit again and again

Lay paper strips in a line beside a pencil. Each strip must have the same length. The length of one strip is your *unit*.

#plate[
 #graphic(360,106,"<path d='M25 12H306L335 26 306 40H25Z' fill='#eec275'/><path d='M305 12V40M323 20V32'/><rect x='25' y='52' width='310' height='44' fill='#dceeea'/><path d='M87 52V96M149 52V96M211 52V96M273 52V96'/>","Pencil above a row of five equal rectangular units")
][These five paper strips touch end to end.]

#worked[No gaps and no overlaps][
  The pencil above reaches from the start of the first strip to the end of the fifth. It is five *strip lengths* long.

  If you leave spaces, some of the pencil has no strip under it. If you pile one strip on the next, part gets measured twice.
]

Try it with just one strip. Mark its end before you slide it. Start the next step exactly on the mark.

#pagebreak(weak:true)
== Two answers for one table

#plate[
 #graphic(352,100,"<rect x='8' y='9' width='336' height='31' fill='#9bd4c7'/><path d='M64 9V40M120 9V40M176 9V40M232 9V40M288 9V40'/><rect x='8' y='60' width='336' height='31' fill='#ffe3ae'/><path d='M50 60V91M92 60V91M134 60V91M176 60V91M218 60V91M260 60V91M302 60V91'/>","Two equal lengths cut into six large and eight small parts")
][The rows show hand widths along the same edge.]

Mina uses eight small hand widths. Her uncle uses six large ones. They both start and finish at the table ends. A smaller unit needs more copies.

#practice[
+ Which person in the picture has wider hands? What is your clue?
+ A shelf takes four long strips. Each long strip matches two short ones. How many short strips will fit?
+ Will you need more steps to cross a room with big strides or little steps?
+ A friend says, “My box is nine long.” What should you ask before you find a matching box?
][
+ The uncle has wider hands. His row uses only six hand widths to reach the same end.
+ Eight. Replace each long strip by two short ones. Count two, four, six, eight.
+ More little steps. Each covers less of the floor.
+ Ask, “Nine of which unit?” Try hands and strips to see why.
]

= Read a ruler

A *centimeter* is a shared unit of length. We write *cm*. A school ruler has marks at equal spaces. Look for the mark labeled 0, even if the ruler has a little edge before it.

#plate[#rule-strip(0,6)][Each space from one number to the next represents 1 cm.]

Use the numbers in these drawings. A screen may show a drawing bigger or smaller than a real ruler.

#worked[Count spaces][
  Find where the strip begins. The left end is on 0. Follow the spaces to the other end. You cross six spaces and stop at 6. The strip is 6 cm long.
]

Find a pencil at home. Line one end up with 0 on a real ruler. If the other end falls between two marks, give both marks as a first answer.

#pagebreak(weak:true)
== When zero is missing

#plate[#rule-strip(3,8,first:2)][A piece has broken off this ruler.]

Count from 3 to 8 in jumps. Touch each space. There are five. You can also take away the three spaces before the start. $8 - 3 = 5$.

#idea[End minus start][For a strip measured from left to right on this ruler, subtract the starting number from the ending number. Give the unit too.]

#practice[
+ A strip goes from the 1 cm mark to the 7 cm mark. How long is it?
+ On the broken ruler, put a 4 cm strip at 3. Where does it end?
+ Bo counts both end marks of the strip from 3 to 8 and gets six. Which six things has he counted?
+ A pencil ends between 8 and 9 when it starts at 0. Is it longer than a 7 cm stick? Explain.
][
+ It measures 6 cm. Six spaces separate 1 and 7.
+ At 7. Starting at 3, four steps end on 4, 5, 6 and 7.
+ The six numbered marks 3, 4, 5, 6, 7 and 8. There are five spaces between them.
+ Yes. The pencil is more than 8 cm long. Even 8 cm is longer than 7 cm.
]

= Small marks and big steps

A length of 1 cm can be split into ten equal little steps. Each is a *millimeter*, written *mm*. Look closely at the smallest spaces on a metric ruler.

#plate[
 #graphic(350,88,"<rect x='12' y='22' width='326' height='57' fill='#fae5ad'/>"+range(21).map(i=>"<path d='M"+str(25+i*15)+" 22v"+str(if calc.rem(i,10)==0 {40} else if calc.rem(i,5)==0 {28} else {16})+"'/>").join("")+"<path d='M25 11H235' stroke='#00645f' stroke-width='6' stroke-linecap='butt'/>","Two centimeters enlarged with ten intervals in each centimeter")
][Two large spaces. Twenty small ones.]

#worked[Change the name of the unit][
  Follow the green line from the first tall mark. One whole centimeter, then four more little spaces. Its length is 1 cm and 4 mm. That is $10+4=14$ mm.
]

A *meter*, written *m*, is 100 cm. Use it to measure the length of a room. Imagine ten 10 cm strips joined end to end.

#pagebreak(weak:true)
== Choose the right tool

#plate[
 #table(columns:2,align:(left,left),[A small seed],[Millimeters],[A book cover],[Centimeters],[A classroom wall],[Meters])
][What size of unit gives an easy count?]

A longer trip might take thousands of meter steps. A *kilometer* is 1,000 meters. The walk to a nearby park might be 1 km. That would be a great many tiny seeds in a row.

#practice[
+ Which unit would you choose for the width of your thumb? Give a reason.
+ How many millimeters make 3 cm?
+ A ribbon is 1 m and 20 cm long. How many centimeters is that altogether?
+ Which strip is longer, 4 cm or 37 mm? How much longer?
][
+ Centimeters work. Use millimeters for a closer measure.
+ Thirty. Three groups of ten millimeters make 30 mm.
+ A meter is 100 cm. Put another 20 cm beside it to get 120 cm.
+ Four centimeters is 40 mm. It is longer by 3 mm, because 37 plus three makes 40.
]

= Around the outside

A gardener wants a low fence around a rectangular bed. Start at one corner. Trace the boundary back to your starting point. The distance all the way around is the *perimeter*.

#plate[
 #tiles(5,3,size:31pt)
][One small square has sides of 1 meter in this plan.]

#worked[Walk four sides][
  Across the top, walk five steps of one meter each. Down the side, walk three. Along the bottom, walk five. Up the last side, walk three.
  $ 5 + 3 + 5 + 3 = 16 $
  You need 16 m of fence if there is no gap.
]

Which of the grid lines did you ignore? Why does a line between two squares need no fence?

#pagebreak(weak:true)
== Turn a corner inward

#plate[
 #grid(columns:4,gutter:0pt,..range(12).map(i=>if i in (2,3,7){box(width:32pt,height:32pt)}else{rect(width:32pt,height:32pt,stroke:.8pt+muted,fill:wash)}))
][A step-shaped bed. Each little edge is 1 m.]

Start along the top. Go right two, down one, right one, down one, right one, down one. Finish with four left and three up. Did you meet your starting point?

#practice[
+ What is the perimeter of the step-shaped bed?
+ A square has sides of 4 cm. How long is its boundary?
+ The first gardener leaves a gate 2 m wide instead of fencing that part. How much fence is left to buy?
+ Join two paper squares along one full side. Each side is 1 cm. Is the new perimeter eight centimeters? Trace it.
][
+ Fourteen meters. The steps take you four across and three down. Coming home takes another four across and three up.
+ Four sides of 4 cm give $4+4+4+4=16$ cm.
+ Fourteen meters. The gate fills two of the original sixteen meters.
+ No. Six outer edges measure 6 cm. The join hides one edge from each square.
]

= Cover a floor

Mina is choosing a mat for a stall. To find how much floor it covers, lay squares over the mat. Each square should touch its neighbors without gaps or overlaps.

#plate[#tiles(4,3,size:36pt)][How many tiles make one row? How many rows?]

The amount of flat space covered is its *area*. A square with every side 1 cm long covers one *square centimeter*. We write $1 "cm"^2$.

#worked[Count by rows][
  In this drawing imagine each tile covers one square centimeter. Count four, eight, twelve. Three rows of four tiles make an area of $12 "cm"^2$.

  The perimeter asks about the edge. You can trace the edge with your finger. To find area, cover the inside.
]

#pagebreak(weak:true)
== Same number of tiles

#plate[
 #pair(tiles(3,2,size:26pt),tiles(6,1,size:26pt),gap:28pt)
][Two mats made with the same six tiles]

Both mats have an area of six square units. Follow the outer edges. Do you get the same perimeter?

#practice[
+ How many squares cover a mat with two rows of five? Check by counting another way.
+ Find the perimeter of the shorter mat above in little edge lengths. Do the same for the long one.
+ A mat has three rows of four tiles. We take out the tile in a corner. How many tiles are left?
+ Draw two rectangles with area eight square units. Which one needs more ribbon to go around the outside?
][
+ Ten squares. Count five twice, or count two at a time down five columns.
+ The shorter one has $3+2+3+2=10$ outer edges. The longer one has $6+1+6+1=14$.
+ Eleven. The original twelve tiles lose one.
+ One row of eight needs 18 units of ribbon. Two rows of four need only 12.
]

= Fill a box

Put a layer of little cubes in the bottom of a box. Same-sized cubes help you compare how much space different boxes hold inside.

#let blocks(nx,ny,nz) = {
 let block-list=()
 for z in range(nz) {
   for y in range(ny) {
     for x in range(nx) {
       let u=10+36*x+16*(ny - 1 - y)
       let v=12+11*(y+1)+36*(nz - 1 - z)
       block-list.push("<g transform='translate("+str(u)+" "+str(v)+")'><path d='M0 0h36v36H0Z' fill='#e1f1ed'/><path d='M0 0l16 -11h36L36 0Z' fill='#f8cd78'/><path d='M36 0l16 -11v36L36 36Z' fill='#9ecdc3'/></g>")
     }
   }
 }
 graphic(nx*36+ny*16+20,nz*36+ny*11+22,block-list.join(""),"A rectangular stack with "+str(nx)+" cubes across, "+str(ny)+" deep and "+str(nz)+" high",width:170pt)
}
#plate[#blocks(3,2,1)][Three across and two rows deep.]

#idea[Volume][A cube takes up space in three directions. The amount of space a solid fills is its *volume*. One cube with edges of 1 cm takes up one cubic centimeter, written $1 "cm"^3$.]

The picture shows a single layer. There are three cubes in the front row and three behind. Its volume is six little cubes.

#pagebreak(weak:true)
== What is hidden?

#plate[#blocks(3,2,2)][A second complete layer rests on the first.]

#worked[Build from the bottom][
  Some cubes in the bottom layer are hard to see. We know each layer is full. Six on the bottom and six on top make twelve cubes. Counting just the visible faces would count some cubes more than once and miss others.
]

#practice[
+ How many cubes fit in one layer of two rows with four cubes in each?
+ Add another full layer. What volume do you have in unit cubes?
+ A tower has three layers of four cubes. Can the same cubes make two layers of six?
+ A box holds six cubes on its floor. Can you tell how many cubes will fill it without knowing how high it is?
][
+ Eight. Four in each of two rows make eight.
+ Sixteen. The two layers each hold eight cubes.
+ Yes. Both stacks need twelve cubes. The dimensions change while the volume stays the same.
+ No. One layer holds six. Two layers hold twelve. Check the height.
]

= Tall bottle or wide jug?

Which container holds more when full? The amount a container can hold is its *capacity*. Height alone can fool us. A short, wide jug can hold more than a tall, narrow bottle.

#plate[
 #graphic(340,143,"<path d='M55 8H83V32Q99 42 99 55V132H39V55Q39 42 55 32Z' fill='#d4eceb'/><path d='M167 49H289L271 131H186Z' fill='#f9d991'/><path d='M286 58Q336 51 308 94L279 104' stroke-width='4'/>","Tall bottle and wide jug")
][Use the same small cup for both tests.]

#worked[Pour equal amounts][
  Fill a small cup to a marked line each time. Mina counts four cupfuls for the bottle and five for the jug. The jug holds one more cupful. That answer depends on using the same cup.
]

If you try this with water, pour over a tray. Empty the first container before measuring again.

#pagebreak(weak:true)
== Use a label

Small amounts of liquid are often measured in *milliliters*, written mL. A *liter*, written L, is 1,000 mL.

#plate[
  #table(columns:(auto,auto),align:(left,right),[One cup],[250 mL],[Two cups],[500 mL],[Three cups],[750 mL],[Four cups],[1,000 mL])
][This cup holds 250 mL up to its line.]

Read a measuring jug with your eyes level with the liquid. Check whether the marks count by tens, hundreds or some other step.

#practice[
+ How many cups in the table fill a 1 L bottle?
+ A 500 mL jug has 250 mL in it already. How many of those cups can you still pour in?
+ Which holds more, a 900 mL bottle or a 1 L bottle? How much more?
+ Bo fills a jar with three cups. Ana uses five much smaller cups for her jar. What test would settle which jar holds more?
][
+ Four. The last line gives 1,000 mL, which equals 1 L.
+ One. The jug has room for $500-250=250$ mL.
+ One liter holds 100 mL more, since $1,000-900=100$.
+ Try the same cup for both jars. This gives you a common unit.
]

= Balance two sides

Hold a big empty carton and a small full can. Which feels heavier? The size of a box can trick us. A balance lets us compare their *masses*.

#plate[
 #graphic(360,155,"<path d='M154 147L180 66L206 147Z' fill='#ceeae4'/><path d='M48 70L312 16' stroke-width='6'/><path d='M4 137L48 70 92 137ZM268 83L312 16 356 83Z' stroke-width='1.4'/><path d='M4 137H92M268 83H356' stroke-width='5'/><path d='M28 100H68V135H28Z' fill='#e19a66'/><circle cx='312' cy='61' r='19' fill='#9ecbc2'/><circle cx='180' cy='43' r='5' fill='#193946'/><path d='M180 43V68' stroke-width='4'/>","Equal-arm balance with a heavier object on the left")
][The beam tips down on the heavier side.]

Start with both pans empty and level. The arms of this balance are the same length. Put something on each side. If the beam comes to rest level again, the masses match.

#worked[Which object?][
  One box balances six matching blocks. A bag balances four of the same blocks. The box has more mass by two blocks.
]

#pagebreak(weak:true)
== A kilogram of what?

A *gram*, written g, is a unit of mass. A paper clip can have a mass close to one gram. A *kilogram*, written kg, is 1,000 g.

#plate[
  #table(columns:2, [Left pan],[Right pan],[1 kg],[500 g and 500 g],[1 kg],[750 g and 250 g])
][Each row tells about a balance that stays level.]

#practice[
+ One pan holds 300 g. The other holds 500 g. Which pan goes down?
+ How much should you put on the lighter pan to make it level?
+ A bag holds 1 kg of rice. Two bags hold 400 g and 600 g of rice. Which side of a balance would have more rice if you emptied the rice into the pans?
+ Which has more mass, 1 kg of feathers or 1 kg of stones? Which might need a bigger box?
][
+ The pan with 500 g goes down. It has more mass.
+ Add 200 g. Then the two masses are both 500 g.
+ Neither. Four hundred grams and six hundred grams make one thousand grams. That is one kilogram.
+ The masses match. Loose feathers usually take up more space, so they might need a bigger box.
]

= Turn a corner

Stand facing a wall. Turn to face the wall on your right in a rectangular room. You made a *quarter turn*. An *angle* describes a turn between two directions.

#plate[
 #graphic(342,126,"<path d='M32 17V109H124M215 109H329' stroke='#00645f' stroke-width='4'/><path d='M32 83H58V109' stroke='#a24423'/><path d='M215 109L272 14' stroke='#00645f' stroke-width='4'/><path d='M234 77Q252 88 252 109' stroke='#a24423'/>","A right angle and a smaller angle")
][The square corner on the left is a right angle.]

#worked[A measure for a turn][
  A full turn measures 360 degrees. A quarter of a turn measures 90 degrees. We write $90 degree$. A half turn is two right angles, or $180 degree$.
]

Open a book a little way. Then open it wider. The covers stay the same length. What happens to the angle between them?

#pagebreak(weak:true)
== Same turn, longer arms

#plate[
 #graphic(340,122,"<path d='M43 106H100M43 106L83 66M191 106H319M191 106L279 18' stroke='#00645f' stroke-width='4'/><path d='M67 106A24 24 0 0 0 59.97 89.03M215 106A24 24 0 0 0 207.97 89.03' stroke='#a24423'/>","Two equal angles with different side lengths")
][Trace one corner and slide it over the other.]

An angle measures the turn from one direction to the other. You can draw its arms longer without changing the turn.

#practice[
+ Face forward. Make two right turns of a quarter turn each. Which way are you facing now?
+ How many quarter turns return you to your start after exactly one full turn?
+ Fold a square corner neatly in half. How big is each of the new equal angles in degrees?
+ Bo draws longer arms on one of these two angles. Which angle becomes greater?
][
+ Backward. Two quarter turns make a half turn.
+ Four. Four quarters make one whole turn.
+ Each is $45 degree$. Two lots of 45 degrees make 90 degrees.
+ Neither. The arms can stretch without changing their directions.
]

= Read the clock

A clock face has twelve big steps around it. The long hand tells minutes. Each big step it travels takes five minutes. A whole trip around takes sixty minutes, or one hour.

#let dial(hour,minute)={
 let ticks = range(12).map(i=>{
    let a=30deg*i
    "<text x='"+str(80+60*calc.sin(a))+"' y='"+str(85-60*calc.cos(a))+"' font-family='DM Sans 9pt' font-size='13' text-anchor='middle' fill='#193946' stroke='none'>"+str(if i==0 {12} else {i})+"</text>"
 }).join("")
 let pivot(t,r,c,s)=("<path d='M80 80L"+str(80+r*calc.sin(t))+" "+str(80-r*calc.cos(t))+"' stroke='"+c+"' stroke-width='"+str(s)+"'/>")
 let hands=pivot((hour+minute/60)*30deg,35,"#193946",5)+pivot(minute*6deg,50,"#a24423",2.7)
 graphic(160,160,"<circle cx='80' cy='80' r='75' fill='#eff7f4'/>"+ticks+hands+"<circle cx='80' cy='80' r='3' fill='#193946'/>","Clock showing "+str(hour)+" hours and "+str(minute)+" minutes",width:129pt)
}
#plate[#pair(dial(9,0),dial(9,30),gap:40pt)][Nine o’clock and half past nine]

#worked[Watch the short hand][
  At nine o’clock the short hand points at 9. The long hand points at 12. Half an hour later the long hand has gone six big steps. That is thirty minutes. The short hand is halfway to 10. We write 9:30.
]

Trace the path of the long hand from 12 to 3. That is a quarter of the clock face. How many minutes pass?

#pagebreak(weak:true)
== Cross the hour

#plate[#pair(dial(9,45),dial(10,10),gap:40pt)][The trip starts at 9:45 and ends at 10:10.]

First count the minutes to ten o’clock. The long hand takes three big steps, or 15 minutes. Then it moves ten minutes past ten. The trip takes $15+10=25$ minutes.

#practice[
+ How many minutes is a quarter of an hour? Show the trip from 12 to 3 on the long hand’s path.
+ You start drawing at 2:20 and stop at 2:50. How long did you draw?
+ A bus leaves at 4:50. It travels for 25 minutes. What time does it arrive?
+ Would the short hand at 8:55 be nearer 8 or 9? Which hour should you read?
][
+ Fifteen. Count five, ten, fifteen. The long hand has moved through three big spaces.
+ Thirty minutes. The hour stays the same, and $50-20=30$.
+ At 5:15. Ten minutes take you to 5:00. Fifteen minutes of the trip remain.
+ Nearer 9. Read 8 until the short hand reaches 9.
]

= Plan the market stall

A class has a stall that is 4 m wide and 3 m deep. The whole floor needs square mats. Each mat is 1 m by 1 m. A rope will go around the stall except at the two spaces marked for the entrance.

#plate[
 #graphic(244,191,"<path d='M22 20H222V170H22Z' fill='#e7f4f0'/><path d='M72 20V170M122 20V170M172 20V170M22 70H222M22 120H222' stroke='#84b3a7' stroke-width='1.2'/><path d='M72 170H22V20H222V170H172' stroke-width='5' stroke='#00645f'/><path d='M72 170H172' stroke-width='4' stroke='#d16c41' stroke-dasharray='6 7'/>","Four by three square grid with a two-unit gap at the entrance",width:201pt)
][The broken line is the entrance.]

#worked[Make two lists][
  Count all the squares for the mats. Four squares in each of three rows make twelve mats. They cover $12 "m"^2$.

  Now trace the rope with a finger. Count only the edges under the solid line. Write this answer in meters.
]

#pagebreak(weak:true)
== Pack the supplies

Your team has 13 m of rope and 11 mats. Four fruit boxes are ready. Each box has a mass of 500 g. The drink jug holds 2 L. Each guest cup will take 250 mL.

#plate[
  #table(columns:2,align:(left,left), [Set up the stall],[9:35 to 10:00],[Sell fruit],[10:00 to 11:00],[Pack up],[11:00 to 11:15])
][Make a plan before opening day.]

#practice[
+ Are there enough mats and enough rope? How much is missing or left over?
+ Which is heavier, all four boxes together or a 3 kg bag of rice? By how much?
+ How many full cups can you pour from one full jug? Will that serve nine people?
+ Mina says she will spend exactly one hour at the stall. Check the timetable from the start of setup to the end of packing. How much time did she leave out?
][
+ One more mat is needed. The perimeter is $4+3+4+3=14$ m. The entrance uses 2 m, so the rope must cover 12 m. You have 1 m left.
+ Two boxes make 1 kg. Four make 2 kg. The rice weighs 1 kg more.
+ Each liter fills four cups of 250 mL. Two liters fill eight. For nine people you need another 250 mL.
+ Setup takes 25 minutes. Sales take 60 minutes. Packing takes 15 minutes. That is 100 minutes in all, or one hour and 40 minutes. She left out 40 minutes.
]
