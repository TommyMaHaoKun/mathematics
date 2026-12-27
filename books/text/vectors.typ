#import "../press.typ": *
#show: course.with("vectors", 14, 18, [Where should you aim if the water carries your boat sideways?])
#start[You can plot signed coordinates, use the Pythagorean theorem, solve linear equations and take sines and cosines of angles.][You will describe motion in two and three dimensions, find how much of a velocity lies along a chosen direction and design a crossing in a changing current.]

= An arrow you can move

Mark two points on squared paper, $A = (-2, 1)$ and $B = (2, 3)$. Before drawing the line, tell someone how to move a counter from $A$ to $B$. Could they follow your instructions from a different square?

A useful instruction says “move four squares right and two up.” Write the displacement as $arrow(A B) = (4, 2)$. We have a pair of numbers for each point and another pair for a move. Keep track of the job of each pair. A point tells you where to start. A displacement tells you what changes.

== Read the arrow

#plate[
  #image("../art/vectors-translations.svg", width: 94%, alt: "The arrows from A to B and from C to D each run four grid squares right and two up. From E to F the arrow runs four squares left.")
][Starting at C gives the same move as starting at A. Count the horizontal and vertical changes separately.]

The arrows from $A$ to $B$ and from $C$ to $D$ represent the same *vector*. They have the same length and point the same way. Moving an arrow intact across the page preserves its vector. Turning it around generally changes it. The arrow from $E$ to $F$ has components $(-4, 0)$. The zero records that the height stays fixed.

Choose axes before you give instructions. In this book, increasing $x$ goes right and increasing $y$ goes up, with the same scale on both axes unless we say otherwise. A computer screen may use down as positive $y$. Your counter moves the same way on the desk, yet one component changes sign.

#pagebreak()
#idea[Finish minus start][
  If $A=(x_A,y_A)$ and $B=(x_B,y_B)$, then
  $ arrow(A B)=(x_B-x_A,y_B-y_A). $
  You can check the order by adding these changes to the starting coordinates. The two starting numbers cancel and leave the finish.
]

== Which numbers depend on the origin?

Suppose you decide to measure all locations from the school gate instead of the corner of the playground. Every point now has a new address. In subtracting addresses, the same correction disappears twice with opposite signs.

#worked[A different origin][
  Put the new origin at the old point $(3,-2)$ and keep the axes parallel. For each old address subtract 3 from the first coordinate and add 2 to the second. Our points become $A'=(-5,3)$ and $B'=(-1,5)$. From these,
  $ (-1-(-5),5-3)=(4,2). $
  In general $(x_B-h)-(x_A-h)=x_B-x_A$. The vertical calculation behaves in the same way.
]

A *position vector* goes from the chosen origin $O$ to a point. Its components match the point's coordinates. This is why the same pair of numbers can appear in two roles. In the picture you drew, a counter that returns to $A$ has displacement $(0,0)$ even if it traveled a long way. This *zero vector* has length zero and no unique direction.

#practice[
+ Calculate $arrow(P Q)$ and $arrow(Q P)$ for $P=(3,-5)$ and $Q=(-2,1)$. Compare.
+ A counter moves by $(-7,2)$ and finishes at $(1,6)$. Where did it start?
+ A map shows one arrow from $(0,0)$ to $(6,0)$ and another from $(1,2)$ to $(1,8)$. What has the mapmaker preserved? What has changed?
+ Two points both shift three left and five up. Starting with arbitrary coordinates, show that their displacement stays fixed.
][
+ Finish minus start gives $(-2-3,1-(-5))=(-5,6)$. Reversing the trip gives $(3-(-2),-5-1)=(5,-6)$. Each component changes sign.
+ Undo the move. Go seven right and two down from the finish to get $(8,4)$. Applying the original move returns $(1,6)$.
+ Both arrows have length six, but their components are $(6,0)$ and $(0,6)$. The direction turned through a right angle, so these are different vectors.
+ Write the original points as $(a,b)$ and $(c,d)$. The horizontal change becomes $(c-3)-(a-3)=c-a$. The vertical change becomes $(d+5)-(b+5)=d-b$. Both equal the old changes.
]

= Joining journeys

A robot follows $u=(5,-1)$ and then $v=(2,4)$. From the origin it reaches $(5,-1)$ and then $(7,3)$. Start it at $(10,9)$ instead and the finish becomes $(17,12)$. The net change is still $u+v=(7,3)$.

Why can we add the components separately? Each horizontal step changes only the horizontal reading. The order of all those horizontal additions has no effect on the result, and the same reasoning works vertically. Thus
$ (a,b)+(c,d)=(a+c,b+d). $

#plate[
  #image("../art/vectors-addition.svg", width: 98%, alt: "A move u followed by v and the reverse order trace opposite sides of a parallelogram. The diagonal A to C gives their sum. In a second example v turns back to the left after u goes right.")
][Follow either pair of sides on the left. Both end at C. The smaller triangle shows addition when the second arrow turns sharply.]

== The two routes make a parallelogram

Place the tail of $v$ at the head of $u$. The arrow from the first tail to the last head gives the sum. Try placing $v$ first. The opposite sides match in pairs, making a parallelogram with the sum on its diagonal. The picture explains the *commutative law* $u+v=v+u$. If the arrows line up, the figure flattens, and the component argument still works.

You can also join three moves. Replacing the first two by their sum keeps their endpoint fixed. Replacing the last two instead leaves the same final point. This proves $(u+v)+w=u+(v+w)$, the *associative law*. It permits us to drop the parentheses.

#pagebreak()
#worked[Finding the missing leg][
  After two turns a robot has traveled by $(6,-2)$ and $(-4,7)$. It needs to finish three units west of the start. First combine the known legs to get $(2,5)$. A last leg $w$ must satisfy
  $ (2,5)+w=(-3,0). $
  We need $w=(-5,-5)$. Check the total horizontal change, $6-4-5=-3$, and the vertical change, $-2+7-5=0$.
]

== Subtraction joins two tips

Let $u$ and $v$ begin at a common origin. To travel from the tip of $v$ to the tip of $u$, undo $v$ and then follow $u$. The result is $-v+u=u-v$. Draw the arrow so that adding it to $v$ reaches $u$. This check fixes a surprisingly frequent reversal.

A geometric cost of addition is worth noticing now. If two straight walks have lengths 5 and 7, the shortcut is at most 12. A sharp enough turn may put the finish just 2 units from the start. Adding the distances answers how long your route was. Measuring the resultant answers how far apart the ends are.

