#import "../press.typ": *
#show: course.with("triangles", 13, 16, [Where should you place a round stage, a balance point, and three supports on the same triangular plan?])
#start[You can use a ruler and compass, measure angles in degrees, solve linear equations, multiply fractions, and find square roots.][You will build and compare triangles, measure hidden lengths, find their centers, and design a triangular platform from just three side lengths.]

= Which sticks will close?

Find three strips of paper. Cut two to lengths of 3 cm and 5 cm. Start the third at 9 cm. Lay them edge to edge so that their ends touch, without any overlap. Can you close a triangle? Shorten the longest strip by 1 cm and try again. Then take off one more centimeter.

#plate[
  #image("../art/triangles-sticks.svg", width: 100%, alt: "A pair of sticks of lengths 3 and 5 falls short of spanning 9, lies flat along 8, and reaches above a base of 7.")
][Keep the short strips attached to opposite ends of the base. Try swinging their free ends until they touch.]

A triangle joins three points, called vertices, that do not lie on one line. The 8 cm strip fails too. The pieces meet only when all three lie flat, leaving no triangular region.

== The longest side sets the test

In triangle $A B C$, we often use $a$ for the length opposite vertex $A$. Thus $a = B C$, $b = C A$, and $c = A B$. The lowercase letter belongs to the side *across from* the matching uppercase letter.

Imagine walking from $B$ to $C$ through $A$. A bent route is longer than the straight segment, so $c + b > a$. Start at a different vertex to obtain the other two inequalities.

#idea[Triangle inequality][
  Three positive lengths can form a triangle exactly when the longest is shorter than the sum of the other two. Either shorter side passes automatically because the other two include the longest.
]

== Why passing the test is enough

Put the longest side $B C$ flat on the page. Set the compass to $c$, centered at $B$. Start with the pencil tip on segment $B C$. Its distance from $C$ is $a - c$. Swing halfway around, ending on the opposite side of $B$. The distance from $C$ is now $a + c$.

Since $b + c > a$, the start is closer to $C$ than $b$. The finish is farther away than $b$. During a smooth swing the distance must pass through $b$. At that moment the pencil tip is a possible $A$.

#plate[
  #image("../art/triangles-arcs.svg", width: 87%, alt: "Arcs of radii 4 from B and 5 from C meet on either side of a base of length 7. The two resulting triangles are mirror images.")
][Use a second arc with center $C$ and radius $b$ to catch the exact position. Here $a = 7$, $b = 5$, $c = 4$.]

The second meeting point, $A'$, gives a mirror copy. Both $B$ and $C$ are equally far from $A$ and $A'$ because the openings stayed fixed. Folding along $B C$ swaps the two choices. In fact any pair of choices must be such a pair of reflections, so there is no third one.

== A range of possibilities

If two sides measure 6 and 10 and the third length is $x$, you do not yet know which side is longest. Test both $10$ and $x$. Side 6 is shorter than 10, so it cannot be the obstacle.

#worked[Find every possible third side][
  From $6 + 10 > x$ we get $x < 16$. From $6 + x > 10$ we get $x > 4$. The combined answer is
  $ 4 < x < 16. $
  At 4 the short pieces lie along the 10. At 16 the pieces of lengths 6 and 10 lie along the third piece. Both endpoints are excluded.
]

If the lengths must be whole numbers, the possibilities are 5 through 15, including both. That gives $15 - 5 + 1 = 11$ choices. A measurement that can vary continuously has no smallest allowed value here. For example, 4.1 works, but 4.01 works too.

#practice[
+ Test the triples $(5,5,9)$, $(2,7,9)$, and $(6,13,5)$. Describe a failed attempt for each impossible triple.
+ Construct a triangle with $A B = 5$ cm, $A C = 7$ cm, and $B C = 8$ cm. Which compass openings and centers locate $A$?
+ A frame has sides of lengths 8 and 13. Find the range of the third length and count the possible integer lengths.
+ A 26 cm wire is bent into a triangle. The longest side is a whole number of centimeters. What is its greatest possible length? Give a construction that reaches it.
+ Two sticks of lengths 4 and 9 are joined at one end. While they swing, what distances between their free ends are possible if they may lie on one straight line? Compare with the triangle test.
][
+ For $(5,5,9)$, $5 + 5 = 10 > 9$, so it closes. For $(2,7,9)$, $2 + 7 = 9$ gives only a straight arrangement. For $(6,13,5)$, $6 + 5 = 11 < 13$, leaving a gap of at least 2.
+ Draw $B C$ of length 8 cm. Draw an arc centered at $B$ of radius 5 cm and an arc centered at $C$ of radius 7 cm. Either crossing works for $A$. Joining it to the endpoints completes the triangle. The openings fix both requested distances.
+ From $x + 8 > 13$ and $x < 8 + 13$ we get $5 < x < 21$. The integers run from 6 to 20, giving $20 - 6 + 1 = 15$ possibilities.
+ If the longest side is $L$, the other two total $26 - L$. We need $L < 26 - L$, so $L < 13$. The largest integer is 12, achieved by lengths 12, 7, and 7 since $7 + 7 > 12$.
+ Point in the same direction to get $9 - 4 = 5$ and opposite directions to get $9 + 4 = 13$. All distances in between occur during the swing. The interval $5 ≤ x ≤ 13$ includes the two flat cases, which the strict triangle test excludes.
]

= Read a triangle by its angles

Draw a line across your paper. Put a point $A$ above it and draw a second line through $A$ parallel to the first. Mark points $B,C$ on the first line and join them to $A$. Move $A$ along its line. One corner opens as another closes. What stays fixed?

== Transfer the turns

Lines are parallel when they stay distinct and never meet. We use the fact that a line cutting two parallels makes equal alternate interior angles. You can see the match by turning the whole drawing a half-turn around the midpoint between the two crossings. The parallels exchange places, and the cutting line lands on itself.

#plate[
  #image("../art/triangles-angle-sum.svg", width: 96%, alt: "Angles beta and gamma at B and C are copied to A by a parallel to BC. The exterior angle e is between CA and CX.")
][Greek letters $alpha, beta, gamma$ name the three interior angles at $A,B,C$. Read the angles just below the upper line.]

We can copy $beta$ and $gamma$ next to $alpha$. They fill a straight angle, proving
$ alpha + beta + gamma = 180 degree. $
Extend side $B C$ past $C$ to $X$. The exterior angle $e$ and $gamma$ also fill a straight angle. Subtracting $gamma$ gives
$ e = alpha + beta. $
Thus an exterior angle is larger than either of the two interior angles away from it. We will use that comparison to rank side lengths.

#worked[When one angle is twice another][
  An exterior angle at $C$ measures $126 degree$. The angle at $A$ is twice the angle at $B$. Let $beta = x$, so $alpha = 2 x$. Then $3 x = 126 degree$ and $x = 42 degree$. The third angle is $180 degree - 126 degree = 54 degree$. Check the sum, $84 degree + 42 degree + 54 degree = 180 degree$.
]

Use the largest angle to classify a triangle. Below $90 degree$ it is *acute*, at $90 degree$ it is *right*, and above $90 degree$ it is *obtuse*. Two angles of at least $90 degree$ would leave nothing for the third.

== Equal sides, equal angles

An *isosceles* triangle has at least two equal sides. Suppose $A B = A C$. Fold $B$ onto $C$. The fold is the perpendicular bisector of $B C$. Point $A$ lies on that fold because it is equally far from $B$ and $C$. So the angles at $B$ and $C$ land on one another and must agree.

#plate[
  #image("../art/triangles-order.svg", width: 91%, alt: "The first triangle has AB equal to AC. In the second, AC is longer than AB, and D on AC makes AD equal to AB.")
][At left, the fold passes through $A$ and midpoint $M$. At right, build a smaller isosceles triangle inside the original one.]

#worked[Which angle faces the longer side?][
  In the right-hand drawing $A C > A B$. Use the compass to mark $D$ on $A C$ with $A D = A B$. In triangle $A B D$ the base angles $angle A B D$ and $angle B D A$ agree.

  Look next at triangle $B D C$. The exterior angle $angle B D A$ is greater than $angle B C D$. And $angle A B C > angle A B D$. Thus $angle A B C > angle B C A$. The longer side faces the larger angle.
]

This works in reverse too. If two angles agree, neither opposite side can be longer. If one angle is larger, its opposite side must be longer. Equal or reversed sides would give the wrong angles.

== Combining two kinds of description

A triangle with three unequal sides is *scalene*. If all three sides agree it is *equilateral*. In an equilateral triangle all three angles agree by the fold argument, so each measures $(180 degree) / 3 = 60 degree$. It is also isosceles under our definition.

A triangle with angles $45 degree$, $45 degree$, $90 degree$ is both isosceles and right. Its longest side faces the right angle. That side in a right triangle is called the *hypotenuse*. The other two sides are the *legs*.

