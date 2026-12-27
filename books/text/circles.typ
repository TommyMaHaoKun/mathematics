#import "../press.typ": *
#show: course.with("circles", 13, 16, [How much of a broken circular window do you need to recover its shape and size?])
#start[You can work with fractions, solve simple equations, use square roots and the Pythagorean theorem, and find missing angles in a triangle.][You will reconstruct a window from its surviving rim, estimate the curved edge and glass area, and test the design against another measurement.]

= What survives on the rim?

The center mark has vanished from a drawing of a round window. A piece of its rim survives. Suppose you could save just three pencil dots on that piece. Where would you put them? Could two dots do the job?

Before trying the construction, check three tools. Double a length of 4.5 cm. Find the missing angle of a triangle with two angles of $57 degree$. Find the shorter leg of a right triangle with hypotenuse 5 and other leg 4.

The doubled length is 9 cm. The third angle measures $180 degree - 2 dot 57 degree = 66 degree$. The leg has length $sqrt(5^2 - 4^2) = 3$. You will use all three moves to learn about round objects.

== Exactly a radius away

Keep one end of a string at a point $O$. Stretch it tight to a pencil and take the pencil once around $O$. As long as the free length stays fixed, every pencil mark is the same distance from $O$.

#plate[
  #image("../art/circles-circle-disk.svg", width: 94%, alt: "On the left only A is exactly one radius from O. On the right P on the rim and Q inside are both in the shaded disk. R is outside.")
][On the left $A$ belongs to the circle. On the right both $P$ and $Q$ belong to the disk.]

A *circle* is the set of all points in a plane at a fixed positive distance $r$ from a center $O$. This distance is the *radius*. We also call any segment from the center to the circle a radius. A *closed disk* includes every point at distance at most $r$, including the circle itself.

Trace a circle with a compass. Mark two different points on its rim. Either part of the rim between them is an *arc*. The straight segment joining them is a *chord*.

A chord through the center is a *diameter*. Its length is $d = 2r$ since it consists of two radii end to end.

#plate[
  #image("../art/circles-chord.svg", width: 96%, alt: "On one circle AB is a diameter, OC a radius, and CD a shorter chord with an arc above it. On another circle AB splits the rim into unequal arcs.")
][A pair of endpoints cuts the rim into two arcs. A diameter makes two equal semicircles. Otherwise we speak of a minor arc and a major arc.]

The diameter is a longest chord. For any chord $A B$ that misses $O$, going from $A$ through $O$ to $B$ takes a bent path of length $2r$. The straight segment is shorter by the triangle inequality. A different diameter can tie for longest.

== Which centers are possible?

Pick two different points $A$ and $B$. Fold the paper to place one exactly on the other. Every point of the crease stays fixed while the endpoints swap, so it is equally far from both. The crease goes through the midpoint $M$ and makes a right angle with the segment. It is the *perpendicular bisector*.

Why must the center of any circle through both points lie on this crease? A point off the crease lies on the same side of it as one endpoint, say $A$. Its straight path to $B$ crosses the crease at some $S$. From $S$ the distances to $A$ and $B$ are equal. Replacing the last part by $S A$ produces a longer trip to $A$ than going directly there. So the point is closer to $A$ than to $B$.

#idea[The center test][
  The possible centers of circles through $A$ and $B$ fill the perpendicular bisector of $A B$. Each point there works, with the distance to $A$ as radius.
]

== Construct the missing center

Choose any three distinct surviving points $A,B,C$ on the circle. Use two well-separated chords, so a small drawing error has less effect than it would with nearly parallel bisectors.

#plate[
  #image("../art/circles-restore-center.svg", width: 100%, alt: "The perpendicular bisector of chord AB gives a line of possible centers. Adding the perpendicular bisector of BC locates O at the crossing. A dashed arc completes the rim.")
][The first bisector leaves a whole line of choices. The second selects one point. Match the tick marks within each chord.]

To construct a bisector with a compass, set the opening to more than half the chord length. With the same opening from each endpoint draw arcs that meet above and below the chord. Join the two crossings. Each is equally far from the endpoints, so their line is the bisector.

Repeat for $B C$. At the crossing $O$ we have $O A = O B$ and $O B = O C$. Put the compass at $O$, open it to $A$, and sweep the whole circle. This proves both that the circle works and that there is just one possible center. The argument works for any three noncollinear points, meaning no one line passes through all three. Their two chords have different directions, so their bisectors meet.

#worked[Three points in a row][
  If $A,B,C$ instead lie in that order on a line, the midpoints of $A B$ and $B C$ differ. Their bisectors are parallel lines with no crossing. A straight line can therefore meet a circle at most twice.
]

== Leave the construction marks

#plate[
  #image("../art/circles-arcs.svg", width: 86%, alt: "Equal compass arcs from A and B meet at X and Y above and below segment AB. XY passes through midpoint M at right angles.")
][Keep the compass opening fixed for all four arcs. The line through $X$ and $Y$ is the full line of possible centers.]

Set the compass opening to half the length of $A B$. The arcs meet only at $M$. Widen it and two crossings reappear. Widen it again. Both crossings move farther from $M$, but the line through them stays put.

#practice[
+ A circular frame is 34 cm across through its center. A pencil dot is 16 cm from that center. Does it belong to the circle? To the closed disk?
+ A chord measures 14 cm. What is the smallest possible radius? When does it occur?
+ Draw a segment $A B$ of length 6 cm. Construct two different circles through the endpoints, one of radius 3 cm and one of radius 5 cm. Where can their centers go?
+ Mark three corners of a rectangle. Find the center of their circle using two sides as chords. Explain why the fourth corner is on it too.
+ How would you test whether four distinct dots lie on one circle? Include the case where the first three line up.
][
+ The radius is $34/2 = 17$ cm. A point 16 cm away is inside the rim, so it belongs to the closed disk only.
+ All chords have length at most $2r$. Thus $14 ≤ 2r$ and $r ≥ 7$ cm. A diameter of length 14 realizes the minimum.
+ The 3 cm circle has center at the midpoint $M$, since $A B$ must be a diameter. For the other one draw the perpendicular bisector. The center is $sqrt(5^2 - 3^2) = 4$ cm from $M$ along it, on either side. Each choice puts both endpoints 5 cm away.
+ The two bisectors pass through the middle of the rectangle, parallel to the other pair of sides. The distances from that crossing to each corner are hypotenuses with the same legs, half the width and half the height. Hence all four distances agree.
+ If the first three lie on one line, no circle works. Otherwise intersect the bisectors of two chords through those three. This fixes the only candidate center. Compare its distance to the fourth point with the radius to the first. Equality is necessary and sufficient.
]

= A length that goes all the way around

Make a tiny ink mark on the edge of a round lid. Stand the lid on its edge with the mark at the bottom. Roll it along a straight line without sliding. Mark the start and the place where the ink next reaches the line. What length have you measured?

#plate[
  #image("../art/circles-rolling.svg", width: 100%, alt: "A wheel rolls one full turn. An ink spot contacts the straight path at each end of a distance equal to one circumference.")
][Every small piece of rim takes its turn touching the line. A full turn lays out the whole rim length.]

Call this length the *circumference* $C$. Try lids of very different diameters. For each one measure $C$ and $d$ in the same units. Divide. Even though the lengths differ, the quotients should cluster a little above 3.

== Why the quotient stays the same

Imagine copying one circle at twice its size. Divide its rim into a hundred short arcs and replace each with its chord. Each straight segment doubles in the copy, and so does their total. Use a thousand chords and the same doubling still holds.

We measure the length of a curved rim by the limit of these polygon walks as their pieces get finer. Every walk in one circle scales to a matching walk in the other. The limiting length scales by exactly the same factor as the diameter. For any enlargement factor $k > 0$, the quotient is $(k C)/(k d) = C/d$.

#idea[The number $pi$][
  The common ratio $C/d$ is called *pi*, written $pi$. Multiplying by the diameter gives
  $ C = pi d = 2 pi r. $
  The value $3.14159$ is useful for estimates. Keep $pi$ for exact work and use the calculator’s $pi$ key for final rounding.
]

== Trap the rim between straight walks

Step the compass around a circle using the radius as its opening. Each new chord and the radii to its endpoints make an equilateral triangle. Its angle at the center is $60 degree$, so six steps close the walk.

#plate[
  #image("../art/circles-bounds.svg", width: 96%, alt: "Inside the circle a regular hexagon has six radius-length sides. Outside the circle a square has four sides of length two radii.")
][The six short cuts give a lower bound. A square just enclosing the circle gives an upper bound.]

Each arc is longer than its chord. Thus $6r < C$. An enclosing square of side $2r$ gives $C < 8r$. Dividing both bounds by $2r$ gives $3 < pi < 4$.

Why can we use the square as an upper bound? Draw a convex polygon inside the circle, with its vertices in rim order. Start with the square and cut along each side line of the polygon, keeping the part containing the polygon. Each cut replaces a trip around one or more corners with a straight segment, shortening the perimeter. The polygon remains after all the cuts.

To see a strict gap even in the limit, first trim a small corner off the square, leaving the entire disk intact. Every inner polygon still fits in this shorter fence. The limiting circumference is at most its perimeter, strictly below $8r$.

#plate[
  #image("../art/circles-polygons.svg", width: 98%, alt: "Pairs of inner and outer regular polygons with 6, 12 and 24 sides approach the same circle from inside and outside.")
][More sides narrow the gap. On the right it is hard to distinguish the three outlines at this scale.]

== Count turns and estimate errors

