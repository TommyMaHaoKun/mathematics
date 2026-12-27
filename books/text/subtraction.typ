#import "../press.typ": *
#show: course.with("subtraction", 6, 9, [When kites leave the wall, which circles tell you how many are left?])
#start[You can count to 20, count back from 10 and put two small groups together to find their sum.][You will find what is left, measure a gap, work out a hidden start and use subtraction to run a kite stall.]

#let blank = box(rect(width:15pt,height:15pt,radius:2pt,stroke:1pt+rust))
#let dot(crossed:false,ring:false) = {
  if crossed {
    image(bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 30 30'><circle cx='15' cy='15' r='11' fill='#edf5f3' stroke='#486069' stroke-width='2'/><path d='M2 2L28 28M2 28L28 2' stroke='#a24423' stroke-width='3.5'/></svg>"),format:"svg",width:20pt,height:20pt,alt:"A crossed-out counter.")
  } else {
    box(width:20pt,height:20pt,align(center+horizon,
      circle(radius:8.3pt,fill:if ring{white}else{accent},stroke:if ring{2pt+rust}else{.6pt+ink})))
  }
}
#let dots(n,off:0,ring:false) = grid(
  columns:n, column-gutter:3pt,align:center+horizon,
  ..range(n).map(i => dot(crossed: i >= n - off,ring:ring)))
#let cells(n,off:0) = table(columns:5,inset:3pt,align:center+horizon,stroke:.8pt+muted,
  ..range(10).map(i=> if i < n { dot(crossed:i >= n - off) } else {box(height:20pt,width:20pt)}))
#let track(start,n,hops,back:true) = {
  let body = ""
  for i in range(n+1) {
    let x = str(i*56+28)
    let steps = if back { n - i } else { i }
    let col = if steps == 0 {"#176960"} else if steps <= hops {"#a34524"} else {"#ffffff"}
    body += "<circle cx='" + x + "' cy='55' r='6' fill='" + col + "' stroke='#153941' stroke-width='2.5'/><text font-size='29' fill='#153941' text-anchor='middle' x='" + x + "' y='94'>" + str(start+i) + "</text>"
    if steps < hops {
      let dir = if back {"-1"} else {"1"}
      body += "<g transform='translate(" + x + " 43) scale(" + dir + " 1)'><path d='M0 0Q28 -62 53 -4' fill='none' stroke='#a34524' stroke-width='3.5'/><path d='M42 -7L55 1L55 -15' fill='#a34524'/></g>"
    }
  }
  let axis = "<path d='M28 55h" + str(n*56) + "' stroke='#153941' stroke-width='2.6'/>"
  image(bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 "+str(56*(n+1))+" 102'>"+axis+body+"</svg>"),format:"svg",width:(n+1)*35pt,alt:"A number line from "+str(start)+" to "+str(start+n)+". Start at "+str(if back{start+n}else{start})+" and take "+str(hops)+(if back{" steps left."}else{" steps right."}))
}
#let bar(a,b,whole,left,right) = {
  let w=304pt/(a+b)
  table(columns:(a*w,b*w),inset:6pt,stroke:1pt+accent,
    table.cell(colspan:2,fill:wash,whole),left,table.cell(fill:rgb("#faebdb"),right))
}
#let ten = table(columns:10,stroke:.8pt+accent,fill:wash,inset:0pt,..range(10).map(i=>box(width:8pt,height:8pt)))
#let strips(t) = grid(columns:1,row-gutter:3pt,..range(t).map(i=>ten))
#let ones(n) = grid(columns:5,gutter:3pt,..range(n).map(i =>
  rect(width:8pt,height:8pt,fill:rgb("#ffe3bf"),stroke:1pt+rust)))
#let sub(a,b,s,notes:()) = {
  let k=a.len()
  let row(q)=range(k).map(i=>if i < k - q.len(){[]}else{q.at(i+q.len() - k)})
  let old=range(k).map(i=> if notes.len()>0 and notes.at(i)!=""{strike(stroke:1.3pt+rust,a.at(i))}else{a.at(i)})
  table(columns:(30pt,)*(k+1),inset:(x:1pt,y:2.6pt),align:center+horizon,stroke:none,
    fill:(x,y)=>if x>0 and calc.even(k - x){wash},
    ..(if notes.len()>0 { ([],)+notes.map(s=>text(size:.8em,fill:rust,s)) } else { () }),
    [],..old, [$-$],..row(b),table.hline(stroke:1pt+ink),[],..row(s))
}

= The first flight

A kite shop hangs its kites on a wall. How many kites can you see? Trace a path from one to the next, counting each one once.

#plate[
  #image("../art/subtraction-kites.svg",width:100%,alt:"A wall with five kites on the left and three on the right.")
][You can count five on the left and three on the right.]

The wind picks up. Three children each take a kite from the right side of the wall. Cover that side with your hand. What is left?

== Show what happened

Draw eight circles, one for each kite on the wall at first. Cross out the three circles at the right.

#plate[
  #dots(8,off:3)
][Each cross means one kite has left the wall.]

#worked[Count the ones still there][
  Point only to the circles with no cross. Say “one, two, three, four, five.” Five kites are left on the wall.
  $ 8 - 3 = 5 $
  Read this as “eight minus three equals five.”
]

When you *subtract*, you can start with a whole group and take away one part. The minus sign $-$ tells you to subtract. The equals sign $=$ says the amounts on both sides have the same value.

== Try a different three

#plate[
  #grid(columns:8,column-gutter:3pt,
    ..range(8).map(i=>dot(crossed:i in (0,3,5))))
][These three children chose kites from different places.]

Cover the crossed circles with bits of paper. Count the other circles. You still see five. It matters how many kites leave. It makes no difference which three the children choose.

#idea[Put them back to check][
  Put the three kites back with the five. Now we see #box[$5 + 3 = 8$] kites. That is our starting number.
]

