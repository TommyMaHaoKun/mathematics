#import "../press.typ": *
#show: course.with("discrete-geometry", 15, 18, [How do a handful of survey marks determine a fence, a service region or a plan for guarding a gallery?])
#start[You can plot coordinates, use the Pythagorean theorem, solve linear equations, and find areas of triangles and rectangles.][You will build a convex hull, prove an area rule for grid polygons, and give constructions and lower bounds for covering a site.]

= Which posts hold the fence?

A surveyor drives eight posts into a flat field. Imagine looping a large rubber band around all eight and letting it tighten. Predict which posts will change its direction, which will just touch a straight stretch, and which will lie inside. Trace your prediction on the grid.

#plate[
  #image("../art/discrete-geometry-posts.svg", width: 68%, alt: "Survey posts A (0,0), B (4,0), C (6,2), D (4,5), E (1,4), F (2,2), G (3,1) and H (2,0).")
][A grid interval is one unit. Try removing H, then putting it back. Does it make a corner?]

A region is *convex* if the straight segment joining any two points of the region lies entirely in it. A filled disk and a filled rectangle are convex. A circular rim alone fails the test. The segment joining opposite points cuts across the missing interior.

The *convex hull* of a set of points is the smallest convex region containing them. One way to define it is to intersect all convex regions containing the points. Their intersection still contains every given point. If two points belong to the intersection, the segment between them belongs to each region and hence to the intersection. This proves the definition works.

#pagebreak()
== Points forced by other points

Any convex fence plan containing A and B must contain the entire segment AB. That includes H. Any such plan containing A and C must also contain G, their midpoint. What about F? Look at the point $(3,0)$ on AB. The segment from E to this point has midpoint $(2,2)$, exactly F.

#plate[
  #image("../art/discrete-geometry-hull.svg", width: 98%, alt: "A convex pentagon ABCDE surrounds F and G. H lies on AB. Dashed segments from A to C and E to (3,0) explain the two interior points.")
][The dashed construction uses the fact that a convex region contains whole segments, even between newly constructed points.]

The pentagon ABCDE is convex and contains all the posts. Conversely a convex region containing its five corners contains the whole pentagon. Draw the segments from A to C and D to split it into triangles. Each triangle is filled by segments from one vertex to the opposite side. Thus the pentagon is the hull.

== A test for a genuine corner

An *extreme point* of a convex region never lies strictly between two other points of the region. For a convex polygon these are exactly its corners. To certify a corner, slide a straight ruler toward the posts from outside. If one post alone makes first contact, it is a corner.

#pagebreak()
#worked[Find a ruler direction that singles out B][
  A vertical ruler approaching from the right touches C first. To make B first, consider the parallel lines $x-2y=k$. Slide from a large value of $k$ toward smaller ones. The scores $x-2y$ at A through H are
  $ 0, 4, 2, -6, -7, -2, 1, 2. $
  B alone has the largest score. Every segment between lower-scoring points also has lower score, since the score varies linearly along a segment. Thus B is forced to be a corner.
]

Such a ruler at first contact is a *supporting line*. The entire hull lies in one of the two closed half-planes it bounds. When several posts touch the ruler, check which posts are the ends of the contact segment. A post between them can lie on the boundary without being a corner.

#practice[
+ Use horizontal or vertical supporting lines to certify A, C and D as corners. Which coordinate do you maximize or minimize?
+ Find the post maximizing $y-x$. How does this finish a certificate for all five corners?
+ Give the hull of the four points $(0,0)$, $(3,0)$, $(2,0)$ and $(7,0)$. Which are its extreme points? Does it have positive area?
+ Prove that the intersection of two convex sets is convex. Give a pair of convex sets whose union fails to be convex, even though they meet.
][
+ A alone minimizes $x$ at zero. C alone maximizes $x$ at six. D alone maximizes $y$ at five. Each corresponding line touches just one post.
+ At A through H the scores are $0,-4,-4,1,3,0,-2,-2$. E is the unique maximum. Together with the first answer and the ruler for B, this certifies all five corners.
+ The hull is the entire segment from $(0,0)$ to $(7,0)$. It must contain that segment by convexity, and the segment already contains all the points. Only its two ends are extreme. It lies on one line and has area zero.
+ Two points in the intersection are in each set, so both sets contain the entire joining segment. Their intersection contains it too. For the union take the horizontal and vertical unit segments from the origin. They meet at the origin, but the segment joining their other ends contains $(1/2,1/2)$ outside the union.
]

= Left, right or straight?

Stand at A and face B. Which side of the directed line AB holds C? A drawing gives a good guess. A calculation can still settle the question when the points are nearly in line.

#plate[
  #image("../art/discrete-geometry-turn.svg", width: 75%, alt: "A at (1,1) points toward B at (6,3). C at (2,5) lies on the left and D at (5,1) lies on the right.")
][The arrow from A toward B sets the direction. Face the other way and the words left and right exchange roles.]

Take horizontal and vertical changes from A to B to be $(u,v)$ and those from A to C to be $(r,s)$. Define the *orientation determinant*

$ D(A,B,C)=u s-v r. $

For distinct A and B, a positive result puts C to the left, a negative result puts it to the right, and zero puts all three points on one line.

#worked[Use both differences from the same point][
  In the picture $A=(1,1)$, $B=(6,3)$ and $C=(2,5)$. The two changes are $(5,2)$ and $(1,4)$. Thus $D(A,B,C)=5 times 4-2 times 1=18$. For the point at $(5,1)$ the second change is $(4,0)$, giving $5 times 0-2 times 4=-8$.
]

#pagebreak()
== Why this difference measures a turn

Turn the step $(u,v)$ counterclockwise through a right angle. The new step $(-v,u)$ has the same length and points left. Drop a perpendicular from C to the line AB. The foot may fall beyond B or behind A. Reaching C from A consists of some multiple $t$ of the original step and some multiple $w$ of the leftward step.

#plate[
  #image("../art/discrete-geometry-foot.svg", width: 73%, alt: "The perpendicular foot H lies on AB. The segment from A to H is a multiple of the base step, and HC is a multiple of its quarter turn.")
][In this drawing the foot H lies between A and B. If the foot lies behind A, the first multiple is negative.]

$ (r,s)=t(u,v)+w(-v,u). $

Here the pair notation means that $r=t u-w v$ and $s=t v+w u$. Substituting gives

$ u s-v r=u(t v+w u)-v(t u-w v)=w(u^2+v^2). $

Because $u^2+v^2$ is positive, the determinant has the sign of $w$. That gives the side test. Let $L$ be the length AB. The triangle has base $L$ and height $|w|L$, so twice its area is $|w| L^2=|D(A,B,C)|$. In the previous grid drawing, ABC has area $18/2=9$ and ABD has area $abs(-8)/2=4$.

#pagebreak()
== Test whether two segments meet

#plate[
  #image("../art/discrete-geometry-segments.svg", width: 96%, alt: "Two segments can cross in their interiors, touch at one endpoint, or overlap along a smaller segment. In the overlap example the common part runs from C to B.")
][Two endpoints on a common line still need a position check. In the final picture the shared segment is CB.]

For a proper crossing of AB and CD, the points C and D must lie on strictly opposite sides of the line AB. We also need A and B on strictly opposite sides of the line CD. Test both pairs of signs. If both tests pass, each segment crosses the other's line at an interior point. The two lines have just one intersection, so it belongs to both segments.

If a determinant is zero, check that endpoint separately. For example, when C is on line AB, it lies on segment AB exactly when its coordinates are between the corresponding endpoint coordinates, including equality. Check both coordinates so vertical lines work too. This handles touching and overlap for segments with distinct ends.

