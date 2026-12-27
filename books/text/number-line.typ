#import "../press.typ": *
#show: course.with("number-line", 7, 10, [A frog lands on 6. How far did it travel? What else do you need to know?])
#start[Count forward to twenty and back. You can add and take away small groups. Use a strip of paper and a paper frog, or move one finger.][Read and draw a scale, show sums and differences as moves, cross zero and find the numbers between whole numbers.]
#import "../harbor.typ": *
#let hops(nums,jumps:(),special:(),w:100%)={
  let n=nums.len()
  let pos(i)=23+330*i/(n - 1)
  let scale=nums.enumerate().map(((i,value))=>{
    let x=str(pos(i))
    let t=str(value).replace("-","−")
    ("<path d='M"+x+" 58v12'/><text x='"+x+"' y='88' font-size='13.4' font-family='DM Sans 9pt' fill='#183746' text-anchor='middle' stroke='none'>"+t+"</text>")
  }).join("")
  let curves=jumps.enumerate().map(((i,move))=>{
    let a=pos(move.first())
    let b=pos(move.last())
    let s=if b > a {1} else {-1}
    let c=if s==1 {"#00645f"}else{"#a24423"}
    let bend=if move.len()==3 {move.at(1)} else {calc.min(49,calc.abs(a - b)*.39)}
    ("<path stroke='"+c+"' d='M"+str(a)+" 56Q"+str((a+b)/2)+" "+str(55 - 2*bend).replace("−","-")+" "+str(b)+" 56'/>"+
    "<path d='M"+str(b - 8*s)+(if move.len()==3 {" 57L"} else {" 53L"})+str(b)+" 56L"+str(b - (if move.len()==3 {4} else {1})*s)+" 47' stroke='"+c+"'/>")
  }).join("")
  let dots=special.map(i=>"<circle cx='"+str(pos(i))+"' cy='64' r='4.9' stroke='none' fill='#a24423'/>").join("")
  graphic(376,96,"<path d='M4 64H372M12 59L4 64 12 69M364 59L372 64 364 69'/>"+scale+curves+dots,"Number line from "+str(nums.first())+" to "+str(nums.last())+" with "+str(jumps.len())+" jumps",width:w)
}

= A place to land

A paper frog needs a landing place. Draw a line. Make a mark for zero. Pick a short length for a step. Use that same length to make more marks.

#plate[#hops(range(8),special:(0,1,2,3))][Count the spaces from the mark at 0.]

Call one step a *unit*. Put 1 above the next mark, 2 above the one after, and so on. You can write the numbers below the line instead. Keep each number beside its own mark.

#worked[Check the path][
  Cut or fold a paper strip the length of one step. Lay it between 0 and 1. Slide it to the gap from 4 to 5. It should fit exactly.

  A longer hop on this line stands for a bigger change in number.
]

#pagebreak(weak:true)
== Marks or spaces?

#plate[#hops(range(7),jumps:((0,1),(1,2),(2,3)),special:(3,))][Tap the first mark before the frog moves.]

From 0 to 3 the frog touches four marks. It makes only three hops. The first touch was its starting place. We count changes of place to find how far it went.

#practice[
+ Put your finger on 2. How many one-unit hops to the right reach 5? How many marks do you touch with the starting mark?
+ Draw six equally spaced marks. Start the labels at 0. What is the last number if each step is one unit?
+ Mina labels one spot 3 and the next spot 4. The gap is twice as wide as the gap from 2 to 3. What needs fixing on this one-unit line?
+ What might the arrows at the ends of our line mean?
][
+ Three hops land on 3, 4, 5. You touch four marks if 2 is included.
+ Five. There are five spaces between six marks.
+ A change of one must take the same space everywhere. Move the mark at 4 so the gap matches. Move later marks to match too.
+ The line can go on. You can draw more marks beyond the part that fits on the page.
]

= Missing addresses

The path along the harbor has a number at each post. Some numbers have washed away. Here the frog hops one unit from each post to the next.

#plate[#hops((3,"",5,"","",8,9,""))][Begin at any number you know.]

#worked[Check from both sides][
  The first mark is 3. One step to the right gives 4. Check from 5. One step to the left also gives 4.

  Two blank spaces for labels come after 5. Say 6, 7. The next step lands at 8, just where the printed number says.
]

The picture begins at 3. Where would you put 0 if you had a longer page?

#pagebreak(weak:true)
== A line with no zero in sight

#plate[#hops(("",17,"",19,"","","",23))][Each equal space still means one unit.]

