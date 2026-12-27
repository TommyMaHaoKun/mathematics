#import "../press.typ": *
#show: course.with("manifolds", 17, 21, [How can a robot steer through a world that no single coordinate system can cover?])
#start[You can use partial derivatives, the chain rule, matrices, determinants, dot and cross products, and single-variable integration.][You will build smooth coordinate systems, find singular positions of a robot arm, and prove why a sphere admits no smooth tangent field that is nonzero everywhere.]

= How many controls are free?

A small arm rotates about a fixed joint. Its tip has coordinates $(x,y)$ measured in arm lengths, so $x^2+y^2=1$. The control panel displays two numbers, yet the arm has one degree of freedom. Could a single number describe its position?

Try this diagnostic. Near $(3/5,4/5)$, recover the position from $x$ alone. Try again near $(1,0)$. Then decide whether using $y$ would repair the second attempt. Keep the word *near* in each question.

#plate[
  #image("../art/manifolds-charts.svg", width: 99%, alt: "The upper semicircle gives p the horizontal coordinate x. The right semicircle gives the same point its vertical coordinate y. The patches overlap in the first quadrant.")
][The same point $p$ has one address on the upper arc and another on the right arc. The hollow endpoints are omitted.]

On the open upper arc we can recover $y=sqrt(1-x^2)$. Near $(1,0)$ there are two choices of $y$ for every $x$ just below $1$, however small the neighborhood. The right arc lets us use $y$ instead and recover $x=sqrt(1-y^2)$. Our first encounter with a failed coordinate tells us where to change maps.

== What a local map must provide

In ordinary Euclidean space a set is *open* if every point in it has a small open ball lying entirely inside it. On a subset $M$ such as a circle, keep only the part of each ball that lies in $M$. Thus an arc given by $y>0$ is open in the circle, even though it contains no plane disk.

#pagebreak(weak: true)
#idea[A chart][
  A *chart* of dimension $n$ is a map $phi:U arrow.r Omega$ from an open region $U$ of a space $M$ onto an open set $Omega$ in $RR^n$. The map must be one-to-one and both $phi$ and its inverse must be continuous. A map with these properties is called a *homeomorphism*.

  The chart assigns coordinates to points. Its inverse is a *parametrization*, building the points from coordinates.
]

A continuous map pulls each open target set back to an open set in the domain. In metric language, given any output accuracy at a point, moving the input sufficiently little from that point guarantees the accuracy. Requiring a continuous inverse guards against a coordinate system in which very similar addresses describe positions far apart.

#worked[Coordinates on a graph][
  For the surface $z=x^2-y^2$, keep $x$ and $y$. Every point gives one pair and every pair works. The inverse is
  $ X(u,v)=(u,v,u^2-v^2). $
  Both maps are continuous everywhere, so one chart covers the entire saddle. The surface sits in $RR^3$, but the chart has two free coordinates. Its dimension is two.
]

A collection of charts covering all points is an *atlas*. The four open semicircles $y>0$, $y<0$, $x>0$ and $x<0$ give an atlas of the circle. Each has the open interval $(-1,1)$ as coordinate range.

== Why a global address can fail

A continuous real function on the entire circle has a largest value. To see this, compose it with the path $(cos t,sin t)$ on the closed interval $[0,2pi]$ and use the extreme value theorem. A nonempty open subset of the real line cannot have a largest element, since a small interval about any candidate contains larger numbers. Thus a single one-dimensional chart cannot cover the circle.

Opening the angle range to $[0,2pi)$ does assign one number per position. Its range fails the open-set condition and its address jumps at the seam. Several local maps avoid that jump without sacrificing any positions.

== A genuine obstruction

#plate[
  #image("../art/manifolds-branch.svg", width: 100%, alt: "A line with its center removed leaves two arms and a crossing leaves four. A path in a punctured disk curves around the missing center.")
][Remove the marked point from a small patch. Count the pieces in which one can still travel continuously.]

At the crossing of two straight lines, every open neighborhood contains parts of four rays. Remove the crossing. A continuous journey can no longer change rays, since each ray is now both open and closed in their union. At least four pieces remain. If a chart existed there, restrict its image to a small ball centered at the address of the crossing. In dimension one, removing the center leaves two pieces. In dimension two or higher one can go around a missing center, leaving one piece. In dimension zero a point would have to be isolated.

A homeomorphism carries continuous routes in both directions, so it preserves this count. The crossing has no such chart. Here changing coordinates cannot solve the problem.

#practice[
+ Give a chart and parametrization for the lower semicircle $y<0$. State the exact coordinate range.
+ On the sphere $x^2+y^2+z^2=1$, use $(x,y)$ as coordinates on the upper hemisphere $z>0$. Which plane points occur? Why is the equator omitted?
+ Show that the surface $x^2+y^2=1$ in $RR^3$ has an atlas of four two-dimensional charts.
+ A chart on a circle uses $x$ as its coordinate on both arcs with $y!=0$ at once. Find the first chart requirement that fails. Repair it without dropping either arc.
+ Prove that a circle with the point $(-1,0)$ deleted has one chart with angle in $(-pi,pi)$. Give a continuous formula for the angle using $tan(t/2)=y/(1+x)$.
][
+ Use $phi(x,y)=x$ with $-1<x<1$. The inverse is $u mapsto (u,-sqrt(1-u^2))$. Both formulas are continuous on these domains.
+ The range is $x^2+y^2<1$ since $z=sqrt(1-x^2-y^2)>0$. At an equatorial point a neighborhood in the sphere includes points above and below with equal $(x,y)$. The equator would also put the edge of the closed disk in the proposed range.
+ On the two patches with a fixed strict sign of $y$, use $(x,z)$. Reconstruct $y$ with the appropriate sign of $sqrt(1-x^2)$. On the two strict signs of $x$, use $(y,z)$ instead. Each range is $(-1,1) times RR$ and the patches cover the cylinder.
+ The map fails to be one-to-one. For instance $(0,1)$ and $(0,-1)$ both give zero. Use the two arcs as separate charts. Another solution is to add $3$ to the coordinate on the lower arc, obtaining two disjoint open intervals and a continuous inverse on each.
+ The parametrization $(cos t,sin t)$ visits each allowed point exactly once. Its inverse is $2 arctan(y/(1+x))$, with $1+x>0$ on the punctured circle. This is continuous and has values in the required interval.
]

= Two maps of a whole sphere

A globe has no preferred top. Choosing a pole from which to draw a map will cost us that one point. A second map from the other pole will restore it. We need a precise rule for converting coordinates wherever both maps work.

== What sort of space can carry an atlas?

On an abstract set $M$ a *topology* specifies the open sets. The empty set and $M$ are open, arbitrary unions of open sets are open, and finite intersections of open sets are open. These rules let us transfer the chart language from subsets of Euclidean space to spaces built by gluing.

#idea[Topological manifold][
  A topological *$n$-manifold* without boundary has an atlas of dimension $n$ and satisfies two global conditions.

  - It is *Hausdorff*. Distinct points have disjoint open neighborhoods.
  - It is *second countable*. There is a countable collection of open sets, called a basis, such that every open set is a union of members of the collection.
]

Both conditions hold for subsets of $RR^m$. Around distinct points take balls of less than half their separation. For a countable basis take balls with rational centers and positive rational radii, intersected with the subset. Every point inside an open ball lies in a smaller such rational ball contained in it. Choose the rational center very near the point, then choose a rational radius greater than that distance but smaller than the clearance to the original edge.

#worked[Two origins that cannot be separated][
  Take two real lines. Match each nonzero point on one line with the point of equal coordinate on the other. Keep the zeros distinct. Declare a set open when its copies on both original lines are open.

  Each line gives an open chart, including its own zero. The two chart images overlap off zero by the identity map. But any open neighborhoods of the two zeros contain common nonzero points. The resulting space fails the Hausdorff condition.
]

#plate[
  #image("../art/manifolds-origins.svg", width: 100%, alt: "Two horizontal lines share each nonzero coordinate. Separate red origins lie in intervals whose common positive coordinates include the marked point.")
][Vertical dashes pair the nonzero copies. No matter how short the two intervals become, they share positions.]

The countable basis condition also has a purpose. An uncountable collection of separate copies of the real line would have local charts. A basis would need at least one nonempty member inside each copy, so no countable basis could work.

== Projection from a pole

On the unit sphere $S^2$ in $RR^3$ call the north and south poles $N=(0,0,1)$ and $S=(0,0,-1)$. Draw the line from $N$ through $p=(x,y,z) != N$ until it meets the equatorial plane. Its first two coordinates form the *stereographic projection* $phi_(N)(p)$.

#plate[
  #image("../art/manifolds-stereo.svg", width: 94%, alt: "The line through the north pole and p reaches the equatorial axis at u = 2. The line from the south pole reaches it at v = 1/2.")
][A cross section through both poles and the point $p$. One line hits the axis at $u$ and the other at $v$.]

The line has points $N+t(p-N)$. Setting the last coordinate $1+t(z-1)$ to zero gives $t=1/(1-z)$. The analogous calculation from $S$ gives the second formula,
$ phi_(N)(p)=((x,y))/(1-z), quad phi_(S)(p)=((x,y))/(1+z). $
Each chart omits its own projection pole. From the north, the south pole maps to the plane origin and points near the north pole map far away.

#worked[Recover the sphere point][
  Let $u=(u_1,u_2)$ be the north-chart coordinates and put $r^2=u_1^2+u_2^2$. Then $(x,y)=(1-z)u$. Substituting in the sphere equation yields
  $ (1-z)^2 r^2=1-z^2. $
  Divide by $1-z$ since $p!=N$. Solve $(1-z)r^2=1+z$ for $z$. This gives
  $ X_(N)(u)=((2u_1,2u_2,r^2-1))/(1+r^2). $
  This formula is continuous on the whole plane. Substitution verifies that it gives a sphere point other than $N$ and inverts the chart.
]

== Overlap arithmetic

On the common region, $u!=0$. Plug $X_(N)(u)$ into the south chart. The first two coordinates give $2u/(1+r^2)$, while $1+z=2r^2/(1+r^2)$. Thus the *transition map* is
$ v=(phi_(S) compose X_(N))(u)=u/r^2. $
It keeps the radial direction and replaces distance $r$ from the origin by $1/r$. Applying it twice restores the input. In the cross section the point $(4/5,0,3/5)$ has coordinates $(2,0)$ and $(1/2,0)$ in the two charts.

