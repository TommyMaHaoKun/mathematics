#import "../press.typ": *
#show: course.with("natural-numbers", 8, 10, [One lantern hangs on every hook from 0 through 9. How many lanterns light the path?])
#start[You can count to 100, read two-digit numbers, add and subtract small amounts, and count by twos and fives.][You will count groups in different ways, explain why patterns last, and design a lantern walk with no lights left over.]

#let hooks(lo, hi, lit: ()) = grid(
  columns: hi - lo + 1, gutter: 1.8pt,
  ..range(lo, hi + 1).map(i => {
    let on = lit.contains(i)
    rect(width: 1.54em, height: 1.55em, radius: 3pt, inset: 0pt,
      stroke: if on { 1.4pt + accent } else { 0.65pt + muted },
      fill: if on { wash } else { white },
      align(center + horizon, text(fill: if on { accent } else { ink }, weight: if on { "bold" } else { "regular" }, str(i))))
  })
)
#let spots(n, open: false, r: 5pt) = grid(
  columns: n, column-gutter: 3pt,
  ..range(n).map(i => circle(radius: r, fill: if open { white } else { accent },
    stroke: if open { 1.35pt + rust } else { 1.35pt + accent }))
)
#let boards(w, h, special: (x, y) => false, side: 13pt) = grid(
  columns: w, gutter: 1.9pt, ..range(w * h).map(i => {
    let x = calc.rem(i, w)
    let y = calc.quo(i, w)
    let marked = special(x, y)
    rect(width: side, height: side, radius: 1pt,
      fill: if marked { white } else { accent },
      stroke: if marked { 1.15pt + rust } else { 0.65pt + accent })
  })
)
#let tray(n, per: 10) = rect(inset: 4pt, radius: 3pt, fill: wash, stroke: 0.8pt + muted,
  grid(columns: per, column-gutter: 3pt,
    ..range(per).map(i => circle(radius: 4pt,
      fill: if i < n { accent } else { white },
      stroke: if i < n { 1pt + accent } else { 0.8pt + muted }))))

= A hook numbered zero

Along a path, each hook holds one lantern. The first hook is marked 0. The last is marked 9. Every hook in between has a lantern too. How many lanterns should we carry to the path?

Put a finger on the first hook. Say “one.” Move along, saying one new counting word for each hook. What word do you say at the end?

#plate[
  #hooks(0, 9)
][The labels tell you where to hang the lights. Count the boxes to find out how many you need.]

You say “ten.” The label 0 belongs to a real hook. Now take every lantern down. How many lights are still hanging? This time the answer really is zero.

#idea[The natural numbers][
  We use $0, 1, 2, 3, 4, dots$ to tell how many things are in a group. These are the *natural numbers* in this book. Some books start at 1. We include 0 so we can count an empty group.
]

== One more

Place four buttons on a table. Add one button. You have made the *next* number after 4. Mathematicians call 5 the *successor* of 4. Each natural number has just one successor.

#plate[
  #grid(columns: (auto, auto, auto), column-gutter: 9pt, row-gutter: 5pt, align: center + horizon,
    spots(4), [$+ 1 ->$], grid(columns: 2, column-gutter: 3pt, spots(4), spots(1, open: true)),
    [$4$], [], [$5$])
][The open circle is the button you added.]

You can undo that step by taking one away. Every natural number except 0 has a number just before it. What could you take away from an empty group?

== Could the path go on forever?

Our path ends at 9. We could add another hook and write 10 on it. Imagine someone hands you a card with what they think is the largest natural number. Add 1 to the number on the card. You have a larger number!

This works for any card. The list of natural numbers has a first member, 0, and no last member. The three dots in our list mean “keep going.”

#worked[Only part of the path][
  Hang flags on hooks 4 through 9, including both ends. There are $9 - 4 = 5$ short walks from one hook to the next. We need a flag at the start as well as one after each walk. That makes $5 + 1 = 6$ flags.

  #align(center, hooks(4, 9, lit: (4, 9)))

  Check by counting the labels aloud. We say six numbers.
]

#practice[
+ Draw the hooks from 0 through 6. Hang one light on each. How many lights are there?
+ Write the neighbors of 69. Which one is its successor? What changes if you start with 0?
+ How many signs will cover hooks 12 through 20, including both ends? Explain why the difference alone misses a sign.
+ Lea says 999 is the largest number she can write with three digits. Sam says 999 is the largest natural number. Who is right?
][
+ The labels are $0, 1, 2, 3, 4, 5, 6$. You drew seven hooks, so you need seven lights.
+ One less gives 68 and one more gives 70. The successor is 70. From 0 you can go on to 1, but there is no earlier natural number.
+ From 12 to 20 there are $20 - 12 = 8$ gaps. Count the first hook as well as the eight you reach after crossing gaps. That gives nine signs.
+ Lea is right. Each place already has the largest digit, 9. Sam can add 1 to get 1,000. The extra digit is allowed when we name a natural number.
]

