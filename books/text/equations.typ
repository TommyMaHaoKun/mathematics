#import "../press.typ": *
#show: course.with("equations", 12, 15, [Two clues describe the same collection. What can you learn by putting an equals sign between them?])
#start[You can calculate with negative numbers, fractions and decimals, find a percentage, and read a pair of coordinates.][You will build equations from clues, find every allowed solution, and use several constraints to design a tiled mural.]

= What is inside a packet?

Two sealed packets contain the same number of buttons. Add three loose buttons and there are eleven in all. Before writing anything down, decide what you would do with the loose buttons. How would you share what is left?

#plate[
  #image("../art/equations-packets.svg", alt: "Two identical packets marked x and three loose buttons appear above a row of eleven buttons.", width: 96%)
][The top and bottom rows show the same collection before and after opening the packets.]

Take away the three loose ones. Eight buttons stay in the packets. Split eight equally between two packets to get four in each. Keep this way of thinking. We will use it again when the numbers are less friendly.

== Giving a number a name

Let $x$ stand for the number of buttons in *one* packet. Two packets hold $x+x$, or $2x$. Writing a number next to a letter means multiply. The *expression* $2x+3$ counts everything in the first row. The number 11 counts everything in the second.

An *equation* says that two expressions have the same value.

$ 2x + 3 = 11 $

Read the sign aloud as “is equal to.” You can also write $11=2x+3$. Cover either side with your hand. The other side still describes the full collection.

#idea[What a solution does][
  A *solution* is a value allowed in the problem that makes the equation true. To *substitute*, put that value in every place where the letter appears. Evaluate each side separately, then compare.
]

#worked[Two proposed answers][
  Try $x=5$. The packet count gives $2 dot 5+3=13$. The other side is 11, so five fails. Try $x=4$. Now $2 dot 4+3=11$. Both counts agree. Any larger whole number puts too many buttons in the row. Any smaller one leaves us short. Four is the only solution.
]

== When the same letter appears twice

If the second packet contains two more buttons than the first, write $x+(x+2)$ for both together. Each $x$ still names the first packet's count. Giving the second $x$ a different value in the same equation would change the clue. The parentheses keep the second packet's contents together.

The setting decides which numbers to try. Button counts are *whole numbers*, $0,1,2,3,dots$. A temperature can be negative. In equations with no story or other restriction, we will allow all real numbers, including fractions and numbers such as $sqrt(2)$.

#practice[
+ Fill the blank in $7+6=square+4$. Explain why writing 13 in the blank would fail.
+ At $x=3$, evaluate $4x+1$ and $4(x+1)$. Which expression counts four identical bags each containing $x$ red beads and one blue bead?
+ Test $-2$, 0 and 2 in $3x+8=x+4$. Which values work?
+ Two identical packets and three loose buttons make twelve buttons. A friend finds $x=4.5$. What does this tell you about the clues?
+ Give two different equations with solution 6. Make the second equation have the letter on both sides and check it.
][
+ Both sides must equal 13. Nine plus four gives 13, whereas 13 plus four gives 17.
+ The first expression gives $12+1=13$. The second gives $4 dot 4=16$. Each bag includes its own blue bead, so multiply the whole expression $x+1$ by four.
+ At $-2$ the two sides are $-6+8=2$ and $-2+4=2$. At 0 they are 8 and 4. At 2 they are 14 and 6. Only $-2$ works.
+ The nine remaining buttons cannot split into two equal whole counts. The real number 4.5 solves $2x+3=12$, but the clues cannot all hold for whole buttons.
+ For example, $x+4=10$ and $3x=x+12$. At 6 the first gives $10=10$ and the second gives $18=18$. Other equations can describe the same value.
]

= What keeps a scale level?

Three identical empty jars and a 6-ounce weight balance a 30-ounce weight. If we remove the 6-ounce weight from the left pan, what must happen on the right?

#plate[
  #image("../art/equations-scale.svg", alt: "The left pan holds three jars of weight x and a six-ounce weight. The right pan holds 30 ounces. The beam is level.", width: 98%)
][Each jar weighs $x$ ounces. The numbers on the weights are also in ounces.]

We can replace the 30-ounce weight by weights of 6 and 24 ounces. Removing 6 ounces from each side keeps the pans level. Three jars weigh 24 ounces, so each jar weighs eight ounces.

== Keeping exactly the same solutions

Write each new equation on its own line. At each step, apply one change to both sides.

$ 3x + 6 &= 30 \
  3x + 6 - 6 &= 30 - 6 \
  3x &= 24 \
  (3x)/3 &= 24/3 \
  x &= 8 $

If the first line is true, every later line is true. Now read upward. Multiply both sides of $x=8$ by three and add six to both sides. We recover the starting equation. Going both ways proves that the equations have exactly the same solutions. We call such equations *equivalent*.

#idea[Operations you can undo][
  Add or subtract the same number on both sides. Multiply or divide both sides by the same *nonzero* number. Each move has an inverse operation that takes you back.
]

Why exclude zero? Multiply $x=8$ by zero and you get $0=0$. Every number now works. Nothing in that last line tells you how to recover eight.

== Undo the outside operation first

In $5x-7$, you multiply by five before subtracting seven. Starting from the result, add seven before dividing by five. These are the moves you would make to unpack a box inside a wrapped parcel. Remove the wrapping before opening the box.

#worked[When the unknown is being subtracted][
  Solve $19-3t=31$. Subtract 19 from each side to get $-3t=12$. The coefficient, the number multiplying $t$, is $-3$. Divide both sides by $-3$ to find $t=-4$. The original left side becomes $19-3(-4)=19+12=31$.
]

You could instead add $3t$ to both sides first. That gives $19=31+3t$, and subtracting 31 leaves $-12=3t$. The letter can sit on either side of the equals sign. Choose a route that keeps the arithmetic clear.