#practice[
+ A triangle has angles in the ratio $2:3:4$. Find them and classify the triangle by angles and by sides.
+ An isosceles triangle has an angle of $38 degree$. Find all possible triples of angles. Why are there two cases?
+ In triangle $A B C$, $A B = 7$, $B C = 10$, and $C A = 8$. List its angles from smallest to largest.
+ One exterior angle measures $115 degree$. Can one of the two nonadjacent angles be $118 degree$? Explain without finding the other angles.
+ A classmate claims the largest angle in any triangle is at least $60 degree$. Prove the claim and decide when equality occurs.
][
+ There are $2 + 3 + 4 = 9$ equal parts in $180 degree$. Each part measures $20 degree$. The angles are $40 degree$, $60 degree$, $80 degree$. All are acute and all differ, so the triangle is acute and scalene.
+ If $38 degree$ is the angle between equal sides, the others are each $(180 degree - 38 degree)/2 = 71 degree$. If it is one base angle, the other is also $38 degree$ and the third is $104 degree$. These exhaust the two roles for the given angle.
+ The opposite lengths increase from $A B$ to $C A$ to $B C$. Their opposite vertices are $C$, then $B$, then $A$. Thus $angle A C B < angle A B C < angle B A C$.
+ No. The exterior angle equals the sum of the two nonadjacent angles. With one already $118 degree$, adding a positive angle cannot produce $115 degree$.
+ Three angles below $60 degree$ would total less than $180 degree$. If the largest is exactly $60 degree$, both others have to reach $60 degree$ too. Equal opposite sides give an equilateral triangle, which attains equality.
]

= What locks a frame?

Lay four strips flat on a table and pin them together at the corners. Push one corner and the frame changes shape. Fit a fifth strip across a diagonal. Why does it stop flexing?

The diagonal makes two triangles with fixed side lengths. Our compass construction gives just one shape for each, up to a flip. They hold the frame still.

== Three reliable sets of data

Two triangles are *congruent* if slides, turns, and flips can make them fit exactly. These moves preserve every length and angle. A congruence test lets us deduce a full match from just three measurements.

#plate[
  #image("../art/triangles-locks.svg", width: 100%, alt: "One triangle has three sides marked. Another has two sides and their enclosed angle marked. The third has a side and the two angles at its ends marked.")
][S stands for a side and A for an angle. Read the middle letter carefully.]

*SSS*. All three sides match. Put one side on its partner. The two circles for the remaining sides have at most two intersections, and these are mirror choices. Flip if needed.

*SAS*. Two sides and the angle *between* them match. Line up the angle vertices and rays, flipping if necessary. The two matching lengths locate the other two vertices on those rays.

*ASA*. Two angles and the side between them match. Put the sides together. At each end the given angle fixes a ray on the chosen side of the line. Their crossing fixes the remaining vertex. With two angles and any one matching side, find the missing angle by subtraction to obtain ASA.

#worked[Read the order of the match][
  Suppose $A B = F D$, $A C = F E$, and $angle B A C = angle D F E$. Both marked sides meet at $A$ on one frame and at $F$ on the other. Start with $A$ paired to $F$. Now $B$ pairs with $D$, and $C$ with $E$.

  By SAS we write $triangle A B C ≅ triangle F D E$. Read off $B C = D E$ and $angle A C B = angle F E D$. The order tells you which lengths and angles to compare.
]

== A trap in the choice of angle

Give a builder the base $A B$, the length of a rod pivoting at $B$, and the direction of a rail through $A$. The free end of the rod must lie on the rail. Will those instructions lock the top corner?

#plate[
  #image("../art/triangles-swing.svg", width: 91%, alt: "A rod rotating at B can touch a ray from A at P or Q. BP and BQ have the same length while AP and AQ differ.")
][The dashed arc is the path of the free end. Two positions on the same ray fit the given data.]

The known angle at $A$ lies opposite the rod. This is side–side–angle, or SSA. Here the ray cuts the circle at $P$ and $Q$, giving two triangles. They have different third side lengths, hence different perimeters. Even though SSA may work in some situations, this pair rules it out as a general test.

== Measure across a stream

Place a sighting stake $B$ across from a marker $A$. Walk from $B$ along a straight baseline perpendicular to $B A$. Mark $C$, then keep going the same distance to $D$. At $D$ turn a right angle away from the stream. Stop at $E$ when you see $C$ lined up with $A$.

#plate[
  #image("../art/triangles-survey.svg", width: 86%, alt: "B, C, D are collinear and BC equals CD. A, C, E are collinear. Right angles at B and D place the two matching triangles on opposite sides of C.")
][You can reach $B,C,D,E$ on foot. Which accessible segment matches $A B$?]

#worked[Turn a sight line into a length][
  Angles $A B C$ and $E D C$ are both right angles. Angles $A C B$ and $E C D$ are vertical angles at the crossing, so they agree. The sides between those angles, $B C$ and $D C$, match by construction. By ASA, $triangle A B C ≅ triangle E D C$. Thus $A B = E D$.

  If $E D = 12.6$ m, then the marker is 12.6 m from the stake. This includes any dry ground between the markers and the water.
]

#practice[
+ In triangles $K L M$ and $R S T$, $K L = R T$, $L M = T S$, and $K M = R S$. Write the congruence with the letters in matching order. Which angle matches $angle K M L$?
+ Would two angles of $35 degree$ and $75 degree$ and a 7 cm side opposite the $35 degree$ angle determine a triangle up to congruence? Explain.
+ In the stream construction, $E D = 16.4$ m. The marker and stake stand 1.3 m and 2.1 m back from their respective water edges along $A B$. Find the water width along that line.
+ A surveyor accidentally takes $C D$ longer than $B C$. Which line of the proof fails? Do the matching angles still hold?
+ Construct two triangles with the same angles but different perimeters.
][
+ At $K$ the sides $K L$ and $K M$ meet, so its partner is the meeting point of $R T$ and $R S$, namely $R$. Then $L$ pairs with $T$ and $M$ with $S$. By SSS, $triangle K L M ≅ triangle R T S$, so $angle K M L$ matches $angle R S T$.
+ Yes. The remaining angle is $180 degree - 35 degree - 75 degree = 70 degree$. The 7 cm side lies between the angles of $75 degree$ and $70 degree$. Use ASA.
+ Congruence gives $A B = 16.4$ m. The two dry parts total $1.3 + 2.1 = 3.4$ m. The water spans $16.4 - 3.4 = 13.0$ m.
+ The right angles still agree and the angles at $C$ remain vertical angles if the sighting is accurate. But $B C = D C$ fails. Without equal included sides the ASA argument does not apply.
+ Construct an equilateral triangle of side 3 cm and another of side 5 cm, using equal compass openings at both ends of each base. All angles measure $60 degree$, but the perimeters are 9 and 15 cm.
]

= Divide land by area

A triangular field has a gate at $A$. Two growers want plots in the ratio #box[$2:3$], each with access to the gate. They can run one straight fence from $A$ to the opposite side. Where should the fence end?

== Choose the base to suit the question

Choose any side as a base of length $b$. The *altitude* from the opposite vertex is the perpendicular segment to the line of that base. Its length is the height $h$. The foot of the altitude can lie outside the side.

#plate[
  #image("../art/triangles-height.svg", width: 99%, alt: "In one triangle the perpendicular from A meets segment BC at H. In an obtuse triangle H lies beyond C on the extended base.")
][At right, extend $B C$ to find the height. The base length remains $B C$.]

Two copies of a triangle placed together by a half-turn around the midpoint of a sloping side form a parallelogram of base $b$ and height $h$. Enclose it in a rectangle by filling the gaps at the two sloping ends. Those two gaps together make a rectangle as high as the original, with width equal to the sideways shift. Subtract this extra area and the parallelogram has area $b h$. One copy therefore has area
$ [A B C] = (b h)/2. $

Square brackets mean area. We use $[A B C]$ for the same region regardless of which vertex we name first. Lengths in meters give areas in square meters.

== What cancels in an area ratio?

Put $D$ between $B$ and $C$. The two triangles have bases $B D$ and $D C$ but the same height from $A$. Both use the perpendicular distance to line $B C$, even when one base needs extending.

#plate[
  #image("../art/triangles-ratio.svg", width: 93%, alt: "D divides BC into lengths 4 and 6. Triangles ABD and ADC use the same perpendicular height AH.")
][Consider the bases as shares of one length. Both areas use the same multiplier $h/2$.]

#worked[Place the dividing fence][
  Write the two areas as $[A B D] = (B D dot h)/2$ and $[A D C] = (D C dot h)/2$. Dividing cancels the common factor $h/2$, leaving
  $ ([A B D])/([A D C]) = (B D)/(D C). $
  For a 10 m side, split it into five equal parts. Give $B D$ two parts, or 4 m, and $D C$ three parts, or 6 m. The ratio of areas is $4/6 = 2/3$. You never needed to measure $h$.
]

If the field covers $85 "m"^2$, the plots receive $2/5$ and $3/5$ of the total, or $34 "m"^2$ and $51 "m"^2$. The fraction $2/3$ compares the smaller plot with the larger one. It would be the wrong multiplier for the entire area.

A *median* joins a vertex to the midpoint of the opposite side. Its two base pieces are equal, so it divides the area equally. A median need not be perpendicular to the base. Think of the fence when $A$ is far off to one side.

== A second way to keep area fixed

This time keep the entire base $B C$ and move the top corner along a parallel line. What happens to the area when the top corner slides past the end of the base?

#plate[
  #image("../art/triangles-slide.svg", width: 97%, alt: "Vertices A, P and Q on one line form three triangles on a common base BC parallel to that line.")
][Every altitude measures the gap between the same two parallel lines.]

