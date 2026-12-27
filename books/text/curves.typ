#import "../press.typ": *
#show: course.with("curves", 16, 20, [How closely can a path drawn with just four control points follow a perfect circular arc?])
#start[Use coordinates, radians and trigonometry. Differentiate with the product and chain rules and integrate simple functions by substitution.][You will construct conics, analyze moving paths, measure length, area and bending, and design joined curves with a provable error bound.]

= A shape and a way to travel it

Here are three pairs of numbers. Which could be coordinates of a point exactly 3 units from the origin?
$ (9/5,12/5), quad (3,1), quad (9/5,-12/5). $
Sketch the shape formed by every possible answer. Would a table with one height for each horizontal coordinate describe it all?

The square of the distance from the origin is $x^2+y^2$. Both the first and last pairs give $(81+144)/25=9$, while the middle one gives 10. The complete set of points satisfying the distance condition is a circle. A set picked out by a geometric condition is called a *locus*.

#plate[
  #image("../art/curves-two-heights.svg", width: 95%, alt: "A vertical dashed line at x equals nine fifths crosses the upper and lower halves of a circle of radius three at P and Q.")
][The same horizontal coordinate gives two possible heights. Near either end the two heights come together.]

The *implicit equation* $x^2+y^2=9$ tests membership without choosing a preferred direction. To write height as a function of $x$, we must choose a branch. The upper branch has $y=sqrt(9-x^2)$ and the lower has $y=-sqrt(9-x^2)$, both for $-3≤x≤3$.

At the rightmost point, a different choice works better. The right semicircle is $x=sqrt(9-y^2)$ for $-3≤y≤3$. A small change of height near $(3,0)$ now determines one nearby point. The shape stays smooth as one description gives way to another.

== Give the point a clock

Write $r(t)=(3 cos t,3 sin t)$ for any real $t$. First run the clock over $0≤t≤2 pi$. Each input, called a *parameter*, supplies both coordinates. Substituting them into the implicit equation gives $9(cos^2 t+sin^2 t)=9$. Conversely, every point on the circle has some direction $t$ in this interval. Together the two arguments show that the parametrization traces exactly the circle.

#idea[Two useful meanings of a curve][
  A parametrized curve is a continuous rule $r(t)=(x(t),y(t))$ on an interval. Its *trace* is the set of points it visits. The rule also records direction, repeated visits and, if $t$ measures time, the pace of travel.
]

#plate[
  #image("../art/curves-clocks.svg", width: 99%, alt: "Starting on the right, three moving points travel the upper semicircle, the lower semicircle, and one full circle during the same interval. A highlighted dot marks each halfway time.")
][Let the clock run from 0 to $pi$ in each panel. The highlighted point is the position at $t=pi/2$.]

#worked[Same start, different journeys][
  Replacing $t$ by $-t$ reverses the direction. Over $[0,pi]$ the two rules end at $(-3,0)$ but travel different halves of the circle. Replacing $t$ by $2t$ instead carries the point all the way around in that interval.

  Run all three clocks until $2 pi$. Each trace is now the whole circle. The doubled clock has covered it twice. An equation in $x$ and $y$ alone loses this count.
]

== Eliminate a parameter without losing its limits

Consider the path
$ x=t^2, quad y=t+1, quad -1≤t≤2. $
The second equation gives $t=y-1$. Substitute in the first and transfer the interval condition to get $x=(y-1)^2$ with $0≤y≤3$.

#plate[
  #image("../art/curves-piece.svg", width: 77%, alt: "On a sideways parabola, the solid part begins at one comma zero, passes through zero comma one, then ends at four comma three. Dashed extensions are outside the allowed parameter interval.")
][The arrows show increasing time. The implicit equation alone also includes the two dashed extensions.]

#worked[Can the pen reach a given point?][
  For $(4,-1)$ we get $x=(y-1)^2=4$, but its required time $t=-2$ lies outside the interval. For $(1,2)$ the time is 1 and both equations hold.

  Every point satisfying the equation and height bounds occurs. Indeed, choose $t=y-1$ and both coordinates follow. This reverse step establishes that no hidden restriction remains.
]

Squaring a relation can also introduce points. If $y=sqrt(x)$, squaring gives $x=y^2$. The new equation also admits negative heights. Preserve $y≥0$ to describe exactly the original graph.

== A circle without trigonometric functions

Begin with the unit circle $x^2+y^2=1$ and a known point $A=(-1,0)$. Draw a line through $A$ with slope $t$. Its equation is $y=t(x+1)$. Where does the line meet the circle again?

#plate[
  #image("../art/curves-rational.svg", width: 92%, alt: "A line of slope t through the leftmost point A on the unit circle meets it again at P in the first quadrant. The illustrated slope is one half.")
][Every point of the circle except $A$ determines a unique finite slope from $A$.]

Substitution gives $x^2+t^2 (x+1)^2=1$. Bring 1 to the left and factor out the known root $x=-1$.
$ (x+1)(x-1+t^2 (x+1))=0. $
The second factor gives $(1+t^2)x=1-t^2$. Recover $y$ from the line.
$ r(t)=((1-t^2)/(1+t^2),(2t)/(1+t^2)), quad -infinity<t<infinity. $

For $t=1/2$ this gives $(3/5,4/5)$. Each finite $t$ has $x+1=2/(1+t^2)>0$, so $A$ is missed. As $abs(t)$ grows, the point approaches $A$ from above or below. This is a *rational parametrization*, since both coordinates are quotients of polynomials.

#practice[
+ Write the two height branches of $x^2+y^2=16$. Give their common domain and the points at which the branches agree.
+ For $r(t)=(2 cos(3t),2 sin(3t))$ on $[0,2 pi]$, find the trace, direction and number of complete trips. When does the pen first return to its start?
+ Eliminate $t$ from $(x,y)=(2t-1,t^2)$ for $0≤t≤3$. Include a restriction and prove every remaining point occurs.
+ A pen follows $(cos t,sin^2 t)$ on $[0,2 pi]$. Find its trace. Which points does it visit at exactly two distinct times in that closed interval?
+ In the rational parametrization of the unit circle, find the parameters for $(0,-1)$ and $(-3/5,4/5)$. Which way does the point move as $t$ increases through zero?
][
+ The two branches are $y=±sqrt(16-x^2)$. The radicand is nonnegative on $[-4,4]$. The signs give equal values only where the root vanishes, at $(-4,0)$ and $(4,0)$.
+ The radius is 2 and the angle grows from 0 to $6 pi$, giving three counterclockwise trips around $x^2+y^2=4$. The first return solves $3t=2 pi$, or $t=(2 pi)/3$.
+ Invert the horizontal coordinate to get $t=(x+1)/2$. Thus $y=(x+1)^2/4$ for $-1≤x≤5$. Each allowed $x$ gives a time in $[0,3]$ and that time produces both required coordinates.
+ The identity $sin^2 t=1-cos^2 t$ gives $y=1-x^2$ on $[-1,1]$. Cosine traverses that horizontal interval once in each direction. Each interior point occurs twice, as does $(1,0)$ at the two endpoints of the time interval. The point $(-1,0)$ occurs only at $pi$.
+ The slope formula $t=y/(x+1)$ gives $-1$ and $(4/5) div (2/5)=2$. Near zero the horizontal coordinate is close to 1 and the height changes from negative to positive. The point passes upward through $(1,0)$, moving counterclockwise.
]

= A parabola made of folds

Draw a line near one edge of a sheet of paper. Mark a point $F$ a few centimeters from the line. Choose a point $M$ on the line, fold the paper so $M$ lands on $F$, and open the sheet. The crease is straight. Where is the curve?

#plate[
  #image("../art/curves-fold.svg", width: 91%, alt: "A fold taking M to F makes the perpendicular bisector of FM through its midpoint K. The perpendicular to the directrix through M meets this crease at P. Segments PF and PM are marked equal.")
][Construct $P$ by drawing the perpendicular to the original line at $M$. Keep the intersection with the crease.]

The crease consists of points equally far from $M$ and $F$. In particular, $P F=P M$. The distance from a point to a line is the length of its perpendicular to the line. Since $M$ is the perpendicular foot, $P$ is equally far from the fixed point and the original line.

#idea[Focus and directrix][
  The locus of points equally distant from a fixed point $F$ and a fixed line that misses $F$ is a *parabola*. We call the point the *focus* and the line the *directrix*. Every point of the parabola can be constructed by folding. Choose its perpendicular foot as $M$.
]

== An outline from many creases

Repeat the fold for several choices of $M$ along the directrix, spacing the points evenly. Extend the creases in pencil. Look at the boundary of the region around $F$ untouched by any crease.

#plate[
  #image("../art/curves-envelope.svg", width: 95%, alt: "Many faint straight creases form an envelope with the shape of a parabola. One crease is highlighted together with its contact point and the perpendicular down to the directrix.")
][The highlighted crease touches the curve at its constructed point. A finite collection of folds leaves a polygonal approximation.]

At any point $Q$ on the parabola, the distance $Q F$ equals the shortest distance to the directrix. In particular $Q F≤Q M$, for any chosen $M$ on that line. The perpendicular bisector of $F M$ separates the points closer to $F$ from those closer to $M$. Thus the whole parabola stays on the focus side of each crease, touching it only where $M$ is the perpendicular foot.

There is exactly one point of contact per crease. The perpendicular to the directrix through $M$ and the perpendicular bisector of $F M$ meet once. They cannot be parallel, since $F M$ has a nonzero component perpendicular to the directrix. We will check that the crease has the correct tangent slope as well.

== The distance test becomes an equation

Place the origin halfway between $F$ and its foot on the directrix. Use the vertical axis through these points. Let $F=(0,p)$ and let the directrix be $y=-p$, where $p>0$.

#plate[
  #image("../art/curves-parabola.svg", width: 97%, alt: "An upward-opening parabola has vertex V at the origin and focus F on the positive vertical axis a distance p away. The line y equals minus p lies below. A point P has equal distances to F and its foot M.")
][The vertex $V$ is the lowest point. Points $M$ and $P$ have the same horizontal coordinate.]

For $P=(x,y)$ the distance equation is
$ sqrt(x^2+(y-p)^2)=abs(y+p). $
Both sides are nonnegative, so squaring is reversible. Expand and cancel the matching $y^2$ and $p^2$ terms to obtain
$ x^2=4p y, quad y=x^2/(4p). $
The equation gives $y≥0$ and symmetry under $x↦-x$. At the height of the focus, $y=p$, the curve has $x=±2p$. The distance between these points is $4p$. A larger $p$ makes the bowl wider at any given positive height.

#worked[Read a translated curve][
  In $(y+1)^2=8(x-2)$ the squared coordinate is vertical. The parabola opens right from $(2,-1)$, since $x=2+(y+1)^2/8$. Here $4p=8$, so the focus lies 2 units to the right at $(4,-1)$. The directrix lies 2 units to the left, at $x=0$.
]

== Why a crease is a tangent

Choose $M=(u,-p)$, so the constructed point is $P=(u,u^2/(4p))$. The derivative of $y=x^2/(4p)$ at $x=u$ is $u/(2p)$. For $u≠0$ the slope of $F M$ is $-2p/u$. Its perpendicular has precisely the derivative's slope. For $u=0$ the segment $F M$ is vertical and the horizontal crease agrees with the zero derivative.

#worked[Compare the heights][
  Use the slope and the contact point to obtain
  $ y-u^2/(4p)=u/(2p)(x-u). $
  The tangent equation simplifies to $y=u/(2p)x-u^2/(4p)$. Subtract this line from the curve. The difference is $(x-u)^2/(4p)$, nonnegative and zero only at $x=u$. This recovers the one-sided contact directly from algebra.
]

#plate[
  #image("../art/curves-rays.svg", width: 86%, alt: "Four parallel downward rays meet a parabola at different points. After reflection in their tangent lines each ray heads toward the same focus F.")
][A parabolic mirror sends these parallel rays to the focus.]

A ray traveling vertically downward to $P$ would continue toward $M$. In a mirror model, reflect that continuing direction across the tangent line at $P$. The crease fixes $P$ and takes $M$ to $F$. The reflected ray therefore passes through $F$. The same reasoning works for every vertical ray reaching this side of the parabola.

#practice[
+ Find the equation of the parabola with focus $(0,3)$ and directrix $y=-3$. Find its width at height 12.
+ The point $(6,3)$ lies on $x^2=12y$. Locate its perpendicular foot on the directrix and verify the equality of distances.
+ Find the vertex, focus and directrix of $(x+2)^2=4(y-5)$. Describe the change to the focus if the right side is negated.
+ Find the tangent to $y=x^2/8$ at $x=-4$. Verify that it takes the same value as the parabola only there.
+ A downward ray hits $y=x^2/8$ at $(4,2)$. Find its reflected direction using the focus, then check by reflecting in the tangent.
][
+ Here $p=3$, so $x^2=12y$. At $y=12$ the equation becomes $x^2=144$. The points have $x=±12$ and are 24 units apart.
+ Here $p=3$ again. The foot is $(6,-3)$, 6 units below the point. The focus $(0,3)$ is 6 units to the left.
+ The vertex is $(-2,5)$ and $4p=4$. Move up 1 to the focus $(-2,6)$ and down 1 to the directrix $y=4$. Negating the right side reflects the curve in its horizontal line through the vertex, moving the focus to $(-2,4)$.
+ The slope is $x/4=-1$ at $(-4,2)$. Thus $y-2=-(x+4)$ or $y=-x-2$. Subtract this line from $x^2/8$ to get $(x+4)^2/8$, which vanishes only at $x=-4$.
+ The focus is $(0,2)$ since $4p=8$. From $(4,2)$ the outgoing ray points horizontally left. The tangent has slope $4/4=1$. Reflection about a line of slope 1 interchanges the two components of a direction, so $(0,-1)$ becomes $(-1,0)$ as predicted.
]

= A loop held by two pins

Place two pins 8 cm apart on a board. Fasten one end of a 10 cm string to each pin. Pull the slack out with a pencil and trace as far as you can while keeping the string taut. Predict the widest horizontal span and the highest point above the line through the pins.

#plate[
  #image("../art/curves-pins.svg", width: 95%, alt: "A taut string runs from a left pin F one via a pencil P to a right pin F two. The pencil can trace an ellipse with the pins as foci, center O and major endpoints A and B.")
][The two pieces of string can change length. Their sum stays fixed.]

An *ellipse* with foci $F_1=(-c,0)$ and $F_2=(c,0)$ is the locus of points $P$ satisfying
$ P F_1+P F_2=2a, quad a>c≥0. $
The bound on $a$ makes the string longer than the distance between the pins. Equality would straighten it along the segment between them. If the pins coincide, the curve is a circle of radius $a$.

On the axis beyond the right pin, the sum is $(x+c)+(x-c)=2x$. Hence $B=(a,0)$ and by symmetry $A=(-a,0)$. The *major axis* has length $2a$, which is 10 cm in our experiment. Its half-length $a$ is the *semimajor axis*.

== A second length from the string