#pagebreak()
== Tell a story with counters

Put seven counters on paper. Pretend they are kites. Slide two off the paper. Leave them where you can see them.

#plate[
  #grid(columns: 2,column-gutter:16pt,align:center+horizon,
    rect(inset:9pt,fill:wash,stroke:1pt+accent,dots(5)), dots(2,ring:true))
][Five on the paper. Two away. Seven to start.]

Which number comes first when you write the subtraction? Use all seven counters for the start. Then show how many went away. Your story says $7 - 2 = 5$.

#practice[
+ Draw six stars. Cross out two. Write the subtraction.
+ There are nine beads on a plate. You take five for a bracelet. How many beads stay on the plate?
+ A friend draws seven circles and crosses out four. She says the answer is four. Show her which circles to count.
+ Make up a story for $5 - 1 = 4$. Use addition to put the story back together.
][
+ Four stars have no cross. You began with six and took away two, so $6 - 2 = 4$.
+ Put aside five of the nine beads. The other four stay on the plate. Check $4 + 5 = 9$.
+ The four crossed circles show what went away. Count the other three to get $7 - 4 = 3$. Three and four make seven.
+ Five hats hang on pegs. One child takes a hat. Four hats stay on their pegs. Hang the hat back up and $4 + 1 = 5$ hats are there again.
]

= Walk back

Draw a row of stepping stones. Mark them 0, 1, 2 and so on up to 9. Put a small toy on 9. Slide it back one stone. It lands on 8.

#plate[
  #track(0,9,1)
][Start on the right. Each hop to the left takes away one.]

== Say a number for each hop

You have nine cards. Give four to a friend. Put your toy back on 9 and make a hop for each card you give away.

#plate[
  #track(0,9,4)
][Trace the four arches. The first landing is 8.]

#worked[Count back four][
  Say “eight, seven, six, five.” Four cards are gone when you say “five.” You have five cards left.
  $ 9 - 4 = 5 $
]

Milo says “nine, eight, seven, six” and stops. Point to the arches he has used. The toy was on 9 before it moved. Milo has taken just three hops.

== Staying still or going all the way

Seven birds perch on a fence. None fly away. Where will you land after zero hops?

#plate[
  #track(0,7,0)
][Stay on 7. Seven minus zero is seven.]

Now let all seven birds fly away. Count back one for each bird.

#plate[
  #track(0,7,7)
][Start on 7 and stop at 0. Seven minus seven is zero.]

#idea[Two different ways to see zero][
  In $7 - 0 = 7$, zero tells how many leave. In $7 - 7 = 0$, zero tells how many stay.
]

== Does the order matter?

Put five blocks on the table. You can take away two, leaving three. Now put just two on the table. You cannot take five blocks from this pile. Switching the numbers changes the job.

In this book we start with enough to take away the whole amount. Zero is the smallest number on our path.

== Back through ten

The next path starts you on 13. Try taking five hops back. Touch the landing places in turn.

#plate[
  #track(6,7,5)
][Say “twelve, eleven, ten,” then “nine, eight.”]

If you get stuck at 10, picture the stones leading up to it. The next one back is 9. Five hops back from 13 take you to 8.

#practice[
+ Begin on 8. Count back three. Say the landing numbers.
+ What is $6 - 0$? What is $6 - 6$? Tell what the toy does each time.
+ Draw a path that shows $10 - 4$. How many stones do you touch if you count the start as well?
+ A train has 12 cars. Two are taken off, then one more is taken off. Count back from 12. How many remain?
+ Which job can you do with a pile of shells, $8 - 3$ or $3 - 8$? Explain.
][
+ Land on 7, 6 and 5. Three hops back give $8 - 3 = 5$.
+ For $6 - 0$ stay on 6. For $6 - 6$ hop back six times, landing on 5, 4, 3, 2, 1 and 0.
+ Touch 10 to start. The four hops land on 9, 8, 7 and 6. You touch five stones, including the start. The answer is six.
+ Count 11, 10 for the first two cars, then 9 for the last. Nine cars remain. The three removed and nine left make twelve.
+ Begin with eight and remove three to get five shells. A pile of three has too few shells to remove eight.
]

= How much longer?

Sam makes a kite tail with eight bows. Rae makes one with five bows. Sam asks “How many more bows are on my tail?”

No one takes a bow off either tail. We can still use subtraction. Lay the two tails side by side. Match the bows, one for one.

#plate[
  #image("../art/subtraction-tails.svg",width:94%,alt:"Two kite tails, one with eight bows and one with five. Matching lines join the first five pairs.")
][The first five bows on each tail have partners. Follow the dotted lines to see the pairs.]

== Find the part that sticks out

#worked[Unmatched bows][
  Sam has five bows to match Rae's five. Three more have no partners. Write $8 - 5 = 3$. Sam has three more bows than Rae. Rae has three fewer than Sam.
]

The answer to a subtraction is the *difference*. A difference can tell how much longer one row is than another.

== Are the starting ends even?

Put seven blocks in one row and four blocks in another. Use blocks of the same size. Leave no gaps. Slide the short row along by two spaces.

#let striprow(a,b,shift:0) = grid(
  columns:(25pt,)*a, rows:(25pt,25pt),row-gutter:4pt,
  ..range(a).map(i=>rect(width:25pt,height:25pt,stroke:.9pt+accent,fill:wash)),
  ..range(a).map(i=>if i >= shift and i < shift+b {
    rect(width:25pt,height:25pt,stroke:.9pt+rust,fill:rgb("#fae1c8"))
  }else{[]}))
#plate[
  #striprow(7,4,shift:2)
][Only one block sticks out on the right. Look at the other end too.]

#plate[
  #striprow(7,4)
][Line up the left ends. All three extra blocks are easy to see.]

The first way leaves two extra blocks at one end and one at the other. When the starts line up, all three are together at the end. The difference is $7 - 4 = 3$ either way.

