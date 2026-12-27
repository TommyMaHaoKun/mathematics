#import "../press.typ": *
#show: course.with("integers", 11, 13, [A lift starts three floors below the pier and finishes two floors above it. What number records the trip?])
#start[You can add, subtract, multiply and divide positive whole numbers, read a scale, and use parentheses.][You will use signed numbers for positions and changes, explain the rules for their signs, and reconstruct a missing page of a harbor survey.]

#let signed(n, plus: false) = if n < 0 { "−" + str(-n) } else if plus and n > 0 { "+" + str(n) } else { str(n) }
#let track(lo, hi, points: (), moves: ()) = {
  let gap = 316pt / (hi - lo)
  let pathx(k) = 18pt + gap * (k - lo)
  let baseline = 10pt + 24pt * moves.len()
  box(width: 352pt, height: baseline + 25pt)[
    #place(top + left, line(start: (7pt, baseline), end: (345pt, baseline), stroke: 1.15pt + ink))
    #for k in range(lo, hi + 1) {
      let x = pathx(k)
      let bar = if k == 0 { 7pt } else { 4pt }
      place(top + left, line(start: (x, baseline - bar), end: (x, baseline + bar), stroke: 0.85pt + ink))
      if points.contains(k) {
        place(top + left, dx: x - 3.7pt, dy: baseline - 3.7pt, circle(radius: 3.7pt, fill: accent))
      }
      place(top + left, dx: x - 14pt, dy: baseline + 8pt,
        box(width: 28pt, align(center, text(size: 10.5pt, fill: if points.contains(k) { accent } else { ink },
          weight: if points.contains(k) { "bold" } else { "regular" }, signed(k)))))
    }
    #for (j, m) in moves.enumerate() {
      let (a, b) = m
      let x = pathx(a)
      let z = pathx(b)
      let y = baseline - (j + 1) * 24pt + 8pt
      let dir = if b > a { 1 } else { -1 }
      let shade = if dir == 1 { accent } else { rust }
      place(top + left, line(start: (x, y), end: (z, y), stroke: 1.5pt + shade))
      for side in (-1, 1) {
        place(top + left, line(start: (z - 5pt * dir, y + side * 3pt), end: (z, y), stroke: 1.45pt + shade))
      }
      place(top + left, dx: (x + z) / 2 - 16pt, dy: y - 13pt,
        box(width: 32pt, align(center, text(size: 10.5pt, weight: "bold", fill: shade, signed(b - a, plus: true)))))
    }
  ]
}
#let chip(up: true) = circle(radius: 8pt, inset: 0pt, fill: if up { wash } else { white },
  stroke: if up { 1pt + accent } else { 1pt + rust },
  align(center + horizon, text(size: 12pt, weight: "bold", fill: if up { accent } else { rust }, if up { "+" } else { "−" })))
#let chips(plus, minus) = grid(
  columns: plus + minus, column-gutter: 2.5pt, align: center + horizon,
  ..range(plus + minus).map(i => chip(up: i < plus)))

= Where to put zero

A lift carries crates through a pier. Its doors open at every floor. The button marked 0 opens onto the pier deck. Higher floors have numbers 1, 2 and 3. The lift can also carry a crate to three floors below the deck.

Sketch the seven buttons before reading further. Two floors are each two stops from the deck. How can a visitor tell them apart?

#plate[
  #table(columns: (auto, auto, auto), align: (center, left, left),
    [Button], [Place], [From the deck],
    [$+3$], [Lookout], [Up 3],
    [$+2$], [Office], [Up 2],
    [$+1$], [Cafe], [Up 1],
    [$0$], [Pier deck], [Stay here],
    [$-1$], [Store], [Down 1],
    [$-2$], [Workshop], [Down 2],
    [$-3$], [Dock], [Down 3])
][Start with the deck. The sign tells you which way to go. The number after it tells you how far.]

The button $-2$, read “negative two,” belongs to the workshop. The office is at $+2$, or simply 2. A plus sign on a positive number is optional. Leaving off the minus sign on $-2$ would send a crate to the wrong floor.

== The same idea on its side

Turn the picture so the higher floors lie to the right. Imagine one mark for each floor, with equal spaces between marks. We can extend this scale as far as we need in either direction.

#plate[
  #track(-5, 5, points: (-2, 2))
][The two marked stops are the workshop and the office. There is exactly one step from $-1$ to 0 and one from 0 to 1.]

#idea[Integers][
  The *integers* are zero, the positive whole numbers and their negatives. Their symbol is $ZZ$.

  $ dots, -3, -2, -1, 0, 1, 2, 3, dots $

  Zero is the reference point. It is neither positive nor negative. There is just one zero.
]

The integers have no first or last member. Take a step left for a smaller integer or right for a larger one. A point halfway from 1 to 2 lies between neighboring integers. Its number, $1.5$, is outside $ZZ$.

== One crate, two labels

A dock sign gives the height of the deck as 3 floors. The lift calls that same deck 0. Could both be right?

#worked[The dock becomes the reference point][
  Count up from the dock. The dock is 0, the workshop 1, the store 2, the deck 3 and the office 5. Every label rises by 3 because we moved the reference point down three floors.

  The stops have stayed put. A crate still travels five floors from the dock to the office.
]

A *position* gives a location relative to a chosen zero. A *change* gives the size and direction of a move. The office has position $+2$ in the lift. Going there from the dock is a change of $+5$.

#practice[
+ On the lift scale, name the floors immediately below and above $-1$. Give their numbers too.
+ Which of $-8$, $0$, $+6$, $1/2$ and $-2.5$ are integers? Mark the others between neighboring integers.
+ A lift display reads $-2$. Has the lift been going down? Give two possible trips that finish there.
+ Use the office as the new zero. Find the labels of the deck, dock and lookout. How far is the lookout above the dock?
][
+ Below $-1$ is the workshop at $-2$. Above it is the deck at 0. Each is one step from the store.
+ The integers are $-8$, 0 and $+6$. The half lies between 0 and 1. Negative two and a half lies between $-3$ and $-2$.
+ The display gives a position. The lift could have gone down two floors from the deck or up one floor from the dock. Both trips end at $-2$.
+ From the office, walk down two to the deck and five to the dock. Their labels are $-2$ and $-5$. The lookout is one above the office, now $+1$. From the dock to the office is five floors and one more reaches the lookout, a total of six.
]

= A mirror at zero

A harbor wall has numbered mooring posts every meter. Post 0 is beside the gate. Numbers increase as you walk east. Two boats are tied to posts $-6$ and $-2$. Which has the greater post number? Which is farther from the gate?

#plate[
  #track(-7, 7, points: (-6, -2, 0))
][Walk east to increase the number. To judge distance from the gate, count spaces back to zero.]

