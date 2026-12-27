#import "../press.typ": *
#show: course.with("euclidean-geometry", 12, 15, [Can you find the shortest route that touches a riverbank, using one fold of a map?])
#start[You can measure in centimeters, work with fractions, and solve an equation such as $2 x + 5 = 17$. Have paper, a straightedge, a compass, and a protractor ready.][You will use constructions and proofs to settle questions about angles, shapes, distances, and areas. You will design a route and a garden using the same few moves.]

= Where could the mark be?

Draw two dots 8 cm apart. Call them $A$ and $B$. Now someone asks you to put a third dot $C$ on the same straight line, exactly 3 cm from $A$. Try it before you read on. How many answers can you find?

== What ends where?

A pencil dot has a little width. The *point* it represents is a position with no size. We work on an ideal flat sheet, the *plane*, that extends as far as we need in every direction. Take as a starting fact that two different points determine exactly one straight line.

#plate[
  #image("../art/euclidean-geometry-line.svg", width: 94%, alt: "The segment stops at both dots. The ray continues past B. The line continues past A and B.")
][The dots stay in place. The arrows change which points belong to the drawing.]

The *segment* from $A$ to $B$ includes the endpoints and everything between. Write $A B$ for its length. A *ray* from $A$ through $B$ starts at $A$ and continues through and beyond $B$. Swap the letters and the ray now starts at $B$ and points the other way. The *line* through $A$ and $B$ goes on forever both ways. Swapping the letters leaves it unchanged.

#worked[Two possible marks][
  Extend the line beyond $A$. Keep a compass open to 3 cm, with its tip at $A$. Swing its pencil around. The circle cuts the line twice.
]

#plate[
  #image("../art/euclidean-geometry-two-sites.svg", width: 96%, alt: "C one lies to the left of A. C two is the same distance to its right between A and B.")
][Matching short strokes, called ticks, mark equal lengths.]

If $C$ is at $C_2$, then $A C + C B = A B$. So $C B = 8 - 3 = 5$ cm. At $C_1$, the point *between* the other two is $A$. Now $C B = C A + A B = 3 + 8 = 11$ cm. The instruction “on segment $A B$” would select only $C_2$.

== Read a diagram like a set of clues

The *midpoint* $M$ of a segment is the point on the segment with $A M = M B$. To mark it, halve the total length and measure from one endpoint. Check from the other end. A point drawn near the middle might be a poor guess. Look for matching ticks, a stated equality, or a reason the lengths must agree.

#idea[A reason for every addition][
  Point to the two shorter pieces. If together they cover the whole segment with no gap and no overlap except their shared endpoint, add their lengths to get the whole.
]

#practice[
+ On a ruler, $P$ is at 4 cm and $Q$ at 13 cm. Find $P Q$ and the ruler reading at their midpoint.
+ Points $K,L,M$ occur in that order on a line. If $K L = 7$ and $K M = 16$, find $L M$. What changes if $K$ lies between $L$ and $M$?
+ The midpoint of $A B$ is $M$. If $A M = 2 x + 1$ and $A B = 26$, solve for $x$.
+ A point $X$ is on the ray from $A$ through $B$. Given $A B = 6$ and $B X = 2$, does that fix $A X$? Sketch every possibility.
][
+ Subtract the readings to get $13 - 4 = 9$ cm. Move half of 9 from 4 to reach $8.5$ cm. The distance back from 13 is also $4.5$ cm.
+ With $L$ between the other points, $L M = 16 - 7 = 9$. With $K$ between them, the whole length is $L M = 7 + 16 = 23$.
+ Each half is $26/2 = 13$, so $2 x + 1 = 13$. Subtract 1 and divide by 2 to get $x = 6$.
+ Both marks lie on the ray. The mark 2 before $B$ gives $A X = 6 - 2 = 4$. The mark 2 beyond $B$ gives $A X = 6 + 2 = 8$.
]

= Turns at a crossing

Rest a pencil on the table. Hold one end still and swing the other end around it. The fixed end is the *vertex* of an angle. The starting and finishing directions give its two rays. A longer pencil sweeps out a longer arc for the very same turn.

A full turn is $360 degree$. A straight angle is half of that, $180 degree$. A *right angle* is a quarter turn, $90 degree$. Lines that meet at a right angle are *perpendicular*. A small square in a diagram marks a right angle.

== Read from zero

Put the center of a protractor at the vertex $O$. Turn the protractor so the first ray passes through zero. Read the scale that *starts* at that zero as you follow the arc toward the second ray.

#plate[
  #image("../art/euclidean-geometry-protractor.svg", width: 88%, alt: "A semicircular protractor with the initial ray pointing right and the second ray at the fourth tick beyond sixty.")
][The small marks are one degree apart. Start at the right-hand edge.]

Here the turn is $64 degree$. It is *acute*, between zero and a right angle. Reading from the left gives $116 degree$, the *obtuse* angle between the slanting ray and the leftward direction. An obtuse angle is between $90 degree$ and $180 degree$. You can spot the wrong scale by estimating first.

The longer way around from one ray to the other gives a *reflex* angle of $360 degree - 64 degree = 296 degree$. Unless a mark or wording tells us otherwise, we use the smaller turn.

== A crossing gives four angles

In $angle A O C$, the middle letter names the vertex. Sometimes we put a single letter inside an angle for its measure. Here $A,O,B$ lie on one straight line and $C,O,D$ on another.

#plate[
  #image("../art/euclidean-geometry-crossing.svg", width: 82%, alt: "At O the angle between OB and OC is 52 degrees. Moving counterclockwise the next angles are x, y, and z.")
][Follow one straight line at a time. Which two angles fill its half-turn?]

#worked[Find the other three angles][
  Above line $A B$, $x + 52 degree = 180 degree$, so $x = 128 degree$. Next use the straight line $C D$. On its left, $x + y = 180 degree$, so $y = 52 degree$. Below $A B$, $y + z = 180 degree$, giving $z = 128 degree$.
]

The two angles opposite each other at a crossing are called *vertical angles*. Each is what remains when we take the very same neighboring angle away from $180 degree$. That proves they are equal at every crossing. The name still works if you rotate the paper.

#practice[
+ Two adjacent angles fill a straight angle. One is $37 degree$. Find the other and name its type.
+ A student reads $142 degree$ for an acute angle on a two-scale protractor. What reading should the student check?
+ At a crossing, a pair of vertical angles have measures $(3 x + 8) degree$ and $(5 x - 20) degree$. Find all four angle measures.
+ Draw three distinct lines through one point. Going around, the first two successive angles are $42 degree$ and $56 degree$. Find the remaining four in order. Explain why the third is fixed.
][
+ The other part of the half-turn is $180 degree - 37 degree = 143 degree$. It is obtuse.
+ Starting from the other end gives $180 degree - 142 degree = 38 degree$. This fits the estimate. Check that the center and zero line are aligned.
+ Opposite angles agree, so $3 x + 8 = 5 x - 20$. Then $28 = 2 x$, giving $x = 14$. Both vertical angles are $50 degree$. Their neighbors each measure $180 degree - 50 degree = 130 degree$.
+ After three successive angles you reach the ray opposite the starting ray. Each line contributes one ray in that half-turn. The third angle is $180 degree - 42 degree - 56 degree = 82 degree$. Vertical angles repeat the sequence, giving $42 degree$, $56 degree$, $82 degree$.
]

= What a paper fold preserves

Make a sharp fold in a sheet of paper. Open it, draw a triangle on one side, then fold again. Hold the paper up to a light and trace the triangle on the other half. What would happen if you folded along a different line?