#worked[One sign change can be misleading][
  Take $A=(0,0)$, $B=(2,0)$, $C=(3,-1)$ and $D=(3,1)$. The last two lie on opposite sides of line AB. However, their vertical segment meets that line at $(3,0)$, beyond B. The reverse tests give $D(C,D,A)=6$ and $D(C,D,B)=2$, both positive. That catches the missed intersection.
]

#practice[
+ For $A=(0,0)$, $B=(3,1)$ and $C=(1,4)$, compute the orientation and area. What changes if you exchange B and C?
+ Do the segments from $(0,0)$ to $(4,4)$ and from $(0,3)$ to $(4,1)$ cross properly? Show both pairs of signs.
+ Two points P and Q are $(0,2)$ and $(0,5)$. The points $(0,1)$ and $(0,4)$ both give zero in the side test for PQ. Which is on the segment?
+ A triangle has integer coordinates. Explain why its area must be an integer or an integer plus one half. Give an example of each.
][
+ The determinant is $3 times 4-1 times 1=11$. The turn is left and the area is $11/2$. Swapping the two changes gives $1 times 1-4 times 3=-11$, reversing the sign and keeping the area.
+ With the first segment as the directed base the results are 12 and $-12$. For the second base the changes to the other endpoints are $(0,-3)$ and $(4,1)$, giving $-12$ and 12. Both pairs have opposite signs, so the segments cross properly.
+ The height must lie between 2 and 5. Thus $(0,4)$ lies on the segment and $(0,1)$ lies on the extended line only.
+ Integer differences give an integer determinant. Taking its absolute value and dividing by two gives the stated possibilities. With one corner at the origin and the other two on the positive axes, leg lengths 2 and 1 give area 1. Leg lengths 1 and 1 give area $1/2$.
]

= Walk the boundary

The rubber band told us what to draw. Now suppose the posts arrive as a list of coordinates, with no sketch. We want the extreme posts in counterclockwise order. Keep the field to your left as you walk.

#plate[
  #table(columns: 9, align: center, inset: (x: .47em, y: .45em),
    [Post], [A], [B], [C], [D], [E], [F], [G], [H],
    [$x$], [0], [4], [6], [4], [1], [2], [3], [2],
    [$y$], [0], [0], [2], [5], [4], [2], [1], [0])
][Read down a column for one post. Start at A, the leftmost among the lowest posts.]

From a known corner P, test another post Q by computing $D(P,Q,R)$ for every post R. If a negative result occurs, reject Q. Something lies to the right of PQ. If every result is nonnegative, the line supports the hull. For several accepted posts along one ray, take the farthest. It is the other end of the contact segment.

#worked[Check the first two sides][
  From A, both H and B lie along the bottom supporting line. B is farther, so record AB and move to B.

  At B, try G. We have $G-B=(-1,1)$ and $C-B=(2,2)$, writing subtraction of points for their coordinate changes. The determinant is $(-1) times 2-1 times 2=-4$. C is on the wrong side. Reject BG.

  Try BC instead. In order A through H the determinants are $8,0,0,10,14,8,4,4$. All are nonnegative. Move to C.
]

#plate[
  #image("../art/discrete-geometry-wrap.svg", width: 99%, alt: "From B the candidate BG cuts through the hull and leaves C on the right. The directed edge BC keeps every post on the left or on the line.")
][Extending the candidate line helps reveal a wrong turn. The test checks every post, even far from the candidate segment.]

== Why the walk comes back

Why is the hull of finitely many noncollinear posts a polygon? Start with a triangle of posts and add the rest one at a time. A post already in the hull changes nothing. For an outside post X, join X to every point of the old hull. Two such segments on different rays span a filled triangle in this union, since the base lies in the old hull. Two on the same ray simply overlap. So the union is convex and is exactly the new hull.

Each segment first meets the old hull on some side. Thus we have added just the triangles from X to those sides. The boundary is still made of straight pieces. Only X can be a new corner. Every other added point lies strictly between X and a point of the old hull. In particular all final corners are posts. A supporting line containing two distinct posts touches along a whole side.

At a corner there are two incident sides. Exactly one leads away with the hull to the left. The other would be walked backward, putting interior points to the right. Taking the farthest post along the accepted side therefore reaches the next corner. Following the sides in order returns to the starting corner after visiting all the others once. This method is called *gift wrapping*.

The starting rule also needs a reason. The lowest posts lie on a horizontal supporting line. The leftmost of them is an end of the contact segment, hence a corner. If there is just one lowest post, the line touches only that corner.

== Keep the exceptional cases visible

Remove duplicate positions before starting. An empty list gives an empty hull. If there is just one point, its hull is that point. If all the points are collinear, the hull is the segment between the two extreme positions. Sort by horizontal coordinate unless the line is vertical, in which case use height. The ordinary polygon walk assumes a genuine interior.

#practice[
+ Complete the boundary walk from C. Check CD, DE and EA by listing the determinants for A through H on each side.
+ A student keeps the nearest acceptable post when several are on one ray. In our example what is recorded first? Which claim about the output fails?
+ Add a post J at $(5,1)$. Does it become a corner? What if the post is instead placed at $(6,1)$?
+ With $n$ distinct posts and $h$ hull corners, bound the number of determinant checks if at each corner you try every other post against every remaining post. How could an early rejection save work?
][
+ CD gives $22,10,0,0,11,12,11,16$. DE gives $11,15,11,0,0,7,11,13$. EA gives $0,16,22,11,0,6,11,8$. All other posts lie to the left in each case, so the tour closes as A, B, C, D, E, A.
+ The first edge would be AH. H is strictly between A and B, so the list would include a point that is not extreme. At such a point the proof using two distinct incident sides no longer applies.
+ The first J is the midpoint of BC and adds no corner. For the second, $D(B,C,J)=2 times 1-2 times 2=-2$, placing it beyond the old supporting line. It uniquely maximizes $x-y$ with score 5 among the enlarged set, so it is a corner.
+ Each corner has $n-1$ candidates. With the two endpoints omitted, each candidate needs at most $n-2$ tests. Thus $h(n-1)(n-2)$ is an upper bound. A single negative determinant lets you reject a candidate immediately.
]

= Split a polygon into triangles

A fence around an L-shaped court turns inward at one corner. A shortcut connecting two corners can now leave the court. A *simple polygon* has a closed boundary whose sides meet only at shared endpoints of consecutive sides. We include the interior and boundary when speaking of its region.

#plate[
  #image("../art/discrete-geometry-notch.svg", width: 99%, alt: "The L-shaped polygon ABCDEF. Segment BE crosses the missing upper-right part. The three interior diagonals AD, BD and DF split the region into four triangles.")
][On the left, a proposed shortcut crosses the missing corner. On the right, all diagonals stay inside.]

A *triangulation* divides a polygon into triangles by noncrossing internal diagonals between vertices. Here we count only the corners of the polygon, with no new points added. Count the triangles on the right. If D moves slightly while the triangulation stays valid, all four triangles survive. Can another choice of diagonals change their number?

== Count by cutting

In a convex polygon, choose one vertex and draw all diagonals from it. This fan uses $n-3$ diagonals and gives $n-2$ triangles. For an arbitrary triangulation, cut along one of its diagonals. If the smaller polygons have $p$ and $q$ vertices, then $p+q=n+2$, since both ends of the cut are counted twice.

Assume the triangle count holds for smaller polygons. The pieces give $(p-2)+(q-2)=n-2$ triangles. Their diagonals, plus our cut, give $(p-3)+(q-3)+1=n-3$ diagonals. The starting case of a single triangle has one triangle and no diagonals. This proves both formulas by induction whenever a triangulation is supplied.

== Is there always a diagonal to start with?