#practice[
+ A path has successive legs $(2,8)$, $(-4,-1)$ and $(6,-8)$. Find the net move and a single move that closes the path.
+ From a common tail draw $u=(3,5)$ and $v=(-1,2)$. Find the vector from the tip of $u$ to the tip of $v$.
+ Three consecutive vertices of a parallelogram are $(1,1)$, $(5,3)$ and $(4,6)$. Find the fourth. Explain why “consecutive” matters.
+ Can two legs of lengths 4 and 9 end three units apart, measuring from the start of the first to the end of the second? Give a geometric reason.
][
+ Sum each column of changes to obtain $(4,-1)$. The inverse $(-4,1)$ makes both totals zero.
+ From the tip of $u$ add $v-u=(-1-3,2-5)=(-4,-3)$. Adding this to $(3,5)$ gives $(-1,2)$.
+ The second side is $(4-5,6-3)=(-1,3)$. Add it to the first vertex to obtain $(0,4)$. An unordered list allows a different choice of opposite vertex, hence a different completion.
+ No. Return along a shortcut of length three. Then the two shorter sides of lengths 4 and 3 would make a path of length 7 spanning the endpoints of a segment of length 9. A straight segment is the shortest path between its ends.
]

= Stretching and sharing a line

Imagine two moving dots. One moves three squares right and two down per second. The second travels along the same line at twice that rate. In one second its move is $(6,-4)$. In half a second the first dot travels by $(3/2,-1)$. A single number controls both components.

A number that multiplies a vector is called a *scalar*. Write $k(a,b)=(k a,k b)$. Positive $k$ preserves the direction of a nonzero vector. Negative $k$ reverses it, and multiplying by zero produces the zero vector. If $u=(2,-1)$, then $-3u=(-6,3)$. The minus sign reverses both parts.

== A point controlled by a slider

Let $A$ and $B$ be distinct points with position vectors $a$ and $b$. The direction from $A$ to $B$ is $d=b-a$. Start at $A$ and move through $t$ copies of $d$ to reach
$ r(t)=a+t(b-a)=(1-t)a+t b. $

#plate[
  #image("../art/vectors-affine.svg", width: 97%, alt: "Equally spaced marks on a line run from t equal to minus one half through A at zero and B at one to t equal to two. The midpoint of A and B has t equal to one half.")
][The numbers are values of t. Equal increases in t give equal moves along the line.]

The values $0<=t<=1$ trace exactly the closed segment. A negative value extends the line past $A$, and a value above one extends past $B$. At $t=1/2$ the formula gives the midpoint $(a+b)/2$. Its coefficients add to one. If you change the origin, the midpoint gets the same address correction as either original point.

#pagebreak()
#worked[Divide a segment in a given ratio][
  Suppose $A=(-3,4)$ and $B=(12,-6)$. A marker $M$ lies between them with $A M$ to $M B$ in the ratio 2 to 3. Five equal pieces span the whole segment, and $M$ lies two pieces from $A$. Thus
  $ m=(-3,4)+2/5(15,-10)=(3,0). $
  The remaining change is $(9,-6)$, exactly three copies of $(3,-2)$. Using $2/3$ would measure the first section against the second and then mistakenly apply that fraction to the whole.
]

== Recognize parallel motion

Two nonzero vectors are parallel if one is a scalar multiple of the other. To test this, find a multiplier from a nonzero component and check every component. Dividing coordinates blindly fails on vertical arrows. For $(0,4)$ and $(0,-6)$, the second component gives $-3/2$, and multiplying zero by the same number still gives zero.

This test also decides whether a point lies on a line. If $P$ lies on the line through $A,B$, then $p-a$ must equal $t(b-a)$ for a single real $t$. Matching one coordinate places you on a vertical or horizontal line through $P$. Matching both places you at $P$ itself.

#practice[
+ For $u=(-4,6)$ and $v=(1,5)$, compute $2u-3v$. Check that $2(u+v)=2u+2v$.
+ A slider runs from $(4,8)$ to $(10,-4)$. Locate it at $t=-1/2$, $1/2$ and $5/4$. Which point is between the ends?
+ Does $(7,-1)$ lie on the line joining $(1,3)$ to $(4,1)$? Does it lie on the segment?
+ If $A,B,C$ form a triangle and $M,N$ bisect $A B$ and $A C$, prove that $M N$ is parallel to $B C$ and half as long.
][
+ Double $u$ to get $(-8,12)$ and subtract $(3,15)$ to get $(-11,-3)$. Also $u+v=(-3,11)$, whose double is $(-6,22)=(-8,12)+(2,10)$.
+ The direction is $(6,-12)$. Add its indicated multiples to $(4,8)$ to get $(1,14)$, $(7,2)$ and $(23/2,-7)$. Only $t=1/2$ lies between zero and one.
+ From $(1,3)$ to the target the move $(6,-4)$ is twice $(3,-2)$. The same $t=2$ works in both coordinates. It is past the segment.
+ Write $m=(a+b)/2$ and $n=(a+c)/2$. Subtracting cancels $a/2$ and gives $n-m=(c-b)/2$. This positive multiplier preserves direction and halves length.
]

= Length and heading

A map says “four kilometers east and three north.” A navigation display says “five kilometers on a bearing of about 53 degrees.” How could both describe the same straight journey?

The components form the legs of a right triangle. Apply the Pythagorean theorem to find the length, or *magnitude*, of $u=(x,y)$.
$ norm(u)=sqrt(x^2+y^2). $
Here $norm((4,3))=sqrt(16+9)=5$. Negative components also work because the legs have lengths $abs(x)$ and $abs(y)$. Squaring removes their signs.