The gap is constant. Two perpendiculars between parallel lines form opposite edges of a rectangle, so they have equal length. It follows that $[A B C] = [P B C] = [Q B C]$, although the triangles can have quite different side lengths. We will use this equality to turn a parallel line into a ratio of lengths.

#practice[
+ A triangle has base 16 cm and area $72 "cm"^2$. Find the corresponding height.
+ In triangle $A B C$, $D$ lies between $B$ and $C$ with $B D = 7$ and $D C = 5$. If $[A B D] = 49$, find $[A D C]$ and the total area.
+ A 27 m side is to be split so that the piece at $B$ supports a plot twice as large as the piece at $C$. How far is the cut from $B$?
+ A point $P$ lies on the same side of line $B C$ as $A$. You know $[P B C] = [A B C]$. If $P ≠ A$, prove that $A P$ is parallel to $B C$. What changes if you drop the same-side condition?
+ A median is also an altitude. Prove the triangle is isosceles using a congruence test.
][
+ Set $(16 h)/2 = 72$. Since $8 h = 72$, the perpendicular height is 9 cm.
+ The areas are in ratio $7:5$. One share is $49/7 = 7$, so $[A D C] = 5 dot 7 = 35$. The whole area is $49 + 35 = 84$.
+ With a common height, the base pieces must be in ratio $2:1$. Each share is $27/3 = 9$ m. The cut belongs $2 dot 9 = 18$ m from $B$.
+ Cancel the common factor $(B C)/2$ from the area equality. The heights are equal. Equal perpendicular steps to the same side of a line end on a parallel line, so $A P$ is parallel to $B C$. Without the side condition, $P$ can be on a second parallel on the other side. Then $A P$ crosses $B C$ or its extension.
+ Let the median $A M$ meet $B C$ at right angles. We have $B M = M C$, a shared side $A M$, and equal included right angles. By SAS, $triangle B M A ≅ triangle C M A$. Corresponding sides give $A B = A C$.
]

= The shape inside a parallel cut

A small triangular panel and a large one have matching angles. Could one side have grown by a factor of 2 while another grew by a factor of 3? To answer this, we first cut a triangle with a parallel line. Two different area comparisons will force the side lengths into step.

== Compare the pieces on the sloping sides

Choose $D$ between $A$ and $B$. Draw a line through $D$ parallel to $B C$, meeting $A C$ at $E$. Join $B$ to $E$ and $C$ to $D$. Focus on the triangles with base $D E$.

#plate[
  #image("../art/triangles-parallel.svg", width: 90%, alt: "DE is parallel to BC. Lines BE and CD help compare triangles BDE and CDE on the same base DE.")
][The triangles $B D E$ and $C D E$ overlap. Trace each separately. Their opposite vertices lie on one parallel to $D E$.]

The shared base and equal heights give $[B D E] = [C D E]$. Now use $A D$ and $D B$ as bases for triangles whose common vertex is $E$. Then switch to bases $A E$ and $E C$ with common vertex $D$. The two area ratios coincide.
$ (A D)/(D B) = ([A D E])/([B D E]) = ([A D E])/([C D E]) = (A E)/(E C). $

For example, if the cut divides $A B$ in the ratio $2:3$, it divides $A C$ in the same ratio, starting from $A$ each time. In each case the top piece is $2/5$ of the whole side.

#worked[From part-to-part to part-to-whole][
  Suppose $(A D)/(D B) = (A E)/(E C) = t$. Then $A D = t dot D B$ and $A B = (t + 1) dot D B$. Dividing gives $(A D)/(A B) = t/(t + 1)$. The same calculation on the other side gives $(A E)/(A C) = t/(t + 1)$.
]

== Bring the base into the comparison

We still need to compare $D E$ with $B C$. Draw $E G$ parallel to $A B$ with $G$ on $B C$.

#plate[
  #image("../art/triangles-parallel-scale.svg", width: 98%, alt: "Left, matching angles in ADE and ABC. Right, a line from E parallel to AB meets BC at G, making BDEG a parallelogram.")
][The new cut starts at a different corner. Read the proportions first from $C$, then from the opposite ends.]

From corner $C$, the cut $E G$ gives $(C E)/(C A) = (C G)/(C B)$. Take each fraction away from 1 to obtain $(A E)/(A C) = (B G)/(B C)$. The quadrilateral $B D E G$ is a parallelogram, so $B G = D E$. To check this last fact, its diagonal $B E$ gives two triangles with equal alternate interior angles at the ends of their shared side. They match by ASA.

The parallel cut produces matching angles. The same scale factor appears on *all three* sides, so we have
$ (A D)/(A B) = (A E)/(A C) = (D E)/(B C). $

== Why two angles are enough

Triangles with matching angles and proportional corresponding sides are *similar*. For the angle–angle test, or *AA*, match two angles. The third angles then match by the angle sum.

Put matching top corners together. Lay the shorter of a pair of corresponding sides along the longer one, with both triangles on the same side of the line.

If those sides coincide, ASA gives congruence and the scale factor is 1. Otherwise the other end of the short side is a point $D$ inside the long one. The matching base angles force the short triangle’s third side to run parallel to the long triangle’s base. The cut we just studied then gives all three length ratios. This proves AA.

#plate[
  #image("../art/triangles-match.svg", width: 98%, alt: "Triangles ABC and DEF have matching marked angles. AB is 4, BC is 6, CA is 5. DE is 6 and EF is 9.")
][Match the angle marks before matching lengths. Which side corresponds to $A C$?]

#worked[Choose a direction for the scale factor][
  The marks give $triangle A B C ∼ triangle D E F$. Going from the first triangle to the second, the scale factor is $(E F)/(B C) = 9/6 = 3/2$. Check with $6/4 = 3/2$ on the left sides. Now $D F = 5 dot (3/2) = 7.5$. To go back, multiply by $2/3$.
]

== Using lengths to recognize a parallel

If $D$ and $E$ divide their sides in the same fraction from $A$, draw the true parallel through $D$. Its meeting point with $A C$ must lie at that same fraction. There is only one such point on segment $A C$, so it must be $E$. This proves the converse of the parallel-cut rule.

The word “corresponding” matters. If one length is measured from $A$ and the other from $C$, equal fractions might describe points on opposite ends of their sides. Mark each starting corner on the drawing.

== A test when angles are missing

Two triangles have side lengths 6, 10, 12 and 9, 15, 18. Before reaching for a protractor, compare the three ratios in the same direction.
$ 6/9 = 10/15 = 12/18 = 2/3. $

Cut the larger triangle with a parallel line two thirds of the way along each side from one corner. The small triangle at that corner is similar to the large one. Its three sides measure 6, 10, 12. So by SSS congruence it matches the first triangle exactly. That makes our original triangles similar.

#idea[Similarity from sides][
  The argument works whenever all three pairs of corresponding lengths share one ratio. With just two proportional pairs you also need the included angles to match. Make the same parallel cut. The small triangle then matches the first by SAS congruence. If the scale factor is 1 in either test, use congruence directly.
]

#practice[
+ In the first picture $A D = 6$, $D B = 9$, and $A E = 8$. Find $E C$ and $A C$.
+ A parallel cut gives $A D = 5$ and $A B = 8$. If $B C = 20$, find $D E$. Then find the perimeter of the smaller triangle if $A C = 16$.
+ In $triangle R S T ∼ triangle Z X Y$, $R S = 10$, $S T = 14$, and $X Y = 21$. Find $Z X$. Does the order of the letters affect the computation?
+ Points $D,E$ are on $A B,A C$ respectively. You know $A D = 4$, $D B = 6$, $A E = 10$, and $E C = 15$. Decide whether $D E$ is parallel to $B C$. Give a proof.
+ A student writes $(A D)/(D B) = (A E)/(A C)$ for a parallel cut inside a triangle. Explain the mismatch and show why this equality can never hold for an interior cut.
][
+ The parts obey $6/9 = 8/(E C)$. Multiply through to get $6 dot E C = 72$, so $E C = 12$. The whole side is $A C = 8 + 12 = 20$.
+ Multiply each full length by $5/8$. Then $D E = 20 dot (5/8) = 12.5$ and $A E = 16 dot (5/8) = 10$. The smaller perimeter is $5 + 12.5 + 10 = 27.5$.
+ $S T$ matches $X Y$, so the factor from the first to the second is $21/14 = 1.5$. Side $R S$ matches $Z X$, giving $Z X = 1.5 dot 10 = 15$. The order specifies these matches. Pairing $R S$ with $X Y$ would use the wrong sides.
+ From $A$ the fractions are $4/(4 + 6) = 2/5$ and $10/(10 + 15) = 2/5$. The true parallel through $D$ has to meet $A C$ at that fraction, hence at $E$. The lines are parallel.
+ The left ratio compares two pieces while the right compares a piece to the whole. In fact $(A E)/(A C) = (A D)/(A B)$. Since $D B < A B$ and $A D > 0$, dividing by $D B$ gives a strictly larger value.

#plate[
  #image("../art/triangles-three-matches.svg", width: 88%, alt: "Triangles RST and ZXY in problem 3 with matching angle marks. The bases are 14 and 21 and the left sides are 10 and 15.")
][Check problem 3 by reading both ratios in the same direction. The angle pairs show which sides to use.]
]