Put the edge of a paper strip along the line. Copy just the marks. Write in all the labels. Ask a friend to check by reading them backward.

#idea[Check a scale][Read a number, count the spaces to another known mark and check the number you land on.]

#practice[
+ What number belongs at the far left of this picture?
+ A mark has 19 just before it and a blank just after it. What is its label?
+ How many one-unit moves will take you from 17 to 23?
+ A friend writes 22 in the middle of the three blanks after 19. How can you spot the mistake without filling every blank?
][
+ Sixteen. It lies one place to the left of 17.
+ Twenty. Move one place to the right from 19.
+ Six. You land on 18, 19, 20, 21, 22 and 23.
+ From the middle blank to 23 there are two spaces. Two steps back from 23 give 21, so that middle spot cannot say 22.
]

= A bigger step

The frog has grown. Now each gap covers two units. Touch the marked landing places and count by twos.

#plate[#hops((0,2,4,6,8,10,12,14),jumps:((0,1),(1,2),(2,3)))][Three equal moves land at 6.]

#worked[Read a scale of fives][
 #align(center)[#hops((0,5,10,15,20,25,30))]
 Look between 0 and 10. There are two equal gaps. Each must be worth five. Another two gaps add ten more. The frog can travel twenty units in just four hops.
]

A step can stand for more than one unit. Always look at the numbers beside the marks before you decide its size.

#pagebreak(weak:true)
== Find the missing step size

#plate[#hops((20,"","","",60,"",""))][There are four equal gaps from 20 to 60.]

The change is forty. What four equal jumps fill forty? Try ten. The numbers go 20, 30, 40, 50, 60. The rule fits. Now follow it all the way to the right.

#practice[
+ Label the last two marks on this line.
+ Draw four marks for 0, 3, 6 and 9. How many jumps of three reach 9?
+ A line has five equal gaps between 0 and 10. What is each gap worth?
+ On the scale of fives, where is 7? Does it have its own printed mark?
][
+ Seventy and eighty. Each step adds ten.
+ Three jumps. You start at 0 and land on 3, 6 and 9.
+ Two. Say 2, 4, 6, 8, 10. Five gaps of two fill ten units.
+ It falls between 5 and 10. It is two units beyond 5. A number can have a place even without a printed mark.
]

= Add with a journey

The frog begins at 4. It makes three hops of one to the right. Where does it land?

#plate[#hops(range(10),jumps:((4,5),(5,6),(6,7)),special:(4,7))][The words for the new places are five, six, seven.]

The first number tells the starting place. Adding three moves us to the right by three units. The landing place is the answer to $4 + 3$.

#worked[One long hop][
 #align(center)[#hops(range(10),jumps:((4,7),),special:(4,7))]
 A single hop of three crosses the same three gaps. You can draw one curved arrow instead of three little ones. Both end on 7.
]

#pagebreak(weak:true)
== Stop at ten

#plate[#hops(range(6,16),jumps:((2,4),(4,7)),special:(2,4,7))][The frog starts at 8 and adds 5.]

Ten is a useful place to stop. Two of the five steps take us to 10. We still have three steps to use. Ten and three make thirteen. So $8+5=13$.

#practice[
+ Show $3+4$ with a long hop. How does it compare with the hop for $4+3$?
+ Start on 9. Add 4 by stopping at 10. What are the two hop lengths?
+ Show $7+0$ on a line. Where do you draw the landing dot?
+ A frog starts on 6 and finishes on 11. It only moves right. How far does it go? Give two ways it could hop that far.
][
+ Start on 3 and finish on 7. Both journeys land on 7, but the one from 3 is a unit longer.
+ Hop one to 10, then three to 13. The two lengths add to four.
+ On 7. Adding zero means the frog stays at its starting dot.
+ Five units. It could go five steps of one. It could also jump four to reach 10 and one to reach 11.
]

= Two ways to subtract

Think of nine steps of a path. Wind blows the frog back four steps. Start on 9 and count back four.

#plate[#hops(range(11),jumps:((9,5),),special:(9,5))][The arrow points left.]

The frog lands on 5. We have taken four away from nine. Write $9-4=5$.

#worked[Find a gap instead][
 #align(center)[#hops(range(11),jumps:((4,9),),special:(4,9))]
 How far apart are 4 and 9? Count up from 4 to 9. Five steps. This also gives $9-4=5$.

 In the first picture 4 is a distance. In the second picture 4 is a place.
]

#pagebreak(weak:true)
== Choose a short route

Look at $32-29$. You could start on 32 and take away twenty-nine. Is there a shorter count?