#plate[
  #image("../art/euclidean-geometry-reflection.svg", width: 94%, alt: "Matching vertices are on opposite sides of a vertical crease. Each joining segment meets the crease halfway at a right angle.")
][Read $C'$ as “C prime.” It is the point that lands on $C$ when the sheet closes.]

A flip across a line is a *reflection*. Points on the line stay fixed. For any other point, draw the perpendicular to the line through that point. Go the same distance on the other side to find its image. Folding twice across that line brings every point home.

Slides, turns, and reflections are *rigid motions*. We take as a basic fact that they preserve lengths and angle sizes. A rigid motion can move an entire figure. If one figure fits exactly on another after one or more such moves, we call the figures *congruent*. A flip can reverse the order of the corners as you go clockwise.

== Two houses and a shared gate

Mark two points $A$ and $B$. Fold the paper so that $A$ lands exactly on $B$. Unfold it and mark a point $P$ anywhere on the crease. Would someone walking straight to $P$ from $A$ walk farther than someone coming from $B$?

#plate[
  #image("../art/euclidean-geometry-fold.svg", width: 86%, alt: "A vertical line through midpoint M of AB contains P above and Q below the segment. PA and PB are marked equal.")
][Move the proposed gate from $P$ to $Q$. Each spot on the crease gives a new tie.]

The crease cuts $A B$ in half at right angles, so it is called the *perpendicular bisector* of $A B$. On folding, $A$ lands on $B$ and $P$ stays still. Thus segment $P A$ lands on $P B$, and $P A = P B$.

#worked[Could an equally fair gate be off the crease?][
  Suppose a gate $G$ is on the same side as $A$. The straight walk from $G$ to $B$ crosses the crease at some point $T$. We already know $T A = T B$. So
  $ G B = G T + T B = G T + T A. $
  The last walk goes from $G$ to $A$ by way of $T$. It is longer than walking straight to $A$ because $T$ is outside segment $G A$. Thus $G B > G A$. On the other side the roles reverse.
]

#plate[
  #image("../art/euclidean-geometry-detour.svg", width: 83%, alt: "G and A are on the same side of the crease. Line GB meets it at T. The detour from G through T to A is longer than GA.")
][Compare the direct path $G A$ with the two pieces $G T$ and $T A$.]

#block(breakable: false)[
  We used a simple fact about distance. Between two points the straight segment is shortest. A route via a third point is just as short exactly when that point lies on the segment. This is the *triangle inequality*, including its equality case.
]

#idea[An exact description][
  A point is equally far from two distinct points if and only if it lies on their perpendicular bisector. We checked both directions. Every point on the line works, and every point off it fails.
]

== Find the mirror

A classmate draws a mark and its image, then rubs out the mirror line. To recover it, connect the marks and fold them onto one another. Is there a second possible mirror? If the two marks differ, every possible mirror would have to be the perpendicular bisector of that same segment. There is just one.

Now let the two marks coincide. Every line through that point fixes it, so you need a second pair of marks to narrow the choice.

#practice[
+ A mark is 3.5 cm from a fold. How far is it from its reflected image? Where is their midpoint?
+ You reflect a triangle with sides 4, 5, and 7 cm, then slide it 6 cm. What is the new perimeter?
+ A point is 5 cm from $A$ and 7 cm from $B$. Which side of their perpendicular bisector contains it? Give a reason.
+ A circle passes through $A$ and $B$. Where must its center lie? Explain how to draw two different circles through those points.
][
+ The perpendicular joining the marks has two equal parts of 3.5 cm. The marks are 7 cm apart and their midpoint lies on the fold.
+ Both motions preserve every side length. The perimeter remains $4 + 5 + 7 = 16$ cm.
+ The point is closer to $A$. On the bisector the distances would tie. On the $B$ side the route argument gives a shorter distance to $B$. This leaves the $A$ side.
+ The two distances from the center are radii of the same circle, so the center is on the perpendicular bisector. Choose two different points there. From each, open the compass to $A$ and draw a circle. Each radius also reaches $B$.
]

= Constructions without a scale

Suppose your ruler has lost all its markings. You can still draw a line through two given points. With a compass you can copy a distance and draw a circle, or just part of one, called an *arc*. Use these two tools to do the work of the paper fold.

== Halve a segment

Draw $A B$. Open the compass wider than half the segment. If you want a sure choice, use the whole length $A B$. With center $A$, draw arcs above and below the segment. Keep the opening fixed, move the point of the compass to $B$, and cut both arcs.

#plate[
  #image("../art/euclidean-geometry-bisector.svg", width: 100%, alt: "In the first drawing arcs of the same radius meet at U and V. In the second drawing the line UV cuts AB at M.")
][Leave the arcs on your paper. They show how the points were located.]

Draw the line through the crossings $U$ and $V$. It cuts $A B$ at $M$. Why trust this result more than a guess at the middle?

#worked[Certify the construction][
  The compass gave $U A = U B$, so $U$ belongs to the perpendicular bisector. The same reasoning puts $V$ there. Two distinct points fix one straight line. Thus line $U V$ is the perpendicular bisector and $M$ is the midpoint.
]

Exactly half the length would give just one meeting point. A smaller opening gives none. If the two openings differ, each crossing is closer to the center of the smaller circle.

== Halve an angle

Draw an angle between $0 degree$ and $180 degree$ with vertex $O$. With center $O$, draw an arc cutting its rays at $A$ and $B$. With equal openings at $A$ and $B$, make two arcs meet at a point $P$ inside the angle, away from $O$. For a reliable opening here, use $O A$ and look for the second intersection.

#plate[
  #image("../art/euclidean-geometry-angle-fold.svg", width: 100%, alt: "An arc centered at O marks A and B on the two rays. Two further arcs centered at A and B meet at P inside the angle.")
][First make $O A = O B$. Then make $P A = P B$. Draw the ray from $O$ through $P$.]

Both $O$ and $P$ are equally far from $A$ and $B$. The line through them is the same mirror line we found for a segment. Reflecting in it fixes $O$, swaps $A$ with $B$, and sends the first ray onto the second. The two parts of the angle must agree. The ray through $P$ is the *angle bisector*.

== Put the construction to work

To make a perpendicular to a line at a point $H$ on it, put the compass tip at $H$. Mark where a circle cuts the line on either side. Those marks form a segment with midpoint $H$. Construct its perpendicular bisector. A protractor can check your work afterward.

#plate[
  #image("../art/euclidean-geometry-perpendicular.svg", width: 96%, alt: "A compass centered at H cuts a line at J and K. A second pair of arcs gives a line through H at right angles.")
][A circle about $H$ makes equal steps along the line. Use a fresh compass opening for the crossing arcs.]

#worked[Design a four-way join][
  Two straight strips cross at right angles. You want a line that splits each of two opposite right angles into equal parts. Construct the bisector of one right angle, then extend it straight through the crossing. Each new $45 degree$ angle has a vertical partner on the other side, so the same line splits both.

  To split all four right angles, repeat in a neighboring corner. The two bisector lines meet at $45 degree + 45 degree = 90 degree$. This gives you a way to check the drawing.
]