= The shadow and the scale drawing

A vertical post casts a 4 m shadow. At the same time a tall pole on the same level patch of ground casts a 12 m shadow. The post measures 3 m. Without climbing the pole, determine its height. Which details of the situation make the measurement possible?

== Make a model before writing a proportion

Treat the light rays hitting the two tops as parallel. Assume the post and pole are both perpendicular to the same horizontal plane. View each triangle in a vertical plane along the shadow. Its base runs from the foot to the shadow tip.

#plate[
  #image("../art/triangles-shadows.svg", width: 100%, alt: "Two right triangles have parallel sloping rays and horizontal bases. A 3-meter post casts a 4-meter shadow and the tall pole casts a 12-meter shadow.")
][The light direction fixes the acute angle at each shadow tip. The two upright objects supply right angles.]

#worked[How high is the pole?][
  By AA the triangles are similar. From post to pole, the base multiplies by $12/4 = 3$. The height must multiply by the same factor, giving $H = 3 dot 3 = 9$ m.

  Check the height-to-shadow ratios. We have $9/12 = 3/4$. Adding the difference between shadow lengths to the post height would give 11 m, which fails this check.
]

If the objects lean differently, the right-angle match fails. If one shadow is measured much later, the light direction may change. The drawing tells you what to check in the field.

== What if the shadow ends are fuzzy?

A second survey uses a pole of known height 1.8 m. Its shadow ends somewhere between 2.0 m and 2.4 m. The building shadow measures between 11 m and 12 m. Keep the same ideal model but allow each reading to vary through its interval.

#worked[Find bounds instead of guessing a decimal][
  If the building shadow is $s$ and the pole shadow is $p$, then $H = (1.8 s)/p$. Increasing $s$ raises the estimate. Increasing $p$ lowers it. The smallest possible value uses $s = 11$ and $p = 2.4$. The largest uses $s = 12$ and $p = 2$.
  $ (1.8 dot 11)/2.4 = 8.25 quad "and" quad (1.8 dot 12)/2 = 10.8. $
  Thus the model and the readings place the height between 8.25 and 10.8 m. A sharper reading of the short shadow would be especially useful.
]

== Area has two directions to grow

On a scale drawing, multiplying every length by $k$ multiplies the perimeter by $k$. To see what happens to area, drop matching perpendicular heights. The smaller right triangles at corresponding vertices have a common acute angle size and matching right angles. So the heights also scale by $k$.

#plate[
  #image("../art/triangles-area-scale.svg", width: 98%, alt: "The second triangle has twice the base and height. Segments between its midpoints divide it into four copies of the smaller one.")
][Every little triangle at right has the same three side lengths as the original. The midpoint cuts halve the corresponding sides.]

The new area is $(k b dot k h)/2 = k^2 (b h)/2$. At scale $1:50$ a model has lengths $1/50$ of the real lengths and areas $1/2500$ of the real areas.

#block(breakable: false)[
#worked[Read an architect’s model][
  A triangular region on that model covers $120 "cm"^2$. Its actual area is
  $ 120 dot 50^2 = 300000 "cm"^2. $
  One square meter contains $100 dot 100 = 10000$ square centimeters. Dividing by 10000 gives the real area, $30 "m"^2$. Check by changing units first. On the model the area is $0.012 "m"^2$. The factor of 2500 again gives $30 "m"^2$.
]
]

== Cut a panel into equal areas

Across triangle $A B C$, mark points $D,E$ the same fraction $k$ of the way from $A$ along the sides. Join them. The parallel-cut rule gives $triangle A D E ∼ triangle A B C$.

#plate[
  #image("../art/triangles-slice.svg", width: 93%, alt: "A parallel cut 60 percent of the way along both sides leaves 36 percent of the area above and 64 percent below.")
][The top triangle is 60% as wide and 60% as high. The lower piece gets all the area left over.]

#worked[Place a cut for half the panel][
  We need $k^2 = 1/2$. Take the positive square root to get $k = sqrt(1/2) ≈ 0.7071$. Mark about 70.7% of each sloping edge from the top. A cut at the midpoint would leave only $(1/2)^2 = 1/4$ of the panel above it.
]

== Return to the stream

In the earlier stream construction, we walked the same distance from $B$ to $C$ as from $C$ to $D$. That made the hidden distance agree with a length we could measure. If the ground runs out before we get that far, choose a shorter $C D$.

#plate[
  #image("../art/triangles-survey-slide.svg", width: 89%, alt: "The original survey includes D and E. New points D prime and E prime halfway to C give a smaller right triangle.")
][Slide $D$ halfway toward $C$. The new perpendicular at $D'$ meets the sight line at $E'$. Compare the two right triangles on this side.]

The two right angles and the matching angles at $C$ give AA. Since $C D'$ is half $B C$, $D' E'$ is half $A B$. Multiplying an observed $D' E'$ by 2 also doubles any error in that reading.

#practice[
+ A vertical 2 m stick casts a shadow 1.6 m long. A nearby tree casts a 9.6 m shadow at that time. Under the model, how high is the tree?
+ The stick’s shadow may actually be anywhere from 1.5 m to 1.7 m. Keep the other readings fixed. Give bounds on the tree height, rounding outward to the nearest tenth of a meter.
+ In the stream survey, $B C = 12$ m, $C D = 9$ m, and $D E = 10.5$ m. Both perpendiculars and the sight line are accurate. Find $A B$ without assuming congruence.
+ Two similar triangles have areas 27 and 75. Find the ratio of their perimeters, smaller first.
+ A parallel cut should leave 19% of the area below the cut and the rest in the top triangle. What fraction of each side should you mark from the top?
][
+ The shadow scale factor is $9.6/1.6 = 6$. Multiply the height by 6 as well. The tree is $2 dot 6 = 12$ m high under the model.
+ Use $H = (2 dot 9.6)/p$ for stick shadow $p$. At $p = 1.7$ the height is about 11.294 m. At $p = 1.5$ it is 12.8 m. Rounding the lower bound down gives $11.2 ≤ H ≤ 12.8$ in meters. A lower bound of 11.3 would exclude an allowed value.
+ The right angles at $B,D$ and the vertical angles at $C$ give AA similarity. From $E D C$ to $A B C$ the scale factor is $(B C)/(D C) = 12/9 = 4/3$. Thus $A B = 10.5 dot (4/3) = 14$ m.
+ The area ratio is $27/75 = 9/25$. Its positive square root $3/5$ is the length factor. Adding matching sides preserves that ratio, so the perimeter ratio is #box[$3:5$].
+ The top triangle must occupy $100% - 19% = 81%$ of the area. The side fraction is $sqrt(0.81) = 0.9$. Mark nine tenths along each side from the top.
]

= Three sizes of one right triangle

Draw a right triangle with its longest edge on the bottom. From the square corner draw the altitude to that longest edge. You get two smaller right triangles. Cut them apart. Try to put the smaller one on top of the larger so that two sides lie along two edges. Which corners go together?

== Match the angles before the letters

In triangle $A B C$ let the right angle be at $A$. The altitude $A H$ splits the hypotenuse $B C$ into $B H = p$ and $H C = q$. Write $A H = h$ and keep the usual names $a = B C$, $b = A C$, and $c = A B$.

#plate[
  #image("../art/triangles-projections.svg", width: 99%, alt: "Altitude AH cuts the hypotenuse BC of right triangle ABC into p and q. Angle marks pair each acute angle with one at the top.")
][In the large triangle $A$ is the right angle. In each smaller one the right angle is at $H$.]

The left triangle shares the angle at $B$ with the large triangle. Their right angles also match. The right-hand triangle shares the angle at $C$ with the large one. By AA,
$ triangle A B C ∼ triangle H B A ∼ triangle H A C. $

Follow the letters in the two small triangles. The pair $H B$, $H A$ in the first corresponds to $H A$, $H C$ in the second. So
$ p/h = h/q quad "and hence" quad h^2 = p q. $
The height $sqrt(p q)$ is called the *geometric mean* of the two pieces. It is the positive number that makes those two ratios agree.

== Two more ratios give a famous identity

Match the large triangle to the left triangle. The ratio of their hypotenuses is $a/c$. The ratio of the corresponding sides $A B$ and $H B$ is $c/p$. These must agree. The right-hand pair works the same way.

#plate[
  #table(columns: 3,
    [Match with $A B C$], [Equal ratios], [After multiplying],
    [$H B A$], [$a/c = c/p$], [$c^2 = a p$],
    [$H A C$], [$a/b = b/q$], [$b^2 = a q$])
][The hypotenuse changes from $a$ to $c$ on the left and to $b$ on the right.]

Add the two equations in the last column. Since $p + q = a$, we obtain the *Pythagorean theorem* in the form
$ b^2 + c^2 = a q + a p = a(q + p) = a^2. $
The two shorter sides play identical roles. The hypotenuse must stand alone on the other side of the equation.

#worked[Rebuild a triangle from its two pieces][
  A right triangle has $p = 9$ cm and $q = 16$ cm. Its hypotenuse measures $9 + 16 = 25$ cm. Its altitude has length $sqrt(9 dot 16) = 12$ cm. The legs are
  $ c = sqrt(25 dot 9) = 15, quad b = sqrt(25 dot 16) = 20. $
  Check with area. Taking the legs as base and height gives $(15 dot 20)/2 = 150 "cm"^2$. Using the hypotenuse and altitude gives $(25 dot 12)/2$, also $150 "cm"^2$.
]