= A pocket full of tens

Sorting buttons one at a time is slow work. A tray has ten spaces. As soon as you fill a tray, put it aside. You can count a whole tray by saying one word, “ten.”

#plate[
  #grid(rows: 3, row-gutter: 6pt, tray(10), tray(10), tray(6))
][Two full trays and six more buttons. Count 10, 20, then 21 through 26.]

The number 26 uses two *digits*. There are ten digits, from 0 through 9. A digit's place tells you what it counts. In 26, the 2 counts tens. The 6 counts ones.

== Trade without losing a button

Slide one button into each of the four empty spaces. Now all three trays are full. You could write “2 tens and 10 ones,” but ten ones fill another tray. We write 30. The 0 tells us that there are no loose ones.

What if there are ten full trays? Pack them into one case. A case holds ten tens, or one hundred buttons. Now we have places for hundreds, tens and ones.

#plate[
  #table(columns: 3, align: center,
    [Hundreds], [Tens], [Ones],
    [1], [0], [6],
    [1], [6], [0],
    [6], [0], [1])
][Read down the table. The digit 6 is worth six, sixty, then six hundred.]

#worked[An open case][
  Count 1 case, 12 more trays and 3 loose buttons. Ten trays make a second case. That leaves 2 trays and 3 loose buttons. The count is 223. Check with $100 + 120 + 3$.
]

== A chain of trades

How can just one button change three digits? Start with 199. Draw a box for a case, a line for each tray and a dot for each loose button. Add a dot. Cross off ten dots and draw a line. Count the lines!

#plate[
  #table(columns: 4, align: center,
    [Step], [Cases], [Trays], [Loose],
    [Start], [1], [9], [9],
    [Add 1], [1], [9], [10],
    [Trade ones], [1], [10], [0],
    [Trade tens], [2], [0], [0])
][The last three rows all hold 200 buttons.]

Try the trades backward. From 200, open one case and empty one of its trays. You now have 1 case, 9 trays and 10 loose buttons. Give one button away and you are back at 199.

#practice[
+ Write the number made by 4 trays and 7 loose buttons. Then write the number made by 4 cases and 7 loose buttons.
+ Show two ways to pack 83 buttons if you may leave a full tray's worth loose.
+ There are 2 cases, 9 full trays and 8 loose buttons. Six buttons arrive. Explain each trade.
+ A card reads 505. How many full trays can you fill if you unpack every case? Explain what happens to each 5.
][
+ Four tens and seven ones give 47. Four hundreds, zero tens and seven ones give 407. The 0 keeps the 4 in the hundreds place.
+ Take 8 trays and 3 loose buttons. Empty a tray to make 7 trays and 13 loose buttons. Both give 83 because you traded one ten for ten ones.
+ The ones now total $8 + 6 = 14$. Pack a tray and leave 4 loose. The ten trays now fill another case. There are 3 cases, no full trays outside them and 4 loose buttons, or 304.
+ The first 5 counts cases. Each holds ten trays, giving 50 full trays. The last 5 counts loose buttons. They fill half of one more tray, so the answer stays 50.
]

= The first possible number

Find the first hook with a number greater than 4. Would you choose the same one if the sign said “at least 4”?

#plate[
  #grid(columns: 1, row-gutter: 6pt, align: center,
    [Greater than 4], hooks(1, 8, lit: (5, 6, 7, 8)),
    [At least 4], hooks(1, 8, lit: (4, 5, 6, 7, 8)))
][The darker frames show every hook in this row that fits the words.]

The first sign makes you pass 4 and stop at 5. The second lets you stop at 4 itself. Point to every hook that fits both signs.

== Comparing counts

Give each of five children one of seven flags. Every child has a flag. Two flags are still in your hand. We say $5 < 7$ (“five is less than seven”) or $7 > 5$ (“seven is greater than five”). The narrow end points to the smaller count.

If there are exactly as many flags as children, they match with none left on either side. Write $5 = 5$. The sign $<=$ allows either a smaller count or the same count. So $5 <= 5$ and $5 <= 7$ are both true.

#worked[Does a 9 win every time?][
  Compare 298 and 302. The 9 looks big. Look first at the hundreds. Even with all nine ones in place, 299 is still one short of 300. So every number in the 200s comes before 302. We write $298 < 302$.
]

Line up the ones places. Compare from the largest place down. At the first difference, the larger digit wins. A hundred beats 9 tens and 9 ones. A ten beats 9 ones.

== A search that will end

Which natural numbers are greater than 16 and less than 21? Start at 17 and stop just before 21. Your list is 17, 18, 19, 20. Its *least* number is 17 and its *greatest* is 20.

Now remove the upper limit. The list of numbers greater than 16 keeps going, yet 17 is still the first.