#practice[
+ For a 10 cm segment, which openings of 4, 5, 6, and 10 cm give two arc crossings when used at both ends?
+ Construct a right angle, then bisect it twice, halving one piece each time. What is the smallest angle you made?
+ Given a point $S$ off a line, use a circle centered at $S$ to help draw the perpendicular from $S$ to that line. Explain why it passes through $S$.
+ A friend uses one radius at $A$ and a different radius at $B$ to get two crossings, $U$ and $V$. Will line $U V$ still be perpendicular to $A B$? Will it still go through the midpoint? Justify both answers.
][
+ The openings must exceed $10/2 = 5$ cm. Both 6 and 10 cm work. The 5 cm circles just touch and the 4 cm circles miss each other.
+ Use a perpendicular and the original line for $90 degree$. The first bisection gives $45 degree$. Half of that is $22.5 degree$.
+ Open the compass wide enough to cut the line twice, at $J$ and $K$. Construct the perpendicular bisector of $J K$. Because $S J = S K$ are radii, $S$ is on it.
+ Yes to the first, no to the second. We have $A U = A V$ and $B U = B V$. Thus $A B$ is the perpendicular bisector of $U V$. But $U A$ and $U B$ differ, so $U$ is off the perpendicular bisector of $A B$. The perpendicular through $U$ must miss the midpoint of $A B$.
]

= Following a line across two others

Two straight lines in our plane are *parallel* if they are distinct and never meet, however far we extend them. The edges of a long strip of paper give a useful model. Looking at the part on your desk, how could you tell whether the edges would stay apart forever?

#idea[The Euclidean parallel rule][
  Given a line and a point off it, exactly one line through the point is parallel to the given line. We take this as a starting assumption, called a *postulate*. We will use the word “one” to turn a local angle check into a conclusion about entire lines.
]

== A half-turn experiment

Draw two parallel lines $ell$ and $m$. Cut both with a third line, called a *transversal*. Trace the picture on thin paper. Put your pencil point at the midpoint $M$ of the segment between the crossings and rotate the tracing by half a turn.

#plate[
  #image("../art/euclidean-geometry-parallels.svg", width: 87%, alt: "The transversal meets the upper line at P and the lower at Q. Angles x and y are inside on opposite sides. Angle z is vertical to x.")
][The matching arrows mark parallel lines. A half-turn about $M$ swaps $P$ and $Q$. Follow the angle $x$.]

The turn sends line $ell$ to a line through $Q$. Why must it land exactly on $m$? First see why the turned line is parallel to the original.

#worked[Why the lines cannot cross][
  Turning twice brings everything back. If a point $X$ were on both lines, its half-turned partner $X'$ would also be on both lines, since the turn swaps the lines. Both $X$ and $X'$ would lie on $ell$. So would their midpoint $M$, which is off $ell$. A point that stays still would itself have to be $M$, also impossible.

  We have found a parallel through $Q$. By the parallel rule it is $m$.
]

The turn puts $x$ onto $y$, so $x = y$. These are *alternate interior angles*. They lie between the parallels on opposite sides of the transversal. Also $z = x$ by vertical angles, so $z = y$. Such angles in the same position at the two crossings are called *corresponding angles*. Finally $w + y = 180 degree$ and $x = y$, so the two interior angles on the same side, $w$ and $x$, add to $180 degree$.

== Use the test in reverse

Suppose all you know about two lines is that the marked alternate interior angles agree. Draw the true parallel through $Q$ to the top line. Its angle with the transversal must equal $x$. On the specified side of the transversal there is only one ray from $Q$ making that angle. It is the ray you already drew. Your second line is the parallel.

#worked[Check a drawing][
  A strip is cut by a slanted line. You measure the two interior angles on the same side as $112 degree$ and $71 degree$. If the measurements were exact, their sum of $183 degree$ would rule out parallel edges. On a real sheet, check the readings before you trim the strip.
]

== Draw a parallel through a point

Given line $ell$ and point $P$ off it, swing a circle centered at $P$ wide enough to cut the line at $J$ and $K$. Construct the perpendicular bisector of $J K$. It passes through $P$ because $P J = P K$. Let its foot on $ell$ be $H$.

#plate[
  #image("../art/euclidean-geometry-twice.svg", width: 88%, alt: "The lower line contains J, H and K. Vertical segment PH is perpendicular to the lower line at H and to the new line at P.")
][The two right-angle marks supply a test you can use without measuring the gap between the lines.]

Now construct the perpendicular to $P H$ at $P$. Its two alternate interior angles with the first line across transversal $P H$ are both right angles. The reverse test proves the new line $m$ is parallel to $ell$.

#practice[
+ In a diagram like the half-turn picture, suppose $x = 61 degree$. Find $y,z,w$ with a reason for each.
+ A transversal cuts two parallel lines. Same-side interior angles measure $(3 t + 10) degree$ and $(5 t - 6) degree$. Find both.
+ A student sees equal corresponding angles on two lines cut by a transversal. Use vertical angles to prove the lines are parallel.
+ Two different lines through different points are both parallel to a third line. Could the first two meet? Use the word “one” in the parallel rule.
+ You see equal angles at a crossing of two lines. Is that enough to conclude the lines are perpendicular? What extra detail would settle it?
][
+ A half-turn gives $y = x = 61 degree$. Vertical angles give $z = x = 61 degree$. Next to $y$ on the straight line is $w = 180 degree - 61 degree = 119 degree$.
+ Their sum is $180 degree$, so $8 t + 4 = 180$ and $t = 22$. The angles are $3 dot 22 + 10 = 76$ degrees and $5 dot 22 - 6 = 104$ degrees. They add to 180.
+ Of the corresponding pair, one is outside the two lines. Replace it by its equal vertical angle. The new pair are alternate interior angles, so the reverse test proves parallelism.
+ Suppose they meet at $X$. It must be off the third line because each is parallel to it. Then there are two different parallels through $X$ to the third line. This contradicts the rule that there is exactly one.
+ Vertical angles match at every crossing, even one with angles $40 degree$ and $140 degree$. If two *adjacent* angles at the crossing agree, they divide $180 degree$ equally. Each is $90 degree$, so the lines are perpendicular.
]

= How much angle fits inside?

Cut a triangle from scrap paper. Tear off its three corners. Place their tips at a single point, the edges of neighboring corners touching without overlap. The three corners seem to make a straight angle. Does this still work for a very thin triangle?

== Bring the angles to one place

Instead of tearing the paper, draw a line through the top vertex $C$ parallel to the opposite side $A B$. Each slanting side of the triangle is now a transversal.

#plate[
  #image("../art/euclidean-geometry-triangle-sum.svg", width: 96%, alt: "A line through C parallel to AB creates alternate interior angles a and b on either side of the triangle's angle c. Side AB extends past B.")
][Read the three neighboring angles below the upper line from left to right.]

The angle at $A$ reappears at $C$ to the left of $c$, by alternate interior angles. The same happens to the angle at $B$ on the right. Together the three fill the half-turn below the new line. For every triangle,
$ a + b + c = 180 degree. $

This argument also works if we slide $C$ so far to the left that it sits beyond $A$. The two parallel lines still give us those same pairs of angles.

#worked[Read an outside angle][
  Extend $A B$ past $B$. The new *exterior angle* $e$ and the inside angle $b$ add to $180 degree$. But $a + c$ and $b$ also add to $180 degree$. Subtract $b$ from both totals and get $e = a + c$.

  For $a = 49 degree$ and $c = 76 degree$, the exterior angle is $125 degree$. The inside angle $b$ is $55 degree$. All three inside angles add to $180 degree$ as required.
]

== More corners

A *polygon* is a closed chain of straight segments. We use polygons whose edges meet only at shared endpoints, with no straight angles at the corners. A polygon is *convex* if every segment joining two points of the region stays inside it or on its boundary. A *diagonal* joins two vertices that are not neighbors.

#plate[
  #image("../art/euclidean-geometry-polygon.svg", width: 93%, alt: "A hexagon split from one corner into four triangles. In a second hexagon the extensions of its edges show a turn at each vertex.")
][At left, count triangles. At right, imagine walking clockwise and turning through each marked angle.]