== Does the equation guarantee a right angle?

Suppose three lengths satisfy $b^2 + c^2 = a^2$. Build a new triangle with a right angle between legs $b$ and $c$. By the theorem, its hypotenuse has length $sqrt(b^2 + c^2) = a$. The given triangle matches the new one by SSS, so the given triangle also has a right angle. This proves the converse.

== Two useful shapes

#plate[
  #image("../art/triangles-special.svg", width: 99%, alt: "An isosceles right triangle with unit legs. An equilateral triangle with sides two split by the altitude into two 30–60–90 triangles.")
][The left drawing comes from half a square. On the right, fold the equilateral triangle in half.]

In a right triangle with one $45 degree$ angle, the other acute angle is also $45 degree$, so the legs agree. Taking each leg as 1 gives a hypotenuse of $sqrt(1^2 + 1^2) = sqrt(2)$. Every triangle of that shape scales from these lengths.

An equilateral triangle of side 2 has three $60 degree$ corners. Its symmetry fold halves the top angle and the base, forming two right triangles. In either half, the side opposite $30 degree$ has length 1 and the hypotenuse has length 2. The remaining leg is $sqrt(2^2 - 1^2) = sqrt(3)$. Sides opposite $30 degree$, $60 degree$, and $90 degree$ are therefore in the ratio $1:sqrt(3):2$.

#practice[
+ The legs of a right triangle measure 9 and 12. Find the hypotenuse. Use the area in two ways to find the altitude to it.
+ The altitude divides a right triangle’s hypotenuse into lengths 4 and 5. Find the altitude and both legs in exact form.
+ Decide whether a triangle with side lengths 8, 15, and 17 is right. Identify its largest angle by naming the side it faces.
+ An equilateral triangle has side length 10. Find its height and area without using a decimal.
+ In a right triangle suppose the altitude to the hypotenuse is also a median. Prove the legs are equal in two ways.
][
+ The hypotenuse is $sqrt(9^2 + 12^2) = sqrt(225) = 15$. Equating twice the areas gives $15 h = 9 dot 12 = 108$. Hence $h = 108/15 = 7.2$.
+ Here $a = 4 + 5 = 9$. The altitude is $sqrt(4 dot 5) = 2 sqrt(5)$. The leg beside the 4 is $sqrt(9 dot 4) = 6$. The other leg is $sqrt(9 dot 5) = 3 sqrt(5)$. Their squares total $36 + 45 = 81$.
+ The longest side is 17, and $8^2 + 15^2 = 64 + 225 = 289 = 17^2$. By the converse, the angle facing the side of length 17 measures $90 degree$. The other two angles are smaller.
+ The height splits the base into two lengths of 5. Its length is $sqrt(10^2 - 5^2) = sqrt(75) = 5 sqrt(3)$. The area is $(10 dot 5 sqrt(3))/2 = 25 sqrt(3)$ square units.
+ The median gives $p = q$. Then $c^2 = a p = a q = b^2$, so the positive lengths agree. Alternatively the two smaller triangles share the altitude, have equal half-bases, and have equal included right angles. SAS congruence gives equal hypotenuses, the legs of the original triangle.
]

= A circle through the corners

Three supports will stand at the corners of a triangular platform. A rotating arm should reach each support with exactly the same extension. Where could its pivot lie? Try placing it before drawing a circle. A guess near the middle may miss all three.

== The line of possible pivots

First deal with just two supports $B,C$. Fold $B$ onto $C$. The crease meets $B C$ at its midpoint $M$ and at a right angle. It is the *perpendicular bisector* of $B C$. Every point on it stays still in the fold and is equally far from the two supports.

#plate[
  #image("../art/triangles-bisectors.svg", width: 94%, alt: "Crossed arcs from B and C locate two points on the perpendicular bisector. A point T farther along the bisector is also equally far from B and C.")
][Use equal compass openings greater than half of $B C$. Draw the line joining the two arc crossings, then extend it.]

#worked[Why no other pivot works][
  Suppose $T B = T C$. If $T$ lies on the base line, it must be $M$. Otherwise compare triangles $T B M$ and $T C M$. Side $T M$ is shared, $B M = M C$, and the two distances agree. By SSS, the adjacent angles at $M$ are equal. They fill a straight angle, so each is $90 degree$. Thus $T$ lies on the perpendicular bisector.
]

Equal distance is now a two-way test. We can seek the intersection of two such lines.

== Find all three distances at once

Construct the perpendicular bisector of $B C$ and then that of $A B$. Call their crossing $O$. The bisectors must meet. If they were parallel, the original lines perpendicular to them would have the same direction. But $A B$ and $B C$ meet at $B$ and are distinct.

#plate[
  #image("../art/triangles-circumcircle.svg", width: 87%, alt: "Two perpendicular bisectors meet at O. Radii connect O to the three vertices of ABC.")
][Open your compass to $O A$. A circle with center $O$ passes through all three supports.]

One bisector gives $O B = O C$, the other $O A = O B$. Hence $O A = O C$, so $O$ lies on the third bisector as well. Lines that pass through one common point are called *concurrent*. We have proved concurrency of the three perpendicular bisectors.

The unique circle through the corners is the *circumcircle*, its center $O$ is the *circumcenter*, and its radius is the *circumradius* $R$. A pivot equally far from all three supports has to be $O$. There is still a practical issue. Is $O$ on the platform?

== A pivot outside the triangle

Take an isosceles triangle of base 12 and height 3. Its top vertex $A$ is right above the midpoint $M$. The perpendicular bisector of $B C$ tells us the center is on line $A M$. We can test a position below $M$.

#plate[
  #image("../art/triangles-centers.svg", width: 99%, alt: "On the left an isosceles triangle has height 3 and half-base 6, with O below the base. On the right ABC forms half a rectangle and the diagonal midpoint is O.")
][At left, the proposed radius $O A$ includes the height 3 and the extra distance $t$. At right, make a second triangle by a half-turn about $O$.]

#worked[Find the extra distance][
  Put $O$ a distance $t$ below $M$. By Pythagoras in triangle $O M B$, we have $O B^2 = 6^2 + t^2$. For equal radii we need
  $ (3 + t)^2 = 36 + t^2. $
  Expanding gives $9 + 6 t + t^2 = 36 + t^2$. Cancel $t^2$ to obtain $t = 27/6 = 4.5$. The radius is $3 + 4.5 = 7.5$. By symmetry $O C$ has that length too. This checks our proposed position. The only pivot is outside the triangle.
]

== What happens at a right angle?

In the right-hand drawing, let $A$ be the right angle and $O$ the midpoint of $B C$. Rotate $A$ halfway around $O$ to get $D$. The half-turn exchanges $B,C$ and takes each edge of $A B D C$ onto a parallel opposite edge. With one right angle this makes a rectangle.

Its diagonals $B C$ and $A D$ have the same length. To see why, compare triangles $B A C$ and $A B D$. Side $A B$ is shared, $A C = B D$ by the turn, and the included angles are right angles. Use SAS. Each diagonal is bisected at $O$ by construction, so $O A = O B = O C$. The hypotenuse midpoint is the circumcenter, and $R$ is half the hypotenuse. Thus the hypotenuse is a *diameter*, a segment through the center joining two points of the circle.

== Predict the pivot position

Keep an isosceles triangle’s base fixed and raise its top vertex. When does the center move onto the platform? Let the half-base be $m$ and the height be $h$. Measure the center’s position $y$ along the symmetry line from the midpoint toward the top. A negative value places it below the base.

The squared distances to the top and to a base corner must agree. Use squares so the calculation works on either side of the base.
$ (h - y)^2 = m^2 + y^2. $
Expand the left side, cancel $y^2$ on both sides, and divide by $2 h$. This gives
$ y = (h^2 - m^2)/(2 h). $

For $h < m$ the center is outside. It reaches the midpoint at $h = m$ and lies inside when $h > m$, since the positive value of $y$ stays below $h/2$. Try $h = 3$ and $m = 6$ to check the earlier answer. You get $y = -4.5$, placing the pivot 4.5 units below the base.

#practice[
+ The perpendicular bisectors of $A B$ and $A C$ meet at $O$. Explain why constructing the third bisector is a useful check.
+ Find the circumradius of a right triangle with legs 7 and 24.
+ An isosceles triangle has base 16 and height 4. Look below the base for its circumcenter. How far below is it? Find the radius.
+ Another isosceles triangle has base 10 and height 5. Find the center and radius. Explain using two different ideas from this lesson.
+ A point $P$ on a circle is joined to both ends of a diameter $B C$. Assume $P$ differs from those ends. Use two isosceles triangles with vertex at the center to show that $angle B P C$ is a right angle.
][
+ From $O A = O B$ and $O A = O C$ we get $O B = O C$. The two-way test puts $O$ on the perpendicular bisector of $B C$. A miss in the drawing signals a construction error.
+ The hypotenuse is $sqrt(7^2 + 24^2) = sqrt(625) = 25$. The radius is half, or 12.5.
+ The half-base is 8. For distance $t$ below the base, $(4 + t)^2 = 8^2 + t^2$. Then $16 + 8 t = 64$ and $t = 6$. The radius is $4 + 6 = 10$.
+ The base midpoint is 5 from either end and 5 from the top vertex, so it is the center and $R = 5$. Also the altitude forms two isosceles right triangles with legs 5. Their top angles are each $45 degree$. The whole top angle is right, so the midpoint theorem for the hypotenuse applies.
+ Write $O$ for the center on $B C$. In $O B P$ the angles at $B$ and $P$ agree because $O B = O P$. Call each $x$. In $O C P$, let each base angle be $y$. Then triangle $B P C$ has angles $x$, $y$, and $x + y$. The total gives $2(x + y) = 180 degree$. Thus $angle B P C = x + y = 90 degree$.
]