Post $-2$ lies farther right, so $-2 > -6$. The boat at $-6$ is six meters from the gate, three times as far as the boat at $-2$. A greater distance to the left puts you at a smaller number.

== Fold the line

Copy the number line on a strip of paper. Fold it at 0 so that 1 touches $-1$. Which numbers meet 4 and $-6$? What happens to 0?

Two points that meet are *opposites*. They have the same distance from zero on opposite sides. Zero stays fixed, so its opposite is itself. The notation $-a$ means “the opposite of $a$.” A letter stands for a number we may choose or still have to find.

#plate[
  #table(columns: 4, align: center,
    [$a$], [$-a$], [$-(-a)$], [Distance to 0],
    [$4$], [$-4$], [$4$], [$4$],
    [$0$], [$0$], [$0$], [$0$],
    [$-6$], [$6$], [$-6$], [$6$])
][Two reflections put the number back where it started. Follow the last row carefully.]

If $a$ is negative, its opposite is positive. A minus sign in front of a letter therefore tells us what to do, even before we know the sign of the answer.

#idea[Absolute value][
  The *absolute value* $abs(a)$ is the distance from $a$ to 0 in unit steps. Distance is never negative. Take $a$ itself if $a >= 0$, and take its opposite if $a < 0$.
]

== Read from the inside out

Consider $-abs(-5)$ and $abs(-(-5))$. In the first expression the bars enclose $-5$. Its distance is 5. Then take the opposite, giving $-5$. In the second, take the opposite of $-5$ first. That gives 5. Its distance from zero is 5.

#worked[Two possible posts][
  A boat is tied exactly four meters from the gate. Let $x$ be its post number. The condition is $abs(x) = 4$.

  Start at 0 and walk four steps. You can go east to 4 or west to $-4$. The whole line has just two directions, so the two answers exhaust the choices.
]

== What a reflection does to order

Take two points with $a < b$. Point $a$ is on the left. When we reflect the entire line about zero, the left point becomes the right point. The reflected inequality is $-a > -b$.

For instance, $-6 < -2$ becomes $6 > 2$. This works across zero too. Reflecting $-3 < 5$ gives $3 > -5$.

#practice[
+ Order $-8$, 3, $-1$, 0 and $-5$ from least to greatest. Which number has the largest absolute value?
+ Take $a = -7$. Find $-a$, $abs(a)$ and $-abs(a)$. Which answers are equal?
+ Find all integers $x$ with $abs(x) = 0$. Then try $abs(x) = -3$. Explain both counts of answers.
+ Two posts satisfy $a < b < 0$. Which is nearer to the gate? Write a comparison between $abs(a)$ and $abs(b)$ and explain.
][
+ Reading left to right gives $-8 < -5 < -1 < 0 < 3$. The farthest from 0 is $-8$, at a distance of 8.
+ Reflecting $-7$ gives 7. The distance is also 7. Thus $-a = abs(a) = 7$. The opposite of the distance gives $-abs(a) = -7$.
+ Only 0 lies zero steps from the origin. Going zero steps in either direction leaves us there, so the first equation has one answer. A distance of $-3$ is impossible, so the second has none.
+ Both posts are left of zero and $b$ is farther right. It is nearer the gate. Their distances obey $abs(a) > abs(b)$. Reflecting the two negative numbers gives the same comparison.
]

= A walk in two parts

Stand at post $-4$. Go seven spaces east. Stop and predict which side of the gate you are on. Now go two spaces west. Write one number for your final position and one for your total change.

#plate[
  #track(-5, 5, points: (-4, 3, 1), moves: ((-4, 3), (3, 1)))
][Read the lower arrow first. Each arrow starts where the last one ended. The line underneath supplies positions.]

Moving east adds a positive change. Moving west adds a negative change. The first part takes you four spaces to the gate, then three farther. The second brings you back two spaces. So

$ -4 + 7 = 3, quad 3 + (-2) = 1. $

The two moves together give $7 + (-2) = 5$. Starting at $-4$ and adding 5 also brings you to 1.

== Arrows that cancel

Make seven positive counters and two negative ones. A positive counter means a step east and a negative counter a step west. Pair one of each. The two moves bring you back to your starting point, wherever it was.

#plate[
  #grid(columns: 3, column-gutter: 10pt, row-gutter: 7pt, align: center + horizon,
    chips(7, 2), [$->$], chips(5, 0),
    [$7 + (-2)$], [], [$5$])
][Remove two opposite pairs. Each pair has value zero, so the remaining counters give the same change.]

#idea[A number and its opposite][
  For any integer $a$, $a + (-a) = 0$. Adding 0 leaves every position fixed. This is why we may put in or take out opposite pairs whenever they help us count.
]

== Adding without a drawing

If both changes go the same way, join their lengths and keep their direction. For $-5 + (-8)$, five west and eight west make thirteen west. The sum is $-13$.

If the directions disagree, cancel as many pairs as possible. The larger distance decides the direction of what remains. Equal distances cancel completely.

#worked[A cold morning][
  A thermometer reads $-12$ degrees at sunrise. It rises by 9 degrees, then falls by 4. Predict the sign before calculating.

  Nine steps up fall short of the 12 needed to reach zero. That leaves three negative steps, giving $-3$. Four more negative steps give $-7$.

  Check by combining the changes. A rise of 9 and a fall of 4 make a rise of 5. Starting at $-12$, that also gives $-7$.
]

== Why can we regroup changes?

Imagine a whole sequence of changes written as counters. Lay out all the positives in a row above all the negatives. Moving the groups around changes neither row's length. Pairing early removes equal amounts from both rows, so the final excess stays the same.

We may change the order and grouping of a sum. In $-18 + 7 + 18 + (-3)$, match $-18$ with 18 first. That leaves $7 + (-3) = 4$.

#practice[
+ Draw the trip $-3 + 8 + (-6)$. Label each stop.
+ Calculate $-19 + (-6)$, $-19 + 6$ and $19 + (-6)$. Explain how you chose the signs.
+ Find the change that takes $-11$ to zero. Then find the change that takes it to $+4$.
+ Find $34 + (-91) + (-34) + 52 + 9$ by regrouping. Mark the cancellations.
+ A total change of $-5$ ends at 2. Find and check the start.
][
+ Start at $-3$. Eight right reaches 5. Moving six left passes through zero and lands at $-1$.
+ Two negative changes give $-25$. For $-19 + 6$, cancel six pairs to leave 13 negatives, giving $-13$. For $19 + (-6)$, the 13 remaining counters are positive, giving 13.
+ Eleven steps right cancel $-11$, so the first change is $+11$. Four more steps give a total change of $+15$.
+ The 34 and $-34$ cancel. Put $52 + 9 = 61$ beside $-91$. Cancel 61 pairs to leave 30 negative counters. The sum is $-30$.
+ Undo five steps west with five steps east from 2. This gives 7. Check that $7 + (-5) = 2$.
]