#worked[A small measuring wheel][
  A wheel of diameter 28 cm makes 25 complete turns without slipping. One turn covers $28 pi$ cm, so 25 cover $700 pi$ cm, or $7 pi$ m. This is about 21.99 m.

  Replacing $pi$ by 3 in the first step would give 21 m, nearly a meter short. The error of a single turn has also been multiplied by 25.
]

#worked[Run the measurement backward][
  Suppose a band just encircling a round post has length 85 cm. The diameter is $85/pi ≈ 27.06$ cm. The radius is $85/(2 pi) ≈ 13.53$ cm. Check the diameter against our bounds. Since $3 < pi < 4$, the answer must be between $85/4$ and $85/3$ cm.
]

If the wheel skids, the ink spot no longer records the whole distance correctly. If a band has an overlap, remove that length first. A formula applies to a specific length, so identify precisely which part you measured.

== Two lanes around a field

#plate[
  #image("../art/circles-track.svg", width: 96%, alt: "The inner lane has semicircular ends of radius 7 meters. The outer lane extends 2 meters farther from each center P and Q. Their parallel straight sections are equally long.")
][The two semicircles in each lane together make one full circle. All radii and widths are in meters.]

The outer lane lies 2 m beyond the inner lane at each end. How far ahead should an outside runner start for a one-lap race with a common finish?

The straights contribute equal amounts. Only the curved ends count toward the difference. The inner arcs total $2 pi dot 7 = 14 pi$ m and the outer arcs total $2 pi dot 9 = 18 pi$ m. Give the outer runner a head start of $4 pi$ m, about 12.57 m, measured along the outer lane.

#practice[
+ A circular mirror has radius 18 cm. Find the exact circumference and round it to the nearest centimeter.
+ A lid rolls 1.20 m in exactly three turns. Find its diameter in centimeters to one decimal place.
+ A circular strip is 65 cm long including 2 cm of overlap at the join. Find the radius of the resulting loop in terms of $pi$.
+ One wheel has twice the radius of another. Both roll the same distance. The smaller makes 37 turns. How many does the larger make?
+ A tight cord around a circular disk is lengthened by 1 m and held in a larger circle with the same center. How wide is the uniform gap? Would a disk ten times as large give a different gap?
][
+ The diameter is $36$ cm, so $C = 36 pi$ cm. Its value is about 113.097 cm, or 113 cm to the nearest centimeter.
+ The distance is 120 cm. Each turn accounts for $120/3 = 40$ cm. Since $pi d = 40$, the diameter is $40/pi ≈ 12.7$ cm.
+ The single rim length is $65 - 2 = 63$ cm. Solving $2 pi r = 63$ gives $r = 63/(2 pi)$ cm.
+ Doubling the radius doubles the circumference. Each large turn covers the distance of two small turns, so the larger wheel makes $37/2 = 18.5$ turns.
+ Let the old radius be $r$ meters and the gap $g$ meters. Subtract the old length from the new one, $2 pi (r + g) - 2 pi r = 1$. The old radius cancels. Hence $g = 1/(2 pi)$ m, about 15.9 cm, for either disk.
]

= From rim length to disk area

A circular mat has twice the diameter of a smaller mat. Its binding takes twice as much thread. Will twice as much cloth cover the face? Draw a square around each mat. The larger square has twice as many units in each direction, so it uses four times as much paper. We expect a similar change inside it.

== A polygon of equal triangles

Mark equally spaced points on a circle and join each one to the next. This is a regular polygon. Cut from each point to the center $O$. All the resulting triangles have the same base length $s$ and the same perpendicular height $a$. A rotation of the disk through one step sends each triangle onto the next.

#plate[
  #image("../art/circles-triangles.svg", width: 97%, alt: "An octagon and an eighteen-sided polygon are divided into triangles by radii. Each has a base s and a perpendicular height a from O. The height comes closer to the radius as the sides get shorter.")
][A triangle side from the center measures $r$. Its perpendicular height $a$ stops at the chord.]

With $n$ sides, the perimeter is $p = n s$. The total polygon area is
$ n dot (s a)/2 = (p a)/2. $
It depends on the total length around the polygon and one distance to a side. This is why the circumference turns up in an area calculation.

As we increase the number of sides, $p$ approaches $C$. The height $a$ approaches $r$. To see why, the perpendicular from $O$ cuts the chord in half by symmetry. In one half of the triangle,
$ a^2 = r^2 - (s/2)^2. $
As $s$ shrinks toward zero, the positive height gets as close to $r$ as we please. The inner area therefore approaches $(C r)/2$.

== Can any area hide in the gaps?

The pieces outside the polygon get thinner as we add sides, but there are also more of them. We need to know that their *total* area becomes small. Enlarge the entire polygon from its center until each side is a distance $r$ from the center. The new polygon encloses the disk.

#plate[
  #image("../art/circles-scale.svg", width: 96%, alt: "An inner regular hexagon is enlarged about O until its sides just enclose the circle. A half triangle shows the height growing from a to r.")
][The right drawing enlarges a piece of the left. Both lengths along one ray from $O$ scale by the same factor as every other length.]

The enlargement factor is $r/a$. Every base and height scales by this factor, so the area multiplies by $(r/a)^2$. As $a$ approaches $r$, this multiplier approaches 1. Hence the outer and inner areas approach the same value. The disk lies between them and must have exactly that area.

#block(breakable: false)[
#idea[Area of the whole disk][
  Substitute the circumference formula to obtain
  $ A = (C r)/2 = (2 pi r dot r)/2 = pi r^2. $
  For a radius measured in centimeters, $C$ is in centimeters and $A$ is in square centimeters.
]
]

An easy way to check the factor of $1/2$ is to imagine laying out all the triangular pieces side by side with bases on a line. Their total base is close to $C$ and their height is close to $r$. The triangles cover half the area of rectangles on those same bases and heights.

== Scale a disk and cut out its middle

#worked[Two mats][
  A mat with diameter 40 cm has radius 20 cm. Its area is $400 pi$ square centimeters. A mat with diameter 80 cm has area $1600 pi$ square centimeters. Four times as much cloth is needed if there is no waste. In general multiplying the radius by $k$ multiplies area by $k^2$.
]

To cut a ring, remove a smaller disk with the same center. The remaining region is an *annulus*. Let $R$ be the outer radius and $r$ the inner radius. Subtract the areas of the two disks.

#plate[
  #image("../art/circles-annulus.svg", width: 94%, alt: "A ring is shown twice. The inner radius is 5 and the width is 3, so the outer radius in the second diagram is 8.")
][The ring has constant width 3. Both radii matter when calculating how much material remains.]

#worked[Which quantity gets squared?][
  In the drawing $R = 5 + 3 = 8$. The area is
  $ pi R^2 - pi r^2 = pi (64 - 25) = 39 pi. $
  Squaring the width would give $9 pi$, the area of a different object, a solid disk of radius 3. A band of width 3 wrapped around a larger opening needs more material.
]

Factor the difference of squares to find another reading of the answer.
$ pi(R^2 - r^2) = (R - r) dot 2 pi dot (R + r)/2. $
The first factor is the width. The other factors give the circumference of a circle halfway through the ring. Width times this middle circumference gives the area exactly.

#practice[
+ A disk has diameter 14 cm. Find its circumference and area in terms of $pi$, with units.
+ A different disk has area $81 pi$ square meters. Find its circumference.
+ A metal washer has outside diameter 30 mm and inside diameter 18 mm. Find its area in two ways.
+ A disk is enlarged so its circumference increases by 50 percent. By what percentage does its area increase?
+ A square and a circle have the same perimeter of 24 cm. Which encloses more area? Justify your comparison using $3 < pi < 4$.
][
+ The radius is 7 cm. Thus $C = 14 pi$ cm and $A = pi dot 7^2 = 49 pi$ square centimeters.
+ From $pi r^2 = 81 pi$ we get $r^2 = 81$ and $r = 9$ m. The rim measures $2 pi dot 9 = 18 pi$ m.
+ The radii are 15 and 9 mm. The area difference is $pi(225 - 81) = 144 pi$ square millimeters. Alternatively the width is 6 mm and the middle radius is 12 mm. Then $6 dot 24 pi = 144 pi$ square millimeters.
+ The length factor is $1.5$. The area factor is $1.5^2 = 2.25$. This is 225 percent of the old area, an increase of 125 percent.
+ The square has side 6 cm, giving area 36 square centimeters. The circle has radius $12/pi$ cm, giving area $144/pi$ square centimeters. Since $pi < 4$, we have $144/pi > 144/4 = 36$. The circle encloses more.
]

= How much of a turn?

A round dial has 12 equal divisions. A hand sweeps from 12 to 4 clockwise. It crosses four of the divisions, so it sweeps one third of a full turn. Which parts of the drawing are also exactly one third of a whole?

Join the two tip positions $A$ and $B$ to the center $O$. A *central angle* has its vertex at the center. The clockwise turn from 12 to 4 has size $4/12 dot 360 degree = 120 degree$. The hand sweeps a *sector*, bounded by two radii and an arc.

#plate[
  #image("../art/circles-sector.svg", width: 99%, alt: "The first disk has a shaded 120 degree sector bounded by OA, OB, and the minor arc. The second keeps the same arc but replaces the radii by a chord AB, leaving a shaded segment.")
][The sector on the left contains the triangle $O A B$. Cut out the triangle to leave the circular segment on the right.]

A *circular segment* has an arc and a chord as boundary. Imagine drawing a straight line across a pizza. The two pieces are circular segments. Cutting along two radii produces sectors instead.