#practice[
+ Solve $8x+5=61$. Check the result in the first equation.
+ Solve $12=7-y$. Explain the sign of your answer before calculating.
+ Find $s$ if $s/4-3=2$. Sam divides both sides by four as his first move. Is that allowed? Is it helpful?
+ Nia writes $6x+9=45$, then $6x=45$, then $x=7.5$. Locate the first mistake and repair the solution.
+ The rule “do the same thing to both sides” seems to allow squaring. Start from $x=3$ and square both sides. Find an extra solution. What part of our reasoning breaks?
][
+ Subtract five to get $8x=56$. Division by eight gives $x=7$. The original left side is $56+5=61$.
+ Subtracting $y$ must make 7 larger, so $y$ must be negative. Subtract seven from both sides to get $5=-y$, hence $y=-5$. Indeed $7-(-5)=12$.
+ Add three to get $s/4=5$, then multiply by four to get $s=20$. Sam's move is reversible, but it gives $s/16-3/4=1/2$. There are more fractions to handle.
+ Nia removed nine from the left alone. Subtract it on the right too to get $6x=36$, so $x=6$. Substitution gives $36+9=45$.
+ Squaring gives $x^2=9$. The value $-3$ now works. Reading upward fails because two different numbers have the same square.
]

= Count a whole row at a time

A theater buys four rows of seats. In each row, $x$ seats are fixed and three fold away. A carpenter counts $4(x+3)$ seats. An usher counts $4x+12$. How can they agree before anyone tells us the value of $x$?

#plate[
  #image("../art/equations-rows.svg", alt: "Four rows each contain an unknown block of x seats and three single seats. The two sections total 4x and 12.", width: 90%)
][Count across each row, or count the two sections separately. The width marked $x$ stands for an unknown number of seats.]

The carpenter multiplies the size of one row by four. The usher counts all the fixed seats together, then the twelve folding seats. Every seat belongs to exactly one section.

#idea[The distributive law][
  $ a(b+c)=a b+a c $
  The factor outside the parentheses multiplies *every* term inside. Reversing the equality collects a common factor. For instance, $6x+18=6(x+3)$.
]

The same law works for subtraction since subtracting $c$ means adding $-c$. It also works with fractions and negative factors. In particular, $-(x-7)=-x+7$. Here the inside terms $x$ and $-7$ were both multiplied by $-1$.

== Which terms can you combine?

A *term* is one part of a sum, with its sign. In $4x+12-3x$ the terms are $4x$, $12$ and $-3x$. Four groups of $x$ minus three groups of $x$ leave one group. In symbols, $4x-3x=(4-3)x=x$. The result is $x+12$. The 12 counts individual seats, so we cannot count it as twelve groups of $x$.

#worked[Two routes through one equation][
  Suppose there are 84 seats. Start with $4(x+3)=84$. Divide by four to discover the row size, $x+3=21$. Subtract three to get $x=18$.

  Or distribute to get $4x+12=84$. Remove the twelve folding seats from the count. The 72 fixed seats divide into four rows of 18. Both routes count the same seats.
]

#worked[Remove two whole bundles][
  Solve $23-2(x+3)=7$. Distribute the factor $-2$ to get $23-2x-6=7$. Combine the constants to get $17-2x=7$, so $-2x=-10$ and $x=5$. Check by removing two bundles of eight from 23. Seven remain.
]

When in doubt about an expansion, test an easy value such as $x=0$. The expression $23-2x+6$ would give 29 at zero. The original gives 17. One such disagreement is enough to expose an error. Agreement at a single value still leaves other values to consider.

#practice[
+ Expand $5(2y-3)$, then factor $10y-15$ to return to the start.
+ Simplify $3(a+4)+2a-5$. Explain why the answer has two terms.
+ Solve $7-3(t-2)=1$. Check the signs by substituting your answer.
+ Find $p$ in $6(p-1)+2(p+3)=40$. What happens to the constants?
+ Choose a number $k$ so that $k(x+4)$ and $3x+12$ always agree. Could they agree at a single $x$ even if $k$ had a different value?
][
+ Multiply both terms by five to get $10y-15$. Both coefficients contain five, so factoring gives $5(2y-3)$.
+ Expand to $3a+12+2a-5$. Combining like terms gives $5a+7$. The number of groups and the separate units have different roles.
+ Distributing gives $7-3t+6=1$, so $-3t=-12$ and $t=4$. In the original, $7-3(4-2)=7-6=1$.
+ Expand to get $6p-6+2p+6=40$. The constants cancel. Thus $8p=40$ and $p=5$.
+ Taking $k=3$ works by distribution, and $x=0$ forces $4k=12$ for agreement everywhere. At $x=-4$ both expressions are zero for every $k$, so one test could mislead us.
]

= When both sides change

A print shop charges 12 dollars to set up a design and 2 dollars for each poster. A second shop charges 4 dollars to set up and 4 dollars per poster. The first quote starts higher but rises more slowly. How many posters give the same total price?

#plate[
  #image("../art/equations-plans.svg", alt: "Price in dollars against poster count n. Shop A starts at 12 and rises by 2 per poster. Shop B starts at 4 and rises by 4. They meet at (4, 20).", width: 88%)
][The dots mark whole numbers of posters. Read up from an order size $n$ to compare the first shop, A, with the second, B.]

Call the number of posters $n$. Write both prices in dollars for the *same* order. Equality of the prices gives
$ 12+2n=4+4n. $
Both shops charge at least two dollars per poster. Deduct that part of each quote. The reduced prices agree precisely when the original prices agree.

$ 12 &= 4+2n \
  8 &= 2n \
  4 &= n $

At four posters both totals are 20 dollars. You can also reason directly about the original eight-dollar gap. Every poster closes the gap by two dollars. Four posters close it completely.

== Subtracting a variable expression

For any order size, $2n$ is a specific number, the same for both shops. Subtracting it is reversible. This argument applies to every possible $n$.

#worked[A negative coefficient][
  Solve $3(2-x)=2x+16$. Expand to get $6-3x=2x+16$. Add $3x$ to both sides to collect positive copies on the right. Then $6=5x+16$, so $-10=5x$ and $x=-2$. The left side becomes $3(2+2)=12$. The right side also gives $-4+16=12$.
]

== When the letters disappear

For quotes of $5+3n$ and $9+3n$, subtract $3n$ to get $5=9$. One shop always costs four dollars more. No order size works.

Now compare $6+3n$ with $3(n+2)$. Expansion gives $6+3n=3n+6$. Remove $3n$ and get $6=6$. Every allowed order size works. An equation that holds for every allowed value is called an *identity*.

#idea[Three possible endings][
  After collecting terms, an equation of the form $a x=b$ has one real solution if $a$ is nonzero. If $a=0$, look at $b$. When $b=0$ every real number works. Otherwise none works. Apply any limits from the story to the result.
]