= Taking away a loss

A game gives a player two points for a catch and takes away three for a miss. The scorekeeper records a catch, a second catch and a miss. The referee then cancels the miss. Should the score rise or fall?

The score before the correction is $2 + 2 + (-3) = 1$. Removing the entry $-3$ brings it back to 4. The correction is a subtraction.

$ 1 - (-3) = 4 $

== Take counters off the table

Start with one positive counter. You want to take away three negative ones. There are none to pick up. First put down three opposite pairs, worth zero altogether.

#plate[
  #grid(columns: (auto, auto, auto), column-gutter: 13pt, row-gutter: 11pt, align: left + horizon,
    [Start], chips(1, 0), [$1$],
    [Add three pairs], chips(4, 3), [$1$],
    [Remove three negatives], chips(4, 0), [$4$])
][Adding zero changes what you can pick up. Only the final move changes the score.]

Each negative you remove leaves its positive partner behind. Taking away a negative has the same effect as adding a positive. Putting in pairs also helps when taking away more positive counters than you have.

#worked[Across zero in the other direction][
  Start with two negatives. Find $-2 - 5$. Add five opposite pairs, for a total of five positives and seven negatives. Take away the five positives. Seven negatives remain. So $-2 - 5 = -7$.

  Check by giving the five positives back. Five pairs disappear and we are left with the original two negatives.
]

== What subtraction asks

To find $a - b$, ask which number gives $a$ when you add $b$ to it. For example, $6 - 10$ asks for the start of a walk that ends at 6 after ten steps right.

#plate[
  #track(-5, 7, points: (-4, 6), moves: ((-4, 6), (6, -4)))
][The lower arrow adds 10. The upper arrow undoes the trip by adding $-10$.]

The walk can start at only one point. We recover it by undoing the change. The same reasoning works for every integer $b$, because every move has an opposite.

#idea[The subtraction rule][
  $ a - b = a + (-b) $

  Check by adding $b$ back. In $(a + (-b)) + b$, the two changes $-b$ and $b$ cancel. The answer is $a$ again.
]

== Three uses of the same mark

Look closely at $-5 - (-8)$. The first and last minus signs mark negative numbers. The middle one asks us to subtract. Rewrite the expression as $-5 + (-(-8))$. The outer minus in $-(-8)$ tells us to take an opposite. The opposite of $-8$ is $+8$, so the answer is 3.

The expression $-5 + (-8)$ gives $-13$. A count of the minus signs would miss the difference. Read which operation connects the two numbers.

#practice[
+ Draw counters to show $3 - (-2)$. Check by addition.
+ Calculate $-8 - 3$, $-8 - (-3)$ and $3 - (-8)$. Predict which answers are negative first.
+ A score stands at $-6$. The referee cancels a penalty of 10 points, then cancels a bonus of 3. What is the corrected score?
+ Find the integer $b$ if $-2 - b = 5$. Explain how to check the sign of $b$.
+ Is $(9 - 4) - 6$ equal to $9 - (4 - 6)$? Rewrite both using addition to locate the difference.
][
+ Add two opposite pairs to three positives. Remove the two negatives. Five positives remain. This checks because $5 + (-2) = 3$.
+ Move left three from $-8$ to get $-11$. Move right three from $-8$ to get $-5$. Both are negative. Starting at 3 and moving right eight gives 11.
+ Removing the penalty adds 10. The score becomes 4. Removing the bonus takes away 3 and gives 1. The full expression is $-6 - (-10) - 3$.
+ Adding $b$ to 5 must give $-2$. That is a move left seven, so $b = -7$. Check that $-2 - (-7) = -2 + 7 = 5$.
+ The first is $9 + (-4) + (-6) = -1$. In the second, $4 - 6 = -2$, so we add 2. To undo the whole change, reverse both steps, giving $9 + (-4) + 6 = 11$. The 6 now goes to the right.
]

= How far is the walk?

A worker goes from post $-5$ to 3, then back to $-1$. Record the change on each leg, the distance walked and the final position relative to the start.

#plate[
  #track(-6, 5, points: (-5, -1, 3), moves: ((-5, 3), (3, -1)))
][The two legs overlap. The worker covers some of the same ground twice.]

Let a trip start at position $a$ and finish at position $b$. Adding the change to $a$ must give $b$. Subtract the start from the finish to recover that change. Its sign records direction.

#idea[Change and distance][
  The signed change is $b - a$. The straight distance between the positions is $abs(b - a)$. Reversing a trip replaces the change by its opposite and leaves this distance the same.
]

For the first leg we get $3 - (-5) = 8$. For the second we get $-1 - 3 = -4$. The distances add to $8 + 4 = 12$ meters. The changes add to $8 + (-4) = 4$ meters east. Check the latter directly with $-1 - (-5) = 4$.

== What a detour costs

The worker overshot by four meters. Each extra meter out cost a meter back. The detour added eight meters.

For any two changes $u$ and $v$, canceling pairs can only shorten the count of steps. The net distance is at most the length of both parts added together.

$ abs(u + v) <= abs(u) + abs(v) $

This is the *triangle inequality* on the line. If the walker keeps the same direction, no pairs cancel and the two sides agree.

== A zone around a post

A cable reaches at most three meters from post $-2$ along the wall. Which posts can it reach? Include the post to which it is attached.

#plate[
  #track(-7, 4, points: (-5, -4, -3, -2, -1, 0, 1))
][Take three steps in both directions from $-2$. Every post from $-5$ through 1 is in reach.]

#worked[Turn a distance into a test][
  For a post labeled $x$ the distance from $-2$ is $abs(x - (-2))$, or $abs(x + 2)$. The cable reaches it when

  $ abs(x + 2) <= 3. $

  At $-5$ we get $abs(-3)=3$. At 1 we get $abs(3)=3$. The next post at either end is four meters away, so our list is complete.
]

== The halfway point

Posts $-6$ and 4 are ten meters apart. Walk five meters from either end toward the other to reach $-1$. For an odd gap, halfway falls between two posts.

#practice[
+ Find the change and distance from 3 to $-9$. What changes on the return trip?
+ A worker walks from 1 to $-4$, then to 6. Find the distance walked, the net change and the extra distance caused by the turn.
+ List the integers with $abs(x - 2) < 4$. Explain which two endpoints you left out.
+ Find the posts exactly five meters from $-3$. Is either closer to the gate than the other?
+ Find the halfway point from $-7$ to 4 and its nearest posts.
][
+ The change is $-9 - 3 = -12$, so the distance is 12. Returning gives $3 - (-9) = 12$. Only the direction changes.
+ The changes are $-5$ and 10. The walk covers 15 meters with a net change of $+5$. The first five meters west have to be retraced. That adds ten meters.
+ Four steps either way from 2 reach $-2$ and 6. Strictly less than four steps leaves $-1, 0, 1, 2, 3, 4, 5$.
+ Five left gives $-8$ and five right gives 2. Their distances to the gate at 0 are 8 and 2, so post 2 is closer.
+ The gap is $4 - (-7) = 11$. Half is 5.5. Walk five steps from $-7$ to $-2$, then half a step right to $-1.5$. Posts $-2$ and $-1$ are both half a meter away.
]

