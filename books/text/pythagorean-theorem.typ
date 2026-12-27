#import "../press.typ": *
#show: course.with("pythagorean-theorem", 12, 15, [A box is 3 by 4 by 12. How far apart are opposite corners through the air and along the surface?])
#start[You can multiply fractions and decimals, square a number, and solve a simple equation. You know that a right angle is a quarter turn. Have squared paper handy.][You will prove the Pythagorean theorem, use it in both directions, and find hidden right triangles in maps, patterns, and three-dimensional objects.]

= Squares on three sides

Draw a rectangle four squares wide and three squares high on grid paper. Join its bottom left corner to the top right. Can you find the length of this diagonal without a ruler? Count the steps along the edges first. Four across and three up make seven steps. Does the diagonal take the same route?

The diagonal cuts the rectangle into two matching triangles. Each has a right angle. Focus on just one of them and build a square outward on each of its three sides. The tilted square may take a little longer to draw. A square corner of a piece of paper can help.

#plate[
  #image("../art/pythagorean-theorem-grid-squares.svg", width: 92%, alt: "A right triangle carries squares of 3 by 3, 4 by 4, and 5 by 5. Each square is divided into unit cells, including the slanted one.")
][Count the little squares in the two upright grids. How does their total compare with the tilted grid?]

The areas are $3^2 = 9$ and $4^2 = 16$ square units. Their sum is 25 square units. The square on the diagonal has five rows of five unit squares, also 25. Its side has length 5. The seven-step walk around the corner is longer.

#block(breakable: false)[
== Find the square corner first

A *right triangle* contains one angle of $90 degree$, often marked with a small square. Its two sides meeting there are called *legs*. The side across from that angle is the *hypotenuse*. It is the longest side. Trace a finger from the right-angle mark across the empty space inside the triangle to find it.
]

#plate[
  #image("../art/pythagorean-theorem-turn.svg", width: 97%, alt: "Two right triangles in different orientations. The hypotenuse can slope or run horizontally. It is always opposite the right-angle mark.")
][If you turn the page, the marked corner follows the turn. No side changes its job.]

#idea[The Pythagorean theorem][
  For a right triangle with leg lengths $a,b$ and hypotenuse length $c$, the areas of the two squares on the legs add to the area of the square on the hypotenuse.
  $ a^2 + b^2 = c^2. $
  Use the same length unit for all three sides. The letters stand for lengths and their squares stand for areas.
]

#worked[Enlarge the first drawing][
  Suppose the legs are 6 cm and 8 cm. Now the two squares cover $6^2 + 8^2 = 36 + 64 = 100$ square centimeters. The square across the right angle has side 10 cm because $10 dot 10 = 100$. So the hypotenuse is 10 cm. Doubling the lengths has multiplied the areas by four.
]

== Why the right angle matters

Join two strips of lengths 3 and 4 with a pin. Hold the longer strip still. Swing the other one and watch the distance between the free ends. The sticks keep their lengths, but the third side changes.

#plate[
  #image("../art/pythagorean-theorem-hinges.svg", width: 98%, alt: "Legs of lengths 3 and 4 meet at an acute angle, a right angle, and an obtuse angle. Only the middle drawing has the marked square corner.")
][The two fixed squares would always have areas 9 and 16. The square on the changing side cannot always have area 25.]

The first diagram gave us a useful guess. One example with a $3,4,5$ triangle leaves a large question. Does the same area equality hold for every right triangle, even a very thin one with sides that do not measure whole numbers? Our next task is a proof.

#practice[
+ Draw a right triangle with the right angle at the top. Label the legs $a,b$ and the hypotenuse $c$. Which sides touch the marked corner?
+ A right triangle has legs 5 cm and 12 cm. Find the areas of all three squares, then the length of the hypotenuse.
+ The squares on the legs cover 25 and 144 square meters. A student adds these and reports a hypotenuse of 169 m. Locate and correct the mistake.
+ A diagonal crosses a rectangle 9 units wide and 12 units high. Find its length. How much longer is a walk along two edges between the same corners?
+ A drawing has sides marked 3 and 4 but no angle marks. Give two possible distances between the free ends, using a triangle or an arrangement of the strips for each.
][
+ The two sides that meet at the top are $a$ and $b$. The third joins their lower ends. It lies opposite the right angle, so label it $c$, even though it may be horizontal.
+ The squares cover $5^2 = 25$ and $12^2 = 144$ square centimeters. Their sum gives 169 square centimeters on the hypotenuse. Since $13^2 = 169$, the length is 13 cm.
+ The sum 169 is an area in square meters. The length is the positive number that squares to 169. Because $13 dot 13 = 169$, the answer is 13 m.
+ The diagonal has square $9^2 + 12^2 = 81 + 144 = 225$. Since $15^2 = 225$, the diagonal measures 15 units. Two edges give $9 + 12 = 21$ units, 6 more.
+ At right angles the free ends are 5 units apart. Laying the strips in opposite directions on one line gives 7 units. For two genuine triangles you could instead close the strips with sides of lengths 5 and 6, since in each case the two shorter lengths add to more than the longest.
]

= Move four paper triangles

Cut a right triangle from card. Label the legs $a$ and $b$ and the hypotenuse $c$. Trace and cut three more copies. You can use an uneven pair of legs, such as 4 cm and 7 cm. Leave $c$ unmeasured.

Draw a square frame of side $a + b$. Fit one triangle at each corner, with the right angle tucked into the corner. Go around the frame, laying a leg of length $a$ followed by one of length $b$ on each edge. The legs will meet exactly.

#plate[
  #image("../art/pythagorean-theorem-rearrange.svg", width: 100%, alt: "Four congruent right triangles leave a tilted central square in the first frame. Rearranged into two rectangles they leave two squares in the second frame.")
][Both frames contain the same four triangles. Compare the space left uncovered.]

At left the four exposed edges are hypotenuses. All have length $c$. At right, pair the triangles along their hypotenuses to make two rectangles, each $a$ by $b$. Put those rectangles in opposite corners as shown. The two gaps are squares of sides $a$ and $b$.

It is tempting to announce the proof now. But four equal sides alone could make a slanting diamond. We must check a corner of the central opening.

#block(breakable: false)[
== Why the central opening is square

Call the two acute angles of one triangle $alpha$ and $beta$. Their sum is $90 degree$. Stack two copies. Rotate one half a turn about the midpoint of the hypotenuse. Together the two copies form a rectangle. At either end of the join the two angles together make a right angle.
]

#plate[
  #image("../art/pythagorean-theorem-inner-corner.svg", width: 98%, alt: "A right triangle has acute angles alpha and beta. In the arrangement at P these angles and one angle of the central opening fill a straight angle.")
][Below the horizontal frame edge at $P$ are three neighboring angles. The middle one belongs to the opening.]

At each corner of the gap, the angle we want plus $alpha$ and $beta$ fills a straight angle. The missing angle is
$ 180 degree - (alpha + beta) = 180 degree - 90 degree = 90 degree. $
This holds at all four corners. The exposed sides are equal and every corner is square. Now we know the opening has area $c^2$.

#worked[Compare the leftovers][
  Begin with two copies of a square of side $a + b$. In each one cover the same total area using the four triangles. Equal areas with equal amounts removed leave equal remainders.

  The first uncovered region has area $c^2$. The second consists of two squares with total area $a^2 + b^2$. So $c^2 = a^2 + b^2$. We used only the right angle and matching copies. No particular choice of $a$ or $b$ was needed.
]

== One frame is enough

Try writing an equation for just the frame with the central square. Two triangles fill an $a$ by $b$ rectangle, so each triangle has area $(a b)/2$. The frame contains four of them and the central square.

#plate[
  #image("../art/pythagorean-theorem-expand.svg", width: 97%, alt: "A rectangle splits into two equal right triangles. A square of side a plus b splits into two squares and two rectangles of area ab.")
][At right, follow the two different rectangles. Both contribute a term $a b$ to the total.]

Counting by the pieces in the first arrangement gives
$ (a + b)^2 = 4 dot (a b)/2 + c^2 = 2 a b + c^2. $
Counting by the four regions in the diagram above gives
$ (a + b)^2 = a^2 + 2 a b + b^2. $
Set the right sides equal. Subtract $2 a b$ from each and the theorem remains. If you expand $(a + b)^2$ as $a^2 + b^2$, the two rectangles go missing.

