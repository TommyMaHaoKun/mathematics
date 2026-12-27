#import "../press.typ": *
#show: course.with("addition", 6, 8, [How can we count a whole pond of ducks when they keep swimming around?])
#start[You can count a set of up to 20 things, say which number comes next and read the numbers 0 to 20.][You will put parts together, add in your head and on paper, find a missing part and plan a puppet show.]

#let token(open: false, r: 8pt) = circle(
  radius: r, fill: if open { white } else { accent },
  stroke: if open { 2.3pt + rust } else { 0.8pt + ink })
#let chips(a, b: 0, r: 8pt) = box(grid(
  columns: a + b, column-gutter: 3pt, align: center + horizon,
  ..range(a+b).map(i => token(open: i >= a, r: r))))
#let frame(a, b: 0) = table(
  columns: 5, inset: 4pt, align: center + horizon,
  stroke: .8pt + muted,
  ..range(10).map(i => if i < a+b { token(open: i >= a, r: 7pt) } else { box(width: 14pt, height: 14pt) }))
#let pairframes(a,b,c,d) = grid(columns: 2, gutter: 11pt, frame(a,b: b), frame(c,b: d))
#let jumps(start, n, hops) = {
  let body = ""
  for i in range(n+1) {
    let x = str(i * 58 + 29)
    let dot = if i == 0 { "#176960" } else if i <= hops { "#a34524" } else { "#fdfbf5" }
    body += "<circle cx='" + x + "' cy='56' r='6' fill='" + dot + "' stroke='#153941' stroke-width='2'/>"
    body += "<text fill='#153941' x='" + x + "' y='95' text-anchor='middle' font-size='29'>" + str(start+i) + "</text>"
    if i < hops {
      body += "<g transform='translate(" + x + " 44)'><path d='M0 0q26 -62 55 -4' fill='none' stroke='#a34524' stroke-width='3.5'/><path d='M44 -7L58 1L57 -15' fill='#a34524'/></g>"
    }
  }
  let axis = "<path stroke='#153941' stroke-width='2.5' d='M29 56h" + str(n*58) + "'/>"
  let svg = "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 " + str(58*n + 58) + " 104'>" + axis + body + "</svg>"
  image(bytes(svg), format: "svg", width: (n+1)*36pt,alt:"A number line from "+str(start)+" to "+str(start+n)+". Arrows show "+str(hops)+" forward steps of one from "+str(start)+".")
}
#let rod = table(columns: 10, stroke: .7pt + accent,
  fill: wash, inset: 0pt, ..range(10).map(i => box(width: 9pt, height: 9pt)))
#let tens(t) = grid(columns: 1, row-gutter: 3pt, ..range(t).map(i => rod))
#let unit = rect(width: 9pt, height: 9pt, stroke: .9pt + rust, fill: rgb("#f9dfc7"))
#let singles(u) = grid(columns: 5, gutter: 3pt, ..range(u).map(i => unit))
#let sticks(t,u) = grid(columns: (106pt, 67pt), column-gutter: 9pt,
  align: left + horizon, tens(t), singles(u))
#let blank = box(rect(width: 15pt,height: 15pt,stroke: 1pt + rust,radius: 2pt))
#let stackadd(a,b,total, carry: ()) = {
  let len = total.len()
  let row(s) = range(len).map(i => if i >= len - s.len() { s.at(i+s.len()-len) } else { [] })
  table(
    columns: (26pt,) * (len+1), align: center + horizon, inset: (y: 2pt, x: 2pt),
    stroke: none, fill: (x,y) => if x > 0 and calc.even(len - x) { wash },
    ..(if carry.len() > 0 { ([],) + carry.map(i => text(size: .73em, fill: rust, i)) } else { () }),
    [], ..row(a), [$+$], ..row(b), table.hline(stroke: 1pt+ink), [], ..row(total))
}

= Ducks at the pond

Cover the right half of the picture with one hand. Touch each duck you see. Say one number for each touch. How many ducks did you count?

#plate[
  #image("../art/addition-pond.svg", width: 98%,alt:"Three ducks on the left of the lily pads, two on the right.")
][The lily pads lie between two groups of ducks.]

If you said three, keep that number in your head. Lift your hand. How many ducks are on the other side of the lily pads?

== Give each duck a place

Ducks swim about. It is easy to count one twice. Put a button on the table for each duck. Push the buttons into a row as you count them.

#plate[
  #grid(columns: 3, column-gutter: 10pt, row-gutter: 6pt, align: center+horizon,
    chips(3), [$+$], chips(0,b: 2),
    [3], [], [2])
][A solid button stands for a duck on the left. A ring stands for a duck on the right.]

#worked[One pond][
  Count along the row. One, two, three, four, five. There are *five ducks* in all.
  $ 3 + 2 = 5 $
  Read this aloud. “Three plus two equals five.”
]

The mark $+$ tells us to *add* the two parts. Their total is called the *sum*. The mark $=$ says that both sides name the same amount.

#idea[Two names for five][
  You can also write $5 = 3 + 2$. Say “five is the same amount as three and two together.”
]

== Try it with your hands

Hold up two fingers on one hand. Hold up one finger on the other. Bring your hands together. How many fingers are up? Peek at each hand to see both parts of $2 + 1 = 3$.