From one vertex of a convex hexagon draw all possible diagonals. Three diagonals cut it into four triangles. Their corners together use every bit of the six interior angles exactly once. The sum is $4 dot 180 degree = 720 degree$.

For a convex polygon with $n$ sides, skip the starting vertex and its two neighbors. That leaves $n - 3$ diagonals. The first piece you start with is the whole polygon. Each cut makes one extra piece. You finish with $n - 2$ triangles. So the interior angle sum is $(n - 2) dot 180 degree$.

#block(breakable: false)[
Each exterior turn and its interior angle add to $180 degree$. Subtract the interior angles from $n$ half-turns to find the total turn.
$ n dot 180 degree - (n - 2) dot 180 degree = 360 degree. $
]

== A check by walking

You have made one full turn. In a *regular* polygon all sides agree and all interior angles agree. For a regular octagon the eight turns are equal, so each is $(360 degree) / 8 = 45 degree$. Each interior angle measures $135 degree$. A general octagon can share the same total among eight very different angles.

#plate[
  #image("../art/euclidean-geometry-tiling.svg", width: 90%, alt: "Three regular hexagons fill a full turn. Three regular pentagons leave a 36-degree gap.")
][Match whole edges. Look at the space around the marked vertex.]

#worked[Will three tiles fit?][
  Each corner of a regular hexagon measures $180 degree - (360 degree) / 6 = 120 degree$. Three fit around the point exactly. For regular pentagons each corner is $108 degree$, so three fill $324 degree$. A fourth pentagon would overlap the others. Changing the side length never changes that $36 degree$ gap.
]

#practice[
+ A triangle has angles of $34 degree$ and $91 degree$. Find the third. Could a triangle have two right angles?
+ An exterior angle of a triangle is $143 degree$. One of the two nonadjacent interior angles is $82 degree$. Find the other two interior angles.
+ Draw all the diagonals from one corner of a convex nine-sided polygon. How many triangles result? Find the interior angle sum.
+ A regular polygon has interior angles of $156 degree$. How many sides does it have?
+ A walker claims a convex polygon has exactly five exterior turns of $70 degree$ and one of $20 degree$. Test the claim and repair it by changing only the last turn.
][
+ The missing angle is $180 degree - 34 degree - 91 degree = 55 degree$. Two right angles already total $180 degree$, leaving no positive third angle.
+ The other nonadjacent angle is $143 degree - 82 degree = 61 degree$. The adjacent angle is $180 degree - 143 degree = 37 degree$. Check that $82 + 61 + 37 = 180$.
+ There are $9 - 3 = 6$ diagonals from one vertex and $9 - 2 = 7$ triangles. The interior sum is $7 dot 180 degree = 1260 degree$.
+ Each turn is $180 degree - 156 degree = 24 degree$. There must be $360/24 = 15$ such turns, one for each of 15 sides.
+ The turns total $5 dot 70 degree + 20 degree = 370 degree$, 10 degrees too many. A final turn of $10 degree$ makes the total $360 degree$.
]

= When do triangles match?

A partner draws a triangle behind a screen. Which three measurements would let you make an exact copy? Try all three angles. A tiny triangle and its enlarged photograph have the same angles. You still need a length.

== A hinge and two arms

Start with two side lengths and the angle *between* those sides. Picture a pair of sticks bolted together. The lengths fix the arms and the included angle locks the hinge. Join the free ends to close the triangle.

#plate[
  #image("../art/euclidean-geometry-congruent.svg", width: 96%, alt: "Segment AB matches DE. AC matches DF. The equal included angles are at A and D. The two triangles face opposite ways.")
][At which vertex do the one-tick and two-tick sides meet? This tells you which corners must match.]

#worked[Why side–angle–side works][
  Slide the second triangle so $D$ lands on $A$. Turn it so the ray through $E$ points along the ray through $B$. Equal lengths put $E$ on $B$. Flip across that line if needed so the remaining vertices lie on the same side.

  Now $D F$ points along $A C$ because the included angles agree. The lengths agree too, so $F$ lands on $C$. All three vertices match. This proves the *SAS* test for congruence.
]

Write $triangle A B C ≅ triangle D E F$. The order lists partners. Since $B$ matches $E$ and $C$ matches $F$, we know $B C = E F$ without measuring.

== Two more ways to lock a triangle

*Angle–side–angle (ASA).* Lay down a segment of the given length. At its ends draw rays on the same side with the two specified angles. In a triangle the rays meet, and two distinct lines can meet only once. The meeting point fixes the last vertex. If given two angles and a different side, find the third angle first. Then you have the angles at both ends of the known side.

*Side–side–side (SSS).* Lay down one side, $A B$. Use the other lengths as compass openings at $A$ and $B$. A third vertex must be on both circles. If two different points $C$ and $D$ both work, then $A C = A D$ and $B C = B D$. Thus $A$ and $B$ are on the perpendicular bisector of $C D$. The two answers are mirror images in $A B$. Either gives a congruent triangle.

== When the hinge is in the wrong place

Suppose you know the base $A B$, the angle at $A$, and the length from $B$ to the unknown corner. The angle is no longer between the given sides. Draw the ray from $A$ and the circle about $B$.

#plate[
  #image("../art/euclidean-geometry-ambiguous.svg", width: 95%, alt: "A ray from A at thirty degrees to the base cuts an arc centered at B first at P and then at Q. The segments BP and BQ are equal.")
][The ray enters the circle at $P$ and leaves it at $Q$. The two choices give different third side lengths.]

Both $A B P$ and $A B Q$ fit the instructions. Their perimeters differ because $A P < A Q$ while the other two lengths match. So side–side–angle, or SSA, can leave two different answers.

== A proof hidden in one triangle

A triangle with at least two equal sides is *isosceles*. If $A B = A C$, the side $B C$ is called its base. Could the angles at $B$ and $C$ be different?

#plate[
  #image("../art/euclidean-geometry-isosceles.svg", width: 92%, alt: "Triangle ABC with equal sides AB and AC. A second view shows the segment from A to the midpoint M of BC.")
][Make a second triangle to compare by drawing one segment.]

#worked[Compare the two halves][
  Mark the midpoint $M$ of $B C$. In triangles $A B M$ and $A C M$, $A B = A C$ by assumption and $B M = C M$ by the midpoint. Both use $A M$. By SSS the triangles are congruent. The angles at $B$ and $C$ are partners, so they agree.

  At $M$ the matching angles are adjacent and fill a straight angle. Each is $90 degree$. The angles at $A$ match as well. One segment therefore bisects the base, meets it at right angles, and bisects the top angle.
]

#practice[
+ In the first picture, $A B = 8$, $D F = 6$, and $B C = 7$. Find the perimeter of $D E F$.
+ Two teams use angles of $50 degree$ and $65 degree$. One draws a 6 cm side between them. How can the other guarantee a match?
+ Construct two noncongruent triangles with angles $40 degree$, $60 degree$, $80 degree$.
+ In an isosceles triangle the equal sides meet at $38 degree$. Find each base angle.
+ Ray $P Q$ lies inside $angle R P S$. If $P R = P S$ and $Q R = Q S$, prove that $P Q$ bisects the angle.
][
+ Correspondence gives $D E = A B = 8$ and $E F = B C = 7$. With $D F = 6$, the perimeter is $8 + 7 + 6 = 21$.
+ Give the second team the same 6 cm length between the specified angles. The two angles and their included side fix a congruent triangle by ASA, even if the drawing is flipped.
+ Draw the $40 degree$ and $60 degree$ rays at the ends of a 3 cm base, then repeat on a 6 cm base. Both third angles are $80 degree$ by the angle sum. The sides opposite those angles differ, ruling out congruence. Another test is to double every length on a photocopy. The angles stay the same while the perimeter doubles.
+ The base angles agree, and their total is $180 degree - 38 degree = 142 degree$. Each is $71 degree$.
+ Match triangles $P Q R$ and $P Q S$. They share $P Q$ and the other two side pairs agree by assumption. By SSS, $angle R P Q = angle S P Q$. The internal ray through $Q$ therefore halves the angle at $P$.
]