#practice[
+ Derive the inverse of the south chart by reflecting the north formula across the equatorial plane.
+ A point has north coordinates $(3,4)$. Recover the sphere point and compute its south coordinates both directly and by the transition rule.
+ Locate the equator, the upper hemisphere without $N$ and the lower hemisphere on the north chart.
+ Prove that a space covered by countably many charts of fixed finite dimension is second countable. Use the rational-ball construction on each chart.
+ On the line with two origins, consider the sequence of matched points at $1/n$. Show it has two limits. Why can this never happen in a Hausdorff space?
][
+ Reflection negates $z$ and switches the poles, so $X_(S)(v)=((2v_1,2v_2,1-s^2))/(1+s^2)$ with $s^2=v_1^2+v_2^2$. Its first two coordinates divided by $1+z$ recover $v$.
+ The squared radius is $25$. We obtain $((6,8,24))/26=((3,4,12))/13$. Since $1+z=25/13$, the south coordinates are $((3,4))/25$. Dividing the original pair by its squared radius gives the same result.
+ The sign of $z$ in $X_N$ is the sign of $r^2-1$. The equator maps to the unit circle, the upper hemisphere without its pole to the exterior, and the lower hemisphere to the open disk.
+ On each coordinate range take a countable basis, then pull its sets back by the chart. They are open in the manifold since the chart domain is open. The union of these countably many countable lists is countable. Any point of any open set lies in a chart and hence in one listed neighborhood inside the set.
+ Every neighborhood of either zero contains an interval of nonzero positions near zero, hence all sufficiently late $1/n$. This is the definition of convergence to each zero. In a Hausdorff space disjoint neighborhoods of two different limits would both have to contain the entire tail of the sequence, an impossibility.
]

= When coordinates agree about calculus

A navigator records the same position using two maps. Tomorrow the navigator will try to measure velocity. Continuous coordinate changes guarantee that a continuous trip looks continuous on either map. Differentiating a trip requires more.

#plate[
  #image("../art/manifolds-overlap.svg", width: 94%, alt: "A point p lies in both chart domains U and V. Each chart takes p to its own coordinate point. A transition arrow joins the two coordinate points.")
][Start with coordinates in the left map. Apply its inverse, then the right map. The conversion is defined on the image of the overlap.]

For charts $phi:U arrow.r Omega$ and $psi:V arrow.r Lambda$ on one manifold, the transition
$ T=psi compose phi^(-1) $
takes $phi(U inter V)$ onto $psi(U inter V)$. These are open subsets of Euclidean space, the familiar setting for differentiation.

#idea[Smooth atlas][
  A function on a Euclidean open set is *smooth* if its partial derivatives of all orders exist and are continuous. A *diffeomorphism* is a smooth bijection with a smooth inverse. A *smooth atlas* has diffeomorphisms as its chart transitions. A manifold equipped with such an atlas is a *smooth manifold*.

  We allow any additional chart compatible with the atlas, meaning it gives smooth transitions in both directions wherever it overlaps the original charts.
]

Two such additional charts are compatible with each other. Near any common point choose an original chart. The new transition is locally the composition of a transition to that chart and one from it. The chain rule keeps the result smooth.

== A continuous change that loses velocity

Take the real line with ordinary coordinate $u=x$. The rule $v=x^3$ is a homeomorphism of the line onto itself. Its inverse is the real cube root. Can we treat both as charts of the same smooth atlas?

#plate[
  #image("../art/manifolds-cubic.svg", width: 94%, alt: "The graph of the cube has a horizontal tangent at zero. The inverse cube root has a vertical tangent there.")
][The horizontal tangent on the left becomes a vertical tangent in the inverse graph.]

#worked[Use the chain rule backward][
  If a smooth inverse $S$ existed near zero, differentiating $S(u^3)=u$ would give
  $ S'(u^3) dot 3u^2=1. $
  At $u=0$ the left side would vanish. Thus these charts are incompatible. A traveler with $u(t)=t$ has $v(t)=t^3$, so the second reading makes a moving traveler appear instantaneously stationary at zero.
]

Either chart alone gives a smooth atlas with just one chart. What failed was their combination. In any number of coordinates, differentiating $T^(-1) compose T$ gives the identity matrix, so the Jacobian $D T$ of a smooth transition must be invertible at every point.

Our sphere atlas passes this test with room to spare. On the overlap its transition $T(u)=u/(u_1^2+u_2^2)$ uses rational functions with positive denominator, and its inverse has the same formula. Both are smooth at every point of the overlap. A singularity at the omitted origin does not enter the test.

#pagebreak(weak: true)
== Smooth functions and maps

For a real function $f$ on $M$, compute in coordinates by studying $f compose phi^(-1)$. If this is smooth, the corresponding expression in any compatible chart is smooth on the overlap, since it is obtained by composing with a smooth transition.

For a map $F:M arrow.r N$ between smooth manifolds, take input coordinates $phi$ and output coordinates $eta$. The ordinary coordinate formula is
$ eta compose F compose phi^(-1). $
We call $F$ smooth when such a formula is defined and smooth on a neighborhood of every input point, choosing an output chart around its image. Changing either chart merely adds smooth coordinate changes on either side. A diffeomorphism between manifolds now has the same two-direction meaning as before.

#worked[Height on a sphere][
  The function $h(x,y,z)=z$ looks like
  $ (h compose X_N)(u)=(r^2-1)/(1+r^2) $
  in the north chart. It is smooth for every $u$ in the plane. The omitted pole is covered by $X_S$, where the numerator changes sign. That second calculation finishes the global check. One chart alone would leave a real gap.
]

#practice[
+ On the first-quadrant circle arc, let $u=x$ and $v=y$. Find both transitions and their domains. Check smoothness.
+ On $RR$ compare the charts $u=x$ and $v=x+x^3$. Is there a derivative obstruction to a smooth inverse? Show that there is a smooth inverse using the one-variable inverse function theorem.
+ Check that inversion $T(u)=u/(u_1^2+u_2^2)$ sends a nonzero point back to itself when applied twice. Compute its Jacobian at $(1,0)$.
+ Write $f(x,y,z)=x z$ on the sphere in north coordinates. Complete the smoothness check at $N$.
+ Prove that a composition of smooth manifold maps is smooth. Name the intermediate chart that makes the argument work.
][
+ On the overlap $u$ and $v$ are both positive, with $u^2+v^2=1$. Hence $v=sqrt(1-u^2)$ and $u=sqrt(1-v^2)$, each on $(0,1)$. Both directions are smooth since the radicands stay positive there.
+ The derivative is $1+3x^2>0$. Thus the function is strictly increasing. Its limits at the two ends of the line are opposite infinities, so it is onto. The inverse function theorem supplies smooth local inverses everywhere, and uniqueness makes these the restrictions of one global inverse.
+ Put $r^2=u_1^2+u_2^2$. The squared length of $u/r^2$ is $1/r^2$, so applying the rule again gives $u$. At $(1,0)$ the horizontal component has derivatives $-1,0$ and the vertical component has derivatives $0,1$. The Jacobian reverses the horizontal component alone.
+ In north coordinates $f=(2u_1 (r^2-1))/(1+r^2)^2$. At $N$ use south coordinates to get $(2v_1 (1-s^2))/(1+s^2)^2$, with $s^2=v_1^2+v_2^2$. Both denominators stay positive.
+ Given $F:M arrow.r N$ and $G:N arrow.r P$, choose a chart $eta$ about $F(p)$ and charts $phi,psi$ about $p,G(F(p))$. Locally the composite has formula $(psi compose G compose eta^(-1)) compose (eta compose F compose phi^(-1))$. The middle conversions cancel. Both formulas are smooth, so the chain rule gives the claim.
]

= How many constraints count?

Two readings $x,y$ subject to $x^2+y^2=1$ describe one degree of freedom. What if a machine reports the same restriction twice? Subtracting the number of printed equations would falsely predict zero degrees of freedom. We need to count independent restrictions.

For a smooth function $F$ with $m$ input coordinates and $k$ outputs, its derivative at $p$ is the linear map $D F(p):RR^m arrow.r RR^k$ given by the Jacobian matrix. Each row records the first-order change of one output. The *rank* is the number of independent rows, also the dimension of the output of this linear map.

#plate[
  #image("../art/manifolds-rank.svg", width: 96%, alt: "A vertical line cuts the circle twice, once near p. At the rightmost point q the vertical line is tangent. Horizontal slices separate nearby positions there.")
][Near $p$ a vertical line selects one point of the upper branch. At $q=(1,0)$ the vertical test fails and a horizontal test works.]

For $F(x,y)=x^2+y^2$, the row is $(2x,2y)$. On the unit circle at least one entry is nonzero. A nonzero second entry lets us solve locally for $y$, while a nonzero first entry lets us solve for $x$. The priority is finding a good local choice, which may change from patch to patch.

== The regular level set theorem

#idea[A rank certificate][
  Let $F$ be smooth on an open set of $RR^m$, with values in $RR^k$. A value $c$ is *regular* if $D F(p)$ has rank $k$ at every $p$ with $F(p)=c$. Then the level $F^(-1)(lr({c}))$, if nonempty, is a smooth manifold of dimension $m-k$ in the surrounding space.
]

#pagebreak(weak: true)
Here is the mechanism. We use the inverse function theorem from multivariable calculus. A smooth map between open sets of the same dimension with invertible derivative at a point has a smooth inverse on suitable neighborhoods of that point and its image.

#worked[Keep the free coordinates][
  At a point with rank $k$, choose $k$ columns of the Jacobian forming an invertible square block. Reorder the variables as $(u,v)$ so those columns belong to $v$. There are $m-k$ coordinates in $u$ and $k$ in $v$. Consider
  $ G(u,v)=(u,F(u,v)). $
  Its derivative has an identity block and a zero block in the top row of blocks. Below are the derivatives of $F$ with respect to $u$ and $v$. Its determinant is the determinant of the chosen $v$ block, hence nonzero.

  Locally $G$ thus gives smooth new coordinates. In them the level is simply $(u,c)$ with $u$ free in an open range. The parametrization is $u mapsto G^(-1)(u,c)$. Overlap maps are smooth because the other chart just selects some original coordinates from this smooth parametrization.
]

The manifold inherits the Hausdorff and countability properties from Euclidean space. This proof explains how implicit equations give an atlas even when solving them globally by hand is impractical.

== A two-link robot

Let $p$ be the elbow and $q$ the tip of a plane robot with two unit rods. With the base at the origin, the two length restrictions are
$ F(p,q)=(p dot p,(q-p) dot (q-p))=(1,1). $

#plate[
  #image("../art/manifolds-links.svg", width: 98%, alt: "Two rods of unit length join the origin, elbow p and tip q. In the straight configuration the two marked velocities are perpendicular to the rods.")
][The rods constrain the configuration even in a straight pose. The vertical arrows suggest small allowed changes.]

#pagebreak(weak: true)
There are four scalar variables in $p,q$. In blocks of two columns the derivative rows are
$ (2p,0), quad (-2(q-p),2(q-p)), $
where each vector stands for a row of its two components. The second row has a nonzero final block because $q-p$ has length one. The first row has a zero final block and a nonzero first block. The rows are independent at every allowed position. Thus the *configuration space*, the set of all allowed pairs, is a smooth two-dimensional manifold. Even the fully extended pose passes. Later we will see what fails there when the controller asks to move the tip.

== What a failed test means

The equation $(x^2+y^2-1)^2=0$ describes the very same smooth circle, but its derivative vanishes along the whole level. The equation has lost first-order information. The equation $x y=0$ gives the crossing of Lesson 1, which genuinely has no manifold chart at zero. Rank failure asks us to investigate. A better defining function or a local obstruction can settle the question.