== Read the same fraction twice

Equal turns around the center sweep sectors that match by rotation. They have equal areas and equal arc lengths. For a whole number of degrees, first divide a disk into 360 equal sectors. For half degrees divide again. This gives the same rule for any fractional degree. A general turn can be trapped between two such turns as close together as desired.

#idea[The fraction of a full turn][
  For a central turn $theta$ of at most one revolution let $f = theta/(360 degree)$. The arc length $L$ and sector area $S$ are
  $ L = f dot 2 pi r, quad S = f dot pi r^2. $
  Compare the formulas and you get $S = (L r)/2$. This relation also works for a sector larger than a semicircle.
]

#worked[A hand 9 cm long][
  The tip sweeps a third of a circumference. The arc length is $1/3 dot 18 pi = 6 pi$ cm. The swept area is $1/3 dot 81 pi = 27 pi$ square centimeters. The perimeter of the sector also includes two straight sides and totals $6 pi + 18$ cm.
]

If the hand goes from 4 back to 12 *clockwise*, it makes the longer turn of $240 degree$. Its tip travels $12 pi$ cm and the swept area is $54 pi$ square centimeters. The two arc lengths sum to the entire circumference, while the two sector perimeters count each radius twice.

== Work backward from a curved edge

#plate[
  #image("../art/circles-arc-length.svg", width: 97%, alt: "In a circle of radius 9 the first arc measures eight pi. The second drawing shows the complementary major sector with central angle 200 degrees.")
][The shaded regions together account for one full turn. In the first picture the known quantity is a length along the rim.]

For the first arc the fraction is $(8 pi)/(2 pi dot 9) = 4/9$. The turn is $4/9 dot 360 degree = 160 degree$. The sector area is $(8 pi dot 9)/2 = 36 pi$ square units. The shaded sector in the second drawing takes the remaining $200 degree$, so its area is $81 pi - 36 pi = 45 pi$.

A central angle in degrees tells you a fraction of the rim. The actual arc length still depends on the radius. Two circles can share an arc angle without sharing an arc length.

== A straight cut across a sector

Suppose a quarter disk of radius 10 cm is cut along the chord between the ends of its curved edge. Find the area and perimeter of the smaller curved piece.

#plate[
  #image("../art/circles-quarter.svg", width: 94%, alt: "A quarter of a disk is marked off. In a larger view its two perpendicular radii have length 10 and form the legs of a triangle under a shaded circular segment.")
][The chord becomes the hypotenuse of a right triangle. Only the shaded cap remains after the triangle is removed.]

#worked[Separate area from boundary][
  The quarter disk has area $1/4 dot 100 pi = 25 pi$ square centimeters. The right triangle has area $10 dot 10/2 = 50$ square centimeters. The cap has area $25 pi - 50 ≈ 28.54$ square centimeters.

  The cap boundary has two pieces. Its arc is $1/4 dot 20 pi = 5 pi$ cm. Its chord measures $sqrt(10^2 + 10^2) = 10 sqrt(2)$ cm. The perimeter is $5 pi + 10 sqrt(2) ≈ 29.85$ cm.
]

For a major segment you can subtract the minor segment from the full disk. This avoids guessing whether to add or subtract a triangle from a large sector.

== Cut a bend from a ring

#plate[
  #image("../art/circles-bend.svg", width: 86%, alt: "A shaded quarter of a ring has inner radius 6 and width 4. It has an inner arc, an outer arc, and two short straight ends.")
][Follow the edge of the bend with a finger. Where does each straight piece stop?]

The inner arc is a quarter of a circle of radius 6. The outer arc uses radius $6 + 4 = 10$. Each straight end measures just 4. Thus the perimeter is $3 pi + 5 pi + 8 = 8 pi + 8$. To find the area, take one quarter of the full ring. This gives $pi(100 - 36)/4 = 16 pi$ square units. The two methods count very different parts of the drawing.

#practice[
+ A sector has radius 6 cm and angle $75 degree$. Find its arc length, perimeter, and area.
+ A semicircle has diameter 20 m. Find the distance around its full boundary and its area.
+ A clock hand 15 cm long sweeps an arc of $7 pi$ cm. How many degrees does it turn? How much area does it sweep?
+ A quarter disk of radius 8 has its two arc endpoints joined. Find the area of the major segment of the original disk on the other side of this chord.
+ A sector has arc length 12 cm and area 30 square centimeters. Find the radius and the angle to the nearest degree.
][
+ The turn fraction is $75/360 = 5/24$. Thus $L = 5/24 dot 12 pi = (5 pi)/2$ cm. The perimeter is $12 + (5 pi)/2$ cm. The area is $5/24 dot 36 pi = (15 pi)/2$ square centimeters.
+ The radius is 10 m. Half the rim measures $10 pi$ m, and the diameter adds 20 m, giving $10 pi + 20$ m. Half the disk has area $50 pi$ square meters.
+ Divide by the full circumference $30 pi$ to get $7/30$ of a turn. The angle is $7/30 dot 360 degree = 84 degree$. The area is $(7 pi dot 15)/2 = (105 pi)/2$ square centimeters.
+ The minor segment has area $16 pi - (8 dot 8)/2 = 16 pi - 32$. The rest is $64 pi - (16 pi - 32) = 48 pi + 32$ square units. This is larger than three quarters of the disk.
+ The relation $30 = (12 r)/2$ gives $r = 5$ cm. The arc occupies $12/(10 pi)$ of the circumference, so the angle is $12/(10 pi) dot 360 degree ≈ 138 degree$.
]

= The right triangle inside a chord

Slide a straight ruler across a circular lid. The length of the part over the lid changes. Where is that length greatest? When the ruler is 2 cm from the center, could turning the ruler while keeping that distance change the length?

== Split the chord

Join the ends of a chord $A B$ to the center $O$. Let $M$ be the midpoint of $A B$. The center is equally far from the endpoints, so it lies on their perpendicular bisector. Unless $A B$ is a diameter, $O M$ is perpendicular to $A B$.

The same argument works if we start by drawing a perpendicular from $O$ to the chord line. There is only one such perpendicular. It must be the perpendicular bisector, so its foot $M$ divides the chord into equal halves.

#plate[
  #image("../art/circles-half.svg", width: 97%, alt: "A radius to B and the perpendicular OM make a right triangle OMB. The enlarged triangle shows height d, hypotenuse r, and base MB equal to half the chord.")
][The two ticked pieces are equal. Use just one of them as a leg of the right triangle.]

Write $d$ for the distance from the center to the chord line and $c$ for the whole chord length. The Pythagorean theorem gives
$ d^2 + (c/2)^2 = r^2. $
A diameter fits the same formula with $d = 0$ and $c = 2r$.

#worked[A shelf across a round opening][
  An opening has radius 25 cm. A horizontal shelf crosses it 7 cm above the center. Ignoring thickness, how long should the shelf be?

  The half length is $sqrt(25^2 - 7^2) = sqrt(576) = 24$ cm. The entire shelf is 48 cm long. Its length is slightly below the diameter of 50 cm, consistent with its position close to the middle.
]

== Compare chords without measuring them

For fixed $r$, increasing $d$ takes more away from $r^2$, leaving less for $(c/2)^2$. Thus the chord gets shorter as it moves away from the center. Two chords equally far from the center have equal lengths, whatever their directions. Conversely equal lengths force equal distances by the same equation.

#plate[
  #image("../art/circles-parallel.svg", width: 99%, alt: "Two parallel chords have feet M and N on a common perpendicular through the center. In the first circle the feet are on opposite sides of O. In the second they are on the same side.")
][The chords keep their lengths in both drawings. The longer chord passes through $M$. Moving the shorter chord across the center changes the gap.]

#worked[One pair of lengths, two possible gaps][
  A circle of radius 13 contains parallel chords of lengths 24 and 10. Their distances from the center are
  $ sqrt(13^2 - 12^2) = 5, quad sqrt(13^2 - 5^2) = 12. $
  If they straddle the center the separation is $5 + 12 = 17$. On the same side it is $12 - 5 = 7$. Both drawings are possible.
]

Equal chords in one circle also cut off equal minor arcs. Rotate one chord’s midpoint to the position of the other. Since the chord is perpendicular to the line from $O$ and its half length is fixed, it lands on the other chord. The arcs move with it. For diameters the corresponding arcs are semicircles.

== Measure the rise

In a circular arch, the rise from the middle of the chord to the middle of the arc is called the *sagitta*. For the minor arc, extend $O M$ to meet the rim at $T$. The rise is $h = M T = r - d$.

#plate[
  #image("../art/circles-rise.svg", width: 91%, alt: "A radius of 10 has been split into OM of length 6 and MT of length 4 at the midpoint of a chord. Half the chord is 8.")
][For radius 10 and chord 16, the distance to the chord is $sqrt(100 - 64) = 6$. The rise is $10 - 6 = 4$.]

Think about which lengths you could measure if the center lay far outside a surviving piece of an arch. The chord and rise are on the piece. The radius may have to be recovered.

#worked[Recover the missing radius][
  Suppose all we know is $A B = 16$ and $M T = 4$. Let the unknown radius be $r$. The two legs of the right triangle are 8 and $r - 4$. Hence
  $ (r - 4)^2 + 8^2 = r^2. $
  Expanding gives $r^2 - 8r + 16 + 64 = r^2$. The squared terms cancel, leaving $8r = 80$. Thus $r = 10$, as the drawing predicts.
]

== Predict a flatter arch