#plate[
  #image("../art/vectors-directions.svg", width: 97%, alt: "A right triangle has horizontal leg 4, vertical leg 3 and sloping side 5. The short arrow has the same direction as the sloping side. A second diagram measures the bearing clockwise from north.")
][The angle θ starts at east. The bearing β starts at north. The short rust arrow on the left has unit length in the diagram's scale.]

== Choose an angle convention

In a standard coordinate plane, measure $theta$ counterclockwise from positive $x$. An arrow of length $L$ has components
$ (L cos theta,L sin theta). $
On a compass a bearing $beta$ starts at north and grows clockwise. In east and north components the same arrow has form $(L sin beta,L cos beta)$. At a bearing of zero it points north, which tests the placement of the sine.

For the example, $theta=arctan(3/4) approx 36.87 degree$, so $beta approx 53.13 degree$. The inverse tangent alone can lose a half turn. Both $(-4,-3)$ and $(4,3)$ give the ratio $3/4$. Use the component signs to place the arrow, then add the appropriate turn. A vertical arrow has no finite slope, yet its direction is easy to draw.

== Make a unit vector

A unit vector has length one. For any real $k$,
$ norm(k u)=sqrt(k^2(x^2+y^2))=abs(k)norm(u). $
So divide a nonzero vector by its length to keep only its direction. We call this *normalizing*. The zero vector offers no direction to preserve, and division by its length is undefined.

#worked[Travel a fixed distance toward a point][
  A camera starts at $(7,-2)$ and slides 2 meters toward $(1,6)$ on a grid measured in meters. The desired direction is $(-6,8)$ with length 10. One meter in that direction gives $(-3/5,4/5)$, so the final point is
  $ (7,-2)+2(-3/5,4/5)=(29/5,-2/5). $
  Check the length of the move, $sqrt(36/25+64/25)=2$. Dividing by the squared length would have made the move ten times too short.
]

Before rounding a direction, ask how far you will travel. Rounding a unit component by $0.01$ changes the corresponding component of a thousand-unit trip by 10. Keeping fractions until the last step protects the endpoint.

#practice[
+ Find the length of $(-5,12)$ and a parallel vector of length 26 pointing the other way.
+ Give the exact components for a walk of 8 kilometers on a bearing of $120 degree$. Which compass quadrant contains it?
+ A vector has components $(-sqrt(3),1)$. Find its angle counterclockwise from east. Why might a calculator give $-30 degree$?
+ A camera moves from $(1,1)$ toward $(4,5)$ at 2 meters per second. Find its point after three seconds if it continues straight and if it stops at its target.
][
+ The length is $sqrt(25+144)=13$. Multiply by $-2$ to double the magnitude and reverse direction, obtaining $(10,-24)$.
+ East is $8 sin 120 degree=4 sqrt(3)$ kilometers. North is $8 cos 120 degree=-4$ kilometers. The signs put the walk southeast.
+ The length is 2, giving cosine $-sqrt(3)/2$ and sine $1/2$. These belong to $150 degree$. The inverse tangent of $-1/sqrt(3)$ returns the principal value in the wrong quadrant for this arrow.
+ The unit direction is $(3/5,4/5)$. Moving 6 meters gives $(1,1)+6(3/5,4/5)=(23/5,29/5)$. The target lies only 5 meters away, so a stopping camera reaches $(4,5)$ at $2.5$ seconds and remains there.
]

= Measuring alignment

Two people push a crate along a straight rail. The first pushes along the rail. The second presses mostly sideways. The scale on each handle reads the same force. How can we give the part of each force that helps the motion a number, including a negative number for a backward push?

Start with two vectors $u=(a,b)$ and $v=(c,d)$. Define their *dot product* by multiplying matching coordinates and adding.
$ u dot v = a c + b d. $
The result is a scalar. For example, $(4,3) dot (1,0)=4$, exactly the part along the positive horizontal axis. Also $u dot u=a^2+b^2=norm(u)^2$. Swapping the vectors preserves the product. Distributing across a sum works because ordinary multiplication distributes in each coordinate.

== Where the angle enters

#plate[
  #image("../art/vectors-dot.svg", width: 98%, alt: "Two arrows share a tail. With fixed lengths and an acute, right, then obtuse angle between them, the segment joining their tips gets longer.")
][The arrows keep their lengths as the angle opens. The dashed side measures the growing distance between their tips.]

Try holding two pencils by their common end. As you open them from a right angle to a straight line, the distance between their free ends increases. What happens to the dot product? To connect these changes, calculate that distance in two ways.

#pagebreak()
#worked[The cosine formula from two calculations][
  For nonzero $u,v$, let $theta$ be the smaller angle between them, in the range from zero to $180 degree$. With a common tail, the square of the distance between their tips is
  $ (u-v) dot (u-v)=norm(u)^2+norm(v)^2-2u dot v. $
  Now look along $u$. Measured in that direction and its perpendicular, the change between tips has components $norm(v)cos theta-norm(u)$ and $norm(v)sin theta$, choosing the perpendicular toward $v$. Squaring and adding gives
  $ norm(u)^2+norm(v)^2-2norm(u)norm(v)cos theta, $
  since the two squared trigonometric terms sum to one after factoring out $norm(v)^2$. Both expressions measure the same square. Cancel the matching terms and divide by $-2$ to get
  $ u dot v=norm(u)norm(v)cos theta. $
]

This geometric description holds in any pair of perpendicular axes with equal scales. Rotating those axes preserves both lengths and the included angle, so the dot product keeps its value. For the crate, choose $v$ to have length one and to point along the rail. Then the product gives the signed part of $u$ along the rail.

== An angle without two bearings

Take $u=(1,2)$ and $v=(-2,3)$. Their dot product is $-2+6=4$, so the angle is acute. Divide by the product of lengths to find $cos theta=4/sqrt(65)$. With the calculator set to degrees, $theta approx 60.3 degree$. A negative product indicates an obtuse angle or opposite directions. A zero product for two nonzero vectors means a right angle. The zero vector has dot product zero with every vector, even though it makes no defined angle.

#practice[
+ Find $(7,-2) dot (2,7)$. Predict the shape of a triangle built with these as sides from a common vertex.
+ For which $k$ are $(k,3)$ and $(4,-2)$ perpendicular?
+ Find the angle between $(1,1)$ and $(-1,0)$. Check the quadrant of your answer before using an inverse function.
+ Prove that $abs(u dot v)<=norm(u)norm(v)$. When can equality occur? Use your result to prove $norm(u+v)<=norm(u)+norm(v)$.
][
+ The product $14-14=0$ makes the two sides perpendicular. Both have length $sqrt(53)$, so the triangle is right and isosceles.
+ Set $4k-6=0$. Thus $k=3/2$. Neither vector can vanish because each has a nonzero second component.
+ The product is $-1$ and the lengths are $sqrt(2)$ and 1. Hence the cosine is $-1/sqrt(2)$, making the angle $135 degree$, as expected for a negative product.
+ For nonzero vectors use $abs(cos theta)<=1$. Equality means parallel or opposite directions. If either vector is zero both sides vanish. Now expand $norm(u+v)^2$ as $norm(u)^2+2u dot v+norm(v)^2$. The middle term is at most $2norm(u)norm(v)$, giving the square of the claimed bound. Both lengths are nonnegative, so taking square roots preserves order.
]