#practice[
+ Find the dimension of $x^2+4y^2+9z^2=1$. At $(0,0,1/3)$ name two free coordinates and solve for the third locally.
+ In $RR^3$ impose $x^2+y^2+z^2=1$ and $z=1/2$. Verify independence and describe the level geometrically. Repeat the rank check at $z=1$.
+ In $RR^4$ impose $x_1^2+x_2^2=1$ and $x_3^2+x_4^2=1$. Prove that the result is a two-manifold and identify it as a product.
+ A robot has three nonzero fixed-length rods with freely rotating plane joints and a fixed base. Count degrees of freedom using its three endpoint positions as variables. Justify independence.
+ Show that the double cone $x^2+y^2=z^2$ has smooth two-dimensional patches away from the origin. Why is the origin different? Compare the two halves after deleting the tip.
][
+ The derivative row $(2x,8y,18z)$ cannot vanish on the level, so the dimension is $3-1=2$. Near the point use $x,y$ and recover $z$ from $3z=sqrt(1-x^2-4y^2)$, taking the positive sign.
+ The rows $(2x,2y,2z)$ and $(0,0,1)$ are independent when $(x,y)!=0$. On $z=1/2$ the level is a circle of radius $sqrt(3)/2$. At $z=1$ only the north pole remains and the two rows are parallel. The level is a zero-dimensional manifold, and this value is critical.
+ The derivative rows occupy separate blocks of two columns and each has length two. They give rank two in four variables, so the dimension is two. The two independent circles form $S^1 times S^1$, the torus.
+ There are six scalar coordinates and three squared-length conditions. In any zero combination of their derivative rows, the last endpoint block forces the coefficient of the last rod's row to vanish, since that rod has positive length. Work backward to the second and first endpoints. All coefficients vanish, giving $6-3=3$ degrees of freedom.
+ The defining derivative $(2x,2y,-2z)$ vanishes only at zero. Every neighborhood of zero contains points with $z>0$ and $z<0$, and no other cone point has $z=0$. A punctured chart disk would be connected, while such a patch splits into these two signs when the origin is removed.
]

= Velocity in two coordinate systems

A tip moves counterclockwise on the unit circle at one radian per second. At $p=(3/5,4/5)$, an observer watching $x$ reports a velocity of $-4/5$. Another watching $y$ reports $3/5$. Both observers are using valid one-dimensional charts. What single physical object do the two numbers describe?

#plate[
  #image("../art/manifolds-velocity.svg", width: 99%, alt: "At p = (0.6, 0.8) the tangent arrow points left and up. Its horizontal and vertical components are −0.8 and 0.6.")
][The tangent vector $w$ in the plane has two components. Either component can serve as a local coordinate velocity on this arc.]

On the overlap $y=sqrt(1-x^2)$, so $(d y)/(d x)=-x/y=-3/4$ at $p$. Multiplying the first reading by this derivative gives the second. This chain rule lets us talk about a velocity even when there is no surrounding plane in which to draw it.

== A tangent vector is a first-order motion

Let $c:(-a,a) arrow.r M$ be a smooth curve with $c(0)=p$. Choose a chart $phi$ containing $p$. Its coordinate velocity is the ordinary derivative $(phi compose c)'(0)$, a vector in $RR^n$.

#idea[Tangent space][
  Two curves through $p$ at time zero represent the same *tangent vector* when their coordinate velocities agree in one chart at $p$. The set of these velocity classes is the *tangent space* $T_p M$.
]

Suppose another chart is $psi$ and the transition is $T=psi compose phi^(-1)$. The chain rule gives
$ (psi compose c)'(0)=D T(phi(p)) (phi compose c)'(0). $
Thus equality of velocities in one chart gives equality in every other chart. A transition changes components by an invertible linear map.

Every $a$ in $RR^n$ occurs. For small $t$, the curve
$ c(t)=phi^(-1)(phi(p)+t a) $
is defined since the chart range is open. Its coordinate velocity is $a$. Add tangent vectors and multiply them by scalars in coordinates. Chart changes act linearly on components, so the result is independent of the chart. Thus $T_p M$ has dimension $n$.

#worked[Same tangent, different journeys][
  In the plane consider $c(t)=(t,t^2)$ and $b(t)=(t,0)$. Both start at the origin and have coordinate velocity $(1,0)$. They determine the same tangent vector. Their positions differ for every nonzero time. The vector retains first derivatives and discards higher-order behavior.

  In any two-dimensional chart, translate both paths by the address of a chosen point. For small times they stay in the open chart range. The inverse chart gives two journeys with the same tangent there.
]

== A formula for constraint surfaces

When $M$ is a regular level $F^(-1)(lr({c}))$ in $RR^m$, we can represent a tangent vector by its ordinary ambient velocity $w$. Differentiating the constant equation $F(gamma(t))=c$ at a curve through $p$ gives
$ D F(p) w=0. $
So the allowed velocities lie in the *kernel* of the derivative, the vectors it sends to zero.

#plate[
  #image("../art/manifolds-tangent.svg", width: 98%, alt: "A plane through p touches the sphere. In cross section the radius continues as the normal n while the tangent w runs perpendicular to the radius.")
][The tangent plane drawn through $p$ consists of points $p+w$. The vectors $w$ themselves are perpendicular to the normal $n$.]

Why does every kernel vector occur? The chart in the regular level proof selects $m-k$ free coordinates. The derivative of its parametrization sends coordinate velocities linearly to ambient velocities. If a tangent vector has zero ambient velocity, its free-coordinate velocity is zero, so the vector is zero. Thus the ambient representation is injective and its image has dimension $m-k$. By rank and nullity the kernel also has dimension $m-k$. A subspace of equal dimension fills the kernel. We have proved
$ T_p M = ker D F(p) $
using this ambient representation.

#worked[Move along a sphere][
  For $S^2$ the defining function is $F(p)=p dot p$ and the derivative sends $w$ to $2p dot w$. Therefore $T_p S^2$ consists of all $w$ with $p dot w=0$.

  There is a direct realization of every such vector. Normalize the straight trial path,
  $ gamma(t)=(p+t w)/sqrt(1+t^2 norm(w)^2). $
  The denominator is exactly the length of the numerator, since the cross term vanishes. Its derivative at zero is zero, so $gamma'(0)=w$.
]

#practice[
+ A chart transition is $v=2u+u^2$ near $u=1$. Convert the coordinate velocity $u'(0)=-3$ at that point to the $v$ chart.
+ At $p=(1,2,5)$ on $z=x^2+y^2$, give the tangent vectors associated with coordinate velocities $(1,0)$ and $(0,1)$. Write the tangent plane through $p$.
+ Find a basis for the tangent space of $S^2$ at $((1,2,2))/3$. Verify both vectors directly.
+ A curve has nonzero coordinate velocity in one smooth chart. Can another smooth chart make that velocity zero? Explain the role of invertibility.
+ At a point of the product $S^1 times S^1$ written as $(p,q)$, characterize all tangent vectors $(u,v)$ and give a basis in terms of $p$ and $q$.
][
+ The derivative of the transition is $2+2u=4$ at the point. The chain rule gives $v'(0)=4(-3)=-12$.
+ Differentiate $(x,y,x^2+y^2)$ in the two coordinate directions to obtain $(1,0,2)$ and $(0,1,4)$. Adding their linear combinations to the point gives $z-5=2(x-1)+4(y-2)$.
+ We need $w_1+2w_2+2w_3=0$. The choices $(-2,1,0)$ and $(-2,0,1)$ both satisfy this equation and are independent. The tangent space has dimension two, so they form a basis.
+ Every change of components multiplies by an invertible Jacobian. Its kernel consists only of zero, so a nonzero velocity stays nonzero. The cubic example failed exactly this condition.
+ Differentiating the two length constraints gives $p dot u=0$ and $q dot v=0$. Let $J(x,y)=(-y,x)$. Then $(J p,0)$ and $(0,J q)$ lie in the kernel and are independent, one turning each circle. Dimension two gives a basis.
]

= What a map does to velocity

The robot has two independent joint controls. When both links point to the right, could their tip have an instantaneous velocity to the right? The question concerns the map from a configuration to its tip. The configuration itself passed the manifold test. We now need the derivative of a map between manifolds.

#idea[The differential][
  For a smooth map $F:M arrow.r N$ define the *differential* at $p$ by
  $ d F_p:T_p M arrow.r T_(F(p)) N. $
  Represent $w$ by a curve $c$ through $p$. The output $d F_(p)(w)$ is the velocity of $F compose c$ at time zero.
]

In input coordinates $phi$ and output coordinates $psi$, the output components are the Jacobian of $psi compose F compose phi^(-1)$ at $phi(p)$ times the input components. This follows by differentiating the curve in coordinates. The formula proves that the answer depends only on the input velocity, and it makes $d F_p$ linear.

If $G$ follows $F$, follow the curve through both. This proves the chain rule
$ d(G compose F)_p=d G_(F(p)) compose d F_p. $
Changing charts multiplies the coordinate matrix by invertible matrices on the left and right, so its rank is independent of coordinates.

== Which velocities can a controller produce?

Write the elbow and tip positions as $(p,q)$ and their velocities as $(u,v)$. The tangent space equations from the rod lengths are
$ p dot u=0, quad (q-p) dot (v-u)=0. $
The tip map $E(p,q)=q$ has differential $(u,v) mapsto v$ on these allowed pairs.

#plate[
  #image("../art/manifolds-tip.svg", width: 99%, alt: "The bent arm can move its tip both rightward and upward. The straight arm has only vertical tip velocities, with the horizontal arrow crossed out.")
][In the bent pose we can request two independent tip directions. At full extension every allowed first-order tip motion is vertical.]

#worked[Two different ranks][
  In the bent pose $p=(1,0)$ and $q=(1,1)$. The equations say $u_1=0$ and $v_2=u_2$. Given any $v$ we may choose $u=(0,v_2)$. Thus the differential is onto, of rank two.

  In the straight pose $p=(1,0)$ and $q=(2,0)$. We get $u_1=0$ and $v_1=u_1=0$. Every vertical $v$ is possible, so the rank is one. Bending can move the tip inward over time, but the horizontal change can start at second order.
]

Indeed, take link directions $(cos t,sin t)$ and $(cos t,-sin t)$. The tip is $(2cos t,0)$. Its first derivative at zero vanishes while its second derivative is $(-2,0)$. An inward motion is compatible with the first-order obstruction.

== Three useful descriptions

A map is an *immersion* if its differential is one-to-one everywhere. It preserves all nonzero input velocities. A map is a *submersion* if its differential is onto everywhere. Every output velocity is achievable at every input point. For a map to a positive-dimensional target we call a point *critical* if the differential there fails to be onto. The other points are *regular*.

A smooth *embedding* is an immersion that is also a homeomorphism onto its image with the topology inherited from the target. This adds global requirements. Local velocity information alone can miss self-intersections.

#plate[
  #image("../art/manifolds-figure8.svg", width: 98%, alt: "The circle parameters 0 and π both map to the crossing of a figure eight, one with an upward-right tangent and one with an upward-left tangent.")
][At the crossing the two parameters have distinct, nonzero output velocities. The image itself has a branch.]

