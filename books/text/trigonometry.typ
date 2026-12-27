#import "../press.typ": *
#show: course.with("trigonometry", 15, 18, [When will a moving cabin on an observation wheel appear above a screen?])
#start[You can use fractions and square roots, solve linear and simple quadratic equations, apply the Pythagorean theorem, and plot signed coordinates.][You will measure inaccessible lengths, solve triangles, build a periodic model, and predict an interval of visibility using both rotation and a line of sight.]

= What stays fixed along a slope?

Stretch a string in a straight line from the left end of a table up to a point on a wall. At several places along the table measure the height of the string above it. Doubling the horizontal distance from the start seems to double the height. What does this tell us about the angle made by the string?

First check three tools. A right triangle has legs 3 and 4. Find its hypotenuse. A second triangle has both legs $2.5$ times as long. Find its hypotenuse too. Then solve $h/10 = 3/4$.

The first hypotenuse is $sqrt(3^2 + 4^2)=5$. The second is $sqrt(7.5^2+10^2)=12.5$. For the equation, multiply both sides by 10 to get $h=7.5$. These are just the dimensions in the drawing.

#plate[
  #image("../art/trigonometry-nested.svg", width: 79%, alt: "Two right triangles share a rising line from O. The first runs 4 and rises 3 to A. The second runs 10 and rises 7.5 to D. At O both have the same angle theta.")
][The upright segments $A B$ and $D C$ meet the same sloping line. The horizontal legs start at $O$.]

== Why the ratios stay fixed

Enlarge triangle $O B A$ about $O$ until $B$ reaches $C$. The upright leg remains perpendicular to the horizontal leg. Its top must lie on the original sloping ray. Only one point meets both requirements, namely $D$. The scale factor is $10/4=2.5$, and every length is multiplied by that factor. This is an example of *similarity*.

Any two right triangles sharing one acute angle can be arranged this way by moving them and, if necessary, turning one over. Their corresponding side lengths may differ, but dividing them cancels the scale factor. For instance
$ (A B)/(O B) = 3/4 = 7.5/10 = (D C)/(O C). $

An angle now gives us useful information even when we cannot measure every side. We just need to identify what each side does relative to the angle.

== Name the sides from your viewpoint

#plate[
  #image("../art/trigonometry-relabel.svg", width: 100%, alt: "Two copies of one right triangle. Relative to alpha the vertical leg is opposite and the base adjacent. Relative to beta the base is opposite and the vertical leg adjacent. The hypotenuse stays the same.")
][Choose the acute angle first. Switching to the other acute angle exchanges the two shorter sides’ jobs.]

The *hypotenuse* is the side across from the right angle. The *opposite leg* is across from the chosen acute angle. The *adjacent leg* is the leg touching that acute angle. Although the hypotenuse also touches the angle, reserve “adjacent” for the leg.

#idea[Three ratios for an acute angle][
  Write $o,a,h$ for opposite leg, adjacent leg, and hypotenuse, measured in a common unit. Define the sine, cosine, and tangent by
  $ sin theta = o/h, quad cos theta = a/h, quad tan theta = o/a. $
  Each quotient is a number with no units. A change from meters to centimeters multiplies numerator and denominator by 100.
]

#plate[
  #image("../art/trigonometry-turned.svg", width: 84%, alt: "A tilted right triangle ABC has its right angle at B. The sides AB, BC, and AC have lengths 12, 5, and 13. Theta is at A.")
][Ignore the tilt of the page. The square at $B$ tells you which side is the hypotenuse.]

#worked[Three ratios, then a check][
  From $A$ look across to $B C=5$. The touching leg is $A B=12$ and the hypotenuse is $A C=13$. This gives
  $ sin theta = 5/13, quad cos theta = 12/13, quad tan theta=5/12. $
  The tangent also equals $(sin theta)/(cos theta)$ because division cancels the shared denominator 13. The same cancellation works for every acute angle.
]

Sine and cosine here are positive and below 1 because each leg is shorter than the hypotenuse. Tangent can be greater than 1. At $C$ in the tilted triangle, the opposite leg is 12 and the adjacent one 5, so the tangent there is $12/5$.

== Build a triangle from a fraction

If $sin theta = 2/3$, must the triangle actually have sides of lengths 2 and 3? Those lengths are a convenient choice for the opposite leg and hypotenuse. They give an adjacent leg of $sqrt(3^2-2^2) = sqrt(5)$. Thus
$ cos theta = sqrt(5)/3, quad tan theta = 2/sqrt(5). $
We could equally well use 6 and 9. Then the remaining side would be $sqrt(81-36)=sqrt(45)=3 sqrt(5)$. Check that dividing the lengths still gives the same two ratios. The fraction records a shape, leaving the size free.

== Switch the angle and change the size

#plate[
  #image("../art/trigonometry-scale.svg", width: 96%, alt: "A 3, 4, 5 right triangle and a 6, 8, 10 right triangle have matching acute angles theta and phi. Theta is opposite the shorter leg.")
][Changing the size leaves each ratio fixed. Changing the viewing angle swaps the roles of the legs.]

The two acute angles add to $90 degree$, so $phi = 90 degree - theta$. In either triangle $sin theta = cos phi$ and $cos theta = sin phi$. Such angles are *complementary*. Their tangents multiply to 1 since $(o/a)(a/o)=1$.

#worked[Find an unknown side from one ratio][
  A ramp has $sin theta=3/5$ and its sloping length is 8 m. Let its rise be $y$. Then $y/8 = 3/5$, so $y = 4.8$ m. Its horizontal run is $sqrt(8^2-4.8^2)=6.4$ m. The check $4.8/6.4=3/4$ matches the tangent in the drawing.
]

#practice[
+ In the tilted triangle, give sine, cosine, and tangent for the angle at $C$.
+ A right triangle has legs 8 and 15. For the angle opposite the leg of length 8, find the three ratios.
+ An acute angle has tangent $7/24$. Draw a triangle that realizes this ratio. Find its sine and cosine.
+ Two ramps rise 1.2 m. One has horizontal run 3 m and the other 4.5 m. Find the tangent of each slope angle and decide which is steeper.
+ In a right triangle $sin alpha = 4/5$. For the other acute angle $beta$, find $cos beta$ and $tan beta$. Explain why you can do this without knowing the actual lengths.
][
+ At $C$ the opposite side is $A B=12$, the adjacent leg is $B C=5$, and the hypotenuse is 13. The ratios are $12/13$, $5/13$, and $12/5$.
+ The hypotenuse is $sqrt(8^2+15^2)=17$. The ratios are $sin theta=8/17$, $cos theta=15/17$, and $tan theta=8/15$.
+ Use opposite leg 7 and adjacent leg 24. Their hypotenuse is $sqrt(49+576)=25$. Sine is $7/25$ and cosine is $24/25$.
+ The tangents are $1.2/3=0.4$ and $1.2/4.5=4/15$. The first ramp rises farther per meter of run. With a common horizontal run its sloping ray is higher, so it makes the larger angle.
+ Choose opposite leg 4 and hypotenuse 5 for $alpha$. The remaining leg is $sqrt(25-16)=3$. For $beta$ the adjacent leg is now 4 and the opposite leg 3. Thus $cos beta=4/5$ and $tan beta=3/4$. Any common scale factor cancels.
]

= From angles to lengths and back

You know the angle but have no triangle to measure. A calculator can supply a ratio. For a few important angles, a piece of square paper and an equilateral triangle give exact values and an independent check on the calculator.

== A diagonal makes $45 degree$

Draw a square of side 1. A diagonal divides it into two matching right triangles. In either one the legs agree, so the acute angles agree. They divide $90 degree$ equally.

#plate[
  #image("../art/trigonometry-forty-five.svg", width: 93%, alt: "A unit square has a diagonal of length square root two. The shaded half has equal legs and equal angles of 45 degrees.")
][The diagonal satisfies $c^2=1^2+1^2$. From either acute corner the two legs look the same.]

Thus
$ sin 45 degree = cos 45 degree = 1/sqrt(2) = sqrt(2)/2, $
and $tan 45 degree = 1/1=1$. The two forms of the sine agree because multiplying numerator and denominator by $sqrt(2)$ turns the denominator into 2.

== Split an equilateral triangle

Take an equilateral triangle of side 2. Its angles are equal and add to $180 degree$, giving $60 degree$ each. Join the top vertex $C$ to the midpoint $M$ of the base. Folding to match the two base corners shows that $C M$ is perpendicular to the base and splits the top angle in half.

#plate[
  #image("../art/trigonometry-thirty.svg", width: 83%, alt: "The altitude of an equilateral triangle of side two makes a right triangle with hypotenuse two, shorter leg one, and longer leg square root three. The acute angles are 30 and 60 degrees.")
][The altitude is $sqrt(2^2-1^2) = sqrt(3)$. Look from $C$ for $30 degree$ and from $B$ for $60 degree$.]

#plate[
  #table(columns: 4,
    [Angle], [Sine], [Cosine], [Tangent],
    [$30 degree$], [$1/2$], [$sqrt(3)/2$], [$1/sqrt(3)$],
    [$45 degree$], [$sqrt(2)/2$], [$sqrt(2)/2$], [$1$],
    [$60 degree$], [$sqrt(3)/2$], [$1/2$], [$sqrt(3)$],
  )
][The sine column increases while cosine decreases. Exchange $30 degree$ and $60 degree$ to check the complementary angles.]

#worked[A length given exactly][
  A right triangle has adjacent leg 7 cm and angle $60 degree$. Then $cos 60 degree=7/h=1/2$, so the hypotenuse is 14 cm. The opposite leg is $7 tan 60 degree = 7 sqrt(3)$ cm. Check the squares, $49 + 147 = 196 = 14^2$.
]

== Use a measured angle

For an angle of $22 degree$ the two special triangles do not give the answer. Set a scientific calculator to degree mode. Check $sin 30 degree=0.5$ before using a less familiar angle.

#plate[
  #image("../art/trigonometry-unknown.svg", width: 96%, alt: "A right triangle rises at 22 degrees from a horizontal run of 28 meters. Its vertical leg h is unknown.")
][The known side is adjacent to the angle and the unknown is opposite. Which ratio uses just those two lengths?]

#worked[Choose before calculating][
  Write $tan 22 degree=h/28$. After multiplying by 28 we have $h=28 tan 22 degree≈11.31$ m. If instead the unknown is the sloping length $s$, then $cos 22 degree=28/s$. Multiply by $s$ and divide by the cosine to get
  $ s=28/(cos 22 degree)≈30.20 "m". $
  The hypotenuse must exceed 28 m. Multiplying 28 by the cosine would give a shorter length, warning us of a reversed fraction.
]

When possible enter the full expression before rounding. Replacing $tan 22 degree$ by 0.4 first gives $h=11.2$ m, about 11 cm below the previous answer.

== Recover the angle

#plate[
  #image("../art/trigonometry-inverse.svg", width: 92%, alt: "The angle theta in a right triangle is opposite a leg of 5 and adjacent to one of 12. The hypotenuse is 13.")
][Any two sides determine a ratio. The third offers another route to the angle.]

The inverse tangent, written $arctan$, returns an angle from its tangent. For an acute angle the tangent increases as the ray turns upward because it meets a fixed vertical line at greater and greater height. Thus each positive ratio picks one acute angle.

Here $tan theta=5/12$, so $theta=arctan(5/12)≈22.62 degree$. You can also use $arcsin(5/13)$ or $arccos(12/13)$. A calculator often labels the inverse tangent key $tan^(-1)$. In this setting it asks for an angle. The reciprocal of the tangent is written $1/(tan theta)$.