== How far apart?

A path can also show a difference. Put a stone on 5 and a leaf on 8. The gap is the number of hops from one to the other.

#plate[
  #track(5,3,3,back:false)
][The path has four marks. It takes three hops to go from 5 to 8.]

#worked[Check in the other direction][
  Go from 8 back to 5. Say “seven, six, five.” That also takes three hops. Now add from the smaller end. $5 + 3 = 8$.
]

#practice[
+ Draw nine squares above six circles. Match them. How many squares have no partner?
+ Tess strings four flags. Ali strings ten. How many fewer does Tess have? How many more does Ali have?
+ A red ribbon is seven blocks long and a blue ribbon is seven blocks long. Find the difference.
+ A path goes from stone 6 to stone 11. Bo counts both ends and gets six. Use hops to find the distance.
+ A row of five blocks sits under a longer row. The top row sticks out one block on the left and two on the right. How long is the top row?
][
+ Match six of the squares with the six circles. The other three squares have no partner. This gives $9 - 6 = 3$.
+ Four flags match on each string and six flags are left on Ali's. Tess has six fewer. Ali has six more. Both questions ask for the same gap, $10 - 4 = 6$.
+ All seven blocks match. There are no extra blocks on either end, so $7 - 7 = 0$.
+ Start at 6. Land on 7, 8, 9, 10 and 11. Five hops give the distance. Bo counted the starting stone too.
+ The top row has five blocks that line up with the short row and $1 + 2 = 3$ that stick out. Its length is $5 + 3 = 8$ blocks.
]

= The cup with a secret

Find ten buttons and a cup that hides what is under it. Lay the ten buttons in a line. Close your eyes and ask someone to hide a few under the cup. You can play alone too. Slide some under the cup without counting them.

#plate[
  #image("../art/subtraction-cup.svg",width:84%,alt:"An upside-down cup with six buttons visible outside it.")
][Six buttons are in sight. How many of the ten are under the cup?]

== The whole stays the same

#worked[Two ways to find the secret][
  Begin with ten. Set aside the six you see. Count back six from ten to find four hidden buttons.
  $ 10 - 6 = 4 $
  Or start at six. Count “seven, eight, nine, ten.” You need four more to make ten.
  $ 6 + 4 = 10 $
]

Lift the cup to check. There should still be ten buttons in all. If you hid all ten, you would see none. Then $10 - 0 = 10$ would tell you how many were hidden.

== A family of facts

#plate[
  #bar(6,4,[10 buttons],[6 in sight],[4 hidden])
][Cover a part with your hand. You can find it from the other part and the whole.]

Put the two parts together in either order. Then start at the whole and take away one part at a time.

#plate[
  #table(columns:2,
    [Put together], [Take apart],
    [$6 + 4 = 10$], [$10 - 6 = 4$],
    [$4 + 6 = 10$], [$10 - 4 = 6$])
][Each fact uses the same two parts and the same whole.]

In $7 + 7 = 14$, both parts match. Swap them and the sum looks the same. Take away one seven and #box[$14 - 7 = 7$].

== What was there at the start?

A bird takes three crumbs from a plate. Six crumbs stay on the plate. The start is a secret this time.
#align(center)[$#blank - 3 = 6$]

#plate[
  #bar(6,3,[? at first],[6 still there],[3 gone])
][The question mark covers both parts.]

Six still there and three gone make nine. Check with nine counters. Take three away and six stay behind.

== Which number went away?

Nine crayons are on the table. You put some away. Now you see six. The start is nine. This time the missing number is the amount that left.
#align(center)[$9 - #blank = 6$]

Six stay and the rest are gone. From six, count to nine. Three steps give the amount you put away. The check is $9 - 3 = 6$ again.

#practice[
+ Hide some of eight buttons. If you see three, how many are hidden? Check by adding.
+ Write two additions and two subtractions for a whole of 12 with parts 5 and 7.
+ Use a double to find $16 - 8$.
+ A basket has some rolls. Five are eaten. Four stay in the basket. How many were there at first?
+ Work out the two secrets. $#blank - 4 = 7$ and $11 - #blank = 7$. Tell which box names the whole.
][
+ Five buttons are hidden. Three are in sight and five are under the cup, so $8 - 3 = 5$. Check $3 + 5 = 8$.
+ The parts make the whole as $5 + 7 = 12$ and $7 + 5 = 12$. Start with the whole to get $12 - 5 = 7$ and $12 - 7 = 5$.
+ Double eight is sixteen. Remove one eight from the pair. The other eight stays, so $16 - 8 = 8$.
+ The rolls eaten and the rolls left make the starting basket. Add $5 + 4 = 9$ rolls. Check that nine rolls with five eaten leave four.
+ The first box names the whole. Four gone and seven left give $4 + 7 = 11$. In the second, eleven is the whole. Seven left means $11 - 7 = 4$ went away. Both give $11 - 4 = 7$.
]

= Stop at ten

You packed 14 buns in two trays. One tray holds ten buns and is full. Four buns are in the other tray. Six friends each take one bun. How many buns stay on the trays?

#plate[
  #grid(columns:2,column-gutter:12pt,cells(10),cells(4))
][It will take just four buns to empty the small group.]

== Take six in two steps

Begin with the tray that has fewer buns. Four friends each take one. The full tray of ten is still there.

#plate[
  #grid(columns:2,column-gutter:12pt,cells(10),cells(4,off:4))
][Four friends have taken buns. How many friends still need a bun?]

Six is four and two. Two friends still need buns. Take two from the full tray.

#plate[
  #grid(columns:2,column-gutter:12pt,cells(10,off:2),cells(4,off:4))
][Take two of the ten buns. Eight stay on the tray.]

#worked[Keep track of all six][
  Take away four to reach ten. Then take away the other two.
  $ 14 - 4 = 10 quad 10 - 2 = 8 $
  We took $4 + 2 = 6$ buns. So $14 - 6 = 8$.
]