#worked[An immersion with a crossing][
  In a circle angle $t$ take $F(t)=(sin t,sin(2t))$. The formula is periodic with period $2pi$, so it respects the angle seam. Its derivative is $(cos t,2cos(2t))$.

  If the first entry is zero, $t$ is an odd multiple of $pi/2$ and the second entry is $-2$. Thus the derivative never vanishes. This is an immersion. Both $0$ and $pi$ map to $(0,0)$, so the map fails to be an embedding.
]

If a smooth map between manifolds of equal dimension has invertible differential at a point, the inverse function theorem in coordinates gives a smooth inverse between suitable neighborhoods. This *local diffeomorphism* property is compatible with many different points having the same image globally.

#practice[
+ On the unit sphere consider the height $h(x,y,z)=z$. Find its critical points using tangent planes and describe the image of its differential elsewhere.
+ A circle map doubles the angle, sending $t$ to $2t$ modulo $2pi$. Is it an immersion, a submersion or an embedding? More than one answer may apply.
+ Compute the differential of the projection $M times N arrow.r M$. Which of the two rank conditions holds when both factors have positive dimension?
+ For the robot in a fully folded pose $p=(1,0)$ and $q=(0,0)$, find the image and kernel of the tip differential.
+ Prove that a smooth map with a smooth left inverse is an immersion. What does a smooth right inverse imply at points reached by that inverse?
][
+ The height differential takes the third component of a tangent vector. At either pole the tangent plane is horizontal and the rank is zero. Elsewhere let $e_3=(0,0,1)$. The tangent vector $e_3-z p$ has third component $1-z^2>0$, so scalar multiples give every real output velocity.
+ In local angle charts the derivative multiplies by two, hence is both injective and onto. We have an immersion and a submersion. Inputs differing by $pi$ have equal output, excluding an embedding.
+ Pairing a chart on each circle gives product coordinates since the transitions act smoothly on each factor. They split a velocity into $(u,v)$. The derivative takes it to $u$, which is onto since $v$ may be zero. Every $(0,v)$ is in the kernel, so the projection is a submersion and fails the immersion condition.
+ The first equation forces $u_1=0$. Since $q-p=(-1,0)$ the second gives $v_1=u_1=0$. The image is the vertical line. The kernel consists of $u=(0,a)$ with $v=0$, a one-dimensional family.
+ If $L compose F$ is the identity, the chain rule gives $d L_(F(p)) compose d F_p$ equal to the identity, forcing $d F_p$ to be injective. If $F compose R$ is the identity, $d F_(R(q)) compose d R_q$ is the identity. Hence $d F$ is onto at every $R(q)$.
]

= From a velocity to a steering rule

A robot moving on a track needs more than its present tangent vector. A steering rule must give it a velocity at every possible position. To make the rule smooth we must compare vectors that live in different tangent spaces.

== Keep the position with the vector

The *tangent bundle* $T M$ is the set of pairs $(p,w)$ where $p in M$ and $w in T_p M$. The projection $pi:T M arrow.r M$ forgets the vector. The *fiber* over $p$ is the whole vector space $T_p M$ sitting over that point.

#plate[
  #image("../art/manifolds-bundle.svg", width: 100%, alt: "Counterclockwise unit tangents around the circle correspond to points at height 1 on a cylinder. The highlighted vertical line records all signed speeds at one position.")
][On the circle write a tangent vector as a scalar times the unit counterclockwise vector. The right drawing shows a finite stretch of the resulting cylinder.]

A chart $phi$ on an $n$-manifold gives $n$ coordinates $u=phi(p)$ for the base and $n$ components $a$ for a velocity. Together $(u,a)$ range over $phi(U) times RR^n$. If the base coordinates change by $T$, the bundle coordinates change by
$ (u,a) mapsto (T(u),D T(u)a). $
This map is smooth because all derivatives of $T$ are smooth. Its inverse comes from the inverse chart transition. Thus these local product descriptions fit into a smooth atlas of dimension $2n$.

To be precise, declare sets open when their descriptions in every bundle chart are open. The transitions guarantee that each chart is a homeomorphism on its domain. Distinct base points can be separated in $M$, and different vectors at one point can be separated in one bundle chart. A countable atlas suffices. In a countable basis for $M$, take the basis elements that fit inside some chart and choose one such chart for each. The restrictions cover $M$. Their bundle charts have countable Euclidean bases.

#idea[Vector field][
  A smooth *vector field* assigns $X(p) in T_p M$ to each point so that its coordinate components vary smoothly. Equivalently the map $p mapsto (p,X(p))$ is a smooth section of the tangent bundle. A section picks one point of each fiber and projects back to the original base point.
]

#worked[The circle has a global direction][
  Let $J(x,y)=(-y,x)$. On the unit circle $J p$ is perpendicular to $p$ and has length one. Every tangent vector $w$ has a unique expression $w=s J p$. The inverse formula is $s=w dot J p$.

  Both formulas are smooth. Thus the entire tangent bundle is diffeomorphic to $S^1 times RR$. The unit counterclockwise field corresponds to the horizontal circle at $s=1$. Negative values of $s$ ask the robot to turn clockwise.
]

== Follow the field

An *integral curve* of $X$ is a curve satisfying $gamma'(t)=X(gamma(t))$. This is an ordinary differential equation in any chart. The velocity transition rule transforms both sides by the same Jacobian. We use the local existence and uniqueness theorem for smooth ordinary differential equations. Each initial point has a unique solution for a sufficiently short time.

#plate[
  #image("../art/manifolds-flow.svg", width: 97%, alt: "The arrows circle counterclockwise. Beside them the graph starting at x = 1 when t = 0 rises without bound as t approaches 1.")
][Rotation is defined for all time. On the line the rule $x'=x^2$ can carry a solution beyond every finite bound in one unit of time.]

The circle field $X(p)=J p$ has the explicit solution
$ Phi_(t)(p)=(cos t)p+(sin t)J p. $
Its derivative is $-(sin t)p+(cos t)J p$, which equals $J Phi_(t)(p)$ because $J^2 p=-p$. The formula starts at $p$ and stays on the circle. Following for time $s$ and then time $t$ gives the same result as following for time $s+t$, by the angle addition formulas.

The family $Phi_t$ is the *flow* of the vector field. In general the same composition law follows from uniqueness wherever both journeys exist for the required times. On the line, $x'=x^2$ with $x(0)=1$ gives $x(t)=1/(1-t)$ for $t<1$. No real position at time one continues this journey continuously. Smoothness of a field guarantees local steering, while global existence is a further question.

== A field on the sphere

Project a fixed upward vector $e_3=(0,0,1)$ onto each tangent plane of $S^2$ by removing its component along the normal. The result $X(p)=e_3-z p$ is smooth and tangent. It vanishes at both poles. Could a cleverer steering rule avoid every zero? We will return to that question after learning to measure signed area.

#practice[
+ A one-dimensional chart transition is $v=ln u$ on $u>0$, with natural logarithm. Convert the bundle coordinates $(u,a)=(4,-6)$ to the new chart.
+ On the unit circle consider $X(p)=2J p$. Give its flow and the shortest positive time to return.
+ For the projected upward field on the sphere, find the rate of change of height along its integral curves. Where is the height strictly increasing?
+ Solve $x'=x^2$ with $x(0)=a$ and find the maximal time interval containing zero for each sign of $a$.
+ A torus is $S^1 times S^1$. Exhibit two smooth fields that are independent at every point. How many dimensions does its tangent bundle have?
][
+ The derivative of the natural logarithm is $1/u$, so the new components are $(ln 4,-6/4)=(ln 4,-3/2)$. The base and vector transform by different formulas.
+ Replace $t$ by $2t$ in the rotation formula. Differentiation introduces the factor two. The angle first increases by $2pi$ when $t=pi$.
+ The third component is $1-z^2$, positive for $-1<z<1$ and zero at the two poles. Thus away from the poles the flow gains height.
+ For $a!=0$, the time derivative of $1/x$ is $-x' / x^2=-1$. Thus $1/x=1/a-t$, or $x=a/(1-a t)$. For $a>0$ the interval is $(-infinity,1/a)$ and for $a<0$ it is $(1/a,infinity)$. The denominator vanishes at the finite endpoint. For $a=0$ the constant solution exists for all time.
+ Use $(J p,0)$ and $(0,J q)$ at $(p,q)$. They are nonzero in separate factors and therefore independent. The torus has dimension two and its bundle has dimension four.
]

= Which way is positive?

A robot carries two ordered arrows in its tangent plane. One points forward, the second to the left. After a loop could the notion of “left” have reversed? This is a question about how entire bases change across charts.

== Comparing ordered bases

Two ordered bases of an $n$-dimensional real vector space have the same *orientation* when the matrix converting one into the other has positive determinant. This groups all bases into two classes for $n>=1$. The determinant of a product is the product of the determinants, so agreement is transitive.

#idea[Orientability][
  A smooth manifold is *orientable* if it admits a covering atlas in which every transition derivative has positive determinant. Choosing such compatible signs gives an *orientation*. Equivalently we can select a positive class of tangent bases at each point, with that choice varying continuously in charts.
]

In a connected chart a sign that varies continuously must be constant. A nonzero continuous determinant cannot go from positive to negative without crossing zero. We can reverse the sign of a chart by reflecting one coordinate. The challenge is to make choices that agree around *every* loop.

#worked[Repair the two sphere charts][
  In the stereographic atlas the transition is $T(u)=u/(u dot u)$. Put $r=norm(u)>0$. For a small displacement $a$ the derivative is
  $ D T(u)a = a/r^2 - (2(u dot a)u)/r^4. $
  Taking $a=u$ gives $-u/r^2$. For a perpendicular $a$ we get $a/r^2$. In a radial and perpendicular basis the determinant is therefore $-1/r^4$.

  The displayed atlas has a negative transition. Reflect the first coordinate of the south chart. This contributes another factor $-1$, giving a positive determinant everywhere on the overlap. The sphere is orientable.
]

#plate[
  #image("../art/manifolds-orientation.svg", width: 99%, alt: "At a point inside the unit circle a radial arrow points right and a transverse arrow up. At the inverse point outside, their images point left and up.")
][The derivative of inversion reverses the radial direction and preserves the transverse direction. The dashed unit circle marks the scale.]

== A sign change that cannot be repaired

Build an open Möbius band from the infinite strip $RR times (-1,1)$ by matching each $(t,s)$ to $(t+1,-s)$ and repeating this rule. Small rectangles of width less than one give ordinary coordinates on the band. The matching map has derivative with diagonal entries $1,-1$ and determinant $-1$.

Suppose the band had an orientation. Use each little rectangle to transfer that orientation to the infinite strip. Compared with the usual coordinate order there, the sign is continuous and therefore constant on the connected strip. But the two descriptions $(t,s)$ and $(t+1,-s)$ of one point would require opposite signs, since their transition reverses a basis. The contradiction proves nonorientability. On the sphere two independent chart choices were available. Here we returned to the same strip.

== Allow a boundary

For a manifold with boundary, charts may take values in relatively open subsets of the half-space $H^n={u in RR^n:u_n>=0}$. Points on the flat edge $u_n=0$ form the boundary. Smoothness at that edge means the coordinate formulas extend smoothly to an ordinary open neighborhood in $RR^n$.