#practice[
+ The acute angles on a paper copy measure $31 degree$ and $59 degree$. Check the angle of the central gap where they meet.
+ For $a = 4$ cm and $b = 7$ cm, find the area of the frame, the area covered by the four triangles, and the area left in the center.
+ If both legs measure 5, how many unit squares of area does the central opening contain? Is the hypotenuse 10?
+ A student says the rearrangement works because the two empty regions have equal perimeters. Test this explanation using $a = 3$, $b = 4$, $c = 5$ and adding the perimeters of the two small squares.
][
+ At a straight frame edge the new angle is $180 degree - 31 degree - 59 degree = 90 degree$. This check uses the sum of the acute angles.
+ The frame is $11 dot 11 = 121 "cm"^2$. One triangle covers $(4 dot 7)/2 = 14 "cm"^2$, so four cover 56. The center has area $121 - 56 = 65 "cm"^2$, also $4^2 + 7^2$.
+ The center covers $5^2 + 5^2 = 50$ square units. A side of 10 would give area 100, so the hypotenuse is shorter than 10.
+ The central square has perimeter $4 dot 5 = 20$. The two other squares have perimeters totaling $4 dot 3 + 4 dot 4 = 28$. These differ. The equal quantity is the area remaining after removing four congruent pieces.
]

= From a square back to a length

A right triangle has legs of lengths 2 and 3. The square on its hypotenuse covers $2^2 + 3^2 = 13$ square units. What number belongs on the hypotenuse itself? Three is too short and four too long.

#plate[
  #image("../art/pythagorean-theorem-roots.svg", width: 98%, alt: "An area-13 square has side length between that of an area-9 square and that of an area-16 square.")
][Increasing a positive side length always increases the area of the square.]

The *square root* $sqrt(13)$ is the nonnegative number whose square is 13. This is already the exact length. We can use a decimal when a task calls for a measurement to a particular precision.

#idea[The sign belongs to the question][
  The equation $x^2 = 25$ has two real solutions, 5 and $-5$. The symbol $sqrt(25)$ names just 5. For a physical length take the nonnegative root. In a genuine triangle all three lengths are positive.
]

== Trap a root between decimals

Start with $3^2 < 13 < 4^2$. Test a tenth near the middle, then use the result to decide which side to try next. Each comparison uses positive numbers, so their order is the same as the order of their squares.

#worked[How long is the diagonal of a 2 by 3 card?][
  We get $3.6^2 = 12.96$ and $3.7^2 = 13.69$, so $3.6 < sqrt(13) < 3.7$. Next, $3.61^2 = 13.0321$, placing the length between 3.60 and 3.61.
]

#plate[
  #image("../art/pythagorean-theorem-zoom.svg", width: 97%, alt: "The first number line runs from 3.60 to 3.70. A close view from 3.600 to 3.610 shows the square root of 13 just above 3.605.")
][The bottom scale stretches the first small interval of the upper one.]

To round to the nearest hundredth, test the halfway mark. Since $3.605^2 = 12.996025 < 13$, the exact root lies above 3.605. Round up to $sqrt(13) ≈ 3.61$. The symbol $≈$ matters. Squaring 3.61 gives slightly more than 13.

== Simplify an exact length

If a number under the root contains a square factor, bring its square root outside. For example, $sqrt(45) = 3 sqrt(5)$ because $(3 sqrt(5))^2 = 9 dot 5 = 45$, and $3 sqrt(5)$ is positive.

#worked[Use the same drawing at two scales][
  A rectangle has sides 6 and 9. Its diagonal is
  $ sqrt(6^2 + 9^2) = sqrt(117) = sqrt(9 dot 13) = 3 sqrt(13). $
  This is exactly three times the diagonal of the 2 by 3 card. If you need a decimal, use the full value of $sqrt(13)$ before multiplying. Rounding $3 sqrt(13)$ gives 10.82 to the nearest hundredth. Multiplying the rounded value 3.61 by 3 gives 10.83.
]

For nonnegative $u$ and $v$, the product $sqrt(u) sqrt(v)$ is nonnegative and squares to $u v$. This proves $sqrt(u v) = sqrt(u) sqrt(v)$. The analogous rule for a sum fails. For example, $sqrt(9 + 16) = 5$, while $sqrt(9) + sqrt(16) = 7$.

== Could every exact length be a fraction?

A square of side 1 has diagonal $sqrt(2)$. A ruler gives approximations such as 1.41. Could we use a sufficiently precise fraction to describe it exactly?

#worked[A diagonal no fraction can name][
  Suppose $sqrt(2) = p/q$ for positive whole numbers $p,q$ with all common factors canceled. Squaring and multiplying by $q^2$ gives $p^2 = 2 q^2$. So $p^2$ is even. The square of an odd number is odd, which forces $p$ to be even.

  Write $p = 2 k$. Then $4 k^2 = 2 q^2$, or $q^2 = 2 k^2$. Now $q$ must be even too. Both numbers have a factor of 2, contradicting our choice of a fraction with every common factor canceled. So no fraction works.
]

Such a number is called *irrational*. This is a proof by contradiction. We tried to make an assumption work and found it forced two incompatible conclusions. The diagonal still has an exact length, and $sqrt(2)$ names it.

#practice[
+ Find $sqrt(81)$, $sqrt(0.49)$, and $sqrt(9/16)$. Check each by squaring.
+ Place $sqrt(65)$ between two consecutive whole numbers, then between two consecutive tenths.
+ A right triangle has legs 5 and 10. Give the exact hypotenuse in simplified form.
+ Find $sqrt(29)$ to the nearest tenth by testing the midpoint between 5.3 and 5.4. Explain your choice.
+ A square has diagonal $sqrt(50)$ cm. Find its area and its side length. Can you do this without approximating the diagonal?
][
+ The answers are 9, $0.7$, and $3/4$. Indeed $9^2 = 81$, $(0.7)^2 = 0.49$, and $(3/4)^2 = 9/16$. Each root is nonnegative.
+ The squares 64 and 81 bracket 65, giving $8 < sqrt(65) < 9$. Since $8.1^2 = 65.61$, we can narrow this to $8.0 < sqrt(65) < 8.1$.
+ The square of the hypotenuse is $5^2 + 10^2 = 125$. Factor $125 = 25 dot 5$. The length is $sqrt(125) = 5 sqrt(5)$.
+ We have $5.3^2 = 28.09$ and $5.4^2 = 29.16$. At the halfway point, $5.35^2 = 28.6225 < 29$, so the root exceeds 5.35. It rounds up to 5.4.
+ For side $s$ the diagonal cuts the square into right triangles with legs $s,s$. Thus $2 s^2 = (sqrt(50))^2 = 50$. The area is $s^2 = 25 "cm"^2$ and $s = 5$ cm. The exact root squares immediately.
]

= Which square is missing?

Two right triangles have one side length missing. In each, look for the square corner first. Which missing side should have the largest square in its triangle?

#plate[
  #image("../art/pythagorean-theorem-missing.svg", width: 97%, alt: "At left the legs measure 6 and 8. At right the hypotenuse measures 10 and one leg measures 8. A question mark identifies a different kind of missing side in each drawing.")
][At left the unknown side faces the right angle. At right the side marked 10 faces it.]

#worked[One equality, two different operations][
  At left, the hypotenuse is missing. Its square must hold both leg squares together. So $c^2 = 6^2 + 8^2 = 100$, and $c = 10$.

  At right, begin with $x^2 + 8^2 = 10^2$. We already know the total area. Remove the square on the known leg to get $x^2 = 100 - 64 = 36$. Thus $x = 6$.
]

When you know the hypotenuse and one leg, subtraction comes *after* squaring. A difference of lengths gives $10 - 8 = 2$, but a leg of length 2 would leave $2^2 + 8^2 = 68$ instead of 100.

== Measurements in different units

A rectangular display has a diagonal of 1.25 m. Its height is 75 cm. Estimate the width before computing. Can it be more than 1.25 m? The diagonal is the hypotenuse, so the width must be smaller.

#block(breakable: false)[
#worked[Convert before you square][
  Work in centimeters. The diagonal is 125 cm. Put $w$ for the width in centimeters. Then
  $ w^2 = 125^2 - 75^2 = 15625 - 5625 = 10000. $
  The width is 100 cm, or 1 m. Check in meters. We have $1^2 + 0.75^2 = 1.5625 = 1.25^2$. Squaring both measurements in the same unit gives areas we can subtract.
]
]

== When one answer feeds the next

Two right triangles share side $A C$. The first has its right angle at $B$ and the second has its right angle at $C$. Find $A D$ without measuring.