For a simple polygon with at least four vertices, choose a corner with interior angle less than $180 degree$. One exists. Tilt a supporting line slightly so its first contact is a single corner. The incident sides run into the same half-plane, and the interior lies there too. Call this corner A and its two neighbors B and F.

#plate[
  #image("../art/discrete-geometry-ear.svg", width: 61%, alt: "At convex corner A of the L-shaped court the triangle ABF contains another vertex D. A line through D parallel to BF bounds a smaller triangle next to A. AD stays inside it.")
][The dashed line through D is parallel to BF. The triangle on A's side of that line contains no other corner in its interior.]

Look inside triangle ABF, including the side BF. If it contains no further polygon vertex, BF is an internal diagonal. No other boundary edge can cross into this triangle through AB or AF. To reach its interior and leave through BF alone, a straight edge would have to cross the same line twice. An edge ending inside would give a vertex there. Thus the triangle next to A is clear.

If there are other vertices in the triangle, pick one, D, farthest from line BF toward A. Draw the line through D parallel to BF. The smaller triangle cut off next to A is clear by the same argument, with any tied vertices lying on its base. The open segment AD lies inside that clear triangle. It begins inside the polygon at A and meets no boundary before D, so AD is an internal diagonal.

Cut along the diagonal and repeat on the smaller polygons. This proves that every simple polygon can be triangulated. Straight intermediate marks on a side can be left out during a cut and restored by joining each mark to the opposite corner of its adjacent triangle.

#pagebreak()
== A triangle we can peel away

A triangle of a triangulation with two original polygon sides is called an *ear*. For a polygon with at least four corners, every triangle uses at least one internal diagonal. Add up the numbers of internal diagonals used by the individual triangles. Each diagonal belongs to two triangles, so the sum is $2(n-3)$.

If each of the $n-2$ triangles used two diagonals, this sum would be $2(n-2)$, two higher. A triangle with one diagonal reduces the total by one, while a triangle with three raises it. At least two triangles must therefore use just one diagonal. Either of those ears can be cut away to leave a smaller polygon.

#worked[All diagonals or one triangulation?][
  A convex hexagon has three diagonals in any one triangulation. How many candidate diagonals are there in all? Each of six corners can join three nonneighbors, but counting from both ends repeats every diagonal. The total is $(6 times 3)/2=9$. Some of these cross, which prevents using them all together.
]

#practice[
+ How many triangles and diagonals are in a triangulation of a simple eleven-corner polygon? What is the sum of its interior angles?
+ In a convex octagon, count all candidate diagonals and compare with the number used in one triangulation.
+ A diagonal cuts a polygon into a pentagon and a heptagon. How many vertices did the original polygon have? Check the triangle count by adding the counts of the pieces.
+ A convex pentagon is to be triangulated. Show that every triangulation is a fan from one vertex and count the possibilities.
][
+ There are $11-2=9$ triangles and $11-3=8$ diagonals. The triangles partition the angles at the original corners, so the interior angle sum is $9 times 180 degree=1620 degree$.
+ Each of eight corners has five nonneighbors. Dividing by two gives $(8 times 5)/2=20$ candidate diagonals. A triangulation uses $8-3=5$.
+ The two endpoints were counted twice, so the original had $5+7-2=10$ vertices. The pieces give $3+5=8$ triangles, equal to $10-2$.
+ Two diagonals are needed. If one is drawn, it cuts off a triangle, leaving a quadrilateral. Each diagonal of that quadrilateral uses one endpoint of the first cut, so both diagonals share a corner. There is one fan for each of the five choices of that corner, giving five triangulations.
]

= Area from a walk around the edge

The surveyor has recorded a fence as a list of corners in walking order. Can we find the area without plotting the posts or finding the heights of many triangles? The orientation test contains just the quantity we need.

For two points $P=(x,y)$ and $Q=(u,v)$ define a directed edge contribution

$ C(P,Q)=x v-y u. $

This is the orientation determinant of the origin, P and Q. Its magnitude is twice their triangle's area. Reversing an edge changes its sign. Keep the signs until the end.

== Try a single triangle first

For a triangle PQR, subtract P from Q and R and expand the orientation determinant. The two products involving only the coordinates of P cancel. What remains is

$ D(P,Q,R)=C(P,Q)+C(Q,R)+C(R,P). $

If we walk around the triangle counterclockwise, the result is twice its area. A clockwise walk gives the negative of twice its area.

#plate[
  #image("../art/discrete-geometry-cancel.svg", width: 77%, alt: "Four counterclockwise triangles fill the L-shaped court. Internal diagonals AD, BD and DF carry two opposite arrows each. Outer sides have one arrow.")
][Each internal diagonal receives two opposite directions when the triangles are walked counterclockwise.]

== Add the triangles

Triangulate any simple polygon. Walk around each triangle counterclockwise, so its interior stays to your left. The triangles on either side of a diagonal use it in opposite directions. Their two edge contributions cancel. The outer boundary edges are counted once each, in counterclockwise order. The sum of the triangle determinants therefore equals the sum of the boundary contributions.

#idea[The shoelace formula][
  List the corners in boundary order, returning to the first one. For each directed side, multiply the first horizontal coordinate by the next vertical one and subtract the other cross-product. Add these differences, take the absolute value and divide by two.

  $ A=1/2 abs(sum_(i=1)^n (x_i y_(i+1)-y_i x_(i+1))). $

  Here $(x_(n+1),y_(n+1))$ repeats the first corner. The absolute value at the end allows either walking direction.
]

#worked[The five-corner field][
  For A, B, C, D, E in the opening survey, use only the boundary corners. H on the straight stretch can be omitted. Check the two products in the CD row.

  #table(columns: 3, align: center,
    [Side], [Coordinates], [Contribution],
    [AB], [$(0,0)$ to $(4,0)$], [$0$],
    [BC], [$(4,0)$ to $(6,2)$], [$8$],
    [CD], [$(6,2)$ to $(4,5)$], [$30-8=22$],
    [DE], [$(4,5)$ to $(1,4)$], [$16-5=11$],
    [EA], [$(1,4)$ to $(0,0)$], [$0$])

  The sum is 41. The field has area $41/2=20.5$ square units. A triangle fan from A gives doubled areas 8, 22 and 11, confirming the result.
]

#pagebreak()
== Why keep negative terms?

Shift the L-shaped court away from the origin. Its corners in order are now $(4,3)$, $(10,3)$, $(10,5)$, $(6,5)$, $(6,8)$ and $(4,8)$. The six contributions are $-18,20,20,18,16,-20$. Their sum is 36, giving area 18. The bottom rectangle has area $6 times 2=12$ and the upper leg adds $2 times 3=6$.

Taking each term's absolute value first would give area 56. The little triangles from the origin overlap outside the court. Their signs are what allow those external regions to cancel. The proof by triangulation works for any position of the origin.

#practice[
+ Find the area of the polygon with successive corners $(1,1)$, $(5,1)$, $(4,4)$ and $(1,3)$. Check by splitting along a diagonal.
+ Reverse the walking order in the preceding question. What happens to the signed sum and to the area?
+ Insert H at $(2,0)$ between A and B in the field. Why does the area stay fixed? Explain for any point inserted along a straight side.
+ Apply the edge sum to $(0,0)$, $(4,4)$, $(0,4)$, $(4,0)$ in this order. Why is the result misleading if the intended shape is a square? Give a correct order.
][
+ The contributions are $-4,16,8,-2$, totaling 18. The area is 9. The diagonal from $(1,1)$ to $(4,4)$ gives two triangles with doubled areas 12 and 6, so their areas add to $6+3=9$.
+ Reversing every edge changes each sign. The sum is $-18$ and the absolute value still gives area 9.
+ Both AH and HB contribute zero, as did AB. In general if R lies between P and Q, the triangle PRQ has zero determinant. Thus $C(P,R)+C(R,Q)+C(Q,P)=0$, so the two new contributions sum to $C(P,Q)$.
+ The contributions are $0,16,-16,0$, summing to zero. The listed path crosses itself and the two lobes give opposite signs. Walking $(0,0)$, $(4,0)$, $(4,4)$, $(0,4)$ around the boundary instead gives area 16.
]