= The closest point on a rail

A light hangs above a straight rail in a studio plan. Place a camera anywhere on the rail. Which position makes the shortest cable to the light? Think first about a right triangle. Dropping a perpendicular gives one candidate. Could any other point be closer?

Let the rail pass through the origin in direction $d$, with $d$ nonzero. The light has position $u$. Any point on the rail has position $p=t d$. We seek a value of $t$ making the remaining vector $e=u-p$ perpendicular to $d$.

#plate[
  #image("../art/vectors-shadow.svg", width: 94%, alt: "A line through O in direction d meets the perpendicular from P at H. The arrow u from O to P is the sum of p from O to H and e from H to P.")
][The displacement to P splits into the part along the rail and the perpendicular from H to P.]

== Solve the perpendicular condition

Taking a dot product gives $(u-t d) dot d=0$. Distribute, move the term involving $t$ to the other side and divide by the positive number $d dot d$. This gives the *orthogonal projection* of $u$ onto the line.
$ t=(u dot d)/(d dot d), quad p=((u dot d)/(d dot d))d. $

Do not confuse three quantities here. The coefficient $t$ counts steps of size $norm(d)$. The signed distance along the rail in the direction of $d$ is $(u dot d)/norm(d)$. The vector $p$ points from the origin to the foot of the perpendicular. If you replace $d$ by $2d$, the coefficient halves and the foot stays put.

#pagebreak()
#worked[An offset rail][
  A rail passes through $A=(1,2)$ in direction $(2,1)$. The light is at $P=(4,6)$. Subtract the anchor first to get $u=(3,4)$. Its dot product with $d$ is 10 and $d dot d=5$, so $t=2$. From $A$ travel $2(2,1)$ to $H=(5,4)$. The remaining vector is $(-1,2)$, perpendicular because $-2+2=0$. The cable has length $sqrt(5)$ in plan units.
]

== Why it is the minimum

For any other point $K$ on the line, $H K$ lies along the rail and $H P$ is perpendicular to it. Pythagoras gives $P K^2=P H^2+H K^2$. The last square is positive unless $K=H$. This proves both minimality and uniqueness.

Now cut the rail to a segment. Give its ends parameters zero and one. If $t$ falls outside that interval, choose the endpoint whose parameter is closer to $t$. This makes $H K^2$ as small as the restriction allows. Projecting onto an infinite line and forgetting the cut could send the camera beyond the studio wall.

#practice[
+ Split $(5,1)$ into parts parallel and perpendicular to $(1,1)$. Check the sum.
+ Repeat the projection with $d=(-2,-2)$. Explain the new sign of the coefficient.
+ Find the closest point to $(6,1)$ on the segment from $(0,0)$ to $(2,2)$. Give the distance.
+ A wall through the origin has direction $(3,4)$ in plan. Reflect the point $(5,0)$ across the wall. Show how a projection constructs the reflection.
][
+ The coefficient is $(5+1)/(1+1)=3$. The parallel part is $(3,3)$ and the remaining $(2,-2)$ has zero dot product with $(1,1)$. They sum to $(5,1)$.
+ The new coefficient is $-12/8=-3/2$. It compensates for a doubled step pointing backward. Multiplying gives the same parallel part $(3,3)$.
+ Use $d=(2,2)$ to get $t=14/8>1$. The closest available point is the end $(2,2)$. Its difference from $(6,1)$ is $(-4,1)$, of length $sqrt(17)$.
+ The foot is $h=(15/25)(3,4)=(9/5,12/5)$. Continue the same distance past the foot along the perpendicular. The reflected point is $2h-(5,0)=(-7/5,24/5)$. The foot bisects the segment joining the two images.
]

= Choosing new directions

A plotting machine can take two kinds of steps. A step of type $a$ goes one square east. A step of type $b$ goes one east and one north. The machine can use fractions of steps and can reverse. How should you program it to reach $(3,1)$ from the origin?

The northward change forces exactly one $b$ step, which supplies one unit east as well. Two $a$ steps finish the trip. In the machine's own coordinates, the answer is $(2,1)$.

#plate[
  #image("../art/vectors-basis.svg", width: 95%, alt: "A parallelogram uses two copies of the eastward vector a and one copy of b, which moves one unit east and one north. Its diagonal w ends at coordinates 3 and 1.")
][Two horizontal steps and one sloping step give the same move as three east and one north.]

== What makes a pair a basis?

An expression $s a+t b$ is a *linear combination*. The set of all such moves is the *span* of $a$ and $b$. A pair forms a *basis* of the plane when every move has exactly one representation by that pair. The ordinary coordinate directions $(1,0)$ and $(0,1)$ do this. The plotting machine does too, since $(x,y)=(x-y)a+y b$.

Why would a pair fail? If both available steps lie along the same line, no combination can leave that line. For instance, with steps $(2,1)$ and $(4,2)$, two steps of the first kind do the work of one of the second kind. You lose uniqueness as well as reach.

#pagebreak()
#worked[Testing any two steps][
  Write $a=(h,k)$ and $b=(m,n)$. The desired equations are $h s+m t=x$ and $k s+n t=y$. Multiply the first by $n$ and subtract $m$ times the second. The $t$ terms disappear, leaving
  $ (h n-k m)s=n x-m y. $
  Likewise subtract $k$ times the first from $h$ times the second to find $(h n-k m)t=h y-k x$. Whenever $D=h n-k m$ is nonzero, division gives a unique pair that satisfies both equations, as substitution verifies. The number $D$ is the *determinant* of the two steps.
]

If $D=0$ and $h$ is nonzero, $n=k m/h$ so $b=(m/h)a$. If $h=0$ and $k$ is nonzero, $k m=0$ forces $m=0$, and both steps are vertical. A zero step also fails. This accounts for every case.

== A useful shortcut for square axes

For perpendicular unit vectors $a,b$, dotting $w=s a+t b$ with $a$ gives $s$ because $a dot a=1$ and $b dot a=0$. Likewise $w dot b=t$. This kind of basis is *orthonormal*. On the plotting machine's sloping grid the shortcut fails. Dotting $w=(3,1)$ with $a=(1,0)$ returns 3, while its actual first coefficient is 2. The second step also moves east.