#practice[
+ Solve $7x+1=3x+17$. Find the common value of the two sides.
+ Decide how many real solutions each equation has. Explain without guessing values. First $3(x+2)=3x+5$, then $4-2(x+1)=2-2x$.
+ A shop offers a third quote of $8+3n$ dollars. When does it match the first shop? At that size, compare all three shops.
+ Two new shops charge $7+2n$ and $2+4n$ dollars. Do they ever charge the same price for a whole number of posters? Which shop is cheaper for three?
+ Choose $a$ and $b$ so that $a(x-2)=6x+b$ has every real number as a solution. Change just $b$ to get no solution, then explain why changing just $a$ in the original identity gives one.
][
+ Subtract $3x$ and then one to get $4x=16$, so $x=4$. Substitution gives 29 on each side.
+ Expansion in the first leaves $6=5$ after removing $3x$, so no value works. The second expands to $2-2x=2-2x$, true for all real numbers.
+ Set $8+3n=12+2n$. Subtract $2n$ and eight to obtain $n=4$. All three quotes are then 20 dollars.
+ The equality requires $5=2n$, so $n=2.5$. No whole order works. At three posters the totals are 13 and 14 dollars, respectively, so the first is cheaper.
+ Take $a=6$ and $b=-12$. Both sides expand to $6x-12$. Changing $b$ to zero leaves $-12=0$. Keeping $b=-12$ and changing $a$ gives $(a-6)(x-2)=0$. Since $a-6$ is nonzero, division leaves $x=2$.
]

= Fractions of one roll

A stage crew cuts a third of a ribbon roll for flags and a quarter of the *original* roll for costumes. Fifteen meters remain. Draw one bar for the whole roll. How many equal parts would make it easy to mark both cuts?

#plate[
  #image("../art/equations-roll.svg", alt: "A ribbon of length x meters is divided into 12 equal parts. Parts 1 to 4 go to flags and 5 to 7 to costumes. Parts 8 to 12 measure 15 meters.", width: 96%)
][Twelfths can be grouped into thirds or quarters. The five unshaded pieces together measure 15 meters.]

Each twelfth measures $15/5=3$ meters, so the whole roll measures $12 dot 3=36$ meters. As a check, the crew cuts 12 meters and 9 meters. The 21 meters they used plus the 15 meters left make 36 meters.

== Clearing fractions term by term

Let the original length be $x$ meters. Add up the two cuts and the remainder. Multiply both sides of the equation by 12, a common multiple of 3 and 4.

$ x/3 + x/4 + 15 &= x \
  4x + 3x + 180 &= 12x \
  180 &= 5x \
  36 &= x $

Notice the 180 in the second line. We multiplied the entire left side by 12. Leaving the 15 alone would change the equation. You can think of the second line as counting twelve identical rolls and twelve sets of leftover pieces.

#block(breakable: false)[
#worked[Keep the numerator together][
  Solve $(y-1)/3 + (y+2)/2=4$. The fraction bars group both numerators. Multiplying every term by six gives
  $ 2(y-1)+3(y+2)=24. $
  Expand and collect to get $5y+4=24$, so $y=4$. The original fractions become $3/3$ and $6/2$. Their sum is four.
]
]

== When the divisor is unknown

A 24-meter strip is cut into $n$ equal pieces, each six meters long. The equation is $24/n=6$. The number of pieces must be a positive whole number. We can multiply both sides by $n$ because it cannot be zero. Then $24=6n$, so $n=4$.

#idea[Record exclusions first][
  Division by zero is undefined. Before clearing fractions, write down which values make any denominator zero. Keep them out of your answer even if they solve the new equation.
]

#worked[A tempting answer disappears][
  Solve $(z+2)/(z-3)=5/(z-3)$. We must exclude $z=3$. For every other value, multiplication by $z-3$ is reversible and gives $z+2=5$. Its only candidate is 3, which we excluded. The original equation has no solution.
]

#practice[
+ Find $u$ if $u/5+u/2=21$. Explain the multiplier you use.
+ Solve $(x+5)/4-(x-1)/6=2$. Show the step where you remove the parentheses.
+ A crew uses a third of a roll, then a quarter of what remains. Fifteen meters are left. How long was the roll? Compare the second cut with the one in the opening problem.
+ Solve $8/(s-2)=4$, giving the excluded value first.
+ Find all real solutions of $(2x+4)/(x+2)=2$. Explain what happens at $x=-2$.
][
+ Ten is divisible by five and two. Multiplying by ten gives $2u+5u=210$, so $u=30$. The two original terms are 6 and 15.
+ Multiply by 12 to get $3(x+5)-2(x-1)=24$. Expanding gives $3x+15-2x+2=24$, so $x=7$. The original difference is $3-1=2$.
+ The last 15 meters are three quarters of the length after the first cut. That length was $15 dot 4/3=20$ meters. It was two thirds of the original, so the roll was 30 meters long. The second cut was five meters, compared with nine in the opening problem.
+ Exclude 2. Multiplying by $s-2$ gives $8=4(s-2)$, hence $s-2=2$ and $s=4$. The original fraction is $8/2=4$.
+ Exclude $-2$, where the fraction would be $0/0$. For every other input the numerator is $2(x+2)$ and division by $x+2$ gives two. All real values except $-2$ work.
]

= Choose what to measure

A framer has 220 centimeters of trim for the outline of a picture 65 centimeters wide. How tall should the picture be? Ignore waste. Trace the outline with your finger before choosing a formula.

#plate[
  #image("../art/equations-frame.svg", alt: "A rectangle has width w and height h. Opening its outline at a corner gives a straight strip of four segments, w, h, w, h.", width: 78%)
][Unfold the outline to see all four lengths in order.]

Two widths and two heights make the perimeter. With lengths measured in centimeters we have $220=2 dot 65+2h$. Subtract 130 and divide by two. The height is 45 centimeters. Checking with a second route, half the perimeter is 110 centimeters, so one width and one height must add to 110.

== A formula is an equation with several names

The general relationship $P=2w+2h$ uses $P$ for perimeter, $w$ for width and $h$ for height. A *formula* relates quantities. We can make a different quantity the subject, the one standing alone on one side.

#worked[Prepare a rule for many frames][
  Divide $P=2w+2h$ by two to obtain $P/2=w+h$. Subtract $w$ to isolate the height.
  $ h=P/2-w $
  With a perimeter of 220, each extra centimeter of width takes one from the height. Both lengths must be positive, so $0<w<110$.
]

