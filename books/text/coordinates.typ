#import "../press.typ": *
#show: course.with("coordinates", 12, 15, [Where should a water station go if two teams want equally short trips to it?])
#start[You can add and subtract signed numbers, read fractions and decimals, multiply lengths to find area, and solve an equation such as $3x + 2 = 11$.][You will make a scale plan, use equations to position a water station, and see how the best location changes when walkers must follow a grid.]

= Give a point an address

On squared paper, mark a particular crossing of two grid lines. Cover your drawing. Can you tell someone exactly where to put the same dot on another sheet? Try it with a message containing just two numbers.

First agree on where to start, which way to go, and how far one step takes you. Choose a starting crossing called the *origin*. Draw a horizontal number line through it, increasing to the right. Draw a second number line going up through the same zero. These are the $x$-axis and the $y$-axis. Together they give a coordinate plane.

== Across first, then up

#plate[
  #image("../art/coordinates-order.svg", width: 94%, alt: "On a grid, arrows travel five units right from the origin and then two up to S at (5, 2). A different point T lies at (2, 5).")
][Start at the zero where the axes cross. To reach $S$, take the horizontal instruction 5 before the vertical instruction 2.]

The address of $S$ is $(5,2)$. The first number is its *$x$-coordinate*. The second is its *$y$-coordinate*. We call this an *ordered pair* because the two positions have different jobs. The point $T$ at $(2,5)$ is somewhere else.

You can walk up 2 before going right 5 and still reach $S$. We always *write* the horizontal number first.

#worked[Check your starting tools][
  From $(5,2)$ move left 3 and up 3. Your horizontal number becomes $5 - 3 = 2$. The vertical one becomes $2 + 3 = 5$. Your destination is $T$.

  Try a second move from $T$. Move left 2 and down 5. The new address is $(0,0)$, the origin. Each zero means no remaining distance along that axis.
]

== Crossings and cells

A map can label a whole square by a row and a column. In this book each pair specifies a single point. A square has many points, including four corners and a center.

#plate[
  #image("../art/coordinates-square.svg", width: 96%, alt: "A highlighted unit square has lower left corner A at (2, 2) and its center halfway across and halfway up at (2.5, 2.5).")
][The square reaches from 2 to 3 in each direction. Its center is halfway between these values.]

If a tiny lamp stands in the very middle of this square, its address is $(2.5,2.5)$. Move it from the center to the top left corner. It goes half a unit left and half a unit up, so its new address is $(2,3)$.

== Cross the zero lines

A grid can extend left of zero and below it. A negative first number tells you how far left. A negative second number tells you how far down. To plot $(-3,2)$ from the origin, go left 3 and up 2.

#plate[
  #image("../art/coordinates-quadrants.svg", width: 98%, alt: "A plane with four quadrants. A is at (3, 2), B at (−3, 2), C at (−3, −2), D at (3, −2). E and F are on the axes.")
][Only even numbers are printed on these axes. Each little square still has side 1. Follow the dashed lines to find the coordinates.]

The axes separate the plane into four *quadrants*. Start in the upper right and count counterclockwise. In quadrant I both numbers are positive. In II only the first is negative, in III both are negative, and in IV only the second is negative.

A point on an axis is in none of the quadrants. At $E$ the vertical number is zero, so $E = (-5,0)$. At $F$ the horizontal number is zero, giving $F = (0,3)$. The origin lies on both axes.

#worked[Which signs change?][
  Going from $A$ to $B$ keeps the height of 2. The horizontal number changes from 3 to $-3$. Going from $B$ straight down to $C$ keeps the first number at $-3$ and changes the second to $-2$. Reversing both signs at $A$ takes you directly to $C$.
]

== Read a point between grid lines

#plate[
  #image("../art/coordinates-halves.svg", width: 97%, alt: "A grid with dashed half steps locates G halfway between −2 and −1 horizontally and 1 and 2 vertically. H is at (3.5, −0.5) and J is at (5, 2.5).")
][The thinner dashed lines divide every step in half. The solid axes remain at zero.]

Trace $G$ down to the horizontal axis. It is halfway from $-2$ to $-1$, so the first number is $-1.5$. Trace right to the vertical axis to read $1.5$. Thus $G = (-1.5,1.5)$. Remember that $-1.5$ lies to the left of $-1$ on the number line.

#practice[
+ Use the last grid to write the coordinates of $H$ and $J$. Which quadrants contain them?
+ Plot $(4,1)$, $(1,4)$, and $(3,3)$. Which point keeps its address when you exchange the two numbers?
+ A point lies on the vertical axis, 4 units below the origin. Write its ordered pair. A second point lies on the horizontal axis, 4 units to the left. Write its pair.
+ A unit square has sides parallel to the axes and lower left corner $(-3,1)$. Find its top right corner and center.
+ Draw $P = (-4,-2)$, $Q = (2,-2)$, and $R = (2,3)$. Add $S$ so that $P,Q,R,S$ form a rectangle in that order. Explain how you chose the two numbers.
][
+ $H$ lies halfway from 3 to 4 and half a step below zero. It is $(3.5,-0.5)$ in IV. $J$ is on the line above 5, halfway from 2 to 3 in height. It is $(5,2.5)$ in I.
+ Swapping gives $(1,4)$, $(4,1)$, and $(3,3)$. Only the last pair stays the same because its two numbers agree.
+ On the vertical axis $x = 0$, so the first point is $(0,-4)$. On the horizontal axis $y = 0$, so the other is $(-4,0)$.
+ Add 1 in both directions to reach $(-2,2)$. Add only $0.5$ in each direction for the center $(-2.5,1.5)$.
+ The fourth point is straight above $P$, so it has first number $-4$. It is level with $R$, so it has second number 3. This places $S$ at $(-4,3)$.
]

= How much does one step mean?

Two grids with the same number of squares can show very different things. One might cover a single desk. Another might cover the entire school. Even on one grid a step across and a step up can stand for different amounts.

Before you read a point, test both scales. Pick two labeled ticks on an axis. Find the change in their labels. Divide by the number of equal gaps between them.

#plate[
  #image("../art/coordinates-count-gaps.svg", width: 97%, alt: "The horizontal labels increase from 0 to 10 over two gaps, while the vertical labels increase by 2 every gap. A lies seven gaps right and four up. B lies three right and one and a half up.")
][There are two gaps from 0 to 10 horizontally. From 0 to 10 vertically there are five.]

#worked[Count gaps, then multiply][
  One horizontal gap is $10/2 = 5$ units. One vertical gap is $10/5 = 2$ units. Point $A$ has coordinates $(7 dot 5,4 dot 2) = (35,8)$.

  For $B$, three gaps right give 15. One and a half gaps up give $1.5 dot 2 = 3$. Therefore $B = (15,3)$.
]

If an axis has labels 20, 30, 40, 50, then four printed labels enclose only three intervals. Counting the marks instead of the gaps would make every conversion too small.

== A grid for a real place

A campus plan uses one unit for 10 m in either direction. North is up and east is right. The origin $O$ is a signpost. $H$ is a door to the hall. $G$ is a gate in the garden fence. First read the plan in grid units. Then convert to meters.

#plate[
  #image("../art/coordinates-campus.svg", width: 99%, alt: "A campus plan puts the hall door H at (−3, −1), the garden gate G at (3, 2) and a garden corner P at (2, 2). An arrow indicates north.")
][The plan is drawn with the same length for a horizontal and a vertical unit. Each little square represents a 10 m by 10 m patch.]

The door $H$ lies at $(-3,-1)$, which is 30 m west and 10 m south of the signpost. The gate $G$ is at $(3,2)$, which is 30 m east and 20 m north. To go from the door to the gate by crossing first and then going north, move 60 m east and 30 m north.

The garden is three squares across and two high. Its dimensions are 30 m by 20 m. Its area is therefore $30 dot 20 = 600$ square meters. Six grid squares each represent $10 dot 10 = 100$ square meters. That check helps catch a common mistake of multiplying an area by the length scale only once.

== Choose a new starting point

On a fresh grid, keep the unit size and directions. Put a new origin at $K = (2,1)$ and call its axes $u$ and $v$.

#plate[
  #image("../art/coordinates-new-origin.svg", width: 98%, alt: "Old axes x and y meet at O. New axes u and v meet at K, two units right and one unit above O. A at (−2, 3) is four units left and two up from K.")
][Follow the arrows from $K$ to read the new coordinates of $A$. The points on the page have stayed still.]

The old pair for $A$ is $(-2,3)$. From $K$ the horizontal change is $-2 - 2 = -4$. The vertical change is $3 - 1 = 2$. Hence the new pair is $(-4,2)$.

#idea[Change the origin][
  When the new origin has old coordinates $(a,b)$ and the scales and directions stay fixed, the new pair for an old point $(x,y)$ is
  $ (u,v) = (x-a,y-b). $
  To go back, add the old coordinates of the new origin. Check that $(a,b)$ itself gets new coordinates $(0,0)$.
]