= Four sides and a moving center

Cut two paper strips of different lengths. Mark the midpoint of each. Put a pin through both marks, turn the strips to form a cross, and join the four ends in order around the outside. What kind of quadrilateral appears as you vary the crossing angle?

== A test using the diagonals

A *quadrilateral* has four sides. In a *parallelogram* both pairs of opposite sides are parallel. In this lesson use convex quadrilaterals and name the vertices in order around the boundary.

#plate[
  #image("../art/euclidean-geometry-diagonals.svg", width: 92%, alt: "The diagonals AC and BD intersect at M. Both halves of AC carry a single tick and both halves of BD carry double ticks.")
][The ticks tell us $A M = M C$ and $B M = M D$. The two full diagonals may have different lengths.]

#worked[From the pin to parallel sides][
  Make a half-turn about $M$. Since $M$ is each strip’s midpoint, $A$ and $C$ exchange places, as do $B$ and $D$. Therefore side $A B$ lands on $C D$. A half-turn sends a line missing its center to a parallel line, so $A B$ is parallel to $C D$. The same turn sends $B C$ to $D A$. That makes a parallelogram.
]

The turn gives two more facts. Each pair of opposite sides has equal length, and each pair of opposite angles agrees. Neighboring angles add to $180 degree$ because one side cuts two parallel lines.

== Does every parallelogram pass the pin test?

Start again, this time knowing only that opposite sides are parallel. Draw diagonal $A C$. By alternate interior angles, $angle B A C = angle D C A$ and $angle B C A = angle D A C$. The two triangles share the side $A C$ between these angles. So triangles $A B C$ and $C D A$ are congruent by ASA. In particular $A B = C D$.

Let the diagonals cross at $M$. Now compare the smaller triangles $A B M$ and $C D M$. At $A$ and $C$ we have the first angle match above. The angles at $B$ and $D$ agree by alternate interior angles across $B D$. The included sides $A B$ and $C D$ agree. By ASA, $A M = C M$ and $B M = D M$.

#idea[The pin test works both ways][
  A convex quadrilateral is a parallelogram exactly when its diagonals bisect each other. To bisect each other, both must pass through the midpoint of the other.
]

== Which family does it belong to?

A *rectangle* has four right angles. A *rhombus* has four equal sides. A *square* has both properties. Rectangles have parallel opposite sides by the angle test. In a rhombus, opposite vertices are each equally far from the other two. Each diagonal is therefore the perpendicular bisector of the other. The pin test puts both families inside the parallelograms.

#plate[
  #image("../art/euclidean-geometry-families.svg", width: 98%, alt: "A rectangle has right angles, a rhombus has equal sides, and a square carries both kinds of mark.")
][A square belongs to all three families. Turn the paper and its memberships stay the same.]

#worked[What if the strips have equal lengths?][
  In the parallelogram, compare triangles $A B C$ and $B A D$. They share $A B$, have $B C = A D$, and now $A C = B D$. By SSS, the neighboring angles at $B$ and $A$ are equal. They also sum to $180 degree$, so both are right angles. The opposite angles match them. The shape is a rectangle.
]

If instead the strips cross at right angles while still sharing a midpoint, each strip is the perpendicular bisector of the other. For example, $A$ and $C$ each lie equally far from $B$ and $D$. Together with the opposite side matches this makes all four sides equal. We have a rhombus.

== Break a tempting rule

“Equal diagonals force a rectangle.” Try sliding the pin away from the midpoint. Each of the following figures keeps one useful feature of the strips and loses another.

#plate[
  #image("../art/euclidean-geometry-counterexamples.svg", width: 97%, alt: "A trapezoid with equal diagonals and a kite with perpendicular diagonals. Neither crossing is the midpoint of both diagonals.")
][At left the diagonals have equal lengths. At right they cross at right angles. Which requirement of the pin test fails?]

At left the top and bottom edges have different lengths, so the shape cannot be a rectangle. Its left and right halves are mirror images, and the reflection exchanges the diagonals. This is a *counterexample*. One drawing with a verified property can settle a claim about every quadrilateral by showing where it fails.

#block(breakable: false)[
== Recover a lost corner

You find three pegs $A,B,C$ left from a parallelogram. If you know that $A$ and $B$ were opposite corners, find their midpoint. Turn $C$ halfway around this point to get $D_1$. The diagonals now have the same midpoint. The pin test guarantees your answer.
]

#plate[
  #image("../art/euclidean-geometry-three-corners.svg", width: 92%, alt: "A central triangle has three possible fourth corners, each obtained by a half-turn about one of its side midpoints.")
][Pick which side of the central triangle was a diagonal. The dashed line completes the other diagonal.]

If the pegs carry no record of the order, the diagonal could also have been $B C$ or $A C$. These give $D_2$ and $D_3$. In any choice of three vertices from a parallelogram, exactly two were opposite each other. So this list covers every possibility.

#practice[
+ A parallelogram has one angle of $68 degree$. List its angles in order, starting there.
+ In a parallelogram $A M = 2 x + 3$, $M C = 13$, and $B D = 16$, with $M$ the crossing of the diagonals. Find $x$ and $M D$.
+ The strips have lengths 12 cm and 18 cm. They cross at their midpoints at right angles. Name the most specific family above. Could you make a square by changing only their angle?
+ Explain how the kite on the right in “Break a tempting rule” refutes “perpendicular diagonals force a rhombus.”
+ The pin is at both midpoints. Give two further instructions that guarantee a square, and justify your choices.
][
+ Neighbors sum to $180 degree$, so the next angle is $112 degree$. Opposite angles match. In order the measures are $68 degree$, $112 degree$, $68 degree$, and $112 degree$.
+ The diagonals bisect each other, so $2 x + 3 = 13$ and $x = 5$. Also $M D = 16/2 = 8$.
+ The pin gives a parallelogram and the right angle makes it a rhombus. A square has equal diagonals because triangles $A B C$ and $B A D$ match by SAS using the right angles and equal sides. Changing the angle leaves the strip lengths unequal.
+ In the drawing, $B D$ crosses $A C$ closer to $A$ than to $C$. Thus $B D$ misses the midpoint of $A C$. In a rhombus each diagonal must bisect the other. The right angle alone leaves that condition open.
+ Use equal strips and cross them at right angles. Equal diagonals in the parallelogram give a rectangle, while the perpendicular crossing makes it a rhombus. The four right angles and four equal sides make a square.
]

= Area without counting every square

A rectangular mat measures 7 cm by 4 cm. One row takes seven unit squares and there are four rows, so its area is $28 "cm"^2$. To see why multiplication works with fractions too, draw a 3.5 cm by 2 cm rectangle on a half-centimeter grid. It covers $7 dot 4 = 28$ little squares. Four little squares make one square centimeter. The area is $28/4 = 7 "cm"^2$, just as $3.5 dot 2$ predicts.

== Keep the height, move the top

Push the top of a rectangle sideways while keeping it at the same height. You have a parallelogram. Does the area shrink as the sides lean? Let the base be $b$, the *height* be $h$, and the sideways shift be $x$. Height means the perpendicular gap between the lines containing the base and the opposite edge.