#worked[An impossible request][
  Someone enters $arcsin(13/5)$ and sees a calculator error. Even before pressing a key we can explain why. An acute sine measures an opposite leg divided by a longer hypotenuse. The fraction $13/5$ exceeds 1. In the pictured triangle the correct input is $5/13$.

  A tangent input can exceed 1. At the other acute corner the tangent is $12/5$, so its angle is $arctan(12/5)≈67.38 degree$. The two angle estimates add to $90 degree$.
]

#practice[
+ Find the exact height and horizontal run of a straight 12 m slope at $30 degree$ above horizontal.
+ A square has diagonal 18 cm. Find its exact side length.
+ A line rises 7 m in a horizontal run of 18 m. Find its angle above the horizontal to the nearest tenth of a degree.
+ The opposite side of a right triangle is 9 cm and the acute angle is $38 degree$. Find the hypotenuse and adjacent leg to two decimal places.
+ A calculator gives approximately $-0.988$ when a student types sine of 30. What check rules this out for $30 degree$? What setting should the student check?
][
+ Height uses sine, $12 sin 30 degree=6$ m. Run uses cosine, $12 cos 30 degree=6 sqrt(3)$ m.
+ A diagonal splits the square into two right triangles with $45 degree$ angles. The side is $18 cos 45 degree = 9 sqrt(2)$ cm.
+ The rise divided by run is $7/18$. Apply the inverse tangent to get $arctan(7/18)≈21.3 degree$.
+ Sine gives $9/h=sin 38 degree$, so $h=9/(sin 38 degree)≈14.62$ cm. Tangent gives $9/a=tan 38 degree$, so $a=9/(tan 38 degree)≈11.52$ cm.
+ An acute sine is a positive length ratio. The equilateral triangle gives exactly $1/2$ here. Check for degree mode. A calculator in radian mode interprets 30 as a very different angle.
]

= Sight lines and bearings

A photographer stands on level ground 30 m from a vertical tower. With the camera lens 1.6 m above the ground, the photographer aims at the top. The lens points $27 degree$ above horizontal. Which part of the tower belongs to the right triangle?

#plate[
  #image("../art/trigonometry-sight.svg", width: 98%, alt: "At height 1.6 meters the lens points up at an elevation of 27 degrees. The matching angle of depression from the tower top is measured below a parallel horizontal line.")
][Extend a horizontal line through the lens. The unknown height $h$ starts at this line. All lengths are in meters.]

An angle of *elevation* is measured upward from the horizontal. An angle of *depression* is measured downward from the horizontal. Here the two horizontal lines are parallel, so the sight line cuts them at matching alternate interior angles. The angle of depression from the top to the lens is also $27 degree$.

#worked[Restore the missing piece][
  The camera sees a rise of $h=30 tan 27 degree≈15.286$ m. Include the lens height to get a tower height of about 16.89 m. The direct distance from lens to top is $30/(cos 27 degree)≈33.67$ m. The lens height is already accounted for in that sloping distance.
]

== When the ground distance is unknown

At another tower, a fence prevents measuring the full distance. Take two readings along a straight line toward its base. At the farther station $A$ the elevation is $30 degree$. At $B$, 20 m closer, it is $45 degree$. The instruments are at equal height above level ground.

#plate[
  #image("../art/trigonometry-baseline.svg", width: 97%, alt: "A and B are 20 meters apart on one horizontal line through C. The line to tower top T makes 30 degrees at A and 45 degrees at B. The unknown distances are BC equal to x and CT equal to h.")
][The two triangles share the height $h$. Their horizontal runs differ by the measured baseline of 20 m.]

The closer view gives $h=x tan 45 degree=x$. The farther one gives $h=(x+20)tan 30 degree=(x+20)/sqrt(3)$. Equate the two heights,
$ x=(x+20)/sqrt(3), quad (sqrt(3)-1)x=20. $
Thus $x=20/(sqrt(3)-1)$. To simplify, multiply top and bottom by $sqrt(3)+1$. The denominator becomes $3-1=2$, giving
$ x=10(sqrt(3)+1)≈27.32 "m". $
The tower top is about 27.32 m above instrument level. If each instrument is 1.6 m above ground, the full height is about 28.92 m.

A useful check is to compare the readings first. With equal heights of observation and a fixed top above them, approaching the base must increase the angle of elevation. Reversing the readings in the equations would ask for a negative ground distance.

== A direction measured from north

On a flat map, a *bearing* is measured clockwise from north. We write it with three digits before the degree sign. Due east has bearing $090 degree$, due south $180 degree$, and due west $270 degree$. Due north is $000 degree$.

#plate[
  #image("../art/trigonometry-bearing.svg", width: 99%, alt: "A 12 kilometer course at bearing 035 degrees goes 35 degrees clockwise from north. Its north part is adjacent and its east part opposite. The return direction on a compass is 215 degrees.")
][The angle starts at north. Label the legs relative to that direction before choosing sine or cosine.]

#worked[Resolve a map journey][
  Traveling 12 km on a bearing of $035 degree$ gives a northward change of $12 cos 35 degree≈9.83$ km and an eastward change of $12 sin 35 degree≈6.88$ km. With east as the first coordinate, the displacement is approximately $(6.88,9.83)$ km. North is the larger part because the bearing is closer to north than to east.

  Returning in a straight line reverses both components. The reverse bearing is $35 degree + 180 degree=215 degree$. A second reversal gives $395 degree$, the original $035 degree$ after removing one full turn.
]

== What a small angle uncertainty can do

An observer knows the horizontal distance to a marker is 35 m, but the elevation reading could be anywhere from $18 degree$ to $21 degree$. Before calculating, decide which extreme gives the higher marker.

#plate[
  #image("../art/trigonometry-uncertainty.svg", width: 96%, alt: "Sight lines of 18 and 21 degrees from the same point reach different heights at a vertical line 35 meters away.")
][At a fixed horizontal distance, greater elevation means greater height. The vertical gap is the range of plausible rises.]

Tangent increases through the acute angles. The rise therefore lies between $35 tan 18 degree≈11.372$ m and $35 tan 21 degree≈13.435$ m. An interval rounded outward to centimeters is $11.37 ≤ h ≤ 13.44$ m. A single calculator output with many digits would hide a range of more than two meters.

#practice[
+ From a lens 1.5 m above level ground, a roof 24 m away horizontally has elevation $32 degree$. Find its height above ground to the nearest tenth of a meter.
+ A camera on a platform is 36 m above a level field. A ground marker has angle of depression $38 degree$. Find its horizontal distance from the platform’s base.
+ A map journey goes 16 km on a bearing of $060 degree$. Find its exact east and north changes and the reverse bearing.
+ Two stations 18 m apart on a straight path toward a vertical mast measure angles of elevation of $30 degree$ and $60 degree$ to its top. Both lie on the same side of its base. Find the height above their common instrument level.
+ A sight line over 36 m of horizontal ground is read as $11 degree$ with an error of at most $1 degree$. Give an interval for the rise, rounded outward to two decimal places.
][
+ The rise is $24 tan 32 degree≈14.997$ m. Adding 1.5 m gives about 16.5 m.
+ The elevation from the marker is also $38 degree$. The vertical leg is 36 m. From $tan 38 degree=36/x$ we get $x=36/(tan 38 degree)≈46.08$ m.
+ The east change is $16 sin 60 degree=8 sqrt(3)$ km. North is $16 cos 60 degree=8$ km. Adding a half turn gives $240 degree$ for the return.
+ If the nearer run is $x$, then $h=x sqrt(3)=(x+18)/sqrt(3)$. Multiply through by $sqrt(3)$ to get $3x=x+18$, so $x=9$ m. The rise is $9 sqrt(3)$ m.
+ Use $36 tan 10 degree≈6.3478$ and $36 tan 12 degree≈7.6520$. Rounding the lower bound down and the upper up gives $6.34 ≤ h ≤ 7.66$ in meters.
]

= Take the angle around a circle

A wheel’s spoke starts pointing to the right and turns until it points up and to the left. The turn can exceed $90 degree$. A right triangle has no room for such a large acute angle, but the spoke still has a horizontal reach and a vertical reach. Those two signed coordinates extend our ratios to every turn.

== Set a starting direction

Put the center at the origin and draw a circle of radius 1, the *unit circle*. Begin at $(1,0)$ on the positive horizontal axis. Count counterclockwise turns as positive and clockwise turns as negative. This is the convention for mathematical angles on the plane. Bearings start at north and increase clockwise.

#plate[
  #image("../art/trigonometry-directions.svg", width: 99%, alt: "Two unit circles show a positive 124 degree turn from the positive horizontal axis and a negative 56 degree turn from the same start. The final arrows point in opposite directions.")
][A half turn separates the two final directions. A full turn would bring either arrow back to its own starting direction.]

The point at $-56 degree$ is also reached by turning $304 degree$ counterclockwise. Adding or subtracting any whole number of full turns leaves the endpoint fixed. The path the spoke swept can still be different.

== Coordinates recover the triangle ratios

#plate[
  #image("../art/trigonometry-first.svg", width: 85%, alt: "Point P on a unit circle in the first quadrant has coordinates x and y. Its perpendicular to the horizontal axis at M forms a right triangle OMP with hypotenuse 1.")
][For an acute turn the horizontal coordinate is the adjacent leg and the vertical coordinate the opposite leg, each divided by a radius of 1.]

At first take an acute angle $theta$. The horizontal leg is $x$ and vertical leg $y$. We already know $cos theta=x/1=x$ and $sin theta=y/1=y$. This suggests definitions that also work on the axes and in the other quadrants.

#idea[The unit circle definitions][
  The endpoint of the turn $theta$ on the unit circle is
  $ (x,y)=(cos theta,sin theta). $
  Whenever $cos theta≠0$, define $tan theta=(sin theta)/(cos theta)=y/x$. This is the slope of the line through the center and endpoint.
]

At a quarter turn we reach $(0,1)$. Thus $cos 90 degree=0$, $sin 90 degree=1$, and the tangent is undefined. At a half turn the endpoint $(-1,0)$ gives cosine $-1$, sine 0, and tangent 0. Follow the circle another quarter turn to $(0,-1)$ to get the values at $270 degree$.

== Reflect a known point

#plate[
  #image("../art/trigonometry-quadrants.svg", width: 98%, alt: "The four points of the unit circle at 30, 150, 210, and 330 degrees form a rectangle. Their horizontal coordinates agree in absolute value, as do their vertical coordinates.")
][Each marked ray makes the same acute angle with the nearest horizontal direction. This acute angle is its reference angle.]

At $30 degree$ the endpoint is $(sqrt(3)/2,1/2)$. Reflect across the vertical axis to reach $150 degree$. Only the horizontal coordinate changes sign, so
$ cos 150 degree=-sqrt(3)/2, quad sin 150 degree=1/2. $
The tangent is $-1/sqrt(3)$. At $210 degree$ both coordinates are negative. At $330 degree$ the horizontal is positive and the vertical negative. Read the signs directly from the position before doing arithmetic.

#worked[Use a reference angle][
  Find $sin 225 degree$ and $tan 225 degree$. The endpoint is in quadrant III, $45 degree$ past the negative horizontal axis. Both coordinates are $-sqrt(2)/2$. So $sin 225 degree=-sqrt(2)/2$ and $tan 225 degree=1$.
]

== The equation all the points satisfy

The squared distance from $(x,y)$ to the origin is $x^2+y^2$. On the unit circle this is 1. Substitute the new definitions to obtain
$ cos^2 theta + sin^2 theta = 1. $
This is an *identity*, an equality true for every angle in its domain. Here $cos^2 theta$ means $(cos theta)^2$. It is different from $cos(theta^2)$.

