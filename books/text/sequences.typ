#import "../press.typ": *
#show: course.with("sequences", 13, 16, [Can you count the lights in the hundredth pattern without building the other ninety-nine?])
#start[You can calculate with fractions, substitute a number into a formula, solve a linear equation, and use whole-number powers.][You will turn a growing design into a rule, prove the rule, add many terms, and predict the long-term behavior of a repeating process.]

= Which picture comes next?

Make a lantern out of square lights. Begin with a stack of three. Each time the lantern grows, attach a column of two lights to each side of the bottom two rows. Take a moment to draw the fifth lantern. How many lights will be on its bottom row? How many will there be altogether?

#plate[
  #image("../art/sequences-lanterns.svg", width: 96%, alt: "Four lanterns have 3, 7, 11 and 15 lights. Each new lantern adds two lights on the left and two on the right of the lower rows.")
][The warm squares are the new lights. A picture number counts the stages, including the original stack.]

The fifth lantern has nine lights on each of its bottom two rows, then one at the top. That makes $9 + 9 + 1 = 19$. A second way to count starts with the stack. Four additions of four lights give $3 + 4 times 4 = 19$. These two counts will still agree when the drawing gets too big for your paper.

== Positions and values

A *sequence* is an ordered list, finite or continuing forever. Each entry is a *term*. Its *index* tells us where to look. The notation $a_5$ means the term of sequence $a$ at index 5. Read it aloud as “a sub five.” There is no multiplication here.

#plate[
  #table(columns: 6,
    table.header([Index $n$], [1], [2], [3], [4], [5]),
    [Lights $a_n$], [3], [7], [11], [15], [19],
  )
][Position 3 contains the value 11. Position 11 is much farther along.]

At stage $n$, the lantern has undergone $n-1$ additions. The count from the stack gives
$ a_n = 3+4(n-1) = 4n-1, quad n = 1,2,3,dots.c $
This is an *explicit rule*. You can go straight to any allowed index. The hundredth lantern takes $4 times 100-1=399$ lights. Check the row count. Each bottom row starts with one light and gets two longer at each addition. Its length is $1+2(n-1)=2n-1$, so twice the row length plus the top light also gives $4n-1$.

#worked[Can a lantern have exactly 250 lights?][
  Test whether 250 occurs as a value. Solving $4n-1=250$ gives $n=251/4=62.75$. Our design has no stage 62.75. Its 62nd and 63rd stages take 247 and 251 lights, respectively. With 250 available lights, stage 62 is the largest one you can finish.
]

== What does a list leave unsaid?

Imagine finding just the numbers $3,7,11,15$ on a scrap of paper. Extending the constant increase gives 19. There is another perfectly precise rule. Add four until the value reaches 15, then repeat 15 forever. A four-stage light show might work that way if its controller has a limit.

#idea[Where a prediction gets its force][
  A short list can suggest many rules. The instruction to add two lights to each side at every stage settles which continuation fits the lantern. Say what your rule assumes.
]

Some lists start at index 0. If $b_0$ counts the lights *before* any additions and $b_k$ counts them after $k$ additions, then $b_k=3+4k$. Thus $b_4=a_5$. To compare two tables, check the meaning of their first columns.

#practice[
+ Find $a_8$ and the length of a bottom row at stage 8. Verify your total by counting rows.
+ A notebook says $c_n=5n+2$ for $n=0,1,2,dots.c$ Write the first four terms. What is the index of the fourth term?
+ Is 543 a lantern count? If it is, give the stage. Repeat for 545.
+ Give two rules that start $2,4,8$ but predict different fourth terms. Describe an activity that follows one rule.
+ A student writes “after 25 additions there are $a_(25)$ lights.” Correct the statement and find the count.
][
+ The rule gives $4 times 8-1=31$. A bottom row has $2 times 8-1=15$ lights. The rows account for $15+15+1=31$.
+ Substitute $0,1,2,3$ in turn to get $2,7,12,17$. Three moves from the starting index 0 reach index 3, the fourth term.
+ For 543 we get $n=544/4=136$, a valid stage. For 545 we get $546/4=136.5$, between two stages.
+ Double each term to get 16 next. Alternatively, add successive even numbers $2,4,6,dots.c$ to get 14 next. For the doubling rule, start with two slips and cut every slip in two at each step.
+ The starting lantern already counts as stage 1. Twenty-five additions give $a_(26)=3+4 times 25=103$.
]

= Counting the gaps

The first row of an outdoor theater has 14 seats. Every row behind it has six more seats than the row in front. A builder needs the seat count for row 8. Would you add six seven times or eight times?

#plate[
  #image("../art/sequences-steps.svg", width: 96%, alt: "Seat count rises in a straight line from 14 in row 1 to 56 in row 8. A step of four rows from row 4 adds 24 seats.")
][One move to the right adds six seats. From row 4 to row 8 there are four moves, even though five rows appear in that part of the list.]

Row 8 has $14+7 times 6=56$ seats. Mark your place with a finger on row 1, then count each gap as you move. The number of gaps drives the calculation.

#idea[An arithmetic sequence][
  If the difference $a_(n+1)-a_n$ is the same number $d$ at every step, the sequence is arithmetic. For any two indices $j$ and $n$ in the list,
  $ a_n=a_j+(n-j)d. $
  Starting at index 1 gives $a_n=a_1+(n-1)d$.
]

Moving forward $n-j$ gaps contributes $n-j$ equal changes. Moving backward undoes the changes, so the negative sign of $n-j$ takes care of the direction. A negative $d$ makes the sequence decrease. With $d=0$, the terms are constant.

== Reconstructing a damaged plan

#worked[Only two rows are legible][
  On another plan, row 5 has 37 seats and row 12 has 65. The note “equal increases” survived. To recover the change per row, divide the total change by the number of gaps.
  $ d=(65-37)/(12-5)=28/7=4. $
  Go back four rows to get $a_1=37-4 times 4=21$. Now $a_n=21+4(n-1)=4n+17$. Test both surviving entries. We get $4 times 5+17=37$ and $4 times 12+17=65$.
]

A row number is a whole number. The formula $4x+17$ also makes sense at $x=5.5$, but the plan has no halfway row. On a graph, mark individual dots. The rise divided by the run between any two dots is $d$. Drawing a guide line helps to see that fact.

== The first time a rule crosses a mark

A roll holds 240 meters of ribbon. Each completed row of decorations uses 17 meters. Let $r_k=240-17k$ count the ribbon left after $k$ rows. This time the starting index really is zero. When will less than 50 meters remain?

Subtracting 50 from 240 tells us that we must use *more* than 190 meters. Solve $17k>190$. Eleven rows use 187 meters, while twelve use 204, so the first such index is 12. Notice the advantage of checking both sides of the boundary.

The formula also gives $r_(15)=-15$. In the workshop this says row 15 would be short of ribbon. The sequence of actual remainders ends at $k=14$, with two meters left. A formula and the set of indices where it models a situation belong together.

#worked[Fill the spaces evenly][
  Put three numbers between 18 and 4 to make an arithmetic sequence. Three inserted terms give four gaps. Each change is $(4-18)/4=-3.5$. Reading across gives $18,14.5,11,7.5,4$. The center is the average of the endpoints because each endpoint is two equal steps from it.
]

== Compare two plans

The first hall starts with 14 seats per row and grows by six. The second starts with 21 and grows by four. Which hall has the larger row at the back? That depends on where the back is.