Keep the chord fixed at 16 units. Now bend the arch less. Think first about what must happen to the center. The curve will resemble a short piece of a much larger circle.

For any positive rise $h$ of a minor arc above this chord, replace 4 by $h$ in the last calculation. Expanding $(r - h)^2 + 64 = r^2$ and canceling $r^2$ gives $2r h = 64 + h^2$. Divide by $2h$ to make a table.

#plate[
  #table(columns: 4,
    [Rise $h$], [Half chord], [Radius], [Center distance],
    [$4$], [$8$], [$10$], [$6$],
    [$2$], [$8$], [$17$], [$15$],
    [$1$], [$8$], [$32.5$], [$31.5$],
  )
][Read down the last two columns. The drawing would need more paper below the chord each time the rise halves.]

The case $h = 0$ would put three distinct points on a straight line. No circle works, and the division by $2h$ is impossible for the same case.

#practice[
+ Find the length of a chord 9 cm from the center of a circle of radius 15 cm.
+ A chord of length 30 lies 8 units from the center. Find the radius.
+ In a circle of radius 10, parallel chords have lengths 12 and 16. Find both possible separations.
+ A circular arc with a 24 cm chord rises 4 cm above its midpoint. Find the radius and the distance from the center to the chord.
+ A circle of radius 20 contains two different parallel chords of equal length 32. Explain why the center must be between them and find their separation.
][
+ The half chord is $sqrt(15^2 - 9^2) = sqrt(144) = 12$ cm. Doubling gives 24 cm.
+ Use half the chord as a leg. The radius is the hypotenuse $sqrt(15^2 + 8^2) = sqrt(289) = 17$.
+ The distances are $sqrt(100 - 6^2) = 8$ and $sqrt(100 - 8^2) = 6$. The separation is $8 + 6 = 14$ across the center or $8 - 6 = 2$ on the same side.
+ With half chord 12 and rise 4, the equation is $(r - 4)^2 + 144 = r^2$. It reduces to $8r = 160$, so $r = 20$ cm. The chord is $20 - 4 = 16$ cm from the center.
+ Each chord lies $sqrt(20^2 - 16^2) = 12$ units from the center. On the same side they would lie on the same line and coincide. They must lie on opposite sides, 24 units apart.
]

= A straight line that just touches

Slide a ruler farther from the center of a disk. First it cuts the rim in two points. Then the two points come together. After that the ruler misses altogether. How could you decide which case you have from a single measurement?

#plate[
  #image("../art/circles-lines.svg", width: 93%, alt: "Three parallel lines pass a disk. A secant crosses the rim twice, a tangent touches the rightmost point, and the outside line misses it.")
][Measure along the perpendicular from the center. Compare that distance with the radius.]

A line meeting a circle in two points is a *secant*. A line meeting it in just one point is a *tangent*. Suppose a line has distance $d$ from $O$ and let $M$ be the perpendicular foot. A point $X$ on the line with $M X = x$ has
$ (O X)^2 = d^2 + x^2. $
When $d = 0$, the same equation holds because $M$ and $O$ coincide.

To land on the circle we need $x^2 = r^2 - d^2$. If $d < r$, we can travel the same positive distance either way from $M$, giving two points. If $d > r$, the right side is negative, giving none. If $d = r$, only $x = 0$ works.

#idea[Perpendicular at contact][
  A tangent at $T$ is perpendicular to the radius $O T$. Conversely, the line through $T$ perpendicular to $O T$ is the tangent there. Both statements follow from the unique contact at the foot of the perpendicular.
]

#plate[
  #image("../art/circles-touch.svg", width: 98%, alt: "The tangent at T makes a right angle with OT. A secant through A and B also has a perpendicular from O, but its foot M lies inside the circle.")
][A perpendicular alone does not certify tangency. Check that its foot is on the rim.]

#worked[Length to a contact point][
  A point $P$ is 17 cm from the center of a circle of radius 8 cm. A straight thread from $P$ just touches at $T$. Find the thread length to that point.

  Since $O T$ is perpendicular to $P T$, the hypotenuse is $O P$. Thus $P T = sqrt(17^2 - 8^2) = 15$ cm. The distance to the nearest point on the circle would be $17 - 8 = 9$ cm, along a different line.
]

== Two threads from the same point

#plate[
  #image("../art/circles-equal.svg", width: 93%, alt: "From a point P outside the circle, two tangents reach A and B. Right triangles OAP and OBP share hypotenuse OP.")
][Both triangles have a radius for one leg and the same long side.]

Suppose $P A$ and $P B$ touch the same circle. Both lengths have square $(O P)^2 - r^2$. Therefore $P A = P B$. Reflection in $O P$ fixes the circle and swaps the two contact points. In particular $O P$ bisects the angle between the tangents. To see the symmetry directly, both $O$ and $P$ are equally far from $A$ and $B$, so their line is the perpendicular bisector of $A B$.

#worked[Find the turn between tangents][
  In the quadrilateral $O A P B$ the angles at $A$ and $B$ are right angles. Its angles sum to $360 degree$, since diagonal $O P$ splits it into two triangles. If $angle A O B = 124 degree$, the angle at $P$ is $360 degree - 180 degree - 124 degree = 56 degree$. The line to the center splits this into two angles of $28 degree$.
]

== Construct the two contacts

Draw the given circle and an exterior point $P$. Bisect $O P$ at $M$. Draw an auxiliary circle centered at $M$ with radius $M O$. It passes through both $O$ and $P$. Mark its two intersections with the original circle as $A$ and $B$, and draw the lines from $P$ to them.

#plate[
  #image("../art/circles-tangent-build.svg", width: 99%, alt: "A dashed circle has OP as a diameter. At each intersection A and B with the given circle the new angle between the lines to O and P is a right angle.")
][The dashed circle locates the right angles. Add $M A$ to the drawing to see why.]

Join $M A$. Since $M O = M A = M P$, the two triangles on either side of $M A$ are isosceles. Their base angles are equal in pairs. Call the angles at $O$ and $P$ in triangle $O A P$ respectively $u$ and $v$. The two angles at $A$ then also measure $u$ and $v$. Thus $2u + 2v = 180 degree$, giving $angle O A P = u + v = 90 degree$. The same holds at $B$.

The auxiliary circle cuts the original twice because $O$ is inside the original disk and $P$ outside. Each semicircle from $O$ to $P$ crosses the rim. There can be at most two crossings since any common point has the same distances to the two fixed centers as $A$ does, fixing a triangle up to reflection.

#practice[
+ A circle has radius 9. Classify lines whose distances from the center are 7, 9, and 11. Find the chord length where applicable.
+ A tangent from $P$ to a circle has length 24 cm. The radius is 7 cm. Find $O P$.
+ Tangents from $P$ touch at $A$ and $B$. The angle at $P$ between the tangents is $72 degree$. Find the smaller central angle $A O B$ and $angle A P O$.
+ A triangle has a circle tangent to all three sides. The distances from the three vertices to their points of contact along the two adjoining sides are 3, 4, and 6. Find the three side lengths and perimeter.
+ A student wants to construct a tangent through a point strictly inside a circle. Explain exactly why the auxiliary-circle construction cannot give one.
][
+ At 7 the line is a secant, with chord $2 sqrt(9^2 - 7^2) = 2 sqrt(32) = 8 sqrt(2)$. At 9 there is a tangent. At 11 the line misses the circle.
+ The tangent and radius meet at right angles, so $O P = sqrt(24^2 + 7^2) = sqrt(625) = 25$ cm.
+ Two right angles leave $180 degree$ for the center and exterior point together. Thus $angle A O B = 180 degree - 72 degree = 108 degree$. The bisector gives $angle A P O = 36 degree$.
+ The two contact distances from each vertex are equal. Each side therefore adds the values from its two ends. The lengths are $3 + 4 = 7$, $4 + 6 = 10$, and $6 + 3 = 9$, giving perimeter 26.
+ Let $P$ be the interior point. Every point on the auxiliary circle is at most $O M + M P = O P < r$ from $O$. Thus the auxiliary circle stays inside the original, with no contact points. If $P = O$ the proposed auxiliary radius is zero. Every line through an interior point cuts the rim twice.
]

= Watching a chord from the rim

Two flags stand at $A$ and $B$ on the edge of a circular field. Walk along the rim from one flag toward the other, stopping at a point $P$. The distances from you to the flags change constantly. Does the angle between your lines of sight also change?

Draw a large circle. Mark $A$ and $B$ well apart. Use a protractor to measure $angle A P B$ at three positions along the same arc. Then move to the opposite arc. Decide which measurements you expect to match.

== Choose the arc the angle sees

An *inscribed angle* has its vertex on the circle and its two sides along chords. To find its intercepted arc, start at one chord endpoint and travel to the other along the rim without passing through the vertex. Measure that arc in degrees by the size of the central turn along it.

#plate[
  #image("../art/circles-inscribed.svg", width: 99%, alt: "At P on the long arc, the angle is 62 degrees and intercepts the 124 degree arc AB. Moving P to the short arc makes the angle 118 degrees and the intercepted arc 236 degrees.")
][The heavy arc always avoids $P$. In the second drawing the turn at $O$ goes the long way around.]

#idea[Inscribed angle theorem][
  An inscribed angle is half the degree measure of the arc it intercepts. In particular all points on one open arc between $A$ and $B$ give the same viewing angle to $A$ and $B$.
]

We will prove the result by adding one diameter. It lets us build every inscribed angle out of triangles with two equal sides.

== First put the center on one side

