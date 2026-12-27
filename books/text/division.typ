#import "../press.typ": *
#show: course.with("division", 8, 11, [Fifteen cherries and three plates. How can you tell if the shares are fair?])
#start[You can add and subtract whole numbers, read hundreds, tens and ones and find small multiplication facts.][You will share and group, explain remainders, divide larger numbers on paper and organize a picnic.]

#let sand=rgb("#fae4cb")
#let lagoon=rgb("#d6ebef")
#let blank=box(rect(width:13pt,height:13pt,stroke:1pt+rust,radius:2pt))
#let berry=box(image("../art/division-berry.svg",width:18pt,height:20pt,alt:"One strawberry."))
#let fruits(m,n) = grid(columns:n,gutter:5pt,..range(m*n).map(i=>berry))
#let serving(n) = circle(radius:37pt,inset:0pt,fill:wash,stroke:1.2pt+accent,
  align(center+horizon,grid(columns:calc.min(2,calc.max(1,n)),gutter:4pt,..range(n).map(i=>berry))))
#let bean(r:5.3pt,hollow:false) = circle(radius:r,fill:if hollow{white}else{accent},
  stroke:if hollow{1.8pt+rust}else{.5pt+ink})
#let gridof(m,n,r:5pt,split:0) = grid(columns:n,gutter:4pt,align:center+horizon,
  ..range(m*n).map(i=>bean(r:r,hollow:split>0 and i>=split*n)))
#let hoop(n) = rect(radius:8pt,fill:wash,stroke:.8pt+accent,inset:7pt,
  grid(columns:calc.ceil(n/2),gutter:4pt,..range(n).map(i=>bean())))
#let groups(g,n,more:0) = grid(columns:g+int(more>0),column-gutter:9pt,align:center+horizon,
  ..range(g).map(i=>hoop(n)),..(if more>0{(grid(columns:1,row-gutter:4pt,..range(more).map(i=>bean(hollow:true))),)}else{()}))
#let strips(m,n,cell:14pt,tint:0) = table(columns:n,inset:0pt,stroke:.8pt+accent,
  fill:(x,y)=>if tint>0 and x>=tint{sand}else{wash},
  ..range(m*n).map(i=>box(width:cell,height:cell)))
#let hops(n,step,back:false,start:0) = {
  let s=""
  for i in range(n+1) {
    let x=str(35+76*i)
    let dir=if back {"-1"}else{"1"}
    s+="<path d='M"+x+" 59v23' stroke='#153941' stroke-width='3'/><text font-size='31' x='"+x+"' y='113' fill='#153941' text-anchor='middle'>"+str(start+i*step)+"</text>"
    if (back and i>0) or (not back and i < n) {
      s+="<g transform='translate("+x+" 56) scale("+dir+" 1)'><path d='M0 0Q37 -77 72 -6' stroke='#a24423' stroke-width='4' fill='none'/><path d='M76 0L57 -10L74 -17Z' fill='#a24423'/></g>"
    }
  }
  let axis="<path d='M35 70h"+str(n*76)+"' stroke='#153941' stroke-width='3'/>"
  image(bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 "+str(76*n+70)+" 120'>"+axis+s+"</svg>"),format:"svg",width:41pt*(n+1),alt:"A number line with "+str(n)+" equal jumps of "+str(step)+(if back{" to the left from "+str(start+n*step)}else{" to the right from "+str(start)})+".")
}
#let partbar(n,whole,label,wide:260pt) = table(columns:(wide/n,)*n,
  inset:5pt,stroke:.9pt+accent,table.cell(colspan:n,fill:wash,whole),
  ..range(n).map(i=>table.cell(fill:if calc.even(i){sand}else{white},label)))

= A plate for each friend

There are twelve strawberries for three friends. The friends want the same number of strawberries each. Can you put all the fruit on their plates and make every share equal?

#plate[
  #grid(columns:1,row-gutter:14pt,align:center,
    fruits(2,6),
    grid(columns:3,column-gutter:17pt, ..range(3).map(i=>serving(0))))
][Count the strawberries and the plates separately. Which number is the amount to share?]

== One each in every round

Use twelve buttons and three paper circles. Give one button to each circle. Check the circles. Every friend has one and you have used three buttons. Keep going, one to each plate at a time.

#plate[
  #table(columns:3,inset:5pt,
    [Rounds],[On each plate],[Still to give],
    [0],[0],[12],
    [1],[1],[9],
    [2],[2],[6],
    [3],[3],[3],
    [4],[4],[0])
][Each new round moves three buttons onto plates.]

#worked[Stop after four rounds][
  With four buttons on each plate, you have used $4 + 4 + 4 = 12$ buttons. All three friends have equal shares. Each gets four strawberries.
]

#plate[
  #grid(columns:3,column-gutter:17pt, ..range(3).map(i=>serving(4)))
][Count inside one circle to find the size of a share.]

== Write what you did

The sign $div$ means *divide*. Write the total first. For this kind of division the next number tells how many equal shares you want.
$ 12 div 3 = 4 $
Read this aloud as “twelve divided by three equals four.”

The total of 12 is the *dividend*. The number you divide by, 3, is the *divisor*. The result, 4, is the *quotient*. In this story the quotient counts strawberries per plate.

== Is every sharing fair?

Sam puts two berries on one plate, four on another and six on the last. The count $2 + 4 + 6 = 12$ shows he used them all. The plates still look different.

#plate[
  #grid(columns:3,column-gutter:24pt,row-gutter:6pt,align:center+horizon,
    hoop(2),hoop(4),hoop(6),[2],[4],[6])
][Move two from the biggest share to the smallest. The middle plate can stay as it is.]

Check two things. Are the shares equal? Have you used all twelve? Both answers should be yes.

== Keep a record in a strip

Draw a long strip for the whole pile of berries. Below it, draw one equal part for each plate. You can write a question mark in each part while you work.

#plate[
  #partbar(3,[12 berries],[?])
][All the question marks must stand for the same number.]

If each plate gets three, you have used nine, with three still to share. Give one more to each. Write 4 in each space and check that the three parts make twelve.

#practice[
+ Share eight counters between two cups. How many rounds of one each can you make? Write the division.
+ Fifteen cherries are shared equally by three people. Draw the shares. How many does one person get?
+ Three plates have four, five and six grapes. Make the shares equal by moving just one grape. Which division did you solve?
+ Five children share ten pencils. A child says the answer is five because there are five children. What does the answer count?
+ You share 20 cards equally among four players. What is the dividend? The divisor? The quotient? Check by counting all four hands.
][
+ Two counters go out each round. After four rounds, all eight are used and each cup has four. The division is $8 div 2 = 4$.
+ Draw three groups of five. The groups use $5 + 5 + 5 = 15$ cherries. Each person gets five.
  #align(center)[#groups(3,5)]
+ Move one grape from the six to the four. Now every plate has five. All fifteen grapes have been shared, so $15 div 3 = 5$.
+ Five counts the children receiving shares. The answer counts pencils per child. Two rounds of five pencils use ten, so $10 div 5 = 2$ pencils each.
+ The total 20 is the dividend. Four players give the divisor 4. Five cards per player give the quotient 5. Check $5 + 5 + 5 + 5 = 20$.
]

= How many plates?

This time there are twelve strawberries again. The cook puts three strawberries on each plate. How many plates will the cook need?

#plate[
  #grid(columns:4,column-gutter:7pt, ..range(4).map(i=>serving(3)))
][There are three berries inside every circle. Count the circles.]

#worked[Make groups of three][
  Set aside three berries for the first plate. Nine remain. Make another plate and six remain. Make a third and three remain. The last three fill a fourth plate. This gives $12 div 3 = 4$ plates.
]