#practice[
+ Draw one dot for each of four big ducks and one little duck. Write the sum.
+ Two ducks are on a rock. Two are in the water. How many ducks are there in all?
+ Is $6 = 2 + 4$ true? Show how you know.
+ A duck swims from the left side of our pond to the right. It stays in the pond. How many ducks are in the pond now? Write a new sum.
][
+ Draw four dots in a row and one beside them. Counting all the dots gives $4 + 1 = 5$ ducks.
+ Put two buttons by two more. Touch each once. You count one, two, three, four. So $2 + 2 = 4$ ducks.
+ Yes. Start with two fingers up and raise four more. Six fingers are up, so both sides name six.
+ Two stay on the left. There are now three on the right. We can write $2 + 3 = 5$. All five ducks are still there.
]

= Hops along a path

Draw a path of stones on paper. Write 4 on the first stone, then 5, 6, 7, 8, 9 and 10. Put a button on 4. Hop to the next stone. Where are you?

#plate[
  #jumps(4,6,1)
][The button starts at 4. One hop takes it to 5.]

== Count on

You have picked four plums. You pick three more. You already know how many are in your basket at the start. Use the path to add only the new ones.

#worked[Three more plums][
  Start on 4. Say “five” for the first new plum. Say “six” for the next. Say “seven” for the last.
  $ 4 + 3 = 7 $
  You now have seven plums.
]

#plate[
  #jumps(4,6,3)
][Trace the three hops. Touch the start before you begin to count.]

Bo says “four, five, six” and stops. Trace his trip. He made only two hops. He counted the starting stone as a hop.

== No hops

What if there are no new plums? Start on 4 and stay there. We write $4 + 0 = 4$. The number *zero* tells how many plums you added.

#plate[
  #jumps(0,7,4)
][Start at zero. Hop once for each new plum.]

#idea[Zero can come first][
  Starting with zero and adding four gives $0 + 4 = 4$. Both stories end with four plums.
]

== Know when to stop

On the path below, the button has just reached 8. The trip is $5 + 4$. Should you stop?

#plate[
  #jumps(5,6,3)
][Three hops so far. Count the arches over the path.]

Hop once more to land on 9. So #box[$5 + 4 = 9$].

== A path you can carry

For a short trip, you can put away the path. Try $8 + 2$. Say “eight” and hold up two fingers. Fold down one finger each time you say the next number. You say “nine, ten.” So eight plus two makes ten.

Now try $10 + 4$. Hold up four fingers. Say “ten” before you start folding. Stop with your hand shut. Did you reach fourteen?

#practice[
+ Start on 5. Make one hop. Write the sum.
+ Start on 6. Count on three. Which three numbers do you say?
+ Find $7 + 0$ and $0 + 7$. Which trip takes more hops?
+ Lee starts on 8 and lands on 12. Count the hops. Write the sum.
+ Tess says $11 + 2 = 12$ because she said two numbers, “eleven, twelve.” Show her where to start counting.
][
+ From 5, the next stone is 6. One hop gives $5 + 1 = 6$.
+ The numbers after 6 are 7, 8 and 9. Three hops give $6 + 3 = 9$.
+ Stay on 7 for $7 + 0 = 7$. Go from 0 to 7 for $0 + 7 = 7$. The second trip takes seven hops, the first takes none.
+ Land on 9, 10, 11 and 12. That is four hops, so $8 + 4 = 12$.
+ Put the button on 11 before you move. Say “twelve” on the first hop and “thirteen” on the second. That gives $11 + 2 = 13$.
]

= Pairs that fit

Find seven small things that are easy to hold. Buttons, paper squares or blocks will work. Put all seven on one side of a pencil.

#plate[
  #grid(columns: (145pt, 2pt, 145pt), row-gutter: 6pt, column-gutter: 7pt, align: (right+horizon,center+horizon,left+horizon),
    chips(7), rect(width:2pt,height:22pt,fill:ink,stroke:none), [0],
    chips(6), rect(width:2pt,height:22pt,fill:ink,stroke:none), chips(0,b:1),
    chips(5), rect(width:2pt,height:22pt,fill:ink,stroke:none), chips(0,b:2),
    chips(4), rect(width:2pt,height:22pt,fill:ink,stroke:none), chips(0,b:3))
][Each time you move one button across the pencil, one side loses a button and the other gains one.]

Read each row as a sum. The first is $7 + 0 = 7$. The next is $6 + 1 = 7$. Say the next two. Now slide one more button across. What pair do you have?

== Turn it around

#worked[Four and three][
  In the last row, four buttons sit on the left and three on the right. Walk to the other side of the table. You see three on your left and four on your right. All seven are there.
  $ 4 + 3 = 3 + 4 $
]

You can start with either part when you add. This saves hops. To add $2 + 9$, start on 9. Two hops take you to 10, then 11.

== Can you find every pair?

Try five buttons. Start with all five on the left. Move just one each time. Stop when all five are on the right.

#plate[
  #table(columns: 7, align: center, inset: 6pt,
    [Left], [5],[4],[3],[2],[1],[0],
    [Right],[0],[1],[2],[3],[4],[5])
][Read down each column. The numbers on the left side of the pencil run all the way from 5 to 0.]

How do you know you have every pair? The left side can hold zero, one, two, three, four or five buttons. For each choice, the others have to be on the right.