= Fit a circle inside

The platform now needs a round stage on its surface. The stage should fit entirely inside the triangle and be as large as possible. The previous center matched distances to *corners*. Which distances control the size of a disk that fits inside a fence?

== The nearest point of a line

From a point $P$, drop a perpendicular to a line at $U$. For any other point $X$ on the line, $(P X)^2 = (P U)^2 + (U X)^2$ by Pythagoras. The extra term is positive, so $P U$ is the shortest distance. This is what the distance from a point to a line means.

Consider an angle between $0 degree$ and $180 degree$. Its *angle bisector* is the interior ray dividing it into two equal angles. Reflecting across the bisector exchanges the two sides and keeps each point of the bisector fixed.

#plate[
  #image("../art/triangles-equal-gaps.svg", width: 100%, alt: "A point P on the bisector of an angle has equal perpendicular distances PU and PV to the sides. A circle with that radius touches both sides.")
][Reflect the perpendicular from $P$ to one side. Its image is the perpendicular to the other, so $P U = P V$.]

The reverse is useful too. Let an interior point $P$ be equally far from the lines of both sides. A disk centered at $P$ with that radius lies inside the angle, since to get across either line you would first have to travel at least the radius. Thus the perpendicular feet $U,V$ lie on the rays bounding the angle.

#worked[Equal gaps force equal angles][
  Triangles $O P U$ and $O P V$ are right triangles with the same hypotenuse $O P$ and equal legs $P U,P V$. Their other legs agree too, since
  $ (O U)^2 = (O P)^2 - (P U)^2 = (O P)^2 - (P V)^2 = (O V)^2. $
  By SSS the triangles match. Hence $angle U O P = angle V O P$, and $P$ is on the angle bisector.
]

== A center equally far from three sides

Bisect the angles at $A$ and $B$. The first bisector separates $B$ from $C$, so the second crosses it on its way from $B$ to side $A C$. Call their crossing $I$. To make either bisector, use an arc about the vertex to mark equal steps on its rays. From those two marks draw arcs of equal radius meeting inside the angle. Join their crossing to the vertex. The line reflects the two marks onto each other.

#plate[
  #image("../art/triangles-incircle.svg", width: 92%, alt: "The angle bisectors meet at I. Perpendiculars from I meet BC, CA and AB at U, V and W. A circle with center I touches all three sides.")
][From the first bisector, $I W = I V$. From the second, $I W = I U$.]

All three distances agree. The equal distances to $B C$ and $C A$ place $I$ on the third bisector too. This point is the *incenter*. The *incircle* has center $I$ and radius $r = I U$, called the *inradius*. Each side touches the circle at a single point, called a point of tangency.

From $A$, the lengths $A V$ and $A W$ agree by the same right-triangle comparison we used at $O$. In the same way, $B W = B U$ and $C U = C V$.

== Find the radius and prove it is best

Join $I$ to each vertex. The three resulting triangles have bases $a,b,c$ and the same height $r$. Add their areas to obtain
$ [A B C] = (a r)/2 + (b r)/2 + (c r)/2 = r s, $
where $s = (a + b + c)/2$ is the *semiperimeter*, half the perimeter.

#worked[An exact fit in a right triangle][
  A right triangle has legs 6 m and 8 m. The hypotenuse is $sqrt(6^2 + 8^2) = 10$ m. Its area is $24 "m"^2$ and $s = (6 + 8 + 10)/2 = 12$ m. So the incircle radius is $24/12 = 2$ m.
]

Could shifting the center allow a larger circle? Suppose a disk of radius $t$ fits inside the triangle. Its center must be at least $t$ from each side line. Join this center to the three vertices. The areas now give
$ [A B C] ≥ (a t)/2 + (b t)/2 + (c t)/2 = s t. $
Comparing with $[A B C] = s r$ and dividing by positive $s$ shows $t ≤ r$. Equality requires all three heights to equal $r$, which fixes the center at $I$. Thus we have found the unique largest disk.

== Where does an angle bisector hit?

Draw the angle bisector from $A$ to $D$ on $B C$. Drop perpendiculars from $D$ to $A B$ and $A C$ at $H$ and $K$. Equal distances mean $D H = D K$. There are now two ways to compare the areas of triangles $A B D$ and $A C D$.

#plate[
  #image("../art/triangles-angle-ratio.svg", width: 92%, alt: "AD bisects the top angle. Perpendiculars DH and DK have equal lengths. Triangles ABD and ACD share the altitude from A to BC.")
][First use the bases $B D$ and $D C$. Then use $A B$ and $A C$, with the equal heights marked.]

Using the common height from $A$ gives the ratio $(B D)/(D C)$. Using the equal heights from $D$ gives $(A B)/(A C)$. The areas have not changed. This proves the *angle bisector theorem* in the form
$ (B D)/(D C) = (A B)/(A C). $

A median always splits its opposite side equally. An angle bisector does that precisely when the adjacent sides agree.

#practice[
+ A triangle has perimeter 42 cm and area $63 "cm"^2$. Find the inradius.
+ A triangle has sides 10, 10, and 12. Use an altitude to find the area. Then find the radius of its largest inscribed disk.
+ Two contact lengths from $A$ are each $x$, those from $B$ each $y$, and those from $C$ each $z$. For $A B = 8$, $A C = 9$, $B C = 11$, find $x,y,z$.
+ An angle bisector from $A$ divides the 15 cm side $B C$. Suppose $A B = 12$ cm and $A C = 18$ cm. Find $B D$ and $D C$.
+ Could a disk of radius 3 cm fit inside a triangle of area $50 "cm"^2$ and perimeter 36 cm? Give an area argument without drawing the incenter.
][
+ The semiperimeter is $42/2 = 21$ cm. From area $= r s$ we have $r = 63/21 = 3$ cm.
+ The altitude from the top of this isosceles triangle divides 12 into two lengths of 6. The height is $sqrt(10^2 - 6^2) = 8$. Thus the area is $(12 dot 8)/2 = 48$ and $s = 16$. The radius is $48/16 = 3$.
+ Write $x + y = 8$, $x + z = 9$, $y + z = 11$. Adding the first two and subtracting the last gives $2 x = 6$, so $x = 3$. Then $y = 8 - 3 = 5$ and $z = 9 - 3 = 6$. Check that $5 + 6 = 11$.
+ The angle bisector theorem gives $(B D)/(D C) = 12/18 = 2/3$. Split 15 cm into five shares of 3 cm. Then $B D = 6$ cm and $D C = 9$ cm.
+ No. Joining the proposed center to the vertices would give three triangles of heights at least 3 cm. Their areas would add to at least $(36 dot 3)/2 = 54 "cm"^2$, exceeding the whole area.
]

= Three medians and one meeting point

Where is the average position of three corners? Represent $B$ and $C$ by their midpoint $D$. Draw median $A D$. Where on it should we put a marker for all three corners?

== Locate the meeting point without guessing

Mark the midpoint $E$ of $C A$. Join $A D$ and $B E$, meeting at $G$. Each median crosses from one side of the other to the opposite side, so $G$ lies inside the triangle. Connect $D$ to $E$.

#plate[
  #image("../art/triangles-medians.svg", width: 80%, alt: "Medians AD and BE cross at G. The segment DE joins the midpoints of BC and CA. Triangles AGB and DGE face each other.")
][Use corner $C$ for the first comparison. Then turn your attention to the two triangles pointing at $G$.]

From $C$, the points $D,E$ both lie halfway along their sides. The parallel-cut rule gives $D E$ parallel to $A B$ and $D E = (A B)/2$. Vertical angles agree at $G$, and alternate interior angles agree across the parallels. By AA,
$ triangle A G B ∼ triangle D G E. $

#worked[Find the ratio on each median][
  Since $A B$ is twice $D E$, corresponding sides give $A G = 2 dot G D$ and $B G = 2 dot G E$. Along $A D$, the whole length is $A G + G D = 3 dot G D$. So $G$ is two thirds of the way from $A$ to $D$. A 12 cm median would have an 8 cm piece near the vertex and a 4 cm piece near the midpoint.
]

Take $F$ halfway along $A B$. By the same proof, $C F$ meets $A D$ two thirds of the way from $A$. That fixes one point. All three medians meet at $G$, the *centroid*.

== Average three equal weights

Model each corner by a weight of 1. Replace the equal weights at $B,C$ by a weight of 2 at their midpoint $D$. To balance, require weight times distance to the pivot to agree on both sides.