#worked[Start west of zero][
  Put the new origin at $(-5,2)$. A statue has old address $(-2,7)$. From the new start it is $-2 - (-5) = 3$ units right and $7 - 2 = 5$ up. Both horizontal positions were negative. The move from the first to the second goes right.
]

== Can you trust the look of a line?

#plate[
  #image("../art/coordinates-distortion.svg", width: 99%, alt: "The point A has coordinates (4, 4) in both plots, but the right plot uses a vertical unit half the physical size of the horizontal one. The line looks flatter.")
][Both segments show a change of 4 along each axis. Only the left picture shows equal lengths for equal numerical changes.]

A data graph may show time across and distance up. It is sensible to choose the two scales separately. A plan of a room has lengths on both axes. To use the drawing itself for angles and shapes, give both length units the same size. Check the numbered ticks even when the grid squares look equal.

#practice[
+ An axis runs from 30 to 90 in four equal gaps. What is the label one gap after 30? What is the midpoint label?
+ On the first grid of the lesson, how many gaps right and up take you to $(25,7)$?
+ On the campus plan find the position of $P$ in meters from $O$. Find the area of the rectangular hall in square meters.
+ A map uses 25 m per square side. A field is 4 squares by 3 squares. Find its perimeter and area in real units.
+ A new origin has old coordinates $(-3,4)$. A tree has new coordinates $(2,-5)$. Find the old coordinates of the tree and use subtraction to check.
][
+ The change is $90 - 30 = 60$. Each gap adds $60/4 = 15$. One gap gives 45 and two gaps give 60.
+ Horizontal gaps represent 5 units, so $25/5 = 5$ gaps right. Vertical gaps represent 2 units, so $7/2 = 3.5$ gaps up.
+ $P = (2,2)$ is 20 m east and 20 m north. The hall is two by two squares, hence $20 dot 20 = 400$ square meters.
+ The dimensions are $4 dot 25 = 100$ m and $3 dot 25 = 75$ m. The perimeter is $2(100 + 75) = 350$ m. The area is $100 dot 75 = 7500$ square meters.
+ Add the new displacement to the old origin position to get $(-3 + 2,4 - 5) = (-1,-1)$. Subtracting gives $(-1 - (-3),-1 - 4) = (2,-5)$, the given new pair.
]

= A journey in two numbers

A stage manager gives a dancer a starting mark and an instruction, “Move four steps right and two upstage.” The instruction works from any starting mark. On a stage plan put the back of the stage at the top of the grid. Then the move is $(4,2)$.

#plate[
  #image("../art/coordinates-same-move.svg", width: 97%, alt: "Three equal arrows each go four units to the right and two up. Their tails are at (−4, −2), (−3, 1), and (1, −1).")
][Each arrow describes a move. For the arrow starting at $(-4,-2)$ the move $(4,2)$ ends at the origin.]

The same pair can describe a location or a change. “The lamp is at $(4,2)$” fixes a point. “The lamp moves by $(4,2)$” tells us to add four to its first number and two to its second. A change with a size and direction is called a *displacement vector*. We will draw it as an arrow.

#worked[Find where an arrow ends][
  A prop starts at $(1,-1)$ and moves by $(4,2)$. Add corresponding numbers to get $(1+4,-1+2) = (5,1)$. To return, move by $(-4,-2)$. Both changes cancel.
]

== Find the arrow from the endpoints

A light moves from $A = (-4,3)$ to $B = (4,-2)$. First imagine the two movements separately. How far across does it go? How far up or down?

#plate[
  #image("../art/coordinates-change.svg", width: 97%, alt: "The arrow from A at (−4, 3) to B at (4, −2) moves eight right and five down. A horizontal arrow of plus 8 and a vertical arrow of minus 5 reach the same destination.")
][The straight arrow and the two-step route have the same beginning and end. The arrows in the diagram point from $A$ toward $B$.]

The horizontal change is $4 - (-4) = 8$. The vertical change is $-2 - 3 = -5$. The result $(8,-5)$ keeps track of the downward direction. A distance of 5 units down gives a signed change of $-5$.

#idea[End minus start][
  For $A = (x_1,y_1)$ and $B = (x_2,y_2)$, the move from $A$ to $B$ is
  $ (x_2 - x_1, y_2 - y_1). $
  Read $x_1$ aloud as “the first $x$.” Its small number identifies the starting point. Check by adding the move to the starting address.
]

Reversing the trip reverses both signs. From $B$ back to $A$ the change is $(-8,5)$. Reversing just one sign would take the light somewhere else.

== Follow two instructions

From $A = (-4,-1)$ make a move of $(5,-2)$ and then one of $(3,4)$. First we arrive at $B = (1,-3)$. The next arrow leads to $C = (4,1)$.

#plate[
  #image("../art/coordinates-two-moves.svg", width: 96%, alt: "A solid path goes from A to B and then C. A dashed path from A through D to C makes the same two moves in the reverse order. AC is the diagonal of the parallelogram.")
][The straight arrow from $A$ to $C$ records the combined change. Swapping the two moves visits a different middle point $D$.]

The combined move is $(5+3,-2+4) = (8,2)$. Add it to $A$ to check the endpoint. Starting with the other move instead takes us from $A$ to $D = (-1,3)$. From there add $(5,-2)$ to arrive at $C$ again. The order of adding numbers does not affect the sum, so the final point stays fixed.

A quadrilateral with each pair of opposite sides parallel is a *parallelogram*. In this one, the arrows from $A$ to $B$ and from $D$ to $C$ give the same move. So do the arrows from $A$ to $D$ and from $B$ to $C$. You can use this property to locate a missing corner.

== Return to the start

A plotter draws four strokes from $A$ through $B,C,D$ to $E$. It needs a final instruction to close the outline. Can you give that instruction without reading $E$?

#plate[
  #image("../art/coordinates-closed.svg", width: 91%, alt: "A five-sided house outline runs from A at (−4, −2) to B at (4, −2), C at (4, 2), D at (0, 4), and E at (−4, 2). A dashed vertical arrow returns to A.")
][The dashed side must cancel the total of the first four moves.]

#worked[Find the closing stroke][
  The four changes are $(8,0)$, $(0,4)$, $(-4,2)$, and $(-4,-2)$. The horizontal total is $8 + 0 - 4 - 4 = 0$. The vertical total is $0 + 4 + 2 - 2 = 4$. The plotter must make the move $(0,-4)$ to return to $A$.
]

#practice[
+ A dancer starts at $(-3,2)$ and moves by $(5,-6)$. Find the endpoint and the return move.
+ Find the move from $(7,-3)$ to $(-1,-9)$. Check by addition.
+ A final move of $(-6,4)$ lands at $(2,1)$. Where did the move start?
+ A route consists of $(3,5)$, $(-8,1)$, $(4,-2)$ and one missing instruction. Find the instruction to close the route. Does the starting point matter?
+ The first three vertices of a parallelogram in order are $A = (-2,-1)$, $B = (3,0)$ and $C = (5,4)$. Find the fourth vertex $D$ and verify both pairs of equal moves.
][
+ Add to get $(-3+5,2-6) = (2,-4)$. The reverse move changes both signs, giving $(-5,6)$.
+ End minus start gives $(-1 - 7,-9 - (-3)) = (-8,-6)$. Adding to $(7,-3)$ gives $(-1,-9)$ as required.
+ Reverse the final move from the endpoint. Add $(6,-4)$ to $(2,1)$ to get the start $(8,-3)$.
+ The three known changes add to $(3-8+4,5+1-2) = (-1,4)$. Add $(1,-4)$ to bring both totals to zero. This works from any starting address.
+ The move from $B$ to $C$ is $(2,4)$. Apply it at $A$ to get $D = (0,3)$. The other pair of moves, from $A$ to $B$ and $D$ to $C$, both give $(5,1)$.
]

= Share a straight journey

Two children set off at the same time from opposite ends of a straight path and walk toward each other at the same speed. Where will they meet? Before working in two directions, try a single number line. The point halfway from $-4$ to 6 is 5 units from either end. Its address is $-4 + 5 = 1$.

== Half a move in each direction

Let the path go from $A = (-4,-2)$ to $B = (6,4)$. The whole change is $(10,6)$. A half move is $(5,3)$. Add that change to $A$ to reach the midpoint $M = (1,1)$.

#plate[
  #image("../art/coordinates-midpoint.svg", width: 92%, alt: "Point M at (1, 1) divides the segment from A at (−4, −2) to B at (6, 4). Each of the matching moves travels five right and three up.")
][The second half is a copy of the first, shifted by $(5,3)$. Two copies in the same direction reach $B$.]

Halving the final pair alone would give $(3,2)$, the midpoint from the *origin* to $B$. Include both ends.

== Two ways to find the middle