#plate[
  #image("../art/trigonometry-recover.svg", width: 93%, alt: "A point on the unit circle in quadrant II has horizontal coordinate −3/5 and vertical coordinate 4/5. The reference angle alpha is with the negative horizontal axis.")
][Knowing one coordinate gives the other coordinate’s size. The quadrant determines its sign.]

#worked[Choose the correct root][
  Suppose $sin theta=4/5$ and $theta$ is in quadrant II. Then $cos^2 theta=1-16/25=9/25$. Its two possible roots are $3/5$ and $-3/5$. The point lies to the left, so $cos theta=-3/5$. Thus $tan theta=-4/3$.
]

On a circle of radius $r$ centered at the origin, multiply both coordinates by $r$. At a center $(a,b)$ add that center back. The point reached is $(a+r cos theta,b+r sin theta)$, a formula we will use for a moving cabin.

#practice[
+ Find the exact coordinates of the unit circle points at $120 degree$, $315 degree$, and $-60 degree$.
+ Find a turn between $0 degree$ inclusive and $360 degree$ exclusive with the same endpoint as $-765 degree$. Give its tangent.
+ For $theta$ in quadrant III with $cos theta=-5/13$, find $sin theta$ and $tan theta$.
+ A point turns $150 degree$ around $(2,-3)$ on a circle of radius 4, starting directly to the right. Find its coordinates.
+ A bearing of $120 degree$ describes a 14 km journey. Convert the bearing to a mathematical angle and find the east and north changes, including signs.
][
+ At $120 degree$ the reference angle is $60 degree$, with signs $(-,+)$, giving $(-1/2,sqrt(3)/2)$. At $315 degree$ use $45 degree$ and $(+,-)$ to get $(sqrt(2)/2,-sqrt(2)/2)$. At $-60 degree$ reflect the $60 degree$ point across the horizontal axis to get $(1/2,-sqrt(3)/2)$.
+ Add three full turns, $-765 degree+1080 degree=315 degree$. Its coordinates have equal size and opposite signs, so the tangent is $-1$.
+ The squared sine is $1-25/169=144/169$. The point lies below the axis, so $sin theta=-12/13$. Dividing by $-5/13$ gives tangent $12/5$.
+ The radius move is $4(-sqrt(3)/2,1/2)=(-2 sqrt(3),2)$. Add the center to get $(2-2 sqrt(3),-1)$.
+ North starts at mathematical angle $90 degree$. Subtract a clockwise $120 degree$ to get $-30 degree$. The changes are $14 cos(-30 degree)=7 sqrt(3)$ km east and $14 sin(-30 degree)=-7$ km north. The negative north component means 7 km south.
]

= Measure a turn by its arc

Cut a strip of paper the length of a circle’s radius. Bend it around the rim. Draw radii to its two ends. The angle between them gives a new unit of angle measure, one *radian*. Could a larger circle change the size of this turn?

#plate[
  #image("../art/trigonometry-radian.svg", width: 98%, alt: "Two sectors of different sizes each have an arc equal in length to their radius. The larger has double the radius and double the arc, giving the same angle of one radian.")
][The turn is the same in the two sectors. Doubling the radius doubles every arc belonging to a given angle.]

If an arc has length $s$ on a circle of radius $r$, its central turn in radians has measure $s/r$. For example, a 9 cm arc on a 3 cm radius gives a turn of 3 radians. Use the same length units for the arc and radius. They cancel in the ratio.

A complete turn has arc length $2 pi r$. Therefore it measures $(2 pi r)/r=2 pi$ radians. A half turn measures $pi$ radians. The size of one radian in degrees is $180 degree/pi≈57.30 degree$.

== Move between angle units

#idea[Use the same fraction of a turn][
  A half turn gives the basic correspondence $180 degree = pi$ radians. To convert a number of degrees to a number of radians, multiply by $pi/180$. To reverse the conversion, multiply by $180/pi$.
]

#worked[Two conversions][
  A turn of $135 degree$ is $135 dot pi/180 = (3 pi)/4$ radians. A turn of $-(5 pi)/6$ radians is $-5/6$ of a half turn, or $-150 degree$. The negative sign keeps the clockwise direction.
]

#plate[
  #image("../art/trigonometry-positions.svg", width: 97%, alt: "Radian markings around the unit circle include pi over six, pi over three, pi over two, three pi over four, pi, five pi over four, three pi over two and seven pi over four.")
][Start on the right at 0 and travel counterclockwise. A turn of $2 pi$ ends back at the same point.]

Without a degree sign we will normally read a trigonometric input as radians. Thus $sin(pi/6)=1/2$ and $cos pi=-1$. Switch to radian mode for these inputs. Check a calculator with $sin(pi/2)=1$.

== Arc length and area

When a turn $theta$ is given in radians, the definition rearranges to $s=r theta$ for a positive turn. A sector occupies $theta/(2 pi)$ of a disk, so its area is
$ S = theta/(2 pi) dot pi r^2 = 1/2 r^2 theta. $

#plate[
  #image("../art/trigonometry-sector.svg", width: 90%, alt: "A sector has two radii of 5 centimeters, an arc length of 6 centimeters and central turn 1.2 radians.")
][The turn $6/5=1.2$ is in radians. The physical length of the arc remains 6 cm.]

#worked[Cut a circular piece][
  The shaded piece has area $1/2 dot 5^2 dot 1.2=15$ square centimeters. Its perimeter includes the two radii and the arc, hence $5+5+6=16$ cm.

  If instead the angle were $120 degree$, first convert to $(2 pi)/3$ radians. Keeping radius 5 would give arc length $(10 pi)/3$ cm and area $(25 pi)/3$ square centimeters.
]

For a clockwise turn, $theta$ is negative and $r theta$ is a signed displacement along the rim. Use $r abs(theta)$ for the length traveled in a single direction. For a turn over $2 pi$, the formula keeps counting repeated travel. The geometric area of the region visited stops growing once the whole disk has been swept.

== From angle per second to speed

Two marks on the same rotating disk go around once in the same time. The outer one travels farther because its circle is larger.

#plate[
  #image("../art/trigonometry-angular.svg", width: 88%, alt: "A disk carries marks A and B at two different radii. When the disk turns through one angle, the outer mark B sweeps a longer arc.")
][The two arcs have the same angular sweep. Compare their lengths by comparing the radii.]

For a steady counterclockwise rotation at $omega$ radians per second, the turn after $t$ seconds is $theta=omega t$. The distance along a circle of radius $r$ is $r omega t$, so the speed is $r omega$. For either direction with signed angular velocity $omega$, the speed is $r abs(omega)$.

#worked[Two marks on a turntable][
  One turn takes 4 seconds, so $omega=(2 pi)/4=pi/2$ radians per second. At 8 cm from the center the speed is $8 dot pi/2=4 pi$ cm per second. At 18 cm it is $9 pi$ cm per second. The ratio is $18/8$, as expected.
]

== Recover a turn rate

#plate[
  #image("../art/trigonometry-belt.svg", width: 91%, alt: "A disk of radius 0.3 meter turns clockwise. A mark P at the very top moves to the right with speed 1.2 meters per second.")
][The arrow gives the instantaneous direction of the rim at $P$. A strip touching the top and moving without slipping would travel that way too.]

A point on this rim moves 1.2 m each second. Its angular speed is $1.2/0.3=4$ radians per second. Clockwise rotation makes the signed angular velocity $-4$ radians per second. A full turn takes $(2 pi)/4=pi/2$ seconds.

Check without using angles. The circumference is $2 pi dot 0.3=0.6 pi$ m. Traveling that distance at 1.2 m per second takes $(0.6 pi)/1.2=pi/2$ seconds again. The length units cancel, leaving a time.

#practice[
+ Convert $72 degree$ and $-225 degree$ to radians. Convert $(7 pi)/12$ radians to degrees.
+ An arc of length 21 cm is cut from a circle of radius 14 cm. Find its angle in radians and the corresponding sector area.
+ A sector of radius 9 cm has central angle $40 degree$. Find its exact perimeter.
+ A disk makes 15 complete turns per minute. Find its angular speed in radians per second and the speed of a point 0.4 m from the center.
+ A point on a circle of radius 3 m travels clockwise through $(5 pi)/2$ radians. Find the signed turn, the length traveled, and the straight distance between its start and end.
][
+ Multiply the degree numbers by $pi/180$ to obtain $(2 pi)/5$ and $-(5 pi)/4$. For the last turn take $7/12$ of $180 degree$ to get $105 degree$.
+ The angle is $21/14=1.5$ radians. The area is $1/2 dot 14^2 dot 1.5=147$ square centimeters.
+ Convert $40 degree$ to $(2 pi)/9$ radians. The arc is $9 dot (2 pi)/9=2 pi$ cm. With the radii the perimeter is $18+2 pi$ cm.
+ There are $15/60=1/4$ turns per second, giving angular speed $pi/2$ radians per second. The linear speed is $0.4 dot pi/2=0.2 pi$ m per second.
+ The signed turn is $-(5 pi)/2$. The path length is $(15 pi)/2$ m. Remove a complete turn to find the endpoint a quarter turn clockwise from the start. The two radii are perpendicular, so the chord is $sqrt(3^2+3^2)=3 sqrt(2)$ m.
]

= One height, two sines

A survey team at $A$ and $B$ can see a marker $C$ beyond a stream. They can measure their baseline and sight angles to the marker. The resulting triangle might have no right angle. What could we draw to bring the ratios back?

For any triangle write $a,b,c$ for the lengths opposite $A,B,C$ respectively. Thus $a=B C$, $b=C A$, and $c=A B$. When an angle name appears inside a sine or cosine, the letter stands for the angle at that vertex.

#plate[
  #image("../art/trigonometry-altitude.svg", width: 96%, alt: "An altitude CM of length h meets AB at right angles in triangle ABC. The sides opposite A, B, C are labeled a, b, c. Both smaller triangles use the same height.")
][One line creates two right triangles. The common opposite leg can be written $h=b sin A$ and $h=a sin B$.]

The perpendicular height to base $c$ is $h=b sin A$. Therefore the area $K$ is
$ K=1/2 c h=1/2 b c sin A. $
The angle in that last expression is between the two sides being multiplied. With side lengths 8 and 11 enclosing $30 degree$, the area is $1/2 dot 8 dot 11 dot 1/2=22$ square units.

== What if the height falls outside?

#plate[
  #image("../art/trigonometry-obtuse.svg", width: 95%, alt: "In a triangle with obtuse angle A, the perpendicular from C lands at M on the extension of the base beyond A. The acute angle at A of the small right triangle is the supplement of A.")
][Extend the base line. The height is still a perpendicular distance to that line.]

If $A$ is obtuse, the small triangle uses the acute angle $180 degree-A$. The unit circle reflects the endpoint across its vertical axis, giving the same height. Thus $sin(180 degree-A)=sin A$. Our area formula survives. For $A=90 degree$, $h=b$ and $sin A=1$, also giving the correct area.

== Pair each side with its opposite angle

Repeating the area calculation with the other bases gives
$ 2K=b c sin A=c a sin B=a b sin C. $
Divide each expression by $a b c$. We get $(sin A)/a=(sin B)/b=(sin C)/c$. Each ratio is positive for a triangle, so we can take reciprocals.

#idea[The law of sines][
  For any nondegenerate triangle,
  $ a/(sin A)=b/(sin B)=c/(sin C). $
  A known side and its opposite angle give a complete pair. One more side or angle lets you use a second pair.
]

#plate[
  #image("../art/trigonometry-sine.svg", width: 94%, alt: "Triangle ABC has A measuring 42 degrees, B measuring 68 degrees, and side BC of length 14 opposite A. The unknown sides are AC and AB.")
][Mark the known pair first. The side of length 14 lies across from $42 degree$.]