The same division appeared in the first lesson. Look at the questions together. Did the 3 count the plates both times?

#plate[
  #table(columns:3,inset:6pt,
    [Total],[Known],[Question],
    [12 berries],[3 plates],[Berries per plate?],
    [12 berries],[3 per plate],[How many plates?])
][When sharing, you know how many plates. When grouping, you know how many berries go on each plate.]

With three plates the answer was four *berries per plate*. With three berries on each plate the answer is four *plates*. Put the unit on the answer to make the difference clear.

#pagebreak(weak:true)
== Subtract equal amounts

You can keep a record of the cook's work on a number line. Each hop back removes a group of three.

#plate[
  #hops(4,3,back:true)
][Start at 12. The landings are 9, 6, 3 and 0. Four hops to zero mean four groups.]

If you say the answer is zero, you have found how many berries are left. The question asks how many times you took three. Count the hops.

== Start from zero instead

A long piece of paper is twenty inches long. You want strips four inches long. Suppose the cuts use no paper. How many whole strips fit?

#plate[
  #hops(5,4)
][The labels are inches along the paper. Each arch is one strip.]

#worked[Count the intervals][
  Mark 0, 4, 8, 12, 16 and 20. The six marks make five spaces. You can cut five strips, so $20 div 4 = 5$.

  To make separate strips, cut at 4, 8, 12 and 16. Only four cuts are needed because the two ends are already edges.
]

#pagebreak(weak:true)
== Draw one picture for both

#plate[
  #gridof(4,5,r:6.3pt)
][Read the twenty dots as four equal rows. Or read them as five columns of four.]

For $20 div 4$, the four rows each contain five dots. If you need groups of four, the picture also has five columns with four dots in each. A rectangular array lets you read either question.

#practice[
+ Put 18 buttons into groups of six. How many groups? Show the hops back to zero.
+ Draw a path for $24 div 4$ that starts at zero. Label the steps and count the hops.
+ A cook has 18 buns and six trays. Another cook has 18 buns and puts six on each tray. Write a question and an answer for each cook.
+ How many five-inch lengths can you cut from a twenty-inch strip? How many cuts at the marks inside the strip?
+ Write two stories for $16 div 2 = 8$. Make one answer count things per group and the other count groups.
][
+ Three groups of six use 18 buttons. Hop from 18 to 12, then to 6, then to 0. The three hops count three groups.
+ Mark 0, 4, 8, 12, 16, 20 and 24. The six spaces between the seven marks give $24 div 4 = 6$.
+ First ask “How many on each tray if shared equally?” Six trays of three use 18, so the answer is three buns per tray. Then ask “How many trays?” Three trays of six use 18, so the answer is three trays.
+ Five-inch jumps land at 5, 10, 15 and 20. There are four lengths. Cut at 5, 10 and 15 for three cuts. The last mark is already an end.
+ Sixteen beads shared equally between two cups give eight beads per cup. Sixteen beads packed two to a cup fill eight cups. In both, $8 + 8 = 16$ or eight pairs make sixteen.
]

= Think of a missing factor

A baker puts muffins in five equal rows. There are 30 muffins. You could hand them out one at a time. Can you name the row length from a multiplication you know?

#plate[
  #gridof(5,6,r:5.8pt)
][Five rows of six make thirty. Cover the last row and check by adding one six to twenty-four.]

#worked[Work backward from the total][
  Ask “Five groups of what make thirty?”
  #align(center)[ $5 times #blank = 30$ ]
  Since $5 times 6 = 30$, the missing factor is 6. Dividing gives $30 div 5 = 6$ muffins in each row.
]

== A family of four facts

#plate[
  #table(columns:2, [Put groups together],[Recover a factor],
    [$5 times 6 = 30$],[$30 div 5 = 6$],
    [$6 times 5 = 30$],[$30 div 6 = 5$])
][Begin with the product for division. Divide by one factor to recover the other.]

These operations undo one another. We call them *inverse operations*. With a positive divisor, check an exact division by multiplying the answer by the divisor. You should get the starting total.

== What changes when you switch?

For multiplication, a turn of the array gives $5 times 6 = 6 times 5$. For division, the order has a different meaning. In $30 div 5$, 30 is the total and 5 is the divisor. In $5 div 30$, the total is five. Sharing five whole muffins among thirty people would require cutting them to give everyone an equal piece.

== One, itself and zero

#plate[
  #grid(columns:2,column-gutter:22pt,row-gutter:7pt,align:center+horizon,
    hoop(6),[$6 div 1 = 6$],
    groups(6,1),[$6 div 6 = 1$])
][One group holds all six. Six equal groups hold one each.]

If zero muffins go to six people, everyone gets zero. Check $6 times 0 = 0$. So $0 div 6 = 0$.

What about $6 div 0$? A missing factor would have to make zero groups contain six muffins. Zero times any whole number is zero. No answer works.

#idea[Why division by zero has no answer][
  Even $0 div 0$ would ask for a missing factor that fits $0 times #blank = 0$. Every number works, so the question picks out no single quotient. We leave division by zero *undefined*.
]

#pagebreak(weak:true)
== Search a row of products

To find $42 div 7$, build the sevens row until you get to 42. You can start with a fact you know.

#plate[
  #table(columns:6, inset:5pt, [Groups],[3],[4],[5],[6],[7],
    [Total],[21],[28],[35],[42],[49])
][In the column with a total of 42, look above it for the number of groups.]

Five sevens make 35. Add one more seven and you reach 42. This gives six groups. Notice how you look *inside* the table for the dividend and on the edge for the quotient.

#practice[
+ Use $7 times 8 = 56$ to find $56 div 7$ and $56 div 8$.
+ A baker arranges 36 rolls in four equal rows. Write a missing-factor equation. How many are in each row?
+ Write the multiplication and division family for 9, 6 and 54.
+ Find $14 div 1$, $14 div 14$ and $0 div 14$. Check each by multiplying.
+ Lee says $9 div 0 = 0$ because zero is in the question. What multiplication would have to be true? Why is $0 div 9$ different?
+ A square array has seven rows and seven columns. Does it give four different facts like the muffin tray? Explain.
][
+ Seven eights make 56. Divide the total by seven to get eight. Divide it by eight to get seven. Both answers check with $7 times 8 = 56$.
+ Write $4 times #blank = 36$. Four nines give 36, so each row holds nine rolls.
+ The products are $9 times 6 = 54$ and $6 times 9 = 54$. Removing one factor from the product by division gives $54 div 9 = 6$ and $54 div 6 = 9$.
+ The answers are 14, 1 and 0. Check $1 times 14 = 14$, $14 times 1 = 14$ and $14 times 0 = 0$. The divisor times the answer gives the total each time.
+ Lee would need $0 times 0 = 9$. That product is zero, and multiplying by any other number also gives zero. But $0 div 9 = 0$ checks because nine groups of zero have a total of zero.
+ Both factors are seven. The two multiplication orders give the same $7 times 7 = 49$. Both divisions give $49 div 7 = 7$. There are only two different written facts.
]

= Use the facts you know

A box holds pairs of gloves. Count 18 gloves altogether. How many pairs are there? You know two nines make eighteen. That gives $18 div 2 = 9$ pairs.

== Halve, then halve again

To *halve* an amount is to split it into two equal parts and take one. Each half of eighteen has nine. If you have to share 32 counters among four friends, you can do it with halves.