#block(breakable: false)[A rate in dollars per meter multiplies a length in meters to give dollars. Adding a length to a price would have no meaning. Units help us choose operations.]

== Recovering an original price

A supplier takes 20 percent off the price of trim. A roll now costs 28 dollars. A student adds 20 percent of 28 back to the sale price. Try that. Does a 20 percent reduction from the proposed original return 28?

#worked[Find the base of a percentage][
  Let $p$ be the price before the sale in dollars. The discount is $0.20p$, so the price paid is $p-0.20p=0.80p$. Solve $0.80p=28$ by dividing by 0.80. The original price was 35 dollars. The seven-dollar discount was one fifth of 35. Adding a fifth of 28 gives 33.60 dollars. Reducing that by 20 percent gives only $0.80 dot 33.60=26.88$ dollars.
]

#idea[Name the unit and the whole][
  Write a short sentence saying what the letter measures. Decide what total each fraction or percentage is taken from. Build two descriptions of one quantity, then compare their units before setting them equal.
]

#practice[
+ A rectangular outline is 1.8 meters around and 35 centimeters high. Find its width in centimeters.
+ Rearrange $C=f+r d$ to give $d$ in terms of the other letters. If $C$ and $f$ are costs in dollars and $r$ is a rate in dollars per mile, what units does $d$ have? What changes if $r=0$?
+ After a 15 percent increase a music stand costs 46 dollars. Find the increase in dollars.
+ A rectangle has area 96 square centimeters. Make the width the subject of $A=w h$. Why would a height of zero cause trouble?
+ A cord costs 80 cents per meter with a cutting charge of 1.20 dollars per order. A customer pays six dollars for one length. Another buys the same total length in two separate equal orders. Find the length and both customers' total costs.
][
+ Convert 1.8 meters to 180 centimeters. Half the perimeter is 90 centimeters. Subtracting the height leaves a width of 55 centimeters.
+ Subtract $f$ and divide by $r$ to get $d=(C-f)/r$ for $r!=0$. Dollars divided by dollars per mile give miles. If $r=0$ the formula says $C=f$ whatever the distance. It gives no distance when the costs differ and allows any distance when they agree.
+ The new price is 115 percent of the old, so $1.15p=46$ gives $p=40$. The difference is six dollars.
+ For $h!=0$ divide both sides by $h$ to get $w=A/h$. At $h=0$ every finite width would give zero area. None could give 96.
+ In dollars $1.20+0.80m=6$ gives $m=4.80/0.80=6$ meters. The first customer pays six dollars. Each three-meter order costs $1.20+2.40=3.60$ dollars, so the other customer pays 7.20 dollars in all.
]

= How many can we afford?

A club has 50 dollars. A table at the fair costs 8 dollars and each display board costs 5 dollars. Eight boards and the table cost 48 dollars. Nine boards and the table cost 53. How would you write one statement that keeps *every* affordable order?

Use $n$ for the number of boards. We need $8+5n<=50$. The symbol $<=$ means “less than or equal to.” An *inequality* compares values using $<$, $<=$, $>$ or $>=$. A solution makes the comparison true.

Subtracting eight from each side leaves $5n<=42$. Dividing by five gives $n<=8.4$. Since the club buys whole boards, the possible counts run from 0 to 8. Rounding up to nine would violate the budget.

== Drawing all the answers

#plate[
  #image("../art/equations-inequalities.svg", alt: "The first arrow starts at an open circle at 2 and points left. The second starts at a solid dot at −2 and points right.", width: 95%)
][An open circle excludes its endpoint. A filled circle includes it. Follow the arrow for more solutions.]

The first line includes every real number less than two, including all values between the marked integers. The second includes $-2$ and everything to its right. Numbers satisfying *both* lie in the interval $-2<=x<2$.

== Why negatives reverse the comparison

Take two numbers with $a<b$. The gap $b-a$ is positive. Adding the same amount to both leaves the gap unchanged. Multiplying both numbers by a positive number scales the gap by that factor and keeps it positive.

Reflect both numbers across zero. The gap from $-b$ up to $-a$ is $(-a)-(-b)=b-a$, still positive. Thus $-b < -a$.

#block(breakable: false)[Multiplication or division by a negative number combines a reflection and a positive scaling. The reflection reverses the order.]

#worked[At least a little time left][
  A recording has nine four-minute tracks. Skip $k$ whole tracks, leaving at least 10 of the 36 minutes. Solve
  $ 36-4k >= 10. $
  Subtract 36 to get $-4k>=-26$. Divide by $-4$ and reverse the sign to get $k<=6.5$. At most six tracks can be skipped. Six leave 12 minutes, seven leave eight.
]

#idea[Check a side as well as the boundary][
  A boundary comes from equality. Test an easy point on either side in the original comparison to see which direction belongs in the answer. Test the boundary itself to decide how to mark it.
]

#practice[
+ Write an inequality for “the box weighs less than 12 kilograms.” Does a mass of exactly 12 qualify? What if the sign reads “at most 12 kilograms”?
+ Solve $3x+7<22$. Describe the endpoint and direction of the arrow.
+ A classmate solves $8-2x<=4$ and gets $x<=2$. Find a value that exposes the error and solve the inequality.
+ Solve $-5<3t+1<=10$. List the whole numbers in the answer, including zero if allowed.
+ The club now wants at least five boards. A different shop charges 20 dollars for setup and the table, plus three dollars per board. For which order sizes can the club afford the second shop and pay strictly less there than at the first?
][
+ With $m$ in kilograms write $m<12$. The boundary fails. “At most” gives $m<=12$, so exactly 12 qualifies.
+ Subtract seven, then divide by three to get $x<5$. Draw an open circle at five with an arrow to the left.
+ The proposed answer includes 0, but $8<=4$ is false. Subtract eight to get $-2x<=-4$. Division by $-2$ reverses the comparison and gives $x>=2$.
+ Subtract one from all three parts to get $-6<3t<=9$. Divide throughout by three. The interval $-2<t<=3$ contains the whole numbers 0, 1, 2 and 3.
+ Solve $20+3n<8+5n$ to get $12<2n$, or $n>6$. The second shop fits the budget when $20+3n<=50$, or $n<=10$. The counts 7, 8, 9 and 10 meet all requirements. For the last two counts only the second shop fits the budget.
]

= Two clues, one pair