#worked[Two angles and one length][
  First $C=180 degree-42 degree-68 degree=70 degree$. With $a=14$,
  $ b = (14 sin 68 degree)/(sin 42 degree)≈19.40, $
  $ c = (14 sin 70 degree)/(sin 42 degree)≈19.66. $
  The two large angles are close and so are their opposite sides. Using unrounded values, the area is $1/2 b c sin 42 degree≈127.60$ square units.
]

== Can the data describe two triangles?

Now suppose $A=30 degree$, $a=7$, and $b=10$. Draw a ray from $A$ along the base. A second ray at $30 degree$ places $C$ exactly 10 units away. The unknown $B$ must lie both on the base ray and 7 units from $C$. The circle centered at $C$ can meet the ray twice.

#plate[
  #image("../art/trigonometry-ssa.svg", width: 98%, alt: "Point C lies 10 units from A on a ray at 30 degrees. The perpendicular from C to the base is 5. A circle of radius 7 about C meets the base ray at a near point B two and a farther point B one.")
][The marked sides both have length 7. The nearer intersection makes an obtuse angle at $B_2$.]

Use the sine rule to find $sin B=(10 sin 30 degree)/7=5/7$. A calculator gives $B_1=arcsin(5/7)≈45.58 degree$. Its supplement $B_2≈134.42 degree$ has the same sine. Both leave positive third angles after subtracting $30 degree$ from the remaining total.

#worked[Finish both candidates][
  For the farther intersection $C_1≈104.42 degree$ and $c_1=14 sin C_1≈13.56$. For the nearer one $C_2≈15.58 degree$ and $c_2=14 sin C_2≈3.76$. The factor 14 comes from $7/(sin 30 degree)$.

  The drawing gives an independent check. The distance from $A$ to the perpendicular foot $M$ is $10 cos 30 degree=5 sqrt(3)$. Each intersection is $sqrt(7^2-5^2)=sqrt(24)$ from $M$. The two base lengths are $5 sqrt(3) ± sqrt(24)$.
]

This is the ambiguous side-side-angle case. The angle is outside the pair of given sides, opposite one of them. For a computed sine strictly between 0 and 1, test both the acute angle and its supplement. Keep only candidates with a positive third angle. A sine of 1 gives one right-angle candidate. A sine above 1 gives none.

== Count crossings before calculating

#plate[
  #image("../art/trigonometry-cases.svg", width: 99%, alt: "For a fixed acute angle A and adjacent side b, a circle about C of radius a first misses the base ray, then just touches it, then meets it twice before reaching A.")
][For acute $A$, compare the opposite side $a$ with the altitude $h=b sin A$ and the known side $b$.]

When $a<h$, the circle falls short. When $a=h$, it reaches the perpendicular foot and gives one right triangle. For $h<a<b$, it meets the base ray twice. At $a=b$ one meeting point is $A$ itself, which makes a zero-length base. Only the farther meeting gives a triangle. For $a>b$ the ray starts inside the circle and exits just once.

This picture explains an apparent calculator puzzle. If $a<h$, then $sin B=(b sin A)/a=h/a$ would exceed 1. The failed inverse sine and the missed intersection are the same obstruction expressed in two ways.

#practice[
+ Find the exact area of a triangle with sides 5 and 12 enclosing $150 degree$.
+ In a triangle $A=45 degree$, $B=60 degree$, and $a=10$. Find $C$ and the exact value of $b$.
+ A baseline of length 80 m has sight angles $50 degree$ and $70 degree$ at its ends. Find the distance to the marker from the end with the $50 degree$ angle.
+ Keep $A=30 degree$ and $b=10$ as in the drawing. How many triangles are possible for each of $a=4$, $a=5$, and $a=12$? Use distances to the ray.
+ Suppose $A=120 degree$, $a=12$, and $b=8$. Find the possible angles $B$ to the nearest tenth of a degree. Explain which candidate fails.
][
+ The sine of $150 degree$ equals $sin 30 degree=1/2$. Thus $K=1/2 dot 5 dot 12 dot 1/2=15$ square units.
+ The third angle is $180 degree-45 degree-60 degree=75 degree$. The sine rule gives $b=(10 sin 60 degree)/(sin 45 degree)=10 sqrt(3)/sqrt(2)=5 sqrt(6)$.
+ The marker angle is $60 degree$. The side from the $50 degree$ station lies opposite $70 degree$, so its length is $(80 sin 70 degree)/(sin 60 degree)≈86.81$ m.
+ The distance from $C$ to the base ray is 5. A radius of 4 never reaches it. A radius of 5 gives one contact at $M$. A radius of 12 contains $A$ inside the disk since $A C=10$. The ray starts inside and exits once, giving one triangle.
+ Here $sin B=(8 sin 120 degree)/12=sqrt(3)/3$. The acute value is about $35.3 degree$. Its supplement $144.7 degree$ would give $A+B>180 degree$. Only the acute choice works.
]

= When no opposite pair is known

A hinged frame has arms 8 and 11 units long. How wide is the gap between the tips at a given opening angle? We know two lengths and the angle *between* them. None of these makes a complete side and opposite angle pair. Instead, lay one arm along an axis.

#plate[
  #image("../art/trigonometry-cosine.svg", width: 98%, alt: "Two triangles have base AB and altitude h from C. A horizontal arrow from A to the perpendicular foot M points right for an acute A and left for an obtuse A.")
][Put $A$ at the origin and $B$ at $(c,0)$. The horizontal arrow represents the signed coordinate $b cos A$.]

The endpoint $C$ of the other arm has coordinates $(b cos A,b sin A)$. The horizontal change from $C$ to $B$ is $c-b cos A$, and the vertical change is $-b sin A$. Squaring the two changes and adding gives
$ a^2 = (c-b cos A)^2 + b^2 sin^2 A $
$ = c^2 - 2 b c cos A + b^2 (cos^2 A + sin^2 A). $

#idea[The law of cosines][
  Since the sum of the two squared ratios is 1,
  $ a^2 = b^2+c^2-2 b c cos A. $
  Rotate the letters to use any vertex. The angle on the right lies opposite the side alone on the left.
]

== Two sides and the included angle

#plate[
  #image("../art/trigonometry-sas.svg", width: 91%, alt: "A frame has arms AC of length 8 and AB of length 11 enclosing 118 degrees. The gap between tips B and C has length a.")
][An obtuse opening puts the tip $C$ to the left of the hinge. Expect a wider gap than at a right angle.]

#worked[An opening of 118 degrees][
  Here $b=8$ and $c=11$, so
  $ a^2=8^2+11^2-2 dot 8 dot 11 cos 118 degree ≈267.627. $
  Take the positive square root to find $a≈16.36$. At a right angle the cosine term would vanish and $a^2$ would be 185. Here the cosine is negative, so subtracting the term increases the squared gap.

  The triangle has area $1/2 dot 8 dot 11 sin 118 degree≈38.85$ square units. Opening to $180 degree$ would maximize the gap and flatten the triangle. The area reaches its maximum at $90 degree$.
]

For fixed positive arms $b,c$, the cosine decreases from 1 to $-1$ over a half turn. Thus $a^2$ increases from $(b-c)^2$ to $(b+c)^2$. A genuine triangle needs $abs(b-c)<a<b+c$. Equality at either end puts the vertices on one line.

== Three sides determine the angles

Given the sides, solve the law of cosines for a ratio first.
$ cos A=(b^2+c^2-a^2)/(2 b c). $
A triangle angle lies between $0 degree$ and $180 degree$. Each possible cosine value within that open half turn occurs once, so the inverse cosine selects the angle directly.

#plate[
  #image("../art/trigonometry-sss.svg", width: 80%, alt: "Triangle with sides 13, 14, and 15 opposite the angles A, B, and C respectively.")
][Identify the subtracted square by pointing to the opposite side.]

#worked[Restore three angle labels][
  With $a=13,b=14,c=15$,
  $ cos A=(14^2+15^2-13^2)/(2 dot 14 dot 15)=3/5. $
  Thus $A=arccos(3/5)≈53.13 degree$. Likewise
  $ cos B=(13^2+15^2-14^2)/(2 dot 13 dot 15)=33/65, $
  giving $B≈59.49 degree$. Subtract both angles from $180 degree$ to find $C≈67.38 degree$. The largest angle faces the longest side.
]

After a side-angle-side calculation, you can use the cosine rule again to find a second angle. This avoids a choice between supplementary angles. When a complete pair and a second angle are already available, the sine rule usually takes fewer steps.

== Area from three lengths alone

In the last example $cos A=3/5$, so $sin A=4/5$ using the positive root for a triangle. The area is $1/2 dot 14 dot 15 dot 4/5=84$ square units. We never needed a decimal angle. Can we skip the angle for every triangle?

#plate[
  #image("../art/trigonometry-heron.svg", width: 89%, alt: "The side AC of length b has horizontal projection b cosine A on AB and vertical height b sine A. The side opposite A is a.")
][The cosine law accounts for the horizontal part. The vertical part enters the area.]

Square $2K=b c sin A$, use $sin^2 A=1-cos^2 A$, then multiply by 4 to clear the denominator in $cos A$.
$ 16 K^2=4 b^2 c^2-(b^2+c^2-a^2)^2. $
The right side is a difference of squares. Factoring gives
$ ((b+c)^2-a^2)(a^2-(b-c)^2). $
The first bracket factors as $(b+c+a)(b+c-a)$, the second as $(a+b-c)(a-b+c)$. Write $s=(a+b+c)/2$, the *semiperimeter*. The four factors are $2s, 2(s-a), 2(s-c), 2(s-b)$. Cancel 16 and take the positive root. This is *Heron's formula*.
$ K=sqrt(s(s-a)(s-b)(s-c)). $

For sides 13, 14, 15 we get $s=21$, so $K=sqrt(21 dot 8 dot 7 dot 6)=84$, agreeing with the height method.

#practice[
+ Arms of lengths 5 and 8 enclose $120 degree$. Find the exact gap between the tips.
+ A surveyor measures distances of 36 m and 50 m to two posts with a $62 degree$ angle between the sight lines. Find the post separation to the nearest tenth of a meter.
+ For sides 7, 8, and 12, determine whether the largest angle is obtuse before calculating its size. Then find that angle.
+ Find the area of a triangle with sides 5, 6, and 7. Give an exact answer.
+ A plan lists sides 4, 9, and 14. Diagnose the error by comparing lengths, then show how the cosine calculation reveals it.
][
+ Since $cos 120 degree=-1/2$, the squared gap is $25+64-80(-1/2)=129$. The gap is $sqrt(129)$ units.
+ The measured angle is included, so the separation is $sqrt(36^2+50^2-2 dot 36 dot 50 cos 62 degree)≈45.9$ m.
+ The opposite square $12^2=144$ exceeds $7^2+8^2=113$, so the cosine is negative. The angle is $arccos(-31/112)≈106.07 degree$.
+ The semiperimeter is $18/2=9$. The area is $sqrt(9 dot 4 dot 3 dot 2)=sqrt(216)=6 sqrt(6)$ square units.
+ The two shorter sides reach at most $4+9=13$, short of 14. The opposite angle would have cosine $(4^2+9^2-14^2)/(2 dot 4 dot 9)=-99/72$, below $-1$. No angle fits.
]

= Unroll the circle

Tape a dot to the edge of a transparent disk. At each quarter turn, draw the dot's height relative to the center on a fresh vertical line of graph paper. Start with the dot on the right. What shape should connect the five marks?

#plate[
  #image("../art/trigonometry-unwrap.svg", width: 100%, alt: "A point P turns counterclockwise on a unit circle. A horizontal guide at its height reaches the sine graph above the corresponding angle on a new axis.")
][The two ends of the dashed horizontal line have the same height. On the right the horizontal coordinate counts radians turned.]