#plate[#hops(range(27,35),jumps:((2,3),(3,5)),special:(2,3,5))][One unit to 30 and two more to 32]

The difference is three. Check by adding back. Does $29+3$ take you to 32?

#practice[
+ From 8 take three steps left. Which number did you find?
+ Show the gap from 3 to 8. How does the result link to the first question?
+ Choose a quick way to find $51-48$. Explain your stops.
+ A frog moves left six units and lands on 5. Where did it begin? Why would counting left from 5 give the wrong answer?
][
+ Five. The steps go to 7, 6 and 5.
+ Five units. The distance from 3 to 8 is also the answer to $8-3$.
+ From 48 to 50 is two units. One more reaches 51. The difference is three.
+ Start at 11. Undo the leftward move by counting six to the right from 5. Another leftward move would take you even farther from the starting place.
]

= Across the start

Call the gate at the harbor 0. Steps inland go to the right on our drawing. Steps out onto the pier go to the left. How do we tell which side someone is on?

#plate[#hops(range(-4,5),jumps:((4,1),),special:(4,1))][Three steps onto the pier from the gate]

We write $-3$ for the place three steps to the left of 0. Say “negative three.” The short line tells which side of zero to look on.

#worked[A second three][
  Walk three steps to the right of the gate instead. The label is 3. Both places are three steps from the gate, but the gate lies between them.
]

Two labels at the same distance from zero on different sides are *opposites*. Point to two other pairs.

#pagebreak(weak:true)
== Farther left, smaller number

#plate[#hops(range(-5,4),special:(1,4))][Find negative four and negative one.]

Think of steps on a path, all the way from left to right. You reach $-4$ before $-1$. That makes $-4$ the smaller number. The minus sign matters.

#idea[Direction and distance][A place can have a negative label. The length of your walk is never negative.]

#practice[
+ What is the opposite of 2? What is its distance from 0?
+ Which is greater, $-2$ or $-5$? How can you tell?
+ Start at $-3$. Walk four units to the right. Which mark do you reach?
+ Mina is on $-2$. Bo is on 2. They each walk one step toward the gate. How many steps apart are they now?
][
+ Negative two, two units from zero. The same length lies on the other side of the gate.
+ Negative two is greater. It lies to the right of negative five.
+ You pass $-2$, $-1$ and 0, then land on 1.
+ Mina reaches $-1$ and Bo reaches 1. There are two spaces between them, one on either side of 0.
]

= Halfway home

Fold a strip of paper so its two ends meet. Open it. Label the left end 0 and the right end 1. The fold is halfway.

#plate[#hops((0,"½",1),special:(1,),w:84%)][Two equal steps fill one whole unit.]

A *half* is one of two equal parts. Write $1/2$. Here the bottom number tells how many equal spaces make the unit. The top number tells how many of those spaces we have moved from zero.

#worked[Keep going][
 #align(center)[#hops((0,"½",1,"1½",2),special:(3,))]
 One step of a half after 1 is one and a half. It takes three half steps from zero. Both names, $1 1/2$ and $3/2$, point to that mark.
]

#pagebreak(weak:true)
== Smaller hops again

Fold the strip in half. With it still folded, bring the two ends together again. Open the strip. Check for four equal spaces.

#plate[#hops((0,"¼","½","¾",1),special:(2,))][Each small space is one quarter of a unit.]

The middle mark is two quarter steps from zero. It was also the halfway mark on the first strip. That is why $2/4=1/2$.

#practice[
+ Count quarter steps from 0 to 1. How many steps? How many marks including the ends?
+ Point to the mark one quarter below 1. What fraction names it?
+ Find halfway between 2 and 3. How many half steps from 0 will reach it?
+ Someone draws a very small space and then a big space from 0 to 1. Is their middle tick a half? Check with a fold.
][
+ Four steps and five marks. Each step crosses a space between marks.
+ Three quarters, written $3/4$. It is three of the four equal steps from zero.
+ Two and a half. Four half steps reach 2. One more reaches the midpoint, so there are five in all.
+ No. Equal parts are essential. The crease made by matching the ends sits halfway, and the uneven mark misses it.
]

= A close-up of one step

Pick out the gap between 2 and 3. Imagine looking through a magnifying glass. You can make that gap fill an entire page without changing the numbers at its ends.

#plate[#hops((0,1,2,3,4,5),special:(2,3))][Choose the step to enlarge.]

#plate[#hops((2,"","","","","","","","","",3),special:(3,))][Ten equal steps from 2 to 3. Find step three.]