Why do charts agree about the edge? A transition and its inverse have inverse derivatives even there, by the chain rule and continuity from the interior. An interior point cannot map to an edge point. The last output coordinate would have a local minimum, giving a zero derivative row. Applying this to the inverse too shows that transitions preserve the edge. Its first $n-1$ coordinates give boundary charts.

At the edge a two-sided curve in $H^n$ has last coordinate at a minimum, so its velocity is tangent to the boundary. For the full tangent space use all $n$ components with the extended transition derivatives. Inward vectors can start a one-sided journey.

#plate[
  #image("../art/manifolds-boundary.svg", width: 99%, alt: "On the upper half-plane the outward arrow points down and the positive boundary arrow right. At the right edge of the annulus the outer rim points up and the inner rim down.")
][The rust arrows point out. Blue marks the positive direction along each edge.]

#worked[Walk around an oriented region][
  The *outward-first rule* makes a boundary basis positive if placing an outward vector before it gives a positive basis of the full space. In the standard upper half-plane, pair $(0,-1)$ with $(1,0)$. Their column determinant is $1$, so traveling right is positive on the boundary.

  On a planar annulus with ordinary orientation the outward vector at the rightmost outer point is $(1,0)$, so the tangent must point up. At the rightmost inner point the outward vector points into the hole, to the left, and the tangent points down. This sign matters in integration.
]

#practice[
+ In the plane test the ordered pairs $((1,2),(3,1))$ and $((2,1),(0,2))$ against the ordinary orientation.
+ In polar coordinates $(r,theta)$, compute the Jacobian determinant of $(r cos theta,r sin theta)$. What changes if you list the angle before the radius?
+ Explain why finding one negative transition in an atlas does not settle orientability. What extra fact made the Möbius band example work?
+ On the unit disk with its ordinary orientation, give an outward unit normal and a positive unit tangent at the boundary point $(cos t,sin t)$. Verify the sign by a determinant.
+ Prove that the outward-first rule gives the same boundary orientation for any outward vector. Work in a half-space chart and compare two choices.
][
+ The determinants are $1-6=-5$ and $4-0=4$. The first pair has the reverse orientation, and the second has the ordinary one.
+ The columns are $(cos theta,sin theta)$ and $(-r sin theta,r cos theta)$, so the determinant is $r$. It is positive for $r>0$. Swapping columns changes it to $-r$. At zero these coordinates fail.
+ A reflection in one chart can repair a negative transition, as on the sphere. In the band, the sign on a single connected strip must be constant, yet the matching rule on the very same strip demands opposite signs. No change of starting sign can help.
+ Use the radial vector $(cos t,sin t)$ and tangent $(-sin t,cos t)$. Both have unit length and the determinant is $cos^2 t+sin^2 t=1$, giving the required order.
+ Both outward vectors have negative last component. One can be written as a positive multiple of the other plus a vector with last component zero. That extra vector is a combination of the boundary basis vectors. Adding such a combination leaves the determinant unchanged and the positive factor keeps its sign.
]

= Length without a preferred chart

A path on a globe stays at one latitude and changes longitude by half a turn. The same change of longitude near a pole costs far less distance than it does on the equator. Coordinate increments alone are poor rulers.

#idea[A Riemannian metric][
  At each point $p$, choose an inner product $g_p$ on the tangent space. This is a symmetric bilinear rule with $g_(p)(w,w)>0$ for every nonzero $w$. Require its entries in any smooth coordinate basis to vary smoothly with position. This choice is called a *Riemannian metric*.
]

In coordinates a metric is a positive definite symmetric matrix $G$. For a velocity with component column $a$ the squared speed is $a^T G a$, where the superscript denotes transpose. If new components are $b=J a$, the same squared speed becomes
$ b^T (J^(-1))^T G J^(-1) b. $
This is how to convert the matrix. The squared speed stays the same. For a piecewise smooth path $gamma$ the length is the integral of speed,
$ L(gamma)=integral_a^b sqrt(g_(gamma(t))(gamma'(t),gamma'(t))) dif t. $

== Measuring a parametrized surface

For a regular parametrization $X(u,v)$ in Euclidean space, inherit the ordinary dot product on tangent vectors. The two coordinate directions are the partial derivatives $X_u$ and $X_v$. A path with components $u(t),v(t)$ has velocity $X_u u'+X_v v'$. Expanding its dot product with itself gives
$ norm(X_u)^2 (u')^2+2(X_u dot X_v)u'v'+norm(X_v)^2(v')^2. $
The three coefficients come from a two-by-two matrix of pairwise dot products, the *Gram matrix*. The middle term matters when the coordinate directions meet at an oblique angle.

#pagebreak(weak: true)
#worked[Unroll a cylinder][
  For radius $R>0$, take
  $ X(theta,z)=(R cos theta,R sin theta,z). $
  The angle direction $(-R sin theta,R cos theta,0)$ has length $R$. The height direction $(0,0,1)$ has length one and is perpendicular to it. Squared speed is $R^2 (theta')^2+(z')^2$.

  Put $s=R theta$. Then the same expression becomes $(s')^2+(z')^2$. The unrolled coordinates preserve lengths. With the number of turns fixed, the shortest route between two positions is a straight segment to the appropriate copy of the endpoint.
]

#plate[
  #image("../art/manifolds-cylinder.svg", width: 98%, alt: "The path descends from A to B after winding once. Unrolling turns it into the diagonal of a rectangle of width 2πR and height h.")
][For one complete turn and a vertical drop $h$, the straight segment in the unrolled sheet has length $sqrt((2pi R)^2+h^2)$.]

== The latitude factor

On the unit sphere use longitude $theta$ and latitude $lambda$ away from the poles and an angle seam. The parametrization is
$ X=(cos lambda cos theta,cos lambda sin theta,sin lambda). $
The longitude derivative has length $cos lambda$ for $-pi/2<lambda<pi/2$. The latitude derivative has length one. Their dot product is zero, so
$ "speed"^2=cos^2 lambda (theta')^2+(lambda')^2. $
At a pole this coordinate formula loses a direction because every longitude describes the same position there. The sphere metric itself still measures two independent directions in a chart around the pole.

#plate[
  #image("../art/manifolds-spheregrid.svg", width: 96%, alt: "The interval between two meridians halves in width at 60 degrees latitude compared with the equator. A section shows the arc AB outside its straight chord.")
][The same longitude interval spans shorter parallels near the pole. On the right, the straight chord leaves the sphere.]

== Why a short great-circle arc wins

Let $A,B$ be unit vectors with angle $alpha=arccos(A dot B)$. For $0<alpha<pi$ the shorter arc in their plane has length $alpha$. If $B=A$, stay still. When $B=-A$, any semicircle through them gives length $pi$. Could a path that leaves this plane be shorter?

#worked[Charge for changing angle][
  Along a smooth path $p(t)$ on the sphere write $z=A dot p$. Then $z'=A dot p'=(A-z p) dot p'$ because $p dot p'=0$. The projected vector $A-z p$ has length $sqrt(1-z^2)$. By the Cauchy–Schwarz inequality,
  $ abs(z')<=sqrt(1-z^2) norm(p'). $
  For $abs(z)<1$, differentiating $arccos z$ divides by $sqrt(1-z^2)$ in magnitude. Therefore the angle from A changes at a rate no greater than the speed.
]

There is an endpoint issue at $z=plus.minus 1$. To cover those points too, first measure $arccos(k z)$ for $0<k<1$. Its derivative has magnitude at most the speed everywhere because $k sqrt(1-z^2)<=sqrt(1-k^2 z^2)$. Integrate along each smooth piece and add. The absolute change of this modified angle from A to B is at most the path length. Let $k$ increase to one. By continuity the change tends to $alpha$. This proves the lower bound, attained by the great-circle arc.

#pagebreak(weak: true)
#worked[Write the winning route][
  When $0<alpha<pi$, subtract the component of B along A and normalize what remains,
  $ U=(B-(cos alpha)A)/(sin alpha). $
  Then $U$ is a unit vector perpendicular to $A$. The curve
  $ c(t)=(cos t)A+(sin t)U, quad 0<=t<=alpha $
  stays on the sphere, starts at A and ends at B. Its velocity also has length one. At opposite endpoints any unit vector perpendicular to A will do. At coincident endpoints take the constant path.
]

The same great circle can also take us the long way around. Every sufficiently short portion of it is a shortest route between its endpoints. A constant-speed curve with this local property is called a *geodesic*. Following a geodesic long enough can still cost more than another route. On a sphere, continuing past the opposite point gives an explicit example.

#practice[
+ In the plane use the parametrization $X(u,v)=(u+v,v)$. Compute the three Gram entries and the squared speed for components $(1,-1)$. Check with the ordinary displacement.
+ On a cylinder of radius $2$, find the shortest path with one full turn and height gain $3$. How short could the route be if the turn were optional?
+ On the unit sphere find the length of a full parallel at latitude $pi/3$. Compare it with the equator.
+ Let $A=(1,0,0)$ and $B=(0,1,0)$. Give a shortest unit-speed path between them and compare its length to the Euclidean chord.
+ For a smooth increasing change of time $t=h(s)$ mapping one time interval onto another, prove that the length of $gamma(h(s))$ agrees with the original length.
][
+ The coordinate directions are $(1,0)$ and $(1,1)$. Their squared lengths are $1,2$ and their dot product is $1$. The speed squared is $1-2+2=1$. The ordinary velocity is $(1,0)-(1,1)=(0,-1)$, also of length one.
+ Unrolling gives displacement $(4pi,3)$ of length $sqrt(16pi^2+9)$. A straight segment realizes it. For instance use $(theta,z)=(2pi t,3t)$ on $0<=t<=1$. With no required turn a vertical segment of length three works and is shortest because no path can cost less than its height gain.
+ The parallel length is $2pi cos(pi/3)=pi$, half the equator's $2pi$. The cosine factor converts angular change to distance.
+ Use $(cos t,sin t,0)$ for $0<=t<=pi/2$. The derivative has length one, so the length is $pi/2$, equal to the angular lower bound. The chord has length $sqrt(2)$ and cuts through the interior.
+ The new velocity is $h'(s) gamma'(h(s))$. The square root of its squared length is the original speed at $h(s)$ times $abs(h'(s))$. Since $h$ increases, this factor is $h'(s)$, exactly the substitution factor for the original integral.
]

= What does a sensor measure?

A velocity is a direction with a rate. A pressure sensor at a moving point might return the rate at which pressure changes along that direction. A device that responds linearly to each velocity is a different mathematical object from the velocity it measures.

#idea[Covectors and one-forms][
  A *covector* at $p$ is a linear function $T_p M arrow.r RR$. The space of all such functions is the *cotangent space* $T_p^* M$. A smooth choice of covector at every point is a *one-form*.
]

For a smooth real function $f$, its differential at $p$ is already a covector. On a curve of velocity $w$ it returns the rate of change of $f$. In plane coordinates $d x$ reads the first component of a velocity, while $d y$ reads the second. Thus $alpha=P d x+Q d y$ gives
$ alpha_(p)(u,v)=P(p)u+Q(p)v. $
The coefficients can vary from point to point. A smooth one-form of the shape $d f$ for one globally defined function $f$ is called *exact*.