Subtract the second count from the first, keeping the index the same in both plans.
$ (14+6(n-1))-(21+4(n-1))=2n-9. $
The difference starts at $-7$ and increases by two with every row. At row 4 it is $-1$. At row 5 it is $+1$. The first hall overtakes the second between those rows and keeps the lead. No pair of corresponding rows has equal counts because $2n-9=0$ would require $n=4.5$.

#practice[
+ Find the common difference and the 20th term of $11,8,5,2,dots.c$ assuming the rule is arithmetic.
+ A sequence has $a_3=10$ and $a_9=34$. Assuming equal differences, find $a_1$ and $a_(30)$.
+ How many full rows can the original theater fit if no row may have more than 80 seats? Include the last legal row.
+ Insert four equally spaced terms between $-2$ and 13.
+ For three consecutive arithmetic terms $x,y,z$, prove $2y=x+z$. Does $2y=x+z$ also guarantee equal gaps?
][
+ Each gap is $8-11=-3$. There are 19 gaps to term 20, so $a_(20)=11+19(-3)=-46$.
+ Six gaps produce a rise of 24, so each adds four. Go back two from term 3 to get $a_1=2$. Then $a_(30)=2+29 times 4=118$.
+ Solve $14+6(n-1)<=80$. This gives $n-1<=11$ or $n<=12$. Row 12 has 80 seats and row 13 would need 86. Twelve rows fit.
+ The end-to-end change is 15 across five gaps. Add three each time to get $1,4,7,10$ between the endpoints.
+ Equal gaps give $y-x=z-y$. Add $x+y$ to both sides for the identity. Subtracting the same amount reverses the argument, so the identity also guarantees equal gaps.
]

= Multiplying at each step

Fold a strip in half and mark the length of one panel. Unfold, then mark the lengths you would get by folding twice, three times, and so on. Write each as a fraction of the original length.

#plate[
  #image("../art/sequences-paper.svg", width: 96%, alt: "Four strips of the same width show the whole strip, the left half, the left quarter and the left eighth shaded.")
][Every outline represents the whole strip. The colored panel occupies half as much space at each new step.]

The amounts subtracted keep changing. The multiplier stays at $1/2$. Taking the original length as one unit, the length after $n$ folds is $(1/2)^n$, beginning with $(1/2)^0=1$.

#idea[A geometric sequence][
  Fix a multiplier $q$. If $a_(n+1)=q a_n$ at every step, the sequence is geometric. When the first term is $a_1$, multiplying across $n-1$ gaps gives
  $ a_n=a_1 q^(n-1). $
  With $q=0$, keep the given first term and set every later term to zero.
]

To find a multiplier from a list, divide a term by its nonzero predecessor. Check all the gaps you can. The terms $2,6,18,55$ begin with two ratios of three, yet $18 times 3=54$, so one multiplier fails. Division also needs care when zeros occur. Once a geometric sequence reaches zero, every later term must stay there.

== Percentage changes have a base

#worked[A shrinking print][
  A drawing is 80 centimeters wide. Each photocopy is made at 75% of the width of the preceding copy. Set $w_0=80$ for the original. Then
  $ w_1=60, quad w_2=45, quad w_3=33.75. $
  The second reduction takes 25% of 60, which is 15 centimeters. Subtracting 20 each time would model a constant loss in centimeters. Our rule is $w_n=80(3/4)^n$.
]

An increase of 20% means keeping the whole amount and adding an extra fifth. The multiplier is $1+0.20=1.20$. A decrease of 20% has multiplier $0.80$. Applying the two in turn multiplies by $1.20 times 0.80=0.96$, leaving 96% of the start. The larger second base makes the decrease larger than the increase in absolute size.

== When the sign matters

A small cart starts 16 centimeters to the right of a marker. At each turn it passes the marker and stops half as far from it on the other side. Write rightward positions as positive. The positions are
$ 16, -8, 4, -2, 1, -1/2, dots.c $
The ratio is $-1/2$. Distances to the marker have ratio $1/2$. A sequence can get closer to a target without always increasing or always decreasing.

#worked[What happened between two readings?][
  Suppose $a_2=12$ and $a_4=3$. Two equal multiplications give $12q^2=3$, so $q^2=1/4$. The middle reading could be 6 or $-6$. If we know that all readings are lengths and hence nonnegative, only 6 fits. Two gaps hide the sign of the multiplier.
]

For nonzero starting values, $abs(q)$ controls whether sizes grow, shrink, or stay the same. The sign of $q$ controls whether the sequence flips sides of zero. These are two different questions.

== Which copier reaches the target first?

One copier takes 10 centimeters off the current width each time. The other keeps 75% of the current width. Starting at 80 centimeters, which first reaches a width of 30 centimeters or less?

#plate[
  #table(columns: 7,
    table.header([Copy], [0], [1], [2], [3], [4], [5]),
    [Fixed cut], [80], [70], [60], [50], [40], [30],
    [75%], [80], [60], [45], [33.75], [25.31], [18.98],
  )
][Widths are in centimeters. The last two entries in the bottom row have been rounded for display.]

The percentage copier reaches the target on copy 4, one step earlier. Ask the same question with a target width of 10 centimeters. The fixed cut gets there on copy 7. The percentage copier gives about 10.68 on copy 7 and 8.01 on copy 8. Its lead disappears as the cuts get smaller. Use unrounded numbers for each new multiplication so that a rounded entry does not decide the outcome.

#practice[
+ A sequence begins $4,12,36,dots.c$ and is geometric. Find $a_6$ and an explicit rule starting at index 1.
+ A 100-centimeter strip is shortened by 10% three times. What is left? Compare with three cuts of 10 centimeters each.
+ Which lists can be geometric? Give a multiplier or the gap that fails. Use $5,0,0$, then $0,0,3$, then $-3,6,-12$.
+ The cart starts at index 0. Find the first index when its distance is strictly below one centimeter. On which side does it stop?
+ Three positive geometric terms have endpoints 8 and 18. Find the middle term. Explain why the arithmetic middle would differ.
][
+ The multiplier is $12/4=3$. We have $a_n=4 times 3^(n-1)$ and $a_6=4 times 243=972$.
+ The new base is 90% of the old each time. This leaves $100(0.9)^3=72.9$ centimeters. Three fixed cuts leave 70 centimeters.
+ The first works with $q=0$. In the second, no multiplier takes zero to three. The last works with $q=-2$ at both gaps.
+ The distances at indices 4 and 5 are 1 and $1/2$. Each earlier one is larger. Index 5 is odd, so the cart stops to the left.
+ Two steps give $q^2=18/8=9/4$. Positivity requires $q=3/2$, giving 12. Equal additions would put the middle at $(8+18)/2=13$ because the two gaps would each be five.
]

= A total is another sequence

A small theater has five rows of $3,5,7,9,11$ seats. A printer needs one ticket per seat. Knowing the last row holds 11 people helps the builder, but how many tickets should the printer make?

Let $S_n$ count the seats in the first $n$ rows. Keeping a running total gives $3,8,15,24,35$. Each new row adds exactly its own number of seats, so $S_n=S_(n-1)+a_n$, starting at $S_0=0$. In particular, you can get the original term back by subtracting two consecutive totals.

== Two copies fit together

#plate[
  #image("../art/sequences-pair.svg", width: 96%, alt: "Five rows pair 3 with 11, 5 with 9, 7 with 7, 9 with 5 and 11 with 3 to fill a rectangle.")
][Pair the theater with a copy whose rows run in reverse. Every combined row holds 14 seats.]

The rectangle contains $5 times 14=70$ seats, twice the number we need. Print 35 tickets. Why does the pairing always work for an arithmetic sequence? Going down one row adds $d$ to the first copy and subtracts $d$ from its partner. Every pair therefore has the same sum as the first pair.