#idea[Finding a least number][
  Every group of natural numbers with at least one member has a least member. Pick any member, say 53. Check from 0 upward. You will meet a member by the time you reach 53, even if the group goes on forever. The first one you meet is the least.
]

What if you want a natural number greater than 7 and less than 8? There is no step between 7 and its successor. This group is empty. It has no least member.

#practice[
+ Put 308, 83, 380 and 303 in order from least to greatest.
+ List every natural number that is at least 6 and less than 10. Change one word or phrase to include 10.
+ What is the least natural number ending in a 4 that is greater than 96? How do you know you skipped no choice?
+ Consider all natural numbers smaller than 3. Then consider all natural numbers greater than 3. Which groups have a least member? Which have a greatest?
][
+ The order is $83 < 303 < 308 < 380$. Only 83 has no hundreds. In the 300s compare tens, then ones.
+ The list is 6, 7, 8, 9. Say “at most 10” in place of “less than 10.” Now 10 fits too.
+ The last choice in the 90s is 94, which is too small. The first number in the next ten ending in 4 is 104. The numbers 97 through 103 all end in other digits.
+ The first group is 0, 1, 2. Its least is 0 and greatest is 2. The second starts at 4, its least. Each member has a larger neighbor still in the group, so there is no greatest.
]

= A quick way to add

You collect 8 lanterns from a shed, 5 from a porch and 2 from a tree. Can you get the total without counting on five steps from 8?

#plate[
  #grid(columns: 3, column-gutter: 12pt, row-gutter: 5pt, align: center,
    [Shed], [Porch], [Tree], spots(8), spots(5, open: true), spots(2))
][Slide the two solid groups together in your mind. How many make a full tray?]

Combine the 8 and the 2 first. Ten and five make 15. We changed the order in which we picked up the groups. Each lantern still made the trip exactly once.

== Which groups go together first?

Parentheses are a way to say “do this part first.” Try adding #box[$6 + 4 + 3$] with the two choices below.

#plate[
  #table(columns: 2, align: center,
    [First two], [Last two],
    [$(6 + 4) + 3$], [$6 + (4 + 3)$],
    [$10 + 3$], [$6 + 7$],
    [$13$], [$13$])
][In both columns the same three groups go into the cart.]

#idea[Two freedoms when adding][
  You may swap two groups. You may also keep the groups in order and change which ones you put together first. Both moves keep the total as long as you count each thing exactly once.
]

== A tray with one space left

For $29 + 16$, imagine 29 buttons in three trays. Can you fill the last space with a button from the 16?

#worked[Make the next ten][
  Split 16 into 1 and 15. Put the 1 with the 29.

  $ 29 + (1 + 15) = (29 + 1) + 15 $
  $ 30 + 15 = 45 $

  If you wrote $30 + 16$, you used one button twice. Move a real button to see why the second group must shrink.
]

== Do the moves always work?

Adding two natural numbers always gives another natural number. Adding 0 changes nothing.

Taking away has its own rules. Try $(9 - 4) - 2$. Taking away 4 then 2 leaves 3. Now try $9 - (4 - 2)$. Taking away just 2 leaves 7. The parentheses matter!

#practice[
+ Put the groups in a helpful order to add $7 + 6 + 3 + 4$. Show the pairs you chose.
+ A friend changes $48 + 27$ to $50 + 27$. Keep the 50 and repair the rest. Find the sum.
+ You count 12 lanterns along the east wall and 9 along the north wall. One corner lantern is on both walls. How many different lanterns did you count?
+ Try $(8 - 3) - 1$ and $8 - (3 - 1)$ with counters. Describe what happens in each.
][
+ Pair 7 with 3, and 6 with 4. The two tens give 20. Each group appears once.
+ Move 2 from 27 to 48. That leaves 25. The sum is $50 + 25 = 75$.
+ Adding gives 21 counts. The corner contributed two of them. Take away one extra count to get 20 different lanterns.
+ In the first you take away 3 and then 1, leaving 4. In the second you work out $3 - 1 = 2$ and take away just 2, leaving 6.
]

= Rows turn sideways

Line up twelve things in three equal rows. Look along the rows. Now turn your head and look down the columns. What changed?

#plate[
  #grid(columns: 3, column-gutter: 17pt, row-gutter: 6pt, align: center + horizon,
    boards(4, 3), [$=$], boards(3, 4),
    [$3 times 4$], [], [$4 times 3$])
][Read $3 times 4$ as “three rows of four.” Turn the sheet to trade rows for columns.]

Three rows of four give $4 + 4 + 4 = 12$. Four rows of three give $3 + 3 + 3 + 3 = 12$. A turn keeps every tile in the rectangle. That is why swapping the two numbers in a multiplication keeps the same *product*, or answer.

== More ways to make twelve