Draw the diameter $P D$ and another chord $P A$. Join $A$ to $O$. In triangle $O P A$ the two radii are equal. Thus the angles at $P$ and $A$ are equal. Write $x$ for each.

#plate[
  #image("../art/circles-diameter-case.svg", width: 70%, alt: "PD is a diameter. In triangle OPA the two base angles are both x. Its exterior angle AOD is twice x, marking the intercepted arc from A to D.")
][The angle at $O$ inside the triangle and the one marked $2x$ together make a straight angle.]

The inside angle at $O$ is $180 degree - 2x$. The turn from $O A$ to $O D$ on the side away from $P$ is therefore $2x$. This is precisely the arc from $A$ to $D$ that avoids $P$. Thus $angle A P D$ has half its measure.

If one side of the inscribed angle is a diameter, the proof is complete. What if neither side passes through $O$?

== Add or subtract two angles

Keep $P D$ and mark a second point $B$ on the rim. Apply the diameter result to each of the two chords from $P$.

#plate[
  #image("../art/circles-split.svg", width: 100%, alt: "In one drawing PD splits angle APB into x and y. In the other PA lies between PD and PB, so the wanted angle z is the larger angle DPB minus DPA.")
][On the left $D$ lies on the heavy arc. On the right it lies beyond the heavy arc, so a subtraction is needed.]

*Diameter inside the angle.* The inscribed angle measures $x + y$, where $x = angle A P D$ and $y = angle D P B$. The intercepted arc is made of the two successive arcs from $A$ to $D$ and $D$ to $B$. Their measures add to $2x + 2y = 2(x+y)$.

*Diameter outside the angle.* Name the endpoints so $P A$ lies between $P D$ and $P B$. Put $x = angle D P A$ and $z = angle A P B$. The larger angle $angle D P B$ is $x + z$. The arc from $A$ to $B$ that avoids $P$ is what remains after removing the short arc from $D$ to $A$ from the one from $D$ to $B$. Its measure is $2(x + z) - 2x = 2z$.

This proves the rule in every position. A reflex turn at the center causes no problem as long as you follow the correct arc.

#worked[Find the hidden turn][
  A viewer on the rim measures $angle A P B = 107 degree$. The intercepted arc has measure $214 degree$, so the *smaller* central angle is $360 degree - 214 degree = 146 degree$. A viewer on the opposite arc sees a $73 degree$ angle.
]

== A test for a right angle

If $A B$ is a diameter, either arc measures $180 degree$. Every other point on the circle gives $angle A P B = 90 degree$. This is the principle behind the auxiliary circle for tangents.

#plate[
  #image("../art/circles-right.svg", width: 97%, alt: "Two points P and Q on a semicircle give right angles over diameter AB. In a right triangle with hypotenuse AB its midpoint O is equally far from A, B and P.")
][A right triangle also gives the circle. The midpoint of its hypotenuse is the center.]

Conversely, if $angle A P B = 90 degree$, draw the unique circle through $A,P,B$. The intercepted arc measures $180 degree$, so $A B$ is a diameter. For a fixed segment $A B$ we have found every possible vertex of a right angle over it, the circle on that diameter with the two endpoints removed.

#practice[
+ The minor arc between two flags measures $138 degree$. Find the viewing angle from each of the two open arcs.
+ Three points $A,B,C$ occur in that order around a circle. The arc from $A$ to $B$ avoiding $C$ measures $86 degree$ and the next arc from $B$ to $C$ measures $134 degree$. Find the three angles of triangle $A B C$.
+ A chord equals the radius. Find both possible inscribed angles over that chord.
+ A right triangle has legs 8 and 15. Find the radius of its circle through all three vertices.
+ A student doubles an inscribed angle of $123 degree$ and writes $246 degree$ for the smaller central angle. Diagnose the error and find the correct value.
][
+ On the major arc the viewer intercepts the minor arc and sees $138 degree/2 = 69 degree$. On the minor arc the intercepted measure is $222 degree$, giving $111 degree$.
+ The third arc measures $360 degree - 86 degree - 134 degree = 140 degree$. At $A$ the angle is half of $134 degree$, or $67 degree$. At $B$ it is $70 degree$ and at $C$ it is $43 degree$. The sum is $180 degree$.
+ Join the ends to the center. Three sides equal to the radius make an equilateral triangle. The minor arc is $60 degree$ and the major arc $300 degree$. Their halves give $30 degree$ and $150 degree$.
+ The hypotenuse is $sqrt(8^2 + 15^2) = 17$. It serves as the diameter, so the radius is $17/2 = 8.5$.
+ Doubling gives the intercepted arc correctly. Here it is the major arc, leaving $360 degree - 246 degree = 114 degree$ for the smaller central angle.
]

= Can four points share one circle?

Three noncollinear points always lie on a circle. A fourth point adds a real test. Can you decide whether it passes without locating the center or measuring a single length?

Call a quadrilateral *cyclic* when all four vertices lie on a circle. We use convex quadrilaterals, with vertices named in order around the boundary. A diagonal then separates the two remaining vertices.

== Read opposite angles

#plate[
  #image("../art/circles-opposite.svg", width: 100%, alt: "In the same cyclic quadrilateral ABCD, angle ABC of 92 degrees intercepts the arc through D. Angle ADC of 88 degrees intercepts the remaining arc through B.")
][The two angles look at the same endpoints $A$ and $C$ from opposite sides of the chord.]

At $B$, the inscribed angle intercepts the arc from $A$ through $D$ to $C$. At $D$ it intercepts the remaining arc from $A$ through $B$ to $C$. Together these arcs make a full turn. Half their combined measure is $180 degree$. Thus
$ angle A B C + angle A D C = 180 degree. $
Applying the same argument across the other diagonal gives $angle B A D + angle B C D = 180 degree$.

#worked[One angle written two ways][
  In a cyclic quadrilateral opposite angles are $(3x + 12) degree$ and $(2x - 7) degree$. Their sum gives $5x + 5 = 180$, so $x = 35$. The angles are $117 degree$ and $63 degree$. Substitution checks that they add to $180 degree$.
]

== Extend a side

Extend $D C$ past $C$ to $F$. The outside angle $angle B C F$ and the interior angle at $C$ add to $180 degree$. Since the angle at $A$ has the same relation to the angle at $C$, these two angles are equal.

#plate[
  #image("../art/circles-exterior.svg", width: 94%, alt: "A cyclic quadrilateral has side DC extended past C to F. The exterior angle BCF and the opposite interior angle BAD are both marked x.")
][The outside angle equals the interior angle across the quadrilateral. Check which side has been extended.]

This gives a quick way to pass a known angle into a neighboring triangle. If $angle B A D = 64 degree$ and $angle B F C = 39 degree$, the triangle $B C F$ has third angle $180 degree - 64 degree - 39 degree = 77 degree$ at $B$. If $F$ is free to move along the extension, the outside angle at $C$ stays fixed but the other two angles in that triangle can change.

== Does the angle test work backward?

Suppose $A,B,C,D$ make a convex quadrilateral with opposite angles at $B$ and $D$ adding to $180 degree$. Draw the circle through $A,B,C$. We will show that $D$ has to be on it.

#plate[
  #image("../art/circles-inside.svg", width: 87%, alt: "M is the midpoint of chord AC. The ray from M to D cuts the circle at E. In the drawing D is outside, so E lies inside triangle ADC and sees AC under a larger angle.")
][Compare the views from $D$ and $E$. Moving in from $D$ along the ray toward $M$ opens the viewing angle.]

Let $M$ be the midpoint of $A C$. From $M$ point toward $D$ and mark the circle crossing $E$. Since $M$ is inside the disk, there is exactly one crossing in this direction. The points $D$ and $E$ are both on the side of $A C$ away from $B$.

The cyclic quadrilateral $A B C E$ gives $angle A E C = 180 degree - angle A B C$. Our assumption gives the same value for $angle A D C$. Can two different points on that ray have equal viewing angles?

#worked[Compare the two triangles][
  If $D$ is farther out, $E$ lies strictly inside triangle $A D C$. The angles at $A$ and $C$ of triangle $A E C$ are both smaller than those of triangle $A D C$. The angle sum forces the angle at $E$ to be larger than the angle at $D$.

  If $E$ is farther out, the same reasoning with the names swapped makes the angle at $D$ larger. Thus equality is possible only for $D = E$. The four points share the circle.
]

#idea[A two-way test][
  A convex quadrilateral is cyclic exactly when a pair of opposite angles adds to $180 degree$. Checking one pair suffices. The other pair then adds to $180 degree$ as well.
]

== Use the test to recognize a shape

Every rectangle is cyclic because its opposite angles are both right angles. Now suppose a parallelogram is cyclic. Its opposite angles are equal by the parallel sides. Since they also sum to $180 degree$, each is $90 degree$. The parallelogram must be a rectangle.

Parallel sides alone tell less. For example, a slanted parallelogram with a $70 degree$ corner has opposite angles of $70 degree$ and $70 degree$. A circle through three of its corners must miss the fourth.