#practice[
+ Using the plotting machine from the opening, express $(-2,5)$ in machine coordinates.
+ With $a=(2,1)$ and $b=(-1,1)$, find the coefficients of $(1,5)$ by elimination. Check by rebuilding.
+ Explain whether $(0,2)$ and $(0,-3)$ span the plane. Give two ways to reach $(0,6)$.
+ Let $a=(3/5,4/5)$ and $b=(-4/5,3/5)$. Verify that they are orthonormal. Express $(5,0)$ in this basis and compare squared lengths.
][
+ The northward change requires five sloping steps. They add five east, so the horizontal step count must be $-2-5=-7$. The coefficients are $(-7,5)$.
+ Solve $2s-t=1$ and $s+t=5$. Addition gives $3s=6$, hence $s=2,t=3$. The sum $(4,2)+(-3,3)$ is $(1,5)$.
+ Both steps have zero horizontal component, so every sum stays vertical. Three first steps or two reversed second steps give $(0,6)$. This example fails both basis conditions.
+ The squared lengths are each $(9+16)/25=1$, and the dot product is $(-12+12)/25=0$. Dotting $(5,0)$ with each yields $(3,-4)$. The squares $9+16=25$ give the same squared length as in the original coordinates.
]

= Intersections and appointments

Two dots move on a display. A drawing of their paths shows a crossing. Stop the animation when the first dot reaches that crossing. The other may still be on its way. A question about motion needs a clock in addition to geometry.

#plate[
  #image("../art/vectors-arrival.svg", width: 98%, alt: "Two sloping paths cross at P. On separate timelines A reaches P at one second and B at two seconds.")
][Both paths contain P. The large marks show the times when A and B actually visit P.]

Measure distance in grid units and time in seconds. A dot with starting position $a$ and constant velocity $v$ has position $a+t v$ at time $t$. Multiplying a velocity in units per second by a time in seconds produces a displacement. Velocity is a vector. Its length is the *speed*.

#worked[Two clocks or one?][
  Suppose $A(t)=(1,1)+t(3,2)$ and $B(s)=(2,5)+s(1,-1)$. To locate the crossing, solve
  $ 1+3t=2+s, quad 1+2t=5-s. $
  Add the equations to get $2+5t=7$. Hence $t=1$ and $s=2$. Substituting in each path gives $(4,3)$. If the clocks began together, the dots missed each other by one second. For an actual meeting we need equal, allowed times. Delaying A's start by one second would work.
]

#pagebreak()
== Watch from a moving dot

Subtract positions at a common time. For two constant velocities the separation vector becomes
$ B(t)-A(t)=(b-a)+t(v_B-v_A). $
A meeting requires this whole vector to vanish. Its length tells you how far apart they are. Subtract velocities before taking lengths. Two equally fast dots can separate quickly if they move in opposite directions.

In our example the separation is $(1,4)+t(-2,-3)$. The horizontal gap vanishes at $t=1/2$. The vertical gap vanishes at $t=4/3$. No common time works. To find closest approach, treat the separation as a moving point and the origin as a target. At the nearest point, separation is perpendicular to relative velocity, giving
$ (1,4) dot (-2,-3)+t(4+9)=0. $
Thus $t=14/13$. Check your time window. A negative answer would describe a closer encounter before the clock started. If the velocities agree, the separation never changes and the projection formula would divide by zero.

#practice[
+ A dot starts at $(3,-5)$ and moves at $(-2,4)$ units per second. Where is it at $t=3$? Find its speed.
+ Let $A(t)=(2t,t)$ and $B(t)=(6-t,2)$. Do they meet for $t>=0$? Give a time and point if possible.
+ A dot at $(3,4)$ moves at $(1,0)$ for $0<=t<=6$. Find its closest point to the origin. Explain the effect of the time restriction.
+ Two dots begin at $(0,0)$ and $(8,1)$ with velocities $(1,2)$ and $(-1,2)$. Find the least separation in the first five seconds. Explain it without calculus.
][
+ The move is $3(-2,4)=(-6,12)$, giving $(-3,7)$. The speed is $sqrt(4+16)=2sqrt(5)$ units per second.
+ The vertical equation requires $t=2$. The horizontal coordinates are then 4 and $6-2=4$. Both dots are at $(4,2)$, at an allowed time.
+ The unrestricted line approaches closest at $(0,4)$ when $t=-3$. Over the allowed interval, the horizontal coordinate starts positive and increases. The closest point is $(3,4)$ at zero seconds.
+ The separation vector is $(8-2t,1)$. Its squared length is $(8-2t)^2+1$, at least 1. The first term vanishes at $t=4$, inside the window, so the least distance is one unit.
]

= From a floor plan to space

A rectangular room has a floor 3 units by 4 units and a height of 12 units. A cable runs straight from one floor corner to the opposite ceiling corner. You can measure its length by making two right triangles, even if you cannot draw the room to scale.

#plate[
  #image("../art/vectors-box.svg", width: 90%, alt: "In a rectangular room the sides of length 3 and 4 give a floor diagonal of 5. That diagonal and a vertical edge of length 12 are legs of a triangle with cable AB as hypotenuse.")
][The floor diagonal and the vertical edge form a second right triangle with the cable. The sketch compresses the height.]

First the floor diagonal has length $sqrt(3^2+4^2)=5$. The cable has length $sqrt(5^2+12^2)=13$. This construction works with arbitrary horizontal changes $x,y$ and vertical change $z$ in mutually perpendicular axes. It gives
$ norm((x,y,z))=sqrt(x^2+y^2+z^2). $

== What survives the extra coordinate?

Add changes component by component. To turn a direction into a unit vector divide *all three* components by the length. The unit direction of the cable, going toward increasing coordinates, is $(3/13,4/13,12/13)$. Each entry measures progress along one axis per unit of cable.

For the dot product, add the product of the third components to the old formula. Expanding $norm(u-v)^2$ still gives $norm(u)^2+norm(v)^2-2u dot v$. Two arrows from a common origin lie in a plane together, so the triangle proof of the angle formula in that plane remains valid. Hence $u dot v=0$ still detects perpendicular directions.

#pagebreak()
#worked[A climbing line][
  A point starts at $(1,2,-1)$ and moves with velocity $(3,-1,2)$ for four seconds. To find where it crosses the level $z=5$, use the third coordinate $-1+2t=5$. The solution $t=3$ lies within the trip. The first two coordinates are $1+9=10$ and $2-3=-1$, so the crossing is $(10,-1,5)$.
]