Directly above the center, the two pieces have equal lengths. Each is $a$. The perpendicular height $b$ then satisfies $b^2+c^2=a^2$. In the pin experiment $a=5$ and $c=4$, giving $b=3$ cm.

#plate[
  #image("../art/curves-minor.svg", width: 93%, alt: "From the top point T of an ellipse two equal segments of length a reach the foci. The altitude of length b to the center and the horizontal leg c complete a right triangle.")
][The distance between the two vertical endpoints is $2b$. We will see from the equation why these are the highest and lowest points.]

== Derive the equation in both directions

Write $d_1=P F_1$ and $d_2=P F_2$. The difference of the *squared* distances is especially simple.
$ d_1^2-d_2^2=(x+c)^2-(x-c)^2=4c x. $
Factor the left side and divide by the known sum $2a$. We get $d_1-d_2=(2c x)/a$. Adding and subtracting gives
$ d_1=a+(c x)/a, quad d_2=a-(c x)/a. $

Square the first expression and compare with $(x+c)^2+y^2$. Cancel $2c x$ and rearrange to obtain
$ (1-c^2/a^2)x^2+y^2=a^2-c^2=b^2. $
Since $1-c^2/a^2=b^2/a^2$, divide by $b^2$.

#idea[The standard ellipse][
  With $a≥b>0$ the equation is
  $ x^2/a^2+y^2/b^2=1, quad c=sqrt(a^2-b^2). $
  Both terms are nonnegative, so $abs(x)≤a$ and $abs(y)≤b$. These bounds are attained at the four axis endpoints.
]

Conversely each point satisfying this equation has $d_1^2=(a+c x/a)^2$ and $d_2^2=(a-c x/a)^2$ by reversing the expansion. Since $abs(x)≤a$, both quantities inside the squares are at least $a-c>0$. Taking square roots and adding restores the string condition.

== Compress a circle

Divide the coordinates by $a$ and $b$ to turn the ellipse into the unit circle. This gives the parametrization
$ x=a cos t, quad y=b sin t. $
Every $t$ works by the Pythagorean identity. Every point occurs because $(x/a,y/b)$ has length 1. Equivalently, start with a circle of radius $a$ and multiply each height by $b/a$.

#plate[
  #image("../art/curves-compressed.svg", width: 91%, alt: "The point C with coordinates three, four on a circle of radius five drops vertically to P with coordinates three, two point four on an ellipse. The angle t belongs to OC.")
][The parameter $t$ is measured on the original circle. Vertical compression generally changes the direction of the radius.]

#worked[Two angles at the same clock reading][
  On the ellipse with $a=5,b=3$, choose the first-quadrant angle with $cos t=3/5$ and $sin t=4/5$. Its point is $P=(3,12/5)$. The slope of $O P$ is $4/5$, while $tan t=4/3$. These agree only in special directions or for a circle.

  The two string lengths are $5±(4 dot 3)/5$, or $7.4$ and $2.6$ cm. Their sum is 10 cm as required.
]

== A focus and a line again

For $c>0$, put $e=c/a$. This number is the *eccentricity*. It lies between 0 and 1. Factor the second distance formula to obtain
$ P F_2=a-e x=e(a/e-x). $
Since $a/e>a$, the expression $a/e-x$ is the distance to the vertical line $x=a/e$. Each point is therefore $e$ times as far from the focus as from this line, the corresponding directrix.

#plate[
  #image("../art/curves-eccentric.svg", width: 97%, alt: "From P on the ellipse, the distance to the right focus is 2.6. The distance to the vertical directrix x equals 6.25 is 3.25.")
][The ratio $2.6/3.25=0.8$ equals $c/a$. For the parabola this distance ratio was exactly 1.]

== A line that supports the ellipse

Write $P=(a u,b v)$ with $u^2+v^2=1$. On the unit circle the line $u X+v Y=1$ is perpendicular to the radius $(u,v)$ and passes through that point. To see that it touches only once, expand the squared distance to another point $(X,Y)$ of the unit circle.
$ (X-u)^2+(Y-v)^2=2-2(u X+v Y)≥0. $
Equality means the points coincide. Converting back with $X=x/a$ and $Y=y/b$, the entire ellipse lies on one side of the line
$ (u x)/a+(v y)/b=1. $

If $v≠0$, the slope of this line is $-(b u)/(a v)$. Differentiating the explicit branch $y=±b sqrt(1-x^2/a^2)$ gives the same slope at $P$. At $v=0$ the line is vertical, which follows by expressing $x$ as a function of $y$ instead. The line is tangent even at the two ends.

== A reflection between foci

#plate[
  #image("../art/curves-reflection.svg", width: 90%, alt: "The right focus reflected across the tangent at P gives an exterior point F two prime. The line from the left focus to that reflected point passes through P. The outgoing ray goes from P to the right focus.")
][Reflect $F_2$ across the tangent to unfold the shortest path.]

Along the tangent, $P$ uniquely minimizes the distance sum. The sum is $2a$ at $P$, continuous and unbounded in either direction. If it dropped below $2a$, it would have to equal $2a$ again, creating a second contact.

Reflect $F_2$ in the tangent to obtain $F'_2$. For any point $Q$ on the tangent, $Q F_2=Q F'_2$. The broken route from $F_1$ through $Q$ to $F'_2$ is shortest when it is straight, by the triangle inequality. Both original foci lie on the inside, so the segment from $F_1$ to $F'_2$ crosses the tangent. The unique minimizing point must be $P$. Folding back gives the reflected direction toward $F_2$.

#practice[
+ Pins at $(±5,0)$ hold a string of length 26. Give the semiaxes and the equation of the ellipse.
+ Find the foci and directrices of $x^2/100+y^2/64=1$.
+ On $x^2/25+y^2/9=1$ compare the two points obtained by taking $t=pi/3$ in the parametrization and by following a ray at angle $pi/3$ from the origin. Do they coincide?
+ Find the tangent to the same ellipse at $(3,12/5)$. Verify that the center and both foci lie strictly on the same side.
+ Fix the pin separation at 8 and vary the string length $2a>8$. Express $b/a$ in terms of $a$. Describe what happens as the length approaches 8 from above and as it grows without bound.
][
+ Here $c=5$ and $a=13$, so $b=sqrt(169-25)=12$. The equation is $x^2/169+y^2/144=1$.
+ The semiaxes are 10 and 8, giving $c=6$ and $e=3/5$. The foci are $(±6,0)$. Reflecting the right directrix in the vertical axis gives the left one, so the lines are $x=±50/3$.
+ The parameter gives $(5/2,(3 sqrt(3))/2)$, with slope $(3 sqrt(3))/5$ from the origin. The ray has slope $sqrt(3)$. Substituting $y=sqrt(3)x$ gives $(1/25+1/3)x^2=1$, so its point is $(sqrt(75/28),sqrt(225/28))$. The two points differ.
+ Here $u=3/5$ and $v=4/5$. The line $(3x)/25+(4y)/15=1$ becomes $9x+20y=75$. At the center and at $(±4,0)$ the left side is 0 or $±36$, always less than 75.
+ With $c=4$ the ratio is $sqrt(1-16/a^2)$. It tends to zero as $a$ approaches 4 from above and tends to 1 as $a$ grows. The first limit flattens the ellipse onto the focal segment. In the second, scaling both coordinates by $1/a$ gives curves approaching the unit circle.
]

= A difference of distances

Two receivers at $F_1=(-5,0)$ and $F_2=(5,0)$ record the same pulse. Assume the signal travels along straight paths at the same speed in every direction. Its later arrival at $F_1$ tells us that the path there was 6 units longer. Where could the source be?

#plate[
  #image("../art/curves-arrival.svg", width: 97%, alt: "From P on the right branch, the paths to the left and right foci have lengths 9.25 and 3.25. A pale second branch to the left represents the opposite order of arrival.")
][The difference $9.25-3.25=6$ puts $P$ on the required branch. The earlier arrival determines the side.]

Let $d_1,d_2$ denote the distances to $(-c,0)$ and $(c,0)$. A *hyperbola* is the locus $abs(d_1-d_2)=2a$ with $0<a<c$. The absolute value allows either arrival order. The triangle inequality bounds the difference by the distance $2c$ between the receivers. That explains the upper limit on $a$ for a two-branch curve.

On the horizontal axis between the foci, $d_1-d_2=(c+x)-(c-x)=2x$. The two vertices occur at $x=±a$. In the example the receivers are 10 units apart, the vertices 6 units apart.

#worked[What a clock can tell us][
  Suppose a pulse travels 12 distance units per millisecond and the arrival times differ by half a millisecond. Both paths start at the same instant, so subtracting the two travel times removes the unknown starting time. The path difference is $12 dot 0.5=6$ units.
]

A delay of a full millisecond would imply a 12-unit difference. This is impossible here. One could travel to the closer receiver and then cover the 10 units between receivers. The direct route to the farther receiver can be no longer than that detour.

== Keep track of the sign

Take the right branch $d_1-d_2=2a$. As in the string calculation, $d_1^2-d_2^2=4c x$. Division by $2a$ gives $d_1+d_2=(2c x)/a$. Solve for each distance.
$ d_1=(c x)/a+a, quad d_2=(c x)/a-a. $
From $d_1^2=(x+c)^2+y^2$ we obtain
$ (c^2/a^2-1)x^2-y^2=c^2-a^2. $
Set $b=sqrt(c^2-a^2)$ and divide by $b^2$.

#idea[The standard hyperbola][
  The two branches together satisfy
  $ x^2/a^2-y^2/b^2=1, quad c^2=a^2+b^2. $
  For the right branch $x≥a$, so $(c x)/a-a≥c-a>0$. Reversing the squares therefore recovers the two positive distances. Reflect in the vertical axis for $x≤-a$ and the opposite arrival order.
]

#worked[Find a source at a known height][
  Here $a=3,c=5$, so $b=4$. If $y=3$ then $x^2/9=1+9/16=25/16$. Both signs of $15/4$ satisfy the equation. The earlier arrival at $F_2$ selects $x=15/4$. Here $(c x)/a=25/4$. The two distances are $25/4±3$, or $9.25$ and $3.25$.
]

== Sketch the ends before the middle

For large coordinates the difference of the two squared terms stays at 1, even though each term is large. Setting their difference to zero suggests the lines $y=±(b/a)x$. To draw them, take the diagonals of the rectangle with corners $(±a,±b)$.

#plate[
  #image("../art/curves-asymptotes.svg", width: 84%, alt: "The hyperbola with vertices at plus or minus three has two slanted asymptotes through the corners of a rectangle of half-width three and half-height four.")
][The curve comes close to the diagonals far from the center. It never reaches either line at a finite point.]

#worked[Prove the approach to a line][
  In the upper right, $y=(b/a)sqrt(x^2-a^2)$. Multiply by the conjugate to express the vertical gap as
  $ b/a (x-sqrt(x^2-a^2))=(a b)/(x+sqrt(x^2-a^2)). $
  This is positive and tends to zero as $x$ grows. The line $y=(b/a)x$ is an *asymptote*. Reflection in the axes handles the other three ends.
]

To move along the right branch, put $x=a/(cos t)$ and $y=b tan t$ for $-pi/2<t<pi/2$. Dividing $cos^2 t+sin^2 t=1$ by $cos^2 t$ verifies the equation. This interval makes $x$ positive, and tangent passes through every real height once after scaling by $b$.

== The distance ratio goes above one

With $e=c/a>1$, our formula for $d_2$ becomes $d_2=e(x-a/e)$ on the right. Thus $d_2$ is $e$ times the perpendicular distance to the line $x=a/e$. On the left, reflection swaps the foci and gives $d_2=e(a/e-x)$. Both branches satisfy the same absolute distance ratio.

#plate[
  #image("../art/curves-outer-line.svg", width: 86%, alt: "A point P on the right branch lies 3.25 units from the right focus and 1.95 units from the directrix x equals nine fifths. Arrows show motion from the lower end toward the upper end.")
][The ratio $3.25/1.95=5/3$ is the eccentricity. Compare the line's position with that of the directrix for an ellipse.]

To classify all three constructions, put the focus at $(f,0)$ with $f>0$ and the directrix at $x=0$. For any ratio $e>0$ the distance test is $sqrt((x-f)^2+y^2)=e abs(x)$. Both sides are nonnegative, so squaring is reversible.
$ (1-e^2)x^2+y^2-2f x+f^2=0. $
At $e=1$ we have $y^2=2f(x-f/2)$, a parabola. Otherwise put $h=1-e^2$. Multiply by $h$ and complete the square.
$ h^2 (x-f/h)^2+h y^2=f^2 e^2. $
The right side is positive. Dividing by it gives an ellipse for $0<e<1$ and a hyperbola for $e>1$. These and the parabola are the three *conic sections*. A circle is a special ellipse with coincident foci and no finite directrix.

== What if there is a mixed term?

The curve $x y=4$ has two branches in opposite quadrants. A turn of the axes reveals its shape. Use perpendicular unit directions $((1,1))/sqrt(2)$ and $((-1,1))/sqrt(2)$. A step $u$ along the first and $v$ along the second gives
$ x=(u-v)/sqrt(2), quad y=(u+v)/sqrt(2). $

#plate[
  #image("../art/curves-turnaxes.svg", width: 91%, alt: "The graph xy equals four approaches the original coordinate axes. New axes u and v rotated 45 degrees pass through the vertices and the center.")
][The point $(2,2)$ is $(2 sqrt(2),0)$ in the rotated coordinates.]

Substitution gives $x y=(u^2-v^2)/2$, so $u^2/8-v^2/8=1$. This is a hyperbola with equal half-width and half-height in its guide rectangle. Its asymptotes are perpendicular.

#worked[The same rotation, a different curve][
  In $3x^2-2x y+3y^2=4$ use $x^2+y^2=u^2+v^2$ and the expression for $x y$. This gives $3(u^2+v^2)-(u^2-v^2)=4$, or $u^2/2+v^2=1$. The ellipse has semiaxes $sqrt(2)$ and 1, the longer one along $y=x$.
]

== Classify a quadratic carefully

For a quadratic with squared and mixed part $A x^2+B x y+C y^2$, a rotation through $theta$ means substituting
$ x=u cos theta-v sin theta, quad y=u sin theta+v cos theta. $
The coefficient of $u v$ becomes $(C-A)sin(2theta)+B cos(2theta)$. Choose $tan(2theta)=B/(A-C)$ when $A≠C$. When $A=C$ a turn of $pi/4$ works. In either case the mixed coefficient vanishes.

To see what survives, the two new squared coefficients have sum $A+C$ and difference $(A-C)cos(2theta)+B sin(2theta)$. The square of this difference plus the square of the new mixed coefficient equals $(A-C)^2+B^2$ by expansion. Since the mixed coefficient vanishes, the product of the two squared coefficients is
$ ((A+C)^2-((A-C)^2+B^2))/4=A C-B^2/4. $