#plate[
  #image("../art/pythagorean-theorem-chain.svg", width: 67%, alt: "Triangle ABC has legs AB of length 12 and BC of length 9. The hypotenuse AC is a leg in triangle ACD, whose other leg CD is 8.")
][Side $A C$ changes jobs. Cover one triangle at a time with a sheet of paper.]

In the lower triangle $A C$ is the hypotenuse, so $(A C)^2 = 12^2 + 9^2 = 225$. In the upper one $A C$ and $C D$ are legs. Therefore
$ (A D)^2 = (A C)^2 + 8^2 = 225 + 64 = 289. $
It follows that $A D = 17$. We could have computed $A C = 15$ on the way. Keeping its square saved a step. It would also prevent rounding trouble if the shared length were an awkward root.

== Detect impossible data

A student labels a right triangle with hypotenuse 11 and one leg 13. Following the symbols blindly would give another leg with square $121 - 169 = -48$. The square of a real number cannot be negative. Go back to the right-angle mark and the original measurements.

A zero result would also be a warning. If the known leg equaled the hypotenuse, the remaining side would have zero length. The three corners would collapse into fewer than three points.

#idea[Check a proposed length][
  First compare sizes. The hypotenuse must be longer than either leg but shorter than the sum of the legs. Then substitute in the original equation. If the answer is rounded, use the exact value for the check when possible.
]

#practice[
+ A right triangle has legs 7 and 24. Find its hypotenuse and check the size.
+ A diagonal of a rectangular board measures 53 cm. The shorter side is 28 cm. Find the other side.
+ A 2.6 m diagonal crosses a rectangle 1 m wide. Find the height in centimeters.
+ In the shared-side drawing, replace 12, 9, and 8 with 4, 6, and 7 respectively. Find $A D$ exactly without rounding any intermediate length.
+ The sides meeting at a marked right angle are 9 and $x$. The opposite side is 8. A classmate proposes $x = sqrt(17)$ by subtracting the smaller square from the larger. What has gone wrong?
][
+ The square is $7^2 + 24^2 = 49 + 576 = 625$. The length is $sqrt(625) = 25$. It lies between 24 and $7 + 24 = 31$ as required.
+ The diagonal is the hypotenuse. The other side has square $53^2 - 28^2 = 2809 - 784 = 2025$. The length is 45 cm, and $28^2 + 45^2 = 2809$.
+ Convert to 260 cm and 100 cm. The height has square $260^2 - 100^2 = 67600 - 10000 = 57600$. Taking the positive root gives 240 cm.
+ First $(A C)^2 = 4^2 + 6^2 = 52$. Next $(A D)^2 = 52 + 7^2 = 101$, so $A D = sqrt(101)$.
+ The right angle fixes 8 as the hypotenuse, yet 9 is longer. The actual equation is $9^2 + x^2 = 8^2$, giving $x^2 = -17$. The data are impossible. Taking the positive difference silently changes which side faces the right angle.
]

= Can you trust a corner?

You have three rods of lengths 8, 15, and 17. You fasten their ends to make a triangle. Does that guarantee a right angle? The theorem starts with a right angle and ends with an equation. To use a measured equation as a test, we need to reason in the other direction.

== Build a comparison triangle

Let the sides of the given triangle have lengths $a,b,c$ with $a^2 + b^2 = c^2$. On another piece of paper draw a right angle. Mark lengths $a$ and $b$ along its two rays and join their far endpoints.

#plate[
  #image("../art/pythagorean-theorem-converse.svg", width: 97%, alt: "A constructed right triangle on the left has legs a and b. A second triangle has the same three side lengths with the angle between a and b still unknown.")
][We put the square corner into the left drawing on purpose. The matching lengths will settle the question at right.]

The theorem gives the new hypotenuse length $sqrt(a^2 + b^2) = sqrt(c^2) = c$, since $c$ is positive. The two triangles now have all three lengths alike. Line up their sides of length $c$. Each remaining vertex must lie at a crossing of two circles with the fixed radii $a,b$ and centers at the endpoints. The two possible crossings are mirror images. A flip makes the triangles coincide.

#idea[The converse][
  If $a^2 + b^2 = c^2$ for the positive side lengths of a triangle, the angle opposite $c$ is right. For the rods, $8^2 + 15^2 = 64 + 225 = 289 = 17^2$. The 8 and 15 meet at a right angle.
]

== What if the squares do not match?

Keep sides of lengths $a$ and $b$ hinged together. Lay $b$ along a horizontal line. From the free end of $a$, drop a perpendicular to that line. Call its height $h$. Let $x$ be the horizontal position of the foot measured from the hinge, positive toward the far end of $b$ and negative in the opposite direction.

#plate[
  #image("../art/pythagorean-theorem-classify.svg", width: 100%, alt: "As the angle between a and b opens, the foot of the perpendicular moves from the positive side of the hinge to the hinge and then to the negative side.")
][The marked angle grows from acute to right to obtuse. The foot has $x > 0$, then $x = 0$, then $x < 0$.]

The side $a$ has horizontal change $x$ and vertical change $h$, so $a^2 = x^2 + h^2$. The opposite side $c$ has horizontal difference $b - x$. Its square is
$ c^2 = (b - x)^2 + h^2 = b^2 - 2 b x + x^2 + h^2. $
Replace $x^2 + h^2$ with $a^2$ and get
$ c^2 = a^2 + b^2 - 2 b x. $

A positive $x$ makes $c^2$ smaller than $a^2 + b^2$. A negative $x$ makes it larger. At $x = 0$, the free end sits directly above the hinge, giving the familiar right-angle equality. The signs also work if the perpendicular lands beyond the far end of $b$. Squaring removes the sign of the horizontal difference.

== Classify a whole triangle

Start by checking that the two shorter lengths add to more than the longest. Otherwise the rods cannot enclose a triangle. Now call the longest side $c$ and compare its square with the other two.

#plate[
  #table(columns: 3,
    [Lengths], [Compare the squares], [Triangle],
    [$5,6,7$], [$49 < 25 + 36$], [acute],
    [$5,12,13$], [$169 = 25 + 144$], [right],
    [$5,6,9$], [$81 > 25 + 36$], [obtuse])
][The angle across from $c$ decides the classification.]

Why is a single comparison enough? Any right or obtuse angle must face the longest side. We just proved its opposite square would be at least the sum of the two other squares, hence larger than either one. If the angle opposite the longest side is acute, all three angles must be acute.

#worked[An almost square corner][
  Mark 60 cm along one edge of a paper frame and 80 cm along another, starting from their shared corner. A right angle would put the marks $sqrt(60^2 + 80^2) = 100$ cm apart. A true separation of 101 cm means the angle has opened past $90 degree$.

  If a measurement is reported as 100 cm to the nearest centimeter, the actual separation could be a little smaller or larger. Keep the precision of the measurement in mind when deciding how accurately the corner has been made.
]

#practice[
+ Which angle is right in a triangle with sides $A B = 10$, $B C = 26$, and $A C = 24$? Justify your choice.
+ Classify the triples $(4,5,6)$, $(4,5,7)$, and $(4,5,10)$. Check existence first.
+ Two rods measure 7 and 10. Their free ends are 12 apart. Is the angle between the rods less than, equal to, or greater than a right angle?
+ For the same rods, what separation would make a right angle? Give the exact answer and a decimal to one place.
+ A triangle has sides $6,8,x$ and $x$ is the longest. Find the interval of values of $x$ for an obtuse triangle. Why does the interval stop?
][
+ The longest side is $B C$. Compute $10^2 + 24^2 = 676 = 26^2$. The converse puts the right angle opposite $B C$, at $A$.
+ The sum of the two short lengths is 9. The first two triangles close, while the last leaves a gap. Since $4^2 + 5^2 = 41$, the 6 gives $36 < 41$, an acute triangle, and the 7 gives $49 > 41$, an obtuse triangle.
+ The square across from the hinge is $12^2 = 144$. The other two squares sum to $49 + 100 = 149$. Since 144 is smaller, the angle is acute.
+ The desired square is 149, so the length is $sqrt(149) ≈ 12.2$. Squaring 12.2 gives 148.84, close to the required area.
+ We need $x^2 > 6^2 + 8^2 = 100$, hence $x > 10$. The triangle must also close, so $x < 6 + 8 = 14$. The interval is $10 < x < 14$. At 14 the three sides lie on one line.
]

= Whole-number triangles

Is there a right triangle with legs of whole numbers and hypotenuse 13? You could test each leg from 1 to 12. A better question is how to make the desired equality true from the start.