Kim takes four to reach ten and then takes six more. She has taken ten buns in all. When you split what you take, check the pieces add up to the number you meant to take.

== Try it on a path

Sixteen children start a game. Nine finish their turns and sit down. How many are still playing?

#plate[
  #grid(columns:5,column-gutter:11pt,row-gutter:5pt,align:center+horizon,
    [7],[$arrow.l$],[10],[$arrow.l$],[16],
    [], [$-3$], [], [$-6$], [])
][Read from the right. The first jump takes away six. The next jump takes away three.]

From 16, take away six to get 10. Nine is six and three, so take three more. You land at 7. Check your answer by adding $7 + 9 = 16$.

== Or take ten first

Try $17 - 12$. How could you split the twelve? Twelve is a ten and two ones. Remove the full ten first, then two ones.

#plate[
  #grid(columns:2,column-gutter:12pt,cells(10,off:10),cells(7,off:2))
][Ten crosses on the left and two on the right. Five counters remain.]

#worked[Decide whether to cross ten][
  For $17 - 4$, the seven loose ones are enough. You can take four from seven and leave the full ten alone. Ten and three give 13.

  For $17 - 9$, use all seven loose ones. Then take two more from ten to get 8.
]

#practice[
+ Start at 13. How many do you take away to get to ten? Use that to find $13 - 5$.
+ Draw frames to show $12 - 8$. Say how you split eight.
+ Find $18 - 13$ by taking a full ten first.
+ Which of $15 - 4$, $15 - 5$ and $15 - 6$ ends below ten? Find all three.
+ A tray holds 16 buns. Friends take nine. One bun falls on the floor and is put aside. How many good buns are left on the tray? Check where all 16 went.
][
+ Take three from thirteen to reach ten. Five is three and two. Take the two still needed from ten to get eight.
+ Draw ten counters and two extra. Cross out the two extra, then six of the ten. That takes $2 + 6 = 8$. Four counters stay.
  #align(center)[#grid(columns:2,column-gutter:9pt,cells(10,off:6),cells(2,off:2))]
+ Thirteen is ten and three. Take ten from eighteen to leave eight, then three from eight to leave five. Check $5 + 13 = 18$.
+ The five loose ones can cover four or five. This gives $15 - 4 = 11$ and $15 - 5 = 10$. Taking six needs one from the ten as well. Only $15 - 6 = 9$ ends below ten.
+ First take six and then three to give away nine buns. That leaves seven. Put one aside to leave six good buns. The six good buns, one set aside and nine taken make $6 + 1 + 9 = 16$.
]

= Strips and squares

A strip of tickets holds ten tickets. Five strips and seven loose tickets make how many tickets? Count ten, twenty, thirty, forty, fifty. Count on seven to get 57.

#plate[
  #table(columns:2, [Tens],[Ones], strips(5),ones(7),[5],[7])
][In 57, the 5 is worth fifty. The 7 is worth seven.]

== A strip at a time

Keep counting strips. Six strips make 60, seven make 70, eight make 80, and nine make 90.

Back at 57, give away one full strip. Only the number of tens changes. The seven loose tickets stay where they are.
$ 57 - 10 = 47 $

Give away one more strip. Now three strips remain, so you have 37 tickets. This is $57 - 20 = 37$.

What if you start with 57 and give away just two loose tickets? The strips stay. You still have fifty and five loose ones, or 55.

== Remove both kinds

A teacher needs 24 of the 57 tickets. She takes two whole strips and four loose tickets.

#plate[
  #table(columns:3, [], [Tens], [Ones],
    [Start],strips(5),ones(7),
    [Give],strips(2),ones(4),
    [Left],strips(3),ones(3))
][Read down the tens first, then the ones. Can you see the 33 tickets left?]

#worked[Two parts of the same job][
  Take 20 from 57 to get 37. Take four from the seven loose tickets. Three loose ones are left, with the three strips.
  $ 57 - 24 = 33 $
]

#pagebreak()
== Write a column for each place

Write ones under ones and tens under tens. A row goes across the paper. A column goes down. The line under the numbers separates them from your answer.

#plate[
  #grid(columns:2,column-gutter:44pt,row-gutter:6pt,align:center,
    sub("57","24","33"),sub("57","4","53"),
    [Take 24], [Take 4])
][Put the 4 under the 7 both times. Look at what happens to the tens.]

In columns we start on the right. Take four ones from seven ones to leave three ones. Take two tens from five tens to leave three tens. Check $33 + 24 = 57$.

When you subtract just four, think of four as zero tens and four ones. All five tens remain. You get $57 - 4 = 53$.

#practice[
+ Draw 43 as strips and loose tickets. What stays if you give away two strips?
+ Find $68 - 3$ and $68 - 30$. Explain how you used the 3 in each one.
+ Take 32 tickets from 79. Show it in columns and check by adding.
+ Find $86 - 46$. Explain why the zero is needed.
+ A box holds 98 tickets. One class takes 21 and another takes 36. How many are left? Try taking out all their tickets in one step as a check.
][
+ Draw four strips and three loose tickets. Remove two strips. The two strips left and three loose tickets make 23.
+ In $68 - 3$, take three ones from eight to get 65. In $68 - 30$, take three tens from six tens to get 38. The digit 3 tells you how many ones or how many tens to remove.
+ Align 2 under 9 and 3 under 7. Nine ones less two gives seven. Seven tens less three gives four. Check $47 + 32 = 79$.
  #align(center)[#sub("79","32","47")]
+ Six ones less six ones gives zero ones. Eight tens less four gives four tens. Write 40. Just writing 4 would mean four single tickets.
+ Take 21 from 98 to leave 77. Take 36 from 77 to leave 41. Together the classes take $21 + 36 = 57$. In one step, $98 - 57 = 41$ tickets.
]

= Open a strip