#plate[
  #image("../art/curves-exceptions.svg", width: 99%, alt: "Three possible quadratic loci illustrate an ellipse, a crossing pair of lines and two parallel lines.")
][The signs of the squared terms narrow the possibilities. Linear and constant terms decide what remains.]

After rotation, complete the square in each variable that has a squared term. If the product above is positive, the two signs agree, giving an ellipse, a single point or an empty real locus. If negative, opposite signs give a hyperbola or two crossing lines. If zero and the original equation has degree two, only one square remains. A linear term in the other variable then gives a parabola. Without it, we may have two parallel lines, a repeated line or no real points.

#worked[How the constant decides][
  Compare $u^2-v^2=1$ and $u^2-v^2=0$. The first gives a two-branch hyperbola. The second factors as $(u-v)(u+v)=0$, so both diagonals appear in full. The equation $u^2-v^2=-1$ gives a hyperbola again, this time with vertices on the vertical axis.
]

#practice[
+ Find the foci and asymptotes of $x^2/16-y^2/9=1$.
+ A pulse reaches receivers at $(±6,0)$ with a path difference of 4. The left receiver hears it first. Find the equation and select the branch.
+ For $x^2/9-y^2/16=1$, find the exact vertical gap from the upper right branch to its asymptote at $x=5$.
+ Use the 45-degree rotation to classify $x^2+2x y+y^2=8$ and $x^2+2x y+y^2=8(y-x)$.
+ Two equations have the same squared coefficients, $x^2+4y^2=0$ and $x^2+4y^2=-1$. Describe both real loci. Explain the distinction using completed squares.
][
+ Here $a=4,b=3$ and $c=sqrt(16+9)=5$. The foci are $(±5,0)$ and the rectangle diagonals are $y=±(3/4)x$.
+ The data give $c=6,a=2$ and $b^2=36-4=32$. The equation is $x^2/4-y^2/32=1$. The nearer left receiver selects $x≤-2$.
+ The curve has $y=(4/3)sqrt(25-9)=16/3$ and the line has $y=20/3$. The gap is $4/3$ units.
+ The left side is $(x+y)^2=2u^2$. The first equation gives $u=±2$, two parallel lines. In the second $y-x=sqrt(2)v$, so $v=u^2/(4 sqrt(2))$, a parabola.
+ Each left side is a sum of nonnegative squares, $x^2+(2y)^2$. It vanishes only at $(0,0)$ and can never equal $-1$. Thus the first locus is a point and the second is empty.
]

= Where is the pen heading?

At time $t$ a pen is at $r(t)=(t^2,t)$. Near $t=0$ the vertical coordinate changes much faster than the horizontal one. Does a tangent line exist at the origin even though there is no finite slope?

#plate[
  #image("../art/curves-secants.svg", width: 96%, alt: "The path x equals t squared, y equals t opens to the right. Secants from the origin to nearby points approach the vertical axis. The velocity arrow points straight up.")
][The dashed segments use $h=1.5,0.82,0.34$. Divide the displacement $(h^2,h)$ by $h$ to get the average velocity $(h,1)$.]

As $h$ approaches zero from either side, $(h,1)$ tends to $(0,1)$. The velocity at zero is vertical and has length 1. Its direction supplies the tangent, even when the ratio of vertical change to horizontal change has no finite limit.

A *vector* $(u,v)$ records a horizontal step $u$ and a vertical step $v$. Its length is $sqrt(u^2+v^2)$. Adding vectors combines their components and multiplying by a number scales both steps. Subtract two positions to form the displacement from the first to the second.

== Differentiate the two coordinates

For $r(t)=(x(t),y(t))$, divide the change of position by the time step and take the limit. The vector limit uses the two ordinary derivative limits.
$ r'(t)=lim_(h→0)(r(t+h)-r(t))/h=(x'(t),y'(t)). $

#idea[Velocity, speed and tangent][
  The velocity is $r'(t)$. Its length, the *speed*, is
  $ v(t)=sqrt(x'(t)^2+y'(t)^2). $
  At a *regular* time $t_0$, the velocity is nonzero. The tangent line then consists of all points $r(t_0)+s r'(t_0)$ for real $s$. If $x'(t_0)≠0$ the slope is $(y'(t_0))/(x'(t_0))$. If $x'(t_0)=0$, regularity makes the tangent vertical.
]

#plate[
  #image("../art/curves-speed.svg", width: 97%, alt: "Equally spaced parameter marks on an ellipse lie closer together near the two ends of its major axis. Velocity arrows at the right endpoint and top have lengths two and four respectively.")
][Equal intervals of the parameter produce different distances along the ellipse.]

#worked[One orbit, two different speeds][
  For $r(t)=(4 cos t,2 sin t)$, differentiation gives $r'(t)=(-4 sin t,2 cos t)$. At $t=0$ the point is $(4,0)$, velocity $(0,2)$ and tangent $x=4$. At $t=pi/2$ the point is $(0,2)$, velocity $(-4,0)$ and tangent $y=2$.

  The speed is $sqrt(16 sin^2 t+4 cos^2 t)=sqrt(4+12 sin^2 t)$. Its minimum is 2 and its maximum is 4. The components never vanish together, so every time is regular.
]

== Change the clock, keep the trace

Use $r(u)=(u,u^2)$ for $-1≤u≤1$. Now put $u=t^3$ with $-1≤t≤1$. The new pen visits the same points in the same order but moves almost imperceptibly near zero.

#plate[
  #image("../art/curves-reclock.svg", width: 100%, alt: "Two identical parabolic arcs have marks at times minus one, minus one half, zero, one half and one. In the right panel the middle three marks cluster near the vertex.")
][Changing the clock moves the time marks. It need not change the trace.]

For a differentiable path and a differentiable change $u=g(t)$ the chain rule gives
$ d/(d t)r(g(t))=r'(g(t)) g'(t). $
If $g'(t)>0$, a nonzero velocity retains its direction and its length is multiplied by $g'(t)$. If $g'(t)<0$, the direction reverses and the speed is multiplied by $abs(g'(t))$.

#worked[What a zero velocity leaves undecided][
  The new rule $(t^3,t^6)$ has velocity $(3t^2,6t^5)$, which vanishes at zero. Yet the trace has a horizontal tangent there, visible in the original rule whose derivative at $u=0$ is $(1,0)$. A stationary instant calls for another test of the shape.
]

Take one lap of a smooth closed path of positive length. The displacement and average velocity are both zero. The distance traveled is positive, so the average speed is positive. To find the distance we will later add small contributions of speed times elapsed time.

== A point on a rolling rim

Let a wheel of radius $a$ roll right along a horizontal line without slipping. A mark begins at the contact point $O$. Use $t$ for the clockwise angle rolled, in radians. The wheel advances by the length $a t$ unwound from its rim.

#plate[
  #image("../art/curves-rolling.svg", width: 99%, alt: "A wheel has rolled right a distance a times t. Its hub H lies above the current contact C. A marked point P rotates clockwise by t from the downward radius and traces one arch.")
][The hub travels horizontally. Add the rotating displacement from the hub to obtain the marked point.]

The hub position is $(a t,a)$. The radius to the mark initially points down. After a small clockwise turn the mark lies to the left of the hub, so its relative horizontal coordinate is negative. The rotated radius is $(-a sin t,-a cos t)$. Add the two vectors to obtain the *cycloid*
$ r(t)=(a(t-sin t),a(1-cos t)). $

At $t=pi$ the point is at height $2a$. At $t=2 pi$ it returns to the ground at horizontal distance $2 pi a$ from $O$. Differentiate to find the velocity per radian of turn,
$ r'(t)=(a(1-cos t),a sin t). $
If the wheel rolls at one radian per second, this is also its velocity per second. At the top the horizontal speed is twice the hub speed. At contact both components vanish.

== Why the wheel leaves a sharp point

On either side of $t=0$ the slope away from the contact is
$ (sin t)/(1-cos t)=(cos(t/2))/(sin(t/2)). $
It grows without bound in magnitude. As $t$ increases through zero, the velocity direction approaches straight down from one side and straight up from the other. Both parts of the curve stay above the contact. This pointed reversal is a *cusp*.

#plate[
  #image("../art/curves-offsets.svg", width: 100%, alt: "A mark rotating inside the rim draws rounded arches, a mark at the rim draws cusps, and a point carried beyond the rim draws loops. Each path has a highlighted lowest point.")
][Keep the same rolling motion. Let the rotating point sit at distance $b$ from the hub, even on an imaginary extension beyond the rim.]

For this change the hub still moves as before. The position becomes $(a t-b sin t,a-b cos t)$, with velocity $(a-b cos t,b sin t)$. For $0<b<a$ the horizontal velocity is always positive. At $b=a$ it can vanish. For $b>a$ it becomes negative near zero and the path loops back.

#practice[
+ For $r(t)=(2t+1,t^2-3)$, find the point, velocity, speed and tangent line at $t=2$.
+ Find all horizontal and vertical tangents of $(3 cos t,5 sin t)$ over $0≤t<2 pi$. Check for zero velocities.
+ A path is reparametrized by $u=2-3t$. If the original velocity at $u=-1$ is $(4,-2)$, find the corresponding time and new velocity.
+ For the cycloid of radius $a$, simplify the speed per radian using half angles. Where is it greatest in the first arch?
+ Prove that the extended point with $b>a$ actually visits one point twice. Find opposite times $±u$ with $0<u<pi$ and the same coordinates. An existence argument is enough.
][
+ The point is $(5,1)$ and $r'(t)=(2,2t)$ gives $(2,4)$. Its length is $sqrt(20)=2 sqrt(5)$. The tangent slope is $4/2=2$, giving $y-1=2(x-5)$.
+ The velocity is $(-3 sin t,5 cos t)$. Its second component vanishes at $pi/2$ and $(3 pi)/2$, giving horizontal lines $y=±5$. The first vanishes at 0 and $pi$, giving vertical lines $x=±3$. The two never vanish together since their squared trigonometric factors sum to 1.
+ Solve $2-3t=-1$ for $t=1$. The derivative of the new clock is $-3$, so the new velocity is $-3(4,-2)=(-12,6)$. It points backward with triple speed.
+ Squaring the speed gives $a^2 ((1-cos t)^2+sin^2 t)=2a^2 (1-cos t)=4a^2 sin^2 (t/2)$. Take the nonnegative root $2a abs(sin(t/2))$. The maximum $2a$ is reached at $t=pi$ on the first arch.
+ The height $a-b cos t$ is even and the horizontal coordinate $f(t)=a t-b sin t$ is odd. We need $f(u)=0$. Since $f(0)=0$ and $f'(0)=a-b<0$, it is negative for small positive inputs. Yet $f(pi)=a pi>0$. Continuity gives a zero $u$ between them. Then $±u$ have horizontal coordinate zero and equal heights.
]

= A tangent without a clock

A contour is a set on which a function has one value. Take $F(x,y)=x^2+x y+y^2$. The point $P=(1,2)$ lies on the contour $F=7$. Which direction can we move through $P$ while staying on that contour?

#plate[
  #image("../art/curves-levels.svg", width: 93%, alt: "Three nested elliptical contours have values two, seven and fourteen. At P on the middle ellipse a gradient arrow crosses the tangent at a right angle.")
][The tangent gives the direction along the contour. The perpendicular arrow, drawn at half the gradient’s length, points toward increasing values.]

== Differentiate in two directions

Keep $y$ fixed and differentiate with respect to $x$. The resulting *partial derivative* is $F_x=2x+y$. Keeping $x$ fixed gives $F_y=x+2y$. At $P$ these rates are 4 and 5. The vector of the two rates,
$ nabla F=(F_x,F_y), $
is the *gradient*. A small step $(h,k)$ from $P$ changes $F$ by
$ F(1+h,2+k)-F(1,2)=4h+5k+h^2+h k+k^2. $
Shorten a step while fixing its direction. The linear part $4h+5k$ dominates unless it cancels. A tangent direction should cause exactly that cancellation.

== An equation for direction

For $a=(a_1,a_2)$ and $b=(b_1,b_2)$ the *dot product* is $a dot b=a_1 b_1+a_2 b_2$. Two nonzero vectors are perpendicular exactly when this product vanishes. Indeed, the squared length of the difference $a-b$ equals the sum of their squared lengths minus $2a dot b$. Apply the Pythagorean theorem and its converse.

If a differentiable path $r(t)=(x(t),y(t))$ follows a contour $F(x,y)=c$, differentiate the constant value along the motion. With continuous partial derivatives the chain rule gives
$ F_x x'(t)+F_y y'(t)=0. $
For our polynomial, differentiating the three terms by the product rule gives the same result. In general the two terms arise by splitting a small step into a horizontal part and a vertical part, multiplying by the corresponding rates and taking limits.

#idea[Normal and tangent at a regular point][
  Suppose $F$ has continuous partial derivatives near $P=(a,b)$ and $nabla F(P)≠(0,0)$. At $P$ the gradient is *normal* to the contour. This means perpendicular to the tangent. The tangent line has equation
  $ F_x (P)(x-a)+F_y (P)(y-b)=0. $
  The nonzero gradient guarantees a local curve. We will justify that guarantee below.
]

#worked[Through $(1,2)$ on the level 7][
  The equation $4(x-1)+5(y-2)=0$ reduces to $4x+5y=14$. One direction along the line is $(5,-4)$ because $4 dot 5+5 dot (-4)=0$. A line normal to the curve has direction $(4,5)$, so it can be written $(1,2)+s(4,5)$.

  At $(1,0)$ on the unit circle, use $F=x^2+y^2$. The gradient is $(2,0)$, giving $2(x-1)=0$. The line equation captures this vertical tangent without any division.
]

== Why a local graph exists

Suppose $F(a,b)=0$ and $F_y (a,b)>0$. Assume both partial derivatives are continuous near the point. For a different level, subtract the desired constant from $F$ first. A negative vertical derivative can be made positive by multiplying the equation by $-1$.

#plate[
  #image("../art/curves-rectangle.svg", width: 93%, alt: "The graph F equals zero crosses a small rectangle from left to right. Every vertical line in the rectangle meets the curve once, with negative values below and positive values above.")
][Choose a short vertical interval first, then narrow the width. Each vertical slice sees the same pattern of signs.]

Continuity lets us work in a small rectangle where $F_y$ stays positive. Along each vertical line $F$ increases strictly, by the mean value theorem. In the center column the value is zero at $b$, so it is negative at the bottom and positive at the top.

By continuity those two signs persist for $x$ sufficiently close to $a$. Narrow the rectangle to use only these columns. In each, the intermediate value theorem supplies a zero and strict increase gives uniqueness. Call its height $g(x)$. This constructs a graph of the contour.

Moreover, we could have chosen the top and bottom as close to $b$ as desired. For $x$ close enough to $a$, the zero lies between them. Thus $g(x)$ tends to $b$ as $x$ tends to $a$. The same argument works at each interior point of the graph.

== Find the derivative of this graph

Travel from $(a,b)$ to $(x,g(x))$ in two straight steps. The first changes only $x$, and the second only $y$. The total change in $F$ is zero.

