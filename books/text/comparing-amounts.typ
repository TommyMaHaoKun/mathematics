#import "../press.typ": *
#show: course.with("comparing-amounts", 5, 7, [A tray has cups and spoons. Is there a spoon for every cup?])
#start[You can count up to ten things. Read with a partner. Tear paper into big strips and squares to make two kinds of counters.][You will compare two groups by pairing, count how many more, read the signs for a comparison and find enough places for a picnic.]
#import "../harbor.typ": *

#let match-up(top,n,bottom,m,size:38pt) = {
  let items = range(calc.max(n,m)).map(i=>grid(rows:3,align:center+horizon,
    if i < n {sign(top,length:size)} else {box(width:size,height:size)},
    if i < calc.min(n,m){line(length:17pt, angle:90deg,stroke: 1.25pt+accent)} else {box(height:17pt)},
    if i < m {sign(bottom,length:size)} else {box(width:size,height:size)}))
  grid(columns: items.len(), column-gutter: 6pt, align:center+horizon,..items)
}

= A spoon for every cup

Mina is making a tray for a picnic. She has one job. Put a spoon beside each cup.

#plate[
  #toys("cup",4,size:52pt,gap:22pt)
  #v(.6em)
  #toys("spoon",4,size:44pt,gap:8pt)
][The cups take up more room. Are there more cups?]

Put a square of paper on the table for each cup. Put a strip down for each spoon. Try moving the strips under the squares.

#worked[Make pairs][
  #align(center)[#match-up("cup",4,"spoon",4)]
  Each cup gets one spoon. Each spoon finds one cup. No cup or spoon is left over.
]

#pagebreak(weak: true)
== Same number

When everyone has a partner and there are none left, the groups have the *same number*. We also say there are *as many* spoons as cups.

#plate[#match-up("cat",3,"fish",3,size:53pt)][Lunch for the cats]

Trace a line from each cat to its own fish.

#idea[Check both groups][Look for things without partners at the top and at the bottom.]

#practice[
+ Is there a fish for every cat? How do you know?
+ Make pairs for two guests. How many squares and strips did you use?
+ Put four strips in a pile. Put four squares in a line. Do they still make pairs?
+ A tray has one cup and one spoon. Can two groups of just one be equal?
][
+ Yes. Each cat has a different fish. There are three pairs and nothing is left over.
+ Two squares and two strips. Each guest needs one of each.
+ Yes. Take one strip at a time from the pile and move it under one square. The last square gets the last strip.
+ Yes. The cup and the spoon make one pair. Neither is left over.
]

= Who is waiting?

Five cats are ready for the picnic boat. Each cat needs one ticket.

#plate[#match-up("cat",5,"ticket",3,size:48pt)][Look at the last two cats.]

Mina can give three cats a ticket each. Two cats have no ticket. The group of cats has some left over. It has *more*.

#worked[Say it two ways][
  There are *more cats than tickets*.

  There are *fewer tickets than cats*.

  Touch the five cats as you say the first sentence. Touch the three tickets as you say the next one.
]

Put down three strips. Can you make a row of squares with more squares than strips? Keep the pairs together to show why.

#pagebreak(weak: true)
== Change the order

#plate[#match-up("ticket",3,"cat",5,size:47pt)][This time the tickets are at the top.]

The pairs look upside down. Which group still has some left over?

#idea[Look for the extras][Either group can have more. Start a sentence with the name of the group you want to talk about.]

#practice[
+ Say a sentence about the tickets. Use the word “fewer.”
+ Now give one more ticket to a waiting cat. Are there enough tickets yet?
+ Six cups and five spoons are on a tray. Which group has more? Which has fewer?
+ Make five strips. Put down fewer squares. Can your partner find a second answer?
][
+ There are fewer tickets than cats. Two cats have no partner.
+ No. The four tickets make four pairs. One cat still needs a ticket.
+ Cups. Pair five cups with five spoons. One cup is left. There are fewer spoons.
+ Four squares work. Three, two, one or no squares also work. With each answer at least one strip is left without a partner.
]