There are 42 tickets left in the shop. A team wants 16 tickets. What can we do when there are only two loose tickets?

#plate[
  #grid(columns:3,column-gutter:15pt,row-gutter:10pt,align:left+horizon,
    [Before], strips(4),ones(2),
    [After],strips(3),ones(12))
][Tear one full strip into ten single tickets. Count the strips and singles again.]

== Two ways to make 42

There are four tens and two ones to start. Open a strip. You have three tens and twelve ones. Count to check.
$ 40 + 2 = 42 quad 30 + 12 = 42 $

This change is called *regrouping*. You have just as many tickets as before. The strip you opened is now part of the loose pile.

#worked[Give the team its tickets][
  From the twelve loose tickets, give the team six. Six loose tickets remain.

  From the three whole strips, give the team one. Two strips remain. So $42 - 16 = 26$ tickets are left.
]

== Record the trade

Write 42 above 16. Cross out the 4 in the tens place and write 3 above it. Cross out the 2 in the ones place and write 12 above it. These changes belong together.

#plate[
  #grid(columns:3,column-gutter:19pt,row-gutter:6pt,align:center+horizon,
    sub("42","16","  "),
    sub("42","16","  ",notes:("3","12")),
    sub("42","16","26",notes:("3","12")),
    [Start],[Regroup],[Subtract])
][Read the top marks as three tens and twelve ones.]

#idea[Treat the places as a pair][
  A ten turned into ten ones. If you wrote twelve ones but kept four tens, you would have 52 tickets. That is ten too many.
]

Check by adding the 16 you gave away to the 26 you kept. Six and six make twelve. Regroup ten of those ones as a strip again. You have four strips and two ones, or 42.

#pagebreak()
== When the bottom digit is larger

Zoe tries $53 - 28$. She says “Eight take away three is five. Five take away two is three. My answer is 35.”

#plate[
  #sub("53","28","25",notes:("4","13"))
][Start with the top number. Change five tens and three ones to four tens and thirteen ones.]

Zoe switched the order in just one column. The task calls for giving away eight ones. Use thirteen ones to do that. Five ones remain. Four tens less two tens gives two tens. That makes 25. Check $25 + 28 = 53$.

#practice[
+ Write 34 as two tens and some ones. How many ones?
+ Find $34 - 7$. Draw the groups before and after you open a strip.
+ Solve $71 - 46$ in columns. Check with addition.
+ A box has 60 tickets. Give away 24. How do you get four loose tickets when you start with none?
+ Oli writes $82 - 37 = 55$. Work out the right difference. Which trade could Oli have missed?
][
+ Exchange one of the three tens for ten ones. Ten ones and four ones make fourteen ones. Two tens and fourteen ones make 34.
+ Draw three strips and four tickets. Change to two strips and fourteen tickets. Take seven from fourteen. Seven ones and two tens make 27.
  #align(center)[#grid(columns:3,column-gutter:15pt,row-gutter:10pt,align:left+horizon,
    [Before], strips(3),ones(4),
    [After opening],strips(2),ones(14))]
+ Change seven tens and one one to six tens and eleven ones. Eleven less six gives five ones. Six tens less four tens gives two tens. The answer is 25. Check $25 + 46 = 71$.
+ Open one of the six strips. Five strips and ten singles remain. Remove four singles and two strips. Three strips and six singles make 36 tickets.
+ Eight tens and two ones become seven tens and twelve ones. Take seven ones and three tens to leave four tens and five ones, or 45. Keeping eight tens after making twelve ones would give 55.
]

= A zero in the middle

A big ticket book has ten strips. Each strip has ten tickets. Count by tens to see why a book holds 100 tickets.

#let sheet = table(columns:10,inset:0pt,stroke:.6pt+accent,fill:wash,
  ..range(100).map(i=>box(width:8pt,height:8pt)))
#plate[
  #grid(columns:3,align:center+horizon,column-gutter:19pt,
    sheet,[$arrow.r$],strips(10))
][One hundred can become ten tens. Each ten can become ten ones.]

== Three places

In 253, the 2 is in the hundreds place. It stands for two books. The 5 stands for five full strips and the 3 stands for three single tickets.

#worked[When just the tens need help][
  A group buys 172 of the 253 tickets. Three ones can cover two ones. That leaves one.

  We need seven strips and only have five. Open a book. Now we have one book and fifteen strips. Give away seven strips. Eight strips stay.

  Give away the last book. We have 81 tickets left, so $253 - 172 = 81$.
]

== Two trades in a row

There are 302 tickets in the box. How many full strips do we see outside the books? The zero says none. A group asks for 168 tickets. We need eight ones.

#plate[
  #table(columns:3, [Books], [Strips], [Singles],
    [3], [0], [2],
    [2], [10], [2],
    [2], [9], [12])
][The amount in each row is 302 tickets. Read one row at a time.]

Open one book to get ten strips. Now open one of those ten strips to get ten singles. We have nine full strips and twelve singles, along with the two books.

#plate[
  #grid(columns:2,column-gutter:32pt,row-gutter:7pt,align:center+horizon,
    sub("302","168","   ",notes:("2","10","")),
    sub("302","168","134",notes:("2","9","12")),
    [Open a book], [Open a strip])
][The 10 over the tens becomes 9 when you move one strip into the ones.]

#worked[Take the tickets out][
  Twelve ones less eight leaves four ones. Nine tens less six leaves three tens. Two hundreds less one leaves one hundred. The answer is 134 tickets.
]

#pagebreak()
== Check without opening a book

Jump from 168 up to 302 using tens and hundreds.

#plate[
  #grid(columns:9,column-gutter:6pt,row-gutter:6pt,align:center+horizon,
    [168],[$arrow.r$],[170],[$arrow.r$],[200],[$arrow.r$],[300],[$arrow.r$],[302],
    [],[$+2$],[],[$+30$],[],[$+100$],[],[$+2$],[])
][The four jumps add up to the distance from 168 to 302.]