= Integer points on a side

A survey marker can be placed only at points with two integer coordinates. We call these *grid points* or *lattice points*. A fence runs straight from $(1,1)$ to $(7,5)$. Which other grid points can hold markers exactly on that side?

#plate[
  #image("../art/discrete-geometry-steps.svg", width: 72%, alt: "A segment joins (1,1) to (7,5) and passes through (4,3). Two equal grid steps go three right and two up.")
][The total change is six right and four up. Divide both by two to find the smallest repeated whole step.]

The greatest common divisor of 6 and 4 is 2. This gives two equal steps of $(3,2)$, so there are three markers counting both ends. Could a shorter fractional step also land on the grid?

== Why the greatest common divisor appears

Write the changes between distinct grid points as $(u,v)$, allowing negative signs. Let $g=gcd(abs(u),abs(v))$. The step $(u/g,v/g)$ has integer coordinates, so all $g+1$ points reached by taking zero through $g$ such steps are grid points.

For the reverse direction, write a fraction of the journey in lowest terms as $a/b$ with $b>0$. If both coordinate changes $(a u)/b$ and $(a v)/b$ are integers, then $b$ divides both $u$ and $v$, since $a$ and $b$ have no common factor. Thus $b$ divides $g$. The fraction $a/b$ is a whole multiple of $1/g$. Any grid point on the segment occurs at a rational fraction of the journey because at least one coordinate changes by a nonzero integer.

#idea[Count the intervals][
  A nonzero segment joining grid points with changes $(u,v)$ has $g+1$ grid points, including the ends, and $g$ intervals between consecutive grid points. For horizontal or vertical segments use $gcd(m,0)=m$ for $m>0$. A segment with no other grid point between its ends is *primitive*.
]

== Count each corner once

Walk around a simple polygon whose vertices are grid points. On each side count its starting point and all intermediate grid points, leaving the final endpoint to the next side. The contribution is $g$, so adding the side gcds gives the total boundary count $B$.

#plate[
  #image("../art/discrete-geometry-lattice.svg", width: 74%, alt: "The survey pentagon with grid dots. Nine marked dots are on the boundary and seventeen are strictly inside.")
][The corners are only five of the boundary points. Look along AB and BC for the other four.]

#worked[Separate three counts][
  The sides AB, BC, CD, DE and EA have absolute coordinate changes $(4,0)$, $(2,2)$, $(2,3)$, $(3,1)$ and $(1,4)$. Thus the boundary count is
  $ B=4+2+1+1+1=9. $
  Count the strictly interior points by horizontal rows at heights 1, 2, 3 and 4. Their counts are 4, 5, 5 and 3, giving $I=17$. The shoelace area was 20.5. Notice that $17+9/2-1=20.5$. Is this an accident?
]

== Try the same rule on a rectangle

For positive integers $m,n$, an axis-aligned rectangle with grid corners and side lengths $m,n$ has boundary count $2m+2n$. The interior has $m-1$ columns and $n-1$ rows. Substitute these counts to get

$ I+B/2-1=(m-1)(n-1)+m+n-1=m n. $

#plate[
  #table(columns: 4, align: center,
    [Rectangle], [Interior $I$], [Boundary $B$], [$I+B/2-1$],
    [1 by 1], [0], [4], [1],
    [1 by 5], [0], [12], [5],
    [3 by 4], [6], [14], [12])
][A thin rectangle may have no interior grid points at all. Its boundary still records the area.]

The rule matches every such rectangle. The next question is why it works even on a nonconvex polygon with slanted sides.

#practice[
+ Count all grid points on the segment from $(-2,5)$ to $(10,-4)$. List them in order.
+ How many interior grid points of a segment are there between $(3,-1)$ and $(3,7)$? What about the segment from $(0,0)$ to $(7,5)$?
+ A right triangle has corners $(0,0)$, $(6,0)$ and $(0,4)$. Find $B$ and count its interior grid points row by row. Test the expression $I+B/2-1$.
+ A simple grid polygon is enlarged by multiplying every coordinate by three. Describe the effect on the boundary grid count and area. Why do these factors differ?
][
+ The change is $(12,-9)$ and the gcd is three. Take three steps of $(4,-3)$. The four points are $(-2,5)$, $(2,2)$, $(6,-1)$ and $(10,-4)$.
+ The vertical change is eight, so nine points include the ends and seven are interior to the segment. The other change has gcd one, so only the endpoints are grid points.
+ The side gcds are 6, 2 and 4, giving $B=12$. At heights 1, 2 and 3 the positive integer horizontal positions strictly below the hypotenuse number 4, 2 and 1. Thus $I=7$ and $7+6-1=12$, matching the triangle's area.
+ Each side's gcd triples, so $B$ triples. Each shoelace product has two coordinates multiplied by three, so the area multiplies by nine. The boundary count measures steps along a side, while area combines two directions.
]

= Why the grid counts give area

A triangle with integer corners can be long and thin. Can it have a large area while missing every other grid point, even on its boundary? The answer determines the size of the smallest pieces in a grid triangulation.

Call a grid triangle *elementary* when its only grid points are its three vertices. We will show that every elementary triangle has area one half. Then we will cut the entire polygon into these pieces and count them.

#plate[
  #image("../art/discrete-geometry-cells.svg", width: 98%, alt: "Two integer parallelograms cut into triangles. The first triangle O, (2,1), (1,1) has no extra grid points. The second O, (3,1), (1,2) contains extra grid points.")
][In each parallelogram the second triangle is a half turn of the first about the midpoint of AB.]

== Complete a small parallelogram

Translate one corner of an elementary triangle to the origin O. This integer shift preserves grid points. Call the other corners A and B and also use A and B for their coordinate steps from O. Add their coordinates to get the fourth corner $A+B$ of a parallelogram.

The half turn taking a point $X$ to $A+B-X$ swaps the two triangles and sends every grid point to a grid point. Hence the second triangle is elementary too. The entire parallelogram contains no grid points except its corners. This rules out points both inside it and midway along any side.

== Every grid step comes from whole copies

Since A and B point in different nonparallel directions, any point $X$ can be written uniquely as $r A+s B$ for real numbers $r,s$. Draw through $X$ a parallel to each side direction to see these two coordinates. Equivalently, solving for $r,s$ gives two linear equations with nonzero determinant.

Take $m=floor(r)$ and $n=floor(s)$, the greatest integers no larger than the respective coordinates. If $X$ is a grid point, then so is

$ X-m A-n B=(r-m)A+(s-n)B. $

Both remaining coefficients lie between zero inclusive and one exclusive. This places the new point in the parallelogram, excluding any corner with a coefficient of one. The only available grid point there is O. Thus $X=m A+n B$ for integers $m,n$.

#worked[Apply this to the two unit steps][
  Let $A=(a,b)$ and $B=(c,d)$. We now know that for integers $m,n,p,q$,

  $ (1,0)=m A+n B, quad (0,1)=p A+q B. $

  The determinant of these two unit steps is 1. Substitute their coordinates and expand.

  $ 1=(m a+n c)(p b+q d)-(m b+n d)(p a+q c) $
  $ = (m q-n p)(a d-b c). $

  Both factors are integers. Therefore $abs(a d-b c)=1$. This is twice the area of triangle OAB, proving that the area is $1/2$.
]

== Count the elementary pieces