#practice[
+ Continue the seven-button picture. Write the next four pairs in order.
+ A tray holds six shells. Four show and the rest are under a cloth. How many are hidden?
+ Find $1 + 8$ with just one hop. Tell where to start.
+ Draw every way to put three pebbles into two cups. Count an empty cup as zero. Keep the cups in the same places.
+ Can two different pairs both make eight? Give two pairs that are still different if you turn them around.
][
+ Slide one across at a time. After $4 + 3$ come $3 + 4$, $2 + 5$, $1 + 6$ and $0 + 7$. Each pair still makes seven.
+ Start at 4 and count 5, 6. The two extra shells are hidden, since $4 + 2 = 6$.
+ Turn the parts around to get $8 + 1$. Start at 8 and hop once to 9, so $1 + 8 = 9$.
+ Draw three in the first cup and none in the second. Read the first cup first. Move one pebble at a time to show $3 + 0$, $2 + 1$, $1 + 2$ and $0 + 3$. The first cup has had every possible number.
+ Yes. One choice is $4 + 4 = 8$ and $5 + 3 = 8$. The first pair has equal parts and the second has unequal parts, even when turned around.
]

= Doubles at the shoe rack

At the door of a dance room, each dancer leaves a left shoe on the top shelf and a right shoe on the bottom. Five dancers arrive. Can you see the ten shoes without counting them one by one?

#plate[
  #image("../art/addition-shoes.svg",width:84%,alt:"Five shoes on each shelf, with a matching pair in each column.")
][Match each left shoe to the right shoe just below it.]

#idea[Double a number][
  Add the number to itself. Double five is $5 + 5 = 10$. Each shelf has five shoes.
]

== Build a doubles ladder

Put one button on each of two shelves drawn on paper. That makes two buttons. Put one more on each shelf. That makes four. Each step up the ladder adds *two* buttons.

#plate[
  #grid(columns: 2, column-gutter: 18pt, row-gutter: 8pt, align: center+horizon,
    grid(columns:1, row-gutter:3pt, chips(2,r:6pt),chips(2,r:6pt)), [$2 + 2 = 4$],
    grid(columns:1, row-gutter:3pt, chips(3,r:6pt),chips(3,r:6pt)), [$3 + 3 = 6$],
    grid(columns:1, row-gutter:3pt, chips(4,r:6pt),chips(4,r:6pt)), [$4 + 4 = 8$])
][A step adds one button in each row.]

Try six buttons on each shelf. Hide the last pair. Five pairs make ten. Show the pair again and you have twelve. So $6 + 6 = 12$.

== Almost a double

Six left shoes are on one shelf. Five right shoes are on the other. A dancer is still tying one shoe. How many shoes are on the rack?

#plate[
  #grid(columns: (118pt,27pt), row-gutter: 4pt, align: right+horizon,
    chips(5), token(open:true), chips(5), [])
][The ring marks a shoe with no partner on the rack.]

#worked[Five pairs and one shoe][
  Cover the ring. You see $5 + 5 = 10$ shoes. Show the ring. That is one more.
  $ 6 + 5 = 10 + 1 = 11 $
  The rack holds eleven shoes.
]

Look for two equal parts inside a sum. Make sure you count any extra ones too.

== See a big double in small parts

Make two rows of eight buttons. Slide a pencil down between the fifth and sixth buttons in each row.

#plate[
  #grid(columns: 3, column-gutter: 8pt, row-gutter: 3pt, align: center+horizon,
    chips(5), rect(width:2pt,height:20pt,fill:ink,stroke:none), chips(0,b:3),
    chips(5), rect(width:2pt,height:20pt,fill:ink,stroke:none), chips(0,b:3),
    [10], [], [6])
][Double five on the left. Double three on the right.]

You can see ten and six. Together they make sixteen. You just found $8 + 8 = 16$ using two smaller doubles. Try the same trick with nine buttons in each row.

#practice[
+ Draw two rows of three coins. Write a double.
+ Use double four to find $4 + 5$.
+ Double six is 12. Find double seven by adding a pair.
+ Find $7 + 8$. Show where the extra one is.
+ Alma says $6 + 8$ is one more than double six. Draw the rows and check.
][
+ Three coins and three more make six. Each coin in the top row has a partner, so $3 + 3 = 6$.
+ Five is four and one more. Use $4 + 4 = 8$, then add one to get $4 + 5 = 9$.
+ Start with $6 + 6 = 12$. Add one to each row. Two more make $7 + 7 = 14$.
+ Split the eight into seven and one. The two sevens make 14. The extra one in the row of eight gives $7 + 8 = 15$.
+ Match six coins in each row. The row of eight has two extra coins. Double six plus two gives $12 + 2 = 14$.
]

= Fill a ten

Draw two rows of five boxes. Make the boxes big enough to hold buttons. This is a *ten-frame*. You can spot a full row of five in a glance.

#plate[
  #pairframes(5,0,8,0)
][Five fills one row. Eight fills the top row and three more spaces.]

== How many more?

Put eight buttons in the frame. Count the empty spaces. Two spaces tell you that $8 + 2 = 10$. Cover the bottom row. You hid three buttons, since $5 + 3 = 8$.

#worked[Partners for ten][
  Try six buttons. You have a full row of five and one more button. The four empty spaces in the other row tell you that $6 + 4 = 10$.
]