Add half the horizontal change to the starting coordinate.
$ x_1 + (x_2 - x_1)/2 = (2x_1 + x_2 - x_1)/2 = (x_1 + x_2)/2. $
This is the average of the two horizontal coordinates. Average the vertical ones in the same way.

#idea[Midpoint][
  Between $(x_1,y_1)$ and $(x_2,y_2)$ the midpoint is
  $ M = ((x_1+x_2)/2, (y_1+y_2)/2). $
  Pair the two horizontal numbers. Then pair the two vertical ones.
]

#worked[A midpoint between grid crossings][
  A segment joins $(-5,7)$ to $(2,-2)$. Its midpoint has horizontal coordinate $(-5+2)/2 = -1.5$ and vertical coordinate $(7-2)/2 = 2.5$. From the first endpoint to $(-1.5,2.5)$ the change is $(3.5,-4.5)$. The remaining change to the second endpoint is also $(3.5,-4.5)$.
]

== Recover the other end

#plate[
  #image("../art/coordinates-endpoint.svg", width: 79%, alt: "Equal moves of four right and three down take A at (−3, 4) to M at (1, 1) and then to B at (5, −2).")
][Start with the known half from $A$ to $M$. Repeat its move from $M$ to find $B$.]

From $A = (-3,4)$ to the midpoint $M = (1,1)$ the move is $(1 - (-3),1 - 4) = (4,-3)$. Repeat from $M$ to get $B = (5,-2)$. Equivalently, twice the midpoint coordinate equals the sum of the two endpoint coordinates. Subtract the known endpoint from that sum.

== Put markers at thirds

A path runs from $A = (-5,-3)$ to $B = (4,3)$. We want two markers so that the three pieces have equal length. The full move is $(9,6)$. Divide both changes by 3 to get $(3,2)$ per piece.

#plate[
  #image("../art/coordinates-thirds.svg", width: 91%, alt: "Three identical steps along segment AB each have a horizontal change of 3 and a vertical change of 2. They mark P at (−2, −1) and Q at (1, 1).")
][Adding $(3,2)$ once finds $P$. Adding it twice finds $Q$. The third copy lands exactly at $B$.]

We can describe the split at $P$ by saying the lengths $A P$ and $P B$ are in the ratio $1:2$. That means one part on the first side and two equal parts on the other. There are three parts altogether, so $P$ is one third of the way along. The point $Q$ gives a ratio of $2:1$.

#worked[Two parts and three parts][
  Divide the path from $(2,-3)$ to $(12,2)$ in the ratio $2:3$, measured from the first point. There are five parts. The full change is $(10,5)$, so one part gives $(2,1)$. Take two parts, a change of $(4,2)$. The answer is $(6,-1)$. Three more steps of $(2,1)$ finish the path.
]

== Do two diagonals really meet halfway?

#plate[
  #image("../art/coordinates-diagonals.svg", width: 91%, alt: "A parallelogram with A at (−5, −2), B at (2, −3), C at (5, 4), D at (−2, 5) has both diagonals through M at (0, 1).")
][Use the same midpoint test twice. Each set of matching marks refers to one diagonal.]

On $A C$ the midpoint is $((-5+5)/2,(-2+4)/2) = (0,1)$. On $B D$ it is $((2-2)/2,(-3+5)/2) = (0,1)$ too. In any parallelogram, call the moves from $A$ to $B$ and $D$ respectively $u$ and $v$. To reach $C$, make both moves.

Halfway to $C$ you have made half of each move. Starting at $B$ and going halfway to $D$ means undoing half of $u$ and adding half of $v$. You have again made half of each move from $A$.

#practice[
+ Find the midpoint between $(-6,8)$ and $(4,-2)$.
+ A midpoint is $(3,-2)$ and one endpoint is $(7,1)$. Recover the missing endpoint.
+ Find the point one quarter of the way from $(-4,2)$ to $(8,10)$. How far along would it be if you started at the other end?
+ Divide the segment from $(-1,6)$ to $(14,-4)$ in the ratio $3:2$ from the first endpoint.
+ A quadrilateral has consecutive vertices $(0,1),(5,2),(6,6),(1,4)$. A sketch makes it look like a parallelogram. Test this by comparing diagonal midpoints.
][
+ Average the two horizontal numbers to get $(-6+4)/2 = -1$ and the two vertical ones to get $(8-2)/2 = 3$. The midpoint is $(-1,3)$.
+ Double the midpoint to get the endpoint sum $(6,-4)$. Subtract $(7,1)$ to get $(-1,-5)$. Its average with $(7,1)$ is $(3,-2)$.
+ The change is $(12,8)$. Add one quarter, $(3,2)$, to the start to get $(-1,4)$. This is three quarters of the way from the other end.
+ The change $(15,-10)$ splits into five moves of $(3,-2)$. Three such moves add $(9,-6)$ to $(-1,6)$, giving $(8,0)$.
+ The first and third vertices give midpoint $(3,3.5)$. The second and fourth give $(3,3)$. A parallelogram would have the same midpoint on both diagonals, so this one misses by half a unit.
]

= Straight across or along the grid?

A bird flies directly between two rooftops. A cyclist below must follow roads that run north, south, east, or west. Draw both routes on one map. Why are the answers different even though both trips start and end at the same pair of map positions?

== Make a right triangle

On a square grid, take $A = (-3,-1)$ and $B = (5,5)$. Make a corner $C$ with the horizontal coordinate of $B$ and the vertical coordinate of $A$. The legs $A C$ and $C B$ are at right angles. They have lengths 8 and 6 units.

#plate[
  #image("../art/coordinates-legs.svg", width: 89%, alt: "A right triangle with horizontal leg AC of length 8 and vertical leg CB of length 6 connects A at (−3, −1) and B at (5, 5). The diagonal has length 10.")
][The two legs total 14. The sloping side is shorter.]

The side opposite a right angle is the *hypotenuse*. By the Pythagorean theorem, legs $a,b$ and hypotenuse $c$ satisfy $c^2 = a^2 + b^2$. Here $8^2 + 6^2 = 100$. The positive number whose square is 100 is 10, so the distance is 10.

== Why add the squares?

Make four copies of one right triangle. Place them inside a square of side $a+b$ in the two arrangements below. Try it with paper cutouts. Each large square has the same area, and the four triangles use the same amount of paper each time.

#plate[
  #image("../art/coordinates-proof.svg", width: 95%, alt: "Two equal large squares each hold four copies of a right triangle. The first has one uncovered square of side c. The second has two uncovered squares of sides a and b.")
][The shaded parts must have equal areas. Compare what is left after taking out the four triangles.]

The gap on the left has four sides of length $c$. At each corner of the gap, the two acute angles from the triangles together take $90 degree$ of a straight angle, because they are the two acute angles of a right triangle. That leaves $90 degree$ for the gap. It is a square, so its area is $c^2$. The other gaps have areas $a^2$ and $b^2$, proving the rule.

#idea[Distance in a square coordinate grid][
  From $(x_1,y_1)$ to $(x_2,y_2)$ the straight distance is
  $ d = sqrt((x_2-x_1)^2 + (y_2-y_1)^2). $
  Squaring a negative change gives the same result as squaring its positive length. The square root chooses the nonnegative answer.
]

For vertical or horizontal segments, one change is zero. If both are zero, the distance is zero.

#worked[A distance between whole numbers][
  From $(4,-2)$ to $(2,2)$ the changes are $-2$ and 4. The square of the distance is $(-2)^2 + 4^2 = 20$. The exact length is $sqrt(20)$.

  Since $4^2 < 20 < 5^2$, the length lies between 4 and 5. A calculator gives about 4.47. As a check, $4.47^2 = 19.9809$, close to 20. Keep the square root for any further calculations.
]

== Compare walking routes

#plate[
  #image("../art/coordinates-routes.svg", width: 88%, alt: "Between A at (1, 1) and B at (7, 4), one path goes right 6 then up 3. Another takes those steps in several parts. A straight segment cuts across the grid.")
][Every path going only right and up uses the same total lengths in the two directions, even if it turns many times.]

A grid walk here must travel at least 6 units right and 3 up. Both grid routes reach that minimum of 9. Going left or down would require extra steps. The straight segment measures $sqrt(36+9) = sqrt(45) ≈ 6.71$ units.

The *absolute value* of a number is its distance from zero, so $abs(-6) = abs(6) = 6$. On an open rectangular grid the shortest walk has length
$ abs(x_2-x_1) + abs(y_2-y_1). $
The sizes of the changes must be taken separately. A trip 6 units east and 6 south takes 12 units of walking even though the signed numbers add to zero.

== All points equally far from two sites

#plate[
  #image("../art/coordinates-equidistant.svg", width: 88%, alt: "A and B lie at (−3, 1) and (5, 1). The vertical line through their midpoint M at (1, 1) contains Q and R, both equally far from A and B.")
][At any height on the vertical line, the horizontal distances to the two sites are both 4.]