On a unit disk the height is $sin theta$. The first five marks have heights $0,1,0,-1,0$ at inputs $0, pi/2, pi, (3 pi)/2, 2 pi$. Halfway through the first quarter turn, $sin(pi/4)=sqrt(2)/2≈0.707$. A straight connection would give $0.5$ there. Sketch a smooth arch that rises quickly and levels off at its top.

Recording the horizontal coordinate instead gives $cos theta$. Its five values are $1,0,-1,0,1$. It reaches each landmark a quarter turn earlier. A quarter turn takes $(x,y)$ to $(-y,x)$, so the new height equals the old horizontal coordinate.
$ sin(theta+pi/2)=cos theta. $

#worked[Read two values at once][
  At $theta=(2 pi)/3$, the point lies in quadrant II. The reference angle is $pi/3$, giving $(-1/2,sqrt(3)/2)$. Mark a cosine value below the axis and a sine value above it at that same input. A pair of readings from the two graphs must satisfy $x^2+y^2=1$, as $1/4+3/4=1$ does here.
]

== Repetition and reflection

#plate[
  #image("../art/trigonometry-cycles.svg", width: 99%, alt: "Sine and cosine are drawn for inputs from negative two pi to two pi. Both stay between negative one and one. Cosine peaks a quarter turn earlier than sine.")
][Compare the curves on opposite sides of zero. Which one reflects in the vertical axis? Which turns halfway around the origin?]

Adding $2 pi$ returns the rotating point to its starting position. A *period* is a positive shift of input that repeats all output values, with the same domain after shifting. A single pair of equal outputs does little to establish a period. For example, $sin 0=sin pi$ but $sin(pi/2)=1$ and $sin((3 pi)/2)=-1$.

The least positive period of both sine and cosine is $2 pi$. Their maxima repeat at intervals of exactly one turn. A smaller period would give a second maximum within that turn, impossible since there is only one top point and one rightmost point.

#worked[Read a negative input][
  Reversing a turn reflects the endpoint across the horizontal axis. Hence $cos(-theta)=cos theta$ and $sin(-theta)=-sin theta$. These are called even and odd symmetry, respectively.

  For instance, $-((13 pi)/6)$ differs from $-pi/6$ by one full turn. Its sine is $-1/2$ and its cosine is $sqrt(3)/2$. On the graphs, move to $-pi/6$ and compare with the values at $pi/6$.
]

== What happens to a quotient?

Tangent is the slope $(sin theta)/(cos theta)$ of the line through the center and the rotating point. A half turn reverses both coordinate signs and keeps the slope. The line is vertical when $theta=pi/2+k pi$ for an integer $k$. Tangent is undefined there.

#plate[
  #image("../art/trigonometry-tangent.svg", width: 99%, alt: "Three branches of tangent rise through zero at negative pi, zero, and pi. Vertical dashed asymptotes occur at the intervening odd multiples of pi over two.")
][Only the part between heights $-3$ and $3$ is shown. Each branch continues upward and downward without bound.]

As $theta$ approaches $pi/2$ from below, the numerator approaches 1 while the positive denominator can be as small as we like. The quotient grows beyond any fixed number. From above, the denominator is negative and tends to zero. The graph dives below any fixed negative level. The vertical line approached in this way is an *asymptote*.

Tangent increases through every real slope between two successive asymptotes, once each. Picture a nonvertical line rotating through the slopes from steeply downward to horizontal to steeply upward. The least positive period is $pi$, the distance between consecutive zeros. Leave gaps at the asymptotes even if graphing software connects the branches.

== Undo just one part of a wave

A horizontal line at height $1/2$ crosses sine infinitely often. A function that takes this height as input must give a single output. We choose a part of sine that reaches each possible height once.

#plate[
  #image("../art/trigonometry-principal.svg", width: 98%, alt: "The solid portion of the sine graph runs from negative pi over two to pi over two. A line at height one half crosses this portion at pi over six and the dashed portion at five pi over six.")
][The inverse sine reports $pi/6$ for the input $1/2$. The second crossing lies outside the chosen part.]

#idea[Principal values in radians][
  For inputs from $-1$ to 1 inclusive, $arcsin$ returns an angle in $[-pi/2,pi/2]$ and $arccos$ returns one in $[0,pi]$. For any real input, $arctan$ returns an angle in $(-pi/2,pi/2)$. Parentheses exclude the endpoints, where the tangent would be undefined.
]

#worked[Does the inverse undo it?][
  First $sin((5 pi)/6)=1/2$, and then $arcsin(1/2)=pi/6$. The original input $(5 pi)/6$ was outside the chosen interval.

  In reverse order, $sin(arcsin x)=x$ for every $x$ in $[-1,1]$. Within that interval the chosen angle always has the requested height.
]

#practice[
+ Give the cosine and sine at $-(7 pi)/4$ by finding an equivalent positive turn.
+ Sketch one full period of cosine beginning at $-pi$. Label the five quarter-turn marks.
+ Evaluate $arccos(cos((5 pi)/3))$ and $arctan(tan((3 pi)/4))$ in radians.
+ Locate the zeros and asymptotes of tangent between $-pi$ and $2 pi$, including the endpoints. Explain why they alternate.
+ Is $pi$ a period of $f(x)=sin^2 x$? Is $pi/2$? Decide whether any positive period smaller than $pi$ works.
][
+ Add $2 pi$ to obtain $pi/4$. Both coordinates are $sqrt(2)/2$, so cosine and sine agree there.
+ At inputs $-pi,-pi/2,0,pi/2,pi$ the values are $-1,0,1,0,-1$. Draw an arch centered at zero with smooth turns at the peak and both troughs.
+ Cosine at $(5 pi)/3$ is $1/2$, giving $pi/3$ in $[0,pi]$. Tangent at $(3 pi)/4$ is $-1$, giving $-pi/4$ in $(-pi/2,pi/2)$.
+ Zeros occur at $-pi,0,pi,2 pi$. Asymptotes occur at $-pi/2,pi/2,(3 pi)/2$. A quarter turn alternates between horizontal and vertical radii, so zero slope and undefined slope alternate.
+ A half turn reverses the height, and squaring removes the sign, so $pi$ is a period. The values at 0 and $pi/2$ are 0 and 1. In fact every period must carry the zero at 0 to another zero. The next positive one is at $pi$, ruling out every smaller positive period.
]

= Set the pace of a wave

A pen travels up and down while paper slides beneath it. The pen leaves a row of smooth crests. Which change to the machine would spread the crests apart? Which would lift the whole trace? To read a graph like this, separate changes to the height from changes to the clock.

== Change the height

Take the five quarter-turn values of sine and multiply each by 3. Next add 2 to each result. At the same five inputs, we get $2,5,2,-1,2$. Plot them on the new scale.

#plate[
  #image("../art/trigonometry-shift.svg", width: 99%, alt: "The curve y equals two plus three sine t has midline y equals two. It peaks at five and falls to minus one. A vertical double arrow of length three marks the amplitude.")
][The midline is halfway between the extremes. At $t=0$ the pen crosses this line upward.]

The *amplitude* is the greatest distance from the midline, here 3. The peak-to-trough distance is 6. Multiplying sine by $-3$ instead would turn a peak into a trough and keep the amplitude at 3. Adding 2 then puts the midline back at height 2.

For a wave $y=m+A sin t$, the extremes are $m+abs(A)$ and $m-abs(A)$. Add these to recover $2m$. Subtract to recover $2 abs(A)$.

== Change the clock

Suppose the pen goes through two complete cycles while the paper travels the same distance as before. Write the new input as $2t$. What is the first positive time this reaches a full turn?

#plate[
  #image("../art/trigonometry-frequency.svg", width: 99%, alt: "On the interval from zero to two pi, the dashed graph of sine t completes one cycle while the solid graph of sine two t completes two cycles.")
][Every feature of $sin t$ arrives in half the time on $sin(2t)$. The first peak moves from $pi/2$ to $pi/4$.]

Set $2t=2 pi$, giving $t=pi$. More generally, if the input angle grows at $B>0$ radians per second, the least period $T$ corresponds to one turn, $B T=2 pi$. Thus $T=(2 pi)/B$ seconds. The number of cycles per second is $1/T$, the *frequency*. Angular speed and frequency differ by a factor of $2 pi$.

#idea[Locate a starting landmark][
  In $y=m+A cos(B(t-h))$ with $B>0$ and $A≠0$, the input angle is zero at $t=h$. For $A>0$ this is a maximum. For $A<0$ it is a minimum. The period is $(2 pi)/B$.

  With sine in place of cosine, $t=h$ is a midline crossing. The sign of $A$ tells whether it crosses upward or downward. The horizontal shift $h$ is sometimes called the phase shift.
]

A shift by one whole period produces exactly the same graph. So the landmark time $h$ has many equally good choices. If $A=0$ the output stays at $m$, and there is no least positive period.

== Place five marks before drawing

#worked[An input with parentheses][
  Sketch $y=3+4 cos(pi/4 (t-2))$. Its midline is 3 and its amplitude is 4. The period is $(2 pi)/(pi/4)=8$. The angle is zero at $t=2$, so start there with a peak of 7.

  Advance by $8/4=2$ time units per quarter turn. The next four points are $(4,3),(6,-1),(8,3),(10,7)$. Travel one step back from the first peak to get $(0,3)$.
]

#plate[
  #image("../art/trigonometry-landmarks.svg", width: 94%, alt: "A cosine wave passes upward through height 3 at time 0, peaks at time 2 with height 7, dips to minus one at time 6 and peaks at time 10.")
][The peaks at 2 and 10 are one period apart. The crossings at 4 and 8 go in opposite directions.]

An expanded argument can conceal the shift. In this example the angle also reads $(pi/4)t-pi/2$. Setting it to zero gives $(pi/4)t=pi/2$, so $t=2$. The constant $pi/2$ inside the cosine measures an angle. Dividing by the angular speed converts it to a time.

Check the direction with one nearby input. At $t=3$ the angle is $pi/4$, giving $y=3+2 sqrt(2)≈5.83$. This lies between 7 and 3 on the falling part of the curve.

== Recover the equation from a record

A marker rides a wheel turning steadily in a vertical plane. Its height $h$ in centimeters is recorded against time $t$ in seconds. The chart shows two consecutive peaks.

#plate[
  #image("../art/trigonometry-inverse-graph.svg", width: 95%, alt: "The height record peaks at time 3 with height 14 and again at time 15 with height 14. The low point is at time 9 with height 4.")
][Read the two extremes first. They determine the center height and radius.]

#worked[Start at a convenient peak][
  The center height is $(14+4)/2=9$ cm and the radius is $(14-4)/2=5$ cm. The period is $15-3=12$ seconds, giving angular speed $pi/6$ radians per second.

  Take $t=3$ for the first maximum and write
  $ h(t)=9+5 cos(pi/6 (t-3)). $
  At $t=9$ this gives $9+5 cos pi=4$, the observed minimum.
]

The upward midline crossing at $t=0$ gives another model, $h(t)=9+5 sin((pi/6)t)$. The arguments differ by $pi/2$, exactly the gap between an upward crossing and a peak. A repeated trace alone could have many shapes. Steady circular motion supplies the reason for choosing a sinusoid here.

== Which measurements matter?

Suppose the observer had taken a reading every 6 seconds starting at time zero. Substituting $t=0,6,12,18$ into the sine model gives 9 each time. The wheel could be spinning unnoticed in those records. A reading at 3 seconds would reveal a change, and a second one at 9 seconds would reveal its size.

The word *consecutive* matters too. If times 3 and 15 marked two peaks with a hidden peak in between, the period could be 6 seconds. In our chart the minimum at time 9 rules that out. Use the information about what happens between landmarks when fitting a graph.