= How to multiply a change

A gauge drops two marks each minute. Call the present reading 0. What will the gauge read in three minutes at this rate? What did it read three minutes ago if it was dropping at the same rate then?

#plate[
  #table(columns: 8, align: center,
    [Minutes], [$-3$], [$-2$], [$-1$], [$0$], [$1$], [$2$], [$3$],
    [Reading], [$6$], [$4$], [$2$], [$0$], [$-2$], [$-4$], [$-6$])
][Move one column right to let a minute pass. Move one left to undo a drop.]

Three minutes forward gives three copies of a drop, or $3 times (-2) = -6$. Three minutes backward undoes three drops, putting the gauge at 6. The table suggests that $(-3) times (-2) = 6$.

A pattern of seven readings gives us a clue. We can also find the rule from the way multiplication works with addition.

== Split a sum into parts

For a positive first factor, multiplication means repeated addition. Four copies of $5 + (-2)$ have the same total as four copies of 5 and four copies of $-2$. Arrange the counters so that each row is one copy.

#plate[
  #grid(columns: 2, row-gutter: 4pt, column-gutter: 13pt,
    ..range(4).map(i => (chips(5, 0), chips(0, 2))).flatten())
][Each row has value 3. Down the columns we count twenty positives and eight negatives. Both routes give 12.]

This splitting rule is the *distributive law*. Writing $a b$ for $a times b$, it says

$ a(b+c) = a b + a c. $

There is also a version that splits the first factor, $(a+b)c = a c + b c$. We want both laws to keep working when any factor is negative.

== Why the signs follow

Zero copies give zero. The splitting rule also forces this answer. For any integer $c$,

$ 0c = (0 + 0)c = 0c + 0c. $

Remove one copy of $0c$ from both sides. What remains is $0 = 0c$. The same argument gives $c dot 0 = 0$.

#worked[One factor changes sign][
  Since $a + (-a) = 0$, we can split a product in two.

  $ 0 = (a + (-a))b = a b + (-a)b. $

  The term $(-a)b$ must be the opposite of $a b$. Changing the first sign reverses the product. Splitting $a(b + (-b))$ shows that changing the second sign does the same thing.

  To find $(-3)(-2)$, start with $3 times 2 = 6$. Reverse the first sign to get $-6$. Reverse the second to get 6 again. This recovers the earlier reading on the gauge.
]

#idea[Two nonzero factors][
  Multiply the absolute values to find the size. Equal signs give a positive product. Different signs give a negative product. A zero factor makes the product zero, whatever the other factor is.
]

== Which way does an arrow point?

Multiplication by 2 doubles a change without reversing it. Multiplication by $-2$ doubles its length and reverses its direction. Starting with a change of $-3$ gives these two outcomes.

#plate[
  #track(-7, 7, points: (-6, -3, 0, 6), moves: ((0, -3), (0, -6), (0, 6)))
][From bottom to top, compare the original arrow, twice the arrow and the opposite of twice the arrow.]

This picture also shows what multiplication can do to order. Multiplying by a positive integer stretches the line by the same factor on each side. A negative factor adds a reflection. That reflection swaps left and right.

#worked[Two products in order][
  Start with $-3 < 2$. Multiply both numbers by 4. The result is $-12 < 8$. Now reflect both sides. The new comparison is $12 > -8$. We have multiplied the original numbers by $-4$.

  Multiplying both by 0 would put both at 0. That would erase the strict comparison.
]

== Powers and parentheses

A small raised number tells how many copies of the base to multiply. In $(-3)^2$, the base includes the minus sign. The product $(-3)(-3)$ equals 9. In $-3^2$, only 3 is squared, then we take the opposite. It gives #box[$-(3 times 3) = -9$].

In a long product, every pair of negative factors gives a positive factor. An odd number of negatives leaves one to reverse the result. Always check for a zero first.

#practice[
+ Predict the sign, then evaluate $(-7) times 8$, $(-7)(-8)$ and $(-7) times 0$.
+ Find $(-2)^4$, $-2^4$ and $(-2)^3$. Mark which signs belong to the bases.
+ Use the distributive law to calculate $(-6) times 19$ by replacing 19 with $20 + (-1)$. Show the two parts.
+ A temperature falls three degrees per hour at a steady rate. At noon it is $-2$ degrees. Find the readings at 10 a.m. and 3 p.m.
+ Compare $(-5) times (-13)$ and $(-5) times (-16)$ without doing both multiplications. Explain the direction of the comparison.
+ A student says $(-4)(-9) = -36$. Use $((-4) + 4)(-9)$ to show why that answer conflicts with splitting a sum.
][
+ Opposite signs give $-56$. Two negative signs give $+56$. In the last product the zero factor gives 0.
+ In $(-2)^4$, two pairs of negative twos give $4 times 4 = 16$. In $-2^4$ the base is 2. Take the opposite of 16 to get $-16$. In $(-2)^3$ the base is $-2$ and one negative remains after pairing, giving $-8$.
+ The parts are $(-6) times 20 = -120$ and $(-6)(-1) = 6$. Their sum is $-114$. Taking one copy away from twenty copies of a negative number raises the total.
+ At 10 a.m. the time change is $-2$ hours. The reading is #box[$-2 + (-2)(-3) = 4$]. At 3 p.m. three hours of falling give #box[$-2 + 3(-3) = -11$].
+ Since $-13 > -16$, multiplying by $-5$ reverses the order. The first product is smaller.
+ The sum in parentheses is zero, so the product must be zero. Splitting gives $(-4)(-9) + 4(-9)$. The second part is $-36$. The first must be 36 to cancel it. The proposed answer would give $-72$ altogether.
]

= When division lands on an integer

Four equal changes take a score from 0 to $-28$. How big was each change? The answer must turn into $-28$ when multiplied by 4. Seven negative points per change do exactly that.

$ (-28) div 4 = -7 quad "because" quad 4(-7) = -28 $

We can use multiplication to define *exact division*. Given integers $a$ and $b$ with $b != 0$, we seek an integer $q$ such that $b q = a$. If we find one, $q$ is the integer quotient.

== Find the sign by working backward

For $(-28) div (-4)$, a negative factor is already present. The product has to be negative, so the missing nonzero factor must be positive. That gives 7. For $28 div (-4)$, the missing factor must be negative, giving $-7$.