#plate[
  #grid(columns:1,row-gutter:7pt,align:center,
    partbar(2,[32 counters],[16]),
    table(columns:(65pt,)*4,stroke:1pt+accent,inset:4pt,
      [8],[8],[8],[8]))
][Split the total into halves. Split each half into two equal shares. Each of the four friends gets eight.]

#worked[Why two halvings work][
  Two sixteens make 32. Two eights make 16. In all there are four eights, so $32 div 4 = 8$. Check with $4 times 8 = 32$.
]

You can halve a third time to make eight equal shares. For $40 div 8$, halve 40 to get 20, halve 20 to get 10, then halve 10 to get 5. Eight fives make forty.

#pagebreak(weak:true)
== Divide by five with tens

A strip contains ten tickets. Tear every strip down the middle to make groups of five. How many groups of five will you have from 40 tickets?

#plate[
  #strips(4,10,cell:17pt,tint:5)
][There are four tens. Each ten gives two groups of five.]

Four pairs of groups give eight groups. Check $8 times 5 = 40$. For 45 tickets, use the four strips and five loose ones to make a ninth group.

== Begin with an easy part

You have 63 beads. You want to pack seven in each bag. One way is to remember nine sevens. Another way is to begin with five sevens.

#plate[
  #gridof(9,7,r:4.8pt,split:5)
][The five rows of solid dots use 35 beads. The rings make four more rows of seven.]

#worked[Split the total][
  From 63, put 35 in five bags. You have 28 beads left. Four sevens make 28, so four more bags finish the job.
  $ 63 div 7 = (35 div 7) + (28 div 7) $
  Five bags and four bags give nine bags in all.
]

Try $72 div 6$. Split 72 into 60 and 12. You get ten sixes and two more.

== Divide in stages

Suppose 48 cupcakes are shared equally by three tables. Each table has two guests who share its cupcakes equally. First find $48 div 3 = 16$ cupcakes per table. Then $16 div 2 = 8$ per guest.

There are $3 times 2 = 6$ guests. Dividing by three and then by two has done the job of dividing by six. The stages match the way the guests are grouped.

#idea[What can be split?][
  Split the *total* into amounts you can divide separately. To divide in stages, split the *divisor* into factors that multiply to make it. Check that the shares are equal.
]

Jia divides by three twice. That makes $3 times 3 = 9$ shares. For six shares, split each of the three groups into *two*.

#practice[
+ Halve twice to find $56 div 4$. Check with multiplication.
+ Find $45 div 5$ and $70 div 5$ by making groups out of tens.
+ Split 84 into 70 and 14. Use the split to find $84 div 7$.
+ Find $96 div 8$ by halving. Try it again by splitting the total.
+ Share 72 counters equally among four teams of three. Find the number per team, then the number per person. Which single division gives the same final answer?
+ Bo says $48 div 6$ is the same as first dividing by two and then by four. What job do those two steps actually do? Give the right second step.
][
+ Half of 56 is 28 because $28 + 28 = 56$. Half of 28 is 14. Four groups of fourteen make 56, so the quotient is 14.
+ Four tens give eight groups of five. Five more tickets add a ninth group, so $45 div 5 = 9$. Seven tens give fourteen groups, so $70 div 5 = 14$.
+ Seventy gives ten groups of seven. Fourteen gives two groups. Together they give $84 div 7 = 10 + 2 = 12$.
+ Halve 96 to get 48, then 24, then 12. Those three halvings make eight equal shares. Or split into 80 and 16. Ten eights and two eights give twelve eights.
+ Four equal groups of 18 make 72. Each team's eighteen counters split into three groups of six. There are twelve people, so $72 div 12 = 6$ counters per person.
+ Two groups each divided into four shares make eight shares. That would give six per share. To make six shares, divide 48 by two to get 24, then by three to get eight. Check $2 times 3 = 6$ shares and $6 times 8 = 48$ counters.
]

= When some are left over

The picnic cook has 17 small rolls. A bag holds five. Fill as many complete bags as you can. Where do you stop?

#plate[
  #groups(3,5,more:2)
][Three bags use fifteen rolls. The two rings show rolls left over.]

#worked[Find the last full bag][
  Three fives make 15. Four fives would need 20 rolls. Seventeen is between 15 and 20. You can fill three bags and have $17 - 15 = 2$ rolls left.
]

We say “17 divided by 5 gives 3 with remainder 2.” A short record is *3 R 2*. The whole-number quotient is three, the count of full groups. The *remainder* is two, the amount outside those groups.

== Check the whole pile

Multiply the number of full bags by the number in each one. Add back any leftover rolls.
$ 17 = (3 times 5) + 2 $
The product counts the packed rolls. The extra two finish the count.

#idea[Two tests for a remainder][
  The product plus the remainder must give the total. The remainder must be at least zero and *smaller than the divisor*. There must be too little left to make another full group.
]

== A count that adds up but is unfinished

Pia writes “17 divided by 5 gives 2 R 7.” Her check is $2 times 5 + 7 = 17$. Why ask her to keep packing?

#plate[
  #grid(columns:1,row-gutter:12pt,align:left,
    grid(columns:3,column-gutter:9pt,align:center+horizon,
      hoop(5),hoop(5),grid(columns:4,gutter:4pt,..range(7).map(i=>bean(hollow:true)))),
    groups(3,5,more:2))
][Move five of the seven loose rolls into a third bag. Now the remainder is small enough.]

The first test checks the total, but the second test tells you when to stop. Only the greatest number of full bags you can pack leaves fewer than five rolls.

== The same remainder in a sharing

Give 17 counters to five children, one each per round. After three rounds, each child has three. Two counters cannot make another complete round. If the counters must stay whole and the shares must match, leave the two aside.

== Find a remainder from a row

To divide 38 by six, list nearby multiples of six.

#plate[
  #table(columns:5,inset:6pt,[Groups],[4],[5],[6],[7],
    [Used],[24],[30],[36],[42])
][Use 36. It is the largest multiple of six that fits in 38.]

#worked[Find, subtract, check][
  Six groups use 36. Subtract to find $38 - 36 = 2$. Record 6 R 2. Check $6 times 6 + 2 = 38$. Two is less than six, so we are finished.
]

When nothing is left over, the remainder is zero and we can give just the quotient. When there is too little to fill even one bag, the whole-number quotient is zero. All the items are left over.

#practice[
+ Pack 23 balls into tubes of four. How many full tubes? How many balls are left? Check both tests.
+ Share 29 cards equally among six players. Leave the extras on the table. How many does each get, and how many stay on the table?
+ Divide 32 by eight and then divide three by eight. Give a whole-number quotient and remainder for each.
+ A student gives 4 R 9 for 37 divided by seven. Use both tests and fix the answer.
+ A division by six has whole-number quotient five. List all possible totals. How do you know your list is complete?
+ Can two different counts of full tubes both pass the two tests for 23 balls in tubes of four? Explain why.
][
+ Five full tubes hold 20. The next would need 24. That leaves three balls. Check $5 times 4 + 3 = 23$ and $3 < 4$.
+ Four rounds give 24 cards, so each player gets four. There are five cards left on the table. $6 times 4 + 5 = 29$ and five is too few for another round.
+ Four eights make 32 exactly. The first answer is 4 R 0. Three is too small for a group of eight, so the next answer is 0 R 3. Check $0 times 8 + 3 = 3$.
+ The count works because $4 times 7 + 9 = 37$. But nine can make another seven. Pack that extra group and leave two. The answer is 5 R 2, with $5 times 7 + 2 = 37$.
+ Five sixes make 30. Possible remainders are 0, 1, 2, 3, 4 and 5, giving totals 30, 31, 32, 33, 34 and 35. The next total, 36, fills a sixth group.
+ Five tubes leave three balls. Any fewer tubes would leave at least four more balls, enough for another tube. Six or more tubes would need at least 24 balls. Only five full tubes pass both tests.
]