For $A = (-3,1)$ and $B = (5,1)$, the vertical line through $M = (1,1)$ gives equal distances. The two coordinate changes match in size. Off the line, only the vertical changes still match. The shorter horizontal change now gives the smaller squared distance.

#practice[
+ Find the direct distance and shortest grid walk from $(-4,3)$ to $(8,-2)$.
+ Find the exact direct distance from $(-2,-5)$ to $(1,1)$. Give two consecutive whole numbers containing the answer between them.
+ Point $P = (2,1)$ is 5 units from $Q$. The first coordinate of $Q$ is 6. Find both possible second coordinates.
+ Compare the distances from the origin to $(7,2)$ and $(5,5)$ without taking square roots. Which is closer?
+ Two sites are $(2,-3)$ and $(2,7)$. Describe all points equally far from them by straight distance. Justify both why your points work and why the others fail.
][
+ The changes are 12 and $-5$. The direct distance is $sqrt(144+25) = 13$ units. A shortest grid walk takes $12 + 5 = 17$ units.
+ The changes are 3 and 6, so the length is $sqrt(9+36) = sqrt(45)$. Because $36 < 45 < 49$, it is between 6 and 7.
+ The horizontal change is $6 - 2 = 4$. The squared vertical change is $25 - 16 = 9$, so the vertical change is 3 or $-3$. Add it to 1 to get 4 or $-2$.
+ The squared distances are $49 + 4 = 53$ and $25 + 25 = 50$. The second is smaller, so $(5,5)$ is closer.
+ The sites have equal horizontal coordinates. The midway height is $(-3+7)/2 = 2$. Every point of height 2 has matching horizontal distances and vertical distances of 5 to each site. At any other height, one vertical distance is shorter and the horizontal distances still match. Exactly the points $(x,2)$ work.
]

= How steep is a line?

One path climbs 2 m over a horizontal run of 3 m. Another climbs 5 m over 10 m of horizontal run. The second gains more height overall. Which gains more height for each meter traveled horizontally?

For a fair comparison divide each rise by its run. The first gives $2/3$ m per horizontal meter. The second gives $5/10 = 1/2$ m. The first is steeper.

== A step you can repeat

#plate[
  #image("../art/coordinates-steps.svg", width: 89%, alt: "Points A, B, C and D lie on one straight rising line. The step from one to the next runs 3 and rises 2. One larger triangle from A to D runs 9 and rises 6.")
][Compare the small step from $A$ to $B$ with a single large step from $A$ to $D$.]

From $A = (1,1)$ to $B = (4,3)$, the ratio of rise to run is $2/3$. From $A$ to $D = (10,7)$ the ratio is $6/9$, the same number. Any two distinct points on this line gives the same result.

Every step triangle has the same angle between the line and the horizontal. Slide two triangles to put this angle at the same point. Scale one until the horizontal sides match. The vertical sides now meet the sloping line at the same place, so they match too. Both lengths scale by the same factor, leaving the quotient unchanged.

#idea[Slope][
  For two distinct points $(x_1,y_1)$ and $(x_2,y_2)$ on a nonvertical line, the *slope* is the change in $y$ divided by the change in $x$,
  $ m = (y_2 - y_1)/(x_2 - x_1). $
  Take both differences in the same order. The slope tells how much $y$ changes when $x$ increases by 1.
]

== Keep the signs

#plate[
  #image("../art/coordinates-negative.svg", width: 86%, alt: "A descending line runs from A at (−4, 4) to B at (2, −1). The horizontal change is plus 6 and the vertical change minus 5.")
][A negative slope means height decreases as you read the graph from left to right.]

#worked[Read it in both directions][
  From $A$ to $B$ the slope is
  $ m = (-1 - 4)/(2 - (-4)) = (-5)/6. $
  In reverse, $(4 - (-1))/(-4-2) = 5/(-6)$. Changing both signs preserves the quotient. Changing only one reverses its sign.
]

For a slope of $-5/6$, a move of 12 to the right goes down 10. A move of 3 to the left goes up $2.5$ since $(-5/6) dot (-3) = 2.5$. A steeper line has a larger *absolute* slope when both axes use the same scales across the drawings. For example, a slope of $-3$ is steeper than a slope of 2.

== When a change is zero

#plate[
  #image("../art/coordinates-flat.svg", width: 88%, alt: "The line through A and B is horizontal at height 2. Its rise is zero. The line through C and D is vertical at x equal to 4. Its run is zero.")
][Look at the denominator first. Can we divide by the horizontal change?]

On $A B$ the rise is 0 and the run is 5. Its slope is $0/5 = 0$. On $C D$ the rise is 5 and the run is 0. The expression $5/0$ is undefined. To be a quotient it would have to be a number that gives 5 when multiplied by zero. Every number multiplied by zero gives zero.

So a horizontal line has slope zero, and a vertical line has *undefined slope*. You can also see the problem with the “one step to the right” description. There is no second point on a vertical line one step to the right.

== A slope with units

A tank drains at a constant rate. As time increases, the liters remaining decrease. Expect a negative slope.

#plate[
  #image("../art/coordinates-tank.svg", width: 95%, alt: "A line shows 300 liters at minute zero, 200 liters at minute five, and 100 liters at minute ten. A horizontal gap is one minute. A vertical gap is fifty liters.")
][Read values from the labels. One step down means a loss of 50 liters.]

From $B$ to $C$ the slope is $(100-200)/(10-5) = -20$ liters per minute. The tank *loses* 20 liters each minute. At minute 7, two minutes after $B$, the amount left is $200 - 2 dot 20 = 160$ liters. At this same rate the remaining 100 liters at $C$ would last 5 more minutes. The straight line model ends when the tank is empty.

#practice[
+ Find the slope from $(-2,1)$ to $(6,5)$. Repeat with the points reversed.
+ A line through $(3,7)$ has slope $-2$. Find its point with $x = 8$.
+ Which is steeper, a line with slope $-7/4$ or one that rises 5 in a run of 3? Compare exactly.
+ Give two different points on a line with zero slope. Give another pair that makes the slope undefined. Explain each choice.
+ In the tank example someone counts four grid squares down over ten across and reports a slope of $-0.4$ liters per minute. Find the mistake and predict how much remains at minute 12 if the rate continues.
][
+ The slope is $(5-1)/(6-(-2)) = 4/8 = 1/2$. In reverse it is $(1-5)/(-2-6) = (-4)/(-8) = 1/2$ again.
+ The run is $8 - 3 = 5$. The vertical change is $-2 dot 5 = -10$. Starting at 7 gives $7 - 10 = -3$, so the point is $(8,-3)$.
+ Compare $7/4 = 21/12$ and $5/3 = 20/12$. The negative slope has the larger size and is steeper.
+ For example $(0,3)$ and $(4,3)$ have zero rise with a nonzero run, giving zero slope. The pair $(2,1)$ and $(2,6)$ has zero run with nonzero rise, so division is undefined.
+ Each vertical square is 50 liters. Four down means a change of $-200$ liters over ten minutes, or $-20$ liters per minute. At minute 12, two minutes after $C$, the amount is $100 - 2 dot 20 = 60$ liters.
]

= A line in one equation

Plot $(0,1)$, $(2,2)$, and $(4,3)$. They seem to follow a straight line. Can you describe the entire line so precisely that someone could check a point far beyond your paper, such as $(100,51)$?

== From a table to a rule

Try the rule “halve the first coordinate and add 1.” In symbols the equation is $y = x/2 + 1$. Choose some values of $x$. For each one the rule supplies a matching $y$.

#plate[
  #table(columns: 6,
    [$x$], [$-4$], [$-2$], [$0$], [$2$], [$4$],
    [$x/2$], [$-2$], [$-1$], [$0$], [$1$], [$2$],
    [$y$], [$-1$], [$0$], [$1$], [$2$], [$3$],
  )
][Each column after the first gives one point. Read its ordered pair from the top and bottom rows.]

#plate[
  #image("../art/coordinates-intercept.svg", width: 90%, alt: "A line passes through (−4, −1), (−2, 0), (0, 1), (2, 2), and (4, 3). From (0, 1) one step runs two right and one up.")
][The line includes all the points between the marked dots as well. For example, $x = 1$ gives $y = 1.5$.]

A point lies on the graph of an equation exactly when its two numbers make the equation true. Since $100/2 + 1 = 51$, the point $(100,51)$ qualifies. The point $(100,50)$ misses by 1.

== Two numbers that control the line

A nonvertical straight line crosses the vertical axis once. Call the height of this crossing the *$y$-intercept* $b$. Start at $(0,b)$. Going to a point with first coordinate $x$ gives a horizontal change of $x$. With slope $m$, the vertical change is $m x$.

#idea[Slope and intercept][
  The line with slope $m$ and $y$-intercept $b$ has equation
  $ y = m x + b. $
  To check the intercept put $x = 0$. To check the slope increase $x$ by one. The output changes from $m x + b$ to $m x + m + b$, an increase of $m$ with its sign.
]