#practice[
+ A cyclic quadrilateral has consecutive angles $78 degree$ and $105 degree$. Find the other two angles in order.
+ A convex quadrilateral has angles $82 degree, 98 degree, 109 degree, 71 degree$ in order. Does the first pair adding to $180 degree$ make it cyclic?
+ In a convex quadrilateral $A B C D$, both $angle A B C$ and $angle A D C$ are right angles. Find the center of its circle and explain why it works.
+ Extend $B C$ past $C$ to $F$ in a cyclic quadrilateral $A B C D$. If $angle D C F = 72 degree$ and $angle A D B = 41 degree$, find $angle A B D$.
+ A convex trapezoid has parallel bases $A B$ and $C D$ and equal base angles at $A$ and $B$. Prove it is cyclic. Does every cyclic trapezoid with those parallel bases have equal angles at $A$ and $B$?
][
+ The third angle is opposite the first, so it is $180 degree - 78 degree = 102 degree$. The fourth is $180 degree - 105 degree = 75 degree$.
+ No. The first two angles are neighbors. The opposite pair $82 degree$ and $109 degree$ add to $191 degree$, so the quadrilateral fails the test.
+ The midpoint of $A C$ is the center. Both $B$ and $D$ see $A C$ at a right angle, so they lie on the circle with diameter $A C$.
+ The exterior angle equals the opposite angle $B A D$, so that angle measures $72 degree$. In triangle $A B D$ the missing angle is $180 degree - 72 degree - 41 degree = 67 degree$.
+ The parallel bases give $angle B + angle C = 180 degree$ by the interior angles along $B C$. Replacing $angle B$ by the equal $angle A$ gives the opposite-angle test. Conversely cyclicity gives $angle A + angle C = 180 degree$. Comparing with the parallel-side equation proves $angle A = angle B$.
]

= Angles beyond the rim

An inscribed angle uses two chords. What happens if one of them is gradually turned until its second endpoint comes back to the vertex? Sketch the motion, then draw the tangent. One chord remains. Can it still tell us the angle?

== A tangent and a chord

At the contact point $A$, mark a point $T$ on one of the two tangent rays. Let $A B$ be a chord. The angle $B A T$ encloses one of the arcs from $A$ to $B$. Put a point $P$ on the other arc.

#plate[
  #image("../art/circles-tangent-chord.svg", width: 100%, alt: "The rightward tangent ray and chord AB make angle x, matching the inscribed angle at P. Reversing the ray and moving P across the chord gives two angles marked y.")
][Here $x = 57 degree$ and $y = 123 degree$. For the other tangent ray, move $P$ across the chord. The two choices give supplementary angles.]

#idea[Tangent and chord theorem][
  The angle between a tangent ray and a chord equals the inscribed angle over that chord with vertex in the opposite segment. Both measure half the arc inside the tangent angle.
]

#block(breakable: false)[
To prove this, first use the ray giving the smaller angle. Suppose the minor arc measures $2x$. Join the endpoints to $O$. The isosceles triangle $O A B$ has angle $2x$ at $O$. Its two base angles each measure
$ (180 degree - 2x)/2 = 90 degree - x. $
]

#plate[
  #image("../art/circles-tangent-proof.svg", width: 80%, alt: "Two equal radii OA and OB enclose an angle of twice x. Each base angle is 90 degrees minus x. The tangent at A is perpendicular to OA, leaving x between the tangent and chord AB.")
][The two equal angles have double arcs. Subtract one of them from the right angle at $A$.]

Since $O A$ is perpendicular to $A T$, the angle between chord and tangent is $90 degree - (90 degree - x) = x$. The inscribed angle intercepting the same minor arc also measures $x$. Reversing the tangent ray changes the angle to $180 degree - x$, half of the major arc $360 degree - 2x$. For a diameter both angles are right angles by the perpendicular radius and the semicircle rule.

#worked[Check the tangent direction][
  Suppose a chord cuts off a minor arc of $146 degree$. The angle between radius and chord is $(180 degree - 146 degree)/2 = 17 degree$. The tangent ray on the minor-arc side gives $90 degree - 17 degree = 73 degree$. The other ray gives $107 degree$. If you marked $17 degree$ at the tangent, check which line you used.
]

== One triangle above a straight line

In the next drawing $U,A,T$ lie on the tangent in that order. We know $angle B A T = 68 degree$ and $angle P B A = 34 degree$. Find the angles into which the two chords divide the straight angle at $A$.

#plate[
  #image("../art/circles-line-puzzle.svg", width: 92%, alt: "Triangle PAB rests on tangent UAT at A. Angle BAT measures 68 degrees and angle PBA 34 degrees.")
][Use chord $A P$ to move the $34 degree$ angle down to the left tangent ray. Use $A B$ to move the $68 degree$ angle up to $P$.]

The tangent rule gives $angle U A P = 34 degree$. Subtract both outside angles from $180 degree$ to get $angle P A B = 78 degree$. The three parts from left to right are $34 degree, 78 degree, 68 degree$. As a check, $angle A P B = 68 degree$, so triangle $P A B$ has the same three angle sizes.

#worked[Use the rule backward][
  A line through $A$ makes an angle of $68 degree$ with $A B$ on the side of that chord opposite $P$. We know $angle A P B = 68 degree$. Is the line tangent?

  The true tangent ray in that half-plane must make exactly that angle with $A B$. Only one ray on that side has the given angle. The proposed line therefore contains the true tangent ray and must be the tangent.
]

== Where two chords cross

Suppose chords $A B$ and $C D$ cross inside the disk at $P$. We want $x = angle A P C$. Mark the arcs between $A,C$ and between $B,D$ that face the angle and its vertically opposite angle. Call their degree measures $u$ and $v$.

#plate[
  #image("../art/circles-inside-angle.svg", width: 81%, alt: "AB and CD meet at P inside the disk. The desired angle APC is an exterior angle of triangle APD. Its two remote angles intercept arcs AC and BD.")
][Draw $A D$ to turn the question into an exterior-angle calculation.]

The angle at $D$ of triangle $A P D$ is $u/2$, since its sides point to $A$ and $C$. Its angle at $A$ is $v/2$. An exterior angle equals the sum of the other two interior angles by the triangle angle sum. Thus
$ x = u/2 + v/2 = (u+v)/2. $
For facing arcs of $80 degree$ and $124 degree$ the angle is $102 degree$. Its neighbor at the crossing is $78 degree$.

#worked[Use the other pair of arcs][
  If the two chords meet perpendicularly, $x = 90 degree$. The facing arcs sum to $180 degree$. Suppose one measures $65 degree$. The other must measure $115 degree$.

  The two arcs left over also sum to $180 degree$, since all four make $360 degree$. This agrees with the neighboring right angle. Individual arcs need not be equal.
]

== Where two secants meet outside

From an exterior point $P$ one ray meets the circle first at $A$ and then at $B$. Another meets it first at $C$ and then at $D$. Let $u$ be the near arc $A C$ between the rays, and $v$ the far arc $B D$.

#plate[
  #image("../art/circles-outside-angle.svg", width: 94%, alt: "Two rays from exterior point P contain points PAB and PCD in order. Joining A to D gives triangle PAD with an exterior angle BAD.")
][The far arc gives the exterior angle at $A$. The near arc gives the interior angle at $D$.]

The exterior angle $B A D$ is $v/2$. It equals the sum of the angle $x$ at $P$ and the angle $u/2$ at $D$ of triangle $P A D$. Hence $v/2 = x + u/2$, or
$ x = (v-u)/2. $
The subtraction arises because the angle we want is now one of the two remote angles. When in doubt about the sign, draw the extra chord.

#practice[
+ A tangent and chord enclose the minor arc of $96 degree$. Find the angle between them for each of the two tangent rays.
+ In the tangent drawing with triangle $P A B$, change the given angles to $angle B A T = 53 degree$ and $angle P B A = 71 degree$. Find $angle U A P$ and $angle P A B$.
+ Two chords cross inside a circle. The arcs facing one angle and its vertical opposite measure $74 degree$ and $150 degree$. Find all four angles at the crossing.
+ Two secants meet at an angle of $28 degree$ outside a circle. The near arc measures $58 degree$. Find the far arc.
+ Two tangents meet outside a circle. The smaller arc between contact points measures $132 degree$. Use the quadrilateral of radii and tangents to find the exterior viewing angle. Check that half the difference between the two arcs gives the same answer.
][
+ Half of $96 degree$ gives $48 degree$ for the ray enclosing the minor arc. The opposite ray gives $180 degree - 48 degree = 132 degree$.
+ The tangent angle over $A P$ equals the angle at $B$, so $angle U A P = 71 degree$. The part between the chords is $180 degree - 71 degree - 53 degree = 56 degree$.
+ The chosen angle is $(74 degree + 150 degree)/2 = 112 degree$. Its opposite matches. The two neighboring angles are each $180 degree - 112 degree = 68 degree$.
+ If the far arc has measure $v$, then $28 degree = (v - 58 degree)/2$. Multiply by 2 and add $58 degree$ to get $v = 114 degree$.
+ The two right angles and central angle $132 degree$ leave $360 degree - 180 degree - 132 degree = 48 degree$. The major arc is $228 degree$, so half the difference is $(228 degree - 132 degree)/2 = 48 degree$.
]

= The product that stays fixed

Push a pin through a sheet of paper inside a drawn circle. Turn a straightedge about the pin. The two ends of the chord move. Even its total length can change. Yet one calculation with the two pieces gives the same result on every turn.

== Look for the pattern

Suppose the radius is 10 cm and the pin $P$ lies 6 cm from the center $O$. Along the diameter through the pin, the two distances from $P$ to the rim are $10 - 6 = 4$ and $10 + 6 = 16$ cm. Their product is 64 square centimeters.

Turn the ruler a quarter turn, so the chord is perpendicular to $O P$. Now $P$ bisects the chord. Each half measures $sqrt(10^2 - 6^2) = 8$ cm. The total has changed from 20 cm to 16 cm, but the product is again 64 square centimeters.