Take a simple polygon with integer vertices, no holes and $n$ original corners. Begin with a triangulation into $n-2$ triangles. Now insert every other grid point in the polygon as a vertex, one at a time. At every step keep the triangles joined along complete edges.

#plate[
  #image("../art/discrete-geometry-split.svg", width: 99%, alt: "A point inserted on the polygon boundary divides one triangle into two. A point inside a triangle divides it into three. A point on a shared edge divides two triangles into four.")
][The dot is the new vertex. The increase depends on whether the point is on the outer boundary or inside the polygon.]

A new boundary point splits one triangle into two by joining the point to the opposite corner. It adds one triangle. An interior point inside a triangle adds two by joining to all three corners. An interior point on a shared edge splits both adjoining triangles into two, also adding two.

At the end every triangle is elementary, since any extra grid point on or inside it would already have been inserted. A bounded polygon contains only finitely many grid points, so this procedure finishes. There were $B-n$ added boundary points and $I$ interior points. The final triangle count is

$ (n-2)+(B-n)+2I=B-2+2I. $

#idea[Pick's theorem][
  For a simple grid polygon without holes, area equals
  $ A=I+B/2-1. $
  Each of the $B-2+2I$ elementary triangles contributes one half. Convexity was unnecessary.
]

#worked[Use area to count hidden points][
  The triangle with corners $(0,0)$, $(3,1)$ and $(1,2)$ has determinant $3 times 2-1 times 1=5$, hence area $5/2$. Every side is primitive, so $B=3$. Rearranging gives $I=5/2-3/2+1=2$. The interior points are $(1,1)$ and $(2,1)$. Primitive sides alone do not make an elementary triangle.
]

#practice[
+ A simple grid polygon without holes has area 34 and 16 boundary grid points. Find the interior count and the number of elementary triangles in a full grid triangulation.
+ Double all coordinates of the survey pentagon, originally of area 20.5 with nine boundary grid points. How many interior points does the enlarged polygon have?
+ Suppose a grid triangle has area one half. Must it be elementary? Use the formula and the minimum possible boundary count.
+ Remove the open unit square with opposite corners $(2,2)$ and $(3,3)$ from the closed five-by-five square with lower left corner at the origin. Count all boundary and interior grid points of the remaining region. Compare its actual area with the hole-free expression.
][
+ Rearrange to obtain $I=34-8+1=27$. The triangle count is $16-2+2 times 27=68$, also twice the area.
+ The area quadruples to 82 and the boundary count doubles to 18. Thus $I=82-9+1=74$.
+ Yes. The formula gives $2I+B=3$. Since $B>=3$ and $I>=0$, the only solution has $B=3$ and $I=0$, the definition of elementary.
+ The outside has 20 boundary points and the hole adds four, so $B=24$. The outer square had sixteen interior points. Four now lie on the inner boundary, leaving $I=12$. The actual area is $25-1=24$, but $12+12-1=23$. A hole changes the triangulation count, so the hypothesis matters.
]

= Who gets the nearest station?

A rectangular park runs from $(0,0)$ to $(8,6)$. Three water stations stand at $A=(1,1)$, $B=(7,1)$ and $C=(1,5)$. Visitors walk in straight lines across the park. Where can a visitor choose between two equally near stations? Is there a point where all three tie?

For a station A its *Voronoi cell* consists of the points at least as close to A as to every other station. We include boundary ties in all the relevant cells. The collection is a *Voronoi diagram*. Here we cut the cells off at the park boundary.

#plate[
  #image("../art/discrete-geometry-regions.svg", width: 82%, alt: "The rectangular park is split into three nearest-station regions. A gets the bottom left rectangle. P at (4,3) is a triple tie. The boundary between B and C goes from P to Q at (6,6).")
][A visitor anywhere on the segment PQ is equally close to B and C. The extension of that line toward the lower left runs into A's region.]

== Compare squared distances

Distances are nonnegative, so squaring keeps their order. The points at least as close to A as B satisfy

$ (x-1)^2+(y-1)^2 <= (x-7)^2+(y-1)^2. $

The vertical terms cancel. Expanding and canceling $x^2$ gives $-2x+1<=-14x+49$, or $x<=4$. Comparing A and C in the same way gives $y<=3$. A's cell is the rectangle cut out by these inequalities and the park boundary.

#worked[Where B and C compete][
  Equate their squared distances and cancel the common squares.

  $ (x-7)^2+(y-1)^2=(x-1)^2+(y-5)^2 $
  $ -14x-2y+50=-2x-10y+26 $
  $ 3x-2y=6. $

  This line passes through $P=(4,3)$ and meets the top edge at $Q=(6,6)$. At P all three squared distances are 13. At $(2,0)$ the two squared distances to B and C are both 26, but A has squared distance 2. The tie there is between two losing choices. Only the part from P to Q belongs to their shared boundary.
]

== Why the cells are convex

For any two different stations the equal-distance line is their perpendicular bisector. One closed half-plane contains all points at least as close to the first station as to the second. Squared distances explain why this is a straight boundary. The $x^2$ and $y^2$ terms always cancel.

A cell is the intersection of those half-planes against all rivals. Intersect with the rectangular park too. Every half-plane and the rectangle are convex, so the cell is convex. A wall that forces detours would change the distance being compared and would require a new model.

#worked[Walk across a cell boundary][
  Start at $(0,4)$ and walk directly east to $(8,4)$. Along this path $y>3$, so C is closer than A throughout. Only B and C can win. Substitute $y=4$ into $3x-2y=6$. The tie occurs at $x=14/3$. Before it C wins, and after it B wins. Check the two ends to confirm these choices.

  A straight path can visit several cells, but it cannot leave a cell and later reenter it. The segment between any two visits lies entirely in the cell by convexity. Traveling along a shared boundary counts as visiting both cells.
]

#pagebreak()
== Find the longest walk anyone needs

Within A's cell, what is the largest distance to A? One need only check the vertices. If a disk centered at A contains every corner, convexity makes it contain the entire polygon. So the smallest radius covering those corners already covers the whole cell. Repeat for each station.

#plate[
  #table(columns: 3, align: center,
    [Station], [Squared distances at cell corners], [Largest],
    [A], [2, 10, 13, 5], [13],
    [B], [10, 2, 26, 26, 13], [26],
    [C], [5, 13, 26, 2], [26])
][Begin at the lower left corner of each cell and walk counterclockwise. At a shared vertex either nearest station gives the same distance.]

The worst nearest-station distance is $sqrt(26)$ units. A visitor at Q actually needs that distance, so this is the smallest common service radius that reaches every visitor.

#practice[
+ At $(5,4)$ find the three squared distances. Which station is nearest?
+ Compute the areas of the three cells and check that they add to the area of the park.
+ Two new sites by themselves are at $(0,0)$ and $(4,2)$. Find their equal-distance line and the half-plane closer to the origin, including ties.
+ Add a fourth station D at $(7,5)$. Draw the new cells and find the new minimum service radius.
+ Suppose the park has no bounding rectangle. Which of the three original cells would extend indefinitely? Give a ray in each one.
][
+ The squared distances to A, B and C are $16+9=25$, $4+9=13$ and $16+1=17$. B is nearest.
+ A gets $4 times 3=12$. C gets a trapezoid with parallel sides 4 and 6 and height 3, giving area 15. The remainder for B is $48-12-15=21$. Equivalently B gets a lower rectangle of area 12 and an upper trapezoid of area 9.
+ Equating $x^2+y^2$ with $(x-4)^2+(y-2)^2$ gives $8x+4y=20$, or $2x+y=5$. The origin lies on the $2x+y<=5$ side, so that is its closed cell.
+ #block(breakable: false, above: 0pt, below: 0pt)[The station coordinates form all four combinations of $x=1,7$ and $y=1,5$. Choose the nearer coordinate in each direction to minimize the sum of squared differences. Thus the lines $x=4$ and $y=3$ make four rectangular cells. The horizontal and vertical differences from the nearest station are at most 3 and 2. At P both bounds hold with equality, so the new radius is $sqrt(13)$.]
+ All three are unbounded without the park. From A travel left along $y=1$. From B travel right along $y=1$. From C travel upward along $x=1$. Along each ray the two rival distances remain at least as large as the distance to its starting station.
]