#plate[
  #grid(columns: 2, column-gutter: 14pt, row-gutter: 6pt, align: center+horizon,
    frame(6,b:4), [$6 + 4 = 10$],
    frame(7,b:3), [$7 + 3 = 10$],
    frame(9,b:1), [$9 + 1 = 10$])
][Read the rings first to find three more ways to make ten.]

== When the frame fills up

You have eight counters. A friend gives you five rings. Try to fit all the rings into the frame.

#plate[
  #grid(columns:1, row-gutter:7pt, align: center,
    pairframes(8,0,0,5),
    [$arrow.b$],
    pairframes(8,2,0,3))
][Slide two rings across. Both pictures have the same eight counters and five rings.]

#worked[Eight plus five][
  Eight needs two to make ten. Split five into two and three. Put two rings in the first frame. Three stay in the next frame.
  $ 8 + 5 = 10 + 3 = 13 $
]

Look at the ring you moved last. If you say $10 + 5$, you count the two rings in the first frame twice. Point to the three rings that still need to be added.

== Try it away from the frame

For $9 + 6$, hold up six fingers. Fold down one to fill the nine to ten. Five fingers are still up, so ten and five make fifteen.

#practice[
+ Find the partners of 3, 5 and 10 that fill a ten-frame.
+ Make ten to find $7 + 5$. How do you split the five?
+ Use a picture to find $8 + 8$. Check by climbing the doubles ladder from double seven.
+ Mia gives nine stamps to Leo. Leo already had four. How many does Leo have now?
+ Fill both boxes with the same number. Can you do it? #blank $+$ #blank $= 10$.
+ Jin has seven stamps and gets six more. He writes #box[$7 + 6 = 10 + 4$]. Trace his steps to fix the sum.
][
+ Three filled spaces leave seven empty, five leave five, and ten leave none. The partners are 7, 5 and 0.
+ Seven needs three. Split five into three and two. With three in the frame and two beside it, $7 + 5 = 10 + 2 = 12$.
+ Put two of the second eight into the first frame. Six are left, so $8 + 8 = 10 + 6 = 16$. Double seven is 14. Add a pair for double eight to get 16 again.
+ Start with nine. One of Leo's four makes ten and three are left. Leo has $9 + 4 = 13$ stamps.
+ Yes. The two equal rows of the frame each hold five, so put 5 in each box. Double five makes ten.
+ Getting from seven to ten uses three stamps. Split six into three and three, leaving three to add. The sum is $10 + 3 = 13$ stamps.
]

= Trains of ten

Snap ten blocks together to make a train. Make another train. How many blocks are there in all?

#plate[
  #grid(columns: 2, column-gutter: 18pt, row-gutter: 9pt, align: right+horizon,
    tens(1), [10],
    tens(2), [20],
    tens(3), [30])
][Each new train adds ten squares. Say “ten, twenty, thirty.”]

Keep adding trains. Count aloud. “Forty, fifty, sixty, seventy, eighty, ninety, one hundred.” Write 40, 50, 60, 70, 80, 90, 100. Ten tens make *one hundred*.

== What the digits say

#plate[
  #sticks(2,4)
][Two trains and four loose squares make twenty-four.]

In 24 the 2 is in the *tens place*. It tells us we have two tens, worth 20. The 4 is in the *ones place*. It tells us we have four ones. So $24 = 20 + 4$.

In 40 the zero tells us there are no loose blocks.

#worked[One more or ten more?][
  Add one block to 24 to get 25. Add one train to 24 and you have three trains and four ones, or 34.
]

== Put the trains together

One box holds 24 blocks and another holds 13. Build each number. Keep the trains on one side.

#plate[
  #grid(columns: 2, column-gutter:15pt, row-gutter:10pt, align: left+horizon,
    [24], sticks(2,4),
    [13], sticks(1,3),
    line(length:26pt,stroke:1pt+ink),line(length:177pt,stroke:1pt+ink),
    [37],sticks(3,7))
][Join two trains and one train to get three trains. Count the loose blocks too.]

Add the tens to the tens. Add the ones to the ones.
$ 20 + 10 = 30 quad 4 + 3 = 7 $
Put the parts back together. The two boxes hold $30 + 7 = 37$ blocks in all.

#practice[
+ Sketch 32 with long lines for trains and dots for ones. Which part is worth 30?
+ Begin with 52. Add one. Begin with 52 again and add ten. What changes each time?
+ Draw trains and loose squares for $31 + 26$. Find the sum.
+ Find $40 + 18$. Why does the 8 stay in the ones place?
+ Jess writes 53 for 3 trains and 5 loose blocks. Help Jess fix the number.
][
+ Draw three long lines and two dots. Each line stands for ten squares. The three lines give $10 + 10 + 10 = 30$.
+ Add a loose square to get 53. The ones change from 2 to 3. Add a train to the original 52 to get 62. The tens change from 5 to 6.
+ Draw three trains and one loose square beside two trains and six loose squares. Five trains and seven loose squares make $31 + 26 = 57$.
+ Four tens and one ten make five tens. The 40 has zero ones to go with the eight ones. So $40 + 18 = 58$.
+ The three trains are worth 30. Add the five loose squares for 35. In 53, the 5 would stand for five trains.
]

= A new ten

One box holds 27 blocks. A second box holds 15. We could count from one again. Is there a way to count by tens?

#plate[
  #grid(columns: 2, column-gutter:19pt, row-gutter:12pt, align: left+horizon,
    [27], sticks(2,7),
    [15], sticks(1,5))
][Find the three trains first. Then look at the loose blocks.]