#plate[
  #image("../art/circles-product.svg", width: 99%, alt: "A chord AB runs through P, to the left of its midpoint M. The perpendicular OM makes two right triangles, OMP and OMB. OP has length d and OB has length r.")
][On the left name the two pieces using the midpoint. On the right compare two triangles that share $O M$.]

Take any chord $A B$ through $P$. Let $M$ be its midpoint. Call the half length $s$ and set $t = M P$. The two pieces from $P$ to the rim have lengths $s-t$ and $s+t$ in some order. Their product is $s^2 - t^2$.

Write $d = O P$. Compare the two right triangles.
$ s^2 = r^2 - (O M)^2, quad t^2 = d^2 - (O M)^2. $
Subtract and the shared term disappears. Thus
$ P A dot P B = r^2 - d^2. $
This remains true for a diameter, with $O M = 0$, and when $M = P$, with $t = 0$. The right side depends only on the radius and the pin position.

#worked[Find a hidden piece][
  Two chords cross at $P$. On one, $P A = 3$ and $P B = 12$. On the other, $P C = 4$. Since $P A dot P B = P C dot P D$, we get $3 dot 12 = 4 dot P D$. Hence $P D = 9$. The second whole chord has length $4 + 9 = 13$.
]

== Another explanation using angles

#plate[
  #image("../art/circles-cross.svg", width: 99%, alt: "The same crossing chords AB and CD are shown twice with triangles APC and DPB shaded. Arc BC gives equal angles at A and D. Arc AD gives equal angles at C and B.")
][Both shaded triangles also share equal vertical angles at $P$. Follow the matching angles before pairing any sides.]

Triangles $A P C$ and $D P B$ have matching angles. Such triangles are *similar*, meaning one can be enlarged or reduced and moved, with a possible reflection, to fit the other. To see this, match the angles at $P$ and scale until $A$ lands on $D$. The equal angles at these points now aim the remaining side lines in the same direction. Their intersection with the other ray fixes the last vertex.

Thus the ratios of corresponding sides agree. In particular,
$ (P A)/(P D) = (P C)/(P B). $
Multiplying by $P D dot P B$ gives the same product rule. Here the two radii used in the first proof are entirely out of sight.

== Move the pin outside

With $P$ outside, choose a secant with points $P,A,B$ in that order. The midpoint $M$ of $A B$ lies beyond $A$. We still use $s = A M$ and $t = P M$. This time $t > s$. The distances from $P$ are $t-s$ and $t+s$.

#plate[
  #image("../art/circles-secants.svg", width: 100%, alt: "Two secants from P meet the circle at A then B and at C then D. The first factor on each ray is the shorter outside piece. The second reaches all the way to the far rim.")
][For the upper ray multiply $P A$ by $P B$. The interior piece $A B$ by itself is not a factor.]

The product now equals $t^2 - s^2 = d^2 - r^2$ by the same right triangles. Any two such rays give
$ P A dot P B = P C dot P D. $
The signed quantity $d^2 - r^2$ is called the *power of the point* $P$ with respect to the circle. It is positive outside and zero on the rim. Inside it is negative, and our product of ordinary positive chord pieces is its absolute value.

#worked[Use the whole distance][
  Suppose $P A = 4$, $A B = 11$, and $P C = 5$. The first far point is $4 + 11 = 15$ units from $P$. Then $5 dot P D = 4 dot 15 = 60$. Thus $P D = 12$ and the part *inside* the second secant has length $C D = 12 - 5 = 7$.
]

== A tangent supplies the square

#plate[
  #image("../art/circles-square.svg", width: 96%, alt: "From an exterior point P a tangent touches at T and a secant runs through the center O. OT is perpendicular to PT. The secant points A and B lie at distances OP minus r and OP plus r from P.")
][One right triangle gives the power as a square. A diameter gives the same number as a product.]

If $P T$ is a tangent, its squared length is $(O P)^2 - r^2$ by the right angle at contact. Therefore
$ (P T)^2 = P A dot P B $
for *any* secant through the exterior point. For the previous example the tangent length is $sqrt(60) = 2 sqrt(15)$ units. It lies between the two distances 4 and 15, as its square lies between $4^2$ and $15^2$.

#practice[
+ Two chords meet at $P$. Their pieces are 6 and 8 on one, 4 and $x$ on the other. Find $x$ and the longer whole chord.
+ A point 5 cm from the center lies inside a circle of radius 13 cm. A chord through it has one piece 9 cm long. Find the other piece.
+ A secant from $P$ has outside piece 3 and inside piece 9. Find the tangent length from $P$.
+ A tangent has length 10. On a secant from the same point the outside piece measures 5. Find the inside piece. Explain why 20 alone would be the wrong answer.
+ In a circle of radius 10, could a point 6 units from the center divide a chord into pieces of 2 and 32? Check the product and then test a second condition.
][
+ The product is $6 dot 8 = 48$, so $x = 48/4 = 12$. The first chord is 14 and the second is 16, making the second longer.
+ The product is $13^2 - 5^2 = 144$ square centimeters. The other piece has length $144/9 = 16$ cm.
+ The far point is $3 + 9 = 12$ units away. The squared tangent length is $3 dot 12 = 36$, so its length is 6.
+ The whole secant distance satisfies $5 dot P B = 100$, giving $P B = 20$. This includes the 5 outside, leaving $20 - 5 = 15$ inside.
+ The product $2 dot 32 = 64$ matches $10^2 - 6^2$. But the proposed chord would be 34 units long, exceeding the diameter of 20. The product condition is necessary, and the length test rules out this pair.
]

= When two circles meet

Two posts are 10 m apart. A marker is exactly 8 m from the first and 6 m from the second. Can a drawing tell you which side of the posts it lies on? How many possible sites fit the two measurements?

Each distance condition gives a circle. The marker must belong to both. Changing the separation of the centers changes the number of possible answers.

== Move the centers together

Take two circles of radii $R$ and $r$ with $R ≥ r > 0$. Let $d$ be the distance between their centers. Start with the circles far apart and slide one toward the other.

#plate[
  #image("../art/circles-outer.svg", width: 99%, alt: "Two circles are first farther apart than the sum of their radii, then exactly that distance apart, then overlap at two crossings.")
][At outer contact, the centers and contact point line up. The distance between centers is $R + r$.]

A common point $A$ would make a triangle with sides $R,r,d$ unless all three points line up. If $d > R + r$, the two radii cannot reach. At $d = R + r$ they reach just one point, between the centers. The circles are *externally tangent*.

#plate[
  #image("../art/circles-nested.svg", width: 98%, alt: "A smaller circle is fully inside a larger one, then touches from inside. A third pair shares a center but the radii differ.")
][When one circle can fit inside the other, the difference of the radii matters.]

If $d < R - r$, even the farthest point of the smaller circle is at distance at most $d + r < R$ from the larger center. The entire small circle is inside. At $d = R - r > 0$ the circles are *internally tangent*. The point of contact lies beyond the smaller center on the line of centers.

When $d = 0$ the circles have the same center. Different radii give no common point. Equal radii give exactly the same circle and infinitely many common points.

== Why there are two crossings in between

For $R - r < d < R + r$, the nearest point of the smaller circle to the larger center is $abs(d-r)$ away. This is less than $R$. The farthest is $d + r$ away, which is greater than $R$. Travel from the nearest point to the farthest around either half of the smaller circle. The changing distance passes through $R$ on each trip.

Could there be a third crossing? Let the centers be $O,Q$. Two crossings $A,B$ satisfy $O A = O B$ and $Q A = Q B$. Hence $O Q$ is the perpendicular bisector of $A B$.

#plate[
  #image("../art/circles-common.svg", width: 91%, alt: "Two circles centered at O and Q have crossings A and B. The common chord AB is bisected at right angles by OQ at M.")
][The two crossings are reflections across the line of centers. Their distances from both centers are fixed.]

A third distinct crossing $C$ would force $O Q$ also to be the perpendicular bisector of $A C$. Reflection across that line sends $A$ to just one point, so $C$ would have to equal $B$. There are exactly two crossings.

== Locate the marker

Return to the posts $O,Q$ at distance 10. Let $A$ be a possible marker with $O A = 8$ and $Q A = 6$. The strict bounds $8 - 6 < 10 < 8 + 6$ allow two positions, one on each side.

#plate[
  #image("../art/circles-subtract.svg", width: 98%, alt: "Two arcs centered at O and Q show the two possible positions A and B of a marker. OA is 8, QA is 6, the perpendicular AM has length h and OM is x.")
][Use $O Q$ as a baseline. The perpendicular from $A$ to the baseline fixes $M$. The position $B$ is equally far below the line.]

Write $x = O M$ and $h = A M$. In this example $M$ lies between the posts since $6^2+8^2=10^2$ makes $O A Q$ a right triangle with hypotenuse $O Q$. The two right triangles formed by the perpendicular give
$ x^2 + h^2 = 64, quad (10 - x)^2 + h^2 = 36. $
Subtract the second equation from the first. The squared height cancels. Expand the remaining square to get
$ x^2 - (100 - 20x + x^2) = 28, $
so $20x = 128$ and $x = 6.4$ m. Substitute back to get $h = sqrt(64 - 6.4^2) = 4.8$ m. The two possible sites are $2 dot 4.8 = 9.6$ m apart. A third observation, such as which side of the line contains the marker, would distinguish them.

== Let the foot fall outside

When the foot falls beyond a post, use signed distances along the line of centers. Count from $O$ toward $Q$ as positive. If the foot lies at position $x$, the two horizontal distances are $abs(x)$ and $abs(d - x)$. Squaring removes the signs.