= What should we do with the extra?

Nineteen children need rides. Each car has seats for five children in addition to its driver. All the children must leave together. How many cars are needed?

#plate[
  #grid(columns:4,column-gutter:12pt,row-gutter:5pt,align:center+horizon,
    ..range(4).map(i=>rect(radius:5pt,stroke:1pt+accent,inset:6pt,fill:wash,
      grid(columns:2,gutter:5pt,
        ..range(5).map(j=>if i==3 and j==4{bean(hollow:true)}else{bean()})))),
    [5],[5],[5],[4])
][The hollow circle is an empty seat. Three cars would leave four children waiting.]

#worked[An extra car][
  Three fives make fifteen. Nineteen divided by five gives 3 R 4. There are four children left after filling three cars. They need one more car. So the least number of cars is *four*.
]

The division gave three full groups and four children. The question asks for the number of cars to take *everyone*. The units tell us why adding three and four would give the wrong answer.

== The same numbers in the kitchen

Now think about 19 tomatoes. The cook uses exactly five to make a pot of sauce. Each pot must follow the recipe. How many full pots can the cook make?

#plate[
  #groups(3,5,more:4)
][The four spare tomatoes fall short of a fourth pot.]

The cook can make three full pots and will have four tomatoes left. The question “How many tomatoes are left after making as many full pots as possible?” asks for the remainder, four.

== New question, same calculation

#plate[
  #table(columns:2,align:(left,horizon),inset:6pt,
    [What is needed?],[Answer],
    [Full groups of five],[3 groups],
    [Items not in full groups],[4 items],
    [Containers to hold every item],[4 containers],
    [More items to fill the last one],[1 item])
][Start with 19 items and groups of five. These questions pick out different numbers.]

The last line asks how many more items are needed to reach the *next* multiple of five. The next multiple after 19 is 20. One more item fills the last container.

#worked[What if every seat is used?][
  For 20 children, four groups of five fit exactly. The remainder is zero. You need just four cars. The instruction “add one for the last car” works only if someone is still waiting after the full cars leave.
]

== A two-step plan

A club has 34 players. Six travel in a leader's van. The rest travel in small cars with room for four players each. How many small cars does the club need?

First remove the players who have a ride. There are $34 - 6 = 28$ left. Each car takes four. Since $7 times 4 = 28$, the club needs seven small cars. If the question asked for *all vehicles*, include the van to get eight.

== When does the answer change?

Imagine a car with four seats for players. Compare how many cars you need as more players arrive.

#plate[
  #table(columns:7,inset:5pt,[Players],[3],[4],[5],[6],[7],[8],
    [Cars needed],[1],[1],[2],[2],[2],[2])
][The fifth player makes a new car necessary.]

Players six, seven and eight can ride with the fifth player. The ninth player will need another car. A new car is needed the moment every seat in the earlier cars is taken and someone is still waiting.

#practice[
+ A rack holds six bikes. A school must park 32 bikes. What is the least number of racks? How many places will be empty?
+ A baker has 32 buns. A full pack needs six. How many full packs can the baker sell? How many buns are left?
+ There are 45 books. A box holds nine. How many boxes are needed to put every book away? Explain whether to add a box.
+ A game needs teams of seven. Forty-eight children arrive. How many full teams can play? How many more children would make another full team?
+ A trip has 53 hikers. A bus takes 31 of them. Each van can carry five hikers. How many vans must follow the bus? How many seats for hikers will be empty?
][
+ Five racks hold 30 bikes. Two more bikes need a sixth rack. Six racks have $6 times 6 = 36$ places. There will be $36 - 32 = 4$ empty places.
+ Five groups of six use 30 buns. The remaining two are too few to make a sixth pack. The baker can sell five full packs and has two buns left.
+ Five nines make 45 exactly. The fifth box takes the last nine books. The remainder is zero, so five boxes are enough.
+ Six teams use $6 times 7 = 42$ children. The other six need one more child for a team of seven. There can be six full teams now.
+ After the bus leaves, $53 - 31 = 22$ hikers need rides. Four full vans take 20. The other two hikers need one more van. Five vans give 25 places, leaving three seats empty.
]

= Think in tens and hundreds

Three classes share 120 pencils equally. The pencils come in packs of ten. How many full packs will each class get? How many pencils will that be?

#let ten = strips(1,10,cell:7pt)
#let tens(n) = grid(columns:1,row-gutter:3pt,..range(n).map(i=>ten))
#let singles(n) = grid(columns:5,gutter:2pt,..range(n).map(i=>rect(width:7pt,height:7pt,fill:sand,stroke:.75pt+rust)))
#plate[
  #grid(columns:3,column-gutter:17pt,row-gutter:6pt,align:center,
    tens(4),tens(4),tens(4),[Class A],[Class B],[Class C])
][There are twelve packs of ten. Share the packs, then look inside each class's share.]

#worked[Name the unit before you write][
  Twelve packs divided by three classes give four packs per class. Each pack holds ten pencils, so each class gets four tens, or 40 pencils.
  $ 120 div 3 = 40 $
]

For $1200 div 3$, think of twelve *hundreds*. Each class receives four hundreds, or 400. Check $3 times 400 = 1200$. Writing 4 for the final answer would give each class just four pencils.

== What if the divisor is a ten?

Each bundle now holds 30 pencils, and you have 120 pencils. The question has changed. How many bundles of 30 can you make?

#plate[
  #grid(columns:4,gutter:8pt,align:center,
    ..range(4).map(i=>rect(stroke:1pt+accent,radius:4pt,inset:5pt,tens(3))))
][Each outline holds three tens. Count the outlines.]

Twelve tens in groups of three tens make four groups. That is why $120 div 30 = 12 div 3 = 4$.

For $120 div 3$, we kept three classes and changed only the unit of the share. For $120 div 30$, both the total and the group size were measured in tens.

#idea[Change the counting unit together][
  If both the total and the size of one group are full tens, count both in tens. The number of groups stays the same. A group of 30 pencils is the same bundle as three packs of ten.
]

== Find a range first

A store packs 250 notebooks in bundles of eight. How many full bundles does it make? You know that three eights are 24. So thirty eights are 240. Four eights are 32, so forty eights are 320.

#plate[
  #table(columns:2,inset:5pt, [Bundles of 8],[Notebooks],
    [30],[240], [31],[248], [32],[256], [40],[320])
][Find the last row whose total fits in 250 notebooks.]

#worked[Move up from thirty][
  Thirty fit and forty are too many. After packing thirty bundles you have $250 - 240 = 10$ left. One more bundle fits. That leaves two. The answer is 31 full bundles with two notebooks left over.
]

== Be careful with a remainder

You have 170 pencils for bundles of 40. Count seventeen tens and pack them in groups of four tens. You get four full groups with *one ten* left. That means ten pencils remain.

Check $4 times 40 + 10 = 170$. A remainder of one pencil would account for only 161 pencils.

== A test for the size of a share

Is $840 div 4$ near 20 or near 200? Try both by multiplication.

#plate[
  #table(columns:2,inset:5pt,[Share],[Four shares],
    [20],[80], [200],[800], [210],[840])
][Start with a size you can multiply in your head. Compare the result with the total.]

Four shares of 200 leave 40. Give ten more to each and you reach 210 per share. A quick check like this can catch a missing place.