This also explains why the first table gave points on a straight line. The change in height between inputs is $m x_2 + b - (m x_1 + b) = m(x_2-x_1)$. Join $(0,b)$ to $(1,b+m)$. Its slope is $m$. The same rise per unit of run places every calculated point on this line.

== Start with two known points

#plate[
  #image("../art/coordinates-given.svg", width: 87%, alt: "A line descends from A at (−2, 4) to B at (4, 1). Moving right by 6 gives a drop of 3. It meets the vertical axis at 3.")
][Read the change from $A$ to $B$. Then use one point to find the missing intercept.]

#worked[Fit a line through $A$ and $B$][
  The slope is $(1 - 4)/(4 - (-2)) = -3/6 = -1/2$. Start with $y = -x/2 + b$. Substitute the coordinates of $B$ to get $1 = -4/2 + b$. This says $1 = -2 + b$, so $b = 3$.

  The line is $y = -x/2 + 3$. Test the other point. At $x = -2$, the right side is $-(-2/2) + 3 = 4$, which agrees with $A$.
]

The *$x$-intercept* is the horizontal coordinate where the graph crosses the horizontal axis. Set $y = 0$ in this example. Then $0 = -x/2 + 3$, giving $x = 6$. That explains the crossing at the right edge of the drawing.

== Other ways to describe a line

#plate[
  #image("../art/coordinates-special.svg", width: 88%, alt: "A vertical line has equation x equals negative 3. A horizontal one has equation y equals negative 1. The sloping line x plus y equals 3 crosses both axes at 3.")
][Every point on the same vertical line has the same first coordinate. For a horizontal line, the second coordinate stays fixed.]

The equation $x = -3$ accepts $(-3,5)$, $(-3,0)$, and $(-3,-72)$, whatever the height. It describes an entire vertical line. A formula $y = m x + b$ cannot do that because it assigns just one height to each $x$.

The horizontal line $y = -1$ does fit the formula with $m = 0$. A third line is given by $x + y = 3$. Subtract $x$ from both sides to put it in the form $y = -x + 3$. It has slope $-1$.

== What changes when we change $b$?

#plate[
  #image("../art/coordinates-parallel.svg", width: 89%, alt: "Parallel lines have equations y equals x over two and y equals x over two plus 2.5. The second is 2.5 units higher at every input.")
][At each horizontal position, measure the gap vertically. The intercept change stays the same across the picture.]

If two lines have the same slope, each run produces the same rise on both. Their vertical gap cannot change. Different intercepts then give parallel lines. Equal intercepts give two descriptions of the same line. Two different vertical lines are parallel too.

#practice[
+ Test $(6,4)$ and $(-6,-1)$ against the equation $y = x/2 + 1$.
+ Sketch $y = 2x - 4$ using both axis crossings. Find one more point to check the line.
+ A line has slope $-3$ and passes through $(2,5)$. Find its equation.
+ Find an equation for the line through $(-3,7)$ and $(1,-1)$. What is its $x$-intercept?
+ Write equations of the lines through $(4,3)$ parallel to each of $x = -1$, $y = 6$, and $y = 2x + 5$.
][
+ For $x = 6$ the output is $3+1 = 4$, so the first point lies on the line. For $x = -6$ the output is $-3+1 = -2$. The second point is one unit too high.
+ At $x = 0$ we get $(0,-4)$. At $y = 0$ solve $2x = 4$ to get $(2,0)$. Draw the line through both. For $x = 3$, the output is 2, so $(3,2)$ is a check.
+ In $y = -3x + b$ substitute $x=2,y=5$. The equation $5 = -6 + b$ gives $b=11$, so $y = -3x+11$.
+ The slope is $(-1-7)/(1-(-3)) = -8/4 = -2$. Substituting $(1,-1)$ gives $-1 = -2 + b$, hence $y = -2x+1$. At height zero, $2x=1$ gives the intercept $1/2$.
+ Use $x=4$ for the vertical and $y=3$ for the horizontal. The third line must have slope 2. In $3 = 2 dot 4 + b$, we find $b=-5$, giving $y=2x-5$.
]

= The same point on two lines

A route map shows two paths drawn as straight lines. One follows $y=x+1$. The other follows $y=7-2x$. To put a sign exactly where they meet, we need a pair that works in *both* rules.

#plate[
  #image("../art/coordinates-crossing.svg", width: 89%, alt: "The rising line y equals x plus one crosses the descending line y equals seven minus twice x at P. Guides from P reach 2 on the horizontal axis and 3 on the vertical axis.")
][A drawing suggests $(2,3)$. Put that pair into each equation before trusting the drawing.]

For $x=2$ the first line gives $y=3$ and the second gives $y=7-4=3$. This checks the answer. How could we find it without being told where to look?

== Make the heights agree

At the crossing both expressions for $y$ must give the same value for the same input. Set them equal.
$ x+1 = 7 - 2x. $
Add $2x$ to each side to get $3x+1 = 7$. Subtract 1 and divide by 3. The answer is $x = 2$. The first equation then gives $y = 3$. We have solved two equations together, a *system of equations*.

== A crossing between tick marks

#plate[
  #image("../art/coordinates-fraction.svg", width: 87%, alt: "The lines y equals twice x minus one and y equals four minus x cross between vertical grid lines at x coordinates 1 and 2. Their exact intersection is (5/3, 7/3).")
][Both coordinates lie between whole numbers. Use the graph for an estimate and the equations for an exact pair.]

#worked[Keep the fraction][
  The equation $2x-1=4-x$ gives $3x=5$, so $x=5/3$. Use the second line for the height, $y=4-5/3=12/3-5/3=7/3$. Check the first line, $2 dot 5/3 - 1 = 10/3-3/3=7/3$.

  If we round $x$ to 1.7 first, the two formulas give 2.4 and 2.3. Their disagreement is a result of feeding in an approximate input.
]

== Substitute what you know

A vertical line gives the value of $x$ immediately. A horizontal line does the same for $y$. If one equation tells you the value of a letter, replace that letter in the other equation. This is called *substitution*.

#plate[
  #image("../art/coordinates-substitute.svg", width: 88%, alt: "The line x plus twice y equals 3 crosses the vertical x equals negative 2 at A and the horizontal y equals 2 at B.")
][The points $A$ and $B$ lie close together. Each comes from a different pair of conditions.]

At $A$ we want $x+2y=3$ and $x=-2$. Substitute to get $-2+2y=3$. Then $2y=5$, so $A=(-2,2.5)$. At $B$ we want $x+2y=3$ and $y=2$. The equation $x+4=3$ gives $B=(-1,2)$.

#worked[No crossing or too many?][
  Try $y=3x+2$ and $y=3x-4$. Setting the heights equal and subtracting $3x$ gives $2=-4$, impossible. The lines are parallel.

  Now try $y=3x+2$ and $2y=6x+4$. The second equation becomes the first on dividing by 2. Every point on that line works. There are infinitely many solutions.
]

In general, different slopes give exactly one crossing. From $m x+b = n x+c$ we get $(m-n)x = c-b$. If $m$ and $n$ differ, division by $m-n$ fixes exactly one $x$. A vertical line meets any nonvertical line once, at the height determined by its fixed $x$.

== Crossing paths and meeting times

Two small robots travel along straight paths. In one minute robot A moves $(2,1)$ from wherever it is. Robot B moves $(-1,1)$. They start together at $(0,1)$ and $(8,-1)$ respectively. Do they meet?

#plate[
  #image("../art/coordinates-robots.svg", width: 88%, alt: "Robot A leaves (0, 1) along a path rising 1 for each 2 across. Robot B leaves (8, −1) moving left 1 and up 1. Dots show minute positions on the paths, which cross at X at (4, 3).")
][Count one minute for each step from dot to dot. Both paths reach $X$, but how many steps does each robot take?]

Path A follows $y = x/2 + 1$. Path B has slope $1/(-1) = -1$ and passes through $(8,-1)$, giving $y = 7-x$. Equating gives $x/2 + 1 = 7-x$, so $3x/2=6$ and $x=4$. The shared point is $X=(4,3)$.

Robot A moves right 2 each minute and reaches $X$ after 2 minutes. Robot B moves left 1 each minute and reaches it after 4. They pass at different times. For a meeting, let B start 2 minutes before A.