== Snap ten together

There are seven loose blocks in one box and five in the other. Take three of the five to join the seven. That makes a new train. Two blocks stay loose.

#plate[
  #grid(columns: 3, column-gutter: 16pt, align: center+horizon,
    singles(12), [$arrow.r$], sticks(1,2))
][Twelve ones can also be one ten and two ones.]

We had three trains. The new train gives us four. Now we have four tens and two ones. That makes 42 blocks.

#idea[Regroup][
  When you make one ten out of ten ones, you *regroup*. You still have all the blocks. You have changed how you count them.
]

== Keep a record on paper

On lined paper, turn the lines so they go up and down. Use one space between lines for the ones and the next space to the left for the tens. These spaces are called *columns*.

#plate[
  #grid(columns: 3,align: center+horizon,column-gutter:18pt,row-gutter:6pt,
    stackadd("27","15","  "),
    stackadd("27","15"," 2",carry:("1","")),
    stackadd("27","15","42",carry:("1","")),
    [Line up], [Ones], [Tens])
][The small 1 above the tens is the new train. It is worth ten.]

#worked[Read the columns][
  Start on the right. Seven ones plus five ones make twelve ones. Write 2 below the line in the ones column. Write a small 1 above the tens.

  Move to the tens. Count the new ten too. One ten, two tens and one ten make four tens. Write 4 below the line. Read $27 + 15 = 42$.
]

Why start with the ones? They may give you an extra ten. You want to know about it before you finish the tens column.

#pagebreak()
== An empty place still matters

#plate[
  #stackadd("48","2","50",carry:("1",""))
][The 2 goes under 8. The new ten goes above 4.]

Eight ones plus two ones make exactly one ten. Put 0 in the ones place and add the new ten to the four tens. If you wrote just 5 for your answer, you would be holding five blocks instead of five trains.

#worked[Another way to check][
  For $27 + 15$, start with 27. Add ten to get 37. Add three to get 40, then two to get 42. That uses all fifteen blocks.
]

#practice[
+ Build $16 + 8$ with sticks and dots. How many tens do you finish with?
+ Add $38 + 24$ in columns. Say what the small 1 means.
+ Find $55 + 35$. What goes below the line in the ones column?
+ Eli writes $46 + 7 = 53$. Sam writes 4 and then 13 beside it. Where did that 13 come from? Who has the right total?
+ Solve $29 + 18$ two ways. Show where the extra ten appears each time.
][
+ Start with one ten and six dots. Add eight dots. Four of them join the six to make a second ten. Four remain. Two tens and four ones give 24.
+ Eight and four make twelve. Record two ones and a small 1 for one new ten. Including it, you have $1 + 3 + 2 = 6$ tens. The sum is 62.
+ The two fives in the ones make ten, so write 0 in the ones column. The new ten joins five tens and three tens to give nine tens, or 90.
+ Sam added six ones to seven ones and got thirteen ones. They make a ten and three ones. Add that ten to the four tens. Eli's 53 is right.
+ Nine and eight make seventeen ones. One new ten, two tens and one ten give four tens, so the sum is 47. Or give one of the eighteen to 29 to make a new ten. Then $30 + 17 = 47$.
]

= More than nine tens

A builder sets ten trains side by side to make a square floor. Imagine running a finger across each row. How many blocks does the floor hold?

#let floor = table(
  columns: 10, inset: 0pt, stroke: .5pt + accent, fill: wash,
  ..range(100).map(i => box(width: 9pt, height: 9pt)))
#plate[
  #grid(columns:3,column-gutter:18pt,align:center+horizon,
    tens(10), [$arrow.r$], floor)
][Count the trains by tens to 100. The floor is one hundred.]

We need a new place for hundreds. It goes just to the left of the tens. Read 123 as “one hundred twenty-three.”

#plate[
  #table(columns: 3, [Hundreds], [Tens], [Ones],
    floor, tens(2), singles(3), [1], [2], [3])
][The 1 is worth 100. The 2 is worth 20. The 3 is worth 3.]

Try writing one hundred five. You have one floor, no trains and five loose blocks. Write 105. The zero holds the tens place.

== Across a hundred

The art room has 76 paper squares in one drawer and 48 in another. Will there be enough to cover a floor of 100 squares?

#plate[
  #grid(columns: 2, column-gutter: 30pt, row-gutter: 7pt, align: center+horizon,
    stackadd("76","48","  4",carry:("","1","")),
    stackadd("76","48","124",carry:("1","1","")),
    [14 ones], [12 tens])
][Read the small marks from right to left. First one new ten, then one new hundred.]

#worked[Two trades][
  Six ones plus eight ones make fourteen ones. Write 4 and move one new ten to the tens column.

  Count $1 + 7 + 4 = 12$ tens. Ten of those tens make a hundred. Write 2 for the two tens left. Put a small 1 above the hundreds.

  The new hundred is the only hundred. Write 1 in the hundreds place. We have 124 squares, enough for the floor with 24 to spare.
]

== Add a shorter number

Line up the *ones* first. In $268 + 54$, the 4 belongs under the 8. The 5 is five tens and belongs under the 6.

#plate[
  #stackadd("268","54","322",carry:("1","1",""))
][Eight and four make twelve. Six tens, five tens and the new ten make twelve tens.]