#idea[Summing equal changes][
  For an arithmetic sequence with $n$ terms, the double rectangle gives $2S_n=n(a_1+a_n)$. Equivalently,
  $ S_n=n dot (a_1+a_n)/2. $
  The expression on the right multiplies the number of terms by the average of the two endpoints. Even with an odd number of rows the middle term has a partner in the other copy.
]

A large Greek sigma means “add the indicated terms.” For example,
$ sum_(k=2)^5 (2k+1)=5+7+9+11=32. $
The label below gives the starting index, the label above gives the final index, and $k$ changes by one each time. This sum has $5-2+1=4$ terms. The symbol $k$ is local to the sum. Changing all its occurrences to $j$ leaves the total unchanged.

== When pairing stops working

A screen draws one square, then two, then four, then eight. Pairing the ends gives $1+8=9$ and $2+4=6$. Now try a shift. Write $S=1+2+4+8$ and multiply by two.
#plate[
  #table(columns: 6,
    [$S$], [1], [2], [4], [8], [],
    [$2S$], [], [2], [4], [8], [16],
    [$2S-S$], [$-1$], [0], [0], [0], [16],
  )
][Only the two outer entries remain after subtraction. The sum is $16-1=15$.]

#worked[Shift a geometric sum][
  For $n$ terms with first term $a$ and ratio $q$, write
  $ S_n=a+a q+dots.c+a q^(n-1). $
  Multiplying by $q$ shifts each term to the next position. Subtract the shifted sum from the original. All common terms cancel, leaving
  $ (1-q) S_n=a-a q^n. $
  If $q != 1$, divide to get $S_n=a(1-q^n)/(1-q)$. If $q=1$, the original list contains $n$ copies of $a$, so $S_n=n a$.
]

The last term contains $q^(n-1)$, while the sum formula contains $q^n$. The extra step comes from shifting the entire list. Test the formula with one term when you forget which power to use.

== A total with a missing beginning

Suppose a lighting crew must replace only rows 6 through 12 of the big hall with first row 14 and difference six. A quick plan is to sum the first twelve rows and subtract the first five. The twelfth row has 80 seats, the fifth has 38, and the replacement count is
$ 12(14+80)/2-5(14+38)/2=564-130=434. $
A direct check pairs the seven affected rows. The first affected row has 44 seats, so the rectangle gives $7(44+80)/2=434$. Subtracting through row 6 by mistake would remove precisely the first row we need.

#practice[
+ A hall has 14 seats in row 1 and six extra seats in each successive row. Find the total through row 8.
+ Expand $sum_(j=3)^6 j^2$ and evaluate it. How many terms are there?
+ A running total satisfies $S_n=2n^2+n$ from $n=0$ onward. Find the fifth term by subtraction, then find $a_n$.
+ Add the first six terms of $7,21,63,dots.c$ by shifting the sum.
+ Find $1-1+1-1+dots.c$ stopped after 101 terms. Verify by both pairing and the geometric formula.
][
+ Row 8 has $14+7 times 6=56$ seats. Pairing gives $8(14+56)/2=280$ seats.
+ The indices are $3,4,5,6$, giving four terms. The sum is $9+16+25+36=86$.
+ We have $S_5=55$ and $S_4=36$. The fifth term is $55-36=19$. In general $a_n=2n^2+n-2(n-1)^2-(n-1)=4n-1$.
+ If the sum is $S$, then $3S-S=7 times 3^6-7=5096$ because the interior terms cancel. Divide by two to get 2548.
+ Fifty pairs of opposite terms cancel, leaving the last 1. With $q=-1$, the formula gives $(1-(-1)^101)/(1-(-1))=2/2=1$.
]

= Why odd numbers build squares

A tiled square grows by a new row and a new column. Count what you need to turn a side of three into a side of four. If you counted four along each edge, look carefully at the corner.

#plate[
  #image("../art/sequences-squares.svg", width: 96%, alt: "Square arrays grow from one tile to 4, 9 and 16. Each new rim wraps around the top and right edges.")
][The new border contains a complete row and a column one tile shorter. The shared corner belongs to the row.]

To build the $n$ by $n$ square from its predecessor, add $n$ tiles along one edge and $n-1$ on the other. The total is $2n-1$, the $n$th positive odd number. The same count follows by subtracting the old area from the new one.
$ n^2-(n-1)^2=2n-1. $
Start with an empty square. Since every border is used exactly once, the first $n$ odd numbers add to $n^2$. This proves a statement about every positive integer with one counting argument.

== Differences of differences

The new borders have sizes $1,3,5,7,dots.c$ Each border uses two more tiles than the previous one. Record the differences one level below the original data and repeat. The first differences describe change. The second differences describe how that change varies.

#plate[
  #table(columns: 7,
    table.header([Index], [0], [1], [2], [3], [4], [5]),
    [Tiles], [0], [1], [4], [9], [16], [25],
    [First change], [], [1], [3], [5], [7], [9],
    [Second change], [], [], [2], [2], [2], [2],
  )
][Read a change under the term you have just reached. Empty spaces have no previous entry to subtract.]

Here is an algebraic reason for the constant bottom row. For $a_n=A n^2+B n+C$, compare two neighbors.
$ a_(n+1)-a_n= A(2n+1)+B. $
The constant $C$ disappears. Increasing $n$ by one makes this new expression grow by $2A$. Thus every quadratic rule on equally spaced integer indices has constant second difference.

#worked[Build a formula from changes][
  A design has $5,9,19,35$ tiles at stages $0,1,2,3$. Its changes are $4,10,16$, increasing by six. Suppose the changes keep increasing by six.

  Seek $A n^2+B n+C$. The second difference gives $2A=6$, hence $A=3$. At zero we read $C=5$. The first change is $A+B=4$, hence $B=1$. We get
  $ a_n=3n^2+n+5. $
  Check stage 3. The formula gives $27+3+5=35$. For stage 4 it gives 57, matching $35+(16+6)$.
]

Why can we trust this formula beyond stage 3? The proposed rule starts at 5 with first change 4. Its changes grow by six forever. Those three facts force each next value in turn. The assumption about future changes does real work here.

== A second route through totals

The first $n$ changes of the design run from 4 to $4+6(n-1)$. They form an arithmetic sequence. Summing them and remembering the original five tiles gives
$ 5+n/2 (4+4+6(n-1))=5+n(3n+1). $
This matches the quadratic. Forgetting the starting value would give the number of tiles *added*, which is a useful but different count.

#practice[
+ How many tiles form the border that enlarges a $12$ by $12$ square to a $13$ by $13$ square? Check by areas.
+ Use the square picture to add the odd numbers from 21 through 39 inclusive.
+ Starting at index 0, a sequence begins $2,5,12,23,38$. Assume constant second differences. Find the next term and the formula.
+ A design begins with 10 tiles. Its successive changes are $-3,-1,1,3,5,dots.c$ increasing by two. Find the smallest value and where it occurs.
+ A classmate finds constant second differences in four readings. Supply a fifth reading for $1,4,9,16$ which breaks that pattern. What extra information would force 25?
][
+ The new row has 13 tiles and the shortened column has 12, giving 25. Areas confirm $169-144=25$.
+ Since $21=2 times 11-1$ and $39=2 times 20-1$, remove the first ten borders from the first twenty. The remaining area is $20^2-10^2=300$.
+ The changes are $3,7,11,15$. The next is 19, so the next term is 57. With $2A=4$, $C=2$, and $A+B=3$, the rule is $2n^2+n+2$.
+ Starting at index 0 gives $10,7,6,7,10,dots.c$ After the first two decreases every change is positive. The minimum is 6 at index 2, the third term.
+ A fifth reading of 24 makes the last change 8 instead of 9. A rule requiring every second difference to equal two would force the next change to be nine and the next term to be 25.
]