#block(breakable: false)[
#worked[An unexpected direction][
  Put the first post at 0 and the second at 4. A marker is 5 units from the first and 8 from the second. Let its perpendicular distance from the line be $h$.

  Subtract $(4 - x)^2 + h^2 = 64$ from $x^2 + h^2 = 25$. This gives $8x - 16 = -39$, hence $x = -23/8$. The foot lies $23/8$ units behind the first post. Its height is $sqrt(25 - (23/8)^2) = sqrt(1071)/8$. The sign of $x$ describes a direction along the baseline.
]
]

#practice[
+ Two circles have radii 10 and 4. Count the common points for center distances 3, 6, 9, 14, and 16.
+ Two circles of radius 5 have centers 8 units apart. Find the common chord length.
+ Two distinct circles of equal radius touch externally. What is the point of contact in relation to their centers? What changes if the centers then coincide?
+ Two posts stand 14 units apart. A point lies 13 units from the first and 15 from the second. Find the position of the perpendicular foot and the distance from the point to the baseline.
+ The posts are at 0 and $d$ with $d > 0$. A point has distances $R$ and $r$ to the two posts, respectively. Derive a formula for the signed position $x$ of its perpendicular foot.
][
+ The difference is 6 and the sum is 14. The counts are respectively 0 inside, 1 at inner contact, 2 at crossing, 1 at outer contact, and 0 apart.
+ The equal radii put the common chord halfway between the centers. Its half length is $sqrt(5^2 - 4^2) = 3$. The chord is 6 units long.
+ The contact lies between the centers at equal distances from them, hence at their midpoint. If the centers coincide, the two circles of equal radius also coincide, so every point of the circle is common.
+ Subtract the squared distances to get $x^2 - (14 - x)^2 = 169 - 225 = -56$. Then $28x - 196 = -56$, so $x = 5$ units from the first toward the second. The perpendicular distance is $sqrt(169 - 25) = 12$.
+ Subtract $(d - x)^2 + h^2 = r^2$ from $x^2 + h^2 = R^2$. This gives $2d x - d^2 = R^2 - r^2$. Division by $2d$ yields $x = (R^2 - r^2 + d^2)/(2d)$. The formula makes no assumption about which radius is larger.
]

= Rebuild the window

The curved top of a window needs replacement. The two ends $A,B$ of the arc and a mark at its highest point $T$ survived. A straight bar that fits between the ends measures 120 cm. The mark is directly above the midpoint $M$ of that bar, 20 cm higher.

#plate[
  #image("../art/circles-window.svg", width: 100%, alt: "A shallow arched pane sits over a rectangular window 120 centimeters wide. The curved top rises 20 centimeters above the bar from A to B.")
][Only the curved pane above the bar is being replaced. The opening below it belongs to a different part of the frame.]

The shop needs a center and radius for the curve, a length of flexible trim for the arc, and an estimate of the glass area. A fourth mark on an old drawing offers an independent check. Begin with an exact circular model for the three surviving marks. Ignore frame thickness.

== Find a center outside the pane

The center lies on the perpendicular through $M$. The half chord is 60 cm. Since the rise is only 20 cm, the top pane is a minor segment. For a semicircle of this width the rise would already be 60 cm. A major segment would rise still higher.

#plate[
  #image("../art/circles-radius.svg", width: 94%, alt: "The center O lies below the pane, on the perpendicular bisector MT. Triangle OMB has horizontal leg 60, vertical leg r minus 20 and hypotenuse r.")
][Follow the full radius from $O$ to $T$. Its upper 20 cm lie above the bar.]

Use $O B = r$ and $O M = r - 20$. The right triangle gives
$ (r - 20)^2 + 60^2 = r^2. $
Canceling the squared radius leaves $-40r + 400 + 3600 = 0$. Thus $r = 100$ cm. The center lies 80 cm below the bar. On a drawing with 1 cm for every 10 cm, mark $O$ exactly 8 cm below $M$ and swing a 10 cm radius. Check that the curve passes through both ends and the top mark.

== Test the fourth mark

The old drawing shows a mark $C$ at a horizontal distance 28 cm to the right of the midpoint and 16 cm above the bar. Does our reconstruction fit it?

#plate[
  #image("../art/circles-fourth.svg", width: 97%, alt: "Point N lies 28 centimeters right of the midpoint M of the chord. The fourth mark C lies 16 centimeters above N on the proposed arc.")
][To compare $C$ with the circle, measure its height from the center. The bar lies 80 cm above that center.]

#worked[Compare squared distances][
  The horizontal change from $O$ is 28 cm and the vertical change is $80 + 16 = 96$ cm. Thus
  $ (O C)^2 = 28^2 + 96^2 = 784 + 9216 = 10000. $
  The distance is exactly 100 cm, so this mark agrees. A mark just 1 cm higher would give $784 + 97^2 = 10193$, outside the proposed rim.
]

== An angle measured on the piece

The center may be beyond the edge of a small sheet of paper. The angle $A T B$ can still be measured on the pane itself. Suppose a large drawing gives $143.1 degree$ with an uncertainty of at most $0.1 degree$. This measurement will let us estimate the arc length.

#plate[
  #image("../art/circles-window-angle.svg", width: 96%, alt: "An angle of about 143.1 degrees at the top of the pane intercepts the long arc. The smaller central angle theta reaches the short arc needed for trim.")
][The inscribed angle sees the missing long arc. The trim follows the short arc through $T$.]

Doubling gives $286.2 degree$ for the major arc. Subtract from $360 degree$ to estimate the smaller turn $theta = 73.8 degree$. Then
$ L ≈ 73.8/360 dot 200 pi ≈ 128.81 "cm". $
This is a little longer than the 120 cm chord, as it should be.

Try the extreme readings $143.0 degree$ and $143.2 degree$. The *larger* inscribed angle leaves the *smaller* arc. Doubling and subtracting gives
$ 73.6 degree ≤ theta ≤ 74.0 degree. $
Thus the length lies between $73.6/360 dot 200 pi$ and $74/360 dot 200 pi$ cm. Rounding the lower end down and the upper end up gives a safe interval $128.45 < L < 129.16$ in centimeters.

#worked[Choose a strip][
  The shop allows an extra 1.5 cm for the join and offers strips 129, 130, or 131 cm long. The total is between 129.95 and 130.66 cm. The 129 cm strip is too short. The estimate does not settle the 130 cm strip. Choose 131 cm to cover the entire interval.
]

== Account for the glass

The sector area in square centimeters is $(L r)/2 = 50 L$. The triangle under the arc has base 120 cm and perpendicular height 80 cm. Its area is $120 dot 80/2 = 4800$ square centimeters. The pane therefore needs
$ S = 50 L - 4800 $
square centimeters of glass. Using the central reading before rounding gives about 1640 square centimeters. The length interval gives the wider guarantee
$ 1622.5 < S < 1658. $
The 120 by 20 bounding rectangle has area 2400 square centimeters. The pane must fit inside it, so this also checks the order of magnitude.

#practice[
+ Draw the pane with 1 cm for every 20 cm. Give the chord, rise, radius, and distance from the chord to the center on the drawing.
+ A mark lies 36 cm to the left of $M$ and 13 cm above the bar. Is it inside, on, or outside the reconstructed circle? Use squared distances.
+ A strip has been cut to exactly 130 cm. After allowing for the join, can the angle reading at $T$ alone justify using it? What is the largest arc length this strip could cover?
+ The pane will be cut from the 120 by 20 rectangle. Use the stated area bounds to give an interval for the area of waste.
+ A second window has the same 120 cm chord but a rise of 15 cm. Find the new radius. Will the old circular template work? Estimate the direction of the change before calculating.
+ A straight tool lies along the tangent to the original circle at $A$. Estimate the acute angle between the tool and the bar $A B$ using the reading at $T$. Give bounds that include the measurement uncertainty.
][
+ Divide each actual length by 20. The chord is 6 cm, the rise 1 cm, the radius 5 cm, and the center sits 4 cm below the chord. The half chord, distance to center and radius form a 3, 4, 5 right triangle.
+ The vertical change from $O$ is $80 + 13 = 93$ cm. The squared distance is $36^2 + 93^2 = 1296 + 8649 = 9945$, below $100^2$. The mark is inside.
+ With the join allowed, the maximum arc length is $130 - 1.5 = 128.5$ cm. The central estimate 128.81 cm exceeds it, and the interval extends to both sides of 128.5 cm. There is no assurance of a fit from this reading.
+ Waste is $2400 - S$. The upper pane bound gives the lower waste bound, $2400 - 1658 = 742$. The other end is $2400 - 1622.5 = 777.5$. The waste lies strictly between 742 and 777.5 square centimeters.
+ A flatter arch over the same span needs a larger circle. Substituting 15 gives $(r - 15)^2 + 60^2 = r^2$. Thus $30r = 225 + 3600 = 3825$ and $r = 127.5$ cm. The old 100 cm template bends too sharply.
+ The tangent and the bar enclose the minor arc. Its angle is half the minor arc measure, so the estimate is $73.8 degree/2 = 36.9 degree$. The bounds are $73.6 degree/2 = 36.8 degree$ and $74 degree/2 = 37 degree$. Equivalently the acute angle supplements the obtuse angle at $T$.

#plate[
  #image("../art/circles-arch-check.svg", width: 99%, alt: "Two arcs with the same span have rises of 20 and 15 centimeters. The tangent to the higher arc at A meets AB at an acute angle x.")
][The shallower dashed arc needs the larger radius. The tangent to the original arc makes angle $x$ with the bar.]
]