= A row can fool your eyes

Point to the row that reaches farther across the page.

#plate[
  #toys("shell",3,size:47pt,gap:92pt)
  #v(.7em)
  #toys("leaf",5,size:38pt,gap:0pt)
][Which row has more things?]

The shells are far apart. The leaves almost touch. To check, bring the shells closer. Keep every leaf.

#plate[#match-up("shell",3,"leaf",5,size:41pt)][Two leaves have no partner.]

#worked[A fair test][
  Mina counts each row. Three shells. Five leaves. The shells make the longer row, but there are more leaves.
]

#pagebreak(weak: true)
== What if one is huge?

#plate[
  #pair(sign("apple",length:104pt),toys("pear",3,size:43pt),gap:36pt)
][One big apple and three little pears]

Which fruit has the biggest picture? Which kind of fruit would give more children one fruit each? These questions ask for different things.

#idea[What are we comparing?][To count pieces of fruit, count a small pear once and a big apple once too.]

#practice[
+ Which has more pieces, the apple group or the pear group? Show the pairs.
+ Spread out four squares. Slide four strips close together. Which group has more pieces?
+ Make the shorter row have more pieces. Explain your trick.
+ A tray has one big pie and three tiny pies. Which tray holds more food if one tray gets the big pie and one gets the tiny pies? Do the counts tell you?
][
+ The pears. One pear goes with the apple, and two pears are left over.
+ Neither group has more. There are four pairs.
+ Try five squares close together and three strips far apart. Gaps add length but do not add pieces.
+ The counts tell you which tray has more pies. To compare the amount of food, you also need the sizes. You could weigh the pies on each tray.
]

= How many more?

The picnic boat carries seven people. Four want to wear a star. The other three wear a shell. Is that a fair picture?

#plate[
  #row(("star","star","star","star","shell","shell","shell"),size:41pt)
][Touch each badge. Check for seven.]

Do more people wear stars or shells? Match the badges. Then ask *how many more*.

#plate[#match-up("star",4,"shell",3,size:46pt)][Make a pair wherever you can.]

#worked[Count just the extras][
  Three pairs use three stars and all three shells. Only one star is left. There is *one more* star than shell. There is *one fewer* shell than star.
]

#pagebreak(weak: true)
== A gap you can see

Lay six squares in a row. Put two strips under the first two squares. Count the squares with no strip under them.

#plate[#match-up("square",6,"ring",2,size:42pt)][Here rings take the place of strips.]

The four squares without partners show the *difference*. Turn the paper around. Did the size of the difference change?

#practice[
+ Six leaves and four pears. Make pairs. How many more leaves are there?
+ How many fewer pears than leaves are there in that group?
+ Five boats and five flags. If each boat gets a flag, what is the difference?
+ Mina sees seven apples and two pears. She says there are seven more apples. Show her what to count again.
][
+ Two. Four leaves make pairs with the four pears. Two leaves have no partners.
+ Two fewer pears. The same two empty places show both comparisons.
+ Zero. Nothing is left over after you pair them.
+ Match two apples to two pears. Count only the apples without partners. Five apples are left. Seven counts all the apples.
]

= Give each boat a flag

Here is the flag box. Can every boat fly a flag?

#plate[#match-up("boat",5,"flag",3,size:50pt)][One flag goes on one boat.]

Mina wants the same number of boats and flags. She can bring new flags. How many should she bring?

#worked[Fill the empty places][
  The first three flags are in use. Boat four needs one flag. Boat five needs one too. Bring two flags.
  #align(center)[#match-up("boat",5,"flag",5,size:36pt)]
]

If two boats stay at the dock instead, how many boats would set sail? Could they all have a flag from the first box?

#pagebreak(weak: true)
== A different move