= Remembering two terms

A mosaic maker fills a strip one unit high with tiles of length one or two. Turning a tile across the strip is forbidden. Two layouts count as different when their sequences of tile lengths differ. How many layouts fit a strip of length four?

#plate[
  #image("../art/sequences-paths.svg", width: 96%, alt: "The strips ending in a short tile are 1-1-1-1, 2-1-1 and 1-2-1. Those ending in a long tile are 1-1-2 and 2-2.")
][Group the five layouts by the last tile. Removing that tile leaves a shorter strip with no other restrictions.]

The three layouts ending in a short tile come from all layouts of length three. The two ending in a long tile come from all layouts of length two. This way of counting avoids both omissions and duplicates. Every finished strip has a last tile, and its length places it in just one group.

== A rule that looks back

Write $T_n$ for the count at length $n$. The removal argument works for every $n>=2$, giving
$ T_n=T_(n-1)+T_(n-2). $
To reconstruct a strip, take a shorter layout and put back the tile you removed. That reverse step proves that all the shorter layouts really can be used.

What should $T_0$ mean? There is exactly one way to fill a strip of length zero, by using no tiles. This also makes the count at length two work. There is one layout of two short tiles and one layout containing just the long tile. We need $T_2=T_1+T_0=1+1$.

#idea[A recurrence needs a starting point][
  A *recurrence* gives a term from earlier terms. Supply enough initial values to start every required step. Here we need $T_0=1$ and $T_1=1$. The next term then follows uniquely, and the process repeats.
]

#plate[
  #table(columns: 10,
    table.header([$n$], [0], [1], [2], [3], [4], [5], [6], [7], [8]),
    [$T_n$], [1], [1], [2], [3], [5], [8], [13], [21], [34],
  )
][Slide a finger along the lower row. Every new number is the sum of its two neighbors to the left.]

The same addition rule with starting values 2 and 1 gives $2,1,3,4,7,11,dots.c$ Specifying the rule alone leaves many possibilities. For long strips there is also a practical advantage to the recurrence. To compute $T_(100)$ you can keep just two counts at a time. Compute the new sum before replacing either old value.

== Change a choice and change the rule

#worked[Two colors for the long tile][
  Suppose every length-two tile comes in blue or amber. Short tiles still have one color. Let $C_n$ count the colored layouts.

  Ending in a short tile gives $C_(n-1)$ layouts. For each shorter layout of length $n-2$, there are two choices for the final long tile. This gives
  $ C_n=C_(n-1)+2C_(n-2), quad C_0=C_1=1. $
  The next counts are $3,5,11$. A check at length four counts one all-short layout, three locations times two colors for a single long tile, and $2 times 2=4$ layouts with two long tiles. The total is $1+6+4=11$.
]

The addition sign combines mutually exclusive endings. The factor of two counts choices inside one ending. Coloring every long tile creates a different number of possibilities for different layouts. Doubling the original total would treat all layouts alike.

== A joint in the middle

Mark the middle of a length-eight strip. Which layouts split there without cutting a tile? Each half may have any one of the $T_4=5$ layouts. For each left half there are five possible right halves, so 25 layouts come apart.

In every other layout a long tile must cross the line. Remove it. This leaves two strips of length three, with $T_3 times T_3=9$ choices. Indeed, $25+9=34=T_8$. A more general count at an interior mark after $k$ units gives
$ T_n=T_k T_(n-k)+T_(k-1) T_(n-k-1). $
The two factors in each product count independently fillable pieces. The plus sign separates a clear joint from a covered one.

#practice[
+ Compute $T_9$ and $T_(10)$ from the last two entries in the table.
+ With the same addition rule and starting values $a_0=3$, $a_1=-1$, find $a_2$ through $a_5$.
+ Work backward. If $a_6=31$ and $a_7=50$ under the addition rule, find $a_5$ and $a_4$.
+ Redesign the strip with tiles of length one or three, each in one color. Give a recurrence, the starting values, and the count at length six.
+ A light panel has $n$ switches in a line. No two neighboring switches may both be on. Count the allowed settings for $n=0,1,2$, then find the number for $n=6$ by classifying the endings.
][
+ Add $13+21=34$ to check the last entry, then $21+34=55$ and $34+55=89$. Thus $T_9=55$ and $T_(10)=89$.
+ The additions give $3-1=2$, $-1+2=1$, $2+1=3$, and $1+3=4$. Negative starting values still determine a unique list.
+ Undo the last addition to get $a_5=50-31=19$. Then $a_4=31-19=12$.
+ Removing the final tile leaves length $n-1$ or $n-3$, so $U_n=U_(n-1)+U_(n-3)$ from $n=3$. The initial counts $U_0,U_1,U_2$ are all one. The next four are $2,3,4,6$, giving six at length six.
+ There is one empty setting, two settings for one switch, and three for two switches. If the last is off, any allowed prefix of length $n-1$ works. If it is on, the previous switch must be off, leaving a free allowed prefix of length $n-2$. Add the two counts to get $1,2,3,5,8,13,21$ from index 0 through 6.
]

= A proof that keeps going

The mosaic maker notices $1+1+2+3+5=12$. That is one less than 13, the count two places after 5 in the strip sequence. The shorter sums follow the same pattern. Could the pattern eventually fail?

A hundred checks leave the next case open. Instead of checking further, ask why a *correct* total would force the next total to be correct.

#plate[
  #image("../art/sequences-links.svg", width: 96%, alt: "Five circles labeled 1 through 5 in order. Arrows lead from each number to its successor, starting from the first circle.")
][A starting fact and a repeatable step let you reach any chosen positive index in finitely many moves.]

#idea[Mathematical induction][
  Name a claim $P(n)$ for each integer $n$ from a starting index $s$ onward. First prove $P(s)$. Then take any $k>=s$ and show that *if* $P(k)$ holds, $P(k+1)$ follows. These two arguments establish every $P(n)$ for $n>=s$.
]

Why is it legitimate to suppose $P(k)$ in the second part? The step promises to transport truth wherever it is already known. The starting case supplies the first known truth. Equivalently, if a failure existed, there would be a first failure. It could not be at the start. Its predecessor would be true, and the step would force the alleged failure to be true as well.

== Use exactly what is assumed

#worked[The sum of the strip counts][
  Let $T_0=T_1=1$ and $T_(n+2)=T_(n+1)+T_n$. Our claim is
  $ T_0+T_1+dots.c+T_n=T_(n+2)-1. $
  For $n=0$, the left side consists of $T_0=1$, which equals $T_2-1=2-1$.

  Suppose the formula holds through index $k$. Add the next term to the known sum.
  $ sum_(j=0)^(k+1) T_j = (T_(k+2)-1)+T_(k+1). $
  The recurrence turns the two positive terms into $T_(k+3)$. The result is $T_(k+3)-1$, exactly the formula with $k+1$ in place of $k$. Induction finishes the proof.
]

Write down the target for $k+1$ before manipulating anything. In the example the new target involves $T_(k+3)$, so you can look for its two predecessors. This keeps the calculation directed.

== An inequality that will be useful later