Could you use all twelve tiles in two rows? In one? Try five rows. Stop if you run out of tiles before the rows are equal.

#plate[
  #grid(columns: 2, column-gutter: 15pt, row-gutter: 9pt, align: center + horizon,
    boards(12, 1), [$1 times 12$],
    boards(6, 2), [$2 times 6$],
    boards(4, 3), [$3 times 4$])
][Count each shape once, whichever way it faces.]

Could the shorter side be 4 or more? Both sides would need at least four tiles. That takes at least 16 tiles. So the shorter side can only be 1, 2 or 3.

#idea[Factors][
  Two numbers that multiply to give 12 form a *factor pair* of 12. Read both sides of each rectangle to get all the factors, 1, 2, 3, 4, 6 and 12.
]

== Cut a big rectangle in two

Cover the last three columns with a card. How many tiles can you see? Now hide the first five columns instead.

#worked[Eight in each row][
  #align(center, boards(8, 5, special: (x, y) => x >= 5))

  Count solid tiles by fives to get 25. Count outline tiles by threes to get 15. Put the parts together.

  $ 5 times 8 = (5 times 5) + (5 times 3) = 40 $
]

One row of eight gives 8. Zero rows of eight give 0.

#practice[
+ Draw two ways to arrange 10 tiles in equal rows. Label the sides.
+ Split six rows of seven into six rows of five and a second piece. Find the total using your split.
+ Find all the factor pairs of 16. When can you stop?
+ Can seven tiles make a rectangle with both sides at least 2? Explain how you know.
][
+ One row of ten and two rows of five use all ten. The side lengths give $1 times 10$ and $2 times 5$.
+ The second piece has two tiles in each of six rows. Six fives make 30 and six twos make 12. In all there are 42 tiles.
+ The pairs are 1 and 16, 2 and 8, 4 and 4. Three rows of five leave a tile. A shorter side of 5 or more would require at least $5 times 5 = 25$ tiles.
+ No. Two rows of three leave one over. Two rows of four need eight. A shorter side of three or more would need at least nine tiles. Only a single row works, up to a turn.
]

= When boxes fill up

Seventeen little lights are ready to travel. Each box holds five. Pack as many full boxes as you can. Does that tell you how many boxes to take?

#plate[
  #grid(columns: 4, column-gutter: 8pt, tray(5, per: 5), tray(5, per: 5), tray(5, per: 5), tray(2, per: 5))
][Three full boxes and two lights in the last box. To carry every light, take four boxes.]

The full boxes use $5 + 5 + 5 = 15$ lights. There are $17 - 15 = 2$ left. A number sentence lets us check the whole packing job.

$ 17 = (3 times 5) + 2 $

The number of full boxes is the *quotient*. The number left over is the *remainder*. We divided 17 by 5.

== When should we stop?

Could you write $17 = (2 times 5) + 7$? Yes, the total works. But seven more lights would fill another box. We have stopped early. Try four full boxes. You would need 20 lights, three more than you have.

#idea[One last check][
  Use a box size of at least 1. The remainder must be smaller than the box size. It can be 0. With boxes of five the only possible remainders are 0, 1, 2, 3 and 4.
]

Think of adding a light at a time. After four spare lights, the next one fills the box. The count of spares goes back to zero.

#plate[
  #table(columns: 6, align: center,
    [Lights], [13], [14], [15], [16], [17],
    [Full boxes], [2], [2], [3], [3], [3],
    [Spare], [3], [4], [0], [1], [2])
][Read down a column to check a packing. Read across the last row to see the count restart.]

== Find the last safe step

For bigger counts, skip ahead in equal steps. Stop on the last step that fits. Every earlier stop leaves room for another full step. Every later one goes too far. There is just one stopping place.

#worked[A ribbon cut into sixes][
  You have 32 inches of ribbon. Cut pieces 6 inches long. Count 6, 12, 18, 24, 30. The next step lands at 36.

  Five pieces use 30 inches. The leftover is 2 inches. Check that $32 = (5 times 6) + 2$ and $2 < 6$.
]

Sometimes a calculation takes you outside the natural numbers. If one cake is shared equally by two friends, each gets half a cake. There is no natural number halfway between 0 and 1. The answer depends on what you can split and what you are counting.

#practice[
+ Pack 23 counters into boxes of four. Give the quotient and remainder. How many boxes carry them all?
+ Lee writes $31 = (4 times 6) + 7$ for division by 6. Finish the job.
+ You have 3 lights and boxes of eight. How many full boxes can you make? What is the remainder?
+ A box holds 7. Four boxes are full and fewer than 7 lights are loose. Find the least and greatest possible totals.
+ Why would a box that holds zero lights ruin our method of counting by equal steps?
][
+ Five boxes hold 20. Three counters remain, fewer than four. The quotient is 5 and the remainder is 3. Six boxes carry them all.
+ The seven spare items fill another box and leave one. Now #box[$31 = (5 times 6) + 1$]. The remainder is smaller than 6.
+ Even one full box needs eight lights, so there are zero full boxes. All three lights remain. The check is $3 = (0 times 8) + 3$.
+ The four boxes hold 28. You may have from zero through six loose lights, so the totals run from 28 through 34.
+ You would count 0, 0, 0 and stay in place forever. Even a single light would never fit. We cannot divide by 0.
]