A small theater sold nine tickets for 30 dollars. Student tickets cost two dollars and adult tickets cost five. How many of each did the theater sell?

Let $a$ count student tickets and $b$ count adult tickets. There are two totals to match. One counts tickets and one counts dollars.

$ a+b &= 9 \
  2a+5b &= 30 $

A *system* is a group of equations to satisfy together. A solution here is an ordered pair $(a,b)$. The order matters. Swapping two unequal counts would change the income.

== What one clue leaves open

The first equation alone allows $(0,9)$, $(1,8)$ and many more pairs. Each time we add a student ticket we must remove one adult ticket to keep the count fixed. Mark those pairs on a coordinate grid. They lie on a straight line.

#plate[
  #image("../art/equations-tickets.svg", alt: "The horizontal axis counts student tickets a. The vertical axis counts adult tickets b. Both lines pass through (5, 4).", width: 86%)
][The solid line records the ticket count and the dashed line records the income. The crossing lies on both lines.]

To draw the second line, choose two easy student counts. At $a=0$, $5b=30$ gives $b=6$. At $a=10$, $5b=10$ gives $b=2$. The second point meets the income clue alone. That is enough to use it when drawing the income line. Both drawings include fractional counts to show the lines clearly. The ticket problem requires whole counts.

== Substitution uses one clue inside the other

The first clue gives $b=9-a$. Whenever that clue holds, we can replace $b$ in the second clue by $9-a$. The resulting equation has just one unknown.

#worked[Recover both counts][
  $ 2a+5(9-a) &= 30 \
    2a+45-5a &= 30 \
    -3a &= -15 \
    a &= 5 $
  Return to the first clue. We get $b=9-5=4$. Five student tickets and four adult tickets give nine sales and $2 dot 5+5 dot 4=30$ dollars. The calculation confirms the crossing exactly.
]

There is a useful story behind $45-3a$. Selling nine adult tickets would bring in 45 dollars. Every switch to a student ticket reduces the total by three. To lose 15 dollars we need five switches. The algebra has recorded the same exchanges.

#practice[
+ Which clue does $(3,6)$ meet? Which does $(0,6)$ meet? Give the two totals for each pair.
+ Solve $x+y=14$ and $y=2x-1$ by substitution. Check both equations.
+ Draw the lines $x+y=6$ and $y=x+2$ using two points on each. Read their crossing and confirm by substitution.
+ At the same theater, a record shows nine tickets for 31 dollars. Can it be correct at the stated prices? Explain with the exchange argument.
+ A farm stand packs 20 fruits into a box. Apples cost 40 cents each and pears cost 65 cents each. A box costs 10.25 dollars with no packing fee. Find the two counts.
][
+ Three student and six adult tickets give nine tickets for $6+30=36$ dollars. They meet only the count clue. Zero student and six adult tickets give six tickets for 30 dollars. They meet only the income clue.
+ Substitute $2x-1$ for $y$. Then $3x-1=14$, so $x=5$ and $y=9$. The checks are $5+9=14$ and $9=2 dot 5-1$.
+ The first line passes through $(0,6)$ and $(6,0)$. The second passes through $(0,2)$ and $(4,6)$. They cross at $(2,4)$. Substitution gives $x+x+2=6$, so $x=2$ and $y=4$.
+ Starting from 45 dollars we would need a drop of 14 dollars. Each switch lowers the total by three. No whole number of switches costs 14 dollars, so the record conflicts with the prices.
+ Let $p$ count pears. Apples number $20-p$. In cents the bill is $40(20-p)+65p=1025$, so $800+25p=1025$. Thus $p=9$ and 11 apples remain. Their costs are 585 and 440 cents.
]

= Make one letter disappear

One order of two posters and three badges costs 20 dollars. A second order of three posters and two badges costs 25 dollars. The unit prices are fixed and there is no setup fee. Can you compare two larger orders containing *equal numbers of posters*?

Use $p$ dollars per poster and $q$ dollars per badge. Three copies of the first order and two copies of the second both contain six posters.

#plate[
  #image("../art/equations-eliminate.svg", alt: "Three first orders contain six posters and nine badges for 60 dollars. Two second orders contain six posters and four badges for 50 dollars.", width: 95%)
][Cover the six posters in each panel. The five extra badges on the left explain the entire ten-dollar difference.]

Subtract the second enlarged order from the first. We get $5q=10$, so a badge costs two dollars. In the original first order $2p+6=20$, giving $p=7$. The second order confirms $3 dot 7+2 dot 2=25$.

== Why elimination works

This method is called *elimination*. Writing the two equations one above the other keeps like terms together.

$ 2p+3q &= 20 \
  3p+2q &= 25 $

Multiplying each equation by a nonzero number is reversible. Next keep the second enlarged equation and replace the first by the difference. We could add the second one back to undo the change. This explains why the pair of equations keeps precisely the same solutions.

Keeping only $5q=10$ would lose information about $p$. Infinitely many poster prices fit that one line. We still need one of the original relationships to find the poster price.

#worked[Opposite signs suggest adding][
  Solve $3u+2v=20$ and $u-2v=-4$. Adding gives $4u=16$, so $u=4$. The second equation becomes $4-2v=-4$. Hence $v=4$. The first gives $12+8=20$, as required.
]

== What if both letters disappear?

Compare $2x+y=7$ and $4x+2y=15$. Twice the first equation would require $4x+2y=14$. The equations demand different values for the same expression. Their lines are parallel, with no crossing.

Replacing 15 by 14 gives the same line twice. One clue merely repeats the other. We can choose *any* real $x$ and set $y=7-2x$ to get a solution. A second line on the page may give no new information at all.

#idea[Choose a method from the coefficients][
  If one letter already stands alone, try substitution. If the same coefficient appears twice or the coefficients are simple multiples, try elimination. Use the other method to check a surprising answer.
]