#worked[Read all three places][
  Record two ones and pass one ten to the left. Record two tens and pass one hundred to the left. Now two hundreds plus one hundred make three hundreds. The sum is 322.
]

Check by counting on in parts. Start at 268. Five more tens take you to 278, 288, 298, 308 and 318. Four more ones take you to 322.

#practice[
+ Write the number with two hundreds, zero tens and seven ones. Add 20.
+ Find $65 + 47$. Tell how many new tens and new hundreds you make.
+ Find $192 + 8$. Explain the two zeros in your answer.
+ Write and solve $304 + 72$ in columns. Which digit goes under the zero?
+ A box holds 154 tiles. A bag holds 169 more tiles. Are there enough for three floors of 100 tiles each? How many will be left over?
][
+ Write 207. Add two tens where there were none. The hundreds and ones stay the same, so $207 + 20 = 227$.
+ Five and seven make twelve ones. Write 2 and make one ten. Now $6 + 4 + 1 = 11$ tens. Make one hundred and keep one ten. The sum is 112.
+ Two ones and eight ones make ten ones, with zero ones left over. The new ten and nine tens make a hundred, with zero tens left. Add the new hundred to the first one to get 200.
+ Put 2 under 4 and 7 under 0. The ones give six, the tens give seven and the three hundreds stay. The answer is 376.
+ Four and nine make thirteen ones. Keep three and add the new ten to five tens and six tens. Twelve tens make one hundred and two tens. The two old hundreds and the new one make three. There are 323 tiles, enough for three floors with 23 left.
]

= Pick the easy pair

One child makes six paper boats. A friend makes eight. A third child makes four. They float them all in a tub. How many boats are there?

#plate[
  #grid(columns:3, column-gutter: 18pt, row-gutter: 4pt, align:center+horizon,
    chips(6,r:6pt),chips(0,b:8,r:6pt),chips(4,r:6pt),
    [6],[8],[4])
][The two solid groups can share a ten-frame. Which two numbers should you add first?]

== Put two groups together first

You could add six and eight to get fourteen. Then count on four to get eighteen. Or you could bring the six and four together first.

#plate[
  #pairframes(10,0,0,8)
][The two outer groups fill the first frame. The middle group goes into the second.]

#worked[Three children, two sums][
  Six and four make ten. Ten and eight make eighteen.
  $ 6 + 8 + 4 = 10 + 8 = 18 $
  You can change the order and choose the pair you add first. Every boat still gets counted once.
]

== Look at the ones

Try adding 23, 18 and 17. Look at the ones digits. The 3 and 7 make ten ones. Put 23 and 17 together to make 40. Then add 18.
$ 23 + 18 + 17 = 40 + 18 = 58 $

If no two ones digits make ten, look for a double. In $15 + 8 + 15$, double fifteen makes thirty. Eight more makes thirty-eight.

== Move a little from one part

Draw two boxes. Put nine counters in one and seven in the other. Slide one counter from the second box to the first.

#plate[
  #grid(columns: 2, align: center+horizon, column-gutter: 12pt, row-gutter:8pt,
    frame(9), frame(0,b:7),
    frame(9,b:1), frame(0,b:6))
][A ring has changed boxes. There are sixteen counters in each picture.]

When the first part gains one, the other part loses one. You can do the same with larger numbers.

#worked[Water for the boats][
  Two buckets hold 39 and 16 cups of water. Pour one cup from the second into the first.

  The amounts change to 40 cups and 15 cups. The total stays the same.
  $ 39 + 16 = 40 + 15 = 55 $
]

== A string of numbers

A boat picks up one toy on the first trip, two on the next, then three, four and five. What is the total?

#plate[
  #table(columns: 5, stroke:none, align:center,
    [1],[2],[3],[4],[5],
    table.cell(fill:wash)[1],table.cell(fill:wash)[5],[3],
    table.cell(fill:rgb("#fae8d8"))[2],table.cell(fill:rgb("#fae8d8"))[4])
][Pair the ends to make six. The next pair also makes six. Three is on its own.]

Two sixes make twelve. Count on three for fifteen toys. Check the middle number carefully. It has no partner, so add it just once.

#practice[
+ Find $7 + 6 + 3$. Which pair helps you?
+ A tray holds 14 blue beads, 25 green beads and 16 white beads. How many beads are on the tray?
+ Move one to make $49 + 27$ easy. What happens to 27?
+ Noah writes $28 + 15 = 30 + 15$. Is the total still the same? Fix his work.
+ Pair the ends to add the numbers from 1 through 6. Does any number stand alone?
][
+ Seven and three make ten. Add the six to get sixteen. The same counters can be grouped either way.
+ Put 14 and 16 together. The ones make a new ten, giving 30. Add the 25 green beads for 55 beads in all.
+ Give one of the 27 to the 49. You now have 50 and 26, so the sum is 76.
+ His new sum has two extra ones. To turn 28 into 30, move two from the 15. This gives $28 + 15 = 30 + 13 = 43$.
+ Pair 1 with 6, 2 with 5, and 3 with 4. Each makes seven. No number stands alone. The sum is $7 + 7 + 7 = 14 + 7 = 21$.
]

= What goes in the box?

A small bus has 12 seats. Eight children sit down. Some seats are still empty. What number goes in the box?
#align(center)[ $8 +$ #blank $= 12$ ]