Put six squares in one row and four in another. Draw a little loop in the air around the two extras in the longer row.

#plate[
  #match-up("square",6,"square",4,size:35pt)
][Try moving one square from the top to the bottom.]

Now each row has five. The top lost one. The bottom gained one. One move closed a gap of two.

#practice[
+ Three boats sail with the three original flags. How many flags are left in the box?
+ Put down eight cups and five spoons. How many more spoons will make the numbers match?
+ Can you make them match by putting cups away? How many?
+ Move one square from a group of seven to a group of five. Count the new groups.
][
+ Zero. Each of the three boats took one flag.
+ Three. Five cups already have spoons. Cups six, seven and eight still need a spoon each.
+ Put three cups away. Five cups and five spoons make five pairs.
+ There are six squares in each group. Seven loses one and five gains one.
]

= Read a comparison

A mark can say “has the same number as.”

#plate[
  #grid(columns:3,gutter:18pt,align:center+horizon,
    toys("bird",3,size:31pt), text(size:30pt)[$=$], toys("shell",3,size:31pt))
][Three is equal to three. We write $3 = 3$.]

The two little lines say the counts match. What shall we write if one count is greater?

#plate[
  #grid(columns:3,gutter:12pt,align:center+horizon,
    toys("bird",4,size:31pt), text(size:32pt)[$>$], toys("shell",2,size:31pt))
][Four is greater than two. We write $4 > 2$.]

#idea[Two ends][The wide end of the sign is beside the greater number. The point is beside the smaller number. Start by reading the number on the left.]

#pagebreak(weak: true)
== Change sides

#plate[
  #grid(columns:3,gutter:12pt,align:center+horizon,
    toys("shell",2,size:31pt),text(size:32pt)[$<$],toys("bird",4,size:31pt))
][Two is less than four. We write $2 < 4$.]

#worked[Turn the sign][
  Lay two strips down to make a point. Put one square on the side with the point. Put five on the open side.

  Read the numbers from left to right. If one is on the left you have $1 < 5$. If five is on the left you have $5 > 1$. Either way, the point is by the one.
]

#practice[
+ Which mark goes between 2 and 5, in that order?
+ Say $7 > 4$ aloud. Draw dots to check.
+ Read $0 < 1$. What might the zero count?
+ Place a mark between 6 and 6. Why would a pointed sign go wrong?
][
+ $2 < 5$. Two is less than five. The point is by the two.
+ Seven is greater than four. Make four pairs and three extra dots.
+ Zero is less than one. Zero could count the pears on an empty plate. Put one pear on another plate to compare.
+ $6 = 6$. The groups pair up with no extras, so neither number gets the wide end.
]

= A path of numbers

Trace this path from left to right. Say each number as you touch its mark.

#plate[#track(range(11),dots:(3,7))][Find 3 and 7 on the path.]

Which number comes first? The numbers here grow by one every time you step to the right. The number farther to the right is greater.

#worked[How far apart?][
  Start on 3. Step to 4, then 5, then 6, then 7. You made four steps. Use your fingers to keep track of the steps.

  #align(center)[#track(range(3,8),width:75%, dots:(0,4))]
  There are five marks but just four spaces to cross. Seven is four more than three.
]

#pagebreak(weak: true)
== A number in the middle

#plate[#track(range(11),dots:(4,8))][First put a finger on 4. Then one on 8.]

Can you find a number greater than 4 and less than 8? Look at the marks between your fingers.

#idea[Keep both promises][Five, six and seven all fit. Eight does not. Our number must be smaller than eight.]

#practice[
+ Which is greater, 9 or 6? Write a comparison that starts with 6.
+ How many steps take you from 6 to 9?
+ Start at 5 and move two steps left. Write the new number and compare it with 5.
+ Find all the whole numbers greater than 2 and less than 5. How did you check you found them all?
][
+ Nine lies farther right. Write $6 < 9$.
+ Three. The steps land on 7, 8 and 9.
+ You land on 4 and then 3. The number 3 is less than 5, so $3 < 5$.
+ Three and four. Visit each mark after 2 and stop before 5. No mark is skipped.
]