#practice[
+ Solve $2x+3y=13$ and $2x-y=1$. State which equation you subtract from which.
+ Solve $3a+2b=19$ and $5a+3b=31$ by matching the coefficients of $b$.
+ How many real solutions satisfy $x-3y=2$ and $-2x+6y=-4$? Give two if possible. What changes if the second right side becomes 4?
+ A menu lists four rolls and two drinks for 18 dollars, and six rolls and three drinks for 27 dollars. Does that fix the price of one drink? Give evidence.
+ A classmate adds $x+y=8$ and $x-y=2$ to get $2x=10$. They report that $(5,100)$ is a solution because $x=5$. Explain the missing step and complete it.
][
+ Subtract the second equation from the first. Then $4y=12$, so $y=3$ and $2x-3=1$ gives $x=2$. The first equation gives $4+9=13$.
+ Multiply the first equation by three and the second by two. Subtract $9a+6b=57$ from $10a+6b=62$ to get $a=5$. Then $15+2b=19$ gives $b=2$.
+ The second equation is $-2$ times the first. Both $(2,0)$ and $(5,1)$ work, as does every pair $(2+3y,y)$. Changing the right side to 4 contradicts the required $-4$, so no pair works.
+ Both orders reduce to two rolls and one drink for nine dollars. A roll at three dollars permits a three-dollar drink. A roll at four permits a one-dollar drink. Both price lists match both orders.
+ The sum eliminates $y$ and leaves its value undetermined. Keeping the first equation gives $5+y=8$, so $y=3$. The second gives $5-3=2$. The proposed pair would have sum 105.
]

= One distance, two places

A marker stands at 3 on a long measuring tape with a zero in the middle. A second marker is exactly five units from it. Before calculating, point to the two directions in which you could travel.

#plate[
  #image("../art/equations-distance.svg", alt: "Arrows of equal length start at 3 and reach −2 to the left and 8 to the right.", width: 96%)
][A five-unit walk from 3 ends at $-2$ or 8. The two positions have the same distance from 3.]

The signed change from 3 to a position $x$ is $x-3$. Its *absolute value*, written $abs(x-3)$, gives the distance regardless of direction. The absolute value of a positive number is that number. For a negative number, take its opposite. Zero has absolute value zero.

The equation $abs(x-3)=5$ means that $x-3=5$ or $x-3=-5$. Add three to each possibility to obtain $x=8$ or $x=-2$. We have accounted for every direction along the line.

#worked[When the center is hidden][
  Solve $abs(2x+1)=7$. Either $2x+1=7$, giving $x=3$, or $2x+1=-7$, giving $x=-4$. The values lie equally far from $-1/2$, the point where $2x+1$ is zero. Substituting produces $abs(7)$ and $abs(-7)$.
]

What about $abs(2x+1)=-7$? A distance cannot be negative, so there are no solutions. If the right side were zero there would be just one, $x=-1/2$.

== Squaring also hides a sign

The notation $sqrt(25)$ names the *nonnegative* number whose square is 25. It names five. The equation $s^2=25$ asks for *every* number whose square is 25. Both 5 and $-5$ work. We write the pair as $s=plus.minus 5$.

#block(breakable: false)[To see why there are no other real solutions, compare two different nonnegative lengths. The larger square has room for the smaller square with positive area left over. Thus only one nonnegative length can have a given square. Every negative number has the same square as its positive opposite.]

#idea[Take the root of the entire square][
  $ sqrt(u^2)=abs(u) $
  For $d>0$, the equation $u^2=d$ gives $u=sqrt(d)$ or $u=-sqrt(d)$. For $d=0$ both choices give zero. For $d<0$ no real number works.
]

To square $x-1$, use the distributive law twice. Multiply each term of the first copy by the entire second copy.
$ (x-1)(x-1)=x(x-1)-(x-1)=x^2-2x+1 $

#worked[Reject an extra candidate][
  In $sqrt(x+1)=x-1$, the right side must be nonnegative, so $x>=1$. Squaring gives $x+1=x^2-2x+1$, or $3x=x^2$. Since $x>=1$ we can divide by $x$, obtaining $x=3$. Checking gives $sqrt(4)=2$. Without the sign restriction, $x=0$ would also solve the squared equation, but it gives $1=-1$ in the original.
]

#practice[
+ Solve $abs(x+4)=3$ and mark both solutions on a number line. Where is their midpoint?
+ Which numbers have distance *less* than three from $-4$? Explain what happens to the endpoints.
+ Find every real $t$ with $(t-2)^2=18$. Give exact answers, keeping the square root.
+ Find $sqrt((-6)^2)$. Explain why someone might report a negative answer.
+ A friend squares both sides of $sqrt(3y+4)=-2$ and obtains $y=0$. Test it. How could you decide the original question at a glance?
][
+ The signed change $x+4$ equals 3 or $-3$. Thus $x=-1$ or $x=-7$. The midpoint is $(-1-7)/2=-4$.
+ The points are strictly between the two positions from the first problem, so $-7<x < -1$. Each endpoint is exactly three units away and is excluded.
+ Either $t-2=sqrt(18)$ or $t-2=-sqrt(18)$. Adding two gives $2+sqrt(18)$ and $2-sqrt(18)$. Subtracting two and squaring either result gives 18.
+ The inner square is 36, whose nonnegative square root is six. Canceling the square and root without keeping an absolute value would incorrectly return $-6$.
+ Substitution gives $sqrt(4)=2$, which differs from $-2$. The left side of the original is nonnegative wherever it is defined, so no real input can make it negative.
]

= Rectangles and factors

A rectangular banner measures $x+2$ meters by $x+3$ meters. Its area is 56 square meters. How can we work backward from an area to a length when *both* dimensions depend on the same unknown?

#plate[
  #image("../art/equations-product.svg", alt: "Splitting sides x + 2 and x + 3 gives a square of area x², strips of areas 2x and 3x, and a corner of area 6.", width: 49%)
][The area of the whole rectangle equals the sum of the four smaller areas.]

Reading across the picture gives
$ (x+2)(x+3)=x^2+2x+3x+6=x^2+5x+6. $
We could also split the first factor and multiply each term by $x+3$, giving $x(x+3)+2(x+3)$. That algebra also works for negative numbers that cannot be drawn as lengths.

A *quadratic equation* can be put in the form $a x^2+b x+c=0$ with $a!=0$. Subtracting 56 from our area equation yields
$ x^2+5x-50=0. $

== Undo the multiplication

To *factor* an expression is to write it as a product. For any numbers $m$ and $n$, distributing gives
$ (x+m)(x+n)=x^2+(m+n)x+m n. $
#block(breakable: false)[
We need product $-50$ and sum 5. The negative product calls for opposite signs. Ten and $-5$ work, giving
$ (x+10)(x-5)=0. $
]

#idea[The zero product rule][
  If a product $A B$ is zero, then $A=0$ or $B=0$, possibly both. To see this, take the case $A!=0$. Dividing $A B=0$ by $A$ forces $B=0$. The other case already has $A=0$.
]