= Empty circles and neighbors

Imagine that each station connects directly to any station with which it shares a stretch of Voronoi boundary. Would the connections cross? To investigate, remove the park boundary and draw cells in the whole plane. We use finitely many distinct stations. Two cells must share a segment of positive length to count as neighbors. Touching at one point is a different case.

Consider a circle centered at a point where exactly two stations tie for nearest. Both stations lie on the circle and every other station lies strictly outside. Such a circle certifies that the pair are neighbors. Move the center a short way along their perpendicular bisector. The tie persists, and the positive distance advantage over all the other stations persists for a sufficiently small move.

Conversely, along a shared boundary segment we can choose a point avoiding any tie with a third station. For each third station, its bisector with the first can meet the shared bisector in at most one point. The two bisectors cannot coincide, because reflecting the first station in a given line has only one result. Finitely many exceptional points cannot fill the segment.

#idea[An empty-circle test][
  Two stations share a Voronoi edge exactly when a circle passes through both with every other station strictly outside. The straight connections between such neighbors are called Delaunay edges. For three stations tied for nearest, the circle through them also has empty interior, but it has an extra station on the rim.
]

== A quadrilateral with a choice

Take $A=(0,0)$, $B=(6,0)$, $C=(6,4)$ and $D=(0,2)$. Each of the diagonals AC and BD splits the quadrilateral into triangles. Test the circles through the three vertices of each triangle. A triangulation in which no triangle's circumcircle contains a station strictly inside is a *Delaunay triangulation* of the sites, assuming all sites are used as vertices and the triangles fill their convex hull.

#plate[
  #image("../art/discrete-geometry-circle.svg", width: 99%, alt: "On the left, D is inside the circumcircle of ABC, which uses diagonal AC. On the right, the circles through ABD and BCD have no station inside. They share B and D.")
][A circumcircle passes through all three triangle corners. Its center is the intersection of two perpendicular bisectors.]

#worked[Check both diagonals][
  For ABC the bisectors of AB and BC meet at $O=(3,2)$. The squared radius is $3^2+2^2=13$. Station D has squared distance 9 from O, so diagonal AC fails the triangle test.

  For ABD, the bisectors of AB and AD meet at $U=(3,1)$. The squared radius is 10, while C is at squared distance 18.

  For BCD, the bisector of BC gives height 2. Write the center as $(x,2)$. Equal distances to D and B give $x^2=(x-6)^2+4$, hence $x=10/3$. This gives $V=(10/3,2)$. Station A is four units farther in *squared distance* than D. Both triangles at BD pass.
]

Both U and V are in the cells of B and D, since these stations are among the nearest at both points. Both cells are convex, so the whole segment UV belongs to both. The two centers are distinct. We have found a shared boundary, and BD is a neighbor connection.

== Why two neighbor connections cannot cross

Suppose segments AB and CD, with four distinct endpoints, cross in their interiors. Suppose also that each pair has a circle through it with every other station strictly outside. For a circle centered at $(u,v)$ of radius $r$, form the expression

$ F(x,y)=(x-u)^2+(y-v)^2-r^2. $

It is zero on the circle, positive outside and negative inside. Let $F_1$ describe the circle for AB and $F_2$ the circle for CD. The difference $F_1-F_2$ has no squared terms, since they cancel. It has the form $a x+b y+c$, varying linearly on a segment.

At A and B this difference is negative. It therefore stays negative along AB. At C and D it is positive, so it stays positive along CD. The supposed crossing point would have both signs. That is impossible. In particular AC cannot also be a neighbor connection in the quadrilateral above, since BD already is.

What if the connections share an endpoint? They could overlap only if one station lay strictly between the other two. That station would lie inside every circle through the two outer stations, ruling out the longer connection.

#practice[
+ Verify the squared distances from V to B, C, D and A in the quadrilateral. Find the squared radius of the BCD circle.
+ Show that $M=(19/6,3/2)$ is the midpoint of UV. Which two stations tie for nearest there? Check that both others are strictly farther.
+ Move D to $(0,4)$, forming a rectangle. What happens to the two circumcenters U and V? Do the two diagonals both pass the triangle test? Does either opposite-corner pair share a Voronoi edge?
+ Instead move D to $(0,6)$. Show that AC now passes the triangle test by finding the circumcenter of ACD and checking the remaining station.
][
+ At $V=(10/3,2)$ the squared distances to B and C are both $(8/3)^2+2^2=100/9$. To D the squared distance is $(10/3)^2=100/9$, the same radius squared. A gives $100/9+4=136/9$.
+ Average the coordinates of U and V to get $((3+10/3)/2,(1+2)/2)=(19/6,3/2)$. The squared distances to B and D are $370/36$ each. A gives $442/36$ and C gives $514/36$, so B and D alone tie.
+ Both centers are now $(3,2)$. All four corners lie on its circle, so neither diagonal puts a station strictly inside a triangle's circle. Both triangulations pass. The bisectors $x=3$ and $y=2$ split the plane into four rectangular quadrants. Opposite cells touch only at the center, so neither diagonal joins edge neighbors under our convention.
+ The original circle through ABC still has squared radius 13, and the new D is at squared distance $9+16=25$ from its center. For ACD the bisector of AD gives height 3. Equal distances to A and C give $x^2+9=(x-6)^2+1$, so $x=7/3$. The radius squared is $130/9$. Station B gives $202/9$, outside the circle. Thus both triangles pass.
]

= Packing and covering a square

Place five points in a square of side one. You want the closest pair to be as far apart as possible. Draw a candidate. Measure the smallest of its ten pair distances. How could you rule out every better drawing without checking them one by one?

#plate[
  #image("../art/discrete-geometry-pack.svg", width: 98%, alt: "Five points at four square corners and the center. A second drawing shows four outer disks tangent to a fifth equal disk at the center inside a larger square, with an inner square connecting the four outer centers.")
][The first square is divided into four smaller squares. On the right, the centers of disks must stay away from the outer walls.]

== Force a close pair

Divide the square into four squares of side $1/2$. Assign each point to one small square containing it. For points on a shared line, pick any one of the containing squares, using each point just once. With five points and four boxes, one box gets at least two points. This is the pigeonhole principle.

The horizontal and vertical differences of those two points are each at most $1/2$. By the Pythagorean theorem their distance is at most

$ sqrt((1/2)^2+(1/2)^2)=sqrt(2)/2. $

This proves an upper bound on the closest-pair distance. To meet it, take the four corners and the center. Corner-to-corner distances are at least one. Every center-to-corner distance is $sqrt(2)/2$. The closest pair is therefore exactly as far apart as the upper bound allows.

#idea[Proving an exact optimum][
  A construction shows an attainable value. A bound that applies to every arrangement rules out improvement. When the two values agree, the optimum is settled. Scaling the argument to a square of side $s$ gives a largest possible closest-pair distance of $s/sqrt(2)$ for five points.
]

== Pack five equal disks

Five circular cushions of radius one must fit inside a square box. Interiors of the cushions must be disjoint. Touching the box or another cushion is allowed. What is the smallest side length $L$ that works?

Each center must be at least one unit from all four walls. Thus the centers have a smaller square of side $L-2$ available. To avoid overlap each pair of centers needs distance at least two. Our five-point bound gives