#plate[
  #image("../art/triangles-weights.svg", width: 76%, alt: "A single unit weight at A is two steps from G. Two units at D are one step from G.")
][At $G$, one unit times two steps equals two units times one step.]

So $1 dot A G = 2 dot G D$, as predicted. Starting with another pair gives the same $G$. Putting the pivot halfway between $A$ and $D$ would count $A$ twice as heavily as $B$ or $C$.

== Six pieces of equal area

#plate[
  #image("../art/triangles-six.svg", width: 75%, alt: "The medians cross at G and divide ABC into six triangles. The two pieces along AB are labeled x, those along BC y, and those along CA z.")
][Areas labeled $x$ use equal bases $A F,F B$ and a common height from $G$.]

#block(breakable: false)[
  The same reasoning pairs the $y$ pieces and the $z$ pieces. Median $A D$ halves the area, so $2 x + y = 2 z + y$. Thus $x = z$. Median $B E$ gives $2 x + z = 2 y + z$, so $x = y$. All six areas agree, even when the triangles have different shapes.
]

== Can three other threads meet?

Move $D,E,F$ away from the midpoints but keep them inside the sides $B C,C A,A B$. Imagine stretching threads from each vertex to the marked point opposite it. Can you tell in advance whether all three threads meet?

#plate[
  #image("../art/triangles-threads.svg", width: 77%, alt: "A triangle with D on BC, E on CA, and F on AB. The three vertex-to-side segments pass through an interior point P.")
][Read the three ratios as you walk from $B$ to $C$, then $C$ to $A$, then $A$ back to $B$.]

#idea[Ceva’s theorem for interior marks][
  The three segments $A D$, $B E$, and $C F$ meet at one point exactly when
  $ (B D)/(D C) dot (C E)/(E A) dot (A F)/(F B) = 1. $
  Travel around the triangle in one direction for all three ratios. Flipping only one of the fractions can spoil the test.
]

== Why the product is one

Suppose the threads meet at $P$. Compare triangles $A B P$ and $A C P$ using the two lengths $B D$ and $D C$.

#plate[
  #image("../art/triangles-ratios-thread.svg", width: 78%, alt: "P lies on AD. From triangles ABD and ACD remove the smaller triangles PBD and PCD respectively.")
][Both the full pair and the bottom pair have area ratio $B D$ to $D C$. Subtract the bottom pieces.]

Let $h$ and $k$ be the heights of $A$ and $P$ above $B C$. Then $[A B P] = (B D dot (h - k))/2$ by subtraction. The same calculation gives $[A C P] = (D C dot (h - k))/2$. Divide to cancel the common factor. Repeating around the other sides gives
$ (B D)/(D C) = ([A B P])/([A C P]), quad (C E)/(E A) = ([B C P])/([B A P]), quad (A F)/(F B) = ([C A P])/([C B P]). $
Each area cancels in the product, leaving 1.

Conversely, suppose the product is 1. Draw $A D$ and $B E$ to get $P$. Extend $C P$ to meet $A B$ at $F'$. The forward proof gives product 1 with $F'$ replacing $F$. The first two ratios fix the third. Only one point splits $A B$ in that ratio, so $F' = F$.

#practice[
+ A median has length 21 cm. How far is the centroid from each end?
+ A triangular panel has area $144 "cm"^2$. Find $[A B G]$ and $[G B D]$ when $D$ is the midpoint of $B C$.
+ A student marks a point halfway along each median from its vertex. Explain why the three marks cannot coincide.
+ Three threads use $(B D)/(D C) = 2$, $(C E)/(E A) = 3/2$, and $A B = 16$. Where should $F$ be for concurrency?
+ Apply Ceva’s theorem to the three internal angle bisectors. Use the angle bisector theorem to supply the ratios.
][
+ From the vertex, the distance is $21 dot (2/3) = 14$ cm. The remaining $21 - 14 = 7$ cm runs from the centroid to the side midpoint. Check the ratio $14:7 = 2:1$.
+ Each of the six pieces has area $144/6 = 24 "cm"^2$. Triangle $A B G$ contains two, so its area is $48 "cm"^2$. Triangle $G B D$ is one piece, of area $24 "cm"^2$.
+ A common mark would have to be the unique intersection of the medians. That point lies two thirds of the way from each vertex. No median of a genuine triangle has zero length, so the halfway position always differs.
+ The first two ratios multiply to $2 dot (3/2) = 3$. Hence $(A F)/(F B) = 1/3$. Divide 16 into four equal shares. Place $F$ at distance 4 from $A$ and 12 from $B$.
+ The ratios are $(A B)/(A C)$, $(B C)/(B A)$, and $(C A)/(C B)$. Their product cancels to 1. Ceva’s theorem gives a second proof that the angle bisectors meet.
]

= A line through three centers

Two altitudes may cross outside a triangle. Where does the third go? Use two familiar centers to find that crossing and a new circle.

#plate[
  #image("../art/triangles-altitudes.svg", width: 95%, alt: "In an acute triangle three altitude lines meet inside. In an obtuse triangle the lines meet outside after extending sides and altitudes.")
][Draw each full altitude line. Extend the opposite side if necessary to make the right angle.]

== Turn and scale around a point

Fix a point $G$. For each point $X$ other than $G$, put $X'$ on the opposite ray through $G$ with $G X' = 2 dot G X$. Keep $G$ fixed. This operation is a half-turn followed by a dilation, an enlargement about $G$. We call its signed scale factor $-2$. The minus sign tells us to reverse direction.

#plate[
  #image("../art/triangles-dilate.svg", width: 80%, alt: "X, G, X prime lie in that order on one line and Y, G, Y prime on another. Segment X prime Y prime is parallel to XY with twice its length.")
][Segment $X' Y'$ is a reversed and enlarged copy of $X Y$.]

Triangles $X G Y$ and $X' G Y'$ match in shape by SAS similarity. Their angles at $G$ are vertical and both adjacent sides double. Thus $X' Y'$ is twice $X Y$, and matching angles show the lines are parallel. If $X,G,Y$ lie on one line, the image stays on it and distances still double. The same argument works for any positive size factor, with a half-turn included for a negative sign.

== The surprising image of a center

Let $G$ be the centroid of $A B C$ and $D$ the midpoint of $B C$. Since $A G = 2 dot G D$, the operation with factor $-2$ sends $D$ to $A$. It sends the other two side midpoints to their opposite vertices too. Now apply it to the circumcenter $O$ and call the image $H$.

#plate[
  #image("../art/triangles-euler.svg", width: 82%, alt: "The median from A passes through G and midpoint D. O lies on the perpendicular bisector through D. Its image H is on the altitude from A.")
][Follow the line through $D$ and $O$ to its image through $A$ and $H$. Both are perpendicular to $B C$.]

#worked[Why all three altitudes pass through $H$][
  The perpendicular bisector of $B C$ passes through $D$ and $O$. Its image is a line through $A$ and $H$ with the same direction, so it is perpendicular to $B C$. That is precisely the altitude line from $A$.

  Repeat with the other two perpendicular bisectors. Their images are the other two altitude lines and both contain the very same $H$. Thus the altitudes are concurrent. The proof also works when a line passes through $G$ and maps onto itself.
]

The common point $H$ is the *orthocenter*. In a right triangle the two legs already give two altitude lines. They meet at the right-angle vertex, so that vertex is $H$.

Whenever $O$ differs from $G$, our construction puts $O,G,H$ in that order on one line and gives $G H = 2 dot O G$. This line is the *Euler line*. In an equilateral triangle the medians are also perpendicular bisectors and altitudes. All three centers coincide, so they do not pick out a unique line.

== Two ways to shrink a circle

Let $N$ be the midpoint of $O H$. First look at the spacing along the Euler line. For an example, take $O G = 2$ units. Then $G H = 4$, $O H = 6$, and $O N = 3$. So $N$ lies 1 unit beyond $G$ toward $H$.

#plate[
  #image("../art/triangles-euler-line.svg", width: 77%, alt: "On line OH, G lies one third of the way from O and N lies halfway. The distance GN is half OG.")
][In every such triangle, $G N$ is half $G O$ and points in the opposite direction.]

Start with the circumcircle, center $O$, radius $R$. A dilation multiplies all distances from the image center by the unsigned factor. Thus a circle maps to a circle. Watch what happens in two separate operations.

*First operation.* Use factor $-1/2$ about $G$. This reverses the construction that sent side midpoints to vertices. It sends the three vertices back to the three side midpoints, and $O$ to $N$. The new circle has center $N$ and radius $R/2$.

*Second operation.* Use factor $1/2$ about $H$. It sends $O$ to $N$ and each vertex to the midpoint between that vertex and $H$. Again we get the circle with center $N$ and radius $R/2$. We already have six points on the same circle.

== Three more points

Let $K$ be the midpoint of $A H$. The first operation took the radius from $O$ to $A$ to the radius from $N$ to $D$. The second took it to the radius from $N$ to $K$. These two new radii have equal lengths and opposite directions. Thus $D K$ is a diameter.

#plate[
  #image("../art/triangles-nine-points.svg", width: 92%, alt: "The nine-point circle passes through three side midpoints marked with squares, three midpoints from the orthocenter marked with diamonds, and three feet of altitudes shown as open circles.")
][Squares mark side midpoints. Diamonds lie halfway from $H$ to a vertex. Open circles mark the altitude feet. Trace the diameter $D K$.]