#plate[
  #image("../art/euclidean-geometry-area.svg", width: 95%, alt: "A strongly slanted parallelogram inside a rectangle of height h and width b plus x. Two right triangles with legs x and h lie outside it.")
][Even when $x$ exceeds $b$, the two corner pieces are halves of an $x$ by $h$ rectangle.]

The large rectangle has area $(b + x) h$. The two corner pieces are congruent right triangles. Put their sloping sides together to form a rectangle with area $x h$. Remove them from the big rectangle and the area left is
$ (b + x) h - x h = b h. $

A shift to the left simply flips the picture. The area stays the same at every slant if the base and height stay fixed. The sloping edge may grow much longer. That edge is a poor substitute for the height.

== Half a parallelogram

Choose any side of a triangle for the base. A half-turn about the midpoint of one of the other sides makes a second copy. Together the triangles form a parallelogram, because the turn pairs its opposite sides. The two copies have equal areas, so
$ "area of triangle" = (b h)/2. $

#plate[
  #image("../art/euclidean-geometry-triangle-area.svg", width: 97%, alt: "At left a triangle and its rotated copy fill a parallelogram. At right the perpendicular height drops outside the triangle.")
][Follow the dotted perpendicular all the way to the line of the base. You can extend the base to reach it.]

#worked[An awkward height][
  A triangular banner has an 80 cm base. The top corner is 60 cm above the base line and hangs 20 cm beyond its right endpoint. Its area is $(80 dot 60) / 2 = 2400 "cm"^2$.

  Check by subtraction. Extend the base by 20 cm. The large right triangle has area $(100 dot 60) / 2 = 3000 "cm"^2$. The extra triangle has area $(20 dot 60) / 2 = 600 "cm"^2$. The difference is $2400 "cm"^2$.
]

If you choose a different base, you need the height measured perpendicular to *that* base. The area stays the same because it counts the same region.

== One more half-turn

A *trapezoid* is a quadrilateral with at least one pair of parallel sides. Call two parallel sides its bases, with lengths $a$ and $b$. Rotate a copy through a half-turn around the midpoint of a connecting side.

#plate[
  #image("../art/euclidean-geometry-trapezoid.svg", width: 90%, alt: "Two trapezoids joined at the side whose midpoint is marked form a single parallelogram. Each long edge consists of lengths a and b.")
][After the turn, a short base continues a long one. The gap between the two base lines is still $h$.]

The joined figure has area $(a + b) h$. Halving gives the area of the trapezoid as $((a + b) h) / 2$. You can read that as the average of the two base lengths times the height.

#worked[Check by splitting instead][
  A trapezoidal plot has parallel sides of 9 m and 15 m, with a gap of 6 m. Draw a diagonal. It forms two triangles, each of height 6 m because the opposite vertex lies on the other parallel. Their areas add to
  $ (9 dot 6)/2 + (15 dot 6)/2 = 27 + 45 = 72 "m"^2. $
  The average base is 12 m. Multiplying by 6 m gives the same answer.
]

#practice[
+ A parallelogram has base 13 cm, sloping side 10 cm, and height 8 cm to that base. Find its area and its perimeter.
+ A triangle has area $54 "m"^2$ and a 12 m base. How far is the opposite corner from the line through that base?
+ Two triangles have the same base and their third vertices lie on a line parallel to it. Explain why their areas agree, even if one height falls outside its triangle.
+ A trapezoid of height 7 cm and area $84 "cm"^2$ has one base of 9 cm. Find the other.
+ A sign is a rectangle 1.2 m wide and 50 cm high with a triangular corner cut away. The cut removes a right triangle with legs 20 cm and 30 cm. What area remains in square meters?
][
+ Area uses the perpendicular height, so $13 dot 8 = 104 "cm"^2$. Perimeter uses the edges. Opposite edges agree, giving $2(13 + 10) = 46$ cm.
+ Write $(12 h) / 2 = 54$, so $6 h = 54$ and $h = 9$ m. This is a perpendicular distance.
+ Drop perpendiculars to the base line. If the vertices differ, the two perpendiculars and the two parallels bound a rectangle, so the heights agree. With the same base and height, both areas equal $(b h) / 2$.
+ Let the other base be $b$. From $((9 + b) dot 7) / 2 = 84$, multiply by 2 and divide by 7. The sum of the bases is 24 cm. The missing base is $24 - 9 = 15$ cm.
+ Use meters throughout. The rectangle gives $1.2 dot 0.5 = 0.60 "m"^2$. The cut removes $(0.2 dot 0.3) / 2 = 0.03 "m"^2$. The remaining area is $0.60 - 0.03 = 0.57 "m"^2$.
]

= Meeting two conditions at once

A school is choosing a meeting spot on a straight road. Two entrances $A$ and $B$ should be equally far from it as measured in a straight line. How could you locate the spot without testing every point on the road?

#plate[
  #image("../art/euclidean-geometry-road.svg", width: 91%, alt: "Entrances A and B are equally far from midpoint M. The perpendicular through M cuts a horizontal road at S.")
][The road tells you one set of allowed points. Equal distances tell you a second set. Look where they meet.]

A *locus* is the set of all points that satisfy a condition. The locus of points equally far from $A$ and $B$ is their perpendicular bisector. A point satisfying two conditions belongs to both sets, so we look for their *intersection*.

#worked[One, none, or a whole road][
  Draw the perpendicular bisector of $A B$. In the picture the road crosses it just once, at $S$. If a different road ran parallel to the bisector, there would be no solution. If the road lay along the bisector, every road point would work.

  A real road has ends. Even if the two lines cross, check that the crossing belongs to the usable stretch of road.
]

== Put a number on the distance

A circle with center $A$ and radius $r$ is the locus of points at distance exactly $r$ from $A$. Points closer than $r$ lie inside. To be 5 cm from each of two marks on a plan, you must lie on both circles of radius 5 cm. How many ways can this happen?

#plate[
  #image("../art/euclidean-geometry-intersection.svg", width: 100%, alt: "Two circular arcs of equal radius cross twice, then touch at the midpoint, then miss each other as the radius decreases.")
][Keep $A$ and $B$ fixed. Close the compass a little each time. The dashed line is the perpendicular bisector.]

Let $A B$ measure 8 cm. The midpoint $M$ is 4 cm from each end. With a 5 cm opening the arcs cross once above and once below the segment. With a 4 cm opening they just reach one another at $M$. With a 3 cm opening the total reach is only 6 cm. The circles leave a gap.

Could the arcs cross a third time? Any two crossings are equally far from $A$ and equally far from $B$. So line $A B$ is the perpendicular bisector of the segment between those crossings. Once we know one crossing, the other must be its reflection in $A B$. This leaves no room for a third.

== A circle through three marks

Place three marks $A,B,C$ that are not on one line. You want to pass a single circle through them. Before opening the compass to draw it, find its center. Call the unknown center $O$. It must satisfy
$ O A = O B quad "and" quad O B = O C. $

Construct the perpendicular bisectors of $A B$ and $B C$. They meet because the original sides meet at an angle. To see why, suppose the bisectors were parallel. Lines perpendicular to these parallels would have the same direction. Then $A B$ and $B C$, both passing through $B$, would have to be the same line.

#plate[
  #image("../art/euclidean-geometry-circumcenter.svg", width: 91%, alt: "Perpendicular bisectors of AB and BC cross at O. Three segments from O reach A, B and C on the same circle.")
][Set the compass point at the intersection $O$ and open it to $A$. Predict what happens at $B$ and $C$.]