Take any fixed number $h>=0$. Compare a multiplier of $1+h$ repeated $n$ times with adding $h$ to 1 exactly $n$ times. At $n=2$, the product is $1+2h+h^2$. The extra term is nonnegative. In fact
$ (1+h)^n >= 1+n h quad (n>=0). $
At $n=0$ both sides are one. Suppose the inequality holds at $k$. Multiply both sides by the positive number $1+h$.
$ (1+h)^(k+1) >= (1+k h)(1+h) $
$ = 1+(k+1)h+k h^2 >= 1+(k+1)h. $
The square term gives the direction we need. The result provides a simple lower bound even when the power is hard to compute.

#worked[What if the start is missing?][
  Someone claims $1+2+dots.c+n=n(n+1)/2+3$. Adding $k+1$ to the proposed expression at $k$ gives
  $ k(k+1)/2+3+(k+1)=(k+1)(k+2)/2+3. $
  The step works perfectly. But at 1 the prediction is 4 and the actual sum is 1. The extra three survives every addition. A valid step can carry an initial error forward.
]

== A step that needs two facts

A recurrence that remembers two terms often invites an induction step that also remembers two terms. For example, $T_n<=2^n$ for every $n>=0$. At indices 0 and 1 the claims are $1<=1$ and $1<=2$. If the claim holds at $k$ and $k+1$, then
$ T_(k+2)<=2^k+2^(k+1)=3 dot 2^k<=2^(k+2). $
The two known facts at indices 0 and 1 give the one at 2. Now indices 1 and 2 give the one at 3. You could view this as ordinary induction on the claim that *both* entries in a neighboring pair obey the bound.

#practice[
+ Use the strip identity to find $T_0+dots.c+T_8$. Check by addition.
+ Prove by induction that $2+4+dots.c+2n=n(n+1)$ for $n>=1$.
+ A sequence has $a_0=5$ and $a_(n+1)=2a_n+1$. Prove $a_n=6 times 2^n-1$.
+ Show from the power inequality that $(1.02)^50>=2$. Would the calculation also work if the base were 1.002?
+ Suppose $P(1)$ is true and you prove that $P(k)$ forces $P(k+2)$. Which indices does this cover? What else would let you prove all positive cases?
][
+ From $T_(10)=89$, the sum is $89-1=88$. As a check, $1+1+2+3+5=12$ and $8+13+21+34=76$, giving 88.
+ At 1, both sides are two. If the sum through $2k$ is $k(k+1)$, adding $2(k+1)$ gives $(k+1)(k+2)$, the required expression for the next case.
+ The proposed value at zero is $6-1=5$. Substituting the claimed value at $k$ into the update gives $2(6 times 2^k-1)+1=6 times 2^(k+1)-1$. These two steps prove every case.
+ With $h=0.02$ we get $1+50(0.02)=2$ as a lower bound. For $h=0.002$ the bound is $1.1$. This estimate no longer reaches two.
+ Steps of two starting at 1 reach all the positive odd indices. Proving $P(2)$ as a second starting case sends another chain through all the positive even indices.
]

= Find the level that stays put

A lighting desk updates a brightness reading once a second. The new reading equals half the previous reading plus 10 units. Starting at 4, what readings should we expect after a minute?

The list begins $4,12,16,18,19,19.5,dots.c$ Differences vary and ratios vary. Look at the space above the bars.

#plate[
  #image("../art/sequences-tray.svg", width: 96%, alt: "At seconds 0 through 6, the bars rise from 4 to 12, 16, 18, 19, 19.5 and 19.75, just below the dashed line at 20.")
][Seconds run along the bottom. At each update the distance to 20 is cut in half.]

Let $x_n$ be the reading after $n$ updates. The rule is $x_(n+1)=x_n/2+10$. A reading of 20 would give another reading of 20. We call a value that repeats under an update a *fixed point*. Find it by imagining that input and output are equal.

== Make the fixed point the new zero

#worked[Subtract the steady reading][
  Write the actual update and the update of the fixed point together.
  $ x_(n+1)=1/2 x_n+10, quad 20=1/2 dot 20+10. $
  Subtracting gives $x_(n+1)-20=(x_n-20)/2$. Thus the signed gap $g_n=x_n-20$ follows a geometric rule with $g_0=4-20=-16$.

  After $n$ steps the gap is $-16(1/2)^n$. Put the reference level back.
  $ x_n=20-16(1/2)^n. $
  After a minute the exact reading is $20-16/2^60$. The gap is positive in size even when a display rounds the reading to 20.
]

Try $x_0=36$ instead. The initial gap is $+16$ and stays positive as its size halves. The desk approaches the same setting from above. Starting at 20 gives zero gap forever.

#idea[A constant multiplier and a constant addition][
  For $x_(n+1)=q x_n+c$ with $q!=1$, solve $L=q L+c$ to get $L=c/(1-q)$. Subtracting that equation from the update gives
  $ x_(n+1)-L=q(x_n-L). $
  For $n>=1$ it follows that $x_n=L+(x_0-L)q^n$. When $q=1$, the update just adds $c$ and gives $x_n=x_0+n c$.
]

== A steady value can repel

Consider the update $y_(n+1)=2y_n-6$. Its fixed point is 6. Starting just above, at 7, yields $7,8,10,14,22,dots.c$ Each gap from 6 doubles. Starting at 5 gives a negative gap that also doubles in size. Finding a fixed point tells you what *could* stay constant. Inspect the multiplier to find out what happens from another start.

#worked[Crossing the target][
  A different desk uses $z_(n+1)=12-z_n/2$. The fixed point solves $3L/2=12$, giving 8. Starting at 2 gives $2,11,6.5,8.75,dots.c$ The gap begins at $-6$ and is multiplied by $-1/2$. Thus the values alternate around 8 while the gap sizes shrink.
]

== Decide when to stop

For the first desk, suppose a reading passes a test if it differs from 20 by less than 0.1. The gap size is $16/2^n$. The inequality $16/2^n<0.1$ says $2^n>160$. Since $2^7=128$ and $2^8=256$, eight updates suffice and seven do not. Later updates only shrink the gap. We can certify all the following seconds with one calculation.

#worked[Recover a controller from its readings][
  A desk of the form $u_(n+1)=q u_n+c$ reports three consecutive values $4,10,13$. The first step gives $10=4q+c$ and the next gives $13=10q+c$. Subtract to obtain $3=6q$. Thus $q=1/2$ and $c=8$. The fixed point is 16.

  The same subtraction shows that the *changes* always form a geometric sequence under this update. If the first two readings agree, the controller is already at a fixed point. A constant list of readings alone leaves the multiplier undetermined.
]

#practice[
+ For $x_(n+1)=x_n/2+10$ starting at 28, find $x_3$ both by updating and by using gaps.
+ Find the fixed point and formula for $u_(n+1)=3u_n/4+5$ starting at $u_0=0$.
+ A classmate uses $L=c/(1-q)$ for $v_(n+1)=v_n+3$. Explain what happens instead.
+ For $w_(n+1)=10-w_n$ starting at 3, find the fixed point and first six terms. Does the gap shrink?
+ The crossing desk starts at 2. Find the first index when its reading is within 0.01 of 8. Take “within” to mean strictly closer.
][
+ Updating gives $28,24,22,21$. The starting gap of eight becomes $8/2^3=1$, so the reading is $20+1=21$.
+ Solving $L=3L/4+5$ gives $L=20$. The initial gap is $-20$, so $u_n=20-20(3/4)^n$ including the start.
+ The denominator $1-q$ vanishes. A fixed point would require $L=L+3$, which is impossible. The arithmetic sequence is $v_n=v_0+3n$.
+ The fixed point satisfies $2L=10$, hence $L=5$. The first six terms are $3,7,3,7,3,7$. The gap flips sign with multiplier $-1$ and keeps size two.
+ The gap size is $6/2^n$. We need $2^n>600$. Since $2^9=512$ and $2^10=1024$, the first index is 10.
]