#practice[
+ Find the intersection of $y=2x+1$ and $y=10-x$. Check both equations.
+ Find where $3x - 2y = 12$ crosses $x = 2$ and where it crosses $y = 0$.
+ Solve $y=5x-3$ and $y=4-2x$ together. Then change the 4 to 5 and find the new crossing.
+ Decide whether $x+2y=6$ and $2x+4y=10$ have one, no, or infinitely many common points. What if the 10 is replaced by 12?
+ Suppose robot B travels twice as fast along the same path, starting at the same time as A. Give its new one-minute move, find when it reaches $X$, and decide whether the robots meet.
][
+ Equate heights, $2x+1=10-x$. Then $3x=9$ gives $x=3$. The heights are $2 dot 3+1=7$ and $10-3=7$, giving $(3,7)$.
+ Substitute $x=2$ to get $6-2y=12$, so $y=-3$. This point is $(2,-3)$. Substitute $y=0$ instead to get $3x=12$, giving $(4,0)$.
+ First $5x-3=4-2x$ gives $7x=7$, hence $(1,2)$. After the change, $7x=8$ gives $x=8/7$. Then $y=40/7-3=19/7$, giving $(8/7,19/7)$.
+ Doubling the first equation gives $2x+4y=12$. This conflicts with 10 on the right, so the first pair has no common points. With 12 the equations describe the same line and have infinitely many solutions.
+ Doubling both changes gives $(-2,2)$ each minute. Two such moves take B from $(8,-1)$ to $(4,3)$. A also arrives after 2 minutes, so the robots meet.
]

= Mirrors, turns, and scale

Write a point on a small piece of paper. Ask a partner to call out a move, a mirror line, or a turn. Could you predict the new address before putting pencil to grid?

A *transformation* assigns each starting point a new position called its image. We use a prime mark to label an image. Read $A'$ as “A prime.” You have already met one transformation. A *translation* slides every point by the same move. A translation by $(3,-2)$ sends $(x,y)$ to $(x+3,y-2)$.

== Reflect across an axis

#plate[
  #image("../art/coordinates-mirror.svg", width: 97%, alt: "A triangle with A at (1, 1), B at (5, 1), and C at (2, 4) is mirrored across the vertical axis to a matching triangle on the left.")
][Folding along the vertical axis takes $C$ to $C'$. They have the same height and lie equally far from the crease.]

In a *reflection*, the mirror line lies halfway between any point off the mirror and its image. It crosses the segment joining them at right angles. Points on the mirror stay fixed.

Across the vertical axis the rule is $(x,y) ↦ (-x,y)$. Across the horizontal axis it is $(x,y) ↦ (x,-y)$. For example, reflecting $(-3,2)$ across the horizontal axis sends it to $(-3,-2)$.

#worked[A mirror away from zero][
  Reflect $(5,-1)$ across the vertical line $x = 2$. The point lies 3 units to its right, so its image lies 3 units to its left at $(-1,-1)$. In general, a point with first coordinate $x$ has signed offset $x-2$. Reverse it to get a new first coordinate $2-(x-2)=4-x$.
]

== A mirror that swaps two numbers

#plate[
  #image("../art/coordinates-swap.svg", width: 90%, alt: "A reflection across the diagonal y equals x takes A at (4, 1) to (1, 4) and B at (3, −2) to (−2, 3).")
][A point such as $(2,2)$ lies on the mirror and stays put. Other points trade their horizontal and vertical coordinates.]

Fold the plane along $y=x$ on square grid paper. Positive horizontal steps match positive vertical steps, and negative horizontal steps match negative vertical steps. This explains the rule $(x,y) ↦ (y,x)$ for reflection across this diagonal. An equal distance scale along both axes is essential to this folding argument.

== Turn around the origin

A *rotation* needs a center, an angle, and a direction. Start with $A = (4,2)$ and turn $90 degree$ counterclockwise about the origin. A move 4 to the right now points 4 up. A move 2 up now points 2 left. Taken together they give $B = (-2,4)$.

#plate[
  #image("../art/coordinates-turn.svg", width: 96%, alt: "Equal arrows from the origin point to A at (4, 2), B at (−2, 4), C at (−4, −2), and D at (2, −4). Successive arrows differ by a counterclockwise right angle.")
][Each quarter turn sends $(x,y)$ to $(-y,x)$. Four quarter turns return to the start.]

Two counterclockwise quarter turns make a half turn, taking $(x,y)$ to $(-x,-y)$. Three make the same change as one clockwise quarter turn, sending $(x,y)$ to $(y,-x)$. Test these rules on $A$ to reach $C$ and $D$ in the picture.

== Turn about a different center

#plate[
  #image("../art/coordinates-pivot.svg", width: 93%, alt: "From a pivot K at (2, 1), point P at (6, 3) lies four right and two up. After a counterclockwise quarter turn P prime lies two left and four up, at (0, 5).")
][The change from $K$ to $P$ turns into the change from $K$ to $P'$. The pivot stays fixed.]

#worked[Move the origin temporarily][
  Subtract $K = (2,1)$ from $P=(6,3)$ to get the move $(4,2)$. Turn it a quarter turn counterclockwise to get $(-2,4)$. Now add $K$ back to get $(2-2,1+4)=(0,5)$. The length before and after is $sqrt(20)$.
]

A quarter turn also tells us how to draw a perpendicular line. A direction $(a,b)$ turns into $(-b,a)$. When $a$ and $b$ are both nonzero, the slopes $b/a$ and $a/(-b)$ multiply to $-1$. A line of slope $1/2$ therefore has a perpendicular of slope $-2$. A horizontal direction turns into a vertical one, which we handle separately.

== Change the size

#plate[
  #image("../art/coordinates-enlarge.svg", width: 91%, alt: "An enlargement about the origin doubles both coordinates. The triangle with vertices (2, 1), (3, 1), and (2, −1) becomes a triangle with vertices (4, 2), (6, 2), and (4, −2).")
][The dashed rays connect corresponding vertices to the origin. Each image lies twice as far out on its ray.]

An enlargement with center the origin and positive factor $k$ sends $(x,y)$ to $(k x,k y)$. Every change in position is also multiplied by $k$, so lengths scale by $k$. For $0 < k < 1$ the image is smaller. For a different center, subtract that center, scale the move, and add the center back.

#practice[
+ Reflect $(-4,3)$ across the vertical axis, across the horizontal axis, and across $y=x$, each time starting from the original point.
+ A point $(2,-5)$ turns $90 degree$ clockwise about the origin. Find the image. Then turn the image $90 degree$ counterclockwise to check.
+ Rotate $(1,5)$ through a half turn about $(-2,3)$. Check using a midpoint.
+ Find the slope of a line perpendicular to the direction $(3,-4)$. Give its equation if it goes through $(0,2)$.
+ Enlarge $P=(5,1)$ by a factor of 3 with center $K=(2,-1)$. A student multiplies the coordinates of $P$ directly by 3. Explain the different results.
][
+ Flipping the first sign gives $(4,3)$. Flipping the second gives $(-4,-3)$. Swapping coordinates gives $(3,-4)$.
+ The clockwise rule gives $(-5,-2)$. The counterclockwise rule sends this to $(-(-2),-5)=(2,-5)$.
+ The move from the center is $(3,2)$. Reverse both signs and add to the center, giving $(-5,1)$. The midpoint of $(1,5)$ and $(-5,1)$ is $(-2,3)$ as required.
+ A quarter turn gives $(4,3)$. The slope is $3/4$. With intercept 2 the equation is $y = (3/4)x + 2$.
+ The move from $K$ is $(3,2)$. Its triple is $(9,6)$. Add $K$ back for $(11,5)$. Multiplying the original coordinates gives $(15,3)$, the image for a different center, the origin.
]

= Which points are allowed?

An event plan allows stalls to the right of a fence and to the left of a path. Can a stall touch the fence? May it stand directly on the path? A small change in the wording can change the boundary of the allowed region.

For now represent each stall by a single point. We can return to the size of a real stall after we have drawn the permitted positions.

== Lines with a permitted side

#plate[
  #image("../art/coordinates-strip.svg", width: 97%, alt: "A strip is shaded from the solid vertical boundary x equals negative two to the dashed boundary x equals three. A is on the solid line, B inside, and C on the dashed line.")
][The solid boundary belongs to the region. The dashed boundary is excluded. The strip continues both up and down.]

The first coordinate may be $-2$ or larger, so $x ≥ -2$. It must also be less than 3, so $x < 3$. We can write the two conditions together as $-2 ≤ x < 3$. No condition involves the second coordinate.

Point $A = (-2,3)$ qualifies because equality is allowed at the left. Point $B=(2,1)$ qualifies too. Point $C=(3,-1)$ lies on the excluded boundary and fails the second test.

== Draw a sloping boundary

Consider $x+2y ≤ 10$. First draw $x+2y=10$. The line is solid because equality qualifies. Rearrange to get $y ≤ (10-x)/2$. At any horizontal position the permitted points are at or below the line.

#worked[Test a point away from the boundary][
  At the origin $0+2 dot 0=0$, below 10, so the side containing the origin works. At $(6,3)$ we get $6+6=12$, which fails. To test a half-plane use a point strictly away from the line. A point on the line itself gives no information about which side to shade.
]

Now add $x ≥ 1$ and $y ≥ 1$. A permitted point has to pass all three tests.

#plate[
  #image("../art/coordinates-feasible.svg", width: 95%, alt: "A triangle is bounded by x equal to 1, y equal to 1, and x plus 2y equal to 10. P at (3, 2) is inside it. Q at (6, 3) lies above it.")
][The shaded region is the overlap of the three permitted sides. Its corners are crossings of pairs of boundary lines.]