#plate[
  #image("../art/pythagorean-theorem-triples.svg", width: 99%, alt: "Three right triangles have whole-number sides 3,4,5 and 5,12,13 and 8,15,17.")
][In the first two triangles the longest two sides differ by 1. In the third they differ by 2. What happens to the difference of their squares?]

A *Pythagorean triple* is a set of three positive whole numbers $a,b,c$ with $a^2 + b^2 = c^2$. By the converse, each triple gives a right triangle. Scaling a triple by any positive whole number gives another. Doubling 3, 4, 5 gives 6, 8, 10. The new squares are all four times as large, so the equality survives.

== A shortcut with consecutive numbers

If two long sides are $n$ and $n + 1$, the remaining square must have area
$ (n + 1)^2 - n^2 = 2 n + 1. $
Choose an odd square first. For example, try 49. Solve $2 n + 1 = 49$ and get $n = 24$. The triangle has sides 7, 24, and 25.

#worked[Start with an odd leg of 11][
  We want $2 n + 1 = 11^2 = 121$. Subtract 1 and halve to get $n = 60$. The other two lengths are 60 and 61. Check by adding $121 + 3600 = 3721 = 61^2$.
]

This makes infinitely many triples. Every odd whole number greater than 1 gives a new first leg by the same calculation. But choosing consecutive long sides leaves out examples such as $8,15,17$.

== Widen the choice

Cut a small square of side $v$ out of a corner of a larger square of side $u$, with $u > v$. Split what remains into two strips of width $u - v$. The strip lengths are $u$ and $v$. Join them to get a single rectangle.

#plate[
  #image("../art/pythagorean-theorem-strip.svg", width: 98%, alt: "Removing a 5 by 5 square from a 13 by 13 square leaves two strips. Rearranged they form an 18 by 8 rectangle.")
][For $u = 13$, $v = 5$, the area difference is $18 dot 8 = 144$, a square of side 12.]

The two ways to count the area give the *difference of squares* rule
$ u^2 - v^2 = (u - v)(u + v). $
We want the right side to be a square. Pick two positive whole numbers $m > n$. Try $u = m^2 + n^2$ and $v = m^2 - n^2$. Adding and subtracting these choices leaves $u + v = 2 m^2$ and $u - v = 2 n^2$. Then
$ u^2 - v^2 = 2 n^2 dot 2 m^2 = (2 m n)^2. $
Thus the legs $m^2 - n^2$ and $2 m n$ always go with hypotenuse $m^2 + n^2$.

#worked[Generate a triple without a search][
  Choose $m = 4$, $n = 1$. We get $16 - 1 = 15$, $2 dot 4 dot 1 = 8$, and $16 + 1 = 17$. The squares check, since $225 + 64 = 289$.
]

== Look for repeated shapes

A triple is *primitive* when no whole number greater than 1 divides all three entries. The triple $6,8,10$ is twice $3,4,5$. Reducing it gives the same triangle shape at half the size. The construction with $m = 3$, $n = 1$ gives $8,6,10$, another ordering of that doubled example.

#block(breakable: false)[
One quick filter comes from odd and even squares. Two odd legs cannot occur in any triple. Write an odd number as $2 k + 1$. Its square is
$ (2 k + 1)^2 = 4(k^2 + k) + 1. $
]
An odd square leaves remainder 1 on division by 4. An even square, $(2 k)^2 = 4 k^2$, leaves remainder 0. Two odd squares would add to a number with remainder 2. No square has that remainder.

If both legs are even, their squares add to an even number, so the hypotenuse is even too. We can divide all three by 2. Thus a primitive triple has exactly one even leg and one odd leg, and its hypotenuse is odd.

#worked[Spot a bad entry in a list][
  A list of primitive triples includes $9,15,17$ and $16,30,34$. Reject the first immediately because both proposed legs are odd. The second passes the square test, $256 + 900 = 1156$. Yet all three entries divide by 2, so it belongs in a list of scaled examples. Reducing gives $8,15,17$.
]

#practice[
+ Use the consecutive-number shortcut to build a triple with odd leg 9. Verify it by squaring.
+ Use $m = 5$, $n = 2$ to build a triple. Which side is the hypotenuse?
+ Take $m = 5$ and $n = 3$. Reduce the resulting triple to a primitive one.
+ A right triangle has whole-number lengths and one leg of length 12. Give two different possibilities for the other leg and the hypotenuse. Verify both.
+ For a triple with $c - b = 2$, show that $a^2 = 4(b + 1)$. Use this to build a triple with $a = 10$.
][
+ Solve $2 n + 1 = 81$ to get $n = 40$. Then $9^2 + 40^2 = 81 + 1600 = 1681 = 41^2$, giving $9,40,41$.
+ The two legs are $25 - 4 = 21$ and $2 dot 5 dot 2 = 20$. The hypotenuse is $25 + 4 = 29$. Indeed $441 + 400 = 841$.
+ The lengths are $25 - 9 = 16$, $2 dot 5 dot 3 = 30$, and $25 + 9 = 34$. Divide all three by 2 to get $8,15,17$. The first two now have no common factor greater than 1.
+ Use $5,12,13$ since $25 + 144 = 169$. Or triple $3,4,5$ to get $9,12,15$, with $81 + 144 = 225$. The two triangles have different shapes.
+ Substitute $c = b + 2$. Then $a^2 = (b + 2)^2 - b^2 = 4 b + 4$. For $a = 10$, $100 = 4(b + 1)$, so $b = 24$ and $c = 26$. The triple is $10,24,26$.
]

= Distance on a map

On a grid, a position is written as a pair $(x,y)$. From the origin $(0,0)$, move $x$ units horizontally and $y$ units vertically. Positive means rightward or upward. Negative means leftward or downward. Assume each grid square has the same width and height.

Place $A$ at $(-3,-1)$ and $B$ at $(5,3)$. Which is greater, the change in horizontal position or the change in vertical position? Try counting before you calculate.

#plate[
  #image("../art/pythagorean-theorem-map.svg", width: 99%, alt: "On a square grid A is at negative three, negative one. B is at five, three. A horizontal run of 8 and a vertical rise of 4 meet at T.")
][A shortcut from $A$ to $B$ is the hypotenuse of the triangle with third corner $T = (5,-1)$.]

#worked[Subtract the starting position][
  From $A$ to $B$ the horizontal change is $5 - (-3) = 8$. The vertical change is $3 - (-1) = 4$. The distance satisfies
  $ (A B)^2 = 8^2 + 4^2 = 80. $
  Thus $A B = sqrt(80) = 4 sqrt(5) ≈ 8.94$ grid units. The result is longer than 8 but shorter than the 12 units of the path through $T$.
]

== A distance rule for any two positions

Use subscripts to distinguish the two points. For $P = (x_1,y_1)$ and $Q = (x_2,y_2)$, the horizontal and vertical changes are $x_2 - x_1$ and $y_2 - y_1$. Square them and add. The distance is
$ P Q = sqrt((x_2 - x_1)^2 + (y_2 - y_1)^2). $

If you travel back from $Q$ to $P$, each change reverses sign. Squaring gives exactly the same distance. Subtract first and square the result. For example, $(5 - 2)^2 = 9$, while $5^2 - 2^2 = 21$.

The formula works even if one change is zero. From $(-2,8)$ to $(-2,3)$ there is no horizontal movement. The distance is $sqrt(0^2 + (-5)^2) = 5$.

#worked[Different scales on the two axes][
  Suppose one horizontal grid step represents 3 m and one vertical step represents 2 m. A displacement of four steps right and five steps up gives physical legs of $4 dot 3 = 12$ m and $5 dot 2 = 10$ m. The direct distance is $sqrt(12^2 + 10^2) = sqrt(244)$ m. Counting the drawn steps as equal lengths would use the wrong units.
]

#worked[Compare two walking routes][
  A rectangular lawn spans three grid units horizontally and four vertically. If the path must follow its edge, walking between opposite corners takes 7 units. With permission to cut straight across the lawn, the walk takes 5 units. Measuring a distance on the map and planning an allowed route can lead to different answers.
]

== A whole circle of possible locations

A map puzzle places a hidden marker exactly five grid units from the origin. Draw every possible position. You get a circle of radius 5. A point $(x,y)$ is on this circle precisely when $x^2 + y^2 = 25$.

#plate[
  #image("../art/pythagorean-theorem-circle.svg", width: 98%, alt: "A circle of radius five centered at O on a grid. A lies at negative four, three. B lies at two, four. C lies at six, negative two.")
][Count from $O$ to each point. Use the squared distances to check which one lies on the circle.]