#practice[
+ Give the midline, amplitude, range, and least positive period of $y=7-2 sin(3t)$.
+ Mark five consecutive quarter-period points of $y=1-4 cos(pi/3 (t+1))$ beginning at $t=-1$. Which point is the maximum?
+ A wave is written $y=5 sin(4t-pi)+8$. Find the first upward midline crossing at or after zero and the first maximum after that crossing.
+ A sinusoidal height varies from 1 to 13 m. Consecutive peaks occur at 5 and 25 seconds. Write a cosine model and check its value at 15 seconds.
+ Two records both read 6 at $t=0,4,8,12$. One could be constant. Give two different nonconstant sine models with these readings and propose a time that distinguishes all three models.
][
+ The midline is $y=7$ and the amplitude is $abs(-2)=2$, giving $5≤y≤9$. One turn requires $3T=2 pi$, so $T=(2 pi)/3$.
+ The period is $(2 pi)/(pi/3)=6$, giving quarter steps of 1.5. The negative cosine starts at a trough. The five points are $(-1,-3),(0.5,1),(2,5),(3.5,1),(5,-3)$. The maximum occurs at $(2,5)$.
+ Set $4t-pi=0$ for $t=pi/4$. Earlier upward crossings differ by multiples of $pi/2$, so the preceding one was negative. A quarter period later, at $pi/4+pi/8=(3 pi)/8$, the wave reaches 13.
+ The midline is 7 and the amplitude is 6. A period of 20 gives $h(t)=7+6 cos(pi/10 (t-5))$. At $t=15$ the angle is $pi$, giving the expected minimum of 1 m.
+ Try $6+sin((pi/2)t)$ and $6+sin((pi/4)t)$. At multiples of 4 both added terms vanish. At $t=1$ the readings are 7 and $6+sqrt(2)/2$, distinct from one another and from the constant 6.
]

= Putting turns together

What is $sin 75 degree$ exactly? Since $75 degree=45 degree+30 degree$, a tempting guess is $sin 45 degree+sin 30 degree$. That number exceeds 1. The second turn begins on an already tilted radius. We have to keep track of both directions as they tilt.

== A rotated pair of arrows

Draw a unit arrow pointing right and a unit arrow pointing up. Turn the paper counterclockwise through $alpha$. The first arrow now ends at $(cos alpha,sin alpha)$. The second still points a quarter turn ahead of the first. Its endpoint is $(-sin alpha,cos alpha)$.

#plate[
  #image("../art/trigonometry-rotors.svg", width: 97%, alt: "Two perpendicular unit arrows u and v result from turning the positive axes counterclockwise through alpha. Their coordinates are cosine alpha, sine alpha and negative sine alpha, cosine alpha.")
][The new directions $u$ and $v$ are perpendicular and still have length 1. A quarter turn takes $(x,y)$ to $(-y,x)$.]

Think of an arrow as a displacement, a pair of signed steps. Taking two arrows in succession adds their horizontal steps and adds their vertical steps. Taking $k$ copies multiplies both components by $k$. A negative multiplier means moving backward along the arrow.

== Follow a broken route

Start with a radius at angle $beta$. We could reach its tip by traveling $cos beta$ along the first axis, then $sin beta$ along the second. Turn the entire route through $alpha$. The step lengths stay the same and the directions become $u$ and $v$.

#plate[
  #image("../art/trigonometry-compose.svg", width: 99%, alt: "A unit radius OP is decomposed into two perpendicular steps of lengths cosine beta and sine beta. Rotating the whole path through alpha makes OR with angle alpha plus beta.")
][The direct route ends at the same point as the two steps. In these drawings the acute angle between the first step and the direct route stays $beta$.]

The first step now contributes $(cos beta cos alpha,cos beta sin alpha)$. The second contributes $(-sin beta sin alpha,sin beta cos alpha)$. Add coordinates. The endpoint also lies at angle $alpha+beta$ on the unit circle.

#idea[Addition formulas][
  Reading the horizontal and vertical changes gives
  $ cos(alpha+beta)=cos alpha cos beta-sin alpha sin beta, $
  $ sin(alpha+beta)=sin alpha cos beta+cos alpha sin beta. $
  Signed steps let the same argument work for turns in every quadrant.
]

A backward turn replaces $beta$ by $-beta$. Its cosine stays the same and its sine changes sign. Hence
$ cos(alpha-beta)=cos alpha cos beta+sin alpha sin beta, $
$ sin(alpha-beta)=sin alpha cos beta-cos alpha sin beta. $

#worked[Check a shift from the graph][
  Put $beta=pi/2$ in the cosine difference formula. The first product vanishes and the second becomes $sin alpha$, giving $cos(alpha-pi/2)=sin alpha$. Shifting cosine to the right by a quarter turn puts its peak exactly on the sine peak.
]

== An exact value between familiar angles

#plate[
  #image("../art/trigonometry-angles.svg", width: 94%, alt: "On the left a turn of 30 degrees beyond 45 reaches 75 degrees. On the right a clockwise turn of 30 degrees from 45 reaches 15 degrees.")
][The two endpoints are reflections across the diagonal. Their coordinates should swap.]

#worked[Height at 75 degrees][
  Choose $alpha=45 degree$ and $beta=30 degree$. The two vertical contributions give
  $ sin 75 degree=sqrt(2)/2 dot sqrt(3)/2 + sqrt(2)/2 dot 1/2 $
  $ = (sqrt(6)+sqrt(2))/4. $
  This is about $0.966$, between $sin 60 degree$ and 1. The cosine difference formula gives the same value for $cos 15 degree$.
]

== Slopes after a turn

When the tangents of both inputs and their sum exist, divide the sine addition formula by the cosine addition formula. Next divide numerator and denominator by $cos alpha cos beta$ to get
$ tan(alpha+beta)=(tan alpha+tan beta)/(1-tan alpha tan beta). $
Check the denominator. For $alpha=beta=45 degree$ it vanishes, exactly when the combined direction is vertical. If one starting angle itself has no tangent, use the sine and cosine formulas directly.

== Double a turn, then halve it

Substitute $alpha=beta=t$ into the two addition formulas.
$ sin(2t)=2 sin t cos t, quad cos(2t)=cos^2 t-sin^2 t. $
Replacing one squared ratio by 1 minus the other gives
$ cos(2t)=1-2 sin^2 t=2 cos^2 t-1. $

#plate[
  #image("../art/trigonometry-double.svg", width: 89%, alt: "Unit radii OP and OQ are tilted equally above and below the horizontal. The perpendicular chord PQ has two parts of length sine t each. The included angle is twice t.")
][For acute $t$, the same chord has length $2 sin t$ and squared length $2-2 cos(2t)$ by the law of cosines.]

The chord calculation gives $(2 sin t)^2=2-2 cos(2t)$, an independent check of the identity when $0<t<pi/2$. To work backward for any angle $x$, put $t=x/2$ and rearrange.
$ sin^2 (x/2)=(1-cos x)/2, quad cos^2 (x/2)=(1+cos x)/2. $

#worked[The square root needs a sign][
  Let $x=(4 pi)/3$. The second formula gives $cos^2 (x/2)=(1-1/2)/2=1/4$. The half angle $(2 pi)/3$ is in quadrant II, so $cos(x/2)=-1/2$. Choosing the sign requires knowing where the half angle lands.
]

#practice[
+ Use a difference formula to find $sin 15 degree$ exactly.
+ Show how to compute $tan 75 degree$ using $45 degree$ and $30 degree$. Simplify the fraction until no square root remains in the denominator.
+ An angle $t$ is in quadrant II and $sin t=3/5$. Find $sin(2t)$ and $cos(2t)$.
+ Evaluate $cos((5 pi)/8)$ by halving $(5 pi)/4$. Justify the sign.
+ Prove $sin(x+y)+sin(x-y)=2 sin x cos y$. Use it to evaluate $sin 75 degree+sin 15 degree$ exactly.
][
+ Use $45 degree-30 degree$. Subtract the contributions $sqrt(2)/2 dot sqrt(3)/2 - sqrt(2)/2 dot 1/2=(sqrt(6)-sqrt(2))/4$.
+ The tangent formula gives $(1+1/sqrt(3))/(1-1/sqrt(3))=(sqrt(3)+1)/(sqrt(3)-1)$. Multiply top and bottom by $sqrt(3)+1$ to get $(4+2 sqrt(3))/2=2+sqrt(3)$.
+ The negative horizontal component is $cos t=-4/5$. Then $sin(2t)=2(3/5)(-4/5)=-24/25$ and $cos(2t)=16/25-9/25=7/25$. The squares sum to 1.
+ Since $cos((5 pi)/4)=-sqrt(2)/2$, the squared half-angle cosine is $(2-sqrt(2))/4$. The half angle is in quadrant II, so the cosine is $-sqrt(2-sqrt(2))/2$.
+ Expanding both sines leaves two copies of $sin x cos y$. The terms $cos x sin y$ cancel. Take $x=45 degree$, $y=30 degree$ to get $2 sin 45 degree cos 30 degree=sqrt(6)/2$.
]

= Find every crossing

A pointer at the edge of a unit disk switches on a lamp whenever its height equals $-1/2$. A calculator gives $arcsin(-1/2)=-pi/6$. How often will the lamp flash as the disk makes one complete turn?

#plate[
  #image("../art/trigonometry-families.svg", width: 95%, alt: "A horizontal line at height minus one half intersects the unit circle in quadrants III and IV. The corresponding angles are seven pi over six and eleven pi over six.")
][The two points have opposite horizontal coordinates. Both make a reference angle of $pi/6$ with the horizontal axis.]

The interval $0≤x<2 pi$ includes the start and excludes the repeated position at the end. In quadrant III we get $pi+pi/6=(7 pi)/6$. In quadrant IV we get $2 pi-pi/6=(11 pi)/6$. Two flashes per turn.

If the question asks for all real angles, add every possible number of complete turns to each answer.
$ x=(7 pi)/6+2k pi quad "or" quad x=(11 pi)/6+2k pi, $
where $k$ runs through the integers, including negative ones. For example the second family with $k=-1$ recovers $-pi/6$.

#idea[Choose a principal angle, then use symmetry][
  For $sin x=s$, take $u=arcsin s$. Start at $u$ and $pi-u$, then add $2k pi$ to each.

  For $cos x=c$, take $v=arccos c$. Start at $v$ and $-v$, then add $2k pi$ to each.

  For $tan x=q$, take $w=arctan q$. All solutions have the form $w+k pi$, since a half turn preserves slope. Here $k$ is any integer.
]

The inverse sine and inverse cosine require inputs between $-1$ and 1 inclusive. At an extreme value, the two families coincide, so count a given angle only once. For example $cos x=-1$ has the single family $pi+2k pi$.

For a slope example, solve $tan(x+pi/3)=1$. The angle inside tangent must equal $pi/4+k pi$, so $x=pi/4-pi/3+k pi=-pi/12+k pi$. Every value gives a finite slope of 1. A full turn between answers would skip every second solution.

== An angle that runs twice as fast

#plate[
  #image("../art/trigonometry-twocycles.svg", width: 99%, alt: "On one turn of x, cosine of two x completes two cycles and intersects the level one half four times. The inputs are pi over six, five pi over six, seven pi over six and eleven pi over six.")
][The input $x$ covers one turn while the angle $2x$ covers two. Count the crossings before solving.]

#worked[All solutions of $cos(2x)=1/2$ in $[0,2 pi)$][
  Put $u=2x$. Its interval is $0≤u<4 pi$. In the first turn we have $u=pi/3$ or $u=(5 pi)/3$. Add $2 pi$ to get $(7 pi)/3$ and $(11 pi)/3$ in the second turn.

  Divide *each* by 2. The four values of $x$ are $pi/6,(5 pi)/6,(7 pi)/6,(11 pi)/6$. Using one turn of $u$ would have missed the last pair.
]