Let $T$ be the foot of the altitude from $A$. Since $D,T$ are on $B C$ and $K,T$ on the altitude, $angle D T K$ is right whenever these points are distinct. The circumcenter of a right triangle is its hypotenuse midpoint. Thus $T$ lies on the same circle with diameter $D K$. If $T$ already equals $D$ or $K$, it is on that circle anyway. Repeat at the other two vertices.

This is the *nine-point circle*. Some points can coincide. For example, in an isosceles triangle one altitude foot is also a side midpoint. If all three centers coincide, both shrinking operations still have the same center, so the circle argument remains valid.

#practice[
+ If $O G = 3.6$ cm, find $G H$, $O H$, and $G N$.
+ In a right triangle, how can you find $O$, $H$, and $N$ with only midpoint constructions?
+ A triangle has circumradius 13 cm. Find the radius of its nine-point circle and the distance between two opposite points $D$ and $K$ described above.
+ A classmate claims $O$ could equal $G$ in a scalene triangle. Prove that this is impossible.
+ Given distinct $O,H$, recover $G$ by a parallel cut. Why is $O$ the nearer endpoint?
][
+ Multiply $O G$ by 2 for $G H = 7.2$ cm. Add to get $O H = 10.8$ cm. Its midpoint is 5.4 cm from $O$, so $G N = 5.4 - 3.6 = 1.8$ cm.
+ Mark $H$ at the right-angle vertex. Mark $O$ at the midpoint of the hypotenuse. Bisect $O H$ to obtain $N$. The first location follows from the legs being two altitudes.
+ The circle radius is $13/2 = 6.5$ cm. The two images $D,K$ of the same vertex are opposite ends of a diameter, so $D K = 2 dot 6.5 = 13$ cm.
+ If $G = O$, the line through $G$ and the midpoint of any side is both a median line and a perpendicular bisector. The opposite vertex is on that perpendicular bisector, so its distances to the two endpoints agree. Repeating at another side makes all three sides equal.
+ Divide $O H$ into three equal parts and take the mark one part from $O$. For an unmarked straightedge and compass, lay off three equal steps on a ray from $O$ off the given line. Join the third mark to $H$ and draw a parallel through the first mark. The parallel-cut rule puts its intersection with $O H$ one third of the way along. Since $G H = 2 dot O G$, $O$ is the nearer endpoint.
]

= A triangular platform

A platform is to have corner supports at $A$, $B$, and $C$. Its side lengths are $A B = 13$ m, $B C = 14$ m, and $C A = 15$ m. The team needs the largest round stage that fits on it, a balance point for equal weights at the corners, and a pivot equally far from all three supports. Could one marker serve all three purposes?

Start with a drawing at a scale of 1 cm for 1 m. Construct the triangle with two compass arcs. Choose $B C$ as your horizontal base, with $B$ on the left. Mark the incenter, centroid, and circumcenter before calculating. Keep the construction lines light. You may find several centers almost on top of one another.

== Recover the height

Drop the perpendicular from $A$ to $B C$ at $F$. The drawing suggests the foot lands between $B$ and $C$. We can check its location by calculation.

#plate[
  #image("../art/triangles-platform.svg", width: 84%, alt: "The triangular platform has sides 13, 14 and 15. The altitude h from A ends at F, splitting the base into x and 14 minus x.")
][Measure horizontal positions from $B$ and vertical heights up from $B C$. All measurements in the plan are in meters.]

Let $F$ have horizontal position $x$ and let $A F = h$. Use signed positions along the base line. Squaring a difference works even if $F$ is outside the segment.

#worked[Eliminate the quantity you want][
  By Pythagoras,
  $ x^2 + h^2 = 169, quad (14 - x)^2 + h^2 = 225. $
  Both equations contain the unknown height. Subtract the first from the second to eliminate it temporarily. Then
  $ 196 - 28 x = 56, quad 28 x = 140, quad x = 5. $
  The foot lies on the segment. Go back to the first equation to get $h^2 = 169 - 25 = 144$, so $h = 12$. Check that $9^2 + 12^2 = 225$ on the other side.
]

== The round stage and the balance point

The area is $(14 dot 12)/2 = 84 "m"^2$ and the semiperimeter is $(13 + 14 + 15)/2 = 21$ m. The largest round stage has radius $84/21 = 4$ m. To give the crew a position, we also need to know where its circle touches the base.

#plate[
  #image("../art/triangles-platform-stage.svg", width: 99%, alt: "At left the incircle touches BC at T. At right the centroid G lies on the median from A to midpoint M of BC.")
][The incenter is directly above $T$. The centroid is two thirds of the way from $A$ to $M$.]

Let the contact lengths from $A,B,C$ be $u,v,w$. Equal lengths from each vertex give $u + v = 13$, $v + w = 14$, and $w + u = 15$. Since $u + v + w = 21$, subtracting $u + w = 15$ gives $v = 6$. Thus $B T = 6$. Write a position as a pair (distance right, height). The stage center is $I = (6,4)$.

The midpoint $M$ has position $(7,0)$ and the top vertex $A$ has position $(5,12)$. Moving from $A$ to $M$ means moving 2 m right and 12 m down. Move two thirds of each amount to reach $G$. The horizontal and vertical changes use the same fraction by similar right triangles. Thus
$ G = (5 + 2/3 dot 2, 12 - 2/3 dot 12) = (19/3, 4). $
The two markers have the same height. But the balance point is a third of a meter to the right of the stage center.

== Position the rotating arm

The pivot $O$ lies on the perpendicular bisector of $B C$. Give it position $(7,y)$. Its squared distances to $B$ and $A$ are $7^2 + y^2$ and $(7 - 5)^2 + (y - 12)^2$. Set these equal.

#worked[One more subtraction][
  Expand to get $49 + y^2 = 4 + y^2 - 24 y + 144$. Canceling $y^2$ leaves $24 y = 99$, so $y = 33/8 = 4.125$. The arm’s length is
  $ R = sqrt(7^2 + (33/8)^2) = sqrt(4225/64) = 65/8. $
  It reaches all three corners with an extension of 8.125 m.
]

#plate[
  #image("../art/triangles-platform-detail.svg", width: 98%, alt: "Magnified positions of centers. Incenter I and centroid G lie on a horizontal line, while circumcenter O, G, and orthocenter H lie on a slanted line.")
][The horizontal segment joins $I$ to $G$. Extend the line from $O$ through $G$ to locate $H$. The display magnifies only the central region.]

#block(breakable: false)[
== Check the three jobs

A crease or a pencil stroke might hide the difference between points on a small drawing. The calculations give separate positions for all three jobs. Test each by its purpose.

#plate[
  #table(columns: 3,
    [Point], [Construction], [Check],
    [$I$], [Bisect the angles], [Equal gaps to sides],
    [$G$], [Draw the medians], [Each split $2:1$],
    [$O$], [Bisect sides at right angles], [Equal radii to corners])
][A fourth point, the orthocenter, gives an independent check on $G$ and $O$. Use both the Euler line and the altitudes.]
]

#practice[
+ Record the positions of $I,G,O$ in centimeters on the original scale drawing, measured rightward from $B$ and upward from the base. What is the gap between $I$ and $G$ in millimeters?
+ Use the move from $O$ to $G$ and the Euler line to compute the position of $H$. Check that it lies on the altitude from $A$.
+ Verify the position of $H$ a second way. Let $H$ lie $t$ meters above $F$. If $B H$ is perpendicular to $A C$, show that right triangles $B F H$ and $A F C$ are similar. Find $t$.
+ A smaller copy is to use 64% of the original area. What should its three side lengths and stage radius be? How high is its balance point above its base?
+ A proposed substitute stage has radius 4.1 m. Show directly, using areas, why moving it anywhere on the original platform will fail.
][
+ At 1 cm per meter the positions in centimeters are $I = (6,4)$, $G = (19/3,4)$, and $O = (7,33/8)$. Only the horizontal positions of $I,G$ differ. The gap is $(19/3 - 6) = 1/3$ cm, or $10/3$ mm.
+ From $O$ to $G$ go $7 - 19/3 = 2/3$ m left and $33/8 - 4 = 1/8$ m down. From $G$ continue twice those amounts to $H$. This gives $(19/3 - 4/3, 4 - 2/8) = (5,15/4)$. Its horizontal position is 5, directly above $F$.
+ The angles at $F$ are right angles. The angle between $B H$ and the base equals the angle between $A C$ and the altitude, since both pairs of lines differ by a quarter turn. Thus $triangle B F H ∼ triangle A F C$. Matching sides give $5/12 = t/9$, so $t = 45/12 = 15/4$ m, as before.
+ The length factor is $sqrt(0.64) = 0.8$. The sides become 10.4, 11.2, and 12 m. The radius is $0.8 dot 4 = 3.2$ m. Since the height of $G$ scales as a length, it is also 3.2 m above the new base.
+ Join any proposed center to the three corners. If the disk fits, each of the three heights must be at least 4.1 m. The area would have to be at least $4.1 dot (13 + 14 + 15)/2 = 86.1 "m"^2$. The platform covers just $84 "m"^2$. The larger disk cannot fit.
]