== When the plan view misleads

Consider the lines $(t,0,0)$ and $(0,s,1)$. Seen from above, they meet at $(0,0)$ in the floor plan. In space their heights always differ by one. Their directions are perpendicular, yet the lines never meet. Lines in space that neither meet nor run parallel are *skew*. This possibility explains why solving two coordinate equations for two parameters still leaves one equation to check.

For a physical sketch, put one pencil on the desk. Hold another horizontally above it at a different angle. Move your head sideways. The apparent crossing slides along the pencils. A real shared point would stay attached to both.

#practice[
+ Find the vector from $P=(-2,5,1)$ to $Q=(4,2,3)$. Find a unit vector pointing from $Q$ toward $P$.
+ At which point does $(2,4,3)+t(-2,1,-1)$ cross the plane $x=0$? Is the crossing on the ray $t>=0$?
+ Compare the lines $(1+t,2t,t)$ and $(3,s,4-s)$. Do they meet? If they do not, classify them.
+ A cube has side length one. Find the angle between a body diagonal and a face diagonal starting at the same corner. Set up coordinates that make the calculation short.
][
+ Subtract to get $(6,-3,2)$ of length $sqrt(36+9+4)=7$. Reverse before normalizing to obtain $(-6/7,3/7,-2/7)$.
+ Set $2-2t=0$, giving $t=1$. Substitution yields $(0,5,2)$. The positive parameter puts this point on the ray.
+ The first coordinate requires $t=2$, then the second requires $s=4$. The heights would be 2 and 0. The directions $(1,2,1)$ and $(0,1,-1)$ are not multiples, so the lines are skew.
+ Choose the common corner as origin and the edges as axes. The two diagonals can be $(1,1,1)$ and $(1,1,0)$. Their product is 2 and lengths $sqrt(3)$ and $sqrt(2)$, giving $arccos(2/sqrt(6)) approx 35.26 degree$.
]

= A plane from one perpendicular

A sheet of glass can be tilted in space. To describe its orientation, attach an arrow sticking straight out of the sheet, like a handle. Slide the glass along the arrow and its orientation stays the same. To pin down its position as well, mark one point that belongs to it.

Let $A$ be that point, with position $a$. Call a nonzero vector perpendicular to the sheet a *normal* $n$. For a point with position $r$ to lie in the plane, the change $r-a$ must be perpendicular to $n$. Conversely, all such changes lie in the plane through $A$ facing along $n$.
$ n dot (r-a)=0, quad n dot r=n dot a. $

#plate[
  #image("../art/vectors-plane.svg", width: 93%, alt: "A and H lie in a plane. P lies above H along the normal direction n. The segment from A to H meets the segment from H to P at a right angle.")
][The move from A to H stays in the plane. The shortest move from H to P runs parallel to the normal.]

For $n=(2,-1,2)$ through $A=(1,0,2)$ the equation is $2x-y+2z=6$. The constant comes from $n dot a=2+0+4$. Doubling all four coefficients describes exactly the same plane. Doubling just the right side moves it.

== Find the foot of a perpendicular

#worked[The gap above the sheet][
  Where is the closest point to $P=(4,3,5)$ on this plane? Let $p$ denote its position and go back along the normal by writing $h=p-k n$. Insert this into $n dot h=6$ to get
  $ n dot p-k(n dot n)=6. $
  Here $n dot p=8-3+10=15$ and $n dot n=9$, so $k=1$. The foot is $(2,4,3)$, which satisfies $4-4+6=6$. The distance is $norm(k n)=3$. Any other point adds a perpendicular sideways move and increases the squared distance.
]

For the general plane $n dot r=c$, the same substitution gives a signed gap $(n dot p-c)/norm(n)$. Taking its absolute value gives the distance. The sign says which side of the oriented plane contains $P$. Reversing the normal and $c$ reverses the sign.

== Send a line through the plane

On a line $r=b+t d$ the quantity $n dot r$ changes at rate $n dot d$ per unit of parameter. Set $n dot b+t(n dot d)=c$. If the rate is nonzero, exactly one parameter works. With rate zero, the line stays at one level. The whole line belongs to the plane if $n dot b=c$, and it misses the plane otherwise.

This test matters even for a ray aimed at a screen. After solving, check that the parameter is nonnegative. A solution behind the projector will never appear on its screen.

#practice[
+ Give an equation for the plane through $(3,0,-1)$ with normal $(1,2,-3)$. Is $(2,2,0)$ on it?
+ Find the distance from $(1,1,1)$ to $x+2y+2z=11$ and the nearest point.
+ Does the ray $(1,0,0)+t(1,1,0)$ for $t>=0$ reach $2x-y+2z=0$? How does your answer change for the entire line?
+ Construct two distinct parallel lines with direction $(1,1,0)$ such that one lies in $x-y+z=2$ and the other misses it. Prove your claim for every parameter.
][
+ The constant is $3+0+3=6$, so $x+2y-3z=6$. The proposed point gives $2+4-0=6$ and belongs.
+ The normal has length 3. The signed gap is $(5-11)/3=-2$, so the distance is 2. Subtract $(-6/9)(1,2,2)$ from $(1,1,1)$ to obtain $(5/3,7/3,7/3)$.
+ Substitution gives $2+2t-t=0$ or $t=-2$. The ray misses. The entire line meets the plane at $(-1,-2,0)$.
+ Take $(t,t,2)$ and $(t,t,0)$. Both have the required direction. In the equation the first two coordinates cancel identically, leaving 2 on the first line and 0 on the second.
]

= Area with a direction

A triangle in a drawing program is given by three corners in space. To shade it you need a direction perpendicular to its face. To measure it you need an area. One operation supplies both, once you choose an order for the corners.

== Begin on the floor

Let $u=(a,b)$ and $v=(c,d)$ with $u$ nonzero. A quarter turn counterclockwise sends $u$ to $(-b,a)$, a perpendicular of the same length. The signed height of $v$ above the base along $u$ is its component in this perpendicular direction, $(a d-b c)/norm(u)$. Multiply by the base length. The parallelogram has area $abs(a d-b c)$, the absolute determinant from our basis test.