Thus $x=-10$ or $x=5$. At $-10$ the proposed side lengths are negative. At five the banner measures seven by eight meters, with area 56. Only five fits the problem.

The zero matters. From $A B=56$ we cannot conclude that one factor is 56. Seven and eight show the danger.

#worked[A solution that division would lose][
  Solve $4x^2=12x$. Bring everything to one side and factor the common term.
  $ 4x^2-12x=4x(x-3)=0 $
  Either $4x=0$ or $x-3=0$, giving 0 or 3. Dividing the starting equation by $x$ immediately would discard the zero solution. Division is safe only after dealing with that possibility.
]

#practice[
+ Expand $(x-4)(x+7)$ and point out which terms give the coefficient of $x$.
+ Factor and solve $x^2-7x+12=0$. Check both answers.
+ Solve $3x^2+6x=0$. Explain how to keep the solution that simple cancellation could lose.
+ Solve $(2x-1)(x+4)=0$. Give a different equation with exactly the same two solutions.
+ A rectangular rug has length five feet greater than its width. Its area is 84 square feet. Find its dimensions. Which root do you reject and why?
+ Does $x^2+6x+9=0$ have two distinct roots? Factor to decide.
][
+ The products give $x^2+7x-4x-28=x^2+3x-28$. The cross terms $7x$ and $-4x$ give the coefficient three.
+ We need product 12 and sum $-7$, so use $-3$ and $-4$. The factors $(x-3)(x-4)$ vanish at 3 and 4. The original values are $9-21+12=0$ and $16-28+12=0$.
+ Factor out $3x$ to get $3x(x+2)=0$. Either $x=0$ or $x=-2$. Factoring instead of dividing keeps the case $3x=0$.
+ Set each factor to zero to obtain $1/2$ and $-4$. For example, expanding gives $2x^2+7x-4=0$ with the same solutions.
+ Let $w$ be the width in feet. Then $w(w+5)=84$, so $w^2+5w-84=(w+12)(w-7)=0$. Width $-12$ is impossible. Width seven and length twelve give 84 square feet.
+ Factoring gives $(x+3)^2=0$. Each factor gives $x=-3$, so there is one distinct real solution. We call it a repeated root.
]

= Build a square

Some quadratic equations resist a search for integer factors. A drawing suggests a method that works even when the answers are irrational. Begin with $x^2+6x=40$. Picture a square of side $x$ and a strip of width six along its edge.

#plate[
  #image("../art/equations-complete.svg", alt: "Two strips of size x by 3 sit along adjacent sides of a square of side x. A corner square of area 9 is missing.", width: 96%)
][Split the strip into two strips of width three. Slide one below the square. The missing corner measures three by three.]

Adding the missing area of nine on both sides gives
$ x^2+6x+9 &= 40+9 \
  (x+3)^2 &= 49. $
The expression inside the square is 7 or $-7$. Subtract three to find $x=4$ or $x=-10$. The first makes sense as a length. Both solve the equation because the identity $(x+3)^2=x^2+6x+9$ holds for every real number.

== Half the middle coefficient

Why did we choose three? When we expand $(x+h)^2$ the middle term is $2h x$, from two identical strips. To get $b x$, choose $h=b/2$. The missing constant is then $(b/2)^2$.

#block(breakable: false)[
#worked[An exact root to keep][
  Solve $x^2-8x+11=0$. Move 11 to the right, halve $-8$ and square the result. Add 16 to both sides.
  $ x^2-8x+16 &= 5 \
    (x-4)^2 &= 5 \
    x &= 4 plus.minus sqrt(5) $
  The two answers sit equally far from 4. Check by writing the original expression as $(x-4)^2-5$. Either answer makes it zero.
]
]

== A formula derived from the same picture

For a general quadratic $a x^2+b x+c=0$ with $a!=0$, divide every term by $a$. Leave the constant on the right. The coefficient of $x$ is now $b/a$, so we add $(b/(2a))^2$ on both sides.

$ x^2 + b/a x &= -c/a \
  (x+b/(2a))^2 &= (b^2-4a c)/(4a^2) $

Multiply by $4a^2$ to obtain $(2a x+b)^2=b^2-4a c$. The number on the right has a useful name, the *discriminant* $D=b^2-4a c$. Since a square cannot be negative, $D<0$ means no real solutions. When $D=0$ there is one. When $D>0$ there are two.

#idea[Quadratic formula][
  If $D>=0$, take both possible signs for the square root, subtract $b$ and divide by $2a$.
  $ x=(-b plus.minus sqrt(b^2-4a c))/(2a) $
  The denominator applies to the whole numerator. Use the signed coefficients from the equation with zero on the other side.
]

#block(breakable: false)[
#worked[Keep the negative constant][
  In $2x^2+3x-4=0$ the coefficients are $2$, $3$ and $-4$. The discriminant is
  $ D=3^2-4 dot 2 dot (-4)=41. $
  The two roots are
  $ (-3+sqrt(41))/4 "and" (-3-sqrt(41))/4. $
  Since $6<sqrt(41)<7$, the first lies between $3/4$ and 1 and the second lies between $-5/2$ and $-9/4$. These bounds give a quick check on any decimal approximation.
]
]

== Decide how much work to do

Read the equation before choosing a method. A visible product equal to zero calls for the zero product rule. For an isolated square, check whether the other side is positive, zero or negative. If simple factors fail, completing the square shows the center of the answers. The quadratic formula carries out the same work for arbitrary coefficients.