= A promise about the whole tail

A recording machine reports a signed error once per second. The errors are $1,-1/2,1/3,-1/4,dots.c$ If you promise that the error will stay below 0.21 in size from some point onward, which second can you name?

#plate[
  #image("../art/sequences-band.svg", width: 97%, alt: "Terms alternate above and below zero. The fourth is minus a quarter and lies outside the band. The fifth is one fifth and lies inside.")
][The shaded strip extends from $-0.21$ to $0.21$. Every dot from the fifth onward is inside. The drawing ends at fourteen, so a calculation must justify the rest.]

The size at second $n$ is $1/n$. For every $n>=5$ it is at most $1/5=0.2$. At second 4 the size is $0.25$. The fifth second is therefore the first valid answer. What if someone makes the shaded strip a thousand times narrower?

== A game with two moves

First, a challenger picks any positive tolerance, usually called $epsilon$ (epsilon). Then you pick a starting index $N$. You win if every term from $N$ onward lies strictly within that tolerance of your proposed target. Your choice of $N$ may depend on the tolerance. You must be able to win no matter how small a positive tolerance is chosen.

#idea[Convergence][
  An infinite sequence $a_n$ has *limit* $L$, written $a_n -> L$, if for every $epsilon>0$ there is an integer $N$ such that
  $ abs(a_n-L)<epsilon quad "for all" n>=N. $
  The absolute value gives the distance to the target. The part of the list beginning at $N$ is called a tail.
]

#worked[Respond to any tolerance][
  For the recording machine, $a_n=(-1)^(n+1)/n$. To prove a limit of zero, solve the desired inequality $1/n<epsilon$. It asks for $n>1/epsilon$.

  Choose any whole number $N>1/epsilon$. There is always a whole number above a fixed real number. Every $n>=N$ then satisfies
  $ abs(a_n-0)=1/n<=1/N<epsilon. $
  For $epsilon=0.001$, the choice $N=1001$ works. Taking $N=1000$ would allow equality at the first term in the tail.
]

A limit can be one of the terms. The sequence $3,2,1,0,0,0,dots.c$ has limit zero because every tolerance works from index 4 onward. A limit can also be missing from the list, as it is for the recording machine.

== Approaching a nonzero target

Consider $b_n=(3n+5)/(n+2)$ from $n=1$ onward. The leading parts $3n$ and $n$ suggest a target of 3. To test it, subtract.
$ b_n-3=(3n+5-3(n+2))/(n+2)=-1/(n+2). $
Thus $abs(b_n-3)=1/(n+2)<1/n$. The old choice $N>1/epsilon$ already works. A proof needs a valid threshold, even if a smaller one would also do. For an exact first index solve the original inequality.

#worked[Close visits are different from staying close][
  A reading alternates between 0 and 2. It returns to zero infinitely often, yet tolerance $1/2$ fails for target 0 because every tail contains a 2.

  Could another target $L$ work? A tail within $1/2$ of $L$ would put both 0 and 2 in the interval from $L-1/2$ to $L+1/2$. That interval has length one, so it cannot contain two points two units apart. There is no limit.
]

The same distance argument shows that a sequence can have at most one limit. If two proposed limits differ by a distance $d>0$, put a strip of radius $d/3$ around each. They are disjoint. A term late enough for both promises would have to lie in both strips.

== Read just part of a sequence

A *subsequence* keeps some terms, preserving their order, and continues forever. The even-indexed recording errors form $-1/2,-1/4,-1/6,dots.c$ The odd-indexed ones form $1,1/3,1/5,dots.c$ Each tends to zero.

If the full sequence tends to $L$, every subsequence must tend to $L$ as well. After choosing a strip around $L$, only finitely many entries of the original list can lie outside it. A subsequence can keep at most those same exceptions. This gives a useful test. Two subsequences with different limits rule out convergence of the full list.

#practice[
+ For $a_n=1/n$ starting at index 1, find the first index after which all terms, including that one, are strictly below 0.04.
+ Prove that $5+7/n$ tends to 5. Give a valid $N$ for $epsilon=0.02$.
+ Rewrite $(4n-3)/(2n+1)$ as a constant plus a fraction that tends to zero. Justify your limit using a distance bound.
+ Change the first one million terms of $1/n$ to 12. What happens to the limit? Give a rule for choosing a threshold.
+ A lamp flashes 1 at indices $1,2,4,8,16,dots.c$ and 0 at every other positive index. Does the increasing length of the dark stretches give a limit? Explain using tails.
][
+ The inequality is $n>1/0.04=25$. Index 26 works for all later terms, while index 25 gives equality.
+ The distance to 5 is $7/n$. Choose $N>7/epsilon$. For $epsilon=0.02$, take $N=351$, since $7/0.02=350$.
+ Subtracting 2 leaves $-5/(2n+1)$. The distance to 2 is below $5/(2n)$. Any integer $N>5/(2epsilon)$ makes the entire tail fit, so the limit is 2.
+ The limit remains zero. Choose an integer $N$ larger than both one million and $1/epsilon$. Every term from there is an unchanged value $1/n<epsilon$.
+ Every tail contains a flash and a dark reading, since powers of two keep growing and the number just after any power of two greater than one is dark. A tolerance of $1/3$ around any target makes an interval shorter than the distance from 0 to 1. No limit works.
]

= Bounds that do the work

An unknown sequence satisfies
$ 2-1/n <= a_n <= 2+1/n quad (n>=1). $
You receive no information about whether it rises or falls. Could you promise that, eventually, every reading will lie between 1.99 and 2.01?

Yes. Both outer bounds are strictly within 0.01 of 2 whenever $n>100$. A reading caught between them must be there too. With an arbitrary tolerance the same argument uses $n>1/epsilon$.

#idea[Squeezing][
  Suppose that from some point onward $l_n<=a_n<=u_n$ and that $l_n$ and $u_n$ both tend to $L$. For a chosen tolerance, find one threshold for the lower sequence and another for the upper one. Beyond the larger threshold, both endpoints and every number trapped between them lie inside the target strip. Thus $a_n -> L$.
]

#worked[A shrinking geometric gap][
  Why does $q^n$ approach zero whenever $0<q<1$? Its reciprocal base $1/q$ is bigger than one. Write $1/q=1+h$ with $h>0$. The induction bound gives
  $ 0<q^n=1/(1+h)^n <= 1/(1+n h). $
  For $n>1/(h epsilon)$, the denominator exceeds $1/epsilon$, so the upper bound is below $epsilon$. This proves the claim.

  For $-1<q<0$, apply the argument to $abs(q)$, since $abs(q^n)=abs(q)^n$. For $q=0$, every positive power is already zero.
]

Putting this together with the fixed point formula explains why any update $x_(n+1)=q x_n+c$ with $abs(q)<1$ settles toward $L=c/(1-q)$. The distance is $abs(x_0-L) abs(q)^n$. To make this below a tolerance, ask the power to be smaller than the tolerance divided by the initial distance. If that distance is zero, the reading stays fixed.

== A ceiling and a direction

A *nondecreasing* sequence satisfies $a_(n+1)>=a_n$ at every step. It is *bounded above* if some one number $M$ is at least as large as every term. Such a sequence must converge.

#plate[
  #image("../art/sequences-upper.svg", width: 95%, alt: "The first dot above L minus epsilon is at index 6. Later dots rise closer to L while remaining below it.")
][Once a rising list gets within the shaded band below its lowest ceiling, every later term stays in the band.]