#plate[
  #table(columns: 3, align: center,
    [Division], [Missing factor], [Check],
    [$28 div 4$], [$7$], [$4 times 7 = 28$],
    [$(-28) div 4$], [$-7$], [$4(-7) = -28$],
    [$28 div (-4)$], [$-7$], [$(-4)(-7) = 28$],
    [$(-28) div (-4)$], [$7$], [$(-4) times 7 = -28$])
][In the last column the divisor times the quotient gives the starting number.]

Could two different integers both work? Multiplying by a positive number keeps different points in their original order. Multiplying by a negative number reverses their order. Either way, different points stay different. So an exact quotient, when it exists, is unique.

== Missing points

Try $(-14) div 4$. We can list all possible products of 4 near $-14$ by changing the other factor one unit at a time.

#plate[
  #track(-18, -10, points: (-16, -12), moves: ((-16, -12),))
][The neighboring products $4(-4)$ and $4(-3)$ jump across $-14$. No integer factor fits in between.]

The quotient $-3.5$ lies outside the integers. A fraction of integers with nonzero denominator is a *rational number*. Every integer $a$ is rational since it equals $a/1$. Our fraction $(-14)/4$ is rational too.

#idea[Which operations stay inside?][
  Adding, subtracting and multiplying two integers always produce integers. We say the integers are *closed* under these three operations. Division can lead out of the integers.
]

== A zero in the question

#worked[Three divisions with zero][
  For $0 div (-5)$ we want $(-5)q = 0$. Exactly one integer works, $q = 0$.

  For $8 div 0$ we want $0q = 8$. Every product on the left is zero. There is no answer.

  For $0 div 0$ we want $0q = 0$. Every integer works. There is no unique quotient. Both divisions by zero are undefined.
]

#practice[
+ Find and check $56 div (-8)$, $(-72) div (-9)$ and $0 div 13$.
+ Which of $(-30) div 6$, $30 div (-4)$ and $(-3) div (-6)$ give integers? Place each other answer between consecutive integers.
+ A tank loses 54 liters evenly over six hours. For one hour, give both the signed change and the amount lost.
+ Does $1 times 0 = 0$ justify $0 div 0 = 1$? Explain.
+ For which nonzero integers $d$ is $(-18) div d$ an integer?
][
+ The quotients are $-7$, 8 and 0. Check that $(-8)(-7)=56$, $(-9) times 8=-72$ and $13 times 0=0$.
+ Only $(-30) div 6 = -5$ gives an integer. The next quotient is $-7.5$, between $-8$ and $-7$. The last is $0.5$, between 0 and 1.
+ A total change of $-54$ liters gives #box[$(-54) div 6 = -9$] liters per hour. In one hour the change is $-9$ liters and the amount lost is 9 liters.
+ The same check accepts 2, 0 and every other integer. A division needs one determined quotient. Choosing 1 has no basis in this equation.
+ The positive factor pairs of 18 are 1 with 18, 2 with 9 and 3 with 6. The next possible short side, 4, fails and $5 times 5$ already exceeds 18. So the positive choices are 1, 2, 3, 6, 9 and 18. Their negatives work too. They reverse the signs of the quotients.
]

= Between neighboring multiples

A shuttle leaves the dock every five minutes. One departure is at noon. Set the clock to 0 at noon. A traveler reaches the dock at $-12$ minutes. How long ago did the last shuttle leave? How long until the next one?

A *multiple* of 5 has the form $5q$ for an integer $q$. The shuttles leave at multiples of 5, including the negative multiples before noon.

#plate[
  #track(-16, -4, points: (-15, -10, -5), moves: ((-15, -12), (-12, -10)))
][The marked dots are departures. The arrows split a five-minute interval into the part already gone and the part still to come.]

The last shuttle was at $-15$, three minutes before the traveler arrived. The next is at $-10$, two minutes after arrival. We can locate the arrival using the earlier departure and the time since then.

$ -12 = 5(-3) + 3 $

Here $-3$ counts whole five-minute intervals back from noon to the earlier shuttle. The 3 at the end counts forward from that departure.

== A rule for the remainder

#idea[Division with a remainder][
  For an integer $a$ and a positive integer $b$, find integers $q$ and $r$ with

  $ a = b q + r, quad 0 <= r < b. $

  We call $q$ the quotient and $r$ the remainder. Use the multiple at or just to the left of $a$ on the number line. Count forward to get $r$.
]

Why insist on counting forward? We could also write $-12 = 5(-2) - 2$. Both equalities are true. If we allowed a negative remainder, two people could give different answers. The bounds make the choice precise.

== Why there is exactly one answer

Draw a row of intervals from one multiple of $b$ to the next. Each interval owns its left end. Its right end belongs to the next interval. With $b=4$ we get these rows of integers.

#plate[
  #table(columns: 5, align: center,
    [Quotient], [$r=0$], [$r=1$], [$r=2$], [$r=3$],
    [$-2$], [$-8$], [$-7$], [$-6$], [$-5$],
    [$-1$], [$-4$], [$-3$], [$-2$], [$-1$],
    [$0$], [$0$], [$1$], [$2$], [$3$],
    [$1$], [$4$], [$5$], [$6$], [$7$])
][Find $-1$ in the table. Its row gives $q=-1$. Its column gives $r=3$.]

The last integer in any row is $b q + (b-1)$. The next integer is $b(q+1)$, the start of the next row. Extend upward and downward. Every integer appears once because the rows leave no gaps and never overlap.

#worked[Repair a negative remainder][
  To divide $-38$ by 7, first use $38 = 7 times 5 + 3$. Taking opposites gives $-38 = 7(-5) - 3$. The remainder is negative. Step back one multiple of 7 and count forward instead.

  $ -38 = -42 + 4 = 7(-6) + 4 $

  The quotient is $-6$. Check both the equality and $0 <= 4 < 7$. If the original remainder had been zero, no repair would be needed.
]

#practice[
+ Find $q$ and $r$ for $-17$, $-16$ and 17 divided by 4.
+ A bus leaves every eight minutes, with one departure at time 0. You arrive at $-19$. Find the times of the departures just before and after you. How long do you wait?
+ Someone writes $-25 = 6(-6) + 11$. Check the arithmetic and fix the remainder.
+ A number has quotient $-3$ on division by 5. List every possible number. Which is greatest?
+ If $a$ leaves remainder 2 on division by 7, what remainder does $-a$ leave? Give a reason that works for negative $a$ too.
][
+ Since $-17 = 4(-5)+3$, the pair is $(-5,3)$. For $-16 = 4(-4)+0$ it is $(-4,0)$. For $17=4 times 4 + 1$ it is $(4,1)$.
+ The departures are at $-24$ and $-16$. Arriving five minutes after the first leaves three minutes to wait.
+ The equality is true because $-36 + 11 = -25$. The remainder must be below 6. Transfer six to the multiple to get $-25 = 6(-5)+5$.
+ Begin at $5(-3)=-15$ and add 0, 1, 2, 3 or 4. The list is $-15,-14,-13,-12,-11$. The last one, $-11$, is greatest.
+ Write $a=7q+2$. Then $-a = 7(-q)-2 = 7(-q-1)+5$. The remainder is 5 whatever integer $q$ was.
]