#plate[
  #grid(columns: (23pt,)*6, row-gutter: 8pt, column-gutter:6pt,
    ..range(12).map(i => rect(width:23pt,height:20pt,radius:3pt, fill:if i < 8 {accent} else {white},stroke:1.2pt+ink)))
][The dark seats have children in them. Touch the empty seats as you count.]

#worked[The missing part][
  Start at 8 and count on to 12. Say “nine, ten, eleven, twelve.” That is four hops. Count the four empty seats to check.
  $ 8 + 4 = 12 $
  Write 4 in the box. The number 12 tells us how many seats there are in all.
]

== Draw the whole and the parts

Use one long strip for all the seats. Draw two smaller strips below it, one for each part. Their ends should line up with the ends of the long strip.

#let partbar(a,b,whole,left,right) = {
  let w = 310pt/(a+b)
  table(columns: (a*w,b*w),inset: 6pt, stroke: 1pt+accent,
    table.cell(colspan:2,fill:wash,whole), left, table.cell(fill:rgb("#faebdb"),right))
}
#plate[
  #partbar(8,4,[12 seats],[8 full],[? empty])
][The question mark asks for the short part.]

== A hidden start

Some children are in the bus. Seven more get on. Now there are 12 children. How many were there at the start?

#plate[
  #partbar(5,7,[12 now],[? at first],[7 new])
][The first part is hidden this time. The new children are the part we know.]

Write #blank $+ 7 = 12$. You can turn the parts around. Start at 7 and count up to 12. Five hops tell us that five children were on the bus at first. Check by adding the seven new children. $5 + 7 = 12$.

== When both sides have a sum

Read this as two ways to count the same number of children.
#align(center)[ $8 + 4 = 7 +$ #blank ]

#worked[Same total, new groups][
  The left side makes twelve. On the right we need seven and enough more to make twelve. That takes five.

  Try putting 12 in the box. The right side would make $7 + 12 = 19$. The sides would be different. Put 5 in the box to keep them equal.
]

== A longer trip

What number goes in $26 +$ #blank $= 41$? A path with forty-one stones would be long. You can take bigger jumps when you know how far each jump goes.

#plate[
  #grid(columns: 7, align:center+horizon, column-gutter: 9pt, row-gutter: 6pt,
    [26], [$arrow.r$], [30], [$arrow.r$], [40], [$arrow.r$], [41],
    [], [$+4$], [], [$+10$], [], [$+1$], [])
][Read each jump label. One jump adds a whole ten.]

Four, ten and one make fifteen. The missing part is 15. Check with $26 + 15 = 41$.

#practice[
+ Draw a strip for $6 +$ #blank $= 10$. Fill the box.
+ What number belongs in #blank $+ 8 = 13$? Check by adding.
+ How can you make $9 + 5 = 8 +$ #blank true?
+ Some children are on a bus. Seven more get on. Now there are 20 children. How many were on it at first?
+ Find the missing part of $38 +$ #blank $= 64$. Show the jumps.
][
+ Draw a strip ten spaces long. Fill six spaces. The four still empty give $6 + 4 = 10$.
+ Count on from 8 to 10 in two hops, then three more to 13. That is five hops. Check $5 + 8 = 13$.
+ The left side makes 14. Eight needs two to reach ten and four more to reach 14. Put 6 in the box for $8 + 6 = 14$.
+ The seven new riders and the first group make 20. Seven needs three to reach ten and ten more to reach 20. The first group had 13 children, since $13 + 7 = 20$.
+ Go from 38 to 40, then to 60, then to 64. Add the jumps $2 + 20 + 4 = 26$. Check $38 + 26 = 64$.
]

= Does the story fit?

Nia visits a pond. She sees 12 ducks and seven geese. Five of the ducks are asleep. How many birds does she see?

#plate[
  #table(columns: (80pt,112pt,112pt), inset: 6pt, stroke: 1pt+accent,
    table.cell(colspan:2,fill:wash)[12 ducks],table.cell(fill:rgb("#faebdb"))[7 geese],
    [5 asleep],[7 awake], [7 geese])
][The sleeping ducks already have a place inside the group of twelve. Read just one row at a time.]

Nia sees $12 + 7 = 19$ birds. If she adds five again, those sleepy ducks get counted twice. You can use the bottom row to check. Five and seven and seven also make nineteen.

== Which things belong?

You can put ducks and geese together to count *birds*. If you add twelve ducks and two benches, you still have twelve ducks. The question tells you which things to count.

A new flock lands. There are now four more birds than before. Count on four from nineteen. Nia sees twenty-three birds now.

== Read “more” with care

#worked[Comparing two nests][
  The low nest has six twigs. The high nest has three more twigs than the low nest. How many twigs are in the high nest?

  Draw six marks for the low nest. Match them with six for the high nest, then add three marks to the high nest.
]
#plate[
  #grid(columns: 3, align: left+horizon, column-gutter: 8pt, row-gutter: 8pt,
    [Low], chips(6), [],
    [High], chips(6), chips(0,b:3))
][The three extra twigs belong to the high nest.]

The high nest has $6 + 3 = 9$ twigs. If we want the number of twigs in *both* nests, we need another sum. The two nests have $6 + 9 = 15$ twigs in all.

== Check the size first

Fifty-eight people visit the pond in the morning and 26 other people come later. Will 70 visitor maps be enough if everyone gets one?