#plate[
  #image("../art/manifolds-form.svg", width: 99%, alt: "Three arrows from the origin meet lines of slope 2. Vector v runs along a level, u goes toward larger values, and w toward smaller ones. At p on a circle the turning direction is perpendicular to the radius.")
][On the left the lines are levels of $2x-y$. The reading $2 d x-d y$ vanishes along $v$. On the right, a radial motion has no turning component.]

== A one-form changes coordinates differently

If the components of a velocity become $b=J a$ under a coordinate change, the covector acting on $a$ by a row $L$ must now use $L J^(-1)$, since $L J^(-1)b=L a$. Thus covectors use the inverse matrix.

A metric can turn a vector $v$ into a covector by the rule $w mapsto g_(p)(v,w)$. Without such a choice, the two roles stay distinct.

#worked[Read a form in polar coordinates][
  Write $x=r cos theta$, $y=r sin theta$ on a patch with $r>0$. Differentiate the coordinate functions,
  $ d x=cos theta d r-r sin theta d theta, $
  $ d y=sin theta d r+r cos theta d theta. $
  Substituting these into $x d y-y d x$ cancels both radial terms. The angular terms give $r^2 d theta$. Thus on this chart
  $ omega=(x d y-y d x)/(x^2+y^2)=d theta. $
  The Cartesian formula is smooth on the entire punctured plane, even across an angle seam.
]

More generally, a smooth map $F:M arrow.r N$ lets us pull a form $beta$ on $N$ back to $M$. The *pullback* first sends a velocity forward, then reads it with the given sensor,
$ (F^* beta)_(p)(w)=beta_(F(p))(d F_(p)(w)). $
Our polar substitution is exactly this procedure applied to the polar parametrization.

== Add the readings along a journey

The integral of a one-form over an oriented smooth curve $c$ is
$ integral_c alpha=integral_a^b alpha_(c(t))(c'(t)) dif t. $
Add the integrals for a piecewise smooth path. Reversing the direction reverses the sign because a covector is linear in the velocity. Changing the pace while keeping direction preserves the integral by substitution.

#worked[The endpoint test][
  For an exact form $alpha=d f$, its reading on $c'$ is precisely $(f compose c)'$. The fundamental theorem of calculus gives
  $ integral_c d f=f(c(b))-f(c(a)). $
  Every closed trip must therefore give zero. One nonzero closed integral disproves exactness.
]

#plate[
  #image("../art/manifolds-angle.svg", width: 97%, alt: "The negative horizontal ray cuts the circle. Above the cut the angle tends to π and below it to −π. The uncut circle has a counterclockwise arrow.")
][The cut admits angles between $-pi$ and $pi$, with these limits excluded. On a full circuit the running angle gains $2pi$.]

Take $c(t)=(cos t,sin t)$ for $0<=t<=2pi$. For the angular form $omega$, the denominator is one and the numerator on $c'$ is $cos^2 t+sin^2 t=1$. The integral is $2pi$. Therefore $omega$ is not exact on the punctured plane even though it equals $d theta$ in every local angle chart. A quantity can be measured consistently along every trip while its accumulated total depends on the route.

#practice[
+ At $(2,1)$ evaluate $d(x^2 y)$ on velocity $(3,-1)$. Verify the result by differentiating along a straight path.
+ Pull $alpha=y d x+x d y$ back along $c(t)=(t,t^2)$ and integrate from zero to two. Check by finding a potential.
+ Integrate $x d y$ from $(0,0)$ to $(1,1)$ along the straight diagonal. Repeat by traveling first horizontally and then vertically. What does this tell you about exactness?
+ Find the integral of $omega$ around the origin-centered circle of radius $R>0$ traversed clockwise twice. Explain why the radius disappears.
+ Prove that $F^*(d f)=d(f compose F)$ for any smooth map $F:M arrow.r N$ and smooth $f:N arrow.r RR$.
][
+ Here $d(x^2 y)=2x y d x+x^2 d y$. At $(2,1)$ the reading is $4 dot 3+4(-1)=8$. Along $(2+3t,1-t)$ the function is $(2+3t)^2(1-t)$ with derivative $12-4=8$ at zero.
+ Substitution gives $t^2 d t+t dot 2t d t=3t^2 d t$. Its integral is $8$. Since $alpha=d(x y)$, the endpoint check is $2 dot 4-0=8$.
+ On the diagonal take $x=y=t$ and integrate $t$ from zero to one to get $1/2$. On the horizontal leg $d y$ reads zero, and on the vertical leg $x=1$, giving a total of one. Exactness would force equal totals.
+ Use $c(t)=(R cos t,-R sin t)$ for $0<=t<=4pi$. The numerator on $c'$ gives $-R^2$ while the denominator is $R^2$. The reading is $-1$, giving $-4pi$ for the two turns.
+ On any tangent vector $w$ the left side reads $d f_(F(p))(d F_(p)(w))$. The chain rule identifies this with $d(f compose F)_(p)(w)$. Equal readings on every vector mean equal covectors.
]

= From edges to interiors

A surveyor walks counterclockwise around a rectangle and records the line integral of a one-form. A partner divides the rectangle into small tiles and walks around every tile. What is the relation between the two totals?

#plate[
  #image("../art/manifolds-tiles.svg", width: 99%, alt: "One rectangle becomes two side by side. Counterclockwise travel goes up the seam on the left tile and down it on the right.")
][Each interior edge is traveled twice in opposite directions. The outside boundary is traveled exactly once.]

The shared edges cancel. This simple observation turns a local calculation into a theorem about entire surfaces. We need to identify the quantity measured *inside* each tile.

== A sensor for oriented area

A *two-form* assigns to each point an alternating bilinear rule on pairs of tangent vectors, with coefficients varying smoothly in charts. Bilinear means linear in each input separately. Alternating means reversing the order changes the sign. In particular two equal vectors give zero.

For one-forms $alpha,beta$, their *wedge product* is the two-form defined pointwise by
$ (alpha ∧ beta)(u,v)=alpha(u)beta(v)-alpha(v)beta(u). $
Thus $(d x ∧ d y)(u,v)=u_1 v_2-u_2 v_1$, the signed area of the parallelogram on the two vectors.

#plate[
  #image("../art/manifolds-area.svg", width: 96%, alt: "A curved arrow turns from u to v counterclockwise in the positive picture and from v to u clockwise in the negative picture.")
][The parallelogram is unchanged. Interchanging the two inputs changes the sign of its oriented area.]

On a surface every two-form in local coordinates is $H d x ∧ d y$ for a function $H$. Bilinearity reduces the inputs to the two coordinate basis vectors. Equal basis vectors contribute zero, and exchanging the distinct ones changes the sign. The single coefficient $H$ is the value on the ordered coordinate basis.

To integrate on an oriented coordinate rectangle, integrate $H$ over that rectangle using the ordinary double integral. This is an iterated integral, one variable at a time. Coordinate changes multiply the wedge product by the Jacobian determinant. On positively oriented charts this is the positive factor from the change-of-variables formula for a double integral.

== A derivative for one-forms

#idea[Exterior derivative in two dimensions][
  For $alpha=P d x+Q d y$ put
  $ d alpha=(Q_x-P_y) d x ∧ d y, $
  where a subscript denotes partial differentiation. A one-form with $d alpha=0$ is *closed*. Every exact form $d f$ is closed because the two mixed second partial derivatives of a smooth function agree.
]

Why is the formula compatible with changing coordinates? Write $x=x(u,v)$ and $y=y(u,v)$. In the new chart the two coefficients are
$ A=P x_u+Q y_u, quad B=P x_v+Q y_v. $
When we expand $B_u-A_v$, all terms involving mixed second derivatives of $x$ or $y$ cancel. The terms involving $P_x$ and $Q_y$ also cancel. The surviving terms give
$ B_u-A_v=(Q_x-P_y)(x_u y_v-x_v y_u). $
The factor on the right is exactly the determinant by which the signed area changes.

#worked[Add the four sides][
  Take the rectangle $[a,b] times [c,d]$ with the ordinary orientation. Along the horizontal sides only the $P d x$ term contributes. Along the vertical sides only $Q d y$ contributes. Following the outward-first orientation gives the sum
  $ integral_a^b (P(x,c)-P(x,d)) dif x $
  $ + integral_c^d (Q(b,y)-Q(a,y)) dif y. $
  At fixed $x$ the first difference is the integral of $-P_y$ from $c$ to $d$. At fixed $y$ the second difference is the integral of $Q_x$ from $a$ to $b$. Combining the two iterated integrals gives the integral of $Q_x-P_y$ over the rectangle.
]

== Stokes' theorem for a surface

The calculation proves the following identity on a rectangle $S$ with its positively oriented boundary $partial S$,
$ integral_(partial S) alpha=integral_S d alpha. $
It also proves it for a smooth parametrized tile with the corresponding orientation, by the coordinate-change calculation. Tile a surface with compatible orientations and the inner edges cancel in pairs. This proves the identity for surfaces assembled from such tiles. The general *Stokes theorem* gives the same identity on a compact oriented smooth surface with boundary for a smooth one-form defined over the surface.

#worked[The missing center of a disk][
  The angular form from Lesson 10 is locally $d theta$ everywhere it is defined, so its exterior derivative is zero. On an annulus centered at the origin, the outer boundary contributes $2pi$ and the clockwise inner one contributes $-2pi$. The boundary total is zero, exactly as Stokes predicts.

  For a whole disk around zero the angular form fails to exist at the center. The missing point is why a nonzero outer integral is possible without any nonzero exterior derivative on the punctured disk.
]

== A two-form on the sphere

For an oriented surface in three-space, choose a unit normal $n$ that agrees with the orientation. At a point read a pair of tangent vectors by the scalar triple product
$ sigma_(p)(u,v)=n dot (u times v). $
The cross product is perpendicular to the tangent plane, so this reading is the signed parallelogram area. For a positively oriented parametrization $X$, the area coefficient is $norm(X_u times X_v)$. Its square is
$ norm(X_u)^2 norm(X_v)^2-(X_u dot X_v)^2, $
the determinant of the Gram matrix from Lesson 9.

On the unit sphere the outward unit normal is $p$ itself. Using longitude followed by latitude gives positive orientation and area coefficient $cos lambda$. Integrating first in latitude from $-pi/2$ to $pi/2$ gives $2$. Integrating in longitude through one turn gives total area $4pi$. The seam and two poles contribute no area. Later we will use the sign of this integral to test a proposed steering rule.