For $A = (-4,3)$ the sum of squares is $16 + 9 = 25$. For $B = (2,4)$ it is $4 + 16 = 20$. For $C = (6,-2)$ it is $36 + 4 = 40$. Thus $A$ is on the circle, $B$ is inside, and $C$ is outside. Positive distances are ordered the same way as their squares. We needed no square roots to compare them.

#practice[
+ Find the distance from $(-6,4)$ to $(2,-2)$. Check by reversing the trip.
+ One map unit is 200 m. What real distance does a change of 5 units west and 12 units north represent in a straight line? Give kilometers.
+ Which is closer to $(1,2)$, the point $(-3,6)$ or $(6,0)$? Decide by comparing squares.
+ A point $(x,4)$ is 5 units from the origin. Find every possible $x$ and explain why there are two.
+ A triangle has vertices $(0,0)$, $(4,1)$, and $(3,5)$. Test for a right angle by comparing three squared distances. Name the right-angle vertex if there is one.
][
+ The changes are $2 - (-6) = 8$ and $-2 - 4 = -6$. The distance is $sqrt(64 + 36) = 10$. Reversing gives $-8$ and 6, with the same two squares.
+ The map distance is $sqrt(5^2 + 12^2) = 13$ units. Multiply by 200 to get 2600 m, or 2.6 km.
+ To $(-3,6)$ the squared distance is $(-4)^2 + 4^2 = 32$. To $(6,0)$ it is $5^2 + (-2)^2 = 29$. The latter is closer since $29 < 32$.
+ From $x^2 + 16 = 25$ we get $x^2 = 9$. The positions $x = 3$ and $x = -3$ both work. They are reflections across the vertical axis. Here $x$ is a signed position.
+ In the given order call the vertices $A,B,C$. Then $(A B)^2 = 4^2 + 1^2 = 17$, $(B C)^2 = (-1)^2 + 4^2 = 17$, and $(A C)^2 = 3^2 + 5^2 = 34$. The converse gives a right angle opposite $A C$, at $B$.
]

= Draw the triangle you need

A triangular sign has two equal sides of 13 cm and a base 10 cm wide. How tall is it? The original figure has no marked right angle. Add one segment and two right triangles appear.

== Halve a base

An *isosceles triangle* has two equal sides. Fold the base endpoints onto one another. The fold passes through the top vertex because that vertex is equally far from both ends. It also passes through the midpoint of the base and meets it at right angles.

#plate[
  #image("../art/pythagorean-theorem-bisect.svg", width: 99%, alt: "At left an altitude divides a base of 10 into two lengths of 5. At right two radii of 10 form an isosceles triangle above a chord whose midpoint is 6 from the center.")
][The fold creates one leg. The other is half the base. What plays the role of the equal sloping sides in the circle?]

#worked[Recover a hidden height][
  The sign’s height $h$ is a leg in a triangle with other leg 5 and hypotenuse 13. So $h^2 = 13^2 - 5^2 = 144$, giving $h = 12$ cm. Check the area by fitting two copies into a parallelogram of base 10 and height 12. One sign covers $(10 dot 12)/2 = 60 "cm"^2$.
]

Without the equal sides there would be no reason for the two base pieces to match. Mark the source of the equality on your drawing before halving anything.

== How wide is a circle at a given height?

A *chord* joins two distinct points on a circle. Take one that misses the center $O$ and join its endpoints to $O$. Both new segments are radii, so the triangle is isosceles. The perpendicular from $O$ to the chord splits it in half.

For the circle in the drawing, the radius is 10 and the perpendicular gap is 6. Call the half-chord $x$. Then
$ x^2 = 10^2 - 6^2 = 64. $
The half-chord has length 8, so the whole chord has length 16. A frequent mistake is to stop after the square root and report 8.

If the gap is zero, the chord passes straight through the center. It is a *diameter* of length twice the radius. As the gap increases toward the radius, the half-chord shrinks. At a gap equal to the radius the line touches the circle just once, so there are no longer two distinct endpoints.

== Keep the letters until the end

Take a square and an equilateral triangle, each with side $s$. We can calculate the square’s diagonal and the triangle’s height for every possible size at once.

#plate[
  #image("../art/pythagorean-theorem-special.svg", width: 97%, alt: "A square has diagonal d and sides s. An equilateral triangle has altitude h splitting the base into halves of length s over two.")
][At left the unknown is the hypotenuse. At right the unknown is a leg.]

The square has two legs of length $s$ in each half, so $d^2 = 2 s^2$. The positive root gives $d = s sqrt(2)$. A square of side 6 cm has diagonal $6 sqrt(2)$~cm.

#block(breakable: false)[
The equilateral triangle has all three sides equal. Use the fold to get a leg of length $s/2$ and a hypotenuse of length $s$. The other leg satisfies
$ h^2 = s^2 - (s/2)^2 = s^2 - s^2/4 = (3 s^2)/4. $
]
Taking the positive root gives $h = (s sqrt(3))/2$. For side 6 cm, the height is $3 sqrt(3)$ cm. Squaring $s/2$ also squares the denominator. Keeping it as 2 would give the wrong height.

#worked[Find an edge from the height][
  An equilateral panel must stand exactly 12 cm high. Set $12 = (s sqrt(3))/2$. Multiply by 2 and divide by $sqrt(3)$ to find $s = 24/sqrt(3)$. Multiply top and bottom by $sqrt(3)$ to write the same length as $8 sqrt(3)$ cm. Substitution gives $(8 sqrt(3) dot sqrt(3))/2 = 12$, as required.
]

#practice[
+ A triangular panel has equal sides of 17 cm and base 16 cm. Find the height to the base and its area.
+ A chord of length 24 lies in a circle of radius 13. Find its perpendicular distance from the center.
+ A circle has radius 8. Compare the lengths of two chords at distances 3 and 5 from the center. Which is longer and by how much, to the nearest tenth?
+ A square tile has diagonal 14 cm. Find its area and its exact side length.
+ Six equilateral triangles of side 4 cm fit around a common vertex to make a regular hexagon. Use a height to find the exact area of the hexagon.
][
+ The fold gives a half-base of 8 cm. The height is $sqrt(17^2 - 8^2) = sqrt(225) = 15$ cm. Its area is $(16 dot 15)/2 = 120 "cm"^2$.
+ Half the chord measures 12. With hypotenuse 13 the perpendicular gap is $sqrt(13^2 - 12^2) = sqrt(25) = 5$.
+ The lengths are $2 sqrt(8^2 - 3^2) = 2 sqrt(55)$ and $2 sqrt(8^2 - 5^2) = 2 sqrt(39)$. The nearer chord is longer. Their difference $2(sqrt(55) - sqrt(39))$ is approximately 2.3 units.
+ We have $2 s^2 = 14^2 = 196$. The area $s^2$ is $98 "cm"^2$. The side is $sqrt(98) = 7 sqrt(2)$ cm because $98 = 49 dot 2$.
+ One triangle has height $(4 sqrt(3))/2 = 2 sqrt(3)$ cm. Its area is $(4 dot 2 sqrt(3))/2 = 4 sqrt(3)$ square centimeters. Six such triangles cover $24 sqrt(3) "cm"^2$.
]

= A diagonal through space

Find a small rectangular box. Lay a pencil along a diagonal of its base. Keep one end fixed and lift the other toward the far upper corner directly above it. A pencil that reached the floor corner now falls short. Which right triangle explains the extra length?

== Take the floor first

Mark one lower corner $A$, the next corner $B$, and the diagonally opposite floor corner $C$. The point directly above $C$ is $G$. In a rectangular box the three edge directions meet one another at right angles.

#plate[
  #image("../art/pythagorean-theorem-box.svg", width: 98%, alt: "A rectangular box has base edges p and q, height h, floor diagonal AC labeled d and space diagonal AG labeled L. The triangle ACG is shaded.")
][The colored slice cuts through the box. Point $C$ lies directly below $G$.]

Let the base edges have lengths $p$ and $q$. The right angle at $B$ lies in the floor, so the floor diagonal $d$ satisfies $d^2 = p^2 + q^2$.

The upright $C G$ is perpendicular to the entire plane of the floor. In particular it meets every floor line through $C$ at a right angle, including $C A$. The second triangle, $A C G$, stands upright inside the box. Its legs are $d$ and the height $h$.