Here we use a fundamental property of the real numbers. A nonempty set of real numbers with an upper bound has a *least upper bound* $L$. Imagine lowering a ceiling as far as possible without letting any term rise above it. A term may touch $L$, or all terms may stay below it.

For any $epsilon>0$, the lower ceiling $L-epsilon$ fails to bound the terms. Some $a_N$ must be greater than $L-epsilon$. Since the list never falls, every $n>=N$ then satisfies
$ L-epsilon < a_N <= a_n <= L. $
This proves convergence to $L$. A nonincreasing sequence bounded below works the same way, or you can change every sign and use the increasing result.

#worked[Getting closer to a square root][
  Start at $x_0=1$. Update by $x_(n+1)=(x_n+2/x_n)/2$. We will show that the readings approach $sqrt(2)$.

  Each reading is positive. Writing $s=sqrt(2)$, direct subtraction gives
  $ x_(n+1)-s=(x_n-s)^2/(2x_n) >=0. $
  Thus every reading from $x_1$ onward lies at or above $s$. For $n>=1$ we have $x_n^2>=2$, so $2/x_n<=x_n$. Averaging the two makes $x_(n+1)<=x_n$. We have proved the tail converges.

  To identify the limit, use the same squared-gap identity. Since $0<=x_n-s<=x_n$ for $n>=1$, the next gap is at most half the current one. Comparison with a halving sequence forces the gap to zero.
]

Do both conditions matter? The rising sequence $1,2,3,dots.c$ has no ceiling. The bounded sequence $0,1,0,1,dots.c$ has no single direction. Neither converges. Other sequences, such as the recording errors, can converge without moving in one direction.

#practice[
+ Suppose $abs(a_n-7)<=3/n^2$. Find a threshold for tolerance 0.01, and prove convergence.
+ Prove that $(-0.8)^n$ tends to zero using the reciprocal bound. What $h$ should you choose?
+ A sequence starts at $x_0=1$ and satisfies $x_(n+1)=(x_n+5)/2$. Show that it stays below 5 and rises. Identify its limit by the gap method.
+ Compute the first two updates in the square-root example as exact fractions. Check on which side of $sqrt(2)$ each lies without using decimals.
+ Can a nondecreasing sequence with upper bound 10 have limit 4? Give an example and explain how it fits the least upper bound argument.
][
+ We need $n^2>300$. The choice $N=18$ works since $18^2=324$. In general $N>sqrt(3/epsilon)$ makes $3/n^2<epsilon$ on the whole tail. Thus $a_n ->7$.
+ The absolute base is $0.8=4/5$, whose reciprocal is $1+1/4$. Take $h=1/4$. Then $abs((-0.8)^n)<=1/(1+n/4)$, which is below $epsilon$ once $n>4/epsilon$.
+ The average of a number below 5 and 5 is larger than the number but still below 5. Starting at 1, this repeats at each step. The distance from 5 is $4/2^n$, which tends to zero.
+ The first is $(1+2)/2=3/2$. The second is $(3/2+4/3)/2=17/12$. Their squares are $9/4$ and $289/144$. Both exceed 2 and the fractions are positive.
+ Take $a_n=4-1/n$ for $n>=1$. The subtraction shrinks, so the terms rise toward 4. Ten bounds them, yet 4 is the least upper bound. Every smaller proposed ceiling is exceeded eventually.
]

= Adding forever with a stopping rule

A painter colors half a strip, then half of the unpainted part, then half of what remains. How much of the strip is colored after five rounds? How many rounds will cover at least 99.9%?

#plate[
  #image("../art/sequences-halves.svg", width: 96%, alt: "From left to right the filled lengths are one half, one quarter, one eighth, one sixteenth and one thirty-second. A small gap remains on the right.")
][The five colored parts add to $31/32$. The unpainted piece equals the last piece colored.]

After $n$ rounds the unpainted fraction is $1/2^n$. The painted fraction is therefore $1-1/2^n$. To leave at most 0.001 unpainted, ask for $2^n>=1000$. Nine rounds give 512 in the denominator. Ten give 1024. Stop at ten.

== What does the infinite sum mean?

Consider the expression
$ 1/2+1/4+1/8+dots.c $
Each finite stopping point gives a *partial sum*. These partial sums form a sequence. We give the entire expression the value 1 because the sequence of partial sums tends to 1.

#idea[An infinite geometric series][
  An infinite sum is defined by the limit of its partial sums when that limit exists. For first term $a$ and $abs(q)<1$, the finite formula gives
  $ S_n=a/(1-q) - (a q^n)/(1-q). $
  The last fraction tends to zero, so the sum is $a/(1-q)$. The exact amount still missing after $n$ terms is $(a q^n)/(1-q)$, with its sign.
]

The remainder can be negative. With ratio $-1/2$ and first term 1, the partial sums start at $1,1/2,3/4,5/8$. They alternate around $1/(1+1/2)=2/3$. When a partial sum exceeds the limit, the future terms together have a negative total.

#worked[Write a repeating decimal as a fraction][
  To interpret $0.272727 dots.c$, group the digits in pairs. The first block contributes $27/100$, the second $27/10000$, and every next block is $1/100$ of its predecessor. Hence
  $ 0.272727 dots.c=(27/100)/(1-1/100)=27/99=3/11. $
  After three blocks the remainder is exactly $(3/11) times (1/100)^3$. The six printed digits underestimate the value by less than one millionth.
]

== A path that doubles back

A toy travels 12 meters right, then 6 left, then 3 right, and continues reversing direction and halving its travel length. Mark the starting point as 0. The signed moves sum to $12/(1+1/2)=8$, so the stopping positions approach the mark eight meters to the right. The total distance traveled approaches $12/(1-1/2)=24$ meters. Reversing direction changes the position calculation but leaves the distance calculation positive.

#worked[Audit a tempting shortcut][
  A friend assigns $1-1+1-1+dots.c$ the value $1/2$ by inserting $q=-1$ into the formula. Check the partial sums. They alternate between 1 and 0. There is no limit, and the remainder term involving $(-1)^n$ never shrinks.

  For any nonzero first term and $abs(q)>=1$, the successive additions have sizes at least $abs(a)$. If the partial sums were eventually within $abs(a)/3$ of one number, two consecutive ones would differ by less than $2abs(a)/3$. That contradicts the size of a single addition.
]

== Design a stopping rule

For $3+1+1/3+dots.c$, the infinite total is $9/2$. The error after $n$ terms is $(9/2)(1/3)^n$. To guarantee an error strictly below $0.01$, ask for $3^n>450$. The powers at 5 and 6 are 243 and 729, so six terms suffice. This threshold comes from the whole remainder. The next unseen term alone leaves out every term after it.

#worked[Two names for one number][
  What is the distance between 1 and $0.999 dots.c$? The decimal is the sum with $a=9/10$ and $q=1/10$. Its value is $(9/10)/(1-1/10)=1$. Each finite truncation differs from one by a positive power of $1/10$. These differences tend to zero. There is no final digit at which a positive gap survives.
]