#practice[
+ Compute $(d x ∧ d y)(u,v)$ for $u=(1,3)$ and $v=(4,2)$. Repeat with $v$ replaced by $v+5u$. Explain the result.
+ Let $alpha=x y d x+x^2 d y$. Integrate $d alpha$ on $[0,2] times [0,1]$. Check the answer by evaluating the four side integrals.
+ Show that $alpha=x d y-y d x$ gives twice the area of a compact planar region when integrated around its positively oriented boundary. Assume a smooth boundary.
+ Compute the signed area factor $d x ∧ d y$ in polar coordinates. Use it to find the area of an annulus with radii $a$ and $b$, where $0<a<b$.
+ A smooth one-form on a compact oriented sphere has an exterior derivative positive on every positively oriented tangent basis. Find a contradiction.
][
+ The value is $1 dot 2-3 dot 4=-10$. Bilinearity gives the same value after the replacement because $(d x ∧ d y)(u,u)=0$. Adding a multiple of one side to the other shears the parallelogram without changing signed area.
+ We have $Q_x-P_y=2x-x=x$. Integrating over the unit height then from $0$ to $2$ gives $2$. Starting at the lower left, the bottom contributes zero, the right side $4$, the top $integral_2^0 x dif x=-2$ and the left zero. The sum checks.
+ Here $P=-y$ and $Q=x$, so $d alpha=2 d x ∧ d y$. Stokes turns the boundary integral into twice the ordinary area of the region.
+ The two derivative columns of the polar map have determinant $r$. Thus $d x ∧ d y=r d r ∧ d theta$. Integrating $r$ from $a$ to $b$ and then the angle through $2pi$ gives $pi(b^2-a^2)$. The repeated seam has zero area.
+ A smooth everywhere positive area coefficient has positive integral. The sphere has empty boundary, so the integral of any globally defined exterior derivative of a one-form must equal zero by Stokes. Both properties cannot hold.
]

= Four changes in a sequence of slices

An imaging device passes a plane through a torus. A slice first appears as a dot, then becomes a loop. At another position we see two loops. What must happen during the change? We can predict each event by differentiating a single function.

Use the torus made by rotating a circle of radius one around a vertical axis three units from its center. With $a=3+cos phi$, a pair of angles gives the point
$ X(theta,phi)=(a cos theta,a sin theta,sin phi). $
Here $theta$ goes around the main ring and $phi$ goes around its tube. The angles are understood modulo $2pi$. To recover them locally, read the angle $theta$ from $(x,y)$ and $phi$ from $(sqrt(x^2+y^2)-3,z)$. Neither pair vanishes. On small open angle ranges these smooth inverse formulas give charts.

#plate[
  #image("../art/manifolds-levels.svg", width: 87%, alt: "Four parallel guides cross the torus. Outer contacts have x equal to −4 and 4. The two contacts with the inner rim have x equal to −2 and 2.")
][The slicing coordinate is $x$. The four marked points are positions where a plane of constant $x$ is tangent to the surface.]

Our measuring function is $h(theta,phi)=(3+cos phi)cos theta$. A fixed reading $c$ gives a *level set*, here the intersection with $x=c$. At a regular point the differential of $h$ is onto $RR$. The level set theorem in local coordinates makes that level a smooth curve nearby.

#pagebreak(weak: true)
== Find the exceptional readings

#worked[Locate all critical points][
  The two partial derivatives are
  $ h_theta=-(3+cos phi)sin theta, quad h_phi=-sin phi cos theta. $
  Since $3+cos phi>=2$, the first derivative vanishes only when $theta$ is $0$ or $pi$ modulo $2pi$. There $cos theta$ is nonzero. The second equation now requires $phi$ to be $0$ or $pi$. The four possible pairs give readings $4,2,-4,-2$.
]

To learn what happens near these points, take the matrix of second partial derivatives, the *Hessian*. At each of the four points its mixed entry $sin theta sin phi$ vanishes. The two diagonal entries are
$ -(3+cos phi)cos theta, quad -cos phi cos theta. $

#plate[
  #table(columns: (25%,14%,28%,31%),
    [*Angles*], [$h$], [*Diagonal*], [*Type*],
    [$(0,0)$], [$4$], [$-4,-1$], [maximum],
    [$(0,pi)$], [$2$], [$-2,1$], [saddle],
    [$(pi,pi)$], [$-2$], [$2,-1$], [saddle],
    [$(pi,0)$], [$-4$], [$4,1$], [minimum],
  )
][At each saddle one coordinate direction raises the reading and the other lowers it.]

In the second-order Taylor approximation the linear term vanishes at a critical point. With diagonal entries of opposite signs, the two coordinate axes give opposite kinds of change. If both entries are positive, the quadratic term is positive in every direction and dominates the smaller remainder near the point. This gives a strict minimum. Both negative give a strict maximum. In each case the Hessian is invertible. Such a critical point is called *nondegenerate*.

== Count the loops directly

#plate[
  #image("../art/manifolds-slices.svg", width: 99%, alt: "At x = 0 two circles are separate. At x = 2 two lobes meet at the origin. At x = 3 one oblong loop surrounds the origin.")
][Three slices in the $y z$ plane. At the middle value the two loops meet at a saddle point.]

#pagebreak(weak: true)
For $c>=0$, solve $cos theta=c/(3+cos phi)$.
For $0<=c<2$ the right side lies in $[0,1)$ for every $phi$. The two choices of $theta$ have opposite signs of $sin theta$. Each varies continuously as $phi$ goes around once. These give two separate circles.

At $c=2$ the choices agree only at $phi=pi$. The loops cross there. Near $pi$ we have
$ y^2=(1+cos phi)(5+cos phi), quad y=plus.minus z sqrt((5+cos phi)/(1-cos phi)). $
The two branches have slopes $plus.minus sqrt(2)$ in $z$ at the crossing.

For $2<c<4$ we must have $cos phi>=c-3$, so the tube angle is confined to a closed arc around zero. The two choices of $theta$ meet at its two ends and nowhere else. Two copies of an interval joined at both endpoints give one circle.

At $c=4$ only $(0,0)$ remains. Above $4$ the level is empty. Reflection across the $y z$ plane gives the same pattern for negative readings.

== Which parts of this computation are intrinsic?

Changing coordinates multiplies the first derivative by an invertible matrix. At a critical point it is still zero. For the Hessian at a critical point, the second derivative chain rule gives $J^T H J$, where $J$ is the derivative of the change from new coordinates to old. All terms with second derivatives of the coordinate change are multiplied by the vanishing first derivatives of $h$.

The new quadratic expression on a vector $a$ is the old expression on $J a$. Since $J$ is invertible, the existence of positive and negative directions is unchanged. A clever choice of coordinates cannot turn either saddle into a regular point or a maximum.

#practice[
+ For $c=3$, determine the permitted tube angles and find the two $theta$ values when $phi=0$. Where do the two branches join?
+ At the saddle with reading $2$, fix $theta=0$ and vary $phi$ near $pi$. Then fix $phi=pi$ and vary $theta$ near zero. Check the opposite signs directly.
+ Replace the main radius $3$ by $R$ and the tube radius $1$ by $r$, with $R>r>0$. Find all critical readings for the same slicing direction.
+ Consider the vertical reading $z=sin phi$. Where is it critical? Check whether these critical points are nondegenerate. What does the top level look like?
+ In the plane the function $h(x,y)=x^2-y^2$ has a saddle at zero. Use coordinates $u=x+y$, $v=x-y$ to describe its levels. What happens exactly at level zero?
][
+ The condition is $cos phi>=0$, so take $-pi/2<=phi<=pi/2$. At $phi=0$ the main angles are $plus.minus arccos(3/4)$. At $phi=plus.minus pi/2$ the right side is one, so the branches join at $theta=0$ at both ends.
+ For $theta=0$ the function is $3+cos phi$, with a minimum of two at $pi$. For $phi=pi$ it is $2cos theta$, with a maximum of two at zero. The two paths already witness the saddle.
+ The formula becomes $(R+r cos phi)cos theta$. The prefactor stays positive, so the same four angle pairs work. Their readings are $plus.minus(R+r)$ and $plus.minus(R-r)$.
+ The derivative in $theta$ is always zero and in $phi$ it is $cos phi$. Thus the top and bottom circles $phi=plus.minus pi/2$ are critical. The Hessian has an entire zero row, so all these points are degenerate. The top level is a horizontal circle of radius three.
+ The factorization gives $h=u v$. Nonzero levels are hyperbolas $v=c/u$. At zero the union of the two axes has a crossing. The gradient vanishes exactly at the crossing.
]

= Plan a two-joint motion

A two-link robot must trace a prescribed curve. Which points can it reach? Which elbow positions work? Where will a small request demand large changes in motor speeds? Use the unit rods and fixed base of Lesson 4.

Measure absolute angles $theta,psi$ from the same horizontal axis. With $e(t)=(cos t,sin t)$ and $J(x,y)=(-y,x)$ the elbow and tip are
$ p=e(theta), quad q=e(theta)+e(psi). $
A configuration gives two unit directions $(p,q-p)$ with smooth inverse $(a,b) mapsto (a,a+b)$. This identifies the configuration manifold with the torus $S^1 times S^1$. Use angle charts locally.

== First find the possible elbows

Since $norm(p)=norm(q-p)=1$, the elbow lies on both unit circles centered at the base and at $q$. Write $r=norm(q)$.

#plate[
  #image("../art/manifolds-choices.svg", width: 100%, alt: "Unit circles about O and q meet at p+ and p− on the perpendicular bisector of Oq. The full set of reachable tips is a disk of radius two centered on the folded position.")
][The two elbows merge as the tip approaches the outer rim.]

#worked[Recover both links from the tip][
  For $r>0$ set $u=q/r$. In the orthonormal basis $u,J u$ write $p=a u+b J u$. Subtract squared lengths to get
  $ 0=norm(q-p)^2-norm(p)^2=r^2-2q dot p. $
  Thus $a=r/2$ and $a^2+b^2=1$, giving
  $ p=q/2 plus.minus sqrt(1-r^2/4) J u. $
  Each sign gives a smooth plan on $0<r<2$.
]

For $r>2$ there is no real solution. For $r=2$ the formula gives one solution with both links pointing along $u$. If $q=0$ the division by $r$ is invalid. Go back to the equations. Every unit $p$ works with the second link pointing along $-p$. An entire circle of configurations has the same tip position.

== Differentiate the request

The tip map in angles has derivative columns $J e(theta)$ and $J e(psi)$. Their determinant is
$ (-sin theta)cos psi+(sin psi)cos theta=sin(psi-theta). $
It vanishes exactly when the two links are parallel or antiparallel. These are precisely the extended and folded configurations. Both columns are unit vectors, so the rank there is one. Everywhere else the inverse function theorem provides a smooth local solution for the angles.

#plate[
  #image("../art/manifolds-ellipse.svg", width: 98%, alt: "At 90 degrees the velocity image is round. At 30 degrees the vertical radius has shrunk, and at 0 degrees only a horizontal segment remains.")
][The circle of unit angular velocities maps to an ellipse of tip velocities, collapsing to a segment at zero angle. Each drawing uses its own principal axes.]

Even before the rank drops, motion in one direction becomes costly. Let $delta=psi-theta$ and let $(a,b)$ be angular velocities with $a^2+b^2=1$. The tip velocity has squared length
$ norm(a J e(theta)+b J e(psi))^2=1+2a b cos delta. $
The factor $2a b$ ranges from $-1$ to $1$, since $(a plus.minus b)^2>=0$, with equality at appropriate equal-magnitude speeds. Thus the smallest and largest squared speeds are $1-abs(cos delta)$ and $1+abs(cos delta)$.