A quick *estimate* tells about how big a sum is. Try two easy numbers that are a little smaller. Even 50 and 20 make 70. We still have eight people and six people to count. The maps will run out.

#plate[
  #table(columns: 3, [Group],[Tens first],[Extra ones],
    [Morning],[50],[8],
    [Later],[20],[6],
    [In all],[70],[14])
][A first count of 70 leaves out fourteen people.]

#worked[Check a written sum][
  Kai wrote $58 + 26 = 74$. But 70 and 14 make 84. In the ones, $8 + 6 = 14$. Kai missed the new ten. The exact total is 84 visitors.
]

#practice[
+ There are 14 birds on the shore. Six of them are geese. Three new birds land. How many birds are there now?
+ Jo has eight postcards. Ari has five more than Jo. How many does Ari have? How many do the two have together?
+ In the morning a shop sells 37 maps. Later it sells 46. Use the tens to show why 63 is too small. Find the exact total.
+ A sign says “28 birds, 9 ducks.” Which question would you ask before adding those numbers?
+ Write a story for $18 + 6$ about two groups. Write another about one group that grows.
][
+ The six geese are among the first 14. Only three new birds join. The count goes 15, 16, 17. There are 17 birds.
+ Ari has eight to match Jo and five more, giving $8 + 5 = 13$. Count Jo's eight and Ari's thirteen. That gives $8 + 13 = 21$ postcards together.
+ Three tens and four tens already make 70. The seven and six ones give 13 more. Altogether the shop sold $70 + 13 = 83$ maps.
+ Ask “Are the ducks already in the 28 birds?” If yes, keep the total 28. If the nine ducks are a new group, add them. $28 + 9 = 37$ birds.
+ For two groups, 18 adults and six children visit the pond. For a growing group, 18 people are at the pond and six arrive. In both stories two of the six make 20 with 18. Four more give 24 people.
]

= The pond puppet show

Your class will tell a story about ducks. Four puppets are already on stage. Two more are behind the curtain. How many sticks do you need, one per puppet?

#plate[
  #image("../art/addition-curtain.svg",width:79%,alt:"Four duck puppets on stage between two curtains.")
][Count the puppets you can see. Remember the two waiting for their turn.]

Four on stage and two behind make six puppets. You need six sticks.

== Who needs a seat?

Each person listed needs one seat. The puppeteers stay on stage. No one is listed twice.

#plate[
  #table(columns:3,
    [Class], [Children], [Guests],
    [Willow], [26],[8],
    [Pine], [24],[7])
][Read across for a class. Read down for children or for guests.]

#worked[Willow's row][
  Add 26 and 8. Four of the eight join the 26 to make 30. Four more make 34. Save 34 seats for Willow.
]

== Plan the room

The room has 59 chairs ready. There are more chairs in the hall. Draw an empty box for the chairs you still need. Your question is “What do I add to 59 to seat everyone?”

The class also wants a paper ticket for each person who needs a seat. The printer has three packs of paper tickets. You can take any two whole packs.

#plate[
  #table(columns:3,
    [Pack A], [Pack B],[Pack C],
    [29], [36], [35])
][Find a pair that gives exactly one ticket per seat needed.]

== Make the curtain call

For the ending, clear the stage. Bring in ten duck puppets. There are two doors, one on each side. At least one duck must come in through each door. You decide how many use each door.

#plate[
  #partbar(3,7,[10 ducks],[3 left],[7 right])
][One plan for the ending. Swap the doors and the audience sees a different plan.]

Try the show with ten buttons. Slide each button onto the paper stage once. Start again with a different plan. Can you find every plan without missing one?

#practice[
+ How many seats does Pine need? How many do both classes need together, including guests?
+ Check your total a different way. Add the children first. Then add the guests.
+ How many chairs should you bring from the hall? Show the jumps and check the sum.
+ Which two packs give the exact number of tickets? What happens if you pick either of the other pairs?
+ There are six puppets ready. How many more are needed for the ending? Give each new one a stick.
+ Write every plan for the ten ducks to enter through the two doors. Explain why your list is complete.
+ Two extra guests arrive. You can exchange your ticket packs for a different pair. Choose a pair that will cover everyone. How many tickets will you have left?
][
+ Pine needs $24 + 7 = 31$ seats. Six of the seven take 24 to 30 and the last makes 31. With Willow's 34, the two groups need $34 + 31 = 65$ seats.
+ The two groups of children make $26 + 24 = 50$. The two groups of guests make $8 + 7 = 15$. The sum is $50 + 15 = 65$, matching the count by class.
+ From 59, jump one to 60 and five to 65. Bring six chairs. Check $59 + 6 = 65$.
+ A and B give $29 + 36 = 30 + 35 = 65$. A and C give $29 + 35 = 64$, one short. B and C give $36 + 35 = 71$, six extra.
+ The six puppets need four more to make ten. Make four new puppets and use four new sticks, since $6 + 4 = 10$.
+ Reading the left door first, the pairs are $1 + 9$, $2 + 8$, $3 + 7$, $4 + 6$, $5 + 5$, $6 + 4$, $7 + 3$, $8 + 2$ and $9 + 1$. The left door can take one through nine ducks. For each choice the rest must use the right door. Zero and ten would leave a door unused.
+ There are $65 + 2 = 67$ people to seat. Only B and C together give enough. Count from 67 to 70 in three jumps, then to 71 in one more. There are four tickets left.
]