== Factor before dividing

Suppose $sin(2x)=sin x$ with $0≤x<2 pi$. The double-angle formula converts the left side to $2 sin x cos x$. Dividing by $sin x$ seems to simplify the equation. What happens when that divisor is zero?

#plate[
  #image("../art/trigonometry-factor.svg", width: 99%, alt: "Graphs of sine x and sine two x meet at zero, pi over three, pi and five pi over three. A hollow point at two pi marks the excluded endpoint.")
][Two of the crossings are on the horizontal axis. Dividing by the common height at those points would divide by zero.]

Bring both terms to one side and factor.
$ sin x (2 cos x-1)=0. $
A product vanishes if at least one factor does. From $sin x=0$ we get 0 and $pi$. From $cos x=1/2$ we get $pi/3$ and $(5 pi)/3$. These four answers account for every crossing.

#worked[Keep the original domain][
  Solve $tan x cos x=1$ for real $x$. Tangent requires $cos x≠0$. At allowed inputs the left side simplifies to $sin x$. But $sin x=1$ only at $pi/2+2k pi$, where cosine is zero. Every candidate lies outside the domain. The original equation has no solutions.
]

Another useful check follows squaring. If $sin x=cos x$, squaring also admits $sin x=-cos x$. Substitute the candidates in the original equation to remove the extra crossings.

== An entire interval of answers

How long is the horizontal coordinate of a rotating point less than $-1/2$? First solve the boundary equation. Then test a point in each region cut out by its solutions.

#plate[
  #image("../art/trigonometry-below.svg", width: 99%, alt: "The cosine graph falls below minus one half from two pi over three to four pi over three. The boundary points are hollow because the inequality is strict.")
][At $x=pi$ the cosine is $-1$. On both sides of the shaded part it rises above $-1/2$.]

In $0≤x<2 pi$ the boundary angles are $(2 pi)/3$ and $(4 pi)/3$. The cosine is continuous. It could only switch from less to greater by meeting the boundary again. Thus testing once between successive crossings is enough.
$ cos x < -1/2 quad "when" quad (2 pi)/3 < x < (4 pi)/3 $
within that turn. For a steady rotation this accounts for one third of the time. Replacing $<$ by $≤$ would include both boundary instants.

#idea[Check where a graph breaks][
  For a tangent inequality, mark the undefined inputs as well. Tangent can switch from positive to negative across an asymptote without passing through zero. For example, $tan x>0$ in the first quadrant, but $tan x<0$ in the second. The angle $pi/2$ belongs to neither region.
]

#practice[
+ Solve $sin x=sqrt(2)/2$ for all real $x$.
+ Solve $tan(2x)=-1$ on $0≤x<pi$.
+ Solve $2 cos^2 x+cos x-1=0$ on $0≤x<2 pi$.
+ Find all $x$ in $[0,2 pi)$ satisfying $(sin x)/(cos x)=sin x$. Explain why each solution is allowed.
+ A sensor reads $y=4+3 sin((pi/6)t)$ for $0≤t<12$. During which times is $y≥5.5$? What fraction of the cycle is that?
][
+ The reference angle is $pi/4$. A positive sine selects quadrants I and II. Thus $x=pi/4+2k pi$ or $x=(3 pi)/4+2k pi$ with integer $k$.
+ Put $u=2x$, so $0≤u<2 pi$. The slope $-1$ occurs at $(3 pi)/4$ and $(7 pi)/4$. Halving gives $x=(3 pi)/8,(7 pi)/8$.
+ Write $c=cos x$. Factoring gives $(2c-1)(c+1)=0$. The value $c=1/2$ yields $pi/3$ and $(5 pi)/3$, while $c=-1$ yields $pi$. Count $pi$ once.
+ Require $cos x≠0$. Multiply through by $cos x$ and factor to get $sin x(1-cos x)=0$. The sine vanishes at 0 and $pi$. The condition $cos x=1$ repeats 0. Both answers have nonzero cosine.
+ Subtract 4 and divide by 3, giving $sin((pi/6)t)≥1/2$. In one turn the allowed angles run from $pi/6$ to $(5 pi)/6$ inclusive. Multiply by $6/pi$ to obtain $1≤t≤5$. The duration is 4 of the 12 time units, or one third.
]

= What is the largest combined signal?

Two pens send signed measurements to a recorder. At angle $theta$ one reports $3 cos theta$, the other $4 sin theta$. The recorder adds them. The first value can reach 3 and the second can reach 4. Should the scale extend to 7?

#plate[
  #image("../art/trigonometry-sum.svg", width: 100%, alt: "The curves three cosine theta and four sine theta peak at different inputs. Their sum peaks at five between zero and pi over two.")
][At the maximum of either contribution the other is zero. The peak of the sum comes between them.]

Expand $5 cos(theta-phi)$ with the difference formula.
$ 5 cos(theta-phi)=5 cos phi cos theta+5 sin phi sin theta. $
The recorder's sum would appear on the right if we could choose $5 cos phi=3$ and $5 sin phi=4$. Those equations ask for a unit point at $(3/5,4/5)$. Its squared distance from the origin is $(9+16)/25=1$. The angle exists.

#worked[A setting that reaches the peak][
  Here $phi=arctan(4/3)≈0.9273$ radians. At $theta=phi$, the first pen gives $3(3/5)=9/5$ and the second gives $4(4/5)=16/5$. Together they reach 5. Since $5 cos(theta-phi)$ cannot exceed 5, this is the maximum. Half a turn later the sum is $-5$.
]

== The length and direction of the coefficients

#plate[
  #image("../art/trigonometry-amplitude.svg", width: 94%, alt: "A vector in the coefficient plane points from the origin to the point with a equals three and b equals four. Its length is five and its direction is phi.")
][Put the cosine coefficient on the horizontal axis. The sine coefficient gives the vertical step.]

Imagine a general point $(a,b)$ on these axes. Its distance from the origin is $R=sqrt(a^2+b^2)$. When $R>0$, the radius makes some angle $phi$ with the positive horizontal direction. Thus $a=R cos phi$ and $b=R sin phi$.

#idea[Combine waves at the same angular speed][
  Substituting the two coefficients in the difference formula gives
  $ a cos theta+b sin theta=R cos(theta-phi). $
  If $theta$ traverses a full turn, the range is $[-R,R]$. When both coefficients vanish, the sum is identically zero and no preferred phase $phi$ exists.
]

What if the input covers only a short interval? Check whether the peak angle or a repeat of it lies inside. For example on $pi/2≤theta≤pi$ the original sum descends from 4 to $-3$. The phase $0.9273$ lies before the interval, and $theta-phi$ stays within the decreasing half turn of cosine. The maximum there is 4.

== A negative coefficient can move the peak

Suppose the output at time $t$ seconds is
$ h(t)=20-4 cos theta+3 sin theta, quad theta=(pi/12)t. $
Find the times during the first 24 seconds when the output exceeds $22.5$. The two coefficients give $R=5$, but which angle should we use?

#plate[
  #image("../art/trigonometry-quadrant-two.svg", width: 95%, alt: "The coefficient point minus four, three lies in quadrant II. Its angle phi is measured counterclockwise. The principal arctangent points in exactly the opposite direction in quadrant IV.")
][The dashed arrow has the correct slope and both signs wrong. A half turn repairs the direction.]

The point $(-4,3)$ has negative cosine and positive sine. The principal $arctan(-3/4)$ gives about $-36.87 degree$, in quadrant IV. Add $180 degree$ to reach quadrant II. Equivalently take $phi=arccos(-4/5)≈2.4981$ radians, since that principal value has a positive sine.

#worked[Locate the peak in seconds][
  The combined model is $h(t)=20+5 cos((pi/12)t-phi)$. It reaches 25 when $(pi/12)t=phi$ for the first time after zero. The peak time is $t_0=(12 phi)/pi≈9.542$ seconds.

  Check an independent reading at zero. The new model gives $20+5 cos(-phi)=20-4=16$, matching the original.
]

== A direction without a slope

A vertical coefficient pair such as $(0,-7)$ makes $b/a$ undefined. The radius still has length 7. Point straight down and choose $phi=-pi/2$. Expanding $7 cos(theta+pi/2)$ gives $-7 sin theta$, exactly the required contribution.

This suggests a method that works for any nonzero pair. Compute $R$ first and set $v=arccos(a/R)$. This angle lies on the upper semicircle. If $b≥0$, use $v$. If $b<0$, reflect to $-v$. Adding $2 pi$ to a negative angle will give a nonnegative direction if needed.

== How long above the line?

#plate[
  #image("../art/trigonometry-threshold.svg", width: 98%, alt: "A wave of midline 20 reaches 25 at time about 9.54. It crosses the level 22.5 near times 5.54 and 13.54. The region above the level is shaded.")
][The vertical scale starts at 14. The two crossings are the same distance in time from the peak.]

Subtract 20 and divide by 5. The condition becomes $cos(theta-phi)>1/2$. Around the peak, the allowed angles satisfy
$ -pi/3<theta-phi<pi/3. $
One full cycle of 24 seconds corresponds to $2 pi$. A difference of $pi/3$ takes 4 seconds. Thus the required interval is $t_0-4<t<t_0+4$, approximately 5.54 to 13.54 seconds, with the endpoints excluded. The duration is exactly 8 seconds.

The peak time moved because of the coefficient signs. For this threshold the duration depends only on the amplitude, midline and period, provided we count over an entire cycle. Shifting the graph might split the interval at the beginning and end of our record, but the two pieces still total 8 seconds.

== When two rates differ

What if the two pen readings are $cos theta$ and $cos(2theta)$? The angle inside the second function now runs twice as fast. The difference formula for a fixed shift no longer combines these terms.

#plate[
  #image("../art/trigonometry-harmonic.svg", width: 97%, alt: "Cosine theta plus cosine of twice theta has two troughs at height minus nine eighths. A smaller peak at pi separates them, and the value at both ends of a full turn is two.")
][The two troughs separate peaks of unequal heights. A single shifted cosine would have equal peaks.]

#worked[Trade the second angle for a square][
  Put $u=cos theta$. Then $-1≤u≤1$ and $cos(2theta)=2u^2-1$. Complete the square in the sum.
  $ u+2u^2-1=2(u+1/4)^2-9/8. $
  The smallest value is $-9/8$ at $u=-1/4$, which cosine reaches twice per turn. The largest square occurs at the endpoint farthest from $-1/4$, namely $u=1$. This gives the maximum 2.
]

#practice[
+ Express $cos x+sin x$ as one cosine with positive amplitude. Find a peak in $[0,2 pi)$.
+ For $f(x)=-12 cos x-5 sin x$, give the range and the quadrant of a peak angle. Explain how to obtain that angle from an acute one.
+ A signal $6+8 cos(2t)-6 sin(2t)$ repeats. Find its maximum, minimum, and least positive period.
+ During one whole turn of $x$, for what fraction of the turn does $3 cos x+4 sin x≥0$ hold? Repeat for $3 cos x+4 sin x≥5/2$.
+ Find the maximum and minimum of $cos(2x)-2 cos x$. Give every angle in $[0,2 pi)$ at which a minimum occurs.
][
+ Both coefficients are 1. The length is $sqrt(2)$ and the direction is $pi/4$. Thus the sum is $sqrt(2) cos(x-pi/4)$ with a peak at $x=pi/4$.
+ The length is $sqrt(144+25)=13$, giving $[-13,13]$. Both components are negative, so the direction is in quadrant III. Start with $arctan(5/12)$ and add $pi$.
+ The amplitude is $sqrt(8^2+(-6)^2)=10$. The midline 6 puts the maximum at 16 and minimum at $-4$. The angle $2t$ needs time $pi$ for a full turn, the least positive period.
+ Divide the combined expression $5 cos(x-phi)$ by 5. Nonnegative cosine corresponds to the right semicircle, half a turn. Cosine at least $1/2$ gives the arc from $-pi/3$ to $pi/3$ around the peak, one third of a turn.
+ For $u=cos x$ the sum becomes $2u^2-2u-1=2(u-1/2)^2-3/2$. The minimum $-3/2$ occurs at $u=1/2$, giving $pi/3$ and $(5 pi)/3$. The farthest endpoint is $u=-1$, giving the maximum 3.
]