#plate[
  #image("../art/pythagorean-theorem-box-pair.svg", width: 99%, alt: "Triangle ABC has legs p and q and hypotenuse d. Triangle ACG has legs d and h and hypotenuse L.")
][Viewed face on, the two right angles become easier to see. Segment $A C$ is shared.]

Call the *space diagonal* $A G$ of length $L$. In the second triangle,
$ L^2 = d^2 + h^2 = p^2 + q^2 + h^2. $
Take the positive square root only at the end. You can start with a diagonal on any face and then use the remaining perpendicular dimension. The same three squares appear in a different order.

#worked[Will a straight strip reach?][
  A box measures 6 cm by 3 cm by 2 cm inside. Take the 6 by 3 face as the base. Its diagonal has square $36 + 9 = 45$. The full diagonal has square $45 + 4 = 49$, so its length is exactly 7 cm.

  Switch the base to 3 by 2. This gives $d^2 = 13$ and $L^2 = 13 + 36 = 49$ again. A very thin strip of length 7 cm just spans the opposite corners. The shape of a thick object would require more measurements.
]

== Pick two points inside

Choose a corner as the origin. Measure positions $(x,y,z)$ along three perpendicular edge directions. Think of $x$ and $y$ as the two floor directions and $z$ as height. Any two points $P$ and $Q$ are opposite corners of a smaller box aligned with those directions, unless a dimension vanishes.

#plate[
  #image("../art/pythagorean-theorem-points.svg", width: 96%, alt: "Two interior points P and Q differ in the three mutually perpendicular directions delta x, delta y and delta z. The segment PQ cuts across the smaller box.")
][The symbol $Delta$ means change. For example, $Delta x$ is the ending value of $x$ minus its starting value.]

The smaller box has edge lengths given by the sizes of the three changes. Their signs vanish when squared. If one change is zero the box flattens into a rectangle, and the same calculation still works.

#worked[Follow a moving light in a model][
  A point moves from $(1,5,2)$ to $(5,3,6)$, with positions in centimeters. Its changes are $4,-2,4$. The straight distance between the endpoints is
  $ sqrt(4^2 + (-2)^2 + 4^2) = sqrt(36) = 6 "cm". $
  Moving one coordinate at a time would require $4 + 2 + 4 = 10$ cm.
]

== Why the full diagonal is longest

For two points anywhere inside the box, the horizontal change along the first edge direction cannot exceed $p$ in size. The other two changes are bounded by $q$ and $h$. So their squared distance cannot exceed $p^2 + q^2 + h^2$. Opposite corners reach this bound. This proves that the space diagonal is as long as any straight segment that fits inside.

== A sphere around a box

Imagine a transparent ball just large enough to hold all eight corners of the box. Where should its center go?

#plate[
  #image("../art/pythagorean-theorem-center.svg", width: 81%, alt: "The four space diagonals of a rectangular box have the same midpoint M.")
][Starting from $M$, every corner lies half a box length, half a width, and half a height away in the three directions.]

The distance from $M$ to each corner has square
$ (p/2)^2 + (q/2)^2 + (h/2)^2 = (p^2 + q^2 + h^2)/4. $
Each corner is therefore $L/2$ from $M$. A ball of radius $L/2$ works. No smaller one could hold two opposite corners because those points are $L$ apart and a ball’s longest straight segment is a diameter. To see the last fact, going via the center takes at most two radii.

#practice[
+ A carton measures 4, 4, and 7 cm inside. Find its longest straight segment.
+ A box has floor edges 8 and 9 and a space diagonal of 17. Find its height.
+ Find the distance from $(2,1,6)$ to $(4,7,3)$. Which coordinate decreases?
+ A cube has edge $s$. Find its face diagonal and space diagonal in terms of $s$. If the space diagonal is 12, find $s$ exactly.
+ A student claims that a box with a floor diagonal of 10 and height 10 can hold a straight segment of length 15 because both fit within a total of 20. Decide using a square comparison.
][
+ The longest segment joins opposite corners. Its length is $sqrt(4^2 + 4^2 + 7^2) = sqrt(81) = 9$ cm.
+ The height satisfies $h^2 = 17^2 - 8^2 - 9^2 = 289 - 64 - 81 = 144$. Its positive value is 12.
+ The changes are $4 - 2 = 2$, $7 - 1 = 6$, and $3 - 6 = -3$. The third coordinate decreases. The distance is $sqrt(4 + 36 + 9) = 7$.
+ The face diagonal $s sqrt(2)$ has square $2 s^2$. Add $s^2$ to get $3 s^2$, so the space diagonal is $s sqrt(3)$. Thus $s = 12/sqrt(3) = 4 sqrt(3)$.
+ The largest squared length available is $10^2 + 10^2 = 200$. The proposed segment has squared length 225. Since $225 > 200$, it cannot fit. The sum 20 describes a bent path.
]

= Walk on the faces

A tiny ant must travel from $A$ to the opposite corner $G$ of a sealed rectangular box. It may walk anywhere on the surface. A direct line through the air inside is out of reach. Is a walk along the edges the shortest remaining possibility?

Fold a piece of paper along a straight line and draw a route across the fold. Open the paper again. Each piece keeps its length, and the crossing stays on the same edge. This lets you compare routes on a flat sheet.

== Open two faces

Take a box whose base is $p$ by $q$ and whose height is $h$. Start on the base. Cross over its far edge to the back wall. These two faces share an edge of length $p$.

#plate[
  #image("../art/pythagorean-theorem-unfold.svg", width: 100%, alt: "A route from A to G crosses a shared edge at X. Unfolding the floor and back into one rectangle makes the route straight.")
][Unfold at $X$. The rectangle has width $p$ and height $q + h$.]

The shortest path between the corners of the opened rectangle is its diagonal. It crosses the shared edge between its endpoints, so it folds back to a valid path. The length on this pair of faces is
$ sqrt(p^2 + (q + h)^2). $
The order matters. The two widths across the fold lie along one direction when the faces are open. Add them *before* squaring.

== Three different rectangles

Use the box of lengths 6, 3, and 2 from the previous lesson. The shared edge may have any of the three lengths. In each case the remaining two lengths join into one side of the opened rectangle.

#plate[
  #image("../art/pythagorean-theorem-routes.svg", width: 100%, alt: "Three two-face rectangles have dimensions 6 by 5, 3 by 8, and 2 by 9. Each has a diagonal from one corner to the opposite.")
][The drawings use different scales. Compare the squared lengths under the rectangles.]

#worked[Choose the winning pair][
  For a shared edge of length 6, the squared length is $6^2 + 5^2 = 61$. For length 3 it is $3^2 + 8^2 = 73$. For length 2 it is $2^2 + 9^2 = 85$.

  The shortest of these three paths has length $sqrt(61) ≈ 7.81$. This exceeds the inside diagonal of 7 and improves on the edge walk of $6 + 3 + 2 = 11$.
]

Could a longer sequence of faces allow an even shorter walk? To settle the question we need to know every possible route has been accounted for.

== Why two faces suffice

Color the three faces containing $A$ green and the three faces containing $G$ orange. Every face receives one color. A *net* is an arrangement of the faces opened flat along selected edges. This net shows which faces belong to each group. Folding it back joins some edges that are apart on the page.

#plate[
  #image("../art/pythagorean-theorem-net.svg", width: 99%, alt: "A box net has front, left and base faces in light green containing A, and right, back and top faces in orange containing G. Some corners repeat after cutting.")
][The repeated copies of $A$ become one corner. The same happens to $G$. A route from one corner to the other has to change color.]

Pick a point $X$ where the route passes from a green face to an orange one. It lies on an edge shared by the two colors. If the crossing happens at a vertex, choose two differently colored faces meeting along an edge there.

Both $A$ and $X$ belong to that green face. The straight segment in the face from $A$ to $X$ is no longer than whatever route came before $X$. Likewise, joining $X$ directly to $G$ inside the orange face is no longer than the remaining walk. This gives a route on two adjacent faces at least as short as the original one.

Unfolding that pair can only improve the choice of crossing point. Thus no walk around extra faces can beat the best of the three rectangles.

== Predict the best fold

The squared length $p^2 + (q + h)^2$ expands to $p^2 + q^2 + h^2 + 2 q h$. All choices contain the same three individual squares. Only the last product changes. To make that product as small as possible, add the two shortest dimensions together in the unfolded rectangle. Use the longest edge as the shared fold.

== Mark the crossing before folding

A route drawn on the flat sheet is easy to copy onto the box if you know where it crosses the fold. Open the two faces of widths 3 and 2 along their common edge of length 6.