#plate[
  #image("../art/curves-increments.svg", width: 90%, alt: "A horizontal step from a comma b to x comma b and a vertical step to x comma g of x connect two points on the contour F equals zero.")
][The mean value theorem applies separately to each step, even though most of the route leaves the contour.]

For $x≠a$ the horizontal change in $F$ is $F_x (xi,b)(x-a)$ for some intermediate $xi$. On the vertical step it is $F_y (x,eta)(g(x)-b)$ for an intermediate $eta$. For a zero-length vertical step take $eta=b$. Adding the two and solving gives
$ (g(x)-b)/(x-a)=-(F_x (xi,b))/(F_y (x,eta)). $
As $x$ tends to $a$, we have $xi→a$ and $eta→b$. By continuity the right side tends to $-(F_x (a,b))/(F_y (a,b))$, with a nonzero denominator. This proves differentiability and the tangent formula.

When $F_y=0$ but $F_x≠0$, exchange the axes. We get a local graph of $x$ as a function of $y$. Its derivative is zero at the point, giving a vertical tangent in the original axes.

== Two directions at one point

Consider $y^2=x^2 (x+1)$. At the origin both partial derivatives of $F=y^2-x^2 (x+1)$ vanish. Away from $x=0$ put $t=y/x$. The equation says $t^2=x+1$, giving the parametrization
$ r(t)=(t^2-1,t(t^2-1)). $

#plate[
  #image("../art/curves-node.svg", width: 94%, alt: "A curve loops to the left, passing twice through the origin. Its two tangents at the crossing are the diagonal lines y equals x and y equals negative x.")
][At the crossing the point alone does not tell us which way the pen is going. Time distinguishes the visits.]

Both $t=-1$ and $t=1$ give the origin. The velocity $(2t,3t^2-1)$ is $(-2,2)$ on one visit and $(2,2)$ on the other. These directions give the two distinct tangent lines $y=-x$ and $y=x$. Such an ordinary crossing of two smooth branches is a *node*.

== A zero gradient is a signal to investigate

#plate[
  #image("../art/curves-singular.svg", width: 99%, alt: "Three real zero sets with vanishing gradient at the origin show a semicubical cusp opening to the right, a smooth parabola and an isolated point.")
][The gradient test can fail for different reasons. Examine the defining equation and the trace separately.]

For $y^2=x^3$, the parametrization $(t^2,t^3)$ stops at zero. The secant slope from the origin is $t$, tending to 0 from both sides. Both branches lie to the right and share one tangent. This is a cusp.

== The equation can hide a smooth graph

For $(y-x^2)^2=0$ the gradient vanishes everywhere on the trace. Removing the repeated factor leaves $y-x^2=0$, a smooth parabola with a nonzero vertical partial derivative. For $x^2+y^2=0$, both squares must vanish. The real locus has no neighboring points at all.

#worked[Read possible tangents from low powers][
  Return to $y^2-x^2-x^3=0$. For any point with $x≠0$, write $y=m x$, where $m$ is the slope of the secant from the origin. Divide by $x^2$ to get
  $ m^2-1-x=0. $
  If the secant slopes have a finite limit as the point approaches zero, that limit must solve $m^2-1=0$. The two lower-degree terms already predict the candidates. Our parametrization showed both occur.
]

For the cusp the same substitution in $y^2-x^3=0$ gives $m^2=x$, allowing only zero as a limiting slope. To look for vertical tangents, exchange the roles of $x$ and $y$ and seek a limiting ratio $x/y=0$. In both examples the original slope stays bounded near zero, excluding a vertical direction.

This test predicts possible directions. One must still find actual points approaching along them. The last exercise explores that distinction.

#practice[
+ Find the tangent and a normal line to $x^2+2y^2=9$ at $(1,2)$.
+ Find all points on $x^2+x y+y^2=7$ with vertical tangent.
+ Differentiate $x^2 y+y^3=10$ implicitly at $(1,2)$. Explain why a graph $y=g(x)$ exists nearby.
+ For the nodal parametrization, find the tangent at $(-1,0)$. Is this another singular point of the implicit equation?
+ Compare the real loci $y^2=x^4$ and $y^2=-x^4$ near zero. Find their tangent directions where possible.
][
+ The gradient is $(2x,4y)=(2,8)$. The tangent is $2(x-1)+8(y-2)=0$, or $x+4y=9$. A normal line has direction $(1,4)$, giving $y-2=4(x-1)$.
+ Set $F_y=x+2y=0$, so $x=-2y$. Substitution gives $3y^2=7$, hence $y=±sqrt(7/3)$ with $x=-2y$. At both points $F_x=2x+y=-3y≠0$, so the tangents really are vertical.
+ Here $F_x=2x y=4$ and $F_y=x^2+3y^2=13$. The nonzero vertical partial and continuity give a local graph. Its derivative is $-4/13$.
+ At $t=0$ the velocity is $(0,-1)$, giving $x=-1$. For $F=y^2-x^3-x^2$, the gradient at $(-1,0)$ is $(-1,0)$, so this is a regular point.
+ The first factors as $(y-x^2)(y+x^2)=0$, giving two smooth branches $y=±x^2$ sharing the horizontal tangent at zero. For the second, $y^2+x^4=0$ forces both coordinates to vanish. No nonzero real secants approach this isolated point.
]

= A turning ruler

Fix one end of a ruler at the origin. Turn it through an angle $theta$ from the positive horizontal axis and mark the position $rho$ units along it. A little car moving along the ruler while it turns could draw a spiral. What would a negative position on the ruler mean?

#plate[
  #image("../art/curves-signed.svg", width: 94%, alt: "A line at angle pi over six carries two opposite arrows from O. One has radius three and the other radius negative three, measured at the same angle.")
][A negative reading puts the point on the backward extension of the ruler. Keep the angle fixed while changing the sign.]

The pair $(rho,theta)$ gives *polar coordinates*. We use radians, and allow a signed radius $rho$. The usual horizontal and vertical coordinates are
$ x=rho cos theta, quad y=rho sin theta. $
The origin is called the *pole*. Its distance from the point is $abs(rho)$. Adding $2 pi$ to the angle leaves the point unchanged. So does simultaneously negating $rho$ and adding $pi$ to the angle. At $rho=0$ every angle gives the pole.

#worked[Locate a negative radius][
  The pair $(-3,pi/6)$ represents $(-(3 sqrt(3))/2,-3/2)$ in Cartesian coordinates. With a positive radius the same point has polar coordinates $(3,(7 pi)/6)$. Begin by plotting the ray, then decide which direction to travel along it.
]

== Let distance depend on angle

The rule $rho=theta$ for $0≤theta≤4 pi$ increases the radius by 1 unit per radian. The radius grows by exactly $2 pi$ with every turn. The starting ray is visited again at distances $2 pi$ and $4 pi$.

#plate[
  #image("../art/curves-spiral.svg", width: 95%, alt: "A spiral begins at the origin and grows uniformly for two turns. It crosses the horizontal axis at successive distances pi, two pi, three pi and four pi.")
][The faint circles mark equal increases in radius. The spiral cuts the horizontal axis on alternating sides of the pole.]

To sketch a polar graph, mark zeros of $rho$, turns where its sign changes, and angles of largest and smallest radius. Look for repetitions before extending the angle interval. The period of $rho$ alone can be misleading because the direction also rotates.

== A growing and shrinking radius can draw a circle

For $rho=4 cos theta$, multiplication by $rho$ produces two familiar Cartesian expressions.
$ rho^2=4 rho cos theta, quad x^2+y^2=4x, $
$ (x-2)^2+y^2=4. $
This is a circle of radius 2 with center $C=(2,0)$. To see how much of it we visit, translate the coordinates by the center and use double angles.
$ x-2=4 cos^2 theta-2=2 cos(2theta), $
$ y=4 cos theta sin theta=2 sin(2theta). $

#plate[
  #image("../art/curves-polar-circle.svg", width: 95%, alt: "A circle through the pole O has center C at two comma zero. A ray OP at angle theta gives a radius CP with direction two theta.")
][The ruler turns once while the centered radius turns twice. A half turn of the ruler is enough for the whole circle.]

At $theta=pi/2$ we pass through the pole. For $pi/2<theta<pi$ the radius is negative and the point traces the lower half of the circle. At $theta=pi$ the pen reaches $(4,0)$ again. Continuing to $2 pi$ traces the circle a second time.

== More than one visit to the pole

For $rho=2 cos(3theta)$, the zeros satisfy $3theta=pi/2+k pi$. Start at $theta=-pi/6$ and trace between consecutive zeros. The first interval, $[-pi/6,pi/6]$, uses nonnegative radii and draws one petal facing right.

#plate[
  #table(
    columns: (1.02fr, .7fr, 1.2fr, 1.7fr),
    align: center + horizon,
    inset: 5.2pt, stroke: (x: none, y: .5pt + rulecolor),
    fill: (_, row) => if row == 0 { wash },
    table.header([Petal], [$rho$ sign], [Middle angle], [Tip coordinates]),
    [First], [$+$], [$0$], [$(2,0)$],
    [Second], [$-$], [$pi/3$], [$(-1,-sqrt(3))$],
    [Third], [$+$], [$(2 pi)/3$], [$(-1,sqrt(3))$],
  )
][The sign describes the interior of each interval. All six ends of the three petal paths meet at the pole.]

Before turning the page, mark the three tips. For each one decide whether the path departs the pole in an upward or downward direction. Use an angle just inside the interval to check.

#plate[
  #image("../art/curves-rose.svg", width: 98%, alt: "A three-petal rose has a first petal pointing right, a second pointing down and left, and a third pointing up and left. Dashed lines through the pole indicate the slanted tangent directions.")
][The first two departures point down. The third points up. The second heads left because its radius is negative.]

On $[pi/6,pi/2]$, the magnitude peaks at $theta=pi/3$ with $rho=-2$. Its tip lies in direction $(4 pi)/3$. On $[pi/2,(5 pi)/6]$ the positive maximum occurs at $(2 pi)/3$. These angular sectors do not overlap away from the pole.

The three petals use an angle interval of length $pi$. Replacing $theta$ by $theta+pi$ changes $cos(3theta)$ to its negative and reverses the ruler. These two effects cancel, so the path now repeats. Counting petals by counting all the intervals in a $2 pi$ sweep would double the answer.

== Tangents in polar coordinates

For a differentiable radial function $rho(theta)$, use the product rule on the Cartesian coordinates.
$ x'=rho' cos theta-rho sin theta, $
$ y'=rho' sin theta+rho cos theta. $
On squaring and adding, the cross terms cancel and both squared coefficients multiply $sin^2 theta+cos^2 theta$. Thus the speed per radian is $sqrt((rho')^2+rho^2)$.

#worked[Three lines through a single point][
  Whenever $rho=0$ but $rho'≠0$, the velocity is $rho'(cos theta,sin theta)$. The tangent runs along the ruler at that instant.

  For our rose, $rho'=-6 sin(3theta)$ is $±6$ at every zero of $rho$. The three distinct tangent lines at the pole have angles $pi/6,pi/2,(5 pi)/6$ up to half turns. Each visit is regular even though all three lines meet at one point.
]

== Where do two polar graphs meet?

#plate[
  #image("../art/curves-two-poles.svg", width: 90%, alt: "The circles with polar equations two cosine theta and two sine theta intersect at O and at P with Cartesian coordinates one comma one.")
][The two curves reach $P$ at the same angle. Their visits to the pole occur at different angles.]

Equating $2 cos theta=2 sin theta$ gives $theta=pi/4$ and $(5 pi)/4$ during one turn. Both produce $(1,1)$, the same intersection. Yet the first circle also reaches the pole at $pi/2$ and the second reaches it at 0. Checking the pole separately finds the missing intersection.

For a complete check, the Cartesian equations are $x^2+y^2=2x$ and $x^2+y^2=2y$. Hence $x=y$ and $2x^2=2x$, giving exactly the two observed points. Away from the pole, compare equal radii at angles differing by $2k pi$ and opposite radii at angles differing by $(2k+1)pi$, for any integer $k$. Keep both angles in their allowed intervals.

#practice[
+ Convert $(-4,(3 pi)/4)$ to Cartesian coordinates. Give an equivalent polar pair with positive radius.
+ Express $rho=6 sin theta$ as a Cartesian circle. Find an angle interval that draws it once.
+ For $rho=1+cos theta$, find all visits to the pole on $[0,2 pi)$. Does the first derivative give a tangent direction there?
+ Find the tangent slope of $rho=theta$ at $theta=pi/2$.
+ How many petals does $rho=3 cos(2theta)$ have? Identify their tip directions and explain why the interval of length $pi$ used for the earlier rose would miss part of this trace.
][
+ The point is $(2 sqrt(2),-2 sqrt(2))$. Adding $pi$ to the angle and changing the sign gives $(4,(7 pi)/4)$.
+ Multiplying by $rho$ gives $x^2+y^2=6y$, or $x^2+(y-3)^2=9$. Here $x=3 sin(2theta)$ and $y-3=-3 cos(2theta)$. The centered angle goes through a full turn on $[0,pi]$.
+ Only at $pi$ is $rho=0$. There $rho'=0$ too, so the velocity gives no direction. Secant slopes $tan theta→0$ reveal a horizontal tangent.
+ At $pi/2$ we have $rho=pi/2$ and $rho'=1$. The coordinate derivatives are $x'=-pi/2$ and $y'=1$. Thus the slope is $-2/pi$.
+ The zeros $theta=pi/4+k pi/2$ enclose four petals. At successive quarter turns from zero, radii $3,-3,3,-3$ give tips right, down, left and up. After $pi$ the radius repeats but the ruler reverses, giving opposite points.
]

= Add short journeys to measure length

A semicircle of radius 1 has length $pi$. Suppose we can measure only straight distances. A first estimate is the 2 units between the endpoints. A second estimate goes through the top and has length $2 sqrt(2)$. How should we refine the measurement?

#plate[
  #image("../art/curves-polygons.svg", width: 100%, alt: "A semicircle is approximated successively by two, four and eight chords. The polygonal paths lie progressively closer to the arc.")
][Adding an intermediate point replaces one segment by two. The triangle inequality says the total can only grow or stay fixed.]

For $n$ equal angle steps the central angle of each chord is $pi/n$. Halve its isosceles triangle to get chord length $2 sin(pi/(2n))$. With 2, 4 and 8 chords the totals are about $2.828,3.061,3.121$. The limit of $2n sin(pi/(2n))$ is $pi$ since $(sin u)/u→1$ as $u→0$ in radians.

== A definition that counts each visit

For a continuous path $r$ on $[a,b]$, choose times $a=t_0<t_1<dots<t_n=b$. Add the lengths of the successive displacements, written using $norm(w)$ for the length of a vector $w$.
$ L_P=sum_(i=1)^n norm(r(t_i)-r(t_(i-1))). $
The *length* is the least upper bound of all totals $L_P$, or infinity if they are unbounded. A path of finite length is *rectifiable*. Time order matters. A pen that goes 3 units along a line and returns covers 6 units, even though its two endpoints coincide.