#practice[
+ A strip begins unpainted. After eight rounds of the halving procedure, what fraction is painted?
+ Find the sum and the error after four terms for $5+1+1/5+dots.c$
+ Express $0.414141 dots.c$ as a fraction in lowest terms.
+ A moving point travels 10 units up, then 8 down, then 6.4 up, reversing and multiplying lengths by $0.8$. Find its limiting position relative to its start and its total travel.
+ Find the first number of terms of $1+1/2+1/4+dots.c$ needed to approximate its sum within $0.001$, strictly. Explain why stopping when the next term first drops below $0.001$ would be too early.
][
+ The unpainted piece has length $1/2^8=1/256$. The painted fraction is $255/256$.
+ The ratio is $1/5$. The sum is $5/(1-1/5)=25/4$. The remainder after four terms is $(25/4)(1/5)^4=1/100$.
+ The initial block contributes $41/100$ and the ratio is $1/100$. Dividing by $99/100$ gives $41/99$. Neither 3 nor 11 divides 41, so the fraction is reduced.
+ Give upward moves a positive sign. The limiting position is $10/(1+0.8)=50/9$ units above the start. Summing lengths gives $10/(1-0.8)=50$ units.
+ The total is two. The error $2/2^n$ is below $0.001$ once $2^n>2000$. This first happens at $n=11$. After ten terms the next term is $1/1024<0.001$, yet the full error is $2/1024>0.001$.
]

= A show with two rhythms

Build a light show from the lanterns of the first lesson. Display one lantern of each size, starting at stage 1. The workshop has 700 square lights. Every light is connected to the same control desk. Its reading starts at zero. At each tick, halve the old reading and then add an amount that alternates.

#plate[
  #table(columns: 5,
    table.header([Tick], [1], [2], [3], [4]),
    [Command], [Add 8], [Add 4], [Add 8], [Add 4],
    [Reading], [8], [8], [12], [10],
  )
][The desk halves first, including before each “Add 4” command. No rounding occurs.]

The crew needs three decisions. How many lanterns can it build? How long must the desk warm up for the two brightness levels to repeat within a specified tolerance? What is the accumulated brightness over a performance? Work through the design with a page divided into hardware, timing, and totals.

== Hardware

The largest lantern alone uses $4n-1$ lights. Including every smaller one costs
$ S_n=n(3+4n-1)/2=n(2n+1). $
This count gives $S_(18)=666$ and $S_(19)=741$. Every extra lantern needs a positive number of lights. Therefore 18 is the greatest possible number. Put aside 34 spare lights. The last lantern takes 71, so treating 71 as the entire cost would miss most of the workshop order.

== Timing

Let $x_j$ be the reading immediately after tick $j$, with $x_0=0$. A technician sees readings 8 and 8 at the beginning and predicts a steady level of 8. The third reading already refutes that guess. Look at the even ticks and the odd ticks separately.

#plate[
  #image("../art/sequences-lamp-cycle.svg", width: 96%, alt: "The first readings are 0, 8 and 8. The odd ticks rise toward 13 and one third and the even ticks toward 10 and two thirds.")
][A line joins consecutive readings to show the order. The two sets of dots settle toward different levels.]

#worked[Combine two commands][
  Write $e_k=x_(2k)$ for the value after $k$ full pairs. The next odd value is $o_k=x_(2k+1)=e_k/2+8$. The second tick of the pair gives
  $ e_(k+1)=1/2(e_k/2+8)+4=e_k/4+8. $
  This recurrence uses the same rule every time. The fixed point satisfies $L=L/4+8$, so $L=32/3$. The initial gap is $-32/3$. Hence
  $ e_k=32/3-(32/3)(1/4)^k. $
  Substitute into the odd command to get
  $ o_k=40/3-(16/3)(1/4)^k. $
]

Check the formulas at $k=0$. They give $e_0=0$ and $o_0=8$. The even values tend to $32/3$ and the odd values to $40/3$. The complete list keeps switching between neighborhoods of these two distinct targets. It has no single limit. Taking every second term revealed the pattern.

#idea[The clock used in a formula][
  The exponent $k$ counts complete pairs. The original clock reads $2k$ for $e_k$ and $2k+1$ for $o_k$. To describe a pair of commands starting after $k$ completed pairs, use $o_k$ followed by $e_(k+1)$.
]

== Totals

The crew records a brightness score by adding the readings after every tick. The first pair contributes $8+8=16$. The next contributes $12+10=22$. As the desk warms up, each pair contributes closer to $40/3+32/3=24$. To account for the warm-up exactly, add the two formulas for a pair.
$ o_k+e_(k+1)=24-8(1/4)^k. $
After $m$ pairs the shortfall below $24m$ is the sum of a geometric list starting with eight. It stays below $8/(1-1/4)=32/3$ for every finite show.

#worked[One check from the raw readings][
  Four pairs give a predicted shortfall of $(32/3)(1-1/4^4)=10.625$. Thus the predicted total is $96-10.625=85.375$.

  The first eight raw readings are $8,8,12,10,13,10.5,13.25,10.625$. They add to $85.375$. This check tests the order of commands, the pair indices, and the treatment of the initial zero.
]

== A late start

A second operator forgets to turn on the recorder until after pair 4. Can the missing beginning be removed without repeating the rehearsal? Keep the clock used by the desk. The recording now begins with $o_4$, then $e_5$, so the first recorded pair falls short of 24 by $8/4^4=1/32$. The next shortage is a quarter of this one.

#plate[
  #table(columns: 4,
    table.header([Pair number], [Ticks], [Index $k$], [Shortfall]),
    [5], [9 and 10], [4], [$1/32$],
    [6], [11 and 12], [5], [$1/128$],
    [7], [13 and 14], [6], [$1/512$],
  )
][Restarting the recorder leaves the state of the desk unchanged.]

Over any number of complete pairs recorded this way, the total shortage is below $(1/32)/(1-1/4)=1/24$. Using 24 per recorded pair is now accurate to within 0.05 for the whole recording. Starting the same estimate at the first tick would miss by eight units in just the first pair.

The rehearsal is now yours to finish. State each answer in the units of the question and test the boundary on both sides when you claim a first time or a largest size.

#practice[
+ A second workshop sends 120 more lights. Find the largest complete display and the spare count. Keep every stage starting with the smallest.
+ The crew will start the music at an even tick $2k$, immediately after the update. From then on, including that reading, every reading must differ from its own target by less than 0.05. Find the earliest possible start.
+ Give an exact formula for the brightness score over the first $m$ pairs. Prove that the score per tick tends to 12 as $m$ grows.
+ During a rehearsal one extra unit is added to the reading at tick 3. All later commands proceed normally. How much extra brightness is present at tick 8? Find the total extra score from this error over an indefinitely long show, including tick 3.
+ A director wants the odd target to be 14 and the even target to be 10. Keep the halving rule. What two amounts should the desk add, in order? Verify that the new even readings converge to the requested target from zero.
][
+ There are now 820 lights. The cost $n(2n+1)$ gives $20 times 41=820$ at 20 and $21 times 43=903$ at 21. Build 20 lanterns with no lights left over.
+ At $2k$ the even error is $32/(3 dot 4^k)$ and the next odd error is half as large. Each subsequent error is halved. We need $4^k>32/(3 dot 0.05)=640/3$. We have $4^3=64$ and $4^4=256$, so $k=4$ and the music starts at tick 8.
+ Subtract the finite geometric shortfall to get $24m-(32/3)(1-4^(-m))$. Divide by $2m$ ticks. The difference from 12 lies between zero and $16/(3m)$, which tends to zero. Squeezing gives the required average.
+ Subtract the unperturbed update from the perturbed one. The constant additions cancel, leaving a halving rule for the extra brightness. Five more ticks take it from one to $1/32$. The extra score is $1+1/2+1/4+dots.c=2$.
+ The odd command takes half of 10 and must reach 14, so add 9. The even command takes half of 14 and must reach 10, so add 3. A pair now sends $e_k$ to $e_k/4+9/2+3=e_k/4+15/2$. Its fixed point is 10 and the gap shrinks by a factor of four. Starting at zero gives $e_k=10-10(1/4)^k$, which tends to 10.
]