Add the jumps to check. $2 + 30 + 100 + 2 = 134$.

== A hundred with nothing loose

#plate[
  #sub("100","37","63",notes:("0","9","10"))
][Line up 7 with the ones, then make two trades.]

One hundred can be nine tens and ten ones. Take away seven ones and three tens. You keep six tens and three ones. Check $63 + 37 = 100$.

#practice[
+ Fill in the gap. $205 = 100 +$ #blank tens $+ 15$.
+ Find $264 - 132$. Do you need to open a book?
+ Find $216 - 73$. Where do the tens come from?
+ A hall has 400 seats. There are 156 people sitting down, one per seat. How many seats are empty?
+ Solve $501 - 286$. Check by counting up to 501.
][
+ Open one hundred to get ten tens. Open one ten. You have one hundred, nine tens and fifteen ones. Their values are $100 + 90 + 15 = 205$.
+ Four ones cover two, six tens cover three, and two hundreds cover one. No trade is needed. The answer is one hundred, three tens and two ones, or 132.
+ Six ones less three leaves three ones. Change one hundred to ten tens. Eleven tens less seven leaves four tens. One hundred stays, giving 143.
+ Change four hundreds to three hundreds, nine tens and ten ones. Subtract six ones, five tens and one hundred, leaving two hundreds, four tens and four ones. There are 244 empty seats.
+ Change 501 into four hundreds, nine tens and eleven ones. Take away two hundreds, eight tens and six ones to leave 215. Check by going from 286 to 300 with 14, then 200 to 500, then one to 501. The jumps make $14 + 200 + 1 = 215$.
  #align(center)[#sub("501","286","215",notes:("4","9","11"))]
]

= Choose a short path

You have 82 stickers. You give away 79. You could open a ten and work in columns. But look how close the numbers are.

#plate[
  #track(79,3,3,back:false)
][From 79 to 82, the landing numbers are 80, 81 and 82.]

The answer is the gap. When the numbers are close, try counting up. Three little hops give $82 - 79 = 3$.

== Count up in larger jumps

A roll of ribbon is 93 hand spans long. You cut off 68 hand spans. How much is still on the roll?

#plate[
  #grid(columns:7,column-gutter:8pt,row-gutter:6pt,align:center+horizon,
    [68],[$arrow.r$],[70],[$arrow.r$],[90],[$arrow.r$],[93],
    [],[$+2$],[],[$+20$],[],[$+3$],[])
][Go up to the next ten. Keep adding tens as long as there is room. Finish the short gap.]

#worked[Keep the jump sizes][
  Two, twenty and three give 25 hand spans. The three jumps are not all the same size. Add their lengths to check $68 + 25 = 93$.
]

== Give a little back

For $64 - 29$, imagine taking away 30 blocks. You have 34 blocks. You took one too many, so give it back.

#plate[
  #grid(columns:5,align:center+horizon,column-gutter:10pt,row-gutter:6pt,
    [64],[$arrow.r$],[34],[$arrow.r$],[35],
    [],[$-30$],[],[$+1$],[])
][The arrows show the order of the steps. Taking 30 and returning one takes 29 in all.]

#worked[Which way to fix it?][
  After taking 30, you have 34 left. Taking one more would remove 31 in all. Instead, put one of the 30 back. Now you have taken 29.
  $ 64 - 29 = 34 + 1 = 35 $
]

== Slide both ends

Lay a pencil on a path made of squares. If it starts at mark 3 and ends at mark 8, it covers five spaces. Move the whole pencil to the right one space. Does its length change?

#let slide(s) = grid(columns:(30pt,)*10,row-gutter:4pt,align:center,
  ..range(10).map(i=>str(i)),
  ..(([],)*s),grid.cell(colspan:6,rect(width:150pt,height:10pt,radius:3pt,fill:rust,stroke:none)))
#plate[
  #grid(columns:1,row-gutter:14pt,slide(3),slide(4))
][Move the start and end by one. Now the pencil runs from 4 to 9.]

Both subtractions find the same length. #box[$8 - 3 = 5$] and #box[$9 - 4 = 5$]. You can slide a longer gap too. Move both ends of the gap from 29 to 64 up by one. Now you have the gap from 30 to 65.
$ 64 - 29 = 65 - 30 = 35 $

#idea[Keep the whole gap][
  Move both ends by the same amount in the same direction. Moving just one end would stretch the gap or make it shorter.
]

#practice[
+ Find $71 - 68$. Which direction is quick?
+ Count up from 47 to 83. Choose jumps that land on tens. What is $83 - 47$?
+ Find $93 - 39$ by taking 40 and giving something back.
+ Slide both ends to find $87 - 48$. Try to make the smaller end 50.
+ Yuri writes $62 - 19 = 61 - 20$. Use a picture or a check to see what went wrong.
+ Choose two methods for $102 - 98$. Explain why both give the same answer.
][
+ Count up through 69, 70 and 71. Three hops are enough because 68 is very close to 71. The difference is three.
+ Add three to reach 50, then 30 to reach 80, then three to reach 83. The total gap is $3 + 30 + 3 = 36$.
+ Take 40 to leave 53. You took one too many. Return one to get 54. Check $54 + 39 = 93$.
+ Slide both ends up by two. The gap from 48 to 87 is the same length as the gap from 50 to 89, so $89 - 50 = 39$.
+ Yuri moved 19 up one but 62 down one, shrinking the gap at both ends. Move 62 up too. Then $62 - 19 = 63 - 20 = 43$. Yuri's gap would be 41.
+ Count from 98 to 100 in two steps and another two to 102. Or slide both ends up two to get $104 - 100 = 4$. Counting measures the gap. Sliding keeps it the same length.
]

= Which part is missing?

Mae has 23 paper stars. She has eight more stars than Jay. Who has more? Whisper the name before you start doing sums.