#plate[
  #image("../art/pythagorean-theorem-crossing.svg", width: 67%, alt: "The diagonal of a 6 by 5 rectangle crosses the fold after three of five equal diagonal steps.")
][Divide both directions into five equal steps. The little rectangles all have the same shape and size.]

Each diagonal step goes across $6/5$ units and up 1 unit. The step diagonals line up because each one is a slide of the last. After three steps you have risen 3 units to the fold. You have also moved right $3 dot (6/5) = 3.6$ units. Mark that distance from the left end of the shared edge. Fold the sheet to see the two legs of the walk.

#practice[
+ A cube has edge 5 cm. Compare the direct distance through it, the shortest distance on its faces, and the shortest walk using only its edges.
+ A box measures 8, 5, and 3. Write all three squared surface lengths for opposite corners. Which shared edge wins?
+ On a box with lengths 10, 6, and 4, the best unfolded route is the diagonal of a square. Explain why, and find its exact length.
+ A route between opposite corners crosses the shared edge at its midpoint, going straight on each face. Must it be shortest on those faces? Compare the case of two equal widths with widths of 2 and 6.
+ For a box with positive dimensions $p,q,h$, prove that even the shortest surface route is longer than the direct segment inside.
][
+ The direct length is $sqrt(3 dot 5^2) = 5 sqrt(3)$ cm. Two faces open to a 5 by 10 rectangle, giving $sqrt(125) = 5 sqrt(5)$ cm. The edge walk takes three edges, or 15 cm. Their squares are 75, 125, and 225 in that order.
+ For shared edge 8, $8^2 + (5 + 3)^2 = 128$. For edge 5, $5^2 + (8 + 3)^2 = 146$. For edge 3, $3^2 + (8 + 5)^2 = 178$. The minimum is 128, using the 8-unit edge.
+ The two smaller lengths add to the largest, $6 + 4 = 10$. The best fold has length 10 and the opened width is also 10. Its diagonal is $10 sqrt(2)$.
+ No. With equal widths the fold midpoint is the center of the open rectangle, on its diagonal. For widths 2 and 6 the fold is a quarter of the way up. The diagonal reaches it after a quarter of the width. A midpoint route bends here, so it is longer.
+ Each possible squared surface distance includes $p^2 + q^2 + h^2$, the inside square, plus twice the product of two positive dimensions. The extra term is positive even in the smallest case. Taking positive square roots preserves the strict inequality.
]

= Build a square root

A rectangular card measures 9 cm by 4 cm. Find a square of the same area. You can answer by multiplication and a square root. Can you also locate its side length on paper using a straightedge and compass, even when the answer is irrational?

#plate[
  #image("../art/pythagorean-theorem-equal-area.svg", width: 93%, alt: "A rectangle of width 9 and height 4 has the same area as a square of side 6.")
][The rectangle gives two different lengths. The square needs one common length that works in both directions.]

== A semicircle does the calculation

Draw a straight segment $P Q$ of length 13 cm. Mark $D$ on it so that $P D = 9$ cm and $D Q = 4$ cm. Find the midpoint $M$ of $P Q$. With the compass tip at $M$, draw the upper half of the circle through $P$ and $Q$.

Through $D$ draw a perpendicular to the segment, meeting the semicircle at $T$. Measure $D T$. You should get close to 6 cm. Now find the right triangle that explains why.

#plate[
  #image("../art/pythagorean-theorem-semicircle.svg", width: 97%, alt: "D divides diameter PQ into lengths 9 and 4. M is the midpoint of the diameter. The perpendicular DT reaches the semicircle, making triangle MDT right at D.")
][Join $M$ to $T$. The new segment is a radius. The horizontal leg $M D$ is the difference between 9 and 6.5.]

#worked[Check the construction][
  The radius $M T$ is half the diameter, or 6.5 cm. The short horizontal leg $M D$ is $9 - 6.5 = 2.5$ cm. With $D T = h$,
  $ h^2 = 6.5^2 - 2.5^2 = 42.25 - 6.25 = 36. $
  Thus $h = 6$ cm, exactly the side length of a square of area $36 "cm"^2$.
]

To make the midpoint without measuring, swing equal arcs of radius greater than half $P Q$ from its two ends so that they intersect above and below. Join the crossings. The line cuts $P Q$ at its midpoint and at a right angle because each crossing is equally far from the endpoints. To put a perpendicular at $D$, first mark equal distances either side of $D$. Apply the same construction to those two marks.

== Replace the measurements by letters

Suppose the rectangle has side lengths $u$ and $v$, with $u > v > 0$. Lay them end to end to make the diameter. The radius is $(u + v)/2$. The distance from the midpoint to the join is $u - (u + v)/2 = (u - v)/2$.

To find the square on the vertical leg, subtract the square on the horizontal leg from the square on the radius.
$ h^2 = ((u + v)/2)^2 - ((u - v)/2)^2
   = ((u + v)^2 - (u - v)^2)/4. $
Expanding the numerator cancels $u^2$ and $v^2$, leaving $4 u v$. Dividing by 4 gives $h^2 = u v$. Thus $h = sqrt(u v)$, the side of the desired square. If $u = v$, the join itself is the center, and the perpendicular is a radius of length $u$.

For a length of $sqrt(7)$ units, lay out lengths 7 and 1. To construct $sqrt(15)$ you can use 5 and 3. Both pieces can be shorter than the number under the root.

== A growing chain of roots

There is a second way to construct roots of whole numbers. Start with a segment $O P_1$ of length 1. At $P_1$ put a unit segment perpendicular to $O P_1$. Name its endpoint $P_2$ and join $O$ to $P_2$. The new length is $sqrt(2)$.

#plate[
  #image("../art/pythagorean-theorem-spiral.svg", width: 74%, alt: "A spiral fan of nine right triangles grows from O. Each new outer edge has length 1 and meets the previous radius at right angles, ending at P ten.")
][At every step turn the same way. The next unit edge is perpendicular to the latest segment from $O$.]

The next leg is again 1, so $(O P_3)^2 = 2 + 1 = 3$. Every added triangle increases the *square* of the distance from $O$ by exactly one. If $O P_n = sqrt(n)$, then the next new length is $sqrt(n + 1)$. You can now predict any spoke without adding up the individual lengths.

== Put a root on a number line

The compass can carry a result to another drawing. Construct a right triangle on the number line with legs of 2 units along the line and 1 unit up. The sloping side from 0 to $T$ measures $sqrt(5)$.

#plate[
  #image("../art/pythagorean-theorem-transfer.svg", width: 94%, alt: "T is one unit above 2. An arc centered at 0 swings from T to the positive number line just beyond 2, locating the square root of 5.")
][Leave the point of the compass at 0. The arc keeps the distance to 0 fixed.]

Check your mark against two ordinary decimals. Since $2.2^2 = 4.84$ and $2.3^2 = 5.29$, it should fall between 2.2 and 2.3. Try transferring the spoke $O P_5$ to the same line. Which differences can you attribute to pencil width?

#practice[
+ Use the semicircle method for a 16 by 9 rectangle. Find the radius, the short horizontal leg, and the new side length.
+ Choose two positive whole-number pieces for a diameter that constructs $sqrt(24)$. Can you use a shorter diameter than $24 + 1$?
+ In the spiral find the first three spokes after $O P_1$ that have whole-number lengths. You may need to continue past the diagram.
+ If every unit in the spiral is replaced by a length of 2 cm, including the first spoke, find $O P_5$ and explain how the rule changes.
+ Which is longer, the growth of the spoke from $P_1$ to $P_2$ or from $P_8$ to $P_9$? Explain why adding the same square area can produce different length changes.
][
+ The diameter is $16 + 9 = 25$, so the radius is 12.5. The horizontal leg measures $16 - 12.5 = 3.5$. The new side is $sqrt(12.5^2 - 3.5^2) = sqrt(144) = 12$.
+ Choose 6 and 4. Their product is 24 and the diameter is only 10. The radius is 5 and the gap from the midpoint is 1. The height is $sqrt(25 - 1) = sqrt(24)$.
+ The length $sqrt(n)$ is a whole number exactly when $n$ is a perfect square. After 1 come $4,9,16$, so the spokes $O P_4$, $O P_9$, and $O P_16$ measure 2, 3, and 4.
+ The first squared length is 4 and every step now adds $2^2 = 4$. The fifth squared length is 20, so $O P_5 = sqrt(20) = 2 sqrt(5)$ cm. In general each length doubles to $2 sqrt(n)$ cm.
+ The first increase is $sqrt(2) - 1 ≈ 0.414$. The later one is $3 - sqrt(8) ≈ 0.172$. For successive lengths $b > a$, $1 = b^2 - a^2 = (b - a)(b + a)$. The increase $b - a = 1/(b + a)$ gets smaller as the lengths grow.
]