#practice[
+ Find $350 div 5$ by counting tens and $3500 div 5$ by counting hundreds.
+ Picture 35 packs of ten pencils. How many bundles of 50 can you make? Why does $350 div 5$ give a different answer?
+ A cook divides 240 berries among six equal trays. How many per tray? Check by multiplying.
+ Find how many whole groups of 70 fit into 460. Give the remainder in ones.
+ A helper says $980 div 7 = 14$ because $98 div 7 = 14$. Fix the units and check.
+ Find the whole-number quotient and remainder when 371 is divided by nine. Try forty groups first.
][
+ Thirty-five tens split five ways give seven tens, or 70. Thirty-five hundreds split five ways give seven hundreds, or 700.
+ A bundle of 50 holds five tens. Thirty-five tens make seven such bundles. Sharing 350 among five people would instead give seven tens *per person*, or 70 pencils each.
+ Twenty-four tens shared six ways give four tens per tray, so 40 berries. Check $6 times 40 = 240$.
+ Forty-six tens make six groups of seven tens, with four tens left. That is six full groups and forty left. Check $6 times 70 + 40 = 460$.
+ There are 98 tens. Seven groups get fourteen tens each, so the answer is 140. Check $7 times 140 = 980$.
+ Forty nines give 360. Eleven are left. One more nine fits, leaving two. The answer is 41 R 2. Check $41 times 9 + 2 = 371$.
]

= Open the bundles

Share 84 pencils among four classes. You have eight bundles of ten and four loose pencils. Keep the bundles shut if you can.

#plate[
  #grid(columns:4,column-gutter:14pt,row-gutter:9pt,align:center,
    ..range(4).map(i=>tens(2)),
    ..range(4).map(i=>singles(1)))
][Each share has two tens and one single. The four shares use eight tens and four singles.]

There are $8 div 4 = 2$ bundles per class and $4 div 4 = 1$ loose pencil per class. Each share is 21 pencils. Check $4 times 21 = 84$.

== When a bundle is left

Now share 96 pencils among four classes. First share the nine bundles of ten. Give two bundles to each class. One full bundle and the original six pencils are still on the table.

#plate[
  #grid(columns:3,column-gutter:13pt,row-gutter:9pt,align:center+horizon,
    [Left over],[],[Ready to share],
    grid(columns:1,align:center,row-gutter:6pt,ten,singles(6)),[$arrow.r$],singles(16))
][One ten and six ones become sixteen ones. The number of pencils stays the same.]

#worked[Regroup the leftover ten][
  Open the bundle. Its ten pencils join the six loose pencils to make sixteen. Give four to each class. Two tens and four ones give 24 per class.
  $ 96 div 4 = 24 $
]

What if someone wrote “2 R 1” after sharing the nine tens and stopped? Those numbers were counts of *bundles*. The remaining bundle can still be opened and the loose pencils shared.

== When there are hundreds

A parcel contains 236 stickers for four teams. A sheet holds 100 stickers and a strip holds ten. There are two sheets, three strips and six single stickers.

#plate[
  #table(columns:3, [Hundreds], [Tens], [Ones],
    [2], [3], [6],
    [0], [23], [6])
][There are fewer than four hundreds. Trade both hundreds for twenty tens.]

We now have 23 tens to share. Give five tens to each team, using 20 tens. Three tens remain. Open those three strips and add the six loose ones. There are 36 singles to share.

#plate[
  #table(columns:3, [Stage],[What each gets],[Still to share],
    [Tens],[5 tens],[3 tens and 6 ones],
    [Ones],[9 ones],[0])
][Read the middle column. Five tens and nine ones are 59 stickers.]

#worked[Use multiplication to check][
  Four teams each get fifty, using 200 stickers. They each get nine more, using 36 stickers. Together $200 + 36 = 236$. The shares use the full parcel.
]

== When a ticket remains

Share 154 tickets among three teams. One hundred makes ten tens. Join them to the five tens to get fifteen tens. Each team gets five tens, leaving no full ten. Four singles give one per team and one left over.

So each team gets 51 tickets with one ticket spare. Check that $3 times 51 + 1 = 154$. The last ticket cannot make another full round.

== What goes on the drawing?

For 154 tickets, draw a strip of ten squares for each ten. Put a single square under each team's strips. Where does the last ticket go?

#plate[
  #grid(columns:4,align:center+horizon,column-gutter:12pt,row-gutter:7pt,
    ..range(3).map(i=>rect(inset:6pt,stroke:.8pt+accent,
      grid(columns:1,align:center,row-gutter:6pt,tens(5),singles(1)))),
    singles(1),[Team A],[Team B],[Team C],[Spare])
][The three boxes account for 153 tickets. The ticket outside the boxes is the remainder.]

#practice[
+ Share 66 markers equally among three boxes. Which places divide exactly?
+ Share 75 markers equally among five boxes. How many tens remain after sharing whole tens? How many singles are then available?
+ A box holds 132 stickers for four teams. Draw or describe the two trades. How many stickers does each team get?
+ Solve $246 div 6$. Show which place values you use.
+ Divide 143 pencils equally among four tables. Give the quotient and remainder. Check by multiplication.
+ A child gives 31 R 12 for 136 divided by four. They have the correct total. Finish the sharing.
][
+ Six tens split three ways give two tens each. Six ones split three ways give two ones each. Both places divide exactly and each box has 22 markers.
+ Each box gets one ten. Two of the seven tens remain. Trade them for twenty singles and add five, so 25 singles are ready. Five per box gives a total of fifteen per box.
+ Trade one hundred for ten tens. Thirteen tens give three tens to each team with one ten remaining. Trade it for ten ones and add the two loose ones. Twelve ones give three each. The answer is 33.
+ Two hundreds become twenty tens. Add the four tens for 24 tens, giving four tens to each group. Six ones give one each. Therefore $246 div 6 = 41$.
+ Fourteen tens give three tens per table with two tens left. Those tens join the three ones to make 23 ones. Five each use 20 and leave three. Each table has 35 pencils. Check $4 times 35 + 3 = 143$.
+ Four groups of 31 use 124. Twelve pencils still make three complete rounds of four. Add three to each share to get 34 with none left. Check $34 times 4 = 136$.
]

= Long division on paper

Imagine sharing 847 stickers among three teams. Hundreds, tens and ones all need to be shared. A written record can show which stickers a team has received and which are still waiting.

#let divide(total, by, result, stages, unit:22pt) = {
  let k=total.len()
  let row(s,ending) = range(k).map(i=>if i>=ending - s.len() and i < ending {s.at(i+s.len() - ending)} else {[]})
  let data=()
  for (idx,st) in stages.enumerate() {
    let (ending,product,rest)=st
    data += ([],)*(ending - product.len()) + ([$-$],) + product.clusters() + ([],)*(k - ending)
    data.push(table.hline(start:ending - product.len()+1,end:ending+1,stroke:.8pt+ink))
    data.push([])
    data += row(rest,calc.min(k,ending+1))
  }
  box(table(columns:(31pt,)+(unit,)*k,align:center+horizon,inset:2pt,stroke:none,
    fill:(x,y)=>if y==0 and x>0{wash},
    [],..row(result,k),
    table.hline(start:1,stroke:1pt+accent),
    table.cell(stroke:(right:1pt+accent),by),..row(total,k),..data))
}
#plate[
  #divide("847","3","282",((1,"6","24"),(2,"24","7"),(3,"6","1")))
][Read 847 inside, 3 on the left and 282 above. The last 1 is the remainder.]

== Read by place

Start at the left of 847. Share the eight hundreds among three teams. Each receives two hundreds. Put 2 above the 8. Three teams use six hundreds, so subtract 6 from 8. The two remaining hundreds make twenty tens.