#practice[
+ What number completes $x^2+10x$ to a square? Repeat for $x^2-3x$.
+ Complete the square to solve $x^2+2x-7=0$. Give the midpoint of the two answers.
+ For each expression, decide how many distinct real roots it has when set equal to zero. Use $x^2+4x+5$, $4x^2-4x+1$ and $3x^2-x-2$.
+ Use the quadratic formula to solve $3x^2+2x=4$. Keep exact values.
+ A classmate divides $2x^2+12x=14$ by two and writes $x^2+6x=14$. Repair the error and solve by completing the square.
+ Find all values of $k$ for which $x^2-6x+k=0$ has two distinct real solutions. Show why the answers, when they exist, are equally far from 3.
][
+ Half of ten is five, so add 25 to get $(x+5)^2$. Half of $-3$ is $-3/2$, so add $9/4$ to get $(x-3/2)^2$.
+ Move the constant and add one to get $(x+1)^2=8$. The solutions $-1+sqrt(8)$ and $-1-sqrt(8)$ have midpoint $-1$ because the root terms cancel when added.
+ The discriminants are $16-20=-4$, $16-16=0$ and $1+24=25$, respectively. Thus the equations have zero, one and two distinct real roots.
+ Move four to the left, giving $a=3$, $b=2$, $c=-4$. Then $D=4+48=52$. Hence $x=(-2 plus.minus sqrt(52))/6=(-1 plus.minus sqrt(13))/3$.
+ The right side must also be divided by two. We obtain $x^2+6x=7$, then $(x+3)^2=16$. Subtract three from 4 and from $-4$ to get $1$ and $-7$.
+ Completing the square gives $(x-3)^2=9-k$. There are two distinct real roots when $9-k>0$, or $k<9$. They are $3 plus.minus sqrt(9-k)$, each at distance $sqrt(9-k)$ from 3.
]

= Design a tiled mural

The entrance to a theater has space for a mosaic. The artist draws a rectangular picture three tiles wider than it is tall. A gold rim one tile thick surrounds the picture on all four sides. The artist wants ten more teal tiles than gold tiles *inside* the picture. No tiles may be cut.

Start with a small version on squared paper. Give the center four rows. Make each row three tiles longer than the number of rows. Then draw the rim. How can you count the corners exactly once?

#plate[
  #image("../art/equations-mural.svg", alt: "A center with 4 rows of 7 tiles sits inside a one-tile rim. The whole mosaic has 6 rows of 9 tiles.", width: 84%)
][A sample grid with four rows inside. The shading separates the rim from the center before the center colors are chosen.]

== Record what changes

Let $x$ be the number of rows *inside* the rim. The center has $x+3$ columns. The whole mosaic has $x+2$ rows and $x+5$ columns because each dimension gains one tile at each end.

#worked[Check the sample in two ways][
  At $x=4$ the center contains $4 dot 7=28$ tiles. The total is $6 dot 9=54$. Subtracting gives 26 rim tiles.

  Or use two full rows of nine across the top and bottom, then four tiles on each side between them. That gives $18+8=26$. Counting two full columns as well as two full rows would count the four corners twice.
]

For any size we can repeat that second count. Write $R$ for the rim count, $C$ for the center count and $N$ for the total.
$ R &= 2(x+5)+2x=4x+10 \
  C &= x(x+3) \
  N &= (x+2)(x+5) $
Expanding gives $C+R=x^2+7x+10=N$. This check works for every size. If the two expressions had different constant terms, we would know to look again at the corners.

== Two kinds of unknown

Suppose a sample center has 28 tiles. If $t$ and $g$ count teal and gold tiles *inside*, the artist's instruction gives
$ t+g=28 "and" t-g=10. $
Adding yields $2t=38$, so $t=19$ and $g=9$. The entire sample would need $9+26=35$ gold tiles. The ten-tile difference applies only to the center. Keeping the two gold counts separate will matter when you prepare an order.

#idea[An early check on the design][
  For any whole $x$, one of $x$ and $x+3$ is even. Thus $C$ is always even. Splitting the center equally and then switching five tiles from gold to teal creates a difference of ten, provided each half has at least five tiles.
]

== The order sheet

The first wall takes a mosaic of exactly 88 tiles including the rim. The shop charges a fixed price for each color. It provides two sample receipts, both for tiles alone.

#plate[
  #table(columns: 3,
    [Teal tiles], [Gold tiles], [Price in cents],
    [2], [3], [630],
    [3], [2], [620],
  )
][Treat each receipt as a separate equation using the same two unit prices.]

A single package of adhesive costs 12.80 dollars and covers any one design under consideration. Buy exactly the tiles used. Work in cents until you state the final cost.

For a second wall the artist may choose any size obeying the same shape and color rules. The new budget is 190 dollars including adhesive. To show that a proposed design is the largest affordable one, calculate the next size too. Explain why still larger versions cannot become cheaper.

#practice[
+ Find the first center's height by solving an equation for the 88 tiles. Reject any unsuitable value. State the outer dimensions and count the rim two ways.
+ Determine the number of each color inside the first center. Write the full order including the rim. Check that the two order counts have the right total.
+ Use both receipts to find the two unit prices. Calculate the complete first bill in dollars including adhesive.
+ Another artist proposes a center with exactly nine more teal tiles than gold tiles, keeping the same shape. Could that work for any whole number of rows? Explain.
+ For the second wall, test $x=8$ and $x=9$ under the original ten-tile rule. Determine the largest affordable height. Justify your choice for all larger heights.
+ An installer has 50 gold tiles available for the rim alone. Ignoring prices, what is the largest allowed center height? Would using exactly 48 gold tiles on the entire rim be possible? Give a reason that does not depend on trying every size.
][
+ From $(x+2)(x+5)=88$ we get $x^2+7x-78=(x+13)(x-6)=0$. Reject $-13$ rows. A $6 times 9$ center gives an $8 times 11$ mural. The rim has $88-54=34$ tiles, also $4 dot 6+10=34$.
+ Add $t+g=54$ and $t-g=10$ to get $2t=64$. Thus $t=32,g=22$. Order 32 teal and $22+34=56$ gold tiles, totaling 88.
+ Let $u,v$ be the teal and gold prices in cents. Subtract $2u+3v=630$ from $3u+2v=620$ to get $u-v=-10$. Putting $u=v-10$ in the first receipt gives $5v=650$. Thus $v=130,u=120$. The bill is $32 dot 120+56 dot 130+1280=12400$ cents, or 124 dollars.
+ The center area $x(x+3)$ is even because one factor is even. Then $t-g=(t+g)-2g$ is even too, ruling out nine.
+ At eight rows the 88 center tiles split into 49 teal and 39 gold. Add 42 gold for the rim. The bill in cents is $49 dot 120+81 dot 130+1280=17690$. At nine rows the 108 split into 59 teal and 49 gold. Add 46 gold for the rim to get $59 dot 120+95 dot 130+1280=20710$ cents. Each extra row increases both color counts and the rim cost, so eight is the largest height within 190 dollars.
+ Solving $4x+10≤50$ gives $x≤10$. Ten rows work with 70 teal and 60 gold inside and 50 gold on the rim. A rim of 48 would require $x=(48-10)/4=9.5$, a fractional row.
]