The two simple boundaries meet at $A=(1,1)$. Setting $y=1$ in $x+2y=10$ gives $B=(8,1)$. Setting $x=1$ instead gives $1+2y=10$, so $C=(1,4.5)$. The point $P=(3,2)$ gives $3+4=7 ≤ 10$ and clears both lower limits. Point $Q$ passes those lower limits but lies beyond the sloping boundary.

== A curved boundary from a distance

A sprinkler reaches exactly 3 units from $C=(1,2)$ in every direction. The squared distance from $C$ to $(x,y)$ is $(x-1)^2+(y-2)^2$. The watered points have distance at most 3, so their squared distances are at most 9.

#plate[
  #image("../art/coordinates-disk.svg", width: 92%, alt: "A disk centered at C at (1, 2) with radius 3 contains B at (3, 4). A at (4, 2) is on the rim. D at (5, 4) is outside.")
][A point can be inside the watered disk without lying on the circular boundary.]

#idea[A circle and its disk][
  In a square grid, the circle of radius $r$ centered at $(a,b)$ has equation
  $ (x-a)^2+(y-b)^2 = r^2. $
  To include the inside as well as the boundary, replace $=$ by $≤$. To include just the inside, use $<$.
]

#worked[Check three marks][
  Point $A=(4,2)$ gives $3^2+0^2=9$, on the rim. Point $B=(3,4)$ gives $2^2+2^2=8$, within reach. Point $D=(5,4)$ gives $4^2+2^2=20$, outside. Comparing squared distances saves a square root at each mark.
]

== Four units by which route?

#plate[
  #image("../art/coordinates-walk.svg", width: 85%, alt: "A disk of radius four around the origin contains a diamond with vertices (4, 0), (0, 4), (−4, 0), and (0, −4). The diamond is reachable by four units of horizontal and vertical travel.")
][Both regions reach the same four points on the axes.]

If you can travel directly up to 4 units from the origin, the allowed points satisfy $x^2+y^2 ≤ 16$. With only horizontal and vertical moves allowed, the test is $abs(x)+abs(y) ≤ 4$. In the first quadrant its boundary is the line $x+y=4$. Reflect that segment in the axes to make the other three sides.

The grid length to $P=(2,2)$ is 4. For $Q=(3,2)$ it is 5, but the direct distance is $sqrt(13)<4$.

#practice[
+ Describe the strip $-1 < y ≤ 4$. Which boundary is dashed? Do $(6,-1)$ and $(7,4)$ belong?
+ Sketch the region $x ≥ 0$, $y ≥ 0$, $x + 3y ≤ 12$. Find its corners.
+ Write the condition for a point to be in or on the disk of radius 5 centered at $(-2,3)$. Test $(1,-1)$.
+ Where does the vertical line $x=2$ meet the circle $x^2+y^2=13$? Why are there two answers?
+ A stall is a square of side 1, aligned with the axes. Find the allowed first coordinates of its center if *every* point of the stall must satisfy $-2 ≤ x < 3$.
][
+ The region lies above the dashed line $y=-1$ and at or below the solid line $y=4$. The point $(6,-1)$ fails the strict inequality. The point $(7,4)$ belongs.
+ The axes meet at $(0,0)$. Put $y=0$ in the sloping boundary to obtain $(12,0)$. Put $x=0$ to obtain $(0,4)$. Include the edges of the triangle.
+ The condition is $(x+2)^2+(y-3)^2 ≤ 25$. The test gives $3^2+(-4)^2=25$, so the point is on the included rim.
+ Substitution gives $4+y^2=13$, so $y^2=9$. Both 3 and $-3$ square to 9. The intersections are $(2,3)$ and $(2,-3)$.
+ If the center has first coordinate $s$, the extremes are $s-0.5$ and $s+0.5$. Require $s-0.5 ≥ -2$ and $s+0.5 < 3$. Together these give $-1.5 ≤ s < 2.5$.
]

= Area from a list of corners

A triangular flower bed is marked by three pegs. Only their map positions are recorded. We could try to measure a sloping base and its perpendicular height. There is another way. Draw a rectangle around the bed and count the space left over.

== Subtract the corners

The pegs are $A=(-2,1)$, $B=(6,2)$, and $C=(3,6)$. The smallest surrounding rectangle with sides parallel to the axes stretches from $-2$ to 6 horizontally and from 1 to 6 vertically. Its area is $8 dot 5 = 40$ square units.

#plate[
  #image("../art/coordinates-frame.svg", width: 91%, alt: "The triangle ABC is inside a rectangle 8 units wide and 5 high. The uncovered top left, top right and bottom corners are right triangles marked I, II and III.")
][Read each missing triangle’s base and height along the sides of the rectangle.]

Triangle I has legs 5 and 5. Triangle II has legs 3 and 4. Triangle III has legs 8 and 1. Their areas are $12.5$, $6$, and $4$. The area left in square units is
$ 40 - (12.5 + 6 + 4) = 17.5. $
For a unit of 2 m, each square unit is 4 square meters. The bed has area $17.5 dot 4 = 70$ square meters.

== A second method for several corners

Try a four-sided plot. Draw its vertices $P=(1,1)$, $Q=(6,2)$, $R=(5,5)$, and $S=(2,4)$ in that order. Join the last back to the first.

#plate[
  #image("../art/coordinates-border.svg", width: 90%, alt: "A quadrilateral has its boundary traced counterclockwise from P to Q to R to S and back to P. Vertical guides run from the vertices to the horizontal axis.")
][Think of the shape as the space below its upper edges with the space below its lower edge taken away.]

For one sloping edge above the horizontal axis, drop a vertical from each end. The area beneath the edge is the horizontal width times the average of the two heights. To see this, take two copies and turn one upside down. They fit into a rectangle with that width and a height equal to the *sum* of the heights.

#plate[
  #image("../art/coordinates-edges.svg", width: 99%, alt: "The edge from P to Q runs right and has widths below it on the horizontal axis from 1 to 6. From R to S the edge runs left, from 5 to 2.")
][From $P$ to $Q$ the area underneath is $5 dot (1+2)/2 = 7.5$. From $R$ to $S$ it is $3 dot (5+4)/2 = 13.5$.]

Travel around the plot in the indicated direction. Along edges going left, *add* the area below. Along edges going right, *subtract* it. A vertical edge has zero width, so it contributes zero.

#worked[Add the four contributions][
  From $P$ to $Q$ subtract $7.5$. From $Q$ to $R$ move left by 1 and add $(2+5)/2 = 3.5$. From $R$ to $S$ add $13.5$. Finally $S$ to $P$ goes left by 1 and adds $(4+1)/2 = 2.5$. The total is
  $ -7.5 + 3.5 + 13.5 + 2.5 = 12 " square units". $
]

== Why the extra area cancels

For a counterclockwise walk the inside stays on your left. Where you move left, it lies below the edge. Where you move right, it lies above. Look at any thin vertical strip. Adding up to its top boundary and subtracting up to its bottom counts exactly the part inside. If the strip passes through several separate pieces of a shape, each has a top and bottom and works the same way.

We may place the horizontal baseline below the lowest corner. Moving it down adds a rectangle under every edge. Their extra signed areas cancel because the total distance left equals the total distance right on a closed walk. This lets us use the same arithmetic with negative coordinates too.

== A shortcut called the shoelace formula

#block(breakable: false)[
For a step from $(x,y)$ to $(u,v)$, the signed area just described is
$ ((x-u)(y+v))/2 = (x y + x v - u y - u v)/2. $
]
Each contribution $-u v$ cancels with the next step’s starting product. Only the two cross products $x v - u y$ remain inside the sum. Pair each point with the next, closing the list by repeating the first point.

#plate[
  #image("../art/coordinates-products.svg", width: 87%, alt: "The successive coordinates of P, Q, R, S, P appear in two columns. Solid arrows multiply each first coordinate by the next second coordinate. Dashed arrows take the opposite diagonal products.")
][The diagonal arrows resemble crossed shoelaces. Keep each set of products in its own sum.]

Following the solid arrows gives $1 dot 2 + 6 dot 5 + 5 dot 4 + 2 dot 1 = 54$. The dashed arrows give $1 dot 6 + 2 dot 5 + 5 dot 2 + 4 dot 1 = 30$. Half the difference is $(54-30)/2 = 12$, agreeing with the first method.

For an ordinary polygon whose edges never cross each other except at neighboring endpoints, visit the corners in boundary order. Clockwise order reverses all signs, so take half the *absolute* difference of the sums. A scramble of the corners can make a different shape with crossing edges.

== What if the list jumps across?

#plate[
  #image("../art/coordinates-order-matters.svg", width: 94%, alt: "Four points A, B, C and D make a square when joined in order. Joining A to C, then B, then D and back to A makes a bow tie.")
][Trace the two walks. They visit the same four points. Only the left one follows the boundary of the square.]