= Balance and order

A harbor map is copied with the east and west ends swapped. The copier also doubles all distances. On the copy, the old gate at 0 is labeled 5. Which original post is now labeled $-9$?

Let $x$ stand for a post on the old map. Reversing and doubling changes $x$ to $-2x$. Moving the gate to 5 shifts every label up by 5. The new label is #box[$5 - 2x$].

#plate[
  #table(columns: 6, align: center,
    [Old label], [$-2$], [$-1$], [$0$], [$1$], [$2$],
    [Reverse, double], [$4$], [$2$], [$0$], [$-2$], [$-4$],
    [Add 5], [$9$], [$7$], [$5$], [$3$], [$1$])
][Read down for the steps of copying. Read across to see how order changes.]

You could extend the table until you see $-9$. Or undo the two moves in reverse order. This works even for labels far off the page.

#worked[Recover an original label][
  We want $5 - 2x = -9$. Subtract 5 from each side to undo the final shift.

  $ -2x = -14 $

  Divide both sides by $-2$ to undo the doubling and the reversal. This gives $x = 7$. Substitution checks the answer. The copy gives $5 - 2 times 7 = 5 - 14 = -9$.
]

== Why both sides?

The equals sign says that the expressions on its two sides name the same number. Doing the same calculation on both sides keeps them equal. For solving, choose moves you can undo. Multiplying both sides by zero gives the true statement $0=0$, but every possible old label would fit it.

What if the target were $-8$? Removing 5 would give $-2x=-13$. The quotient $6.5$ falls between posts. Sometimes it is the condition “integer” that rules out an answer.

== Find all the labels that fit

Suppose instead we want a copied label greater than $-9$. Try the original posts 6, 7 and 8. Their new labels are $-7$, $-9$ and $-11$. Smaller original labels give larger new labels. Here is the full argument.

#idea[Moves on inequalities][
  Adding or subtracting the same number on both sides slides both points equally and preserves order. Multiplying or dividing by a positive number keeps the order too. A negative factor or divisor reflects the line, so reverse the comparison sign.
]

#worked[A strict boundary][
  Subtract 5 from both sides of $5 - 2x > -9$. The result is $-2x > -14$. Divide by $-2$ and reverse the sign. We get $x < 7$.

  The largest permitted integer is 6. Seven itself gives equality, which the strict comparison excludes. There is no smallest permitted integer.
]

#plate[
  #track(2, 11, points: (2, 3, 4, 5, 6))
][The marked posts in this window satisfy the comparison. The answers continue to the left.]

#practice[
+ Solve $x - (-7) = -2$ and check by substitution.
+ Solve $4 - 3x = 19$. Does $4 - 3x = 20$ have an integer solution?
+ Find every integer $x$ with $-2x <= 8$ and $x < 1$. Check both ends of your list.
+ The copied label $5-2x$ must lie between $-3$ and 9, including both. Which original posts work?
+ A student solves $-4x < 12$ by writing $x < -3$. Test $x=0$. Give the correct answer and explain the change.
][
+ The left side is $x+7$, so subtract 7 to get $x=-9$. The check is $-9-(-7)=-2$.
+ Subtracting 4 gives $-3x=15$, so $x=-5$. With 20 on the right we get $-3x=16$. No integer times $-3$ equals 16.
+ Division by $-2$ gives $x >= -4$. The second condition stops us just before 1. The list is $-4,-3,-2,-1,0$. At $-4$ the first side is 8. At 0 it is 0. Both endpoints are below 1.
+ Subtract 5 across $-3 <= 5-2x <= 9$ to get $-8 <= -2x <= 4$. Dividing by $-2$ reverses both comparisons, giving $4 >= x >= -2$. The original posts run from $-2$ through 4.
+ Zero gives $0 < 12$, which is true, yet $0 < -3$ is false. The student's division missed the reflection. Dividing by $-4$ gives $x > -3$, which includes zero.
]

= Can the cart arrive on time?

A model cart runs along a square grid. At every tick it moves one square east, west, north or south. It must move every tick. Can the cart travel from A to B in exactly six ticks?

#let harbor-grid(labels: (:)) = {
  let square(body, dark: false) = rect(
    width: 27pt, height: 27pt, inset: 0pt, fill: if dark { accent } else { wash }, stroke: 0.45pt + rulecolor,
    align(center + horizon, text(size: 13pt, weight: "bold", fill: if dark { white } else { ink }, body)))
  let gridcells = ()
  for y in range(2, -3, step: -1) {
    gridcells.push(box(width: 20pt, align(center, text(size: 11pt, signed(y)))))
    for x in range(-3, 4) {
      let index = (str(x) + "," + str(y)).replace("−", "-")
      gridcells.push(square(labels.at(index, default: []), dark: calc.rem(x + y, 2) != 0))
    }
  }
  gridcells.push([])
  for x in range(-3, 4) { gridcells.push(box(height: 15pt, align(horizon, text(size: 11pt, signed(x))))) }
  grid(columns: 8, align: center + horizon, column-gutter: 1pt, row-gutter: 1pt, ..gridcells)
}
#plate[
  #harbor-grid(labels: ("-1,-1": [A], "2,1": [B]))
][The grid continues in all four directions. Read a square by its column first, then its row.]

The pair $(-1,-1)$ names A. The first number tells how far east or west it is from column 0. The second tells how far north or south it is from row 0. B has coordinates $(2,1)$. Reaching B calls for a net change of 3 east and 2 north.

A direct route uses five moves. That leaves one spare tick. A turn back and a return would cost two. Could a more ingenious route spend exactly one extra tick?

== The colors tell us

A is light and B is dark. Every allowed move changes the color. After two ticks the cart must be on a light square again, wherever it went. Six ticks are three pairs of ticks. The cart finishes on a light square. It cannot be at B.

This is a proof about *all* six-move routes. We did not have to draw every route through the grid.

== Even and odd below zero

Look at the sum of the two coordinates. At A it is $-2$. At B it is 3. A move changes one coordinate by $+1$ or $-1$, switching the sum between even and odd.

#idea[Parity][
  Every integer is either *even*, of the form $2k$, or *odd*, of the form $2k+1$, for some integer $k$. Its kind is its *parity*. These are exactly the two remainders on division by 2.
]

For instance, $-9 = 2(-5)+1$ is odd. The next integer, $-8=2(-4)$, is even. The color rule works on the whole grid. Light squares have an even coordinate sum and dark squares have an odd one.

== How many extra ticks can we spend?