#plate[
  #image("../art/vectors-area.svg", width: 94%, alt: "Two vectors u and v span a parallelogram. In the plane a perpendicular segment h meets the base along u. In space the cross product points out of the face.")
][Base times height gives area on the left. On the right, the arrow perpendicular to the face carries that area as its length.]

== The cross product in space

Use right-handed coordinates. Curl the fingers of your right hand from the positive $x$ direction toward positive $y$ through a quarter turn. Your thumb should point along positive $z$. For $u=(a,b,c)$ and $v=(d,e,f)$ define
$ u times v=(b f-c e, c d-a f, a e-b d). $
Each coordinate uses a signed two-dimensional area. For example the third ignores the heights and measures the shadow on the $x y$ plane. To remember the signs, cycle through the ordered pairs of axes $(y,z)$, $(z,x)$, $(x,y)$.

#worked[Why does it point out of the face?][
  Dotting with $u$ makes the terms cancel in pairs.
  $ a b f-a c e+b c d-a b f+a c e-b c d=0. $
  Swapping $u,v$ negates every cross product entry, so its dot product with $v$ vanishes too. For nonparallel nonzero vectors the right-hand rule chooses its side. Curl from the first arrow toward the second through the smaller angle. The thumb gives the cross product direction.
]

To check the magnitude, expand $norm(u)^2 norm(v)^2-(u dot v)^2$. Products of matching squares like $a^2 d^2$ cancel. Group the six remaining squared terms and three mixed terms into
$ (b f-c e)^2+(c d-a f)^2+(a e-b d)^2. $
This is $norm(u times v)^2$. Using the cosine formula and $1-cos^2 theta=sin^2 theta$ shows that the length is $norm(u)norm(v)sin theta$ for nonzero vectors. This is base times perpendicular height. Parallel arrows give a zero cross product and leave the normal undetermined.

== A triangle and a box

#worked[Three corners on a sloping face][
  Use $A=(1,0,1)$, $B=(3,0,1)$, $C=(1,3,5)$. The sides from $A$ are $(2,0,0)$ and $(0,3,4)$. Their cross product is $(0,-8,6)$ with length 10. Half the parallelogram gives triangle area 5. Dividing by 10 gives one unit normal $(0,-4/5,3/5)$. The reversed order gives its negative.
]

Add a third edge $w$ to make a slanted box. The height is the absolute component of $w$ along the unit normal. Multiplying by the base area cancels the normalizing factor. Thus the volume is $abs((u times v) dot w)$, also zero for a collapsed base. A zero value says the three steps cannot fill space.

#practice[
+ Find $(1,0,0) times (0,0,1)$ and check its direction by reversing the order.
+ Compute $(1,2,0) times (0,1,2)$ and verify both perpendicularities. Find the parallelogram area.
+ Find a plane through $(1,0,0)$, $(0,2,0)$ and $(0,0,3)$. Check each point in your equation.
+ A box has edges $(2,0,0)$, $(1,3,0)$ and $(4,-5,2)$. Find its volume. Explain why changing the first two coordinates of the last edge has no effect.
+ The corners $(1,2,3)$, $(2,4,6)$ and $(3,6,9)$ produce zero triangle area. How many planes contain them? Justify using their two side vectors.
][
+ The cyclic formula gives $(0,-1,0)$. Reversing gives $(0,1,0)$, as the orientation changes sign.
+ The result is $(4,-2,1)$. The two dot products are $4-4+0$ and $0-2+2$, both zero. Its length $sqrt(16+4+1)=sqrt(21)$ is the area.
+ Use sides $(-1,2,0)$ and $(-1,0,3)$ from the first corner. Their cross product is $(6,3,2)$, so $6x+3y+2z=6$. Each intercept gives a single nonzero summand equal to 6.
+ The first two edges give $(0,0,6)$ as cross product. Dotting with the third gives 12, so the volume is 12 cubic units. Only the vertical component affects the perpendicular height.
+ The sides $(1,2,3)$ and $(2,4,6)$ are parallel. The corners lie on a line. Every plane obtained by rotating one containing plane about that line still contains all three points, giving infinitely many choices.
]

= A different arrow at every point

A map of wind supplies a velocity at each location. Slide one arrow elsewhere and you lose the connection to its measurement site. The object we need is a *vector field*, a rule assigning a vector to every point of a region.

Take $F(x,y)=(x,y)$ and $G(x,y)=(-y,x)$. At $(2,1)$ the first gives $(2,1)$ and the second $(-1,2)$. Their lengths match. To sketch a field, sample several points and draw each arrow from its own point. Pick a common multiplier for drawing lengths so arrows stay readable.

#plate[
  #image("../art/vectors-fields.svg", width: 94%, alt: "Arrows for F radiate from the origin. Those for G point counterclockwise around it. Farther from the origin both fields have longer arrows, with zero length at the center.")
][The sampled arrows for F and G have been shortened by the same factor. A dot alone at the center records zero velocity.]

== A local arrow and a whole journey

At every nonzero point, $F$ points directly away from the origin. For $G$ the dot product $(x,y) dot (-y,x)=0$ proves that its arrows run tangent to circles centered at the origin. A particle following this velocity continuously turns counterclockwise. Why should it stay at a fixed radius?

One way to check is to write down the motion. A point traveling around a circle of radius $R$ at one radian per second has speed $R$ because a radian measures arc length divided by radius. The velocity is tangent and points counterclockwise. The vector $(-y,x)$ has exactly this direction and length $sqrt(x^2+y^2)=R$. Thus the circular trip obeys the field at every instant.

#pagebreak()
#worked[Stepping through a field][
  Start at $(1,0)$ and use $G$ in coordinate units per second. Guess a new position every half second by using the current velocity for that whole step. The first step gives $(1,0)+0.5(0,1)=(1,0.5)$. Read the field again there. The second step gives
  $ (1,0.5)+0.5(-0.5,1)=(0.75,1). $
  This point has length $1.25$. The true trip stayed at radius 1. Holding a tangential velocity fixed over each step sent us beyond the circle.
]

== Diagnose an approximation

For step duration $h$ and current position $r=(x,y)$ the new point is $r+h G(x,y)$. Expand its squared length. The mixed term vanishes by perpendicularity, and $norm(G(x,y))=norm(r)$. Hence the new squared radius is $(1+h^2)norm(r)^2$. With positive step duration, every single step starting away from the center increases the radius. Smaller steps reduce the error. They do not remove the geometric cause.