= A camera beside a wheel

A film crew wants a single uninterrupted shot of a moving cabin on a wheel. An opaque screen will stand between their fixed camera and the wheel. They know the cabin reaches its greatest height halfway around. Should they center the shot on that instant?

Work in a vertical side view. The camera lens, the hub and the path of a small painted dot on the cabin lie in one plane. The dot follows a circle of radius 15 m. Ignore the thickness of the cabin and the wheel's supports. Treat the top edge of the screen itself as opaque.

== Before the screen goes up

The crew measures the elevation to the hub $H$ from the future lens position $A$ and from a second position $B$, 21 m directly behind it. Both lenses are 1.5 m above level ground. The readings give $tan alpha=6/11$ at $A$ and $tan beta=1/3$ at $B$.

#plate[
  #image("../art/trigonometry-stations.svg", width: 99%, alt: "Two positions B and A at the same height are 21 meters apart. Rays from both reach the hub H, which lies vertically above M. The distance AM is D and height MH is h.")
][Find $D$ and $h$ before continuing. Use the horizontal distance from each lens to the vertical through the hub.]

#worked[Fix the coordinate frame][
  The same rise $h$ appears in both right triangles. From the near position $h=6D/11$, and from the far position $h=(D+21)/3$. Equate these and multiply by 33 to get $18D=11D+231$. Thus $D=33$ m and $h=18$ m.

  The hub is $18+1.5=19.5$ m above the ground. Choose the lens at $A$ as origin. In these coordinates the hub is $(33,18)$.
]

== Reconstruct one revolution

The path starts at its lowest point when the clock reads zero. The wheel turns counterclockwise as viewed in our drawing, at constant speed. One revolution takes 72 seconds. Before writing an equation, predict the positions 18, 36 and 54 seconds into the turn.

#plate[
  #image("../art/trigonometry-cabins.svg", width: 98%, alt: "A wheel centered at H of radius 15 starts at the bottom point 33,3 at time zero. The dot moves right, then up, then left. Time labels mark the four quarter positions.")
][The angle $theta$ starts at the downward radius. The horizontal component grows positive during the first quarter turn.]

Set $theta=(2 pi)/72 t=(pi/36)t$. The ordinary angle measured from the positive horizontal axis is $theta-pi/2$. The addition formulas give
$ cos(theta-pi/2)=sin theta, quad sin(theta-pi/2)=-cos theta. $
The dot therefore has coordinates in meters
$ X=33+15 sin theta, quad Y=18-15 cos theta. $

At time zero the point is $(33,3)$ as required. At 18 seconds it is $(48,18)$. At 36 seconds the point is $(33,33)$ and at 54 seconds it is $(18,18)$. Distances in the vertical coordinate are relative to the lens. The actual lowest height above the ground is $3+1.5=4.5$ m.

== The line that just clears the screen

The screen now stands 8 m in front of the lens. Its top edge $E$ is 9.5 m above ground, so $E=(8,8)$ in our coordinates. Every position on the circle has $X≥18$, placing it beyond the screen.

#plate[
  #image("../art/trigonometry-occlusion.svg", width: 90%, alt: "From lens A a ray of slope one passes through the screen top E, the leftmost point L and the top point T on the wheel. A steeper ray reaches P on the upper left arc.")
][A point on the open arc from $T$ to $L$ clears the screen. Both endpoints lie exactly on the blocking line.]

The ray from $A$ to $(X,Y)$ reaches a height $8Y/X$ above the lens at the screen, by similar triangles. The dot is visible precisely when $8Y/X>8$. Since $X>0$, this is equivalent to $Y>X$.

The highest point $T=(33,33)$ lies on the equality line. It is hidden by the edge itself. The dot becomes visible as it moves left from $T$ because its horizontal distance decreases quickly while its height changes little.

== Give the crew a time interval

Substitute the moving coordinates in the visibility condition.
$ 18-15 cos theta>33+15 sin theta. $
Move terms and divide by the negative number $-15$, reversing the inequality.
$ cos theta+sin theta < -1. $
The left side is $sqrt(2) cos(theta-pi/4)$. We need cosine below $-1/sqrt(2)$. In this turn,
$ (3 pi)/4 < theta-pi/4 < (5 pi)/4. $
Add $pi/4$ and convert radians to seconds.
$ pi<theta<(3 pi)/2 quad "gives" quad 36<t<54. $

#plate[
  #image("../art/trigonometry-clearance.svg", width: 99%, alt: "The graph of g equals Y minus X is positive only between times 36 and 54 seconds. Its maximum occurs at 45 seconds.")
][The sign of $g=Y-X$ tells whether the dot clears the edge. Its value in meters measures vertical separation from the line $Y=X$ at the dot.]

The visible interval has duration 18 seconds and repeats every 72 seconds. Center the shot at 45 seconds, a full 9 seconds after the top. To keep both the first and last frames strictly clear, a closed recording interval must fit inside the open interval. For instance a shot from 37 through 53 seconds has a second to spare at each end.

== Two different meanings of clearance

The vertical gap above the line at the dot is $Y-X$. The gap above the physical screen is measured at $X=8$, so it is
$ 8Y/X-8=(8/X)(Y-X). $
The two gaps have the same sign. Their peaks may occur at different times because the factor $8/X$ also changes.

#plate[
  #image("../art/trigonometry-highest.svg", width: 91%, alt: "A steeper limiting ray from A touches the wheel at Q, below the highest point T. Radius HQ is perpendicular to this tangent. Its slope m sets the greatest possible screen height.")
][Raise the edge until the line through $A$ and $E$ just touches the path. Beyond this limiting position every ray to the dot is blocked.]

#worked[Check a frame at 45 seconds][
  Here $theta=(5 pi)/4$, so $X=33-15/sqrt(2)≈22.39$ and $Y=18+15/sqrt(2)≈28.61$. At the screen, the ray is $8Y/X≈10.22$ m above lens level. This is about $2.22$ m above the original edge.

  The gap $Y-X≈6.21$ m at the dot would greatly overstate the clearance at the edge. Always state where a distance is measured.
]

== A moving edge

Imagine moving the edge straight up. Each position gives a limiting ray of some slope $m$ through the lens. A point on the path is above the ray if $Y-m X>0$. As the edge rises, every such difference decreases because $X$ is always positive.

At the last possible contact the line touches the circle at just one point, so it is a tangent. Drop the perpendicular from the hub to the line to see why. If the perpendicular distance were less than 15, the line would cut twice, leaving an arc above it. If the distance exceeded 15, the whole circle would lie below the line. At exactly 15 the perpendicular foot is the single point of contact.

The last two questions ask you to locate this tangent using the combined-wave method. The perpendicular radius in the drawing gives a way to check your result.

== Edit the shot

Use the original screen height for the first three questions. Keep all lengths in meters and all times in seconds. Each later change starts from the original setup.

#plate[
  #image("../art/trigonometry-timeline.svg", width: 98%, alt: "On a timeline from 34 to 56 seconds the open interval from 36 to 54 contains the closed interval from 37 to 53.")
][The recording includes its endpoints. Both fall strictly inside the visible interval.]

#practice[
+ A camera starts recording at 37 and stops at 53. Find the angle swept by the dot and its distance traveled along the circle. Compare this distance with the straight chord.
+ The director wants the entire recording in the next revolution instead, with the same one-second margins. Give the new clock times. At the midpoint, find the dot's height above ground.
+ Suppose the wheel turns clockwise from the same starting point in the same period. Rewrite $X,Y$ and find the first visible interval by using the order of the quarter positions.
+ Lower the screen to 7.5 m above ground. Show that visibility is equivalent to $cos(theta-phi)< -0.36$ for $phi=arctan(3/4)$. Estimate the opening and closing times to the nearest tenth.
+ Raise the edge to a line of slope $m>1$ from the lens. Explain why the greatest value of $Y-m X$ during a turn is $18-33m+15 sqrt(1+m^2)$. Find the limiting slope and screen height at which visibility disappears.
+ When during the first turn is the gap above the original screen largest? Use the limiting slope from the previous question. Compare with the time that maximizes $Y-X$.
][
+ The elapsed time is 16. The angle is $16 pi/36=(4 pi)/9$, so the arc length is $15(4 pi)/9=(20 pi)/3≈20.94$ m. Bisect the isosceles triangle of the two radii to get chord length $30 sin((2 pi)/9)≈19.28$ m. The direct chord is shorter.
+ Add 72 to both endpoints, giving 109 and 125. The midpoint is 117, equivalent to 45 seconds in the first cycle. The height above ground is $1.5+18+15/sqrt(2)≈30.11$ m.
+ Replace $theta$ by $-theta$ while keeping $theta=(pi/36)t$. Then $X=33-15 sin theta$ and $Y=18-15 cos theta$. The point first reaches $L$ at 18 and then $T$ at 36. It traverses the open visible arc in reverse, so $18<t<36$.
+ The edge is 6 above the lens. Its ray has slope $6/8=3/4$. Substitute in $Y>(3/4)X$ to obtain $cos theta+(3/4) sin theta< -6.75/15=-0.45$. The amplitude is $5/4$, giving $cos(theta-phi)< -0.36$ as claimed. Set $a=arccos(-0.36)≈1.9391$ and $phi≈0.6435$. In this turn $a+phi<theta<2 pi-a+phi$. Multiply by $36/pi$ for approximately $29.6<t<57.2$, with a duration of about 27.6 seconds.
+ Substitution gives $Y-m X=18-33m-15(cos theta+m sin theta)$. The bracket has minimum $-sqrt(1+m^2)$, giving the stated maximum. Visibility disappears when this maximum drops to zero. Set $33m-18=15 sqrt(1+m^2)$ and square, using $m>1$ to ensure the left side is positive. Simplifying gives $96m^2-132m+11=0$. Of the roots $(33±5 sqrt(33))/48$, only the plus sign gives $m>1$. The limiting height above ground is $1.5+8m≈11.79$ m. At equality even the tangent ray meets the edge.
+ At the limiting slope all $Y-m X≤0$ with equality at the contact point. Since $X>0$, the greatest ratio $Y/X$ is $m$, also maximizing $8Y/X-8$. The bracket in the previous answer equals $sqrt(1+m^2) cos(theta-arctan m)$. Its minimum occurs at $theta=pi+arctan m$. Using the limiting slope gives $t=36+(36/pi)arctan m≈46.43$ seconds. This is about 1.43 seconds after the maximum of $Y-X$ at 45.

  #plate[
    #image("../art/trigonometry-twogaps.svg", width: 99%, alt: "Of the two clearance measurements, the vertical gap at the dot peaks at time 45, while the gap above the screen peaks at 46.43 seconds. Both vanish at 36 and 54.")
  ][The curves share their zeros and have different peak times. Both vertical distances are in meters.]

  The best clearance at the edge is $8m-8≈2.29$ m. Compare this with the $2.22$ m found at 45 seconds. After the midpoint the dot moves closer to the camera, increasing the scale factor $8/X$. At first that change more than compensates for the decrease in $Y-X$.
]