Now move to the 4. Bring down the 4 beside the 2. This records *twenty-four tens*. Each team gets eight tens. Put 8 above the 4, then subtract the 24 tens used. No tens remain.

Bring down the 7 ones. Each team gets two, using six ones. One sticker remains. Write 2 above the 7. Read the result as 282 R 1.

#worked[Rebuild the total][
  Three groups of 282 give $600 + 240 + 6 = 846$. Put in the spare sticker and you have all 847. The remainder is smaller than three.
]

== A zero in the answer

Share 816 stickers among four teams. Eight hundreds divide evenly. Only one ten is waiting. Can each team get a whole ten?

#plate[
  #divide("816","4","204",((1,"8","1"),(2,"0","16"),(3,"16","0")))
][The 0 above the 1 holds the tens place. It says that no team gets a full ten after the hundreds.]

#worked[The middle place][
  Two hundreds go to each team. In the tens place write 0, since there are fewer tens than teams. Trade the one ten for ten ones, giving sixteen ones. Divide them into four groups of four. Each team gets 204.
]

If you left out the zero and wrote 24, the check $4 times 24 = 96$ would be far too small. The two hundreds would have turned into two tens.

== Where does the answer begin?

Divide 738 by six. Use the same left-to-right steps. This time a remainder inside the tens will move on to the ones.

#plate[
  #divide("738","6","123",((1,"6","13"),(2,"12","18"),(3,"18","0")))
][A leftover hundred makes ten tens. A leftover ten makes ten ones.]

The first digit gives one hundred each, leaving one hundred. Thirteen tens give two each, leaving one ten. Eighteen ones give three each. The answer is 123.

Now try 238 divided by six. The first two hundreds do not make a whole hundred per group. Start with 23 tens. Write the first digit of the answer above the *3*.

#plate[
  #divide("238","6","39",((2,"18","58"),(3,"54","4")))
][Three tens and nine ones in each group. Four ones remain.]

You may leave an initial zero unwritten. A zero *between* or *after* quotient digits holds a place. If you have started recording a quotient, each new place in the total needs a place above it.

#practice[
+ Divide 672 by three. Show the trades and check by multiplying.
+ Find $924 div 4$. Why does the first subtraction leave one hundred?
+ Work out 605 divided by three. Show the tens digit and the remainder.
+ A helper writes 14 for $728 div 7$. Is 14 big enough? Show why and fix the answer.
+ Find the whole-number quotient and remainder for 1,092 divided by five. Which digit of 1,092 has the first quotient digit above it?
+ Divide 842 stickers equally among seven children. How many does each get? How many extra? Use the result to explain why the quotient ends in zero.
][
+ Six hundreds give two each. Seven tens give two each and one ten left. Turn that ten into ten ones to join the two. Twelve ones give four each. The answer is 224. Check $3 times 224 = 672$.
+ Nine hundreds give two per group. Four groups use eight hundreds, leaving one. Twelve tens give three each and four ones give one each. The result is 231. Check $4 times 231 = 924$.
  #align(center)[#divide("924","4","231",((1,"8","12"),(2,"12","4"),(3,"4","0")))]
+ Six hundreds give two each. There are zero tens, so write 0. Five ones give one each and leave two. The result is 201 R 2. Check $3 times 201 + 2 = 605$.
+ Even $700 div 7 = 100$, so 14 is too small. Give each group one hundred. Two tens give no full ten per group. Write 0. Twenty-eight ones give four per group. The quotient is 104, which checks with $7 times 104 = 728$.
+ Ten hundreds give two each, so write 2 above the 0 in 1,092. Nine tens give one each, leaving four tens. Forty-two ones give eight each with two left. Check $5 times 218 + 2 = 1092$, so the answer is 218 R 2.
  #align(center)[#divide("1092","5","218",((2,"10","9"),(3,"5","42"),(4,"40","2")))]
+ Eight hundreds give one hundred each and leave one hundred. The fourteen tens divide evenly to give two tens each. There are two ones, too few to give out any whole ones. Write 0 in the ones place. Each gets 120 with two spare. Check $7 times 120 + 2 = 842$.
]

= A two-digit divisor

A printer packs 432 invitations in bundles of 18. There are too many bundles to draw one at a time. Start with ten bundles. They use 180 invitations.

#plate[
  #table(columns:3,inset:6pt,
    [Bundles],[Used],[Still to pack],
    [10],[180],[252],
    [10 more],[180],[72],
    [4 more],[72],[0])
][Add the numbers in the first column. We have packed ten, ten and four more bundles.]

== Count in chunks

This method builds the quotient one piece at a time. We call the pieces *partial quotients*. Ten, ten and four give 24. A different first step might use twenty bundles at once.

#worked[Pack twenty, then four][
  Twenty bundles use twice as many invitations as ten bundles. Remove $2 times 180 = 360$. That leaves $432 - 360 = 72$.

  Four more bundles use $4 times 18 = 72$. The answer is $20 + 4 = 24$ bundles. Check $24 times 18 = 432$.
]

The first chunk can be any number of bundles that fits. If you choose a small chunk, you will need more steps. Keep the units in your notes. Adding 360 and 72 would count invitations, while adding 20 and 4 counts bundles.

#pagebreak(weak:true)
== Find a digit at a time

A hundred bundles would take 18 hundreds of invitations. We have just four hundreds. Begin instead with 43 tens.

#plate[
  #divide("432","18","24",((2,"36","72"),(3,"72","0")))
][The first 2 in the answer counts tens of bundles. The 36 underneath means 36 tens of invitations.]

Two eighteens give 36 while three give 54. Pack two *tens* of bundles. Bring down two beside the leftover seven. Four eighteens fit into 72 for a final count of 24 bundles.

== Try a digit and test it

Find how many packets of 24 can be filled with 563 cards. Begin with 56 tens. Twenty packets use 48 tens of cards. Thirty would use 72 tens, too many. Write 2 in the tens place.

#plate[
  #divide("563","24","23",((2,"48","83"),(3,"72","11")))
][Eight tens left with three ones make 83. The final remainder is 11 cards.]

#worked[Adjust a trial][
  For the next digit try four. Four twenties would fit into 83. But four twenty-fours use 96, too many. Reduce the trial to three. Three twenty-fours give 72. The remainder $83 - 72 = 11$ is smaller than 24.

  We can fill 23 packets. Check $23 times 24 + 11 = 563$ cards.
]

#pagebreak(weak:true)
== Do not stop at a large leftover

Try $965 div 32$. Thirty groups of 32 use $3 times 320 = 960$. That leaves five. No more full groups fit. Record 30 R 5.

What if you tried 29 first? That would use $960 - 32 = 928$, leaving 37. Since 37 still holds a group of 32, increase your answer by one and take 32 away from the leftover. The same 30 R 5 appears.

#idea[Test each digit][
  If the product is too big, try a smaller digit. If the amount left can still hold another whole group, try a bigger digit. When you have used the last place, check divisor times quotient plus remainder.
]