= Partners for everyone?

Pair up the shoes at a door. Ignore colors and sizes for a moment. With eight shoes there are four pairs. With nine there is a shoe that needs a partner.

#let pairs(n, extra: false) = grid(
  columns: n + if extra { 1 } else { 0 }, column-gutter: 5pt, align: center + horizon,
  ..range(n).map(i => rect(inset: 4pt, radius: 8pt, stroke: 0.75pt + muted, spots(2))),
  ..if extra { (spots(1, open: true),) } else { () })

#plate[
  #grid(columns: 2, align: left + horizon, gutter: 10pt,
    [8], pairs(4), [9], pairs(4, extra: true))
][A loop holds a pair. The open circle still needs a partner.]

A count that fits into pairs exactly is *even*. If one is left over, the count is *odd*. These are the two possible remainders when you divide by 2.

Zero is even. There are zero complete pairs and zero left over. The next number, 1, is odd. Add a partner and you get 2, which is even. Add one again and you start another pair. The two kinds take turns.

== Is 347 odd?

Every full tray of ten fits into five pairs. Every case of a hundred fits into pairs too. Only the loose ones decide whether anyone is left out. Seven leaves one out. So 347 is odd.

#idea[Look at the last digit][
  The even endings are 0, 2, 4, 6 and 8. The odd endings are 1, 3, 5, 7 and 9. This shortcut works however long the number is, because all the tens already have partners.
]

== Two lonely shoes meet

Make groups of five and seven shoes. Keep the pairs together and slide the two single shoes side by side.

#plate[
  #grid(columns: 3, align: center + horizon, gutter: 10pt,
    pairs(2, extra: true), [$+$], pairs(3, extra: true))
][The two open circles make the last pair. Nothing is left over.]

This argument works for any two odd groups. Each brings one loose shoe. Together they bring exactly one new pair. The sum of two odd numbers is even.

#worked[Can both teams have odd sizes?][
  Split 17 children into two teams. Two odd teams would give an even total. Two even teams would give only pairs. Since 17 is odd, one team must be odd and one even. For example, 9 and 8 work.
]

== A product without multiplying

Is $24 times 37$ even? Make 24 rows of 37. Pair row 1 with row 2, row 3 with row 4 and so on. Each tile has a partner above or below it. The product is even.

#practice[
+ Sort 100, 109, 280 and 63 into even and odd. Explain your test.
+ Without adding, decide whether $75 + 44 + 19$ is even or odd. Show how the loose ones pair up.
+ Can you draw three rows of five and pair every tile? Use what you see to predict the product of any two odd numbers.
+ Place 13 stones in a bag. On each turn take out two or put in two. Could you end with an empty bag?
][
+ The last digits 0 and 0 put 100 and 280 in the even group. The digits 9 and 3 put 109 and 63 in the odd group. Every ten already makes pairs.
+ The 75 and the 19 bring one loose item each. Those two make a pair. All of 44 is paired, so the total is even.
+ Pair the first two rows together. In the last row, four tiles pair up and one is left. For any odd number of rows, one row remains after pairing rows. If that row has odd length it leaves one tile. Odd times odd is odd.
+ The count starts odd. Adding or removing a pair leaves the count odd, turn after turn. An empty bag has zero stones, an even count, so you cannot end there.
]

= A border on two sides

Make a square of tiles, three tiles along each side. Now grow it into a square with four tiles along each side. Keep the old square in one corner. How many more tiles do you need?

#plate[
  #grid(columns: 3, align: center + horizon, column-gutter: 15pt, row-gutter: 8pt,
    boards(3, 3, side: 18pt), [$->$],
    boards(4, 4, special: (x, y) => x == 3 or y == 3, side: 18pt),
    [$3 times 3$], [], [$4 times 4$])
][Trace the new tiles from the top right to the bottom left. Count the bend just once.]

Three new tiles run down beside the old square. Four more cross the bottom, including the corner. The new band has $3 + 4 = 7$ tiles. Check the totals. The old square has 9 tiles and the new one has 16. Sure enough, $9 + 7 = 16$.

Why might someone answer 8? They see four on each edge. Slide one finger down the right edge and another across the bottom from the left. Your fingers meet on the same tile!

== The next band