= The exhibition room

A rectangular gallery is 12 m long, 4 m wide, and 3 m high. A designer wants a continuous stripe of light from one bottom corner $A$ to the opposite ceiling corner $G$. Compare three possible ways to run it. The first goes straight through open space, the second follows only room edges, and the third stays flat against the room’s surfaces but may cross a wall or floor diagonally.

#plate[
  #image("../art/pythagorean-theorem-exhibit.svg", width: 99%, alt: "The gallery has dimensions 12 by 4 by 3. A dashed line goes straight to G, while a solid route touches the far floor edge at X.")
][At $X$ the route passes from the floor to the back wall. The dashed route misses every surface between its endpoints.]

Before working through the design, rank the routes by length. Then decide whether 14 m of strip would suffice for each. Ignore thickness and overlap. These assumptions let us compare the paths themselves.

== Two quick decisions

The direct length has square $12^2 + 4^2 + 3^2 = 144 + 16 + 9 = 169$. It is exactly 13 m. For an edge walk you must travel the full length, width, and height in separate moves. The shortest edge walk therefore takes $12 + 4 + 3 = 19$ m.

We have enough for the direct route and too little for the edge walk. The shortest surface route lies somewhere between. Which two faces should we choose?

== Where should the stripe turn?

To minimize the surface distance, use the longest shared edge as the fold. The floor and back wall meet on a 12 m edge, so we can use them. The unfolded rectangle measures 12 m across and $4 + 3 = 7$ m high.

#plate[
  #image("../art/pythagorean-theorem-seam.svg", width: 100%, alt: "The floor and wall open to a rectangle 12 meters across and 7 high. Its diagonal crosses the fold at X to the right of the fold midpoint E.")
][The straight diagonal in the unfolded drawing is the best surface route. The dashed route is forced through the midpoint $E$.]

Its length is $sqrt(12^2 + 7^2) = sqrt(193)$ m. Since $193 < 196 = 14^2$, a 14 m strip is long enough. A decimal gives about 13.8924 m. The difference from the direct route is about 89 cm.

To locate the turn, divide the opened rectangle into seven equal rows and seven equal columns. Its diagonal travels across one column while rising through one row. At the fold it has climbed 4 m, so it has crossed four columns. Each column is $12/7$ m wide. Thus
$ P X = 4 dot 12/7 = 48/7 "m" ≈ 6.86 "m". $

#worked[Check the mark from the other end][
  Starting at $G$, move down three of the seven rows. You travel $3 dot 12/7 = 36/7$ m to the left. This puts the turn $36/7$ m from $Q$. The distances sum to $(48 + 36)/7 = 12$ m as required.
]

== An existing opening changes the answer

Suppose the stripe must pass through an opening at $E$, exactly halfway along the 12 m fold. Can the crew use a leftover strip 13.90 m long? The unrestricted route would fit because $13.90^2 = 193.21 > 193$. The allowed route now has two straight pieces, one across each face.

The floor piece has changes of 6 m and 4 m. The wall piece has changes of 6 m and 3 m. Add their *lengths* because the route must bend at $E$ on the unfolded sheet.
$ A E + E G = sqrt(6^2 + 4^2) + sqrt(6^2 + 3^2)
  = sqrt(52) + sqrt(45). $

A calculator gives about 13.9193 m. Rounding too early to tenths gives $7.2 + 6.7 = 13.9$, which would suggest an exact fit. Can we prove the shortage without trusting the last displayed decimal?

#worked[Use one-sided estimates][
  Square 7.21 to get 51.9841, just below 52. Square 6.70 to get 44.89, below 45. Since these are positive,
  $ sqrt(52) + sqrt(45) > 7.21 + 6.70 = 13.91. $
  The available strip is too short even by this lower estimate. The opening must move, or the length must increase. A 14 m strip still works, since $7.22^2 > 52$ and $6.71^2 > 45$ give a total below 13.93 m.
]

== Check the design on paper

Draw the opened floor and wall at a scale of 1 cm for 1 m. Mark the midpoint and the optimal crossing separately. Use a straightedge to rule both routes. Fold at the shared edge. The optimal path now bends in space while keeping its shortest possible length on the surfaces.

#plate[
  #table(columns: (1.6fr, 1.4fr, 1fr),
    [Route], [Length in m], [13.90 m fits?],
    [Open space], [$13$], [Yes],
    [Best surface], [$sqrt(193)$], [Yes],
    [Via $E$], [$sqrt(52) + sqrt(45)$], [No],
    [Edges only], [$19$], [No],
  )
][On the drawing the two surface routes may look equally long. Their exact lengths place them on opposite sides of the available length.]

#plate[
  #image("../art/pythagorean-theorem-choice.svg", width: 84%, alt: "Y lies left of E on the fold. The ray from A through E crosses YG at V. The two routes from A pass through Y and E respectively.")
][For the final challenge, extend $A E$ until it meets $Y G$ at $V$. Compare segments that form two small triangles.]

#practice[
+ Test the other two pairs of face widths for this room. Give their squared route lengths and compare with 193.
+ If the stripe crosses the shared edge 7 m from $P$ instead, find its exact length. Does a 13.90 m strip suffice? Use upper estimates precise enough to justify your decision.
+ The designer proposes a smaller model of the whole room at a length scale of $1:50$. In centimeters find the three room dimensions and the direct distance between opposite corners in that model.
+ In the original gallery, a second open-air stripe joins the midpoints of two opposite vertical corner edges. Both endpoints are halfway up. How long is it, and why is this a two-dimensional calculation?
+ A different room has a floor measuring 9 m by 12 m. Its direct floor-to-opposite-ceiling diagonal is 17 m. Find its height and shortest surface route between those two corners. Explain how you chose the fold.
+ The crossing may be anywhere on the left half of the gallery fold, from $P$ to $E$ inclusive. Prove that the midpoint $E$ is the best allowed crossing. For another choice $Y$, compare $A Y + Y V$ with $A V$, then $E V + V G$ with $E G$. Can the 13.90 m strip now work?
][
+ Sharing the 4 m edge gives $4^2 + (12 + 3)^2 = 16 + 225 = 241$. Sharing the 3 m edge gives $3^2 + (12 + 4)^2 = 9 + 256 = 265$. Both exceed 193, confirming the chosen fold.
+ On the floor the changes are 7 and 4. On the wall they are $12 - 7 = 5$ and 3. The total is $sqrt(65) + sqrt(34)$ m. Since $8.063^2 = 65.011969 > 65$ and $5.831^2 = 34.000561 > 34$, the sum is below $8.063 + 5.831 = 13.894$ m. The strip fits.
+ Convert to centimeters before dividing by 50. The dimensions are $1200/50 = 24$, $400/50 = 8$, and $300/50 = 6$ cm. The direct length scales from 1300 cm to 26 cm. Check $24^2 + 8^2 + 6^2 = 676 = 26^2$.
+ There is no change in height. A horizontal slice halfway up is a 12 by 4 rectangle. Its diagonal has length $sqrt(12^2 + 4^2) = sqrt(160) = 4 sqrt(10)$ m.
+ The floor diagonal is $sqrt(9^2 + 12^2) = 15$ m. The height is $sqrt(17^2 - 15^2) = sqrt(64) = 8$ m. Use the longest edge, 12 m, as the fold so the two smaller widths join. The route is $sqrt(12^2 + (9 + 8)^2) = sqrt(433)$~m.
+ The ray $A E$ lies to the right of $Y$ at the fold and to the left of $G$ at the top, so $V$ lies between $Y$ and $G$. By the triangle inequality $A Y + Y V > A V = A E + E V$. Now $E V + V G > E G$. Combining these gives $A Y + Y G > A E + E G$. Every crossing to the left costs more, so even the best allowed crossing needs over 13.90 m.

#plate[
  #image("../art/pythagorean-theorem-last-box.svg", width: 97%, alt: "A right triangle with legs 12 and 9 has hypotenuse 15. That length becomes the base of a second right triangle with height 8 and hypotenuse 17.")
][In problem 5, carry the 15 m floor diagonal into a vertical slice to recover the missing height. The 17 m segment in this slice runs through the room.]
]