#let compare(a,b,top,bottom,first,last,match) = {
  let u=249pt/(a+b)
  grid(columns:2, column-gutter:9pt, row-gutter:7pt, align:left+horizon,
    top,table(columns:(a*u,b*u),inset:5pt,stroke:1pt+accent,
      table.cell(fill:wash,first),table.cell(fill:rgb("#fae1c8"),last)),
    bottom,table(columns:(a*u,),inset:5pt,stroke:1pt+accent,table.cell(fill:wash,match)))
}
#plate[
  #compare(15,8,[Mae],[Jay],[same as Jay],[8 extra],[? stars])
][Mae has 23 in the longer row. Cover her eight extra stars to see the part that matches Jay's row.]

#worked[Find the shorter row][
  Take the extra eight away from Mae's 23. Take three to reach 20 and five more to reach 15. Jay has $23 - 8 = 15$ stars.

  Say the story back to check. Mae has eight more than Jay's fifteen. That gives $15 + 8 = 23$.
]

The word “more” tells how the amounts compare. To choose whether to add or subtract, decide whether you need the longer row, the shorter row or the gap.

== Another way to tell it

Jay has 15 stars. He has eight fewer than Mae. Find Mae's number of stars.

#plate[
  #compare(15,8,[Mae],[Jay],[15],[8 extra],[15])
][Now you know the short row and the gap. The question asks for the long row.]

The longer row needs all of Jay's fifteen stars and eight more. Add $15 + 8 = 23$. Both stories fit the same picture. The question changes which number you need to find.

== Find just the gap

Ava walks 36 steps along a path. Jo starts at the same spot and walks 29 steps in the same direction. Their steps are the same size. How many steps must Jo walk to catch up if Ava waits?

#plate[
  #compare(29,7,[Ava],[Jo],[29 steps],[?],[29 steps])
][The whole top row is 36 steps. Jo needs just the short piece at the end.]

#worked[Start with what Jo has walked][
  Count one from 29 to 30, then six more to 36. That is a gap of seven steps. To check, $29 + 7 = 36$.
]

== What if the groups change?

Mae gives Jay four of her 23 paper stars. Jay had 15. Before doing any sums, draw arrows from Mae's row to Jay's row. When one star moves, one row gets shorter and the other gets longer.

#plate[
  #table(columns:3, [Moved],[Mae],[Jay],
    [0],[23],[15],
    [1],[22],[16],
    [2],[21],[17],
    [3],[20],[18],
    [4],[19],[19])
][Each move closes the gap by two. After four moves the rows match.]

#practice[
+ Sol has 17 blocks. This is five more than Kit has. How many does Kit have?
+ Jo has 28 cards. Jo has seven fewer cards than Mai. How many does Mai have?
+ A kite string is 82 feet long. A second string is 67 feet long. How much shorter is the second one?
+ One box has 33 marbles. Another has 25. Two marbles move from the fuller box to the other. Find the new gap. How many more must move to make the boxes match?
+ Make up two different questions about 42 and 35. Give one question whose answer is seven and one whose answer is 77.
][
+ Sol has the longer row. Take away the extra five to find Kit's row. $17 - 5 = 12$ blocks. Twelve plus five makes seventeen.
+ Mai has the longer row. Start with Jo's 28 and add seven. Two take you to 30 and five more to 35. Mai has 35 cards.
+ Count up from 67. Three feet take you to 70 and twelve more to 82. The second string is $3 + 12 = 15$ feet shorter.
+ The first box goes from 33 to 31. The second goes from 25 to 27. The gap is $31 - 27 = 4$. Each move closes it by two. Move two more marbles and each box has 29.
+ One shelf has 42 books and another has 35. How many more books are on the first shelf? The gap is $42 - 35 = 7$. How many books are on both shelves together? Count both groups to get $42 + 35 = 77$.
]

= Check the change

You have 80 cents. A paper windmill costs 37 cents. You pay with all 80 cents. The shopkeeper hands you 53 cents in change. Would you stop to count again?

#plate[
  #bar(37,43,[80 cents paid],[37 spent],[? change])
][The cost and the change should fit together to make 80 cents.]

== Put a fence around the answer

The price is more than 30 cents. Spending 30 would leave you 50. Spending more must leave you less than 50. So 53 is too much change.

The price is also less than 40 cents. Spending 40 would leave you 40. Spending less leaves you more than 40.

#plate[
  #table(columns:2,[Spend],[Left from 80],
    [30],[50],[37],[?],[40],[40])
][As the price goes up, the change goes down. The answer is between 40 and 50.]

#worked[Now count exactly][
  From 37, count three to 40 and forty more to 80. Your change is $3 + 40 = 43$ cents. Check $37 + 43 = 80$.
]

== Two things in one bag

Now you have 100 cents. You choose a windmill and a sheet of stickers.

#plate[
  #table(columns:2,[Item],[Price in cents],
    [Windmill],[37],[Stickers],[26],[Ribbon],[18],[Card],[13])
][Use the prices for the things you buy. Leave the rest on the shelf.]

You can pay for each item as you go. After 37 cents you have 63 cents. After 26 more you have 37 cents. Keep track of whether a number is a *price* or the *money left*.

Try a check. Add the prices first. The windmill and stickers together cost $37 + 26 = 63$ cents. Subtract the whole cost from 100. You get the same change of 37 cents.

== What if someone gives you money?

Start with 80 cents again. You buy a ribbon for 18 cents, then get back a 10-cent coin that a friend owed you.

#plate[
  #grid(columns:5,column-gutter:10pt,row-gutter:5pt,align:center+horizon,
    [80],[$arrow.r$],[62],[$arrow.r$],[72],
    [],[$-18$],[],[$+10$],[])
][Buying takes money out of your pocket. The returned coin puts money in.]