== From chords to an integral

Assume $r(t)=(x(t),y(t))$ has continuous first derivatives on a closed, bounded time interval. Look at one piece between times $u$ and $v$, writing $Delta t=v-u$.

#plate[
  #image("../art/curves-chord.svg", width: 91%, alt: "Successive points along a smooth path are joined by dashed chords. One chord from r of u to r of v is highlighted, with horizontal and vertical changes labeled delta x and delta y.")
][The chord has length $sqrt((Delta x)^2+(Delta y)^2)$. Apply the mean value theorem to each leg.]

There are times $xi,eta$ inside this short interval with $Delta x=x'(xi)Delta t$ and $Delta y=y'(eta)Delta t$. Thus the chord length is
$ sqrt(x'(xi)^2+y'(eta)^2) Delta t. $
The two intermediate times may differ. To justify using a single speed, compare $(x'(xi),y'(eta))$ with $(x'(u),y'(u))$.

Continuous functions on a closed, bounded interval are uniformly continuous. Here that means for any $epsilon>0$ we may choose a single positive step size small enough that on *every* shorter interval each derivative varies by less than $epsilon$. The two vectors then differ by a vector of length at most $sqrt(2) epsilon$.

By the triangle inequality, changing a vector by that amount changes its length by at most the same amount. The error in replacing one chord length by $norm(r'(u))Delta t$ is therefore at most $sqrt(2) epsilon Delta t$. Summing gives a total error at most $sqrt(2) epsilon(b-a)$, which can be made as small as desired.

The sums of speed times time steps converge to the integral of speed. So do the chord totals as the largest time step tends to zero. Every fixed division can be refined this way without decreasing its total. Therefore the integral bounds every total from above, and fine divisions come arbitrarily close to it. This proves the length formula.

#idea[Arc length][
  For a path with continuous first derivatives,
  $ L=integral_a^b norm(r'(t)) dif t
    =integral_a^b sqrt(x'(t)^2+y'(t)^2) dif t. $
]

For finitely many smooth pieces, compute and add the lengths separately. Zero speed at an instant causes no problem for the integral.

== A graph with a convenient square root

For a graph $y=f(x)$, take $x$ as parameter. The velocity is $(1,f'(x))$, giving speed $sqrt(1+(f'(x))^2)$ per unit of horizontal change.

#plate[
  #image("../art/curves-graph-length.svg", width: 91%, alt: "The graph of two thirds x to the three halves from zero to three curves below the chord joining its endpoints, the origin and three comma two root three.")
][An increasing curve can have nearly the same length as its chord. The chord supplies a useful lower bound.]

#worked[Integrate along the graph][
  For $f(x)=2/3 x^(3/2)$ on $[0,3]$ the derivative is $sqrt(x)$. Thus
  $ L=integral_0^3 sqrt(1+x) dif x=2/3 (4^(3/2)-1)=14/3. $
  The chord has length $sqrt(3^2+(2 sqrt(3))^2)=sqrt(21)≈4.583$. The arc is a little longer, about $4.667$ units.
]

== A clock that measures distance

Define $s(t)$ as the length traveled from time $a$ to time $t$. By the fundamental theorem of calculus, $s'(t)=norm(r'(t))$. If the speed is always positive, $s$ increases strictly and has an inverse clock $t=t(s)$. The reparametrized curve has velocity $(r'(t))/(s'(t))$ by the chain rule and the derivative of an inverse. Its speed is exactly 1. This is called *arc-length parametrization*.

== Put equal marks on an arch

For a cycloid arch with generating radius $a$, speed per radian is $2a sin(t/2)$ on $0≤t≤2 pi$. Integration from 0 to $t$ gives
$ s(t)=integral_0^t 2a sin(u/2) dif u=4a(1-cos(t/2)). $

#plate[
  #image("../art/curves-archlength.svg", width: 99%, alt: "A cycloid arch above a base of length two pi a has five marked positions at equal distances zero, two a, four a, six a and eight a. Hollow circles show the different positions after angle increments of pi over two.")
][Solid dots divide the arch into four equal lengths. The two hollow circles show the earlier and later quarter turns of the wheel.]

The whole arch has length $s(2 pi)=8a$. For one quarter of the length set $s=2a$. This gives $cos(t/2)=1/2$ and $t=(2 pi)/3$. More than a quarter of a turn has elapsed. The pen starts slowly near a cusp.

For the cycloid the inverse clock $t=2 arccos(1-s/(4a))$ works for positions along the whole arch. Its derivative becomes unbounded at the endpoints because the original speed is zero there. The unit-speed argument above applies on the open arch.

== Infinitely many turns, finite length

In polar coordinates, the velocity formula gives speed $sqrt(rho^2+(rho')^2)$ per radian. Consider $rho=e^(theta/4)$ for $theta≤0$. Its radius tends to zero as the angle runs back through more and more turns. Can a finite string cover the spiral all the way toward its center?

#plate[
  #image("../art/curves-log-spiral.svg", width: 89%, alt: "An exponential spiral winds outward counterclockwise toward one comma zero. The points at angles minus pi and minus two pi lie successively closer to the origin.")
][Moving one turn inward multiplies every radius by $e^(-pi/2)$. Only the outer turns can be distinguished at this scale.]

#worked[Measure a finite piece first][
  Since $rho'=rho/4$, the speed is $(sqrt(17)/4)e^(theta/4)$. For a positive cutoff $M$, the length from $-M$ to 0 is
  $ integral_(-M)^0 sqrt(17)/4 e^(theta/4) dif theta
    =sqrt(17)(1-e^(-M/4)). $
  Let $M$ grow. The exponential on the right tends to zero. The entire spiral has finite length $sqrt(17)$, even though no finite number of its turns reaches the origin.
]

#practice[
+ A pen follows $(3t,4t)$ on $[-1,2]$. Find the length by speed and independently by endpoint distance.
+ On $0≤t≤2$ a pen follows $((t-1)^2,0)$. Compare the total length, the length of the trace counted once and the endpoint distance.
+ For $r(t)=(2 cos t,2 sin t)$ on $[0,pi]$, express the point directly in terms of distance $s$ from its start. Verify unit speed.
+ Find the length of one full circuit of $(a cos^3 t,a sin^3 t)$ with $a>0$. Use symmetry after finding the speed.
+ In the spiral above, what fraction of the total length lies inward of the point at angle $-2 pi$? What fraction lies along the outermost turn?
][
+ The constant velocity $(3,4)$ has length 5. The duration is 3, giving length 15. The endpoint displacement is $(9,12)$, also of length 15 because the motion is straight with no reversal.
+ The speed is $2 abs(t-1)$, whose integral is 1 on each side of $t=1$. The total is 2. The trace is the segment from 0 to 1 on the horizontal axis, of length 1. Both endpoints equal $(1,0)$, so their distance is zero.
+ The speed per radian is 2, so $s=2t$ and the new rule is $(2 cos(s/2),2 sin(s/2))$ for $0≤s≤2 pi$. Differentiating gives $(-sin(s/2),cos(s/2))$, of length 1.
+ The velocity is $3a(-cos^2 t sin t,sin^2 t cos t)$. Factoring the squared speed gives $9a^2 sin^2 t cos^2 t$, so the speed is $3a abs(sin t cos t)$. One quadrant has length $3a integral_0^(pi/2) sin t cos t dif t=3a/2$. Four congruent pieces give $6a$.
+ Set $M=2 pi$ in the finite length formula. The outermost turn takes fraction $1-e^(-pi/2)$ of the total. The remaining inward part accounts for fraction $e^(-pi/2)$, about $0.208$.
]

= Which region did the pen enclose?

Cut a circular sector of radius $r$ and small angle $Delta theta$ in radians. Its area is $1/2 r^2 Delta theta$. Now let the radius vary as the ruler turns. A single sector will no longer fit exactly. Can we bound the error?

#plate[
  #image("../art/curves-wedges.svg", width: 99%, alt: "The region swept by an increasing radius in a quarter turn is approximated by four sectors. Taking the smallest radius in each interval underestimates the area. Taking the largest overestimates it.")
][Keep the same angle divisions and change which radius sets the edge of each sector.]

Suppose $rho(theta)$ is continuous and nonnegative for $alpha≤theta≤beta$, with $beta-alpha≤2 pi$. Shade every ray from the pole out to that radius. Divide the angle interval into small pieces. On each, a sector using the minimum radius lies inside the region. A sector using the maximum covers it.

The lower and upper area sums are precisely the lower and upper sums for $1/2 rho^2$. Continuity makes both converge to the same integral. Since the angular pieces have disjoint interiors, their areas add.

#idea[Area by rays][
  For a single sweep as above,
  $ K=1/2 integral_alpha^beta rho(theta)^2 dif theta. $
  Between outer and inner radii, subtract the squares inside the integral. If the radius can be negative, first determine the actual directions and how often each piece is swept.
]

== One petal, then the whole flower

A petal of $rho=2 cos(3theta)$ runs from $-pi/6$ to $pi/6$ with nonnegative radius. The other two are rotations of it and their interiors are disjoint.

#plate[
  #image("../art/curves-petal-area.svg", width: 95%, alt: "A shaded right-facing petal begins and ends at the pole. Its angular limits are minus pi over six and pi over six. Two nearby radii mark a narrow area element.")
][Each direction between the dashed lines contributes one radius. The largest radius is 2.]

#worked[Integrate a squared cosine][
  Use $2 cos^2 u=1+cos(2u)$ to rewrite the area of a single petal.
  $ K=1/2 integral_(-pi/6)^(pi/6) 4 cos^2 (3theta) dif theta $
  $ =integral_(-pi/6)^(pi/6) (1+cos(6theta)) dif theta=pi/3. $
  The cosine term integrates to $(sin(6theta))/6$, zero at both limits. Thus the three petals have total area $pi$.
]

What if we integrated from 0 to $2 pi$ at once? The result would be $2 pi$. The squared radius erases the sign, and the second half of the parameter interval repeats every petal. Determine the tracing interval before you integrate.

== A boundary that changes its rule

Find the common area of the disks bounded by $rho=2 sin theta$ and $rho=2 cos theta$. The first disk lies above the horizontal axis. The second lies to the right of the vertical axis. The overlap sits in the first quadrant.

#plate[
  #image("../art/curves-lens.svg", width: 88%, alt: "Two overlapping disks meet at the pole and at P with coordinates one comma one. A ray from the pole to P separates the overlap into two equal pieces. Different arcs bound the two pieces.")
][Stop at the nearer arc on each ray. The circle centered at $(1,0)$ supplies the upper arc of the lens, and the circle centered at $(0,1)$ supplies the lower one.]

For $0≤theta≤pi/4$, sine is the smaller ratio. For $pi/4≤theta≤pi/2$, cosine is smaller. Reflection in the diagonal exchanges the regions, so integrate the first part and double it.
$ K=2 dot 1/2 integral_0^(pi/4) (2 sin theta)^2 dif theta $
$ =integral_0^(pi/4) 2(1-cos(2theta)) dif theta=pi/2-1. $

The result is about $0.571$ square units. One check uses circles. Each half of the lens is a quarter disk of radius 1 with a right triangle of legs 1 and 1 removed. This gives $2(pi/4-1/2)$, the same result.

== Let the boundary carry the calculation

A region between continuous graphs $L(x)≤U(x)$ on $[a,b]$ has area
$ K=integral_a^b (U(x)-L(x)) dif x. $
Imagine traveling once around the boundary counterclockwise, so the interior stays to your left.

#plate[
  #image("../art/curves-slices.svg", width: 96%, alt: "On a closed oval, the upper branch is traversed to the left and the lower branch to the right. A vertical strip joins the two branches between the extreme horizontal coordinates a and b.")
][A rightward step has positive horizontal change. A leftward step has negative horizontal change.]

The lower boundary contributes $integral_a^b L(x) dif x$ to the integral of height times horizontal change. The upper returns from $b$ to $a$ and contributes $-integral_a^b U(x) dif x$. Vertical joining segments contribute zero. The negative of their sum is the area. Thus for a piecewise smooth, counterclockwise parametrization on $[u,v]$,
$ K=-integral_u^v y(t) x'(t) dif t. $

For a piecewise smooth closed path, the product $x y$ has the same value at both ends. The integral of its derivative $x' y+x y'$ is therefore zero. It follows that $integral_u^v x y' dif t$ gives the same area. Average the two forms to obtain
$ K=1/2 integral_u^v (x y'-y x') dif t. $
This argument also works for a region cut into finitely many pieces of this kind. Integrals on shared cuts cancel because the adjoining pieces traverse them in opposite directions.

== Orientation matters

#worked[Area of an ellipse][
  Take $x=a cos t,y=b sin t$ with $0≤t≤2 pi$ and $a,b>0$. This travels once counterclockwise. The expression $x y'-y x'$ is $a b(cos^2 t+sin^2 t)=a b$. Its integral divided by 2 gives $pi a b$. If $a=b$, we recover the disk area.
]

Reverse the travel direction and the boundary integral reverses sign. A path with several loops may therefore have signed area zero while surrounding visible regions.

#plate[
  #image("../art/curves-eight.svg", width: 99%, alt: "A figure eight has arrows moving clockwise on its right loop and counterclockwise on its left. The right loop contributes negative signed area and the left contributes positive signed area.")
][Follow the arrows from the crossing. The two loops have equal sizes and opposite orientations.]

Let $x=sin t$ and $y=sin(2t)$ for $0≤t≤2 pi$. The first loop lies to the right, with $0≤t≤pi$. Its signed area is
$ -integral_0^pi y x' dif t
  =-integral_0^pi 2 sin t cos^2 t dif t=-4/3. $
For the last step use the antiderivative $2/3 cos^3 t$ of the negative integrand. The next loop is the mirror image across the vertical axis, contributing $4/3$. The signed total is zero. The geometric area of the two interiors is $4/3+4/3=8/3$.

#practice[
+ Find the area enclosed by $rho=1+cos theta$ for one full turn. Explain why a single sweep works.
+ Find the area of one petal of $rho=3 cos(2theta)$ and then the total over the four petals.
+ Find the area inside $rho=2 cos theta$ and outside the unit circle. Start by locating the limiting rays.
+ A closed path is given by $x=2 cos t$, $y=-3 sin t$ for $0≤t≤2 pi$. Compute its signed and geometric areas.
+ Find the area between one cycloid arch $(a(t-sin t),a(1-cos t))$ and its horizontal base. Explain the sign of the integral you use.
][
+ The radius is nonnegative and each direction occurs once apart from endpoints. Expand the square. The integral of 1 over the turn is $2 pi$, of $2 cos theta$ is 0, and of $cos^2 theta$ is $pi$. Halving their sum gives $(3 pi)/2$.
+ The right petal uses $-pi/4≤theta≤pi/4$. Its area is $(9/2) integral_(-pi/4)^(pi/4) cos^2 (2theta) dif theta$. The double-angle identity leaves half the interval length inside the integral, giving $9 pi/8$ per petal and $9 pi/2$ in total.
+ The outer radius exceeds 1 when $-pi/3<theta<pi/3$. The area is $1/2 integral_(-pi/3)^(pi/3) (4 cos^2 theta-1) dif theta$. By symmetry this equals $integral_0^(pi/3) (1+2 cos(2theta)) dif theta=pi/3+sqrt(3)/2$.
+ At $t=0$ the point $(2,0)$ moves downward, giving clockwise orientation. The integrand $x y'-y x'$ equals $-6$. Its integral divided by 2 is $-6 pi$, so the geometric area is $6 pi$.
+ Along the arch $x'=a(1-cos t)≥0$ and the base is at height zero. Integrate height times rightward change, $integral_0^(2 pi) y x' dif t=a^2 integral_0^(2 pi) (1-2 cos t+cos^2 t) dif t$. The terms give $2 pi,0,pi$ respectively. The area is $3 pi a^2$. Closing from right to left along the base would give clockwise travel, explaining why the geometric area here uses the positive integral.
]