#plate[
  #grid(columns: 4, align: center + horizon, column-gutter: 14pt, row-gutter: 7pt,
    ..range(2, 6).map(n => boards(n, n, special: (x, y) => x == n - 1 or y == n - 1)),
    [$1 + 2$], [$2 + 3$], [$3 + 4$], [$4 + 5$])
][Each new band has one more tile in each arm than the band before it.]

Three, five, seven, nine. Each band has two more tiles than the last. Why is its size always odd?

Match the right arm with the bottom arm. Each is as long as the old side, so the tiles pair up. The corner stands alone. This works for a square of any size.

#idea[Square numbers][
  Multiply a natural number by itself to get a *square number*. The first six are 0, 1, 4, 9, 16 and 25. The empty start counts as $0 times 0$.
]

== Adding odd numbers

Start with one tile. Add three, then five, then seven. Count the square four tiles across in two ways.

$ 1 + 3 + 5 + 7 = 4 times 4 $

#worked[The first six odd numbers][
  Each new band grows the side by one tile. The first tile and five more bands make a side of six. So

  $ 1 + 3 + 5 + 7 + 9 + 11 = 6 times 6 = 36. $

  Check by pairing the ends. Three pairs each make 12.
]

#practice[
+ How many new tiles grow a square of side 5 to one of side 6? Show two counts.
+ You have 30 tiles. Make the largest square you can. How many are left? How many more would complete the next square?
+ Which square grows by a band of 15 tiles? Draw the arms and the corner.
+ Find the sum of the first ten odd numbers. Explain how you know without listing all ten.
][
+ Beside the old square put 5 tiles, then 6 across the bottom. That gives 11. Or take the old count of 25 away from 36 to get 11.
+ A side of 5 uses 25 tiles and leaves 5. A side of 6 needs 36, which is 6 more than 30. Even bigger squares need still more.
+ Save one tile for the corner. Split the other 14 into two arms of 7. The old square has side 7 and the new one has side 8. Check that $49 + 15 = 64$.
+ The first tile makes a square of side 1. Each next odd number adds a band and grows the side by 1. Ten odd numbers make a side of 10, so the sum is $10 times 10 = 100$.
]

= Turning the stairs around

A row of one light sits above a row of two. Each row below holds one more light. Stop at a row of five. How many lights will you need for this staircase?

#let stairs(n, sideways: false, side: 14pt) = grid(
  columns: n, gutter: 1.9pt,
  ..range(n * n).map(i => {
    let x = calc.rem(i, n)
    let y = calc.quo(i, n)
    let visible = if sideways { x >= y } else { x <= y }
    if visible { boards(1, 1, side: side, special: (a, b) => sideways) } else { box(width: side, height: side) }
  }))
#plate[
  #grid(columns: 3, align: center + horizon, column-gutter: 17pt,
    stairs(5), [$+$], stairs(5, sideways: true))
][Make a second staircase. Turn it upside down so that its longest row is at the top.]

Try this with two colors of paper squares. Push the two staircases together, row by row. Start with one solid square and five outline squares. What happens in the next row?

#plate[
  #grid(columns: 2, align: center + horizon, column-gutter: 20pt,
    boards(6, 5, side: 18pt, special: (x, y) => x > y),
    grid(rows: (18pt,) * 5, row-gutter: 1.9pt, align: center + horizon, [$1 + 5$], [$2 + 4$], [$3 + 3$], [$4 + 2$], [$5 + 1$]))
][Each time the solid part gains a tile, the outline part loses one. Each row has six.]

The rectangle has five rows of six, or 30 tiles. It holds two equal staircases. One staircase must have half of 30, which is 15. Check by adding $1 + 2 + 3 + 4 + 5$.

== Would a taller staircase work?

Imagine ten rows. The top has one tile from the first staircase and ten from its partner. The next has two and nine. The total stays at eleven as we go down. The rectangle has ten rows of eleven.

#worked[Ten rows of lights][
  The two staircases together need $10 times 11 = 110$ lights. Half of 100 is 50 and half of 10 is 5. One staircase needs 55 lights.

  Another check uses the ends. Pair 1 with 10, 2 with 9, 3 with 8, 4 with 7, and 5 with 6. Five pairs of eleven make 55.
]

What if the height is odd? In a single list from 1 to 5, pairing the ends leaves a 3 in the middle. Two copies still fit together perfectly.

#idea[Two staircases make a rectangle][
  Count the rows. Make the width one more than that count. Multiply the height by the width. Take half to get the number of tiles in one staircase.
]

The staircase counts begin 1, 3, 6, 10, 15. They are also called *triangular numbers*. If you center each row of dots above the next, the dots form a triangle.

#plate[
  #grid(columns: 3, align: center + bottom, column-gutter: 24pt,
    ..range(3, 6).map(n => grid(columns: 1, row-gutter: 3pt, align: center, ..range(1, n + 1).map(k => spots(k)))))
][The outer sloping edges change, but each row keeps its dots.]