#practice[
+ Work out $336 div 14$ by taking twenty groups first. Then use long division to check.
+ A tray holds 16 rolls. How many full trays can a baker fill with 562 rolls, and how many rolls remain?
+ Try a first quotient digit of 3 in $702 div 24$. Show why the digit must change. Finish the calculation.
+ Find the quotient and remainder for 815 divided by 27. Why is there a zero in the answer?
+ A club orders 1,260 cards for 35 teams. If each team gets the same amount, how many cards can each have?
+ Bea gives 18 R 35 for 611 divided by 32. Does the check by multiplication succeed? Does a whole group still fit? Correct the record.
][
+ Twenty fourteens give 280. Subtract to get 56. Four more groups use those 56, so there are 24 groups. In long division, 33 tens give two tens of groups with five tens left. Bring down six and divide 56 by 14 for four.
  #align(center)[#divide("336","14","24",((2,"28","56"),(3,"56","0")))]
+ Thirty trays use 480 rolls. That leaves 82. Five more trays use 80. There are 35 full trays and two rolls left. Check $35 times 16 + 2 = 562$.
+ Start with 70 tens. Three twenty-fours give 72, too many. Two give 48, leaving 22 tens. Bring down the 2 to make 222. Nine twenty-fours give 216, leaving six. The answer is 29 R 6.
  #align(center)[#divide("702","24","29",((2,"48","222"),(3,"216","6")))]
+ Three twenty-sevens use all of the 81 tens. The last five ones are too few for another group. Write a zero for the ones of the quotient. Check $30 times 27 + 5 = 815$. The answer is 30 R 5.
+ Thirty groups of 35 use 1,050 cards. Another 210 cards make six more groups of 35. There are $30 + 6 = 36$ cards per team. All are used because $36 times 35 = 1260$.
+ The total checks since $18 times 32 = 576$ and $576 + 35 = 611$. But 35 holds one more 32. Put that group with the eighteen. The corrected record is 19 R 3, and $19 times 32 + 3 = 611$.
]

= Find the number behind a story

A teapot costs 24 tokens. This is four times the price of a cup. How many tokens does one cup cost?

#plate[
  #partbar(4,[24 tokens for a teapot],[?])
][One equal piece stands for the price of one cup. Four pieces make the price of the teapot.]

#worked[When the larger amount is known][
  Four equal prices make 24 tokens. The missing factor is $24 div 4 = 6$. One cup costs six tokens. Check by putting four prices of six together.
]

The word “times” describes how two amounts are related. If you have the small amount and need the large one, multiply. If the large amount and number of copies are known, divide to find one copy.

== How many times as much?

A blue ribbon is 36 inches long. A yellow ribbon is nine inches long. How many copies of the yellow length would fit along the blue?

#plate[
  #grid(columns:2,row-gutter:7pt,column-gutter:9pt,align:left+horizon,
    [Blue],rect(width:240pt,inset:4pt,stroke:.8pt+accent,fill:lagoon,align(center,[36 inches])),
    [Yellow],rect(width:60pt,inset:4pt,stroke:.8pt+rust,fill:sand,align(center,[9 inches])))
][The lengths use the same unit. Count nine-inch jumps to reach 36 inches.]

Four jumps of nine fit. The blue ribbon is four *times as long*. If you ask how many inches *longer*, subtract to get $36 - 9 = 27$ inches. The two questions use the same numbers but ask for different comparisons.

== The size of one

A stall sells six identical notebooks for 42 tokens. Every notebook costs the same, with no special pack price. You want just four. How many tokens do you need?

#plate[
  #table(columns:3, [Notebooks],[Tokens],[What to do],
    [6],[42],[Start here],
    [1],[7],[Share by 6],
    [4],[28],[Make 4 copies])
][The second row gives the cost per notebook. Use that row to build every other order.]

#worked[Back to one, then forward][
  Six equal prices share the 42 tokens. One costs $42 div 6 = 7$ tokens. Four notebooks cost $4 times 7 = 28$ tokens. Check that two more would add fourteen, bringing us back to 42.
]

Suppose the sign instead says “Special price for six only.” A single notebook might cost more than seven tokens. Ask about the single price before using the plan for four.

== A missing divisor

A class has 48 markers to share. After sharing equally, each team has eight. How many teams were there?

Write $48 div #blank = 8$. Read it as “what number of teams times eight makes forty-eight?” We can make six groups of eight. The hidden divisor is six.

== Picture the missing number

#plate[
  #grid(columns:3,gutter:7pt, ..range(6).map(i=>hoop(8)))
][One team gets the markers in one box. Count boxes to find the missing divisor.]

Now imagine the eight markers per team stay the same and three more teams arrive. More teams need more markers. For nine teams, find $9 times 8 = 72$. Use the original 48 and add three groups of eight to check the new total of 72.

#practice[
+ A kite costs 35 tokens. That is five times the cost of a ball. How much does the ball cost?
+ A plant is 42 inches tall. Another is seven inches tall. How many times as tall is the first? How many inches taller?
+ Three identical rulers cost 27 tokens at the usual price. Find the price of five.
+ Two shops sell the same paper clips. Shop A charges 36 tokens for six boxes. Shop B charges 40 tokens for eight boxes. Each sells single boxes at its usual per-box price. Which shop costs less for four boxes, and by how much?
+ Find the boxes in $72 div #blank = 9$ and $#blank div 9 = 8$. Check both with one multiplication fact.
+ “A bus traveled 60 miles in two hours. It must have gone 30 miles in the first hour.” Give one trip that fits the total but changes the first hour.
][
+ Five equal prices make 35 tokens. The ball costs $35 div 5 = 7$ tokens, since $5 times 7 = 35$.
+ Seven fits into 42 six times, so the first plant is six times as tall. Its extra height is $42 - 7 = 35$ inches.
+ The equal price for one is $27 div 3 = 9$ tokens. Five such prices give $5 times 9 = 45$ tokens.
+ A costs $36 div 6 = 6$ tokens per box. B costs $40 div 8 = 5$ tokens per box. Four cost 24 at A and 20 at B. B saves four tokens.
+ Since $8 times 9 = 72$, eight is the divisor needed for $72 div 8 = 9$. In the second question the whole is missing, so use 72 to give $72 div 9 = 8$.
+ One trip could cover 25 miles in the first hour and 35 miles in the second. Those add to 60. The division gives 30 miles per hour if we spread the miles equally over the two hours. The actual distances can differ.
]

= If the pieces can be shared

Three friends want to share seven identical flatbreads. This time they can cut the bread, and they want to eat it all. Begin with whole breads.

#let loaf(n,owners) = table(columns:n,stroke:.9pt+rgb("#7d4a2e"),inset:0pt,
  ..range(n).map(i=>table.cell(fill:(sand,wash,lagoon).at(("A","B","C").position(owner=>owner==owners.at(i))),
    box(width:81pt/n,height:28pt,align(center+horizon,owners.at(i))))))
#plate[
  #grid(columns:3,gutter:6pt,align:center,
    loaf(1,("A",)),loaf(1,("B",)),loaf(1,("C",)),
    loaf(1,("A",)),loaf(1,("B",)),loaf(1,("C",)),
    [],loaf(3,("A","B","C")),[])
][A, B and C name the friends. Everyone gets two whole breads. The last bread is cut into three equal pieces.]

== A new name for the share

Each friend gets one of three equal pieces of the last bread. Call that piece *one third*. Write it as $1/3$. The number below the line says that one whole is split into three equal pieces. The number above says how many such pieces we have.

#worked[Use every crumb][
  Seven divided by three gives 2 R 1 in whole breads. Split the remaining one bread equally among the three friends. Each friend now has two breads and one third of a bread.
  $ 7 div 3 = 2 + 1/3 $
]

A whole-number remainder of one means one bread left *among all three friends*. Giving a whole extra bread to each friend would use three extra loaves.

== More than one left over

Share eleven identical bars among four people. Two whole bars each use eight bars. Three bars remain.