= How fast does the tangent turn?

Walk $pi/2$ units around a circle of radius 1. Your heading changes by a right angle. Walk the same distance around a circle of radius 2 and the heading changes by only half as much. There is a way to measure this difference even on paths that are never circular.

#plate[
  #image("../art/curves-equal-arcs.svg", width: 99%, alt: "Arcs of the same length pi over two lie on circles of radii one and two. Tangent arrows at the ends show direction changes of ninety and forty-five degrees.")
][The tangent stays perpendicular to the radius. It turns through the same angle as the radius.]

Let $s$ measure distance along the path and let $phi$ be the direction angle of the forward tangent. Choose the angle continuously over the piece being studied. A heading passing from $359 degree$ to $361 degree$ has changed by two degrees. A jump back to $1 degree$ in the record would obscure the change.

#idea[Signed curvature][
  Measure $phi$ in radians. On a twice continuously differentiable regular path, define the *signed curvature*
  $ kappa=(dif phi)/(dif s). $
  Positive curvature means turning left. Negative curvature means turning right. The magnitude is independent of travel direction. Its units are inverse length.
]

For a circle of radius $R$ traveled counterclockwise, $s$ increases by $R$ times the angle turned. Thus $kappa=1/R$ everywhere. A straight line keeps a fixed tangent and has $kappa=0$.

== Work with an ordinary clock

Work directly with $x(t)$ and $y(t)$. Write $v=(dif s)/(dif t)=sqrt((x')^2+(y')^2)>0$ for speed. The unit tangent and the leftward unit normal are
$ T=(cos phi,sin phi), quad N=(-sin phi,cos phi). $

#plate[
  #image("../art/curves-tangent-angle.svg", width: 96%, alt: "At P on a path the forward unit tangent T makes angle phi with the horizontal. The unit normal N points a quarter turn to the left.")
][Turning $T$ through a positive right angle gives $N$. A left turn carries $T$ toward $N$.]

Differentiate $x'=v cos phi$ and $y'=v sin phi$, the components of $r'=v T$.
$ x''=v' cos phi-v phi' sin phi, $
$ y''=v' sin phi+v phi' cos phi. $
Multiply the second by $x'$, the first by $y'$, and subtract. The $v'$ terms cancel and $x' y''-y' x''=v^2 phi'$. Dividing $phi'$ by $v$ converts turning per unit time into turning per unit length.

#idea[Curvature from derivatives][
  For a twice continuously differentiable regular path,
  $ kappa=(x' y''-y' x'')/((x')^2+(y')^2)^(3/2). $
  For $y=f(x)$ use increasing $x$ as the parameter to obtain
  $ kappa=(f''(x))/(1+(f'(x))^2)^(3/2). $
]

== Does zero curvature mean a change of bend?

For $y=x^3$, we have $f'=3x^2$ and $f''=6x$. The denominator of the graph formula is positive. Thus the curve turns right for $x<0$ and left for $x>0$. The origin is an *inflection point*, where the sense of bending changes.

#plate[
  #image("../art/curves-inflection.svg", width: 99%, alt: "The graph of x cubed has negative curvature to the left of zero and positive to the right. The graph of x to the fourth has positive curvature on each side of zero.")
][Both tangents at the origin are horizontal. Only one curve changes its sense of turning.]

For $y=x^4$, the second derivative $12x^2$ vanishes at zero but is positive on both sides. The curve momentarily stops turning without reversing its turn. To classify an inflection, test the sign on both sides.

#worked[Speed up without changing the path][
  Let $r(t)=(R cos(3t),R sin(3t))$ with $R>0$. Then $x'=-3R sin(3t)$ and $y'=3R cos(3t)$. The second derivatives are $-9R cos(3t)$ and $-9R sin(3t)$. Thus the numerator is
  $ 27 R^2 (sin^2 (3t)+cos^2 (3t))=27 R^2. $
  The denominator is $(3R)^3=27R^3$. The result $1/R$ agrees with the geometric calculation. Relative to angle $t$, speed and turning rate both triple.
]

== A circle that fits the bend

At a point $P$ with $kappa≠0$, the circle of radius $1/abs(kappa)$ centered at
$ C=P+1/kappa N $
has the same tangent and signed curvature when traveled in the matching direction. It is called the *osculating circle*. A negative sign moves the center to the right of the forward tangent. Reversing travel reverses both $N$ and $kappa$, so the center stays fixed.

#plate[
  #image("../art/curves-contact.svg", width: 93%, alt: "The upward parabola y equals x squared over two and the lower arc of a unit circle centered at zero comma one share the vertex P, tangent and curvature. The dashed circle and solid parabola separate away from P.")
][Near $P$ the distance between the dashed arc and the parabola is much smaller than their heights above the tangent.]

#worked[Compare the two heights near zero][
  For $y=x^2/2$ the curvature at zero is 1, so $C=(0,1)$ and the lower part of the circle is $y=1-sqrt(1-x^2)$. Rationalizing twice gives
  $ 1-sqrt(1-x^2)-x^2/2=x^4/(2(1+sqrt(1-x^2))^2). $
  The discrepancy scales like $x^4/8$ near zero. At $x=0.1$ the parabola is $0.005$ above its tangent, while the circle is only about $0.0000126$ above the parabola.
]

== The tight ends of an ellipse

For $x=a cos t$ and $y=b sin t$, where $a>b>0$, the numerator of the curvature formula is $a b(sin^2 t+cos^2 t)=a b$. The denominator varies with speed.
$ kappa=(a b)/(a^2 sin^2 t+b^2 cos^2 t)^(3/2). $
The quantity inside the power is $b^2+(a^2-b^2) sin^2 t$. It is smallest at the ends of the major axis, so these ends have the greatest curvature, $a/b^2$. At the minor-axis ends the curvature is $b/a^2$.

#plate[
  #image("../art/curves-ellipse-bend.svg", width: 99%, alt: "Two copies of the ellipse with semiaxes four and three show osculating circles of radius nine fourths at the right endpoint and sixteen thirds at the top.")
][The sharper end has the smaller circle. Near the broad top, the circle bows so gently that much of it lies outside the ellipse.]

== Where do the centers travel?

An osculating circle at one point describes a small part of a curve. Following all the centers produces another curve, called the *evolute*. For the parabola $r(u)=(u,u^2/2)$ the unit left normal and curvature are
$ N=((-u,1))/sqrt(1+u^2), quad kappa=1/(1+u^2)^(3/2). $
Thus the center is
$ C(u)=(u,u^2/2)+(1+u^2)(-u,1)=(-u^3,1+3/2 u^2). $

#worked[Find two centers before plotting][
  At $u=0$ this gives the familiar center $(0,1)$. At $u=1$ the point on the parabola is $(1,1/2)$ and its center lies at $(-1,5/2)$. The displacement $(-2,2)$ has dot product zero with the tangent direction $(1,1)$, and its length is $2 sqrt(2)$.
]

#plate[
  #image("../art/curves-centers.svg", width: 88%, alt: "Dashed normals join several points on the parabola to their centers of curvature. The locus of the centers has two arms that meet in a cusp at zero comma one.")
][The center marked $C$ belongs to the point $P$ across the vertical axis. Its distance from $P$ is the radius of curvature there.]

Both derivatives of the center coordinates vanish at $u=0$. Eliminate $u$ to obtain $27 x^2=8(y-1)^3$. The evolute has a cusp at $(0,1)$ even though the original parabola is everywhere regular.

#practice[
+ Travel toward increasing $x$ on $y=x^2/2$. Find the signed curvature at $x=-2$. Use the unit normal to locate the center of curvature.
+ A circle of radius 6 is traveled clockwise. Give the signed curvature, then verify it with a parametrization.
+ For $(5 cos t,2 sin t)$, find the greatest and least radii of curvature. Identify the points where they occur.
+ Show directly from the curvature formula that multiplying both coordinates by the same positive scale factor $lambda$ divides curvature by $lambda$.
+ A pen has velocity $v T$, with $v>0$. Prove its acceleration is $v' T+v^2 kappa N$. If it moves at constant speed 3 along a circle of radius 2, what is the magnitude and direction of the acceleration?
][
+ The graph has $f'=-2$ and $f''=1$ there, so $kappa=1/(5 sqrt(5))$. The left normal is $((2,1))/sqrt(5)$. Move $5 sqrt(5)$ units along it from $(-2,2)$ to reach $(8,7)$.
+ Clockwise travel gives $-1/6$. Choose $(6 cos t,-6 sin t)$. The numerator is $-36 sin^2 t-36 cos^2 t=-36$ and the speed cubed is $6^3=216$, giving $-1/6$.
+ At $(±5,0)$ the curvature is $5/4$, giving the least radius $4/5$. At $(0,±2)$ it is $2/25$, giving the greatest radius $25/2$. These are the extremes because the squared speed lies between 4 and 25.
+ Each first and second derivative is multiplied by $lambda$. The numerator gains a factor $lambda^2$. The denominator is the speed cubed and gains $lambda^3$. Their ratio therefore gains the factor $1/lambda$.
+ Differentiate $T=(cos phi,sin phi)$ to get $T'=phi' N$. Since $phi'=v kappa$, the product rule gives $(v T)'=v' T+v^2 kappa N$. At constant speed the first term vanishes. The second points toward the center with magnitude $3^2/2=4.5$ units of length per squared time unit.
]

= Draw a curve with straight steps

Here is a construction for a drawing program, a ruler or a pair of dividers. Mark three points. Travel the same fraction of the way along each of the two connecting segments. Now join the two moving marks and travel that fraction along the new segment. As the fraction varies, what will the final mark draw?

== The one operation we need

For positions $A$ and $B$ write
$ L(A,B,t)=A+t(B-A)=(1-t)A+t B. $
At $t=0$ this gives $A$ and at $t=1$ it gives $B$. For $0≤t≤1$ the result lies on the segment. We call this *linear interpolation*. Work coordinate by coordinate.

#plate[
  #image("../art/curves-interpolation.svg", width: 96%, alt: "The segment between minus one comma one and five comma three is divided into quarters. The first quarter point has coordinates one half and one and a half.")
][The fraction of the segment traveled is measured from the first point. Reversing the order changes the fraction to $1-t$.]

#worked[One quarter from the start][
  Let $A=(-1,1)$ and $B=(5,3)$. Then $B-A=(6,2)$. At $t=1/4$ the displacement is $(3/2,1/2)$. Adding this to $A$ gives $Q=(1/2,3/2)$.

  Interpolating the other way with $t=3/4$ gives $B+3/4 (A-B)=(5,3)+3/4 (-6,-2)$, the same point.
]

== Three control points make a quadratic

Name the three original points $P_0,P_1,P_2$. Form $Q_0=L(P_0,P_1,t)$ and $Q_1=L(P_1,P_2,t)$. The last interpolation gives $B(t)=L(Q_0,Q_1,t)$. Substituting the first two expressions yields
$ B(t)=(1-t)^2 P_0+2(1-t)t P_1+t^2 P_2. $
This is a *quadratic Bézier curve*. The middle control point influences the shape. The pen generally passes only through the two end controls.

#plate[
  #image("../art/curves-quadratic.svg", width: 94%, alt: "In a triangular control polygon with vertices P zero, P one and P two, Q zero and Q one lie halfway along the two edges. B is their midpoint and lies on the quadratic curve.")
][At $t=1/2$ every construction step takes a midpoint. The line through $Q_0,Q_1$ is tangent at $B$.]

#worked[Build a point and a tangent][
  Let $P_0=(0,0)$, $P_1=(2,4)$ and $P_2=(6,0)$. At $t=1/2$, the middle row is $Q_0=(1,2)$ and $Q_1=(4,2)$, giving $B=(5/2,2)$. The expanded path is
  $ B(t)=(4t+2t^2,8t(1-t)). $
  Its velocity at $1/2$ is $(6,0)$, parallel to the middle row.
]

In general, differentiation gives $B'(t)=2((1-t)(P_1-P_0)+t(P_2-P_1))=2(Q_1-Q_0)$. Thus the last segment in the construction gives the tangent direction whenever its endpoints are distinct.

== Four controls and a cubic

With $P_0,P_1,P_2,P_3$ in order, build one more row. First form $Q_0,Q_1,Q_2$ on successive edges, next $R_0,R_1$ on the two new edges, and finally $B$ on the last edge. Always use the same $t$. This is *de Casteljau's algorithm*.

#plate[
  #image("../art/curves-casteljau.svg", width: 91%, alt: "At the halfway parameter, four control points give three blue midpoints, two further midpoints in brown and the point B on a cubic Bézier curve.")
][Six midpoint operations at $t=1/2$ give a point inside the shaded polygon.]

#worked[Evaluate a cubic by hand][
  Take controls $(0,0),(1,4),(5,3),(6,-1)$. For $t=1/2$ the three rows of new positions are
  $ Q_0=(1/2,2), quad Q_1=(3,7/2), quad Q_2=(11/2,1), $
  $ R_0=(7/4,11/4), quad R_1=(17/4,9/4), $
  and finally $B(1/2)=(3,5/2)$, halfway between the two $R$ points.
]

A set is *convex* if it contains the segment joining any two of its points. The smallest convex set containing the controls is their *convex hull*. For $0≤t≤1$ every step stays in that hull. The same holds for any rectangle enclosing the controls.

== How much control does each point have?

Expand the three interpolation stages. A contribution starting at $P_1$ reaches the last point along three routes. Each uses one factor $t$ and two factors $1-t$. Counting routes from each control gives
$ B(t)=(1-t)^3 P_0+3(1-t)^2 t P_1 $
$ quad +3(1-t)t^2 P_2+t^3 P_3. $
The coefficients are nonnegative and sum to $((1-t)+t)^3=1$. They are weights telling how much each point contributes at a given time.

#plate[
  #image("../art/curves-move.svg", width: 86%, alt: "One interior control point moves vertically by two units. The new curve stays anchored at the same endpoints. The largest vertical displacement between corresponding points occurs at t equals one third.")
][Compare points at the same parameter. Only the weight of $P_1$ multiplies the change.]