#worked[Prove the circle is the only one][
  The first bisector gives $O A = O B$. The second gives $O B = O C$. So $O A = O C$ as well. All three points are on the circle of radius $O A$ about $O$. Any possible center has to belong to both bisectors, and two crossing lines have only one common point.
]

The point $O$ is the triangle’s *circumcenter*. As a check, construct the third perpendicular bisector. It must go through $O$ because $O A = O C$. If it misses on paper, leave the first two lines in place and look for a compass opening that changed during a step.

#practice[
+ A point must lie 2 cm from $A$ and 3 cm from $B$. If $A B = 6$ cm, explain why no point works.
+ Repeat with $A B = 5$ cm. Where is the point? Prove uniqueness.
+ Two distinct marks are 12 cm apart. How many points are the same distance $r$ from both if $r$ is 5 cm, 6 cm, or 9 cm?
+ Place three points in a straight line. Explain using perpendicular bisectors why no circle passes through all three.
+ A student locates two points equally far from three different marks. Could both answers work? What should the student check?
][
+ The proposed point $P$ would give a path $A P + P B = 2 + 3 = 5$ cm, shorter than the straight distance of 6 cm. This violates the triangle inequality.
+ The two distances add to the full separation. Equality in the triangle inequality forces the point onto segment $A B$. There is one mark on that segment 2 cm from $A$, leaving 3 cm to $B$.
+ Half the separation is 6 cm. A 5 cm opening leaves a gap, so there are no points. A 6 cm opening gives the midpoint alone. With 9 cm the circles cross twice, one answer on each side of the line.
+ Label them $A,B,C$ in order. Segments $A B$ and $B C$ have different midpoints. Their perpendicular bisectors are distinct lines perpendicular to the same line, so they are parallel and share no potential center.
+ For three noncollinear marks the two perpendicular bisectors meet once. For collinear marks there is no solution. Check all three distances at each proposed point. The student might have intersected two circles, enforcing two distances while missing the third.
]

= A route with one stop

Two tents $A$ and $B$ are on the same side of a long straight riverbank. You need to walk from $A$ to $B$ and fill a bottle somewhere along the bank. Assume flat, open ground. Where should you stop to make the walk as short as possible?

Walking to the nearest water keeps the first part short. It could leave you with a long second part. How can we compare the *sum* of the lengths?

== Make the bent walk straight

Reflect $B$ across the bank to $B'$. For any stop $Q$ on the bank, folding the map gives $Q B = Q B'$. So you can replace the last part of the walk by the walk to the image without changing its length.

#plate[
  #image("../art/euclidean-geometry-reflection-route.svg", width: 98%, alt: "A and B lie above the bank. B prime is the reflection below it. The straight segment from A to B prime crosses the bank at S. Another stop Q gives a bent path.")
][Compare the routes through $Q$ and $S$. Follow each to the image $B'$ instead of the tent $B$.]

#worked[Find the best stop and prove it][
  Draw the segment $A B'$. Mark its crossing with the bank as $S$. For every possible $Q$ the triangle inequality gives
  $ A Q + Q B = A Q + Q B' ≥ A B'. $
  At $S$, $A S + S B = A S + S B' = A B'$. This route achieves the bound. The segment crosses the bank just once, so no other stop ties it.
]

== Try the construction on a grid

Draw a horizontal bank. Mark $U$ and $V$ ten squares apart on it. Place $A$ three squares above $U$ and $B$ two squares above $V$. Take each square to be 10 m across. Copy the reflection and crossing on your own grid.

#plate[
  #image("../art/euclidean-geometry-route-grid.svg", width: 97%, alt: "From A the straight line to B prime moves two grid squares right for each square down. It meets the bank after three such steps.")
][The small steps help locate points on the line. The actual walk follows the sloping segments.]

The reflected segment goes ten squares right and five down. You can make it from five copies of the same step, two right and one down, joining the ends of the steps with short diagonals. These diagonals point the same way because each is a slide of the previous one. They form a straight line. The third diagonal ends on the bank. So $U S = 6$ squares, or 60 m, and $S V = 40$ m.

#idea[Check the angles][
  The two sloping pieces of the shortest walk make equal acute angles with the bank in this drawing. One equality comes from vertical angles at the crossing of $A B'$ with the bank. Reflecting $S B'$ onto $S B$ gives the other. If your route meets the bank squarely, both angles are right angles.
]

If only the first 40 m of the bank from $U$ toward $V$ were accessible, this $S$ would be outside the permitted segment. The constructed length would still give a lower bound. No allowed walk would reach it.

== Two walls, two stops

On an indoor court choose points $A$ and $B$ between two long parallel walls. This time the route must go from $A$ to the first wall, then to the second, then to $B$. Sketch a candidate that keeps the middle leg short. Could shortening the whole route require a longer middle leg?

#plate[
  #image("../art/euclidean-geometry-two-walls.svg", width: 88%, alt: "A prime lies beyond the lower wall, B prime beyond the upper wall. The line joining the images crosses the two walls at P and Q in that order.")
][Reflect the starting point across the first wall and the destination across the second. The middle leg stays put.]

#worked[Unfold both ends][
  For any stops $P,Q$ in order, the walk has length
  $ A P + P Q + Q B = A' P + P Q + Q B'. $
  This is at least $A' B'$ by two applications of the triangle inequality. Join the images with a straight segment. Since $A'$ is below both walls and $B'$ above both, it cuts them in the required order. Choose those crossings for $P$ and $Q$. Now the three pieces add to $A' B'$, so the lower bound is reached.
]

== When part of the bank is closed

Return to the first map. Suppose only the part up to $E$ is open and $S$ lies beyond it. The best available stop is $E$. To prove it, pick any other allowed stop $Q$ and draw triangle $A Q B'$.

#plate[
  #image("../art/euclidean-geometry-endpoint.svg", width: 80%, alt: "The open stretch ends at E before the ideal stop S. Line AE crosses segment QB prime at T.")
][Since $E$ lies between $Q$ and $S$, it is inside triangle $A Q B'$. Extend $A E$ to meet $Q B'$ at $T$.]

The route through $Q$ goes from $A$ to $Q$ to $T$ to $B'$. Replace the first two legs by $A T$. This strictly shortens the walk. The new walk passes through $E$. Replace its last two legs $E T$ and $T B'$ by $E B'$ to shorten it again. Finally fold the map back. The route through $E$ beats every other permitted route.

#practice[
+ On the first grid, move $A$ to four squares above $U$ and $B$ to one square above $V$. Where is the new best stop? Use the same scale.
+ The two tents are equally far from the bank, with distinct feet $U,V$. Explain why the best stop is the midpoint of $U V$.
+ Suppose the tents are on opposite sides of a straight path that you must touch. Which straight segment gives the shortest walk now? Explain.
+ A planned route touches the bank at angles of $41 degree$ and $55 degree$ to the bank. Could it be shortest if every stop is allowed?
+ Two horizontal walls are six squares apart. Start two squares above the lower wall. Finish two squares below the upper wall and ten squares to the right of the start. Touch lower then upper. How far right of the start are the two best stops?
][
+ The reflected destination is one square below the bank. The total change is still ten right and five down. The fourth step reaches the bank, so the stop is eight squares or 80 m from $U$ toward $V$.
+ The midpoint of $U V$ swaps $U$ and $V$ under a half-turn. A perpendicular offset above $U$ then lands the same distance below $V$, taking $A$ to $B'$. Thus that midpoint lies on $A B'$, so it is the best stop.
+ Segment $A B$ already crosses the path. Walking along it meets the requirement and achieves the direct distance. Any detour through another stop would be longer.
+ No. Reflection would leave an angle of $55 degree$ on one side and $41 degree$ on the opposite side of the crossing. The reflected walk would bend instead of following a single straight segment. Moving the stop to the straight crossing shortens it.
+ The first image is two squares below the lower wall. The last image is two above the upper wall. They differ by ten squares up and ten right, so move one right for each one up. The lower crossing is two squares right of the start and the upper crossing is eight squares right.
]