#worked[From $(-2,1)$ to $(1,-1)$][
  We need three moves east and two south. Every move changes just one coordinate by one, so a shorter route than five ticks is impossible.

  Could we use nine ticks? There are four to spare. Make two east-and-west trips from the starting square, then follow the five-step route. That gives nine.

  Could we use ten? The start is dark and the finish light. Ten moves keep the color, so ten fails.
]

In general, take the absolute horizontal change and add the absolute vertical change. Call their sum $d$. It is a lower bound because both changes must be made, one direction per move. A horizontal trip followed by a vertical one takes exactly $d$ moves.

Every route to the same target makes the same overall color change. Its length must have the same parity as $d$. Conversely, any even number of spare ticks can be spent going out and back. On this open grid, a length works precisely when it is at least $d$ and differs from $d$ by an even number.

== A square under repair

Close the square at the origin. It is the only closed square. Think about the trip from L to R. The coordinate test gives $d=2$. A trip of two ticks would have to go east twice. What gets in the way?

#plate[
  #harbor-grid(labels: ("-1,0": [L], "0,0": [$times$], "1,0": [R]))
][The cross blocks the short route. Trace a route above it and a second route below.]

A route of two moves would enter the closed square. Three moves would land on the wrong color. North, east, east, south takes four moves and works. The color test survives a closure because every allowed move still changes the color. The shortest distance may grow if the direct routes are blocked.

Use the open grid again for the questions below.

#practice[
+ Give the parity of $-18$, $-17$ and 0 by writing each as $2k$ or $2k+1$.
+ What color is $(-5,2)$? Give two different squares the cart could reach from it in one move. Check their colors.
+ Can A reach B in 3, 7 or 8 ticks? Give a route for each possible case and a reason for each failure.
+ A cart starts at $(0,0)$ and ends at $(-4,3)$. List every possible travel time under 14 ticks.
+ Suppose the cart can pause for one tick whenever it likes. Which part of the test survives? Can A reach B in six ticks now?
][
+ We have $-18=2(-9)$, $-17=2(-9)+1$ and $0=2 times 0$. The first and last are even. The middle one is odd.
+ The sum $-5+2=-3$ is odd, so the square is dark. One east gives $(-4,2)$ with sum $-2$, and one south gives $(-5,1)$ with sum $-4$. Both are light.
+ Three ticks fall short of the five needed. For seven, move east and west once each, then three east and two north. Eight keeps the starting color, so it fails.
+ The minimum is $4+3=7$. Add pairs of ticks to get 7, 9, 11 and 13. Smaller times fail the distance test. Even times fail the color test.
+ Reaching the target still takes at least $d$ ticks. A pause can use one extra tick without changing the color, so any time from $d$ upward works. For A to B, move three east and two north and pause once.
]

= Making integers from pairs

What if a scoreboard could show only the digits 0 through 9, with no sign? Give it two windows. Let the left window count points earned and the right count points lost. How many ways can we show a score of $-3$?

#plate[
  #grid(columns: 3, align: center + horizon, row-gutter: 8pt, column-gutter: 18pt,
    [Earned], [Lost], [Counters],
    [0], [3], chips(0, 3),
    [1], [4], chips(1, 4),
    [3], [6], chips(3, 6))
][All three records leave three negative counters after opposite pairs are removed.]

Write a record as $(p,n)$. Both counts are natural numbers, including zero. Its score is the difference $p-n$. Let each window have as many digits as needed. There are endlessly many records for the same score because adding an opposite pair changes nothing.

== Can the scoreboard check equality?

Suppose its parts can add natural numbers but cannot subtract. Can it still recognize two records of the same score? Compare $(3,6)$ with $(5,8)$. Give each record enough opposite pairs to make its loss count the sum of the two loss counts.

#plate[
  #table(columns: 3, align: center,
    [Start], [Add pairs], [Finish],
    [$(3,6)$], [8], [$(11,14)$],
    [$(5,8)$], [6], [$(11,14)$])
][Both records finish in the same state. Read the two earnings calculations as $3+8=5+6$.]

For records $(p,n)$ and $(r,s)$, the equalized loss counts are $n+s$ and $s+n$. Now the earnings are $p+s$ and $r+n$. The records give the same score exactly when these cross sums match.

#idea[A test using addition alone][
  The records $(p,n)$ and $(r,s)$ represent the same integer if and only if $p+s=r+n$. The test never needs a negative input.
]

== Add, reverse and subtract

To add records, combine the earnings and combine the losses. To reverse a record, swap its windows. For subtraction, reverse the second record before adding.

#worked[Two windows for $-3-(-5)$][
  Use $(1,4)$ for $-3$ and $(2,7)$ for $-5$. Reverse the second record to get $(7,2)$. Add matching windows to get $(8,6)$. Remove six opposite pairs. The answer is $(2,0)$, or 2.

  With the shorter records $(0,3)$ and $(0,5)$, subtraction gives $(5,3)$. The equality test confirms the agreement since $8+3=5+6$.
]

Adding pairs to an input puts the same extra pairs in the result. They cancel. Equal scores reduce to the same short record with at least one zero window, so longer records do not change a sum.

== Build a product from a grid

Take $(2,3)$ and $(1,2)$. Lay the first record down the side of a grid and the second across the top. Multiply the signs wherever a row and a column meet. Equal signs give a positive counter. Opposite signs give a negative one.

#plate[
  #grid(columns: 4, align: center + horizon, column-gutter: (15pt, 7pt, 7pt), row-gutter: (10pt, 5pt),
    [$times$], chip(), chip(up: false), chip(up: false),
    ..range(5).map(i => (
      chip(up: i < 2), chip(up: i < 2), chip(up: i >= 2), chip(up: i >= 2)
    )).flatten())
][The left edge gives five row signs. Inside, the first two rows each give one positive. The last three each give two.]

Count eight positives and seven negatives, giving $(8,7)$, or 1. The two original records both show $-1$. Their product should indeed be 1.

For general records $(p,n)$ and $(r,s)$, positive entries come from matching signs. There are $p r$ meetings of positives and $n s$ meetings of negatives. The mixed signs give $p s$ and $n r$ negative entries. So the product record is

$ (p r + n s, p s + n r). $

#worked[Why an extra pair is safe][
  Add a positive row and a negative row. In each column their entries are opposite signs. Each column gains exactly one opposite pair. So the total score is unchanged. An extra pair of columns works the same way.

  We can now remove all opposite pairs from either input before multiplying, or leave them all in. The resulting records always represent the same integer.
]

We have built a machine for integer arithmetic using two natural-number counts. Its equality test, addition and product all use only addition and multiplication of natural numbers. Even the opposite is available by swapping the windows.