Move $P_1$ upward by 2 and leave the others fixed. The height at time $t$ increases by $6t(1-t)^2$. Its derivative is $6(1-t)(1-3t)$. Within $0<t<1$ the sign changes from positive to negative at $t=1/3$. The greatest increase is $6 dot 1/3 dot (2/3)^2=8/9$, less than half the control point's movement.

== Velocity from the last row

Subtract the two quadratic expressions for $R_1$ and $R_0$. Differentiating the cubic above and grouping the terms gives the same expression times 3.
$ B'(t)=3(R_1-R_0) $
$ =3((1-t)^2 D_0+2(1-t)t D_1+t^2 D_2), $
where $D_i=P_(i+1)-P_i$ are the successive edge vectors. In particular,
$ B'(0)=3(P_1-P_0), quad B'(1)=3(P_3-P_2). $
For the numerical cubic the velocity at $1/2$ is $3(5/2,-1/2)=(15/2,-3/2)$. This direction has slope $-1/5$.

== Split without changing the shape

To split the curve at $B(tau)$ with $0<tau<1$, build the rows at $t=tau$. Their left and right edges give two new cubic control lists.

#plate[
  #image("../art/curves-split.svg", width: 94%, alt: "The same cubic is drawn in two parts. The first control polygon is P zero, Q zero, R zero, B. The second is B, R one, Q two, P three.")
][The two new cubics share the split point $B$. The faint original polygon gives the same trace in a single pass.]

#worked[Verify the left list][
  Take $P_0,Q_0,R_0,B(tau)$ as controls for a new cubic on $0≤u≤1$. Its start velocity is $3(Q_0-P_0)=tau B'(0)$. Its end velocity is
  $ 3(B(tau)-R_0)=3 tau(R_1-R_0)=tau B'(tau). $
  These are precisely the velocities of $B(tau u)$ at $u=0$ and $u=1$. The endpoints also agree.
]

Why do two positions and two velocities suffice? Subtract the two cubic formulas, one coordinate at a time. Each difference has value and derivative zero at 0 and 1, hence is divisible by $u^2 (u-1)^2$. A nonzero polynomial of degree at most three cannot have such a degree-four factor. The formulas agree everywhere. Verify the right list in the last exercise.

== When is a straight segment close enough?

To draw the cubic with straight strokes, split repeatedly at midpoints. Replace each piece by the chord joining its endpoints.

Let $M$ be the length of the longest control edge. A midpoint split gives
$ Q_1-Q_0=(D_0+D_1)/2. $ Each new row averages adjacent edge vectors this way, keeping lengths at most $M$. Each edge in a split list is half an edge from one of the rows, including the original row. After $n$ rounds every edge has length at most $M/2^n$. Each interior control is then within $M/2^n$ of a chord endpoint.

#plate[
  #image("../art/curves-flattening.svg", width: 100%, alt: "The cubic with four controls is approximated by two, four and eight chords. Faint control polygons of individual pieces approach the curve and their endpoints.")
][The pale edges are the control polygons after splitting. Compare each one with its chord.]

Let $d$ be the greatest distance of the four controls from a piece’s chord segment. Replace each control by its nearest point on the segment. The new cubic stays on the chord and covers it by continuity, since the endpoints are unchanged. At each parameter the displacement is a weighted sum of the four changes in position. By the triangle inequality its length is at most $d$, since the weights are nonnegative and sum to 1.

#worked[Check the first half][
  In our numerical example the first half has chord from $(0,0)$ to $(3,5/2)$. Its line is $5x-6y=0$. The intermediate controls are $Q_0=(1/2,2)$ and $R_0=(7/4,11/4)$. With $V=(3,5/2)$, the perpendicular foot from $P$ lands at $s V$ where $(P-s V) dot V=0$. This gives $s=26/61$ and $97/122$, both inside the segment.

  Project onto the unit normal to get the line distance $abs(5x-6y)/sqrt(61)$. The two distances are $9.5/sqrt(61)$ and $7.75/sqrt(61)$. Thus the first half lies within $1.217$ units of its chord. If the tolerance is smaller, split again before drawing.
]

#practice[
+ Build the quadratic with controls $(0,0),(4,6),(8,0)$ at $t=1/4$ using two rows of interpolation. Find the tangent direction.
+ A quadratic starts at $(0,0)$ and ends at $(6,0)$. Choose its middle control so that it passes through $(2,4)$ at $t=1/2$.
+ For the numerical cubic above, find the velocity at each endpoint. Does either tangent point vertically?
+ Reverse the order of all four controls of a cubic. Explain what changes in the parametrization, using the weights.
+ At a split time $tau$, take controls $B(tau),R_1,Q_2,P_3$. Prove they trace the right piece $B(tau+(1-tau)u)$ on $0≤u≤1$.
][
+ The first row gives $Q_0=(1,3/2)$ and $Q_1=(5,9/2)$. One quarter along that segment gives $(2,9/4)$. Its direction $(4,3)$ is tangent since the velocity is $2(Q_1-Q_0)=(8,6)$.
+ At the midpoint $4B=P_0+2P_1+P_2$. Thus $2P_1=(8,16)-(6,0)=(2,16)$, so $P_1=(1,8)$.
+ Multiply the first edge $(1,4)$ and the last edge $(1,-4)$ by 3 to obtain $(3,12)$ and $(3,-12)$. Their nonzero horizontal components exclude vertical tangents.
+ Substituting $1-t$ exchanges the first and last weights and the two middle weights. The reversed control list gives $B(1-t)$, traversing the same trace in reverse order.
+ The endpoints agree. Put $h=1-tau$. Then $3(R_1-B(tau))=3 h(R_1-R_0)=h B'(tau)$ and $3(P_3-Q_2)=3 h(P_3-P_2)=h B'(1)$. These are the endpoint velocities of $B(tau+h u)$ by the chain rule. The double-root argument proves equality.
]

= Join two paths at one point

A pen reaches the end of one cubic and continues immediately along another. Even when the ink shows a perfectly smooth line, the pen may change speed abruptly. What must we match if the pen is part of a moving machine?

Call the first list of cubic controls $P_0,P_1,P_2,P_3$ and the second $Q_0,Q_1,Q_2,Q_3$. The first requirement is positional continuity, written $C^0$. It means $P_3=Q_0$. Call this shared position $S$.

#plate[
  #image("../art/curves-joins.svg", width: 99%, alt: "Three pairs of curves meet at S. One has a corner, one has aligned control handles of unequal lengths, and one has opposite handles of equal lengths.")
][The open dots are the controls next to $S$. Here the two pieces take equal time. Read the incoming direction toward $S$ and the outgoing one away from it.]

The incoming tangent follows $S-P_2$ and the outgoing tangent follows $Q_1-S$. If the two vectors are nonzero and one is a *positive* multiple of the other, we have *geometric tangent continuity*, often written $G^1$. A negative multiple would send the pen back in the opposite direction. If a vector vanishes, the first derivative alone cannot settle the question.

== Match velocities on the same clock

On each piece let its local Bézier parameter grow uniformly from 0 to 1. If the two pieces take $p$ and $q$ seconds, both positive, the parameter rates are $1/p$ and $1/q$ per second. The chain rule gives the velocities at the join.

#idea[First derivative continuity][
  For $C^1$ continuity the positions must agree and
  $ 3/p (S-P_2)=3/q (Q_1-S). $
]

The two control edges beside $S$ are called handles. The outgoing handle must be $q/p$ times as long as the incoming one.

#plate[
  #image("../art/curves-durations.svg", width: 98%, alt: "Two cubic paths meet at S. The horizontal distance from P two to S is one unit and from S to Q one is two units. Dots show successive quarter seconds of motion.")
][The second piece gets twice the time. The two adjacent control edges have lengths 1 and 2, yet both give the same physical velocity.]

#worked[One second followed by two][
  Use the four controls in each row from left to right.
  #align(center)[#table(
    columns: (auto, auto, auto, auto, auto),
    stroke: none, inset: (x: 7pt, y: 4pt), align: center,
    table.header([Piece], [Start], [Control 1], [Control 2], [End]),
    [First], [$(0,0)$], [$(1,1)$], [$(2,2)$], [$(3,2)$],
    [Second], [$(3,2)$], [$(5,2)$], [$(7,1)$], [$(9,0)$],
  )]
  With $p=1$ and $q=2$ seconds the incoming velocity is $3(1,0)=(3,0)$. The outgoing velocity is $(3/2)(2,0)=(3,0)$. If both pieces took one second the second velocity would be $(6,0)$. The trace would be unchanged.
]

== Look one derivative further

Differentiate the edge formula for $B'(t)$ from the last lesson. With local parameter $t$ the acceleration is
$ B''(t)=6((1-t)(D_1-D_0)+t(D_2-D_1)). $
For a duration of $p$ seconds, each time derivative brings a factor of $1/p$. Second derivative continuity, written $C^2$, requires $C^1$ and equal accelerations.
$ 6/p^2 (S-2P_2+P_1)=6/q^2 (Q_2-2Q_1+S). $

The incoming acceleration in our example is $6(0,-1)=(0,-6)$. The outgoing acceleration is $(6/4)(0,-1)=(0,-1.5)$. Although the pen keeps the same velocity through the join, its downward acceleration drops. With velocity $(3,0)$ curvature is the vertical acceleration divided by 9. It jumps from $-2/3$ to $-1/6$.

#plate[
  #image("../art/curves-overshoot.svg", width: 96%, alt: "The original dashed cubic after S stays above the horizontal baseline. Lowering the control point at x equals seven to minus two produces a solid cubic that dips below the baseline.")
][The modified path matches both derivatives at $S$. It also dips below the desired baseline. A local condition can change the rest of the path.]

Solve the acceleration equation for $Q_2$. Since $q/p=2$, we need
$ Q_2=2Q_1-S+4(S-2P_2+P_1)=(7,-2). $
With this change the second height becomes $2-12t^2+10t^3$ for $0≤t≤1$. At $t=4/5$ it is $-0.56$. If the pen must remain on or above the baseline, we must adjust other controls or the times as well.

#worked[Move the change to the first segment][
  Suppose the initial velocity is free. Keep $Q_2=(7,1)$ after all, and change $P_1$ from $(1,1)$ to $(1,7/4)$. Now the incoming acceleration is $6(0,-1/4)=(0,-1.5)$, matching the outgoing one. Both velocities at $S$ still equal $(3,0)$.

  Every control lies on or above the baseline. The convex hull argument guarantees that the entire path does too. The cost of this repair is a new starting velocity $(3,21/4)$.
]

== Design a segment from its endpoint data

Sometimes the information arrives as positions and velocities. Choose endpoints $A,B$, duration $h>0$ and desired physical velocities $U,V$. The cubic with these endpoint data is often called a *cubic Hermite interpolant*.

#plate[
  #image("../art/curves-end-data.svg", width: 95%, alt: "The first control edge points from A to P one in the initial velocity direction. The last edge points from P two to B in the final velocity direction.")
][At the finish work backward from $B$ to place the control. The pen approaches $B$ in the forward direction.]

The endpoint velocity equations determine the controls outright.
$ P_0=A, quad P_1=A+h/3 U, $
$ P_2=B-h/3 V, quad P_3=B. $
Substituting back verifies the positions and velocities. The double-root argument for cubics shows this segment is unique, coordinate by coordinate.

#worked[Set up a two-second segment][
  Go from $(0,0)$ to $(6,2)$ in 2 seconds. Begin with velocity $(3,0)$ and end with velocity $(0,3)$. The first interior control is $(0,0)+(2/3)(3,0)=(2,0)$. The second is $(6,2)-(2/3)(0,3)=(6,0)$. Both lie on the baseline, which makes the curve level at the start and upright at the end.
]

== Let the join velocity be unknown

Design a route through $A,S,B$ at times 0, 1 and 2 seconds. Specify velocity $U$ at $A$ and $V$ at $B$. Instead of guessing the velocity at $S$, find the value $W$ that makes the accelerations match.

Using the endpoint construction, the left controls are $A,A+U/3,S-W/3,S$ and the right ones are $S,S+W/3,B-V/3,B$. Substitute in the two endpoint acceleration formulas. Equality becomes
$ 6(A-S)+2U+4W=6(B-S)-2V-4W. $
Rearranging gives $W=(3(B-A)-U-V)/4$. The middle position cancels because the two time intervals have equal duration. Its location still determines the acceleration and the shape on each side.

#plate[
  #image("../art/curves-hermite.svg", width: 97%, alt: "Two cubic segments connect A to S to B. The control edges adjacent to S align with a slightly upward velocity at the join, while the starting and finishing edges are horizontal.")
][The pen is still rising at $S$. A smooth join need not be a peak.]

#worked[Match both derivatives][
  Take $A=(0,0)$, $S=(3,2)$, $B=(6,1)$ and $U=V=(3,0)$. The formula gives $W=(3,3/4)$. Then
  $ P_1=(1,0), quad P_2=(2,7/4), $
  $ Q_1=(4,9/4), quad Q_2=(5,1). $
  At $S$ the two adjacent edges are both $(1,1/4)$. The two acceleration expressions both give $(0,-9)$. Thus the join has $C^2$ continuity.
]

== What needs to match?

The visible direction of a drawn line depends on its tangent. A clocked motion also has a speed. If the velocity and acceleration are continuous and the speed stays positive, the curvature formula gives continuous curvature. The converse fails. A pen can change how it accelerates along a straight line without changing the zero curvature.

For example, take $r(t)=(t,0)$ before time zero and $r(t)=(t+t^2,0)$ afterward. Both one-sided velocities are $(1,0)$ at zero. The acceleration changes from $(0,0)$ to $(2,0)$. The trace remains straight through the join. The data a designer must match depend on what the path is meant to do.

#plate[
  #image("../art/curves-arrival-speed.svg", width: 99%, alt: "Position follows a line before time zero then a parabola with the same slope. The velocity is constant before zero then increases linearly, creating a corner at time zero.")
][At zero the position graph has one tangent. The velocity graph has two one-sided slopes. Their difference records the jump in acceleration.]

Before editing a join, make a list of the quantities that are fixed. In the first example changing a control let us match acceleration, but the new trace violated a height constraint. In the later example the join velocity was free, so we used it to satisfy the two acceleration equations at once.