= The midpoint garden

A garden has a straight fence on each side of a convex quadrilateral $A B C D$. A gate stands halfway along each side. The gardener wants straight paths linking consecutive gates. Will opposite paths be parallel? How much land will they enclose? The outer fence has no promised symmetry.

#plate[
  #image("../art/euclidean-geometry-garden.svg", width: 96%, alt: "The midpoint gates E, F, G, H of a four-sided garden form an inner quadrilateral. The two diagonals of the fence are dashed.")
][Trace $E F$ and then the diagonal $A C$. Which triangle contains both?]

Try a sketch with one corner pushed far out. Mark the midpoints carefully. The new quadrilateral still looks like a parallelogram. To see why, we first need a fact about a single triangle.

== A bridge between two midpoints

In triangle $A B C$, let $E$ be the midpoint of $A B$ and $F$ the midpoint of $B C$. Guess how long $E F$ is compared with $A C$. If your guess involves a half, try *doubling* $E F$ so you can compare whole lengths.

#plate[
  #image("../art/euclidean-geometry-midpoint-proof.svg", width: 93%, alt: "Extend EF past F to X so EF equals FX. The quadrilateral BECX has diagonals BC and EX meeting at F.")
][Extend $E F$ to $X$ so that $F X = E F$. Join $C$ to $X$, $B$ to $X$, and $E$ to $C$.]

#worked[Two parallelograms in one drawing][
  The diagonals of $B E C X$ are $B C$ and $E X$. Both have midpoint $F$, so the pin test makes $B E C X$ a parallelogram. Opposite sides give $B E = C X$ and $B E$ parallel to $C X$.

  But $A E = B E$. Thus $A E$ and $C X$ are equal and parallel. Compare triangles $A E C$ and $X C E$. They share $E C$ and their included angles at $E$ and $C$ agree by alternate interior angles. By SAS the triangles match, giving $A C = X E$. The equal angles $angle A C E$ and $angle X E C$ also show that $A C$ is parallel to $E X$.

  So $A E X C$ is our second parallelogram. Since $E F$ is half of $E X$, we have proved that $E F$ is parallel to $A C$ and $E F = (A C) / 2$.
]

== Return to the fence

Use this *midpoint theorem* in triangle $A B C$ and then in triangle $C D A$. It gives two paths $E F$ and $G H$, both parallel to $A C$ and both half as long. Apply it in the two triangles on either side of $B D$ for the other paths. Thus $E F G H$ is a parallelogram. Its perimeter is $A C + B D$, the sum of the two original diagonals.

If the diagonals are equal, the four paths have equal lengths. If the diagonals are perpendicular, the paths meet at right angles. Those two conditions together make a square garden inside a fence that need not be square.

== How much land stays inside?

Focus on the corner triangle $B E F$. We can compare areas by cutting in half twice. Each cut uses a midpoint and a pair of triangles with the same height.

#plate[
  #image("../art/euclidean-geometry-quarter.svg", width: 94%, alt: "CE halves triangle ABC. Then EF halves triangle EBC. The remaining corner BEF is one quarter of ABC.")
][At left, compare bases $A E$ and $E B$. At right, switch base lines and compare $B F$ with $F C$.]

First $E C$ cuts triangle $A B C$ in half because $A E = E B$ and both pieces have the same height from $C$. Then $E F$ halves triangle $E B C$ because $B F = F C$ and both pieces have the same height from $E$. Thus the corner at $B$ takes one quarter of triangle $A B C$.

The opposite corner at $D$ takes one quarter of triangle $C D A$. Together those two corner plots take a quarter of the whole garden. Now use the other diagonal $B D$. By the same reasoning the corners at $A$ and $C$ together take another quarter. The four corners use half the land. The paths enclose the other half.

#worked[Check a design with perpendicular diagonals][
  The fence diagonals measure 18 m and 14 m and meet at right angles. Take the 18 m diagonal as a common base. The heights of the two triangles on it add to 14 m. The whole area is $(18 dot 14)/2 = 126 "m"^2$. Inside is a rectangle with sides 9 m and 7 m. Its area of $63 "m"^2$ agrees with the half-area result.
]

== What can you learn from the perimeter?

Pin two 10 cm strips at their midpoints. The inner perimeter stays 20 cm. Must the area stay fixed too?

#plate[
  #image("../art/euclidean-geometry-hinge.svg", width: 86%, alt: "Two gardens with diagonals 10 cm long, crossing at their midpoints. In the second, each vertical height to the horizontal diagonal is 4 cm.")
][Use the horizontal diagonal as the base of two triangles. All four half-diagonals measure 5 cm.]

At a right angle the two heights add to 10 cm. The outer area is $50 "cm"^2$ and the paths enclose $25 "cm"^2$. In the second drawing the heights add to 8 cm. The outer area falls to $40 "cm"^2$ and the paths enclose $20 "cm"^2$. Measuring the lengths alone left the angle free.

#practice[
+ A convex garden has diagonals 26 m and 20 m. Find the path lengths and their total. What further fact would make the inner shape a rectangle?
+ Another garden has area $340 "m"^2$. How much is inside the paths? How much do one pair of opposite corner plots occupy together?
+ A designer says each of the four corner plots must have equal area. Test the claim using a diagonal that splits the whole garden into triangles of areas $80 "m"^2$ and $120 "m"^2$.
+ On paper draw two perpendicular segments crossing at $O$. Put $A,C$ on opposite sides of $O$ at distances 4 and 6 cm. Put $B,D$ on the other segment, each 5 cm from $O$ on opposite sides. Join the corners and then the midpoints. Explain why the paths form a square even though the fence is not a parallelogram.
+ Can a convex quadrilateral with an inner path perimeter of 30 m enclose an inner rectangle of area $56 "m"^2$? Give a construction with lengths and verify the area.
][
+ The path lengths are $26/2 = 13$ m and $20/2 = 10$ m, each used twice. Their total is $2(13 + 10) = 46$ m. If the original diagonals are perpendicular, adjacent paths are also perpendicular, making a rectangle.
+ The paths enclose half of 340, or $170 "m"^2$. Each opposite pair of corners occupies a quarter of 340, or $85 "m"^2$.
+ Each corner opposite the diagonal takes one quarter of its own triangle. Those two plots have areas $80/4 = 20 "m"^2$ and $120/4 = 30 "m"^2$. The pair differs, so all four need not agree.
+ The diagonals have lengths $4 + 6 = 10$ and $5 + 5 = 10$ cm. Their directions are perpendicular. The midpoint paths therefore have length 5 cm and meet at right angles, forming a square. But $A O ≠ O C$, so the outer diagonals fail the pin test.
+ Yes. A rectangle with sides 7 m and 8 m has area $7 dot 8 = 56 "m"^2$ and perimeter $2(7 + 8) = 30$ m. Cross perpendicular segments 14 m and 16 m long at their midpoints and join their endpoints in order around the outside. The resulting convex rhombus has exactly those diagonals. The midpoint theorem gives the desired rectangle.

#plate[
  #image("../art/euclidean-geometry-garden-solutions.svg", width: 93%, alt: "The square in the fourth answer and the rectangle in the fifth. The outer fences have different diagonal bisector properties.")
][The left construction uses the four distances from the crossing in problem 4. The right one uses the required path lengths in problem 5.]
]