= Put the boxes in order

Three people packed fruit for the picnic. Look inside each box. Can you put the boxes in order from fewest pieces to most?

#plate[
  #table(columns: (auto,auto),align:(left,left),[Mina],toys("apple",5,size:34pt),[Bo],toys("pear",3,size:34pt),[Ana],toys("apple",6,size:34pt))
][Count each piece once.]

#worked[Choose the first box][
  Bo has three pieces. Mina has five. Ana has six. Three comes before both five and six on the number path. Bo’s box goes first.

  Compare the two boxes left. Five is less than six. Put Mina’s next and Ana’s last.
]

#plate[#track(range(8),dots:(3,5,6),width:85%)][Trace from 3 to 5 to 6.]

#pagebreak(weak: true)
== A box stays closed

A fourth box has more fruit than Bo’s box, but fewer pieces than Mina’s box. Can you find its count without opening it?

#plate[
  #row((badge(3,size:35pt),sign("blank",length:39pt),badge(5,size:35pt)),gap:17pt)
][Which whole number fits?]

Only four fits. If we knew only that it had more than three, a lot of answers would work.

#practice[
+ Name the three open boxes from most fruit pieces to fewest.
+ Which open box would tie with a new box of five pears?
+ Bo has fewer pieces than Mina. Mina has fewer than Ana. What do you know about Bo and Ana even with the boxes closed?
+ Make three piles with two, six and four squares. Order them. Now put one square on each pile. Did the order change?
][
+ Ana, Mina, Bo. The counts go 6, 5, 3.
+ Mina’s. Five pears and five apples have the same count.
+ Bo has fewer than Ana. On a number path you would pass Mina’s count on the way from Bo’s count to Ana’s.
+ Two, four, six becomes three, five, seven. Adding one to all three keeps the order because all three move the same step.
]

= Seats at the picnic

Two boats arrive. Each person needs one seat and one cup. Use a paper square for each person and a strip for each seat.

#plate[
  #table(columns: (auto,auto),align:(left,left),
    [First boat],toys("ticket",4,size:33pt),
    [Next boat],toys("ticket",3,size:33pt))
][Each ticket stands for one person.]

There are two tables. Each table has three seats.

#plate[
  #grid(columns:2,gutter:22pt,..range(2).map(j=>block(stroke:1pt+muted,inset:6pt)[#toys("ring",3,size:37pt)]))
][One ring on a table plan stands for one seat.]

#worked[Find room][
  Put three people at the first table. Seat three at the other. One person is still standing. You need one extra seat. Check by comparing 7 with 6.
]

#pagebreak(weak: true)
== Set the tables

Find enough cups for all the people who arrived. Here is the whole tray.

#plate[
  #grid(columns:4,gutter:4pt,..range(8).map(i=>sign("cup",length:38pt)))
][Count the cups after the guests are seated.]

A friend brings five spoons. The guests will all need a spoon when the soup comes.

#practice[
+ How many guests are at the picnic? How do you know?
+ Compare the number of cups on the tray with the number of guests. Use a sign. What can stay on the tray?
+ How many more spoons do you need to serve the soup to everyone together?
+ A guest brings one more friend. Use the extra seat from the plan and the original tray of cups. Do you have enough seats? Enough cups? What must you change?
][
+ Seven. Count four tickets in the first row, then count on three more.
+ $8 > 7$. Give each guest one cup. One extra cup stays on the tray.
+ Two. Five of the seven guests can get spoons now. Two people would be waiting.
+ Now there are eight people. The seven seats leave one person standing. Add one seat. The eight cups are just enough. You will need eight spoons too, three more than the first five.
]