The perpendicular unit inputs $((1,1))/sqrt(2)$ and $((1,-1))/sqrt(2)$ give the sum and difference of the two columns divided by $sqrt(2)$. Their images have dot product zero because the columns have equal length. They give the two axes, one of which may shrink to zero.

#worked[Why a controller may run out of speed][
  At $delta=pi/3$ the smallest speed for unit input is $sqrt(1/2)$. To obtain unit tip speed along that least responsive output direction requires input length $sqrt(2)$. As $delta$ approaches zero, the least responsive speed approaches zero. The inverse demand for a unit tip velocity in that direction grows without bound.
]

== A complete route

Ask the tip to trace $q(t)=(cos t,sin t)$ for one revolution. The elbow formula gives
$ p(t)=1/2 e(t) plus.minus sqrt(3)/2 J e(t). $
With the plus sign the first direction is $e(t+pi/3)$ and the second $e(t-pi/3)$. Both angles increase at unit rate and their separation stays fixed. The path never touches a critical configuration.

The second sign gives another continuous plan. On a route contained in $0<r<2$, the two choices cannot switch continuously. The quantity $p dot J u$ would have to change sign while its magnitude is strictly positive. This is a global restriction on the controller, even when the inverse problem works locally at every step.

#practice[
+ Find both elbow choices for tip $(1,1)$. For each, give the two absolute link angles modulo $2pi$.
+ For the pose $theta=0$, $psi=pi/2$, find angular velocities that give tip velocity $(2,-1)$. Verify with the derivative columns.
+ Compare the smallest tip speeds for unit input at $delta=pi/2$, $pi/3$ and $pi$. What geometric information is lost in the last case?
+ For a requested circle $q(t)=r e(t)$ with fixed $0<r<2$, derive two angle plans. Check that adding the link vectors recovers the request exactly.
+ Prove there is no continuous choice of elbow for *every* point of the reachable disk, even though every point is individually reachable. Approach the center first on the positive horizontal axis and then on the positive vertical axis.
+ Replace the link lengths by $A>B>0$. Determine the reachable region and the tip distances where rank is lost.
][
+ Here $r=sqrt(2)$, so the midpoint is $(1/2,1/2)$ and the perpendicular term is $(-1/2,1/2)$ up to sign. The elbows are $(0,1)$ and $(1,0)$, with angles $(pi/2,0)$ and $(0,pi/2)$ respectively.
+ The derivative columns are $(0,1)$ and $(-1,0)$. The velocity from controls $(a,b)$ is $(-b,a)$. Thus $a=-1$, $b=-2$, giving $(-(-2),-1)=(2,-1)$.
+ The minimum is $sqrt(1-abs(cos delta))$, giving $1$, $1/sqrt(2)$ and $0$. In the folded pose two equal angular velocities cancel at the tip. Its motion sees only the difference of the rates.
+ Set $alpha=arccos(r/2)$. Take $(theta,psi)=(t+alpha,t-alpha)$ or reverse them. Adding the two directions cancels their transverse components and gives $2 cos(alpha) e(t)=r e(t)$.
+ Along either positive axis the two branch values approach the two perpendicular unit directions. Along the horizontal approach any continuous choice at the center would have to be vertical, since its horizontal component tends to zero. The vertical approach forces a horizontal limit. A single unit vector cannot meet both conditions.
+ The squared distance is $A^2+B^2+2A B cos(psi-theta)$. As the angle difference varies, every distance from $A-B$ to $A+B$ occurs. Rotating both links reaches every direction, so we obtain a closed annulus. The determinant is $A B sin(psi-theta)$, vanishing at the two boundary distances.
]

= Can a sphere always steer forward?

Imagine a rover on a unit sphere. At each position a program supplies a smooth tangent velocity using only that position. The program must never tell the rover to stop. A rotating field stops at the two points on its axis. Projecting a fixed direction onto tangent planes also leaves two zeros. Is there some field that avoids them all?

We will prove that *every smooth tangent field on the two-dimensional sphere vanishes somewhere*. This is the smooth two-dimensional case of the hairy ball theorem. The proof combines our work on fields, maps and oriented area.

== An impossible journey for the entire sphere

Suppose $X(p)$ is a smooth tangent field with no zero. Set #box[$V(p)=(X(p))/norm(X(p))$]. This unit field remains smooth and satisfies
$ p dot V(p)=0, quad norm(p)=norm(V(p))=1. $
For $0<=t<=pi$ define
$ H(p,t)=(cos t)p+(sin t)V(p). $
The squared norm is $cos^2 t+sin^2 t=1$. For each fixed $p$ the path is a semicircle from $p$ to $-p$. Most importantly, every one of these journeys depends smoothly on the starting position.

#plate[
  #image("../art/manifolds-turn.svg", width: 99%, alt: "The vector V starts a semicircle from p to −p. On the sphere each of two arrows at p is reversed at the opposite point.")
][At left, the direction $V(p)$ chooses a semicircle. At right, sending each point to its opposite also negates both transported arrows.]

This smooth family, called a *homotopy*, goes from the identity to the *antipodal map* $p mapsto -p$. We will prove that the two end maps have different signed area totals, while a smooth homotopy must preserve that total.

== Record the area with its sign

Use longitude $u$ and latitude $v$ to describe a sphere point
$ P(u,v)=(cos v cos u,cos v sin u,sin v). $
Let $F(u,v,t)=H(P(u,v),t)$. For each time $t$, use the signed area reading of Lesson 11 and integrate over the whole coordinate rectangle,
$ A(t)=integral_(-pi/2)^(pi/2) integral_0^(2pi)
 F dot (F_u times F_v) dif u dif v. $
We integrate a smooth expression on a closed rectangle. The formula counts with sign even when the moving map folds over itself or temporarily collapses part of the sphere.

#worked[Compare the two end maps][
  At time zero $F=P$ and $P dot (P_u times P_v)=cos v$, so $A(0)=4pi$. At time $pi$ the three vectors in the scalar triple product are $-P,-P_u,-P_v$. Negating all three changes the sign. Thus $A(pi)=-4pi$.
]

== Why the total cannot change

This is the central calculation. Differentiate $F dot F=1$ in each of the three variables. Each of $F_u,F_v,F_t$ is perpendicular to $F$, so they all lie in a single two-dimensional tangent plane. Any scalar triple product of those three derivatives is zero.

Write $D=F dot (F_u times F_v)$. Differentiating with respect to time and dropping the zero triple product gives
$ D_t=F dot (F_(u t) times F_v)+F dot (F_u times F_(v t)). $
The right side can be reorganized as two boundary terms. Put
$ B=F dot (F_t times F_v), quad C=F dot (F_u times F_t). $

#pagebreak(weak: true)
#worked[Check the cancellation][
  Differentiate $B$ in $u$. The term from differentiating the first $F$ is zero by the tangent-plane argument. The other two terms are
  $ B_u=F dot (F_(t u) times F_v)+F dot (F_t times F_(v u)). $
  In the same way,
  $ C_v=F dot (F_(u v) times F_t)+F dot (F_u times F_(t v)). $
  Mixed partials agree. The two terms containing $F_(u v)$ cancel because exchanging cross product inputs reverses sign. The remaining terms give $D_t=B_u+C_v$.
]

#plate[
  #image("../art/manifolds-seams.svg", width: 96%, alt: "Upward arrows at longitudes zero and 2π map to the same northbound meridian. The rectangle’s entire top and bottom edges map to the respective poles.")
][The vertical sides represent the same meridian. The entire top edge names a single pole, as does the bottom edge.]

All functions are smooth on the compact parameter region, so we can differentiate the integral with respect to time. The integral of $B_u$ in longitude gives $B(2pi,v,t)-B(0,v,t)=0$ by periodicity. For $C_v$, integrate first in latitude. At each pole the map is independent of longitude, so $F_u=0$ and hence $C=0$ on both horizontal sides. It follows that $A'(t)=0$.

The total must be constant. But it would have to go from $4pi$ to $-4pi$. The only assumption that supplied this impossible family was a smooth tangent field with no zero. Such a field cannot exist.

#pagebreak(weak: true)
== What the rover can still do

The obstruction applies to a single smooth rule using position alone. Choosing a particular route is easier. At an initial position $p$ pick any unit tangent $v$ and follow $(cos t)p+(sin t)v$. This path has speed one throughout. Choosing that initial direction smoothly and simultaneously for every $p$ was the impossible step.

#worked[A controller with three modes][
  Let $e_1,e_2,e_3$ be the three coordinate unit vectors. In mode $i$ use the rotation field $e_i times p$. At position $p$ choose an index with the smallest $abs(p_i)$. Since the three squared coordinates sum to one, this choice has $p_i^2<=1/3$.

  The squared speed in this mode is $1-p_i^2>=2/3$. The rover always has an available command with substantial speed. The catch is the switch between modes. At $p=(0,0,1)$ the first two modes tie. Mode one gives $(0,-1,0)$ while mode two gives $(1,0,0)$. Approach through points with $x=0$ and $y!=0$ near this pole and the first mode wins. Approach with $y=0$ and $x!=0$ and the second wins. No tie breaker removes this jump.
]

#practice[
+ For a fixed unit vector $a$, find the zeros of $X(p)=a times p$ on the unit sphere. Check tangency.
+ Verify $P dot (P_u times P_v)=cos v$ directly, including the sign. Why is there no difficulty at the poles in the integral?
+ The constant map $p mapsto a$ has what signed area total? Use the proof to decide whether the identity of the sphere can be smoothly deformed to a constant map through sphere-valued maps.
+ A smooth map $f:S^2 arrow.r S^2$ is never antipodal to its input, so $f(p)!=-p$ everywhere. Show it can be smoothly deformed to the identity by normalizing a straight interpolation. Find its signed area total.
+ On the unit sphere $S^3$ in $RR^4$, test the field $X(a,b,c,d)=(-b,a,-d,c)$. What is special about using the two-dimensional tangent plane in our proof?
][
+ A cross product is perpendicular to both inputs, hence tangent at $p$. It vanishes precisely when $p$ is parallel to $a$, giving the two points $a$ and $-a$.
+ The derivatives are $P_u=(-cos v sin u,cos v cos u,0)$ and $P_v=(-sin v cos u,-sin v sin u,cos v)$. Their cross product is $(cos v)P$, so the dot product gives $cos v$. At the poles $P_u=0$ and the integrand is smoothly zero. We never divide by the chart area.
+ Both spatial derivatives of a constant map vanish, so the total is zero. The cancellation calculation applies to any smooth family of sphere maps. It prevents a change from $4pi$ to zero, excluding this deformation.
+ For $0<=s<=1$ set $Y=(1-s)p+s f(p)$. A zero would require opposite unit vectors with equal weights, hence $f(p)=-p$ and $s=1/2$. This is excluded. Dividing by $norm(Y)$ gives a smooth family joining the identity to $f$, so its total is $4pi$.
+ The dot product with $(a,b,c,d)$ is $-a b+b a-c d+d c=0$ and the squared norm is $a^2+b^2+c^2+d^2=1$. This is a smooth nowhere-zero field. On $S^2$ three derivatives necessarily lie in a two-dimensional plane, forcing the scalar triple product to vanish. A tangent space of $S^3$ has room for three independent directions.
]