#practice[
+ At $S=(4,2)$ the adjacent controls are $P_2=(2,1)$ and $Q_1=(8,4)$. Classify the join when both pieces take one second. How long should the second piece take for $C^1$ continuity if the first takes one second?
+ Two segments meet at $(0,0)$ with $P_2=(-1,0)$ and $Q_1=(-2,0)$. Explain why no positive pair of durations can remove the reversal.
+ Construct a cubic from $(1,1)$ to $(7,5)$ taking 3 seconds with velocities $(2,0)$ and $(0,1)$ at the ends. Give all four controls.
+ Return to the modified second segment whose height is $2-12t^2+10t^3$. Prove its minimum is $-0.56$ and find the physical time of this minimum from the start of the entire route.
+ Two one-second cubics pass through $A=(0,0)$, $S=(3,2)$ and $B=(6,0)$. Both outer velocities are $(3,0)$. Find the join velocity and all interior controls for $C^2$ continuity. Does the path stay in the strip $0≤y≤2$?
][
+ The edge vectors $(2,1)$ and $(4,2)$ point the same way. Equal durations give velocities $(6,3)$ and $(12,6)$, so we have $G^1$ with a speed change. Giving the second piece 2 seconds halves its starting velocity and yields $C^1$.
+ The incoming edge $(1,0)$ and outgoing edge $(-2,0)$ point in opposite directions. Dividing by positive times preserves that opposition. The two pieces share their endpoint and their tangent line, but the direction reverses.
+ With $h/3=1$ the controls are $(1,1),(3,1),(7,4),(7,5)$. The last edge is $(0,1)$, so multiplying by $3/h$ yields the desired final velocity.
+ The derivative is $-24t+30t^2=6t(5t-4)$. It is negative on $(0,4/5)$ and positive on $(4/5,1)$. Substitution at $4/5$ gives $2-7.68+5.12=-0.56$. The physical time is $1+2(4/5)=2.6$ seconds.
+ The formula gives $W=((18,0)-(3,0)-(3,0))/4=(3,0)$. The left controls inside the piece are $(1,0),(2,2)$ and the right ones are $(4,2),(5,0)$. All controls lie in the strip. The strip is convex, so both cubics stay inside.
]

= Can a cubic pass the circle test?

A sign maker wants a circular corner of radius 100 mm. The drawing tool accepts one ordinary cubic Bézier segment. It must start horizontally, finish vertically, and stay within $0.030$ mm of the intended quarter circle throughout. Matching the ends and a few measured points will be easy. How can we check *every* point?

== Draw at unit scale first

Use 100 mm as one unit. Put the start at $A=(0,0)$, the finish at $B=(1,1)$ and the center at $C=(0,1)$. The target arc lies on $x^2+(1-y)^2=1$. The two tangent lines meet at $(1,0)$.

#plate[
  #image("../art/curves-quarter.svg", width: 94%, alt: "A quarter circle runs from A at zero comma zero to B at one comma one. A horizontal control edge of length u leaves A and a vertical edge of length u enters B. The center C is at zero comma one.")
][The target starts along the horizontal direction and turns left. Its endpoint tangents determine the directions of both handles.]

For symmetry choose equal handle lengths $0<u<1$. The controls are
$ P_0=(0,0), quad P_1=(u,0), $
$ P_2=(1,1-u), quad P_3=(1,1). $
The endpoint velocities on $0≤t≤1$ are $(3u,0)$ and $(0,3u)$. These give the required tangent directions whatever value of $u$ we choose within those bounds.

== Choose the handle by matching the middle

Reflection across the line $y=1-x$ sends $(x,y)$ to $(1-y,1-x)$. It exchanges the first and last controls and also the two middle ones. Therefore reflecting the curve reverses its parameter. The position at $t=1/2$ must lie on that line.

#plate[
  #image("../art/curves-midpoint.svg", width: 93%, alt: "Three symmetric cubics join A and B. Their halfway positions lie on the line y equals one minus x. A short handle pulls the midpoint inward and a long handle pushes it outward.")
][At the middle of the highlighted curve the two distances $x$ and $1-y$ must both be $1/sqrt(2)$ to meet the circle.]

At $t=1/2$ the four cubic weights are $1/8,3/8,3/8,1/8$. The point is
$ (1/2+(3u)/8,1/2-(3u)/8). $
Set $1/2+(3u)/8=1/sqrt(2)$ and solve.
$ u=4/3 (sqrt(2)-1)≈0.55228475. $
In actual units, the handle length is about $55.2285$ mm. We will keep the exact value until we know how much rounding the design can tolerate.

== Which distance should we bound?

For this cubic let $d(t)$ be the distance from $C$ to the position $(x(t),y(t))$. The radial discrepancy from the target is $abs(d(t)-1)$. Why is this the shortest distance to the target arc?

#plate[
  #image("../art/curves-radial.svg", width: 92%, alt: "For an illustrative point P outside the circle, the ray CP meets the target unit arc at Q. The radial gap is the distance PQ.")
][Measure $phi$ from the downward radius. The gap is exaggerated here. All points on the target are one unit from $C$, and $Q$ on the same ray is nearest to $P$.]

The controls lie in the unit square, so the cubic stays in the square. Its rays from $C$ therefore point into the sector of the target arc. In fact $x$ and $y$ are both strictly increasing on the interior. The three edge vectors are $(u,0),(1-u,1-u),(0,u)$, and the derivative is 3 times their quadratic weighted average. Each component is positive there.

Thus the path misses $C$ and its ray turns continuously from downward to rightward. The ratio $x/(1-y)$ increases strictly on the interior, so each target direction occurs once. For any unit-radius point $Q$ the triangle inequality gives $P Q≥abs(C P-1)$. Taking $Q$ on the same ray attains equality. A bound on this radial discrepancy controls the distance from the cubic to the arc and also from every point of the arc to the cubic.

== Find a polynomial with known zeros

Directly differentiating a square root would hide useful structure. Work with the squared distance minus 1,
$ D(t)=x(t)^2+(1-y(t))^2-1. $
Substitute the controls into the cubic formula and collect powers.
$ x(t)=3u t+(3-6u)t^2+(3u-2)t^3, $
$ y(t)=3(1-u)t^2+(3u-2)t^3. $
Both coordinates have leading coefficient $3u-2$, which is nonzero for our chosen $u$. So $D$ has degree six and leading coefficient $2(3u-2)^2$.

#worked[Account for all six factors][
  At $t=0$ and $t=1$ the endpoints are on the circle. The velocities there are perpendicular to the radii. In formulas, $D'=2x x'-2(1-y)y'$ vanishes at both endpoints. Each endpoint gives a double root.

  The midpoint condition gives $D(1/2)=0$. Reflection gives $D(1-t)=D(t)$. Differentiate this relation at $t=1/2$. The derivative equals its own negative and therefore vanishes. This supplies another double root.
]

These roots already account for all six factors. The leading coefficient fixes the remaining multiplier.
$ D(t)=2(3u-2)^2 t^2 (1-t)^2 (t-1/2)^2. $
Every factor is nonnegative. The cubic lies outside the disk except at the three contact points, so its ordinary radial error is $sqrt(1+D)-1$.

== Locate the worst error exactly

Put $q=t(1-t)$. On $[0,1]$ this ranges from 0 to $1/4$. Since $(t-1/2)^2=1/4-q$, the varying part of $D$ is just
$ f(q)=q^2 (1/4-q). $
The derivative $f'(q)=q(1/2-3q)$ changes from positive to negative at $q=1/6$. The two endpoints give zero, so this is the global maximum. Solving $t(1-t)=1/6$ gives
$ t=1/2 (1±1/sqrt(3))≈0.2113, 0.7887. $
At those times $f=(1/36)(1/12)=1/432$. Consequently
$ D_"max"=(3u-2)^2/216. $

#plate[
  #image("../art/curves-error.svg", width: 99%, alt: "The radial error for a 100 millimeter corner is zero at both endpoints and the midpoint. The two peaks of 27.25 micrometers are below the horizontal limit of 30 micrometers.")
][The vertical scale is in micrometers. A thousand micrometers make a millimeter. The two peaks lie well away from the three exact contacts.]

#worked[Make a decision in millimeters][
  The greatest error in the original units is
  $ 100(sqrt(1+D_"max")-1)≈0.027253 "mm". $
  We can check the threshold without relying on the rounded display. Squaring shows $sqrt(2)>1.4142$. Thus $abs(3u-2)=6-4 sqrt(2)<0.3432$. Since
  $ sqrt(1+D)-1=D/(sqrt(1+D)+1)≤D/2, $
  the error is less than $100 dot 0.3432^2/432<0.0273$ mm. The unrounded design meets the $0.030$ mm tolerance.
]

== Test another sensible design

What if we made the endpoint curvatures exact? At the start the velocity is $(3u,0)$ and the acceleration is $6(1-2u,1-u)$. The curvature is therefore
$ kappa(0)=(18u(1-u))/(3u)^3=(2(1-u))/(3u^2). $
By symmetry the same holds at the other end. To match the unit circle, set this equal to 1. The equation $3u^2+2u-2=0$ has one positive solution,
$ u=(sqrt(7)-1)/3≈0.548584. $

#plate[
  #image("../art/curves-compare.svg", width: 99%, alt: "The curve chosen by matching the midpoint lies inside a narrow tolerance band. The alternative chosen by matching endpoint curvature has a negative error reaching minus 196.3 micrometers at the midpoint.")
][Signed radial errors in micrometers. Positive means outside the circle, negative means inside. The pale band extends 30 micrometers in each direction.]

For this choice the midpoint has radius $sqrt(2)(1/2+(3u)/8)≈0.998037$. It falls about $0.1963$ mm inside the desired arc, already too far. The midpoint design wins on the specified distance test. Its initial curvature, about $0.97855$ in unit coordinates, differs from the target curvature 1.

This comparison also shows why an endpoint condition cannot settle a question about a whole arc. A single observed failure can reject a design. For the first design the factorization let us prove the bound everywhere.

== A path and a timetable

Suppose the machine also expects the pen to turn through equal angles in equal times. An ideal schedule might follow $x=sin((pi/2)t)$ and $y=1-cos((pi/2)t)$ with constant speed $pi/2$ in unit coordinates. The cubic uses a different clock.

#plate[
  #image("../art/curves-timing.svg", width: 99%, alt: "The angular position of the cubic relative to a constant angular speed schedule starts at zero, is ahead early in the turn, meets the schedule halfway, then falls behind until the endpoint.")
][The curve shows the angle of the cubic's radius minus the angle of the ideal schedule at the same $t$. The two marked times are $1/4$ and $3/4$.]

#worked[Compare one scheduled position][
  At $t=1/4$ the midpoint design gives approximately $(0.389245,0.078585)$. Its radius makes angle $arctan(x/(1-y))≈22.901 degree$ from the downward direction. The uniform schedule requires $22.5 degree$.

  That ideal point is about $(0.382683,0.076120)$. After multiplying by 100, the separation at the same time is about $0.701$ mm. The much smaller radial error compares with the nearest point on the arc, which is reached at a different time.
]

For the original job the path itself was the requirement. If equal travel distances per second become important, integrate the speed and invert the resulting distance clock, as we did for the cycloid. If angle is the requirement, solve for the time at which the desired direction occurs. The strict increase of the radius angle makes that time unique.

== Send a rounded design to the cutter

The tool records coordinates in hundredths of a millimeter. In millimeters use
$ (0,0), (55.23,0), (100,44.77), (100,100). $
Both handles have changed slightly. We need to check whether the machine's rounding could use up the remaining tolerance.

For any one parameter $t$, the difference of two Bézier positions with corresponding controls is the same weighted sum of control differences. Only the two middle weights contribute here. Their sum simplifies to
$ 3(1-t)^2 t+3(1-t)t^2=3t(1-t)≤3/4. $

#worked[Budget the effect of rounding][
  Squaring the two bounds verifies $1.4142135<sqrt(2)<1.4142136$. Thus the exact handle length $100u$ differs from $55.23$ by less than $0.0016$ mm. Each moving control changes by that amount at most.

  By the triangle inequality, no corresponding point moves by more than $(3/4)(0.0016)=0.0012$ mm. Adding this to our proved bound of $0.0273$ mm gives less than $0.0285$ mm of error. The rounded control list still passes.
]

The drawing is ready with its unit convention, control order and error guarantee. The calculation accounts for coordinate rounding. A physical cut also depends on the equipment, so keep the geometric error separate from any allowance for the machine itself.

#practice[
+ Scale the unrounded midpoint design to radius 300 mm. Does it meet a $0.05$ mm radial tolerance? Find the largest radius allowed by that tolerance to the nearest tenth of a millimeter.
+ For the unrounded midpoint design, find both coordinate derivatives and the speed at $t=1/2$. Compare with its speed at the start.
+ Suppose a straight segment leads into the midpoint design with matching nonzero velocity. Can the position, velocity and acceleration all agree at the join? Use curvature.
+ A reader claims an ordinary polynomial parametrization could follow the circle exactly if one used degree 12. Prove that no nonconstant pair of real polynomials can satisfy $x(t)^2+(1-y(t))^2=1$ throughout a time interval of positive length.
+ A different tool allows rational functions. Show that $x=(2t)/(1+t^2)$, $y=(2t^2)/(1+t^2)$ for $0≤t≤1$ follows the exact quarter circle once with the required endpoint tangent directions.
+ For the rational curve, prove that the speed is $2/(1+t^2)$. Find the distance along the path from zero to $t$ and a parameter that travels the arc at unit speed.
][
+ The maximum radial error per unit of radius is $epsilon=sqrt(1+(3u-2)^2/216)-1≈0.00027253$. At radius 300 the maximum is $300 epsilon≈0.08176$ mm, which exceeds $0.05$. The limiting radius is $0.05/epsilon≈183.466$ mm, or $183.5$ mm to the nearest tenth. To stay within tolerance with a radius specified in tenths, round down to $183.4$ mm.
+ The edge formula at $t=1/2$ gives $x'=y'=(3u)/4+(3(1-u))/2=3/2-(3u)/4$. The speed is $sqrt(2)(3/2-(3u)/4)≈1.53553$. The initial speed $3u≈1.65685$ is greater.
+ Equal nonzero velocities and equal accelerations would give equal curvature by the derivative formula. The straight line has zero curvature and the midpoint design begins with $(2(1-u))/(3u^2)>0$. Hence matching the first two derivatives at a regular join is impossible for this design.
+ If a polynomial vanishes throughout such an interval it has infinitely many roots, so it vanishes identically. Apply this to $x^2+(1-y)^2-1$. If either coordinate has positive degree, let $n$ be the larger degree. The coefficient of $t^(2n)$ is the sum of the squares of the degree-$n$ coefficients of $x$ and $1-y$. At least one is nonzero, making the sum positive. This contradicts the identity.
+ Here $1-y=(1-t^2)/(1+t^2)$. The relation $4t^2+(1-t^2)^2=(1+t^2)^2$ gives radius 1. The endpoints are $(0,0)$ and $(1,1)$. The derivative is $((2(1-t^2),4t))/(1+t^2)^2$, with positive components on the interior. It starts at $(2,0)$ and ends at $(0,1)$, giving the required directions. The coordinates increase through the quarter, reaching each point exactly once.
+ The derivative's squared numerator length is $4((1-t^2)^2+4t^2)=4(1+t^2)^2$. After taking the square root and dividing by $(1+t^2)^2$, the speed is $2/(1+t^2)$. Integrating gives $s=2 arctan t$ from the start. Use $t=tan(s/2)$ for $0≤s≤pi/2$. The resulting unit-speed curve is $(sin s,1-cos s)$ by the double-angle identities.
]