#practice[
+ Write three different records for 4. Give two records for zero.
+ Use cross sums to decide whether $(18,31)$ and $(24,37)$ have the same score. Find the shortest record.
+ Add $(5,9)$ and $(8,2)$. Then subtract the second record from the first. Reduce both answers.
+ Use the grid rule to multiply $(3,1)$ by $(1,4)$. Check the answer using signed numbers.
+ Which records are unchanged when the two windows are swapped? Explain why this agrees with reflection on the number line.
][
+ Examples are $(4,0)$, $(5,1)$ and $(10,6)$. Each leaves four positives. Both $(0,0)$ and $(7,7)$ cancel completely and show zero.
+ The cross sums are $18+37=55$ and $24+31=55$. The records agree. Removing 18 opposite pairs from the first leaves $(0,13)$.
+ The sum $(13,11)$ reduces to $(2,0)$. For subtraction add $(2,8)$ to $(5,9)$. The result $(7,17)$ reduces to $(0,10)$.
+ The positive count is $3 times 1 + 1 times 4=7$. The negative count is $3 times 4 + 1 times 1=13$. The result $(7,13)$ reduces to $(0,6)$. The scores multiply to $2 times (-3)=-6$.
+ The windows match only in $(p,p)$, with score zero. Swapping gives the opposite, and only zero stays fixed on reflection.
]

= The missing survey page

The harbor club is testing a camera cart. On a model of the pier, a straight track passes posts one meter apart. The club wants a survey of the post labels. One page of the route log has got wet. Six photographs survive.

The cart moves exactly one post each minute. It turns only at posts and never waits. The track extends far enough in both directions for any trip in this lesson. Post 0 is at the gate and positive numbers run east.

#plate[
  #track(-7, 7, points: (-5, 0, 1), moves: ((-5, 1),))
][The first two photographs show a trip from post $-5$ to post 1. The arrow shows the net change.]

== What the camera records

The camera uses the copied map from our earlier problem. When the cart is at post $x$, the camera label is $5-2x$. A photograph is taken every six minutes, with one at noon. The time $t$ counts minutes from noon. A negative time means a photograph taken before noon.

#plate[
  #table(columns: 7, align: center,
    [Time $t$], [$-18$], [$-12$], [$-6$], [$0$], [$6$], [$12$],
    [Label], [$15$], [$3$], [$-1$], [$11$], [$-1$], [$7$],
    [Post $x$], [$-5$], [$1$], [?], [?], [?], [?])
][Copy the table. Recover the posts from the labels before trying to draw the route.]

Check the first two labels. At $-5$, the label is $5 - 2(-5)=15$. At 1 it is $5-2=3$. Six minutes have passed. A change of six meters east uses every minute, so there was no time to turn around.

Be careful about the two minus signs a photograph might show. A negative time means before noon. A negative label tells you something about the post. For example, label $-1$ appears both before and after noon.

== A photograph can hide a turn

#worked[The third photograph][
  At time $-6$, we see label $-1$. To find the post, solve $5-2x=-1$. Subtracting 5 gives $-2x=-6$. Dividing by $-2$ gives $x=3$.

  From time $-12$ to time $-6$ the cart went from 1 to 3. The change is two meters east. Six minutes of motion cover six meters, leaving four meters for trips out and back.
]

One possible route is east, east, east, east, west, west. A second is west, east, west, east, east, east. Check their stops.

#plate[
  #table(columns: 8, align: center,
    [Time], [$-12$], [$-11$], [$-10$], [$-9$], [$-8$], [$-7$], [$-6$],
    [Trip A], [1], [2], [3], [4], [5], [4], [3],
    [Trip B], [1], [0], [1], [0], [1], [2], [3])
][The photographs agree at both ends. The positions inside the interval can differ.]

== Count the moves we know about

Whichever route we choose, it has four east moves and two west moves. To see why, first imagine six east moves. The net change would be $+6$. Replacing an east move by a west move changes its contribution from $+1$ to $-1$. Each replacement reduces the total by 2.

To reach $+2$, reduce the original change by 4. That takes exactly two replacements. You can put those two west moves anywhere among the six moves.

#idea[An interval check][
  For six moves the possible net changes are $6, 4, 2, 0, -2, -4, -6$. A larger distance takes too long. An odd change has the wrong parity. Each listed change can be made by choosing how many moves to reverse.
]

The two-window scoreboard gives another check. Put the east count in its first window and the west count in its second. For a six-minute interval the windows must add to 6. Their difference must equal the observed change.

== Rebuild the log

Draw a line between each pair of photographed posts. Write the net change beside it. For a change smaller than six in absolute value, show at least one place where the cart can turn. Then check whether each proposed extra note on the wet page can be true.

A useful check on the entire route is that the changes add up to the final position minus the starting position. The intermediate positions cancel in pairs. For three successive photos at posts $a,b,c$, the check reads

$ (b-a) + (c-b) = c-a. $

The same cancellation works for the whole log. The distances traveled are a different count, because a meter covered twice contributes twice.

#practice[
+ Complete the post row. Find all five signed changes. Is every interval possible? Give a way to realize each change.
+ At time $-9$ a note says “post 3.” Decide whether that can be right. List every possible post at that time. Use both photographs surrounding it.
+ Another note says the camera label at time 0 was 9. Keep the other photographs. Does this correction fit both neighboring intervals?
+ Find the distance traveled and the net change from the first photograph to the last. How many of the thirty moves were east? Check using the interval counts.
+ A visitor arrived at time $-13$. Write this time as $6q+r$ with $0 <= r < 6$. How long after the preceding photo did the visitor arrive? How long was the wait for the next one?
+ Design a new final photograph at time 12. Keep the first five photos. What are all the possible camera labels for the last one? Explain why your list is complete.
][
+ Subtract 5 from each label and divide by $-2$. The posts are $-5,1,3,-3,3,-1$. The changes are $+6,+2,-6,+6,-4$. Use 6, 4, 0, 6 and 1 east moves respectively. Fill each interval to six moves with west moves.
+ Three moves after post 1, the possibilities are $-2,0,2,4$. Going back three moves from post 3 gives $0,2,4,6$. The common list is 0, 2 and 4. Every common choice allows both three-move trips. Post 3 has the wrong parity.
+ A label of 9 gives $5-2x=9$, so $x=-2$. Both neighbors are post 3. Each interval would need a change of size 5 in six moves. This is impossible by parity, so the correction fails.
+ Thirty moves cover 30 meters. The net change is $-1-(-5)=4$ meters east. Starting with thirty east moves would require $(30-4) div 2=13$ replacements by west moves. That leaves 17 east. The interval counts check as $6+4+0+6+1=17$.
+ We have $-13 = 6(-3)+5$. The visitor came five minutes after the photograph at $-18$, with one minute to wait for the photograph at $-12$.
+ From post 3 add every allowed change. The seven posts $-3,-1,1,3,5,7,9$ give the labels $11,7,3,-1,-5,-9,-13$ in order. This covers every east count from zero through six.
]