#plate[
  #grid(columns:1,row-gutter:6pt,
    ..range(3).map(i=>table(columns:4,stroke:1pt+accent,inset:0pt,
      ..("A","B","C","D").enumerate().map(((j,name))=>table.cell(fill:(wash,sand,lagoon,rgb("#f6efc2")).at(j),
        box(width:47pt,height:22pt,align(center+horizon,name)))))))
][Cut each leftover bar into fourths. Follow one letter down. Each person gets three fourths from the leftovers.]

Each person gets a fourth from each of the three bars. That is three fourths of a bar, written $3/4$. The equal share is two whole bars and three fourths more.
$ 11 div 4 = 2 + 3/4 $

Check by counting all the fourths. Four people each get three fourth-sized pieces, so there are twelve pieces. Each set of four pieces makes one bar. Twelve pieces make the last three bars.

== Less than one each

A pair of friends shares one sandwich. Cut it into two equal parts. Each gets one half. Sharing a single sandwich does not require a whole sandwich for each friend.
$ 1 div 2 = 1/2 $

For a total smaller than the number of people, you can still share something that can be cut. If two sandwiches go to five people, cut each one into five equal pieces. Each person gets two fifths of a sandwich.

#idea[The fraction line means division][
  When sharing equally and using every piece, $7 div 3$ can be written $7/3$. Cut all seven breads into thirds. Each person gets one third from each bread, or seven thirds. Six of those thirds make the two whole breads we saw earlier.
]

== Read the unit

Five tickets shared between two people leave one ticket over if tickets must stay whole and the two shares must match. Five equal loaves shared between two people can give each person two whole loaves and half a loaf. The numbers are the same. What counts as a usable share has changed.

#practice[
+ Three identical buns are shared by two friends. Draw the shares and name what each gets.
+ Four children share nine identical cakes. How many whole cakes and what part of a cake does each get?
+ Share three bars among five people. Show how to cut the bars and name the share as a fraction.
+ Find $14 div 3$ as a whole-number quotient with a remainder. Then share fourteen equal strips of ribbon among three people, using every bit. How many strip lengths does each person get?
+ A person says that sharing eight identical rolls among three people gives two rolls and two halves per person, because two were left over. Explain how to cut the two rolls fairly.
][
+ Give one whole bun to each friend. Split the last bun in half. Each gets one bun and one half. The two halves put together make the third bun.
  #align(center)[#grid(columns:3,column-gutter:5pt,loaf(1,("A",)),loaf(1,("B",)),loaf(2,("A","B")))]
+ Two cakes per child use eight cakes. Split the ninth into four equal pieces. Each child gets two whole cakes and one fourth, or $2 + 1/4$ cakes.
+ Cut each bar into five equal pieces. Give everyone one piece from each bar. Each share is $3/5$ of a bar. The five shares use all fifteen pieces.
+ Four threes make twelve, leaving two. The whole-number result is 4 R 2. Split each spare strip into three equal parts. Each person gets four whole strips and two thirds of a strip, or $4 + 2/3$ strip lengths.
+ Two spare rolls cut into halves would make only four pieces, too few for two halves each. Cut each spare roll into thirds. Give each person a third from each. The share is two whole rolls and two thirds.
]

= Plan a picnic

The picnic list names 156 children and 12 adult helpers. Everyone on the list needs a bus seat, a seat at a table and one lunch. The bus drivers are already in their own seats. They are outside the picnic count.

#plate[
  #image("../art/division-bus.svg",width:97%,alt:"A yellow bus on a road between green hills.")
][Each bus has 34 seats for the people on the picnic list.]

== Count the people first

#worked[One number to carry through the plan][
  Add children and helpers. $156 + 12 = 168$ people must travel. Check by making 160 first. Four of the twelve take you to 160 and eight more take you to 168.
]

How will you decide how many buses to order? Start with four buses. They have $4 times 34 = 136$ seats. Find out how many people still need seats. No one may travel standing up.

#pagebreak(weak:true)
== Set the tables

Each table seats eight people. Each place has a card, a cup and a plate.

#plate[
  #table(columns:2, [Supply],[Packed in],
    [Place cards],[25 per packet],
    [Cups],[12 per sleeve],
    [Plates],[20 per stack])
][Use only full packets, sleeves or stacks from the store. You can open them at the picnic.]

#worked[Take enough cards][
  Six packets contain $6 times 25 = 150$ cards. You need eighteen more. Take a seventh packet to have 175 cards. Seven will be spare.

  Check that six packets are too few and seven are enough. This shows that seven is the least number that works.
]

== Serve the fruit

The cooks bring 504 strawberries. First share them equally among the full tables. Then share each table's berries equally among its eight people.

At each table there are also five identical flatbreads. A helper will cut them so everyone at the table gets the same amount. Use all the bread. Sketch a plan a helper could follow.

#pagebreak(weak:true)
== Run the relay

Split 156 children into twelve equal teams. Each child runs once. One adult per team keeps score.

#plate[
  #table(columns:3,inset:5pt, [Plan],[Lanes at a time],[One race lasts],
    [Blue field],[4],[8 minutes],
    [Gold field],[5],[7 minutes])
][One team runs in each lane. A partly filled race lasts as long as a full race on that field.]

Use one field and run races back to back. Each team must race once. Can everyone finish in 22 minutes?

#practice[
+ What is the least number of buses needed? How many empty passenger seats will there be?
+ How many tables are needed? Show that all tables can be full. How many sleeves of cups and stacks of plates does the crew need? Name any extras.
+ Find the number of strawberries per table and then per person. Check from one person's share back to the whole pile.
+ Show a fair way to cut the five flatbreads for eight people. Give each share as a fraction of one bread. How many whole breads does the kitchen need for all tables?
+ How many children are on a relay team? Compare the two fields, including the last race. Which plan fits the time limit?
+ Five extra helpers come the next day. How many more buses, tables and packets of cards does the crew need?
+ When does a remainder call for an extra group? Give two picnic examples, one needing another group and one leaving spares.
][
+ Four buses seat 136 passengers. That leaves $168 - 136 = 32$ passengers. A fifth bus can take all 32. Five buses have $5 times 34 = 170$ seats, so two seats are empty.
+ Twenty tables seat 160. One more seats exactly eight. All 21 tables are full. Fourteen sleeves contain $14 times 12 = 168$ cups, with none extra. Eight stacks give 160 plates, so take nine. The 180 plates leave twelve spare.
+ There are 21 tables. Twenty groups of 21 use 420 berries. The 84 more give another four per table, so each table gets 24. Three rounds of eight use those 24 berries. Each person gets three. Check $168 times 3 = 504$.
+ Cut each bread into eight equal parts. Each person gets one eighth from each bread, or $5/8$ of a bread. There are forty pieces, enough for five per person. For 21 tables use $21 times 5 = 105$ whole breads. In the plan, each row is one bread and each letter stands for one person.
  #align(center)[#box(table(columns:(23pt,)*8,inset:5pt,align:center+horizon,
    ..range(40).map(i=>("A","B","C","D","E","F","G","H").at(calc.rem(i,8)))))]
+ Twelve teams of thirteen give $12 times 13 = 156$ children. Blue takes three races of four teams. That uses $3 times 8 = 24$ minutes. Gold takes two full races of five teams and one more race for the last two teams. At seven minutes each this takes $3 times 7 = 21$ minutes. Only Gold fits.
+ Now $168 + 5 = 173$ people need seats. Five buses hold only 170, so order one more for six. The original 21 tables seat only 168, so get one more for 22. The original seven packets contain 175 cards and still cover everyone. No extra packet is needed.
+ If every person needs a place and some are still waiting, get one more group of places. Four buses left 32 people waiting and a fifth bus was needed. If everyone has a share, the remainder can stay spare. Sharing 175 cards among 168 people gives one each with seven left over.
]