#practice[
+ A staircase has six rows, starting with one light. Use a double staircase to find the total.
+ A staircase of six rows gains a seventh row. Use your first answer to find the new total. Then check with a rectangle.
+ Find $1 + 2 + 3 + 4 + 5 + 6 + 7$ by pairing the ends. What happens to the middle number?
+ A square has five rows of five. Remove a staircase of five rows from one corner. Describe and count the piece left over.
][
+ Two copies have six rows of seven, or 42 lights. Half of that is 21.
+ Add the new row of seven to 21 to get 28. Seven rows of eight give 56, and half of 56 is 28.
+ The pairs are 1 and 7, 2 and 6, 3 and 5. They give three eights, or 24. Include the unpaired 4 once to get 28.
+ The rows left over have lengths 4, 3, 2, 1 and 0. That makes a staircase of four rows with 10 tiles. Check that $15 + 10 = 25$.
]

= Packs of three and five

A shop sells lights in sealed packs of three and five. You can buy as many packs of each kind as you like. Can you buy exactly seven lights? How about eight? Use coins as lights and draw a loop around each pack.

#let pack(n) = rect(radius: 3pt, inset: 4pt, stroke: 0.85pt + muted,
  spots(n, open: n == 5, r: 4pt))
#let packs(..ns) = grid(columns: ns.pos().len(), column-gutter: 5pt, ..ns.pos().map(pack))
#plate[
  #grid(columns: 2, align: left + horizon, gutter: 10pt,
    [6], packs(3, 3),
    [8], packs(3, 5),
    [9], packs(3, 3, 3),
    [10], packs(5, 5))
][Read the loops to find a shopping list for each total.]

To make seven you could try using just threes. You get 3, then 6, then 9. You skip 7. Try using a five. That leaves 2 to find, too few for either pack. Two fives are already too much. We have tried every choice for the number of fives, so seven is impossible.

== The trail from eight

Eight, nine and ten stand in a row. Add a pack of three to each of them. You have just made eleven, twelve and thirteen. What comes next?

#plate[
  #table(columns: 4, align: center,
    [Start], [Add 3], [Add 3], [Add 3],
    [8], [11], [14], [17],
    [9], [12], [15], [18],
    [10], [13], [16], [19])
][Read across for a shopping trip. Read down for a run of neighbors.]

The rows can go on for as long as you want. Each new column starts just after the previous column ends. Every count from 8 on will have a place.

#worked[An order for 26][
  Walk backward in steps of three until you land on 8, 9 or 10.

  $ 26 -> 23 -> 20 -> 17 -> 14 -> 11 -> 8 $

  Make 8 with a three and a five. Bring back the six threes you removed. In all you need seven threes and one five. Check that $21 + 5 = 26$.
]

== What if we missed a number?

Imagine there is a first impossible order at or above 8. Call it the missing order. It must be at least 11 because we made the first three totals.

Take 3 from that order. You land on an earlier number that is still at least 8. We can make that earlier number because the missing order was the *first* impossible one. Add one pack of three. You have just made the missing order!

Our guess about a gap led to a shopping list that fills it. There can be no first gap. Every nonempty group of natural numbers has a least member, so there are no gaps at all from 8 onward.

#practice[
+ List all possible totals from 0 through 7. May you buy zero packs?
+ Give two different shopping lists for 15.
+ Make 31 by walking backward to 8, 9 or 10. Check your list.
+ A second shop sells packs of 4 and 5. Make each total from 12 through 15. Explain why you can now make every total from 12 on.
][
+ Zero packs give 0. Using only threes gives 3 and 6 before we pass 7. One five gives 5, and even one more three would pass 7. So the list is 0, 3, 5, 6.
+ Five threes give 15. Three fives also give 15. Both use whole packs.
+ Step back through 28, 25, 22, 19, 16 and 13 to reach 10. That took seven steps. Two fives make 10. Restore seven threes to get #box[$10 + 21 = 31$].
+ Use $4+4+4$, $4+4+5$, $4+5+5$ and $5+5+5$. Add four to each entry to make 16 through 19. Another four gives 20 through 23. Each block of four begins just after the previous one ends, so all larger totals fit.
]

= The lantern walk

The garden opens tonight. Here is the plan. The entrance panel is a square five lights across. A path has hooks 0 through 11, one light per hook. At the far end stands a staircase of five rows. Its top row has one light. Each row below gains one.

#plate[
  #grid(columns: 2, align: center + horizon, column-gutter: 60pt, row-gutter: 9pt,
    [Entrance], [Staircase],
    boards(5, 5, side: 16pt), stairs(5, side: 16pt))
  #v(10pt)
  #hooks(0, 11)
][The displays use separate lights. The path starts below the entrance and finishes below the stairs.]