$ 2<=(L-2)/sqrt(2), quad "so" quad L>=2+2 sqrt(2). $

#worked[Build the smallest box][
  Use a square of side $2+2 sqrt(2)$. Draw a second square one unit inside each edge. This inner square has side $2 sqrt(2)$. Put the centers at its corners and center. The center-to-corner distance is two, and the distances between corners are larger. All five unit disks fit. The lower bound is attained.
]

Comparing just the total disk area with the box area would give $L^2>=5pi$. That misses the space between curved sides and gives a weaker bound. Looking at center positions lets the wall and pair restrictions work together.

== Cover the entire square

Now the square has side one and four circular lamps must illuminate it. Their light disks may overlap and extend outside the square. Minimize their common radius. The five points we used for packing supply a lower bound.

#plate[
  #image("../art/discrete-geometry-cover.svg", width: 58%, alt: "Four equal disks centered at the centers of the quarter squares. Each covers one quarter square. The four outer corners and the center of the whole square are marked.")
][The five hollow dots test any proposed cover. Each of the four filled dots is a lamp position in a cover reaching the bound.]

At least one lamp must cover two of the five test points. Those points are separated by at least $sqrt(2)/2$. Two points in a disk of radius $r$ are at most $2r$ apart, since one can travel via the center. Thus $r>=sqrt(2)/4$.

Place one lamp at the center of each quarter square. The distance to its farthest corner is half the small diagonal, $sqrt(2)/4$. A disk reaching the four corners contains their convex hull, the entire quarter square. The four disks together attain the lower bound.

#practice[
+ Prove that among ten points in a square of side six there are two at distance at most $2 sqrt(2)$. Generalize to $m^2+1$ points in a square of side $s$ for every positive integer $m$.
+ Find the smallest square side that holds five disks of radius two. Name the two distances that become equal at the optimum.
+ A square park of side 20 needs four sprinklers with a common range. Give optimal coordinates relative to the lower left corner and the required range.
+ Why does placing the four sprinklers at the park's four corners use a larger range? Find the point that forces that larger range and check that it suffices.
][
+ Split into nine squares of side two. Ten points force a shared square, whose diagonal is $2 sqrt(2)$. In general split into $m^2$ squares of side $s/m$. Two points lie at distance at most $(s sqrt(2))/m$.
+ Double every length in the unit-disk solution. The side is $4+4 sqrt(2)$. In the inner square the center-to-corner distance is four, exactly the sum of two radii. The two-unit wall clearance is also attained by the outer centers.
+ Scale the unit-square construction by 20. Place the sprinklers at $(5,5)$, $(15,5)$, $(5,15)$ and $(15,15)$. The minimum range is $(20 sqrt(2))/4=5 sqrt(2)$.
+ The center is $10 sqrt(2)$ from every corner, twice the optimal range. Each corner covers its adjacent ten-by-ten quarter square with radius $10 sqrt(2)$, the diagonal of that quarter. The value is both necessary and sufficient for the corner arrangement.
]

= Points that share a line

Join every pair of seven points with a straight line. How many different lines appear? A surveyor counting sight lines through landmarks wants a line through A, B and C to count just once, even though three different pairs will draw it.

#plate[
  #image("../art/discrete-geometry-pairs.svg", width: 68%, alt: "A, B, C and D are on one line. Three points E, F and G above them give fifteen more lines, each joining a single pair.")
][Only a short piece of each line is drawn. Four of the marked points lie on the bottom line, with no other triple on a common line.]

There are $(7 times 6)/2=21$ unordered pairs. The bottom four points use $(4 times 3)/2=6$ of these pairs on a single line. Each of the other 15 pairs gives a different line, for a total of $1+15=16$ lines.

== Count pairs and incidences

A line *spanned* by a set of points is a line through at least two of them. An *ordinary line* goes through exactly two. For $n$ distinct points let $t_k$ count the spanned lines containing exactly $k$ of the points. Write $binom(k,2)=(k(k-1))/2$ for the number of unordered pairs chosen from $k$ objects.

Each spanned line accounts for all pairs of its marked points. Since two distinct points determine a unique line, this counts every pair exactly once.

$ sum_(k=2)^n binom(k,2) t_k=binom(n,2). $

An *incidence* is one marked point paired with one spanned line through it. A line containing $k$ marked points contributes $k$ incidences. In our picture $t_2=15$ and $t_4=1$, giving $2 times 15+4=34$ incidences.

#worked[Check by counting at the points][
  Each of A, B, C and D lies on the bottom line and three lines up to E, F and G. Each of E, F and G lies on six lines to the other points. This gives $4 times 4+3 times 6=34$ incidences again. At a crossing with no marked point we add nothing.
]

== Can every spanned line carry a third point?

Seven points have 21 pairs. If they lay on seven lines of three points each with every pair used once, the pair count would work perfectly. Could we draw this pattern in the plane? A distance argument rules it out.

#idea[The Sylvester–Gallai theorem][
  A finite set of points in the Euclidean plane containing three noncollinear points has at least one ordinary line.
]

Consider all choices of a spanned line and a marked point P off that line. Some such choice exists because the points are not all on one line. Each choice has a positive perpendicular distance. There are only finitely many choices, so choose one with the smallest distance. Let H be the foot of the perpendicular from P to this line.

#plate[
  #image("../art/discrete-geometry-ordinary.svg", width: 80%, alt: "The line through C, A and B passes through H, the foot of P. A lies between H and B. A perpendicular from A to line PB meets it at K, giving a second height for triangle PAB.")
][If a third point shared the chosen line, two points A and B could be found on one side of H, allowing A to coincide with H.]

#pagebreak()
== Two heights of one triangle

Suppose our line carries at least three marked points. Two must be on the same ray from H, counting H itself on either ray. Name them A and B with A closer to H. Then $A B<=H B<P B$. The strict inequality holds because PB is the hypotenuse of the right triangle PHB.

Let K be the foot of the perpendicular from A to the line through P and B. Write twice the area of triangle PAB using two different bases.

$ A B dot P H = P B dot A K. $

It follows that $A K=(A B)/(P B) dot P H < P H$. Also $A K>0$, since the three points P, A and B form a genuine triangle. We have found a smaller positive distance from a marked point to a spanned line. This contradicts the choice of PH. So the chosen line carries exactly two points, as claimed.

The seven triples would have left no ordinary line. The numerical count alone missed this geometric restriction.

#practice[
+ Eight points have exactly four on one line and no triple on any other line. Find $t_2$, the number of spanned lines, and the number of incidences.
+ Draw the three corners of a triangle and the midpoints of its three sides. Find all lines of three points, then use the pair count to find the number of ordinary lines.
+ Nine points have no four on a common line. Show that there are at least three ordinary lines. What upper bound follows for the number of lines through three points?
+ Why does the minimum-distance argument need a finite set? Give an infinite planar set containing three noncollinear points but no ordinary line.
][
+ The 28 pairs use six pairs on the four-point line. Thus $t_2=22$. There are $22+1=23$ spanned lines and $2 times 22+4=48$ incidences.
+ Each side contains its two endpoints and its midpoint. A line different from all three sides meets the boundary of a convex triangle in at most two points, so there are just three triples. These use nine of the 15 pairs. The six remaining pairs give six ordinary lines.
+ There are $binom(9,2)=36=t_2+3t_3$ pairs. The theorem gives $t_2>=1$. The equation makes $t_2$ a multiple of three, so $t_2>=3$. Now $3t_3<=33$, hence $t_3<=11$. This argument gives a bound without claiming a drawing attaining it.
+ Infinitely many positive distances might get arbitrarily close to zero. For example, take all points of the plane. A point at height $1/m$ above the horizontal axis gives arbitrarily small positive distances as $m$ increases. Every line contains infinitely many of the points.
]