Each new space is a *tenth* of one unit. A dot lets us write the number of whole units and the number of tenths. At the red spot we have two whole units and three tenths. Write *2.3*.

#pagebreak(weak:true)
== Two names at one mark

#plate[#hops((2,"2.1","2.2","2.3","2.4","2.5","2.6","2.7","2.8","2.9",3),special:(5,))][Find the fifth step.]

#worked[Place two and a half][
  There are ten equal spaces. Five spaces take up half of them. The name 2.5 and the name $2 1/2$ belong at the same spot.
]

Read the labels backward. What do you say just before three when you count forward in tenths?

#practice[
+ How many tenths after 2 take you to 2.7?
+ Which number is one tenth to the left of 2.5?
+ A frog goes from 2.8 to 3. How long is its hop?
+ Make a close-up of the gap from 6 to 7. Put 6.1, 6.5 and 6.9 on it. Which two are the same distance from 6.5?
][
+ Seven. Start at 2 and take seven of the ten equal steps.
+ The mark at 2.4. Moving one step to the left takes one tenth away.
+ Two tenths. It crosses the spaces to 2.9 and then 3.
+ Both 6.1 and 6.9 are four tenths from 6.5. The first is to the left and the other is to the right.
]

= Which stop is nearer?

A path has big signs at 30 and 40. A traveler calls from post 37. Which big sign should a friend use as a meeting place for the shorter walk?

#plate[#hops(range(30,41),special:(0,7,10))][Count the spaces to each end.]

There are seven spaces to 30 and three spaces to 40. The nearer sign is 40. We call 40 the *nearest ten* to 37.

#worked[Make a quick estimate][
  A crate holds 37 apples. “About forty apples” is a quick description. If we need one sticker for every apple, we still use the exact number, 37.
]

Try the same walk from post 32. How did your choice of meeting place change?

#pagebreak(weak:true)
== A tie in the middle

#plate[#hops(range(30,41),special:(5,))][Post 35 is five steps from each end.]

For a walk, either end will do. To round whole numbers to the nearest ten, we need a rule for ties. In this book when the distances match, choose the larger ten. We round 35 to 40.

#practice[
+ Which ten is nearer to 34? Check both distances.
+ Round 58 to the nearest ten. Which two tens did you compare?
+ Round 65 with our tie rule. What would a different tie rule be free to choose?
+ Bo has 26 seats and rounds the count to 30. Can he promise 30 guests a seat? How many are missing?
][
+ Thirty. It is four away. Forty is six away.
+ Sixty. From 58 to 60 is two spaces. From 50 to 58 is eight.
+ Seventy by our rule. Sixty is just as close, so a rule that chooses the smaller ten would pick 60.
+ No. He has four fewer seats than 30. Rounding helps estimate but does not change the seats he has.
]

= The frog’s logbook

A frog makes a journey along a straight path. Its logbook shows where it stopped. Some marks are missing. Each space on the map stands for one meter.

#plate[#hops((-4,"","",-1,0,"",2,"","","",6),special:(2,6,10))][The red dots are its three stops, from left to right.]

The first stop is two meters to the left of zero. The next is two meters to the right. The last is at 6. Say the three labels out loud.

#worked[Write a route][
  Start at $-2$. Hop four meters right to 2. Hop another four meters right to 6. The route is eight meters long.

  Does “the frog landed at 6” tell us it traveled six meters? Check where it began.
]

#pagebreak(weak:true)
== Same finish, different walk

A second frog starts at zero, goes right to 8 and turns back to 6. Point to the turn. Count every meter, including any part of the path it covers twice.

#plate[#hops(range(9),jumps:((0,8),(8,9,6)),special:(0,8,6))][On the return hop, take your finger back two spaces.]

#practice[
+ Fill every missing label on the first map, reading from left to right.
+ Compare the distances the two frogs traveled. Did the one that began farther left travel farther?
+ A third frog begins at 4 and lands exactly halfway between 4 and 5. Show that place on a close-up and name it two ways.
+ Invent two new trips ending at 6. Can they start on the same spot and have different lengths? Draw the stops and add up the distances.
][
+ The gaps need $-3$, $-2$, 1, 3, 4 and 5. The whole list steps up by one meter at a time.
+ The first traveled eight meters. The second traveled eight and then two more, or ten. Its trip was longer because it turned back.
+ Mark five tenths after 4. Write 4.5 or four and a half. Each end is half a meter away.
+ For example, start at 2 both times. Go straight to 6 for four meters. Or go from 2 to 1 and then to 6 for one plus five, which is six meters. The stops reveal the turn.
]