A truck will bring exactly twelve packs of lights. Each pack holds three or five. The gardener wants to use every light. What order should you send?

== Count before you order

The square needs $5 times 5 = 25$ lights. The path needs 12 lights because hook 0 counts too. Double the staircase to get a five-by-six rectangle. Half of 30 is 15.

$ 25 + 12 + 15 = (25 + 15) + 12 = 52 $

Check the total another way. The entrance and stairs both have five rows. Pair their rows. The counts are 6, 7, 8, 9 and 10. Pair the ends to get 16 twice, then add the middle 8. That makes 40. Add the path to get 52 again.

== Keep the number of packs fixed

Begin with twelve packs of three. You have 36 lights, so 16 lights are missing. Can you put more lights in the truck without adding a pack?

#plate[
  #grid(columns: 3, column-gutter: 10pt, row-gutter: 6pt, align: center + horizon,
    pack(3), [$->$], pack(5),
    [3 lights], [One trade], [5 lights])
][Each trade adds two lights and keeps the number of packs the same.]

#worked[The gardener's order][
  The missing 16 lights make eight pairs. Trade eight of the twelve small packs for large ones. Now there are four small packs and eight large ones.

  Count packs first. $4 + 8 = 12$. Then count lights.

  $ (4 times 3) + (8 times 5) = 12 + 40 = 52 $

  One fewer large pack would leave us two short. Each extra large pack would add another two. Only this mix works.
]

== What changes if the plan changes?

A new drawing might change the total or the number of packs the truck can bring. Check the smallest order and the largest order first. Then check which steps you can take between them.

#plate[
  #table(columns: 4, align: center,
    [Small packs], [Large packs], [Packs], [Lights],
    [12], [0], [12], [36],
    [11], [1], [12], [38],
    [10], [2], [12], [40],
    [9], [3], [12], [42])
][Start at 36. Each step down trades one small pack for one large pack. Continue the table on paper.]

All twelve packs could be large. That would make 60 lights. Starting at 36 and moving in twos until 60 reaches every even total in between.

#idea[A test for a new plan][
  With twelve packs, a plan works exactly when its total is even and lies from 36 through 60. The steps of two explain why an odd total fails. The trades show how to make every even total in range.
]

== Your turn at the drawing board

Choose a piece to change. Draw it, label the rows and count the new lights. A useful drawing shows which lights stay and which ones are new. Try a border across the bottom and up just one side of the square.

#plate[
  #grid(columns: 2, column-gutter: 38pt, row-gutter: 6pt, align: center + horizon,
    boards(6, 6, special: (x, y) => x == 5 or y == 5),
    stairs(6),
    [A larger entrance], [One more row])
][Each picture shows a possible change to the original plan. Try one change at a time.]

== From a total to an order

Make two strips of paper, one for lights and one for large packs. Keep the ends lined up. Above each number of packs, write the total after that many trades.

#plate[
  #table(columns: 8, align: center,
    [Lights], [36], [38], [40], [42], [44], [46], [48],
    [Large], [0], [1], [2], [3], [4], [5], [6])
][Finish the strips up to 60. Fold the bottom strip back to hide the answers.]

Ask a friend to point to a total. How quickly can you tell how many large packs to bring? Subtract 36 and take half the difference. For 48, the extra 12 lights come from six trades. Unfold the strip to check.

#practice[
+ Keep the original displays and add just hook 12. Can twelve packs fill the order exactly? Explain.
+ Start over. Add a sixth row to the original staircase. Keep the entrance and path as they were. Find the new order of twelve packs.
+ Start over. Grow the entrance to six lights on a side. Keep the original path and stairs. Give two reasons why twelve packs will fail.
+ The truck can bring only eleven packs. Can those packs give the original 52 lights? If the gardener can accept spare lights, find the fewest spares and give an order.
+ Design a different walk using a square of side 3 or 4, a staircase of four or five rows and hooks starting at 0. Use twelve packs and exactly 46 lights. Give the last hook label and check your order.
][
+ The new hook adds one light, giving 53. Trades move from 36 in twos, so a total of 53 is impossible.
+ The new row adds 6 lights. That gives 58. Starting at 36, we need 22 more lights, or eleven trades. Order one small pack and eleven large ones. They give $3 + 55 = 58$.
+ The new border adds $5 + 6 = 11$ lights. The new total is 63. It is odd, and it also exceeds the largest order of 60.
+ Ten packs hold at most 50, so we need all eleven. Eleven small packs give 33. Trading up adds two each time, so the total stays odd. We must pass 52. Ten trades give 53. Order one three and ten fives to leave just one spare.
+ One design uses a square of side 4 and a staircase of four rows. They take 16 and 10. The path needs $46 - 26 = 20$ lights, so label its hooks 0 through 19. Five trades raise 36 to 46. Seven threes and five fives give twelve packs and $21 + 25 = 46$ lights.
]