#worked[Trace each change][
  Take 20 from 80 and put two back to spend 18. You have 62 cents. Add the returned 10 cents. Now you have 72 cents. You can check by putting the 10 cents with your starting money first. $90 - 18 = 72$.
]

#practice[
+ Pay 50 cents for a 13-cent card. Is 47 cents the right change? First use an easy price to check, then find the exact change.
+ Buy stickers and a ribbon with 70 cents. Find your change two ways.
+ You have 85 cents. Can you buy two windmills and a card? How much will you have left or need to find?
+ You buy one item from the table. You pay with 100 cents and get 74 cents back. What did you buy?
+ A friend begins with some coins, buys an 18-cent ribbon and gets 5 cents as a gift. Now she has 42 cents. Find her starting amount. Check it forward.
][
+ Even a 10-cent price leaves only 40 cents. The 13-cent card costs more, so 47 is too much. Take ten from 50, then three, to leave 37 cents.
+ The two prices add to $26 + 18 = 44$ cents. Take 44 from 70 to leave 26 cents. Or buy the stickers first to leave 44 cents, then spend 18 to leave 26 cents.
+ Two windmills cost $37 + 37 = 74$ cents. The card makes $74 + 13 = 87$ cents. You have 85, so you need two more cents.
+ Take the change out of the 100 cents paid. From 74 to 80 is six cents, and to 100 is twenty more. The cost was 26 cents, the price of the stickers.
+ Undo the gift. Before the gift she had $42 - 5 = 37$ cents. Put back the price of the ribbon to get $37 + 18 = 55$ cents. Check forward, $55 - 18 = 37$ and $37 + 5 = 42$ cents.
]

= The kite stall

It is kite day. Your stall lends kites to children. Each child takes one kite and brings it back when the flight is over. A returned kite can go out again.

#plate[
  #image("../art/subtraction-flight.svg",width:98%,alt:"Three kites hang in a striped stall. Two others fly above the grass.")
][A kite can be at the stall or out flying. Follow it both ways.]

Your team starts with 64 kites. No kites are lost or added. Keep two counts. How many are at the stall? How many are out flying? Together the counts must make 64.

== The first flights

#worked[The first 27 children][
  Start with 64 at the stall. Lend out 27. Take away 20 to get 44, then take away seven to get 37. There are 37 at the stall and 27 out flying. Check $37 + 27 = 64$.
]

== Read the stall log

A helper counts the kites. In each row, all the kites in “Come back” return to the stall before the next group takes any out.

#plate[
  #table(columns:3,[Time],[Come back],[Go out],
    [Opening], [0], [27],
    [Morning], [12], [35],
    [Noon], [29], [18],
    [Afternoon], [26], [31])
][Read down in time order. The opening row is already worked out.]

#worked[Start the morning row][
  There were 37 kites at the stall. Twelve come back, giving $37 + 12 = 49$. Now 35 go out. That leaves $49 - 35 = 14$ at the stall.

  To find how many are flying, use the whole. $64 - 14 = 50$. You can check by following the flying group. From 27 take away 12, then add 35.
]

== A second helper's notes

The second helper writes only the number of kites at the stall. One number was copied wrong. The opening and morning entries are right.

#plate[
  #table(columns:2,[After this row],[At the stall],
    [Opening],[37],[Morning],[14],[Noon],[35],[Afternoon],[20])
][Check each count against the first helper's list.]

== A last request

One more group of 24 children comes to the stall after the afternoon row. They would like to fly together. They can wait until enough kites come back. While they wait, nobody else takes a kite.

Once the last group starts, no other kites come back until all 24 children return theirs. Then everyone still flying brings a kite back too. Write a last line for the day.

== Act it out

Mark two spaces on a sheet of paper. Call one the stall and the other the field. Draw or cut out six strips of ten squares and four loose squares to make 64 kites. Start with them all at the stall.

Take turns reading one row of the log and moving the kites. You may have to open a strip or make a new one. After each turn, count both spaces. If the total has changed, go back one turn and fix it.

#practice[
+ Finish the noon row. How many kites are at the stall and how many are out? Check by adding.
+ Finish the afternoon row using your own noon count. Find and repair the mistake in the second helper's notes.
+ Look at the counts just after each of the four rows. At which of those times are the fewest kites at the stall? How many fewer than just after opening?
+ Why does adding all the numbers in “Go out” give more than 64? What does that sum count?
+ What is the smallest number of kites that must come back so the last 24 children can fly together? If just that many come back, how many kites are flying once the group starts?
+ Start with all 64 kites flying. The last group brings its 24 kites back. How many more returns are needed to close with 64? Write the closing count for both places.
][
+ Begin with the 14 at the stall. After 29 returns, $14 + 29 = 43$. Lend 18 and $43 - 18 = 25$ remain. The rest are flying, $64 - 25 = 39$. Check $25 + 39 = 64$.
+ Begin with 25, then take in 26 to get 51. Lend 31 to leave 20 at the stall and $64 - 20 = 44$ out. The noon entry should say 25 in place of 35. The afternoon entry of 20 is right.
  #align(center)[#table(columns:3,[Time],[At the stall],[Out flying],
    [Opening],[37],[27],[Morning],[14],[50],[Noon],[25],[39],[Afternoon],[20],[44])]
+ The stall counts are 37, 14, 25 and 20. The smallest is 14 after the morning row. Count six to 20 and seventeen to 37. That is $6 + 17 = 23$ fewer than after opening.
+ The sum is $27 + 35 + 18 + 31 = 62 + 49 = 111$. It counts loans. A kite that returns can be lent again, so it can be counted more than once in the 111 loans.
+ There are 20 at the stall and the group needs 24. A further $24 - 20 = 4$ returns will do. That leaves 40 already flying. The 24 new flights make 64, with none at the stall.
+ When the group brings back 24, there are $64 - 24 = 40$ still out. All forty must come back. At closing there are $24 + 40 = 64$ at the stall and $40 - 40 = 0$ out flying.
]