#worked[An answer of zero][
  Start at $A=(0,0)$ and take $B=(4,0)$, $C=(4,4)$, $D=(0,4)$. The square has area 16. What does the shoelace rule give for the order $A,C,B,D$?

  The solid-arrow sum is $0 dot 4+4 dot 0+4 dot 4+0 dot 0=16$. The other sum is $0 dot 4+4 dot 4+0 dot 0+4 dot 0=16$. Their difference is zero. The two loops go around in opposite directions, so equal areas have canceled. Restore the boundary order before trying to measure the square.
]

#practice[
+ A triangle has vertices $(1,1),(7,1),(4,5)$. Find the area using a horizontal base. Check by the shoelace method.
+ A rectangle runs from $x=-3$ to $x=5$ and from $y=-1$ to $y=4$. Cut off a corner by joining points 2 and 3 units along the two adjoining sides. What area remains?
+ Use the shoelace formula for the flower bed $A B C$ at the start of the lesson. Show the two sums.
+ A map unit represents 5 m. Find the actual area of the four-sided plot $P Q R S$ in the example.
+ Move every vertex of the four-sided plot by $(8,-3)$. Predict the area. Explain without multiplying out the shoelace sums.
][
+ The base length is 6 and the height is 4. The area is $6 dot 4/2 = 12$. The cross sums are $1 dot 1 + 7 dot 5 + 4 dot 1 = 40$ and $1 dot 7 + 1 dot 4 + 5 dot 1 = 16$. Half the difference gives 12 again.
+ The rectangle measures 8 by 5. The missing right triangle has area $2 dot 3/2=3$. Subtract to get $40-3=37$ square units.
+ The first sum is $(-2) dot 2 + 6 dot 6 + 3 dot 1 = 35$. The second is $1 dot 6 + 2 dot 3 + 6 dot (-2) = 0$. Thus the area is $35/2 = 17.5$ square units.
+ Each square unit stands for $5 dot 5 = 25$ square meters. The 12-square-unit plot has area $12 dot 25 = 300$ square meters.
+ A translation slides the whole plot without changing its shape or size. Every base and perpendicular height in a triangle subdivision stays the same. Thus its area is still 12 square units.
]

= Plan a water station

Two teams at a fair share one water station. Their tents are at $A=(-3,1)$ and $B=(5,5)$. The water supply runs along a straight pipe from $U=(0,-1)$ to $V=(4,3)$. The station must be on this pipe. Put it where both teams have equally far to travel.

#plate[
  #image("../art/coordinates-fair.svg", width: 98%, alt: "A site running from x negative four to six and y negative two to six has its upper right corner clipped. Tents A and B stand on opposite sides of the site. The diagonal pipe joins U and V.")
][The light region represents the fair site. Each coordinate unit stands for 10 m. The dashed corner lies outside the boundary.]

Make a copy of the plan before reading further. Estimate the station position twice. First let people walk straight across the open site. Then require them to follow paths running only north, south, east, or west. The paths follow every half unit of the grid. A pipe connection can be made at any crossing of two paths along the pipe.

== Check the site and the pipe

The site fits a rectangle of width 10 and height 8 coordinate units. A right triangle with legs of 1 unit is missing from the top right. The usable area is $10 dot 8 - 1/2 = 79.5$ square units, or $79.5 dot 100 = 7950$ square meters.

The pipe rises 4 while moving 4 to the right. Its slope is 1, and at $x=0$ the height is $-1$. Its points satisfy
$ y=x-1, quad 0 ≤ x ≤ 4. $
The restriction on $x$ matters because the pipe stops at $V$. The equation alone would describe an endless line.

== Allow direct paths

Draw the perpendicular to $A B$ through a possible station. Call its crossing with the tent line $F$. By Pythagoras, the squared trip lengths are $A F^2$ and $B F^2$ plus the same squared distance from the station to $F$. They match exactly when $F$ is the midpoint $M=(1,3)$. The station must lie on the *perpendicular bisector* of $A B$.

#plate[
  #image("../art/coordinates-perpendicular.svg", width: 97%, alt: "The line through the midpoint M of AB perpendicular to AB intersects the pipe UV at P at (2, 1). Dashed segments join the tents to P.")
][The short tick marks show equal halves of $A B$. The station needs to be on both the perpendicular bisector and the pipe.]

The slope between the tents is $(5-1)/(5-(-3)) = 4/8 = 1/2$. The perpendicular has slope $-2$. Passing it through $(1,3)$ gives the intercept from $3=-2 dot 1+b$, so $b=5$. Set its height equal to the pipe height,
$ -2x+5=x-1. $
Then $3x=6$ gives $x=2$ and $y=1$. This point $P$ lies on the pipe and on grid paths.

#plate[
  #image("../art/coordinates-two-fives.svg", width: 97%, alt: "AP is a horizontal length of five. From P to B the changes are three across and four up, giving the same straight length of five.")
][The first team moves due east. The second walks the hypotenuse of a 3, 4, 5 triangle.]

From $A$ to $P$ is 5 units. From $B$ to $P$ the direct distance is $sqrt(3^2+4^2)=5$ units as well. Each team walks 50 m. Requiring horizontal and vertical travel keeps the first trip at 50 m but changes the second to $10(3+4)=70$ m. The same station is no longer fair.

== Balance the grid walks

Try sliding from $P$ half a unit up and half a unit right along the pipe. This increases both parts of the walk from $A$, while shortening both parts from $B$.

#plate[
  #image("../art/coordinates-half-grid.svg", width: 99%, alt: "Along half-unit paths, Q at (2.5, 1.5) is reached from A by moving 5.5 right and 0.5 up. From B walk 2.5 left and 3.5 down.")
][The solid paths end at $Q=(2.5,1.5)$. The dots $P$ and $Q$ are consecutive possible connections on the diagonal pipe.]

The route from $A$ uses $5.5+0.5=6$ units. The route from $B$ uses $2.5+3.5=6$ units. These are shortest grid walks because neither doubles back. Each is 60 m.

== Could another connection also work?

Write a point on the pipe as $(t,t-1)$ with $0 ≤ t ≤ 4$. From $B$ both changes go toward smaller numbers. The total walk is
$ (5-t) + (5-(t-1)) = 11-2t. $
From $A$ the horizontal length is $t+3$. For $t ≤ 2$ the station is level with or below $A$, so the vertical length is $2-t$. The sum is always 5. The trip from $B$ is then at least 7, so these points cannot balance the walks.

For $t ≥ 2$ the station is level with or above $A$. The route from $A$ has length $(t+3)+(t-2)=2t+1$. Equating gives $2t+1=11-2t$, hence $4t=10$ and $t=2.5$. This proves that $Q$ is the only balanced connection for grid walking.

== Check the plan with a graph

#plate[
  #image("../art/coordinates-compare.svg", width: 94%, alt: "Grid walking length versus pipe position t. From A the length stays at 5 then rises to 9. From B it falls from 11 to 3. The graphs meet at (2.5, 6).")
][Each dot gives the length of a walk to a possible connection. Both teams share the dot where the graphs meet.]

On the site plan $Q=(2.5,1.5)$ gives the station’s position. On this graph $(2.5,6)$ means that at pipe position $t=2.5$ both walks have length 6 units.

#practice[
+ Use 2 cm per unit on paper. How far right and up from zero are $P$ and $Q$? How many meters separate half-unit paths?
+ Find the exact length of the pipe in meters. Compare it with a walk along the grid from $U$ to $V$.
+ At the grid solution $Q$, compare the two straight distances by calculating their squares. Which team would have the shorter trip across the open site?
+ Suppose the only available connections have whole-number coordinates. Test the two connections nearest $Q$ along the pipe. Which gives a smaller difference between the two grid walks?
+ Prove that $Q$ makes the *longer* grid walk as short as possible. Why does moving either way force one walk above 60 m?
][
+ On paper $P=(2,1)$ goes 4 cm right and 2 cm up. $Q=(2.5,1.5)$ goes 5 cm right and 3 cm up. Neighboring half-unit paths are $0.5 dot 10=5$ m apart in the real site.
+ The changes are both 4, giving direct length $10 sqrt(4^2+4^2)=10 sqrt(32)$ m, about 56.57 m. A grid walk needs $10(4+4)=80$ m.
+ From $A$ the squared distance is $5.5^2+0.5^2=30.5$ square units. From $B$ it is $2.5^2+3.5^2=18.5$ square units. Team B would have the shorter direct trip.
+ At $P=(2,1)$ the walks are 5 and 7 units. At $(3,2)$ they are $6+1=7$ and $2+3=5$. Both choices give the same difference of 2 units or 20 m.
+ At $Q$ both walks take 6 units. For every $t<2.5$, the route from $B$ has length $11-2t>6$. For every $t>2.5$, the route from $A$ has length $2t+1>6$. Thus the longer walk has its unique minimum at $Q$, with length 60 m.
]