= Guards for the gallery

An art gallery has a floor shaped like a simple polygon with no holes. There are no interior walls. A stationary guard sees a point if the entire segment from the guard to that point stays in the closed polygon. Sight along a wall or through a corner is allowed. How many guards suffice to watch the whole floor?

One guard is enough in a convex gallery. In a gallery with inward corners, we can triangulate and post a guard in each triangle. That uses $n-2$ guards for a polygon with $n$ corners. A guard standing on a shared vertex can often watch several triangles at once.

#plate[
  #image("../art/discrete-geometry-color.svg", width: 68%, alt: "The L-shaped polygon ABCDEF is cut by AD, BD and DF. Vertices A, C and E are labeled 1. B and F are labeled 2. D alone is labeled 3.")
][Call the three labels colors. Check that each triangle has all three colors. Which color would use the fewest guards?]

The L-shaped gallery has four triangles. D is a corner of all four. The segment from D to any point of any triangle stays inside that triangle, by convexity. A single guard at D sees the whole gallery.

== Make every triangle use every color

Start with a triangulation using only the original corners. We will color its vertices with three colors so that every triangle uses all three. The proof also gives a method for doing the coloring.

For one triangle, simply assign its corners three different colors. For a larger triangulation, choose any internal diagonal. It splits the polygon into two smaller triangulated polygons. Each has fewer triangles. Use the method on both pieces, continuing the splits until reaching single triangles.

#worked[Reconcile the two sides of a diagonal][
  The two pieces meet along the chosen diagonal. Its endpoints have different colors in each piece because they lie together in a triangle on each side.

  Suppose the endpoints have colors 1 and 3 on the first side and 2 and 1 in the same order on the second side. Relabel the second side throughout, sending 2 to 1 and 1 to 3. Send its remaining color 3 to 2. Both endpoints now agree and every triangle still has three different colors.

  The same relabeling trick always works. Match the two endpoint colors in order and send the remaining color to the one left over. Rejoining the pieces gives the required coloring. This completes the induction on the number of triangles.
]

The three color classes have $n$ vertices between them. A smallest class has at most $floor(n/3)$ vertices, where the floor rounds down to the nearest integer. Otherwise the three class sizes would sum to more than $n$.

#idea[The art gallery bound][
  Post one guard at each vertex of a smallest color class. Every triangle contains such a corner, so the guards see the entire polygon. For a simple gallery with $n$ corners, at most $floor(n/3)$ guards suffice.
]

The bound gives two guards for the six-corner gallery where we used only one. How large can the number actually needed be?

== A gallery that forces three guards

Take a hall filling $0<=x<=10$, $0<=y<=1$. Attach three triangular rooms along its top wall. Each has a base of length two and a peak three units above the middle of its base. There is no wall across a room's base.

#plate[
  #image("../art/discrete-geometry-comb.svg", width: 99%, alt: "A hall along the bottom supports three triangular rooms with peaks P at (1,4), Q at (5,4) and R at (9,4). Dashed rays from each peak pass through the two ends of its base. Guards occupy the left base corners.")
][The floor has two lower corners, six base corners and three peaks. Extend the sides of a room down to the bottom wall to locate guards who could see its peak.]

Three guards suffice. Put one at the left base corner of each triangular room. Each sees its whole room. Each also sees the entire rectangular hall, since the guard stands on its boundary and the rectangle is convex.

To rule out two guards, first consider any guard above $y=1$. This guard is in one room and cannot see another peak. The entire segment toward another peak would stay above $y=1$, where the rooms are separated by gaps.

For a guard at $(x,y)$ in the hall to see the peak $(c,4)$, the sight line must pass through the base of that room. At height one it must be within one unit horizontally of $c$. By similar triangles the horizontal displacement grows in proportion to the vertical drop from the peak. Thus

$ abs(x-c) <= (4-y)/3 <= 4/3. $

The peak coordinates $c=1,5,9$ are four units apart. No value of $x$ can be within $4/3$ of two of them. Each guard can therefore see at most one peak, even if guards can stand anywhere inside the gallery. Seeing all three peaks takes at least three guards. We have proved the exact minimum.

#pagebreak()
== Can a guard see an entire room?

The peaks gave a convenient lower bound. A construction also needs to account for every point between the peaks and the bases.

#worked[A guard away from the base][
  Place a guard G at $(2,0)$. Draw the two rays from G through the ends of the first base. Between them is a convex wedge. The peak P is inside it because GP crosses height one at $x=7/4$, inside the base. So all three vertices of the room lie in this wedge. Their convex hull, the whole room, does too.

  A sight line from G to any point of the room must therefore pass through the base. Up to that crossing the line stays in the rectangular hall. Beyond it, the line stays in the triangular room. A guard below the base who sees the peak sees that whole room.
]

#practice[
+ For the L-shaped gallery, give the four triangles of the drawing. Starting with A colored 1, B colored 2 and D colored 3, explain why the remaining colors are forced.
+ How many triangles and internal diagonals are in a triangulation of the three-room gallery using only its corners? Find its area, boundary lattice count and interior lattice count. How many triangles would a subdivision into elementary lattice triangles use?
+ Extend the gallery to $m$ rooms, keeping the same room size, gaps and hall height. End the hall directly below the last right base corner. Express its number of corners and its exact guard requirement in terms of $m>=1$.
+ Keep the three original bases but lower the peaks to height two. Can a guard at $(3,0)$ see both of the first two peaks? Decide the exact minimum number of guards now and justify coverage of the full rooms.
+ A gallery with 14 corners has a triangulation whose color classes have sizes 6, 5 and 3. What guarantee does the general bound give? What can you conclude from this coloring? What would a proof that three guards are necessary still have to establish?
][
+ The triangles are ABD, BCD, ADF and DEF. C must be 1 since B and D already use 2 and 3. F must be 2 since A and D use 1 and 3. Now D and F use 3 and 2, forcing E to be 1.
+ With 11 corners there are nine triangles and eight diagonals. The hall has area 10 and the rooms add $3 times (2 times 3)/2=9$, for a total of 19. The bottom, end walls and two horizontal gaps contribute $10+2+4=16$ boundary steps. Each sloping wall has changes of magnitudes 1 and 3, so each contributes one step. Thus $B=22$. By Pick's theorem $I=19-22/2+1=9$. Each elementary triangle has area $1/2$, so we need 38.
+ The hall has two bottom corners and each room contributes two base corners and one peak. This gives $3m+2$ corners. The peak visibility intervals still have half-width at most $4/3$ in the hall and centers four units apart. Above the hall each room is separated from the others. Hence at least $m$ guards are necessary. One at the left base corner of each room works, meeting the bound $floor((3m+2)/3)=m$.
+ #block(breakable: false, above: 0pt, below: 0pt)[
    The sight lines from $(3,0)$ to the first two lowered peaks pass through $(2,1)$ and $(4,1)$, so both work. A guard at $(7,0)$ similarly sees the last two peaks. Each room lies in the wedge from its guard through the base. Both guards see the entire hall. The drawing shows the first two rooms.

    #align(center)[#image("../art/discrete-geometry-lower.svg", width: 76%, alt: "A guard at (3,0) can see both lowered peaks. The two segments pass through the inside base corners at (2,1) and (4,1).")]

    A guard in the hall must now be within two horizontal units of a peak to see it, since the drop from the peak to its base is one and the greatest drop to a guard is two. The outer peaks are eight apart, and a guard above the hall sees just one room. One guard is impossible, so the minimum is two.
  ]
+ The general bound gives $floor(14/3)=4$. The smallest class in this coloring gives a working plan for three. Necessity would require ruling out every placement of two guards, including placements away from vertices. Finding a color class of size three supplies only the construction.
]