#practice[
+ Sketch $F$ and $G$ at $(-2,1)$ and $(0,-3)$. Which velocity is larger in magnitude at each point?
+ The field $H(x,y)=(2,-1)$ is constant. From $(1,4)$ predict the position after two seconds using four equal steps. Is there any error from holding the velocity fixed?
+ Apply four quarter-second steps to $G$ from $(1,0)$. Use the squared-radius rule to find the final radius without computing all coordinates. Compare it with the two-step result.
+ A field $K(x,y)=(-y,x-2)$ has a stationary point. Find it and explain the shape of paths about that point.
][
+ At $(-2,1)$ the vectors are $(-2,1)$ and $(-1,-2)$, both length $sqrt(5)$. At $(0,-3)$ they are $(0,-3)$ and $(3,0)$, both length 3. The pair always differs by a quarter turn.
+ Each step adds $(1,-0.5)$. The four moves total $(4,-2)$ and finish at $(5,2)$. Since the velocity actually stays fixed, the steps give the exact displacement.
+ Each squared radius gains a factor $1+1/16=17/16$. Four steps give final radius $(17/16)^2=289/256 approx 1.129$. This is closer to 1 than $1.25$.
+ Solve $-y=0$ and $x-2=0$ to get $(2,0)$. In translated coordinates $X=x-2$ and $Y=y$, the field is $(-Y,X)$. Its moving paths are circles about $(2,0)$ traced counterclockwise.
]

= A crossing in two currents

A simulation gives your boat a fixed speed of 5 meters per second relative to the water. The far bank is 160 meters north. Your landing lies directly opposite the start. In the nearer half of the channel the water moves east at 6 meters per second. In the farther half it is still. The boundary runs parallel to the banks. You can choose your heading instantly.

Before calculating, sketch a possible crossing. Can the boat go due north over the ground in the first half? Can it still reach the landing? The two questions have different answers.

== Three velocities

Use east and north coordinates in meters. During a short interval the boat moves relative to the water, while that patch of water moves relative to the bank. Adding the displacements and dividing by the same time gives
$ v_"ground"=v_"boat in water"+v_"current". $
Even a boat pointing due west can supply only $-5$ in the first component, leaving at least $+1$ over the ground. The first half must carry the boat downstream. Yet a westward correction can continue after the water stops moving.

#plate[
  #image("../art/vectors-river.svg", width: 97%, alt: "The boat aims northwest. An eastward current carries it northeast to M. Beyond M it heads northwest through still water and reaches the landing directly north of its start.")
][The two colored arrows add to the first ground displacement. After the midpoint M, only the boat's own motion remains.]

#pagebreak()
#worked[One heading for the entire trip][
  Try a heading with boat velocity $(-3,4)$. Its length is 5. In the first band add $(6,0)$ to get $(3,4)$. The time to cover 80 meters north is $80/4=20$ seconds, with a drift of $3 times 20=60$ meters east. In the next 20 seconds the ground velocity is $(-3,4)$. The trip ends at $(60,80)+(-60,80)=(0,160)$.
]

Why did that choice work? With a fixed heading $(a,b)$ and $b>0$, both bands take $80/b$ seconds. Total eastward change is $(2a+6)80/b$. Requiring zero forces $a=-3$, and $a^2+b^2=25$ forces $b=4$. The successful constant heading is unique.

== Plan for unequal bands

Let the moving band have width $w$ out of total width $W$ and speed $c$ east. A constant heading spends a fraction $w/W$ of the time in that band, because the cross-channel speed stays fixed. The eastward component required of the boat is therefore $-c w/W$. If its magnitude equals the full boat speed, there is no northward component left. A constant heading with progress requires a strict inequality.

This argument uses time weights. Changing heading between bands can change the time spent in each. Then the average current sampled by the boat must be calculated from the new times. Drawing only an average arrow before working out those times can change the answer.

#practice[
+ In the original channel, point due north throughout. Where and when will you reach the far bank? Why is that the shortest possible time to reach any point there?
+ Now let the 6-meter-per-second current fill only the first 40 meters. Find the constant heading as a velocity vector and the total time to land opposite. Give an exact answer before rounding.
+ Suppose the original moving band actually flows at 7 meters per second, but you keep the original $(-3,4)$ heading. Find the landing error. If the current speed is uncertain by up to $0.4$ meters per second around 6, bound the error.
+ Try to improve the 40-second crossing. In the original channel use $(0,5)$ through the water in the first band, then aim directly from the resulting midpoint to the landing. Calculate the time. Check whether your route improves on the constant heading.
+ Design a two-heading route with a first-band ground displacement $(80,80)$. Solve for the feasible travel times in the first band, then test whether the full route beats 40 seconds. Explain why two times might be physically valid.
][
+ The northward speed is 5 in both bands, so each takes 16 seconds. The first adds $6 times 16=96$ meters east. You finish at $(96,160)$ after 32 seconds. A northward component cannot exceed the whole speed of 5 since the current has no northward part. Thus $160/5$ is a lower bound.
+ The moving fraction is $40/160=1/4$. Set $a=-6/4=-3/2$, then $b=sqrt(25-9/4)=sqrt(91)/2$. The boat velocity is $(-3/2,sqrt(91)/2)$. Total time is $320/sqrt(91) approx 33.55$ seconds.
+ The first band now contributes $4 times 20=80$ meters east and the second still contributes 60 west. You land 20 meters east. For error $delta$ in current speed the change is $20 delta$ meters, since the duration stays fixed. Its magnitude is at most 8 meters.
+ The first 16 seconds lead to $(96,80)$. The remaining distance is $sqrt(96^2+80^2)=16sqrt(61)$ meters. With still water the total is $16+16sqrt(61)/5 approx 40.99$ seconds. The initial time saving is lost in a longer correction.
+ For first-band duration $t$ the required boat velocity is $(80/t-6,80/t)$. Put $s=80/t$. Then $(s-6)^2+s^2=25$ gives $2s^2-12s+11=0$, so $s=(6 plus.minus sqrt(14))/2$. Both are positive and both headings have speed 5. The larger $s$ gives $t=160/(6+sqrt(14)) approx 16.42$ seconds. Still water takes $80sqrt(2)/5 approx 22.63$ seconds. The total is about $39.05$ seconds, an improvement. The smaller $s$ gives $t=160/(6-sqrt(14)) approx 70.85$ seconds and a total near $93.48$ seconds. The boat fights more of the eastward current on that route. Both ground velocities lie along the same diagonal.
]
