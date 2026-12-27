#import "../press.typ": *
#show: course.with("algebraic-topology", 17, 22, [Can you prove that a loop will catch on a missing point, or tell when a hole in a map disappears?])
#start[You can work with sets, functions, vectors, continuity in Euclidean space and systems of linear equations. You know how to read a proof by contradiction.][You will encode paths by words and integers, calculate homology with boundary matrices, and track which holes in a network persist as its connections change.]

= A loop on a floor plan

Three robots make round trips in the shaded regions below. The white parts are forbidden. A technician wants to shorten each trip to a single point by editing the route a little at a time. Every intermediate route must stay closed and in bounds. The route may cross itself, and it need not have constant length.

#plate[
  #image("../art/algebraic-topology-start.svg", width: 99%, alt: "A circles the center of a solid disk. B goes once around a central hole. C is a small loop to the right of that same hole.")
][Each route is the dark inner loop with an arrow. Which routes can be contracted? Try drawing a halfway stage in each case.]

For A aim each point of the trip straight at the center of the disk. For C aim it at the center of the *small loop*. The smaller disk it encloses is entirely available. In B aiming for the center leads straight off the floor. Could a less obvious plan work? An honest answer requires ruling out even a route that bends, doubles back and crosses itself a thousand times.

We will assign an integer to each closed trip in B. The aim is to show that the integer keeps its value during every allowed edit and that a constant route has a different value. This is the organizing method of algebraic topology. Give a geometric object algebraic data, then prove precisely what changes preserve those data.

== What counts as a continuous edit?

A *topological space* $X$ is a set with a collection of subsets called open sets. The empty set and $X$ are open. Arbitrary unions and finite intersections of open sets are open. For our floor plans use the usual relative open sets. Around each point of an open region we can take a sufficiently small disk whose intersection with the floor stays in that region. This works at the edge too.

A map is *continuous* if the inverse image of every open set is open. On subsets of Euclidean space this is ordinary continuity.

Open sets in $X times Y$ are unions of products $U times V$ with $U,V$ open. Open sets in $A subset.eq X$ are intersections of $A$ with open sets in $X$.

Write $I=[0,1]$. A path in $X$ is a continuous map $gamma:I arrow.r X$. A *loop* also satisfies $gamma(0)=gamma(1)$. The input of a path records the progress of the robot. We need a second parameter for the technician’s edits.

#idea[Homotopy][
  Continuous maps $f,g:X arrow.r Y$ are *homotopic*, written $f tilde g$, when a continuous function
  $ H:X times I arrow.r Y $
  satisfies $H(x,0)=f(x)$ and $H(x,1)=g(x)$ for all $x$. The slice at time $t$ is the map $x mapsto H(x,t)$. For a homotopy through loops, each slice must still close.
]

We require continuity in both inputs together. If the technician jumps abruptly from one loop to another, the intermediate frames can each depict a perfectly continuous route while failing the joint condition.

#plate[
  #image("../art/algebraic-topology-diskshrink.svg", width: 98%, alt: "The same three-lobed loop appears first at full size, then at half size, then as one point at the middle of the disk.")
][At time $t$ replace a position $x$ by $(1-t)x$. All positions in a disk centered at zero stay in the disk, including at the final time.]

A space is *contractible* if its identity map is homotopic to a constant map in the space. A set is *convex* if it contains the whole segment between any two of its points. Every nonempty convex set is contractible. Choose $p$ in it. Then $H(x,t)=(1-t)x+t p$ stays on the segment from $x$ to $p$. This single formula contracts every route in the set at once.

== Remove the unimportant distances

Consider the closed annulus $X=lr({x in RR^2 : 1 <= norm(x) <= 3})$. Let $C$ be the circle of radius two. A route in $X$ can slide radially to $C$, and a route already on $C$ can stay still.

#plate[
  #image("../art/algebraic-topology-radial.svg", width: 97%, alt: "An annulus occupies radii one to three. Arrows point outward from radius one and inward from radius three toward the circle at radius two.")
][On each ray, move the radius along the interval from its current value to two. Both inner and outer points have a safe path to the target.]

#worked[Verify the whole motion][
  Put $r=norm(x)$ and $u=x/r$. Every allowed $r$ is positive. Set
  $ H(x,t)=((1-t)r+2t)u. $
  The radius is a weighted average of $r$ and two. It stays between one and three. The formula is continuous since no denominator vanishes. At time zero it gives $x$, and at time one it gives $2u$. For points on $C$ we have $r=2$, so they stay fixed at every time.
]

A *retraction* onto $C$ is a continuous map $X arrow.r C$ fixing every point of $C$. Our final map $p$ does this. The verified motion is a *strong deformation retraction*, a homotopy from the identity to that retraction viewed inside $X$, fixing $C$ throughout.

Let $i:C arrow.r X$ be the inclusion. Then $p compose i$ is the identity on $C$, while $i compose p$ is homotopic to the identity on $X$. More generally, continuous maps in opposite directions whose two composites are homotopic to the respective identities are *homotopy inverses*. The spaces are *homotopy equivalent*.

This gives a way to transfer the technician’s problem. A loop on $C$ that contracts in $X$ would also contract in $C$, by applying $p$ to every frame. Conversely a contraction in $C$ is already one in $X$. So the hard case B has become a question about a single circle.

== What can a retraction forget?

Take two copies of one circle at heights zero and one, with empty space in between. Projection straight down is a retraction onto the lower copy. In coordinates the rule is $p(x,z)=(x,0)$, where $x$ is a position around the circle and $z$ is its height.

#plate[
  #image("../art/algebraic-topology-copies.svg", width: 89%, alt: "Circles labeled 1 and 0 stand apart. A projection p carries both to circle 0, pairing dots at the same angle.")
][The dashed lines mark corresponding points. The space itself consists of just the two circles. A retraction specifies a destination.]

Can we deform the identity to this projection? Follow just one point that starts on the top circle. Its height would have to vary continuously from one to zero. The intermediate value theorem would give a time when its height was $1/2$. Our space has no points there. Thus even with no demand to fix the lower circle along the way, there is no such homotopy.

For a proposed deformation, always identify both its destination and the space in which all intermediate points have to live.

#practice[
+ Give a formula for contracting a loop inside a disk centered at $p=(3,-1)$. Show the endpoints of every frame still agree.
+ For the radial motion above, where is $(0,-3)$ at time $1/4$? Why would the same formula fail on a disk containing zero?
+ Prove that the plane with its origin deleted strongly deformation retracts onto the unit circle. Does the same argument work for the unit sphere in three-space with the origin deleted?
+ Give homotopy inverse maps between the interval $I$ and a single point. Could they also be inverse functions?
+ Suppose $A$ is a retract of a contractible space $X$. Prove that $A$ is contractible, even if the given contraction of $X$ leaves $A$ immediately.
][
+ With path parameter $s$ take $H(s,t)=(1-t)gamma(s)+t p$. The distance to $p$ is scaled by $1-t$, staying within the disk. Substituting $s=0$ and $s=1$ gives equal values because $gamma(0)=gamma(1)$.
+ The new radius is $3 dot 3/4+2 dot 1/4=11/4$, giving $(0,-11/4)$. No direction exists at zero. Approaching on different rays gives different final points.
+ Take $H(x,t)=((1-t)norm(x)+t)x/norm(x)$. The positive radius ends at one. The formula is continuous off zero and fixes unit vectors. The same argument works in three dimensions.
+ Collapse the interval to the point and send the point back to zero. On the point the composite is the identity. On the interval it is constant at zero, homotopic to the identity by $H(s,t)=(1-t)s$. A many-to-one collapse has no inverse function.
+ Let $p:X arrow.r A$ be the retraction and $H$ the contraction of $X$ to $x_0$. For $a$ in $A$ use $p(H(a,t))$. This starts at $p(a)=a$, ends at the same point $p(x_0)$ for every $a$, and stays in $A$ by construction.
]

= A group made of journeys

A train leaving a station goes around a circuit, returns to the station, then goes around a second circuit. What is the mathematical effect of running the same timetable twice as fast? What would count as an inverse trip?

== Keep the ends fixed

A *path homotopy relative to the endpoints* from $alpha$ to $beta$ is a map $H:I times I arrow.r X$ continuous on the whole square. Along its horizontal edges it gives $alpha(s)$ and $beta(s)$. Its left edge has one constant value $p$, its right edge another fixed value $q$. Each intermediate path goes from $p$ to $q$. For loops based at $p$ we take $q=p$.

#plate[
  #image("../art/algebraic-topology-sweep.svg", width: 99%, alt: "The bottom edge of a square maps to path alpha from p to q, the top to beta. Each horizontal slice maps to a path with those endpoints.")
][A horizontal line in the square traces one path. Time $t$ moves the line upward. Its endpoints remain at the same two places in $X$.]

Write $[alpha]$ for all paths equivalent to $alpha$ by such homotopies. This is an equivalence relation. A stationary movie gives reflexivity, running a movie backward gives symmetry, and playing two in sequence gives transitivity. For the last step, put the two movies in $0 <= t <= 1/2$ and $1/2 <= t <= 1$, running each at double speed. They agree on the shared frame. We use the *pasting lemma*, which says that continuous formulas on a finite closed cover that agree on overlaps give a continuous whole.

For paths with $alpha(1)=beta(0)$ define their *concatenation*
$ (alpha star beta)(s) = cases(alpha(2s) & "for" 0 <= s <= 1/2, beta(2s-1) & "for" 1/2 <= s <= 1). $
The overlap works because the endpoint of the first is the start of the next. The symbol $star$ will always mean travel left path first.

Concatenation gives a product of classes $[alpha][beta]=[alpha star beta]$. If we replace either path by an equivalent one, run its movie inside its own half of the clock. The common endpoint stays fixed, so the new product represents the same class. This is what *well-defined* means here.

== The timetable is flexible

For a continuous $u:I arrow.r I$ with $u(0)=0$, $u(1)=1$, the paths $alpha compose u$ and $alpha$ are equivalent. Use
$ H(s,t)=alpha((1-t)u(s)+t s). $
The input stays in $I$ and the endpoints are fixed. The clock may speed up, pause and even move backward.

#plate[
  #image("../art/algebraic-topology-clock.svg", width: 96%, alt: "In the first schedule alpha, beta and gamma use a quarter, a quarter and a half of the time. In the second they use a half, a quarter and a quarter.")
][Each parenthesis gets half of the full clock. Both schedules can be changed to one with three equal sections.]

For three based loops $alpha,beta,gamma$, the two parenthesizations of their product give the two schedules above. Both are reparametrizations of the journey in equal thirds. The timetable lemma proves *associativity* of the product on classes.

Let $e_p$ be the constant loop at $p$. Inserting it at the start or end just inserts a pause. Its class is therefore an identity. Reverse a path by $overline(alpha)(s)=alpha(1-s)$. Does reversal really undo it?

#worked[Shorten an out-and-back trip][
  The path $alpha star overline(alpha)$ is $alpha(u(s))$ with $u(s)=1-abs(2s-1)$. This clock begins and ends at zero. Its peak is one. Shrink that peak by replacing $u(s)$ with $(1-t)u(s)$. Both ends stay at zero. At time one we have a constant path. Replacing $alpha$ by its reverse proves cancellation in the other order.
]

#plate[
  #image("../art/algebraic-topology-backtrack.svg", width: 96%, alt: "A triangular clock rises from zero at progress zero to one at halfway, then drops to zero. Lower peaks make both legs of a return trip shorter.")
][On the left are the shrinking clocks. On the right the outward and return legs use less and less of the same path.]

A *group* is a set with an associative product, an identity and an inverse for each element. We have proved exactly these facts about based loop classes.

#idea[The fundamental group][
  Write $pi_(1)(X,p)$ for the group of loops based at $p$ up to homotopy fixing the basepoint. It is *trivial* if it consists of just the identity. A path-connected space with trivial fundamental group is called *simply connected*. Path-connected means any two points can be joined by a path.
]

In a convex set any loop based at $p$ contracts to $p$ by the straight-segment formula from Lesson 1. Since the endpoints already equal $p$, this fixes both. Thus every nonempty convex set is simply connected.

== Moving the station

Let $eta$ be a path from $p$ to $q$. A loop $alpha$ at $p$ can be used by a traveler starting at $q$. Take the reverse of $eta$, run $alpha$, then take $eta$ home.

#plate[
  #image("../art/algebraic-topology-base.svg", width: 92%, alt: "Loop alpha starts and ends at p. Path eta connects p to q. The new base point is q.")
][The connector appears twice, once in each direction. The resulting loop is based at $q$.]

The operation $[alpha] mapsto [overline(eta) star alpha star eta]$ preserves products. Between two transported loops the middle $eta star overline(eta)$ can be contracted. Transport along the reverse connector is its inverse. This is an *isomorphism*, a reversible map that respects the group product. Thus any two stations in a path-connected space give isomorphic groups. The actual correspondence can depend on the route between them.

== Maps act on journeys

A continuous map $f:X arrow.r Y$ sends $p$ to a chosen point $q=f(p)$. It sends each loop to a loop and each homotopy to a homotopy by composition. The resulting *induced map*
$ f_* : pi_(1)(X,p) arrow.r pi_(1)(Y,q), quad
  [alpha] mapsto [f compose alpha] $
is a *homomorphism*, a map preserving products. Indeed applying $f$ after joining the paths agrees with joining their images. For another map $g:Y arrow.r Z$, applying $f$ and then $g$ to a loop shows that
$ (g compose f)_* = g_* compose f_*. $

If $f$ and $g$ from $X$ to $Y$ are homotopic by $H$ and $H(p,t)$ stays fixed, applying $H$ along a based loop gives a based homotopy of its images. Hence $f_*=g_*$. In particular a strong deformation retraction gives inverse group maps for basepoints on the retract. In Lesson 1 we reduced the annulus to a circle. We can now do that reduction for every element of a whole group at once.

#practice[
+ Give the clock $u$ such that $e_p star alpha=alpha compose u$. Show the timetable lemma applies.
+ If $alpha$ goes from $p$ to $q$ and $beta$ returns from $q$ to $p$, where are $alpha star beta$ and $beta star alpha$ based? Show how a station change relates their classes.
+ Prove that if $p:X arrow.r A$ is a retraction and $i$ the inclusion, then $i_*$ is injective and $p_*$ is surjective for a basepoint in $A$.
+ A homotopy $H$ from $f$ to $g$ moves the basepoint along $eta(t)=H(p,t)$. Show that $g_*$ equals $f_*$ followed by transport along $eta$. At time $t$, build a loop based at $eta(1)$ using the remaining part of the connector.
+ Use the previous result to prove that homotopy equivalent spaces have isomorphic fundamental groups at corresponding points. For homotopy inverses $f,g$, first explain why $g_* f_*$ is invertible, allowing different basepoints.
][
+ Stay at zero through $s=1/2$, then use $2s-1$. The formulas agree at the join. This continuous clock starts at zero and ends at one, as required.
+ The first is based at $p$, the second at $q$. Transport the first along $alpha$. The resulting path is $overline(alpha) star alpha star beta star alpha$. The initial backtrack contracts, leaving $beta star alpha$ up to changing the timetable.
+ Since $p_* i_*$ is the identity, equal images under $i_*$ give equal inputs after applying $p_*$. Also, each $a$ occurs as $p_* (i_* (a))$.
+ Put $eta_(t)(s)=eta(t+(1-t)s)$ for the remaining route. At time $t$ use $overline(eta_t)$, then $s mapsto H(alpha(s),t)$, then $eta_t$, each in one third of the clock. The formulas agree at joins and vary continuously. At zero this transports the image under $f$. At one it is the image under $g$ with two pauses.
+ The homotopy from the identity to $g compose f$ makes $g_* f_*$ a station change, hence bijective. Thus $g_*$ at $f(p)$ is onto. Starting there, the analogous homotopy for $f compose g$ makes this $g_*$ injective too. Since $g_*$ and $g_* f_*$ are bijective, so is $f_*$.
]

= Unroll the circle

A car’s direction indicator points east at the beginning and again at the end. Did the car turn through one revolution, two or none? A movie reveals more than the two photographs. We can follow the dial and let our angle reading run past one full turn.

Write $S^1$ for the unit circle in $RR^2$ and measure in turns, with counterclockwise positive. The map
$ p:RR arrow.r S^1, quad p(u)=(cos(2 pi u),sin(2 pi u)) $
wraps the line around the circle. We have $p(u)=p(v)$ exactly when $u-v$ is an integer.

#plate[
  #image("../art/algebraic-topology-unroll.svg", width: 94%, alt: "Points u, u plus one and u plus two lie one turn apart on a helix and share a single image on the circle. The dial reads counterclockwise from the right.")
][Draw the real line as a helix above the circle. Projecting vertically forgets the whole turns. The dial on the right shows fractions of a turn.]

For a path $gamma:I arrow.r S^1$, a *lift* is a continuous real-valued path $u$ with $p(u(s))=gamma(s)$. It is tempting just to choose an angle between zero and one at each instant. That choice jumps from almost one to zero each time the dial passes east going counterclockwise.

== Take small steps

For unit vectors $a,b$ with $b != -a$, let $Delta(a,b)$ be the signed turn from $a$ to $b$ in $(-1/2,1/2)$. On the circle with the opposite point excluded there is just one such short turn. It depends continuously on both points. Here is a way to check that fact.

If the turn is $theta$ radians, $cos theta=a dot b$ and $sin theta=a_1 b_2-a_2 b_1$. Using $tan(theta/2)=(sin theta)/(1+cos theta)$ gives
$ Delta(a,b) = 1/pi arctan((a_1 b_2-a_2 b_1)/(1+a dot b)). $
The denominator is positive and the arctangent takes values between $-pi/2$ and $pi/2$. The factor $1/pi$ converts its answer, the half-angle, into full turns for $theta$.

#plate[
  #image("../art/algebraic-topology-delta.svg", width: 97%, alt: "The short counterclockwise turn goes from a to b without reaching the antipode of a. A vertical strip in the parameter square uses identical endpoints in s for every t.")
][On the left the signed turn is $1/4$. On the right the same narrow time steps can be used on every horizontal path in a homotopy.]

A continuous map from $I$ or $I times I$ into Euclidean space is *uniformly continuous*. For each output tolerance we can choose a single input distance $delta>0$ that works everywhere. Use tolerance one. Inputs closer than $delta$ then give outputs less than one unit apart, so never opposite.

For a quick proof, suppose the distance one could never be guaranteed. Find pairs of inputs at distances below $1/n$ whose outputs stay at least one apart. The first inputs have a converging subsequence by compactness. To see this, repeatedly halve each coordinate interval and keep a closed piece with infinitely many terms. Pick terms of increasing index from successive pieces. They converge to the common point. The corresponding second inputs have the same limit. Continuity makes the output distance tend to zero, a contradiction.

#worked[Existence and uniqueness of the lift][
  Choose a starting reading $u(0)$ with $p(u(0))=gamma(0)$. Divide $I$ at points $s_0=0,s_1,dots,s_N=1$ with gaps shorter than $delta$. On each successive piece define
  $ u(s)=u(s_i)+Delta(gamma(s_i),gamma(s)). $
  This is continuous, starts at the reading already reached, and lands over $gamma(s)$ because we have added exactly its change in angle. Pasting the pieces gives a lift.

  Two lifts differ by an integer at every point. Their difference is continuous on an interval, hence constant by the intermediate value theorem. If their starts agree the difference is zero.
]

== The integer at the end

For a loop, $u(1)-u(0)$ is an integer since the ends have the same image. This is the *winding number* around the center. A different initial reading adds a constant integer throughout, so the difference is independent of our choice.

#plate[
  #image("../art/algebraic-topology-winding.svg", width: 97%, alt: "The running number of turns is zero at the start, one and a quarter at one third, one half at two thirds, and two at the finish. Lines join these readings.")
][Read the vertical coordinate as a running turn count. The path goes forward, backward, then forward, finishing two full turns above the starting value.]

Why does the integer survive a homotopy $H(s,t)$ through loops? Lift the path of starting points $t mapsto H(0,t)$ to get a continuous reading $u(0,t)$. Uniform continuity on the square lets us use a single subdivision in $s$ on every row. Apply the same short-turn formula across each strip, with $H(s,t)$ in place of $gamma(s)$. The result is continuous jointly in $s,t$ by pasting. Now
$ t mapsto u(1,t)-u(0,t) $
is a continuous integer-valued function. It is constant. The station may even move during this argument.

In floor plan B of Lesson 1, send each allowed point $x$ to $x/norm(x)$. A contraction of the route would project to a homotopy on the unit circle from a once-around loop to a constant one. Their winding numbers are one and zero. The forbidden region really does obstruct contraction.

Notice the strength of the argument. No assumption was made about the length or speed of an intermediate trip, or how many times it crossed itself. The only requirements were staying on the allowed floor and varying continuously through closed routes.

== Winding gives the entire group

Base the circle at $e=(1,0)$ and start all lifts at zero. If the first loop ends upstairs at integer $m$ and the second at $n$, lift the concatenation by joining the first lift to the second shifted up by $m$. The result ends at $m+n$. Winding is a homomorphism to the group of integers under addition.

Every integer $k$ occurs, using $s mapsto p(k s)$. If loops have equal winding, their lifts $u,v$ have the same two endpoints. Interpolate in the line and project back down,
$ H(s,t)=p((1-t)u(s)+t v(s)). $
Both endpoint readings stay fixed, giving a based homotopy. We have proved the isomorphism
$ pi_(1)(S^1,e) ≅ ZZ. $

#practice[
+ A dial starts at $p(1/4)$. Its successive signed turns are $3/4,-2,5/4$. Does it close? If so, does the loop contract?
+ Find all lifts of $s mapsto p(3s+s(1-s))$. Which has starting value $-2$, and what is its endpoint?
+ A loop in $S^1$ entirely misses the point $(-1,0)$. Prove it has winding zero. Must every zero-winding loop miss some point?
+ For a loop $gamma$ define $d_(k)(p(u))=p(k u)$ with integer $k$. Prove the map is well defined and determine the winding of $d_k compose gamma$.
+ Can there be a continuous choice of a real angle on the entire circle, a map $a:S^1 arrow.r RR$ satisfying $p compose a="id"$? Use a once-around loop.
][
+ The total is $3/4-2+5/4=0$. The lift returns to its initial value, so the loop closes. Interpolate its lift to the constant $1/4$ and project to get a contraction with fixed endpoints.
+ One lift is $3s+s(1-s)$. Add any constant integer to get another, and the uniqueness argument shows these exhaust the choices. Subtract two to start at $-2$, giving endpoint $3-2=1$.
+ Use the continuous reading $Delta(e,gamma(s))$. It is a lift and its endpoints agree since $gamma$ is a loop. In the other direction, go once around the whole circle and then retrace it. This visits every point but has total turn zero.
+ Replacing $u$ by $u+j$ for an integer $j$ changes $k u$ by the integer $k j$, so the value agrees. Local continuous angles give continuity of $d_k$. For a lift $v$ of $gamma$, $k v$ lifts the new loop. The endpoint difference is $k$ times the old winding.
+ The composite $s mapsto a(p(s))$ would be a lift of a once-around loop. Its endpoints agree because $p(0)=p(1)$. That forces winding zero while the lift $s mapsto s$ gives winding one. Hence such a global angle does not exist.
]

= A point that has to stay put

Lay a flexible circular sheet on a flat disk of exactly the same size. Rotate, fold or shrink the sheet, giving each original point a new position in the disk that depends continuously on the old position. Must some point end up exactly where it started?

A calculation about one-dimensional loops will force an answer about the whole two-dimensional disk.

== How maps of a dial compose

For a continuous map $f:S^1 arrow.r S^1$, the *degree* $deg f$ is the winding of $s mapsto f(p(s))$ on $0 <= s <= 1$. It measures the net turns made at the output while the input goes around once. For an integer $m$ the map $d_(m)(p(u))=p(m u)$ has degree $m$.

Take a lift $F$ of the path $f(p(s))$ through one turn. Its endpoint difference is $m=deg f$. Extend it to the whole line by setting
$ F(s+j)=F(s)+j m, quad 0 <= s <= 1, quad j in ZZ. $
The endpoints fit since $F(1)=F(0)+m$. This gives a continuous real map satisfying $p(F(u))=f(p(u))$ for every real $u$.

If $g$ is another circle map of degree $n$ with extended lift $G$, the composite $F compose G$ lifts $(f compose g) compose p$. Its increment through one turn is
$ F(G(0)+n)-F(G(0))=n m. $
Thus $deg(f compose g)=(deg f)(deg g)$. A homotopy of circle maps preserves degree, by applying the loop calculation from Lesson 3.

#plate[
  #image("../art/algebraic-topology-root.svg", width: 93%, alt: "The opposite input points x and negative x on a circle share a single image y under angle doubling.")
][Doubling sends each antipodal pair to one output. The trouble comes when we try to choose one member of every pair continuously.]

#worked[A dial with no continuous half-angle][
  Suppose $h$ continuously chooses a half-angle, so $d_2 compose h$ is the identity. Take degrees to get $2 deg h=1$. This has no integer solution. Every individual dial reading has two possible halves, yet there is no continuous rule on the whole dial selecting one.
]

== The rim cannot be a retract

Let $D^2=lr({x in RR^2 : norm(x)<=1})$. Its rim is $S^1$. Imagine a map $r:D^2 arrow.r S^1$ that keeps every point of the rim fixed. Composing it with the shrinking circles in the disk gives
$ H(s,t)=r((1-t)p(s)). $
If $r$ were continuous this would be a homotopy through loops. At $t=0$ the loop has winding one. At $t=1$ it is constant at $r(0)$ and has winding zero. This contradiction proves the *no-retraction theorem* for the disk.

One might try $x mapsto x/norm(x)$ and choose any value at the center. The images of points approaching along two different radii have different limits. We have now ruled out every other formula too.

== Turn motion into a ray

A *fixed point* of $f$ is a point $x$ with $f(x)=x$. Suppose a continuous map $f:D^2 arrow.r D^2$ has none. For each $x$, put $y=f(x)$, start a ray at $y$ and follow it through $x$ until it exits the disk. Call the exit point $r(x)$.

#plate[
  #image("../art/algebraic-topology-ray.svg", width: 98%, alt: "Inside a disk a ray from y passes through the interior point x and hits r of x on the boundary. In a second disk x itself is the boundary hit.")
][If $x$ lies on the rim, the ray exits precisely there. A fixed point would spoil the recipe because two identical points specify no direction.]

The picture suggests a retraction. The critical step is continuity even when $x$ is very close to $y$ or one of them is on the rim. We can check it with algebra.

Put $v=x-y$, which is nonzero under our assumption. Points of the ray have the form $y+lambda v$ for $lambda>=0$. At $lambda=1$ we reach $x$. The boundary equation $norm(y+lambda v)^2=1$ expands to
$ norm(v)^2 lambda^2 + 2(y dot v)lambda + norm(y)^2 -1 = 0. $
The quadratic on the left is nonpositive at zero and at one, and tends to positive infinity. Its larger root is at least one. It gives the exit parameter
$ lambda = ( -y dot v + sqrt((y dot v)^2+norm(v)^2(1-norm(y)^2)) )/norm(v)^2. $
The radicand is nonnegative because $norm(y)<=1$, and the denominator is positive. Therefore $r(x)=y+lambda v$ varies continuously with $x$.

If $x$ lies on the rim, one is a root. The product of the roots is $(norm(y)^2-1)/norm(v)^2 <=0$, so one must be the larger root. This proves $r(x)=x$ on the rim. We have constructed the retraction we proved impossible.

#idea[Brouwer’s fixed point theorem for a disk][
  Every continuous map from the closed disk to itself has a fixed point. The contradiction arose from assuming there were none. The argument gives existence even when no convenient formula for the map is available.
]

#plate[
  #image("../art/algebraic-topology-rotation.svg", width: 89%, alt: "A small disk tangent to the right edge of the unit disk contains a fixed point above and to the right of the origin. Four arrows point from the large circle onto the smaller one.")
][Rotate a quarter turn, shrink by a factor of two and shift right by half a unit. Follow the arrows at the four compass points.]

#worked[Locate the point in this example][
  The pictured map sends $(x,y)$ to $((1-y)/2,x/2)$. Its output norm is at most $1/2+1/2=1$ by the triangle inequality. At a fixed point $2x=1-y$ and $2y=x$. Substituting gives $5y=1$. Thus $(2/5,1/5)$ is fixed. The two equations also show uniqueness here.
]

== Fixed points on the rim alone

On the circle, a small rotation moves every point. Degree tells us how special that possibility is. Let $f$ be a circle map of degree $m$ and $F$ its extended lift. Look at the real-valued displacement
$ D(u)=F(u)-u. $
The point $p(u)$ is fixed exactly when $D(u)$ is an integer. Since $D(1)-D(0)=m-1$, if $m!=1$ the two endpoint values are at least one apart. By the intermediate value theorem the displacement hits an integer. Thus every circle map of degree other than one has a fixed point.

For degree one, compare the identity to a rotation by a quarter turn. The displacement is constantly zero in the first case and constantly $1/4$ in the second. Degree alone cannot decide this last case.

#practice[
+ Determine the degrees of a rotation, reflection across the horizontal axis and the antipodal map $x mapsto -x$ on the circle.
+ Can a degree-six map factor as $d_4 compose g$ for a continuous circle map $g$? Give an example of a degree-six map that factors through $d_3$.
+ Show that a circle map extending to a continuous map $D^2 arrow.r S^1$ has degree zero. Prove the converse by using a periodic real lift and polar radius.
+ Give a continuous map of the circle to itself with no fixed point. Give a continuous map of the disk to itself with infinitely many fixed points.
+ Where does the ray construction send $x=(1/2,0)$ if $f(x)=(0,1/2)$? Find the exact exit point. Why does computing this at one point create no contradiction?
+ Strengthen the displacement argument to show that at least $abs(m-1)$ different circle points are fixed if $m!=1$. Avoid counting the same point at both ends.
][
+ A rotation has a lift $u mapsto u+c$, so its degree is one. Reflection has lift $u mapsto -u$, of degree $-1$. The antipodal map is rotation by half a turn, hence has degree one despite the minus sign in its vector formula.
+ A degree of the form $4 deg g$ is divisible by four, excluding six. Doubling followed by tripling gives $d_3 compose d_2=d_6$, with degree six.
+ Shrink the input circle to the center and apply the extension. Its restriction contracts, so it has winding zero. Conversely a degree-zero map has a periodic lift $F$ on the line. Put $G(r p(u))=p(r F(u))$. Periodicity makes this well defined, with the given map at radius one. A local angle gives continuity at positive radii. The lift is bounded on one period, so $r F(u)$ tends uniformly to zero as $r$ tends to zero. Defining $G(0)=p(0)$ gives continuity there.
+ The antipodal circle map has no fixed point because $x=-x$ would force $x=0$. The disk’s identity map fixes every point.
+ Here $v=(1/2,-1/2)$, so the ray is $(lambda/2,(1-lambda)/2)$. On the rim $lambda^2+(1-lambda)^2=4$, giving the larger root $(1+sqrt(7))/2$. The exit is $((1+sqrt(7))/4,(1-sqrt(7))/4)$. The local construction works wherever $f(x) != x$. A retraction would require it on the entire disk.
+ From $D(0)$ inclusive to $D(1)$ exclusive lie exactly $abs(m-1)$ integers. By continuity $D$ takes each value at some $u in [0,1)$. Distinct integers require distinct $u$, and $p$ is injective there.
]

= Watch where the lift ends

A journey on the circle lifts to a journey on a line. Its destination upstairs remembers a whole number. What if the upstairs space has only two points over each station? Or an entire grid?

== Many copies of a small neighborhood

A *homeomorphism* is a continuous bijection with continuous inverse. A *covering map* is a continuous surjection $q:E arrow.r X$ with the following local property. Each point of $X$ has an open neighborhood $U$ whose preimage is a disjoint union of open sets in $E$. On each of these *sheets*, $q$ is a homeomorphism onto $U$. Such a $U$ is *evenly covered*.

#plate[
  #image("../art/algebraic-topology-sheets.svg", width: 98%, alt: "Two small arcs labeled U zero and U one are opposite each other on the source circle. Under q both cover the same target arc U.")
][Doubling angles on a circle. Each marked arc upstairs maps one-to-one onto the same short arc $U$ downstairs.]

The *fiber* over $b$ is $q^(-1)(lr({b}))$. Every sheet over $U$ contains exactly one point of the fiber over each $b$ in $U$. Thus a path with image in $U$ lifts uniquely once we choose its starting point upstairs. Use the inverse on that sheet for the entire path. Continuity keeps the lift there because an interval is connected and the sheets are disjoint open sets.

An arbitrary path may run through many such neighborhoods. We need a way to cut the parameter interval into finitely many small pieces. A similar cut should work for a whole square of homotopy parameters.

#worked[A small-mesh lemma][
  Pull the neighborhoods back to cover the interval or square by open sets. Some $epsilon>0$ makes every set of diameter below $epsilon$ fit in one member. Diameter is the supremum of distances in the set.

  Otherwise, for each $n$ choose a set of diameter less than $1/n$ that fits in no single member. Pick one point from each such set. A subsequence converges to a limit by compactness. An open member containing the limit contains a small relative ball about it. Eventually the selected points lie within half the radius, and the corresponding sets have diameter less than half the radius. They fit in that member, a contradiction.
]

This result is called the *Lebesgue number lemma*. For a path use intervals shorter than $epsilon$. On the first lift use the chosen starting point. Its last point selects the next sheet, and so on. Pasting gives the unique full lift.

== Lifting a movie

Suppose a homotopy $H:I times I arrow.r X$ already has a specified lift along the bottom edge. Choose a grid with each cell’s diagonal below the bound in the lemma. Every cell maps into some evenly covered neighborhood.

#plate[
  #image("../art/algebraic-topology-lift.svg", width: 96%, alt: "A rectangle is divided into six columns and three rows, numbered across from the lower left. For cell nine, cell three lies below and cell eight lies to the left.")
][Fill across each row before moving upward. At cell 9 the lower and left edges already have lifts. Together they lie in one sheet.]

For each cell take the sheet containing its known lower edge. Any already lifted left edge lies on that same sheet since it meets the lower edge and is connected. Apply the inverse on this sheet to lift the entire cell. The local formulas agree wherever they meet. Hence we get a continuous lift of the whole square. The same rule forces uniqueness.

If $H$ is a based homotopy, its left and right edges are constant. The lifts of these edges are constant by path-lift uniqueness. Therefore equivalent based loops starting at the same point upstairs have the same lifted endpoint.

#idea[When the endpoint is enough][
  Suppose $E$ is simply connected. Choose $e$ over $b$. The based loop classes in $X$ correspond one-to-one to the points of the fiber over $b$. Send each class to the last point of its lift starting at $e$.
]

Every point of the fiber can be reached from $e$ by a path in $E$. Project to get a loop. Conversely, two paths upstairs with the same ends are homotopic fixing those ends. Join the first to the reverse of the second, contract this loop by simple connectedness, then append the second path and cancel the backtrack. Project that homotopy. This proves the claimed correspondence. To recover a group law on the fiber we must also follow what happens when loops are joined.

== Two turns on a torus

A torus is a product of two circles $S^1 times S^1$. For instance, two independent rotating knobs have a torus of possible settings. The map
$ q(u,v)=(p(u),p(v)) $
covers it by the plane. Use products of short arcs as neighborhoods, whose preimages are disjoint translates of an open rectangle.

#plate[
  #image("../art/algebraic-topology-torus.svg", width: 96%, alt: "A line from the origin to two comma one crosses the first vertical seam halfway up. In one square this becomes two rising segments meeting through paired edge points a.")
][The lift goes from $(0,0)$ to $(2,1)$. In a single square we match opposite sides in the indicated directions. Leaving at $a$ on the right means reappearing at $a$ on the left.]

The plane is convex and simply connected. Over $(p(0),p(0))$ the fiber is the integer grid $ZZ^2$. The next loop of a concatenation lifts by translating its lift by the previous integer pair. Therefore the group operation is addition of pairs, and
$ pi_(1)(S^1 times S^1,(p(0),p(0))) ≅ ZZ^2. $
Turning the first knob once and then the second gives the same class as doing them in the other order.

== A loop that becomes trivial on doubling

The *real projective plane* $RR P^2$ consists of lines through zero in three-space. A line meets the unit sphere $S^2$ at two antipodal points $x,-x$. The map $q$ forgetting which point we used is a two-sheeted cover.

For precision give the target the *quotient topology*. A set of lines is open exactly when its preimage on the sphere is open. Take a small open cap $U$ disjoint from $-U$. Its image has preimage $U union (-U)$. The restriction to either cap is a homeomorphism since open subsets of a cap also have open images by the same test.

#plate[
  #image("../art/algebraic-topology-antipodes.svg", width: 95%, alt: "A semicircle from x to its opposite on a sphere maps to the lower half of a disk boundary. Both endpoints carry the same label a.")
][Keep one closed hemisphere and identify opposite points of its equator. The red semicircle from $x$ to $-x$ projects to a loop based at the line $a$.]

We need a proof that the sphere is simply connected. It is path-connected by circular arcs. It would be convenient to argue that every loop misses some point. A continuous path can be very complicated, so we first change it within its homotopy class.

Use uniform continuity to partition the parameter interval so that on each piece every point of the loop lies within Euclidean distance one of the first point $a$ of that piece. The whole piece is in the open hemisphere $a dot x>0$. Replace it by the short great-circle arc joining its ends, obtained by linearly interpolating between endpoints and normalizing to unit length. This stays in that hemisphere. Interpolating between the original path and the replacement and normalizing again gives a fixed-end homotopy. The dot product with $a$ stays positive before normalization, so we never divide by zero.

Finitely many great-circle arcs miss a point. For each segment choose a supporting great circle, even for a constant segment. A different great circle meets each of them in just two points, leaving plenty of points unused. Use coordinates with one such point at the north pole.

#pagebreak(weak: true)

The sphere minus that pole is homeomorphic to the plane by stereographic projection. The map and its inverse are
$ (x,y,z) mapsto 1/(1-z) (x,y), $
$ (u,v) mapsto 1/(1+r^2)(2u,2v,r^2-1), quad r^2=u^2+v^2. $
Indeed, the squared norm of the triple in parentheses is $4r^2+(r^2-1)^2=(1+r^2)^2$. Dividing by $1+r^2$ lands on the sphere. Substitution in either direction recovers the inputs. In the plane contract the image of our trip to its starting point. Project back to finish the proof.

The fiber therefore counts exactly two loop classes in $RR P^2$. The semicircle gives the nonidentity class. Repeating the trip lifts from $x$ to $-x$ and then back to $x$. The group is $ZZ \/ 2 ZZ$, the two residues with addition modulo two.

#practice[
+ For the circle map $q(p(u))=p(3u)$, lift a once-around positive loop starting at $p(0)$. Where do its first three repetitions end upstairs?
+ For this three-sheeted cover, give two inequivalent loops lifting from the same point to the same point. Which hypothesis of the endpoint test is missing?
+ A torus loop lifts from $(0,0)$ to $(3,-2)$. Concatenate it with the reverse of a loop of class $(1,4)$. Find the new class. How many turns does the difference between the two dial readings make?
+ Let $f:S^1 times S^1 arrow.r S^1$ send $(p(u),p(v))$ to $p(2u+3v)$. Check it is well defined. Find the image of every loop class and all classes sent to zero.
+ Prove that the projection of a closed path on $S^2$ to $RR P^2$ is contractible as a based loop. Give a loop downstairs whose lift fails to close.
][
+ Lift by $s mapsto p(s/3)$ for the first round and continue with the same running angle for the next two. The successive ends are $p(1/3),p(2/3),p(1)=p(0)$.
+ The loop $s mapsto p(3s)$ lifts to $s mapsto p(s)$, closing upstairs. The constant loop at $p(0)$ also closes upstairs. Downstairs their winding numbers are three and zero. The space upstairs is itself a circle and fails the simple connectedness hypothesis.
+ Reversing negates the endpoint vector. The sum is $(3,-2)-(1,4)=(2,-6)$. Subtracting the second angle from the first gives a total of $2-(-6)=8$ turns.
+ Integer changes in $u,v$ change $2u+3v$ by integers, so the output agrees. Local angle coordinates also give continuity. Lift a loop and apply this linear expression to get an output lift. Thus $(a,b)$ goes to $2a+3b$. To vanish we need $2a=-3b$, so $b$ is even and the solutions are $(3k,-2k)$ for integer $k$.
+ Contract the closed path on the simply connected sphere with both ends fixed, then compose every frame with the projection. Conversely a semicircle joining antipodes projects to a loop but its lift has two distinct ends, so that loop represents the nonzero class.
]

= Why the order of trips matters

Two sightseeing routes begin at the same stop. You take the northern tour, then the southern. A friend takes them in the opposite order. Both of you used each road the same number of times. Can your journey be continuously changed to your friend’s, keeping the start fixed and staying on the roads?

Model the network by a *graph*. Its vertices are points and its edges are copies of the unit interval glued at their ends. A crossing of roads counts as a vertex only if they actually meet. An edge may have the same vertex at both ends.

#plate[
  #image("../art/algebraic-topology-rose.svg", width: 98%, alt: "Loops a and b meet at one point. In a small cross about that point the two arms of a point rightward and the two of b point upward.")
][Two circles sharing one vertex form a bouquet. Small initial and final pieces of the two loops make a neighborhood with four arms.]

Let $a,b$ mean one trip around each of the pictured circles following its arrow. Use $A,B$ for the reverse trips. A *word* is a finite string of these letters, read left to right. The empty word $e$ means stay put.

An adjacent $a A$, $A a$, $b B$ or $B b$ may be deleted. Each is a backtrack. A word containing no such pair is *reduced*. To settle the original question we must prove that different reduced words really are different classes. An arbitrary homotopy might leave the world of finite lists of whole edge trips.

== A covering made of words

Create a vertex upstairs for every reduced word. From a nonempty word delete its last letter to find its unique parent. Join each word to its parent by an edge. Moving away from the root $e$ spells the word. Each edge is labeled by its last step. Give an $a$ edge the forward arrow and an $A$ edge the backward arrow, and likewise for $b,B$.

#plate[
  #image("../art/algebraic-topology-tree.svg", width: 95%, alt: "The empty word e has neighbors A on the left, a on the right, b above and B below. Each neighbor leads to three two-letter words with no adjacent inverse pair.")
][The first two levels around $e$. Horizontal edges at the root correspond to $a,A$, vertical ones to $b,B$. Every outer vertex continues in three new directions.]

Every parent chain leads to $e$, so the graph is connected. In a simple cycle a vertex of greatest word length would have two distinct edges to shorter words. It has just one parent. A connected graph with no cycle is a *tree*.

Project each vertex to the common station and each edge to the loop indicated by its letter and direction. This is a covering map. Away from a vertex take a short open interval. At each vertex upstairs the four arms match the four downstairs, one for each possible next letter. The inverse of the last letter goes back along the parent edge.

A finite tree contracts to any chosen root. Shrink an outermost edge to its parent, keep the rest still and repeat. In our infinite tree the distance along edges to $e$ is continuous, hence bounded on a loop. A bounded ball meets only finitely many edges since each vertex has finite degree. The loop fits in a finite tree. Make its basepoint a vertex if needed and contract to it. Thus the tree is simply connected.

#worked[Reading a lifted trip][
  Trace $a b B a A b$ starting at $e$. The successive vertices are
  $ e, quad a, quad a b, quad a, quad a a, quad a, quad a b. $
  The endpoint $a b$ differs from $b a$, so the trips are inequivalent.
]

#pagebreak(weak: true)

In fact the lift of every based loop ends at a vertex, even if the journey crosses infinitely many tiny edge pieces. Following the unique simple route from the root to that vertex gives a reduced word representing the class. Two reduced words coincide exactly when their vertices do. This also proves that deleting inverse pairs in different orders gives the same final reduced word.

The group is called the *free group* on $a,b$. Multiply by joining words and canceling adjacent inverse pairs. To invert a word reverse its order and invert each letter. The example shows the group is *nonabelian*, meaning two elements need not commute. The same tree construction works for a bouquet of any finite number of circles.

== A network with many stations

Choose a *spanning tree* in a connected finite graph. Start at one vertex and repeatedly use an edge to reach a new vertex. Connectedness lets this continue until every vertex has been visited. We never create a cycle. With $V$ vertices, the tree uses $V-1$ edges.

#plate[
  #image("../art/algebraic-topology-collapse.svg", width: 96%, alt: "Square P Q R S has tree edges P Q, Q R and R S. The directed edges S to P and P to R become the two loops of a bouquet.")
][Collapse the three gray edges to the station $P$. The two remaining edges become the loops $a,b$. No triangular face is filled.]

The map $r$ collapsing the tree to a single point and keeping each remaining edge as a loop gives a bouquet. To go back, choose a root $P$ in the tree. Define $s$ on each new loop by going from $P$ to the old starting vertex in the tree, traversing the old edge, and returning along the tree to $P$. Use equal thirds of the clock.

The composite $r compose s$ simply inserts pauses at the start and end of every circle. Change the timetable on each loop simultaneously to get the identity. Why is the other direction a homotopy too?

#plate[
  #image("../art/algebraic-topology-expand.svg", width: 94%, alt: "A directed edge from u to v gains a prefix down the tree from P to u and a suffix up from v to P. At halfway both added paths are half length.")
][As tree points move toward $P$, extend the path for edge $u v$ to meet its moving endpoints. The old edge remains the middle of that path.]

At time $t$ move every tree point the fraction $t$ of the way to $P$ on its unique tree path. This varies continuously along edges and agrees at vertices. For a non-tree edge $u v$, walk first from the new position of $u$ back to $u$, then along $u v$, then from $v$ to its new position. Give the first and last walks time $t/3$ each. At zero these parts have zero length and disappear continuously. At one the result is $s compose r$. This is a homotopy from the identity, fixing $P$ throughout.

Thus $r$ induces an isomorphism on fundamental groups. A connected graph with $E$ edges and $V$ vertices has a free fundamental group on $E-V+1$ generators. To read a route made of complete edges, ignore tree letters and record a signed letter for each other edge, then reduce.

#practice[
+ Reduce $a b B A b a B$. Write the inverse of the resulting word and check that their product reduces to $e$.
+ The word $a b A B$ has net count zero in each letter. Does it contract in the bouquet? What if each of $a,b$ represents one of the two independent turns of a torus?
+ In the square graph shown, read the path $P Q R S P R Q P$ with basepoint $P$. Then reverse it and read again.
+ A connected graph has ten vertices and fourteen edges. How many free generators are there? What changes if one edge is split at an extra vertex?
+ A graph has two vertices joined by three different edges $u,v,w$, all directed from left to right. Choose $u$ as spanning tree. Give the two based generating trips beginning at the left vertex and express the trip out on $v$ and back on $w$ in them.
][
+ Delete $b B$ to leave $a A b a B$, then $a A$ to get $b a B$. Reverse these three letters and invert each to get $b A B$. In the product $b a B b A B$, cancel $B b$, then $a A$, then $b B$, leaving the empty word.
+ It is a nonempty reduced word, so in the bouquet it lifts to a different vertex and cannot contract. In the torus the endpoint pair is $(1,0)+(0,1)+(-1,0)+(0,-1)=(0,0)$. The torus loop contracts. The surrounding space changes which homotopies are available.
+ The tree absorbs $P Q$, $Q R$, $R S$. Edge $S P$ contributes $a$ and $P R$ contributes $b$. The two remaining edges are in the tree, giving $a b$ overall. Reversing gives $B A$, the inverse.
+ The tree uses nine edges, leaving $14-9=5$. Subdividing one edge adds one vertex and one edge. The difference stays fixed, as expected since we only marked an extra point.
+ Use $a=v overline(u)$ and $b=w overline(u)$, writing concatenation by juxtaposition. Then $a b^(-1)=v overline(u) u overline(w)$, and the middle backtrack cancels to leave $v overline(w)$.
]

= What a filled face erases

Put a diagonal in a wire square. We found two independent loop letters there. Glue a triangular sheet across the upper triangle. A traveler can now cut across that sheet. Which words have become trivial?

#plate[
  #image("../art/algebraic-topology-faces.svg", width: 99%, alt: "All three squares have vertices P, Q, R, S and diagonal P R. The first is wire, the second fills P R S, and the third also fills P Q R.")
][Use $P Q$, $Q R$ and $R S$ as a spanning tree in every picture. The arrow on $S P$ gives letter $a$. The diagonal from $P$ gives $b$.]

Walk the rim of the first face as $P R S P$. Ignore the tree edge. The resulting word is $b a$. Once filled, that route contracts, so $b a=e$. In group arithmetic this gives $b=a^(-1)$. The remaining loop has one free generator. The second face, read as $P Q R P$, gives $b^(-1)=e$. Both letters now vanish.

Do the rim relations account for *every* newly contractible word?

== Give a group by generators and relations

Starting with a finite connected graph, attach finitely many polygonal disks. For each, specify a closed edge route. Glue successive sides of its boundary to successive edges on the route. An edge may appear several times. Use the quotient topology on the glued space. We call the interiors of the disks *faces* or *two-cells*.

Choose a spanning tree. Each other edge gives a generator in one direction, its inverse in the other. Ignore tree edges. Each rim now gives a word $r$.

To form the *group presented* by these generators and relations $r=e$, allow insertion or deletion of inverse pairs, rim words and their inverses anywhere. Words joined by finitely many edits form a class. Joining and inverting words respect edits, so the classes form a group. We list generators left of a bar and relations on the right.

#idea[The attaching rule][
  For this polygonal space the fundamental group is the group just presented. In the middle drawing above we obtain
  $ ⟨ a,b | b a=e ⟩ ≅ ZZ. $
  This is a case of the Seifert–van Kampen theorem. We can prove the rule in our setting using lifts.
]

Read a generator as a based trip, with the tree paths to and from its edge as in Lesson 6. Every permitted edit preserves the loop class. A rim word represents a trip out to the rim, around it and home. Contract the rim in its disk and cancel the trip out and back. Inserting such a null loop into a longer route is harmless.

== Every loop comes from a word

Base the loop at a graph vertex. We want to move it off one interior point of every face, then push the remaining parts of the face radially onto the rim. A continuous loop might visit a face infinitely often. Here is a way to make only finitely many repairs.

#plate[
  #image("../art/algebraic-topology-avoid.svg", width: 93%, alt: "A path crosses the center of a disk. The replacement agrees near both ends and goes around the center along an upper semicircle.")
][View a face as a unit disk before gluing. Replace a visit to the inner dashed disk by a trip around a larger concentric circle. The whole face is available during the replacement.]

Look at the open set of times when the path lies within radius $2/3$ of the center. It is a union of disjoint open intervals. Since the loop starts and ends on the graph, each such visit begins and ends on the circle of radius $2/3$. Only finitely many intervals can meet the times spent at radius at most $1/3$. The smaller closed disk stays closed after gluing by the quotient test. Its visiting times form a closed subset of $I$, hence are compact. The disjoint intervals cover this set. A finite subcover must include every interval meeting it.

On those visits replace the path by a circular arc at radius $2/3$ with the same ends. Straight interpolation in the inner disk gives a homotopy.

Repeat for all faces. Now we miss all the centers. Push each punctured disk outward to its rim, fixing that rim throughout. The results agree on all glued edges. We have a graph loop, hence a class represented by a word.

== Why no other relations sneak in

Call the presented group $G$. Make a copy of every graph vertex $v$ for each $g$ in $G$, labeling it $(g,v)$. For a directed edge from $v$ to $w$ with letter $a$, draw an edge
$ (g,v) arrow.r (g a,w). $
Use the identity in place of $a$ for a tree edge. Going backward multiplies by the inverse. This is a covering of the graph because every short arm at a vertex has one matching arm at each of its copies.

Choose a starting corner of each face downstairs. Lift its rim walk from every copy of that corner. Each walk closes because its word is the identity in $G$. Attach one copy of the disk along each lifted walk.

#plate[
  #image("../art/algebraic-topology-relator.svg", width: 94%, alt: "Three arrows labeled a go from e to a, from a to a squared, and from a squared to e. The second drawing fills this circuit with a triangular face.")
][With one generator and relation $a^3=e$, the three vertices in the cover form a triangle. One lifted face is shown. Each of the three possible starting labels contributes its own disk.]

The projection is still a covering. Over a face interior use the separate disk copies. Near an edge or a vertex, a small neighborhood consists of short graph pieces with one thin sector from each incident part of a face. Each such sector occurs once at each lifted location. To find it, follow the lifted rim backward from that location to the chosen starting corner. This uniquely determines the disk copy, even when the same face has several corners at that vertex.

A word loop starting over the root with label $e$ ends with its word’s value in $G$. If the loop contracts, its lift must close, so that value is $e$. This proves injectivity too.

== Surfaces in three words

#plate[
  #image("../art/algebraic-topology-words.svg", width: 99%, alt: "The torus has both horizontal arrows rightward and vertical arrows up. The Klein bottle reverses the left arrow. Both boundary halves of the projective disk run clockwise.")
][Match edges bearing the same letter in the direction of their arrows. In each space the displayed corners all become one vertex. Read the squares from lower left along the bottom.]

On the torus the rim reads $a b a^(-1)b^(-1)$. Setting it to the identity gives $a b=b a$. Every word can be sorted into $a^m b^n$. No further equality between different pairs is possible because the two net exponent counts are unchanged by all edits. This recovers $ZZ^2$.

On the Klein bottle the rim gives $a b a^(-1)b=e$, or $a b a^(-1)=b^(-1)$. To see why order matters here, represent $a$ by reflection of a line, $x mapsto -x$, and $b$ by translation $x mapsto x+1$. Reflection, translation and reflection in sequence give $x mapsto x-1$, as required. Thus every word edit preserves the resulting motion. The two orders $a b$ and $b a$ act differently on zero, so they are distinct classes.

The disk with antipodal boundary points identified has one edge used twice in the same direction. Its group is $⟨ a | a^2=e ⟩$, recovering the projective-plane answer from the double cover.

== Can two different sorted words agree?

Return to the Klein bottle. The relation $a b a^(-1)=b^(-1)$ lets us replace $b a$ by $a b^(-1)$. The same sign flip occurs when a $b$ passes an $a^(-1)$, as follows by conjugating the original equation by $a^(-1)$ and then taking inverses. Taking inverses of the $b$ powers gives the rules for passing a $b^(-1)$ as well. Repeatedly move every $a$ or $a^(-1)$ left. We end with $a^m b^n$.

A reflection of the line forgets the size of $m$ after two steps. To keep the whole integer, add a coordinate. Read the following plane motions in the order of the letters.
$ a:(x,y) mapsto (x+1,-y), quad b:(x,y) mapsto (x,y+1). $
Check the relation on a general point. Performing $a$, then $b$, then $a^(-1)$ sends $(x,y)$ to $(x,y-1)$ as required. All word edits preserve the motion. The sorted word $a^m b^n$ sends the origin to $(m,n)$. Thus distinct sorted pairs cannot be equal in this group.

As on a torus, two integers label the classes. Their multiplication has changed because sliding letters past one another can invert them.

#practice[
+ In the opening graph fill only the lower triangle. Which generator is killed? Give the resulting group.
+ A single disk is attached to a single loop by going around it five times. Classify the resulting loop classes and describe the lifted graph in the proof.
+ Two disks on one loop give relations $a^6=e$ and $a^4=e$. Determine the group. Justify that the nonidentity element really survives.
+ If a rim word is $u v$, another starting corner gives $v u$. Show that the two choices enforce exactly the same relation. What if you reverse direction?
+ Attach a disk to the two-loop bouquet with relation $a b a^(-1)b^(-1)=e$. Then attach another with relation $a^2 b^3=e$. Prove that the resulting group is infinite cyclic. Try the exponent count $3m-2n$ on $a^m b^n$.
+ Derive the multiplication rule for sorted pairs on the Klein bottle. Compute $(2,3)(1,-1)$ and the reverse product.
][
+ The lower face has rim $P Q R P$, giving $b^(-1)$. The relation sets $b=e$. The other letter $a$ is unrestricted, giving $ZZ$.
+ The powers of $a$ are classified by the exponent modulo five. Edits by $a^5$ preserve the residue and can reduce the exponent to any chosen representative of its residue. The lifted graph is a five-cycle with labels $e,a,a^2,a^3,a^4$.
+ Divide the first relation by the second to obtain $a^2=e$. The edits preserve parity of the exponent, so $a$ cannot equal $e$. There are exactly two classes, giving $ZZ \/ 2 ZZ$.
+ We have $v u=u^(-1)(u v)u$. If $u v=e$, then $v u=e$, and the argument reverses. Reading backward replaces the word by its inverse. A group element is the identity precisely when its inverse is.
+ The first face allows sorting. The second allows shifts of the exponent pair by $(2,3)$. The integer $3m-2n$ is unchanged and adds under multiplication. Every integer occurs since $(1,1)$ gives one. If $3m-2n=0$, then $m=2k,n=3k$ and the word is a power of the second rim, hence trivial. This gives an isomorphism onto $ZZ$.
+ In $a^m b^n a^r b^s$ move $a^r$ left past $b^n$. Each passage of an $a$ or its inverse flips the exponent of $b$. The result is $(m+r,(-1)^r n+s)$. The first product is $(3,-4)$, whereas $(1,-1)(2,3)=(3,2)$.
]

= Where the pieces end

A courier sends three parcels from $A$ to $B$, two from $A$ to $C$ and one from $B$ to $C$. Which stations gain parcels? A ledger of incoming minus outgoing traffic ignores the order of the trips. It can still answer an important question about a whole network.

#plate[
  #image("../art/algebraic-topology-balance.svg", width: 98%, alt: "A sends three to B and two to C. B sends one to C. The boundary shows values negative five at A, two at B and three at C.")
][At the upper right, $B$ receives three and sends one. Its net gain is two. The total gain across the network is zero.]

We are about to replace words with sums. The new system gives up information about order in exchange for linear equations and a way to discuss higher-dimensional holes too.

== Pieces with directions

A *simplex* of dimension $k$ is the filled convex hull of $k+1$ independent corners, meaning the vectors from one corner to all the others are linearly independent. Its faces come from subsets of its corners.

#plate[
  #image("../art/algebraic-topology-simplex.svg", width: 99%, alt: "Ordered simplices with consecutive vertex labels starting at zero. A point, an arrow, a filled triangle and a solid tetrahedron have one, two, three and four vertices respectively.")
][Dimensions zero through three. The triangle includes its interior, and the tetrahedron includes its solid middle.]

A finite *simplicial complex* $K$ is a collection of such pieces containing all their faces, in which the intersection of any two is empty or a face of both. One can specify it by listing sets of vertices closed under taking nonempty subsets. To realize a list geometrically, assign a different coordinate unit vector to each vertex in a sufficiently large Euclidean space.

In particular a triangle face requires its three edges. Having the three edges allows us to choose whether to include the face. Record this choice explicitly when modeling a space. Unlike our earlier general graphs, an edge of a simplicial complex has two distinct vertices, with at most one edge between any pair.

An order $[v_0,dots,v_k]$ on the vertices gives an *orientation*. Swapping two entries reverses orientation. In formulas we give this a minus sign. Thus $[B,A]=-[A,B]$ and $[1,2,0]=[0,1,2]$ because the latter change takes two swaps.

A *$k$-chain* is a formal sum of oriented $k$-simplices with integer coefficients. Choose a reference orientation for each piece. The coefficients are then its signed counts in those directions. Add by combining coefficients. This gives the abelian group $C_(k)(K)$, a copy of $ZZ$ for each $k$-simplex. An abelian group is one in which the order of addition makes no difference.

== Take the boundary

For a directed edge set $∂[A,B]=[B]-[A]$. Extend to chains by adding and scaling. The courier’s ledger is the boundary of
$ 3[A,B]+2[A,C]+[B,C]. $
For a triangle use
$ ∂[0,1,2]=[1,2]-[0,2]+[0,1]. $
Read the minus sign as a reversal. These are the directed edges along the rim in the order $0 arrow.r 1 arrow.r 2 arrow.r 0$.

#plate[
  #image("../art/algebraic-topology-cancel.svg", width: 98%, alt: "Triangle 012 uses edge two to zero and triangle 023 uses zero to two. The sum goes around the square from zero to one to two to three and back.")
][Add the boundaries of $[0,1,2]$ and $[0,2,3]$. The two copies of the diagonal have opposite signs. Only the four outer edges survive.]

The rule in every positive dimension is to delete one vertex at a time, alternating signs starting with plus. For an oriented simplex $sigma$ let $sigma_i$ be its ordered face with entry $i$ omitted. The *boundary map* is
$ ∂_k sigma = sum_(i=0)^k (-1)^i sigma_i, quad ∂_k:C_k arrow.r C_(k-1). $
Take $∂_0=0$. An adjacent swap in $sigma$ reverses the sign of the formula. Terms omitting neither swapped vertex have that same swap inside their faces. The two terms omitting one of them trade places in the alternating sum. So the rule respects orientation.

#worked[Every boundary has zero boundary][
  For the triangle the second boundary reads
  $ ([2]-[1])-([2]-[0])+([1]-[0])=0. $
  In general, deleting positions $i<j$ takes two steps. Delete $j$ first and then $i$ to get sign $(-1)^(j+i)$. Delete $i$ first and the old $j$ has moved to position $j-1$, giving sign $(-1)^(i+j-1)$. The same ordered face occurs twice with opposite signs. Hence $∂_(k-1) ∂_k=0$.
]

== Cycles modulo boundaries

A *cycle* is a chain with zero boundary. A *boundary* is a chain obtained by applying $∂$ to a chain one dimension higher. Every boundary is a cycle by the calculation we just made. A closed wire triangle is a cycle. Whether that cycle is a boundary depends on the available faces.

Write $Z_k=ker ∂_k$ for the cycles, the kernel of the map, and $B_k="im" ∂_(k+1)$ for the boundaries, the image of the next map. The inclusion $B_k subset.eq Z_k$ allows us to ignore differences that are boundaries.

#idea[Homology][
  Declare two $k$-cycles equivalent when their difference is a boundary. Their classes form the *homology group*
  $ H_(k)(K)=Z_k \/ B_k. $
  The slash denotes a quotient. We add classes by adding representatives. Replacing representatives by equivalent ones adds only boundaries to the sum, leaving its class unchanged.
]

The zero class consists of all boundaries. Thus to prove that a cycle describes a nonzero class, we have to show that *no* chain of higher-dimensional pieces has it as its boundary.

== What happens at vertices?

In dimension zero every chain is a cycle. Adding the boundary of $[A,B]$ transfers one unit from $A$ to $B$. Along an edge path, intermediate contributions cancel and the net effect is to transfer a unit between the endpoints.

#plate[
  #image("../art/algebraic-topology-zero.svg", width: 97%, alt: "The connected triangle A B C and the separate edge D E yield the two sums a plus b plus c and d plus e.")
][A chain with coefficients $a,b,c,d,e$ at the five labeled vertices has two component totals.]

Group vertices joined by edge paths. Each simplex lies in one group since its corners are linked by edges. The resulting pieces are path-connected. Each is closed as a finite union of simplices, and open since its complement is closed. So they are the connected components. No edge joins separate components. Within one component choose a root and move each coefficient there, using negatives for transfers in reverse. The chain now has just its component total at the root. Therefore two chains are equivalent exactly when their component totals agree.

If there are $r$ components, recording their totals is an isomorphism $H_(0)(K) ≅ ZZ^r$. Each coordinate is free to be any integer. In the picture, $[A]-[B]$ is zero in homology, but $[A]-[D]$ survives, even though its grand total is also zero.

#practice[
+ Find the boundary of $2[A,B]-3[B,C]+[C,A]$. Check the sum of its coefficients.
+ Expand $∂[0,1,2,3]$ as four oriented faces. Locate the two occurrences of edge $[0,2]$ after taking another boundary.
+ In the two-triangle square above, replace the second face by $[0,3,2]$. Which coefficient does the diagonal acquire in the boundary of the sum?
+ In the two-component picture give the homology class of $2[A]-5[B]+[C]+[D]-[E]$ as a pair. Find a chain supported just at $A,D$ in the same class.
+ A triangle has its three edges but no face. Show that its oriented rim is nonzero in $H_1$. If we attach the face, why does that same chain represent zero?
][
+ The contributions are $2([B]-[A])-3([C]-[B])+[A]-[C]$, yielding $-[A]+5[B]-4[C]$. The sum $-1+5-4$ vanishes. Every edge contributes equal and opposite amounts.
+ The four faces are $[1,2,3]-[0,2,3]+[0,1,3]-[0,1,2]$. The second term contributes $-[0,2]$ and the last contributes $+[0,2]$. The other two faces lack one of the endpoints.
+ The second face is now the negative of $[0,2,3]$. Both boundaries contribute $-[0,2]$, giving coefficient $-2$. To cancel shared edges, the orientations of the faces must induce opposite directions on those edges.
+ The totals are $(2-5+1,1-1)=(-2,0)$. The chain $-2[A]+0[D]$ is equivalent because moving each coefficient to its component root uses only boundaries of edge paths.
+ The rim has zero boundary by cancellation at the corners. Its edge coefficients are nonzero, and with no faces the only two-chain is zero. Thus no two-chain has this rim as boundary. With the face present, the rim is exactly $∂[0,1,2]$, now a boundary.
]

= Find every cycle

We will find *every* cycle in the picture twice, first by equations and then by a spanning tree. The tree method will also handle the faces.

#plate[
  #image("../art/algebraic-topology-basis.svg", width: 99%, alt: "Square 0123 has reference edges 01, 12, 23, 03 and 02. Cycle u follows 0,3,2,1,0. Cycle v follows 0,2,1,0.")
][The left drawing fixes reference directions. The other two show signed cycles $u,v$. All three use the same five edges. An unused edge is faint.]

Set $a=[0,1]$, $b=[1,2]$, $c=[2,3]$, $d=[0,3]$ and $e=[0,2]$. Treat the graph as a wire frame for now. To make the boundary matrix put the five edges in columns and the four vertices in rows. Write $-1$ at the tail and $+1$ at the head of each edge.

#plate[
  #table(columns: 6,
    [Vertex], [$a$], [$b$], [$c$], [$d$], [$e$],
    [$0$], [$-1$], [$0$], [$0$], [$-1$], [$-1$],
    [$1$], [$1$], [$-1$], [$0$], [$0$], [$0$],
    [$2$], [$0$], [$1$], [$-1$], [$0$], [$1$],
    [$3$], [$0$], [$0$], [$1$], [$1$], [$0$]
  )
][To find the net total at a vertex, multiply this row by the column of edge coefficients. Every column sums to zero.]

For a cycle $(A,B,C,D,E)$, rows 1, 3 and 0 require
$ A=B, quad C=-D, quad A=-D-E. $
Row 2 now gives $B-C+E=0$ automatically. For arbitrary integers $D,E$,
$ (A,B,C,D,E)=D(-1,-1,-1,1,0)+ E(-1,-1,0,0,1). $
The two lists represent the pictured cycles $u=d-a-b-c$ and $v=e-a-b$. We have an *integer basis*. Each cycle is a unique integer combination of them. As there are no faces yet, the first homology group is $ZZ^2$.

== Why a tree solves the equations

The edges $a,b,c$ form a spanning tree. The other two edges supplied exactly the two free parameters. This works in any finite connected graph.

#worked[The fundamental cycles][
  For each directed edge $f$ outside a spanning tree, traverse $f$ in its positive direction and return along the unique tree path from its head to its tail. Call the resulting cycle $z_f$. It contains $f$ with coefficient one and no other non-tree edge.

  Given an arbitrary cycle, subtract its coefficient of each $f$ times $z_f$. The difference is a cycle supported on the tree. At a leaf, only one tree edge arrives, so its coefficient must be zero for the boundary to vanish. Remove that edge and continue until the whole remainder is zero.

  Finally, looking at each non-tree edge recovers its coefficient in the combination, proving uniqueness.
]

This proof uses only integer addition and subtraction. On a graph with several components, use a spanning tree in each one. With $V$ vertices, $E$ edges and $r$ components, these trees use $V-r$ edges. Thus $Z_1$ has a basis of size $E-V+r$.

In Lesson 6 the same tree gave letters for words. Going from loops to chains remembers the net number of times each non-tree edge is used. For example $a b a^(-1)b^(-1)$ in a two-loop bouquet is a nontrivial reduced word, but each edge count cancels to zero. The difference will matter whenever order matters.

== Introduce a face as a relation

Let $F=[0,1,2]$ and $G=[0,2,3]$ be the possible faces of our square. Each boundary is a cycle, so express it using the basis we already know. Just read the coefficients at $d$ and $e$.
$ ∂F=a+b-e=-v, quad ∂G=c-d+e=v-u. $

#plate[
  #table(columns: 3,
    [Faces present], [Relations in homology], [$H_1$],
    [none], [none], [$ZZ^2$],
    [$F$], [$v=0$], [$ZZ$],
    [$G$], [$u=v$], [$ZZ$],
    [$F,G$], [$v=0$, $u=v$], [$0$]
  )
][Each face column gives one allowed change to a cycle. In the last row every combination of $u,v$ is a boundary.]

For example, if only $G$ is present, a class represented by $D u+E v$ equals $(D+E)u$. The integer $D+E$ cannot be changed by adding multiples of $v-u$. Every integer is possible, and the class is zero exactly when $D+E=0$. This proves the third row of the table including the claim that there is no further relation.

If both faces are present, a two-chain $p F+q G$ has boundary $-q u+(q-p)v$. It vanishes only for $q=p=0$, so $H_2$ is zero. A sheet with a remaining outer edge does not supply a closed two-dimensional cycle.

== A closed shell

Take the four triangular faces of a tetrahedron and leave out the solid middle. Call this complex $S$. The chain
$ Z=[1,2,3]-[0,2,3]+[0,1,3]-[0,1,2] $
has zero boundary. It is the formal boundary of the missing tetrahedron, so the cancellation from Lesson 8 still applies to its edges.

#plate[
  #image("../art/algebraic-topology-tetra.svg", width: 98%, alt: "An unfolded tetrahedron has central face 123 and three flaps. When the three flaps fold up, arrows in each outer edge pair point in opposite directions. Three outside copies of vertex zero meet at the top.")
][Fold along the dashed lines of the net. The three corners marked zero come together. On each shared edge the two face directions oppose.]

Every two-cycle in $S$ is a multiple of $Z$. Subtract the coefficient of $[1,2,3]$ times $Z$ to leave only the three faces containing zero. In this remainder, edges $[1,2]$, $[1,3]$ and $[2,3]$ appear in only one remaining face each. Zero boundary forces every coefficient to vanish.

Since $S$ has no three-simplex, no nonzero two-cycle is a boundary. Hence $H_(2)(S) ≅ ZZ$. Put the solid middle back. Now $Z$ is the boundary of an *available* three-simplex and every multiple of it is a boundary. Filling the shell kills the group.

#worked[Can two independent cycles miss a class?][
  Return to the wire square with its diagonal and no faces. A friend offers $x=u+v$ and $y=u-v$ as an integer basis. Try making $u$ from them.

  Any integer combination has the form
  $ m x+n y=(m+n)u+(m-n)v. $
  The coefficient pair vanishes only for $m=n=0$, so the two cycles are independent. But the coefficients have the same parity since their difference is $2n$. For $u$ the desired pair is $(1,0)$, which fails this test.

  Conversely any pair $(D,E)$ of the same parity gives integer choices $m=(D+E)/2$ and $n=(D-E)/2$. Thus we know exactly which cycles the proposed basis misses. Solving over the rationals would hide this issue because it would allow $u=(x+y)/2$.
]

#practice[
+ Find the cycle with $D=2,E=-3$ in the opening wire frame. Check all four vertex totals. Is it zero in homology if only $G$ is present?
+ For a connected graph on eight vertices with eleven edges, give the size of a cycle basis. What if the same counts occur in a graph with two components?
+ With both square faces present, express $3u-2v$ as the boundary of a specific two-chain.
+ Prove that $H_(1)(S)=0$ for the hollow tetrahedron. Choose the three edges incident to zero as the tree.
+ Two hollow tetrahedral shells meet at just one vertex. Compute $H_0,H_1,H_2$. Explain why sharing one vertex creates no new one-cycle.
][
+ The coefficient list is $(1,1,-2,2,-3)$. The four row totals are $-1-2+3$, $1-1$, $1+2-3$ and $-2+2$, all zero. With only $G$ present, $D+E=-1$, so the class survives.
+ A connected graph gives $11-8+1=4$. With two components, the forest uses one fewer edge. This leaves $11-8+2=5$ independent cycle parameters.
+ Compare $-q u+(q-p)v$ with $3u-2v$. The first gives $q=-3$, and then $-3-p=-2$, so $p=-1$. Thus $-F-3G$ has the required boundary.
+ Each non-tree edge $[i,j]$ with $1 <= i < j <= 3$ has fundamental cycle $[i,j]-[0,j]+[0,i]$. This is $∂[0,i,j]$, an available face boundary. Since these cycles span $Z_1$, all one-cycles are boundaries.
+ The union is connected, so $H_0 ≅ ZZ$. The two spanning trees rooted at the shared vertex form a spanning tree of the union. Every non-tree edge has its tree return inside its own shell, giving the same face boundaries and $H_1=0$. The faces of the two shells share no edges, so their boundary equations separate. With no solids, $H_2 ≅ ZZ^2$.
]

= When two copies cancel

In a free abelian group of integer counts, $2z=0$ forces $z=0$. In homology we work with classes. What if two copies of a cycle are the boundary of an available sheet, yet one copy is not?

Begin with the clock $ZZ \/ 3 ZZ$. Adding a multiple of three leaves the same residue. The class of one is nonzero but three copies give zero.

#plate[
  #image("../art/algebraic-topology-residues.svg", width: 99%, alt: "Integer dots from negative five through five repeat classes zero, one and two in order, with arcs joining negative three, zero and three.")
][The jumps from $-3$ to zero to three do not change the class. Read every third point to find all representatives of any one class.]

A nonzero element $z$ of an abelian group is a *torsion element* when $m z=0$ for some positive integer $m$. Its *order* is the smallest such $m$. We will see orders arise directly from the way the edges of a polygon are identified.

== Use cells without first triangulating

Our small models of the torus and projective plane have loop edges at a single vertex. They are built from cells as in Lesson 7. They require a brief extension of the simplex rule.

For a graph with polygonal two-cells attached along edge paths, form a group of integer chains in each dimension using one generator per oriented cell. The boundary of a directed edge is still head minus tail. For a face, go around its rim and add the edges you traverse, using a minus sign against the chosen direction. This is the *cellular* boundary map for these models.

A face rim is a closed path, so contributions at its vertices cancel and $∂_1 ∂_2=0$. We can form homology groups as before. We use the cellular homology theorem, which identifies the result with ordinary homology of the space. Lesson 11 explains the role of the comparison theorem that allows different ways of dividing up a space.

#plate[
  #image("../art/algebraic-topology-torsion.svg", width: 90%, alt: "Both halves of the disk boundary travel clockwise along edge a. The boundary of face F therefore traverses a twice in that direction.")
][For the projective plane the two marked ends become one vertex. The two semicircles become the same directed edge. The concentric circles on the right record two passages along that one edge.]

#worked[The smallest example][
  There is one vertex, one edge $a$ with both ends there, and one face $F$. Thus $∂_1 a=0$, while $∂_2 F=2a$. The chain groups and maps are
  $ ZZ arrow.r^(times 2) ZZ arrow.r^0 ZZ. $
  The kernel of the first map is zero over the integers, giving $H_2=0$. Every edge multiple is a cycle, and the boundaries are just even multiples. Hence $H_1 ≅ ZZ \/ 2 ZZ$. The class of $a$ has order two. The single vertex gives $H_0 ≅ ZZ$.
]

The projective plane contains a closed path whose double bounds a two-chain. With no three-cells, $H_2=0$ means no nonzero cellular two-cycle here. A two-chain that *has* a nonzero boundary can still account for a very important relation.

== The two square models

Read the torus and Klein bottle rims again, retaining just the signed totals. Both models have one vertex, two edges $a,b$ and a single face $F$. The two edges are cycles.

#plate[
  #table(columns: 3,
    [Surface], [Rim word], [$∂_2 F$],
    [Torus], [$a b a^(-1)b^(-1)$], [$a+b-a-b=0$],
    [Klein bottle], [$a b a^(-1)b$], [$a+b-a+b=2b$]
  )
][An edge appearing twice may cancel itself or contribute twice. The directions of the two visits decide which.]

On the torus the face is a two-cycle. Its multiples form $H_2 ≅ ZZ$ since there are no three-cells. It gives no relation on the edge counts, so $H_1 ≅ ZZ^2$.

On the Klein bottle $∂_(2)(k F)=2k b$ is zero only when $k=0$. Thus $H_2=0$. The $a$ count is an unrestricted integer and the $b$ count matters only modulo two. We write
$ H_1 ≅ ZZ ⊕ (ZZ \/ 2 ZZ). $
The symbol $⊕$ denotes a *direct sum*. Here its elements are pairs with addition in each coordinate. For instance $(2,1)+(-1,1)=(1,0)$.

== A matrix with two columns

Attach two faces to a bouquet with letters $a,b$. Suppose their rim words are $a^2$ and $a^4 b^6$. Every one-chain is a cycle and the columns of the boundary map are $u=(2,0)$ and $v=(4,6)$. In homology two points of the integer grid agree when their difference is an integer combination of these columns.

#plate[
  #image("../art/algebraic-topology-lattice.svg", width: 92%, alt: "One vector moves two steps right and the other four right and six up. Subtracting twice the first leaves six up. A two-by-six rectangle encloses twelve representatives.")
][One grid step is one unit. Replacing $v$ by $v-2u$ makes the allowed jumps horizontal and vertical. The dashed rectangle contains one point of each class.]

The new column $v-2u=(0,6)$ is generated by the old pair. Conversely $v=(v-2u)+2u$, so the old pair is generated by the new one. The subgroup of boundaries is exactly the same. Reduce the first coordinate modulo two and the second modulo six. There are twelve classes and
$ H_1 ≅ (ZZ \/ 2 ZZ) ⊕ (ZZ \/ 6 ZZ). $
The columns are independent, so the only two-cycle is zero.

Dividing the first column by two would change the answer. A unit jump in the first coordinate cannot be built from even jumps. Over the integers we may swap columns, negate one or add an integer multiple of another. Each operation has an inverse of the same kind. Row operations of these types change the coordinate system for cycles, and we must change all vectors in that system together.

== What happened to the words?

For a connected graph with faces, select a spanning tree. Lesson 7 gave one loop generator for each other edge and one word relation per face. Lesson 9 gave a basis for the one-cycles with exactly the same edge labels. The coordinates of a face boundary in that basis are the signed exponent counts of its rim word.

If we force every pair of loop letters to commute, a word reduces to just these integer counts. Relations become sums of signed counts and generate exactly the face-boundary subgroup. This process of forcing commutativity is called *abelianization*. We have proved in these models that $H_1$ is the abelianization of the fundamental group.

#practice[
+ A single loop carries one disk attached by the word $a^5$. Find $H_0,H_1,H_2$ with integer coefficients.
+ In the Klein bottle group $H_1$, which elements have finite order? Include the identity and give the order of each.
+ In the two-column example find the class and order of $(9,15)$. Is $(2,6)$ a boundary? Give the actual combination of original columns.
+ Attach disks with boundary columns $(2,1)$ and $(4,2)$ to a two-loop bouquet. Find an integer detecting the one-dimensional classes. Compute $H_2$.
+ Why do a two-loop bouquet and a torus have isomorphic $H_1$ even though their fundamental groups differ? Give one invariant here that still distinguishes the spaces.
][
+ There is one vertex and $∂_1=0$. The two-cell map is multiplication by five, with image $5 ZZ$ and kernel zero. Thus $H_0 ≅ ZZ$, $H_1 ≅ ZZ \/ 5 ZZ$ and $H_2=0$.
+ A nonzero first coordinate has infinite order because no positive integer multiple makes it zero. The remaining possibilities are $(0,0)$ of order one and $(0,1)$ of order two.
+ The class is $(1,3)$ in the product of residue groups. Doubling gives $(0,0)$ and it was nonzero, so it has order two. Also $(2,6)=v-u$, hence is a boundary.
+ The integer $x-2y$ vanishes on both columns, is onto since $(1,0)$ maps to one, and has kernel all $(2y,y)$, exactly the boundary subgroup. Thus $H_1 ≅ ZZ$. A two-cycle has coordinates $(s,t)$ with $s+2t=0$. All multiples of $(-2,1)$ occur and no three-cells fill them, so $H_2 ≅ ZZ$.
+ Both give two independent integer edge counts. The torus relation is a commutator and has zero signed count in each letter. Before abelianizing it forces commutativity, while the bouquet still has a free nonabelian group. In addition $H_2$ is $ZZ$ for the torus and zero for the graph.
]

= The strip swept by a cycle

A circle can be modeled by a triangular wire, a square wire or a single loop edge. Each has first homology $ZZ$. If we take a large mesh of a surface and bend it, what ensures that the answer survives? A continuous map does not even have to send vertices to vertices.

We will introduce chains that a continuous map can always carry along. The key calculation is visible in a strip of paper swept out by one moving edge.

== Let a simplex move freely

Take the standard $k$-simplex $Delta^k$, with its ordered corners $v_0,dots,v_k$. Its points can be written as weighted averages of those corners with nonnegative weights summing to one. A *singular simplex* in $X$ is any continuous map $sigma:Delta^k arrow.r X$. It may bend, fold or even collapse to one point. A singular one-simplex is just a path.

#plate[
  #image("../art/algebraic-topology-singular.svg", width: 94%, alt: "A straight triangle with vertices zero, one and two maps to a curved triangle. Its left edge stays straight while the lower and sloping edges bend upward.")
][For $s,t >= 0$ and $s+t<=1$, send $(s,t)$ to $(s,t+s(1-s))$. The sloping edge becomes the curve $y=1-s^2$. Each side is still a path.]

Make finite integer sums of these maps. Different maps are different generators, even if their images agree. A negative coefficient is a formal minus sign. For instance the negative of a path and the same path run backward are different singular chains.

Take the alternating sum of face restrictions for $∂sigma$. Each restriction is parametrized by the standard smaller simplex in the order of the surviving vertices. Deleting two vertices gives the same ordered map either way, with opposite signs. Thus $∂∂=0$ again. Cycles modulo boundaries in this construction give *singular homology*.

A continuous map $f:X arrow.r Y$ sends a singular simplex $sigma$ to $f compose sigma$. Extend by addition to a chain map $f_(\#)$. Restricting to a face before or after composing with $f$ gives the same result, so
$ ∂ f_(\#) = f_(\#) ∂. $
This equation sends cycles to cycles and boundaries to boundaries. Hence we get an induced map $f_*$ on homology. As with loop groups, the map of a composite is the composite of the maps.

== The prism of a moving edge

Let $H:X times I arrow.r Y$ be a homotopy from $f$ to $g$. Follow an edge $sigma$ during the motion. Its whole movie is the map
$ (s,t) mapsto H(sigma(s),t). $
Draw its parameter square with vertices $a_0,a_1$ below and $b_0,b_1$ above.

#plate[
  #image("../art/algebraic-topology-prism.svg", width: 97%, alt: "Diagonal a zero to b one splits the square into positive T zero above and negative T one below. The resulting boundary goes clockwise from the lower left.")
][The diagonal terms cancel. The arrows on the right show signed directions. A leftward arrow here means minus the edge parametrized from left to right.]

The notation $[a_0,b_0,b_1]$ here means the affine map of a standard triangle to the three listed vertices followed by the movie. An affine map sends weighted averages to the same weighted averages of the images. Form the two-chain
$ P sigma = [a_0,b_0,b_1]-[a_0,a_1,b_1]. $
Its boundary is
$ [b_0,b_1]-[a_0,a_1]+[a_0,b_0]-[a_1,b_1]. $
The first two terms give the final edge minus the initial edge. The other two are the tracks of the initial and terminal vertices with opposite signs. For a chain of edges forming a cycle, those vertex tracks cancel in pairs with their coefficients. The two edge cycles at the start and finish then differ by the boundary of a strip.

== The prism calculation in every dimension

For a $k$-simplex put $a_j=(v_j,0)$ and $b_j=(v_j,1)$ in $Delta^k times I$. Use the same movie formula, now with $s$ a point of $Delta^k$. For $0 <= i <= k$ define
$ T_i = [a_0,dots,a_i,b_i,dots,b_k], quad
  P sigma = sum_(i=0)^k (-1)^i T_i. $
Each term has $k+2$ entries. It is a singular simplex of dimension $k+1$. For a vertex this just gives its track. Extend $P$ by addition to all chains.

#plate[
  #image("../art/algebraic-topology-pieces.svg", width: 99%, alt: "The three tetrahedra of a triangular prism use vertices a0 b0 b1 b2, then a0 a1 b1 b2, then a0 a1 a2 b2. Their signs alternate plus, minus, plus.")
][For $k=2$ the three pieces are tetrahedra. Find each doubled index.]

Group the face deletions in $∂ P sigma$, starting the indices at zero.

- Deleting $a_i$ from $T_i$ has total sign $(-1)^i (-1)^i=+1$. For $i>0$ this cancels deletion of $b_(i-1)$ from $T_(i-1)$, which has total sign $-1$. The two unpaired end faces are the top from $T_0$ and the negative of the bottom from $T_k$.
- Deleting $a_j$ with $j<i$ has sign $(-1)^(i+j)$. It matches the prism on face $j$ of $sigma$, where the doubled index has shifted to $i-1$. Its sign in $P ∂sigma$ is $(-1)^(i+j-1)$.
- Deleting $b_j$ with $j>i$ removes position $j+1$ and has sign $(-1)^(i+j+1)$. The corresponding term of $P ∂sigma$ has sign $(-1)^(i+j)$.

Each comparison uses the very same ordered face map. Thus all terms except the top and bottom cancel in the sum
$ ∂ P + P ∂ = g_(\#)-f_(\#). $

#idea[Homotopy invariance][
  For a cycle $z$, $P ∂z=0$. Therefore $g_(\#)z-f_(\#)z=∂ P z$, a boundary. Homotopic maps give identical maps on homology.
]

A pair of homotopy inverse maps consequently induces inverse isomorphisms on all homology groups. Their composites are homotopic to the identities, so the composite homology maps are identities.

== How the finite calculations fit

We use a standard comparison theorem here. For a finite simplicial complex, order all its vertices once. Sending each increasingly ordered simplex to its affine parametrization as a singular simplex induces an isomorphism on homology. The isomorphism respects inclusions of subcomplexes. The cellular homology theorem gives the same singular groups from the cell computations in Lesson 10.

The full comparison proofs involve subdivision and a study of chains relative to subspaces. The prism calculation above proves homotopy invariance directly for singular chains. The comparison theorems let us apply it to our much smaller finite calculations. Two triangulations of the same space therefore yield isomorphic groups even if their chain matrices have very different sizes.

#worked[The homology of a point][
  There is exactly one singular $k$-simplex $c_k$ in a point for each $k$. For $k>0$ its boundary is the alternating sum of $k+1$ copies of $c_(k-1)$. Thus $∂_k$ is zero for odd $k$ and the identity in coordinates for positive even $k$. In odd degrees the cycles are all boundaries, and in positive even degrees the only cycle is zero. We get $H_0 ≅ ZZ$ and zero in every higher degree. The same holds for any nonempty contractible space.
]

#practice[
+ Write down explicitly the three terms of $P sigma$ for a two-simplex. Find the shared face of the first two tetrahedra and verify its signs cancel.
+ Let $z$ be a cycle representing zero. Explain in chain notation why $f_*$ also sends its class to zero for any continuous $f$.
+ Use homotopy invariance to compute all integer homology groups of an annulus.
+ Prove that a retraction $r:X arrow.r A$ makes the inclusion induce an injection on every homology group. Apply this to rule out a retraction of the solid three-ball onto its boundary sphere.
+ Give a null-homotopic map from the circle to itself whose image is the entire circle. What does it do on $H_1$?
][
+ The three terms are $[a_0,b_0,b_1,b_2]-[a_0,a_1,b_1,b_2]+[a_0,a_1,a_2,b_2]$. The face $[a_0,b_1,b_2]$ comes from deleting position one in the first and position one in the second. The signs are $-1$ and $+1$ because the second tetrahedron already had a minus.
+ Write $z=∂w$. Then $f_(\#)z=f_(\#)∂w=∂f_(\#)w$. This is a boundary, so its class is zero.
+ The radial deformation retracts the annulus to a circle. A single-vertex loop model has zero boundary from edges to vertices and no higher cells. Hence $H_0 ≅ H_1 ≅ ZZ$, with all higher groups zero.
+ With inclusion $i$, the composite $r_* i_*$ is the identity. Equal images under $i_*$ would give equal inputs after applying $r_*$. The ball is contractible, so its second homology is zero. The sphere has second homology $ZZ$ by the tetrahedral shell computation. No injection of $ZZ$ into zero exists.
+ Move once around the circle in the first half of the input turn and retrace in the second half. The formula $p(s) mapsto p(1-abs(2s-1))$ on $0 <= s <= 1$ agrees at the endpoints. Multiplying the inner turn reading by $1-t$ contracts it. The induced map on $H_1$ is that of a constant map, which factors through the zero first homology of a point.
]

= Change the arithmetic

Imagine drawing two wire loops with a highlighter that toggles an edge on or off each time you pass it. After both trips, what remains?

#plate[
  #image("../art/algebraic-topology-two.svg", width: 99%, alt: "Two square circuits share a vertical side. Their sum has the six outside edges only.")
][The shared edge is used twice and disappears. The two outer routes combine into one. A trip in either direction toggles the same edge.]

Replace the integers by the two residues $0,1$, using addition and multiplication modulo two. This system is a *field*, written $FF_2$. In a field we can add, subtract, multiply and divide by any nonzero element. Here the only nonzero element is one. Another field is $QQ$, the rational numbers.

A chain with coefficients in $FF_2$ selects a subset of simplices. Since $-1=1$ in this field, orientation signs coincide. A set of edges is a cycle exactly when every vertex meets an even number of selected ends. A set of triangles is a cycle exactly when every edge belongs to an even number of the selected triangles.

The boundary formulas, prism proof and comparison theorems all work with field coefficients. Write $H_(k)(K,F)$ when using the field $F$. Now the chain groups, kernels, images and homology groups are vector spaces. We can ask for their dimensions.

== Three parts of each chain group

The *dimension* of a vector space with a finite basis is the number of vectors in such a basis. A basis is a list that expresses every vector in precisely one way as a linear combination. The *rank* of a linear map is the dimension of its image. For a matrix this is the number of independent columns in a largest independent set. Row reduction counts it by the pivot columns.

For a finite complex let $n_k$ count its $k$-simplices or $k$-cells, and put $r_k="rank" ∂_k$. Set $r_0=0$ and use zero for ranks beyond the top dimension. The *Betti number* $b_k$ is the dimension of $H_(k)(K,F)$.

#idea[Count cycles and subtract boundaries][
  The chain space has $n_k$ basis elements. The cycle space has dimension $n_k-r_k$. The boundaries inside that space have dimension $r_(k+1)$. Therefore
  $ b_k=n_k-r_k-r_(k+1). $
]

Here is the basis argument behind both subtractions. Begin with a basis for boundaries. Extend it to a basis for cycles by adding independent cycles until they span. The added cycles form a basis after taking the quotient, since their linear combinations can lie in the boundaries only when all added coefficients are zero. Finally extend the cycle basis to a basis for all chains. The images of the last added vectors form a basis of the image of $∂_k$. They span since the cycle vectors map to zero. A dependence among their images would put a nonzero combination of the last vectors back in the cycle space.

#plate[
  #image("../art/algebraic-topology-ranks.svg", width: 97%, alt: "Of four vertex directions, three are boundaries. Of six edge directions, three are boundaries and three map to boundaries. Of four face directions, one survives and three map to boundaries.")
][One square per basis vector for the tetrahedral shell. Blue vectors map to a basis of the green boundaries one row up. Only the orange vectors survive as a homology basis.]

For the shell, $n_0=4,n_1=6,n_2=4$. Three tree edges give three independent vertex differences and span all edge boundaries, so $r_1=3$. In Lesson 9 the three triangles containing vertex zero accounted for all three independent graph cycles. Thus $r_2=3$. The Betti numbers from the formula are $1,0,1$.

== The alternating count

Compute an alternating sum of the basis counts in each dimension. Each rank $r_k$ occurs at dimension $k$ and again at $k-1$, with opposite signs. The ranks cancel, leaving
$ chi(K)=sum_(k>=0) (-1)^k n_k = sum_(k>=0) (-1)^k b_k. $
Both sums are finite. The *Euler characteristic* on the left uses cell counts, independent of field. The right side proves homotopy invariance. So this total stays fixed even when a change of field alters individual Betti numbers.

#worked[The projective plane twice][
  There is one cell each in dimensions zero, one and two. For its only face the boundary is $2a$.

  Over $QQ$, multiplication by two is invertible, so $r_2=1$ and $r_1=0$. We get $(b_0,b_1,b_2)=(1,0,0)$. Over $FF_2$ the same map is zero. The Betti numbers become $(1,1,1)$. Both triples give $chi=1$.

  Modulo two the face has become a cycle at the same time as its boundary has stopped killing the edge class. These two changes occur in consecutive dimensions.
]

This example explains why merely reducing an integer *answer* can miss a class. The integer group $H_2$ was zero. The new two-cycle appears because the coefficient arithmetic changed in the boundary equation itself.

== A field that ignores orientation

Consider any connected, closed, triangulated surface. Closed here means compact with no boundary. Every edge belongs to two triangles. Give one triangle a nonzero coefficient in a two-cycle over $FF_2$. Its neighbor across any edge must also have coefficient one. This propagates across the whole surface.

#plate[
  #image("../art/algebraic-topology-orient.svg", width: 97%, alt: "A strip of triangles labeled a through e has a direction around each. On every shared edge one arrow goes each way.")
][On this strip, neighboring triangles traverse shared edges in opposite directions. A choice on the first face forces every next one.]

Why can neighboring triangles reach all faces? Around any vertex the triangles form a cyclic fan, with successive faces sharing an edge. If we color all faces reachable from one seed by crossing edges, a face touching a colored one even at a vertex becomes colored. An uncolored region would be disjoint from the colored region, separating the surface. Thus all faces are reached.

With no three-simplices, no nonzero two-cycle bounds. Thus over $FF_2$ the sum of all triangles generates a one-dimensional $H_2$.

Over $QQ$ a nonzero two-cycle would force equal absolute coefficients. Absorb minus signs by reversing face orientations. Then neighbors must traverse each common edge in opposite directions. This is exactly a coherent orientation of the surface. Conversely a coherent orientation gives such a cycle. Hence $b_2$ over $QQ$ is one for an orientable surface and zero for a nonorientable one.

#practice[
+ In a complex with $12$ vertices, $23$ edges and $10$ triangles, the boundary ranks are $r_1=11,r_2=9$. There are no higher cells. Find the Betti numbers and check both alternating sums.
+ A matrix has columns $(1,1)$ and $(1,-1)$. Compute its rank over $QQ$ and $FF_2$. Give a reason that uses the columns themselves.
+ For the Klein bottle with one vertex, two edges and one face, find the Betti numbers over both fields. The face boundary is $2b$.
+ Subdivide a triangle of a surface by adding one interior vertex and connecting it to the three corners. Count the changes to $n_0,n_1,n_2$ and to $chi$.
+ A connected closed triangulated surface has Euler characteristic $-2$. Find $b_1$ over $FF_2$. What are the possibilities over $QQ$, and how could you decide between them?
][
+ The formula gives $b_0=12-11=1$, $b_1=23-11-9=3$ and $b_2=10-9=1$. Both $12-23+10$ and $1-3+1$ are $-1$.
+ Over $QQ$, a combination giving zero has coefficients satisfying $x+y=x-y=0$, whence both vanish. The rank is two. Modulo two the two columns coincide and are nonzero, so the rank is one.
+ In both fields $r_1=0$. Over $QQ$ the one face gives a nonzero column of rank one, hence $(1,1,0)$. Over $FF_2$ the column vanishes, giving $(1,2,1)$. Both have alternating sum zero.
+ The changes are $+1$ vertex, $+3$ edges and $+2$ faces since three replace one. Their alternating change is $1-3+2=0$. The new mesh measures the same surface.
+ Connectedness gives $b_0=1$. Over $FF_2$, $b_2=1$, so $1-b_1+1=-2$ and $b_1=4$. Over $QQ$ we have $b_1=3+b_2$. Try to propagate coherent triangle orientations. Success gives four, a forced orientation conflict gives three.
]

= How two pieces make a hole

Take two arcs, each of which contracts to a point. Glue them together at *both* endpoints. Suddenly there is a hole. What information in the two separate pieces predicted it?

#plate[
  #image("../art/algebraic-topology-two-arcs.svg", width: 99%, alt: "A circle splits at p and q into upper arc A from p to q and lower arc B from q to p. The arc boundaries are q minus p and p minus q.")
][When the circle is pulled apart, the two paths have opposite boundaries. The boundary $[q]-[p]$ survives in the homology of their intersection, two separate points.]

Let $X=A union B$ be a finite simplicial complex with subcomplexes $A,B$ and $C=A inter B$. A subcomplex includes all faces of its chosen simplices. On a polygonal circle take two paths $A,B$ sharing only their endpoints $p,q$, which form $C$.

Split any chain on $X$ as $a+b$, with $a$ in $A$ and $b$ in $B$. Only shared simplices give us a choice. Add a chain $c$ of $C$ to $a$ and subtract it from $b$ to keep the sum fixed.

== The language of exactness

A sequence of group homomorphisms
$ U arrow.r^f V arrow.r^g W $
is *exact at* $V$ if the image of $f$ is the kernel of $g$. Every element arriving in $V$ goes to zero on leaving, and every element sent to zero arrived from the left.

Our splitting gives an exact sequence of chain groups
$ 0 arrow.r C_(k)(C) arrow.r^i C_(k)(A) ⊕ C_(k)(B) arrow.r^j C_(k)(X) arrow.r 0, $
with $i(c)=(c,-c)$ and $j(a,b)=a+b$. Thus $i$ is injective and $j$ surjective. Exactness in the middle says that if $a+b=0$ then $a=-b$ is supported on the shared simplices. This is precisely the freedom just described.

These maps commute with taking boundaries, so they induce maps on homology too. The surprise is that $j_*$ need not be onto. The whole circle has a cycle that cannot be assembled from *cycles* in its two contractible arcs. It was assembled from chains that were not closed.

== Find the leftover boundary

For a $k$-cycle $z$ in $X$ with $k>=1$, split $z=a+b$. Then $∂a=-∂b$ lies in $C$. It is a cycle because $∂∂=0$. Define a *connecting homomorphism* that goes down one dimension,
$ delta:H_(k)(X) arrow.r H_(k-1)(C), quad delta[z]=[∂a]. $

Check both choices in this recipe. A different splitting changes $a$ to $a+c$ for some chain in $C$. The new boundary differs by $∂c$, so it gives the same class. If we replace $z$ by $z+∂w$, split $w=u+v$ between $A$ and $B$. We can take $a+∂u$ and $b+∂v$ in the new splitting. Their boundaries are unchanged. The construction respects sums because we can add the splittings.

#idea[The Mayer–Vietoris sequence][
  Repeat the following pattern as the dimension drops from $k$ to $k-1$ and onward,
  $ H_(k)(C) arrow.r^(i_*) H_(k)(A) ⊕ H_(k)(B) arrow.r^(j_*) H_(k)(X) $
  $ arrow.r^delta H_(k-1)(C) arrow.r^(i_*) H_(k-1)(A) ⊕ H_(k-1)(B). $
  It is exact at every position. For ordinary homology finish with $H_(0)(X) arrow.r 0$.
]

== Prove the three turns of the pattern

At the *pair of pieces*, a pair $(c,-c)$ adds to zero. Conversely suppose cycles $a,b$ have $a+b=∂w$ in $X$. Split $w=u+v$ as above. Replace $a,b$ by the equivalent cycles $a-∂u,b-∂v$. These now add to zero as chains. They form the image of a shared cycle under $i$.

At the *union*, sums of cycles clearly have zero connecting class. Conversely if $delta[z]=0$, then in a splitting $z=a+b$ we have $∂a=∂c$ for some chain $c$ of $C$. The revised split $(a-c)+(b+c)$ consists of cycles. Thus $[z]$ came from $j_*$. In degree zero all chains are cycles, so every class already comes from $j_*$.

At the *intersection*, $∂a$ bounds in $A$ and $-∂a$ bounds in $B$. Conversely if $[c]$ goes to zero under $i_*$, choose $a,b$ with $∂a=c$ and $∂b=-c$. The cycle $a+b$ has connecting class $[c]$. This completes the proof.

#worked[Reconstruct the circle][
  The two arcs have zero first homology. Exactness at $H_(1)(X)$ makes $delta$ injective. Its image is the kernel of
  $ H_(0)(C) arrow.r H_(0)(A) ⊕ H_(0)(B). $
  On component counts this map sends $(m,n)$ to $(m+n,-m-n)$. Its kernel consists of multiples of $(-1,1)$, the difference of the two points. Thus $H_(1)(X) ≅ ZZ$. The whole trip in the first picture maps to that generator.
]

== One dimension higher

Take a sphere divided into two closed hemispheres, with a triangulation that includes the equator. Each half contracts to a point. The intersection is a circle.

#plate[
  #image("../art/algebraic-topology-hemispheres.svg", width: 88%, alt: "Caps A and B meet along the equator C. With caps separated, arrows on their equators run in opposite directions.")
][Orient the two caps as parts of one oriented sphere. Their boundary circles have opposite signs. The connecting map remembers one of the two.]

The relevant part of the sequence is $0 arrow.r H_(2)(S^2) arrow.r^delta H_(1)(S^1) arrow.r 0$. Exactness makes $delta$ both injective and surjective. Thus the circle calculation gives $H_(2)(S^2) ≅ ZZ$. Joining two fillings of a common cycle has raised the dimension by one.

== Cut a torus twice

#plate[
  #image("../art/algebraic-topology-annuli.svg", width: 96%, alt: "The upper half B and lower half A of a torus square each have left and right sides identified. Both middle and outer horizontal seams become common circles.")
][Match opposite sides of the square. The two bands are annuli $A,B$. Their intersection consists of two blue circles. The black vertical trip crosses both.]

Slide vertically within each annulus to deformation retract it onto a horizontal circle. Both boundary circles map once around, preserving the rightward direction. In degrees one and zero the map from the two intersection circles into the pair of annuli is
$ i_*:(m,n) mapsto (m+n,-m-n). $
Use the same rightward direction for both circles. In each degree the kernel is a copy of $ZZ$ generated by their difference. In degree one the quotient of the target by the image is also $ZZ$, since $(u,v) mapsto u+v$ has exactly that image as kernel.

Exactness gives $H_2$ of the torus as the kernel in degree one. For $H_1$, the horizontal class contributes the quotient just found. The connecting map lands onto the kernel in degree zero. The black vertical trip gives a generator there, up to sign, since the part in one band has endpoints on different intersection circles.

Given any one-cycle, subtract a suitable multiple of the vertical class to make its connecting image zero. What remains is a multiple of the horizontal class by exactness. Applying $delta$ determines the vertical coefficient uniquely. The horizontal coefficient is unique in the infinite cyclic quotient. Thus $H_1 ≅ ZZ^2$.

== Check against a spanning tree

#plate[
  #image("../art/algebraic-topology-stations.svg", width: 93%, alt: "Four paths join p to q. The highlighted route uses the second path from p to q and the third from q back to p.")
][The top two paths make one wire circuit $A$. The bottom two form $B$. They meet only at $p,q$. The arrows mark a trip using both circuits.]

The shared vertices have zero $H_1$. Exactness therefore injects the two circuit classes together into $H_1$ of the union. They account for two independent cycles. The arrowed trip gives a third, with connecting class $[q]-[p]$ in the intersection. That difference generates the whole kernel on component counts. As for the torus, subtract a multiple of the crossing trip to reduce any class to the two circuit classes.

Check the rank another way. Eight edges and six vertices give $8-6+1=3$ independent graph cycles. Exactness tells us which two already belonged to the pieces and how the third appeared.

#practice[
+ In an exact sequence $0 arrow.r U arrow.r V arrow.r 0$, prove that the middle map is an isomorphism.
+ Two triangular disks meet along one whole edge and at no other points outside that edge. Find the first and second homology of the union.
+ Two connected contractible subcomplexes meet in three distinct vertices and nothing else. Compute the first homology of their union. Which vertex differences give generators?
+ For the torus decomposition, what happens to the connecting map if we call the upper piece $A$ instead? Explain the sign in the formula for $i$.
+ For finite subcomplexes prove $chi(X)=chi(A)+chi(B)-chi(C)$ by counting cells. Check the formula on the hemispheres and on the annuli.
][
+ Exactness at $U$ makes the kernel zero since the incoming map has zero image. Exactness at $V$ makes the image all of $V$ since the outgoing map is zero. Thus the map is injective and surjective.
+ In degree two $delta$ injects into first homology of the common edge, which is zero. In degree one it injects into $H_0$ of that edge, but the next map sends $m$ to $(m,-m)$ and has zero kernel. Thus both groups vanish.
+ The first homology injects onto the kernel of $(m,n,r) mapsto (m+n+r,-m-n-r)$. This is the group of triples summing to zero, with basis $(-1,1,0)$ and $(-1,0,1)$. They represent the second and third vertices minus the first. The group is $ZZ^2$.
+ The splitting changes from taking $[∂a]$ to $[∂b]=-[∂a]$. Thus the connecting map changes sign. In $i(c)=(c,-c)$ the opposite signs ensure $j i=0$ and record exactly how a shared contribution can move from one piece to the other.
+ The counts include each common simplex twice. Subtract once and take alternating sums. The hemispheres give $1+1-0=2$. The annuli give $0+0-0=0$ since both deformation retract to circles.
]

= Measure a cycle

Imagine that every directed road has a signed toll. Reversing a road negates the toll. Add the tolls along your route. When can you tell the total from just the starting and finishing stations? When can the total reveal that a loop surrounds a hole?

#plate[
  #image("../art/algebraic-topology-potentials.svg", width: 98%, alt: "Potentials one, four and six give edge tolls three, two and five. Replacing the direct toll five by seven breaks the agreement.")
][On the left the blue vertex values give every toll by taking the final value minus the initial one. On the right the two routes to the top disagree.]

On the left, going by the lower right corner costs $3+2=5$, the same as taking the single sloping edge. Writing each cost as a difference makes the intermediate values cancel along any trip. On the right the same two-edge route still costs five, while the direct route costs seven. The oriented trip around the face costs $5-7=-2$.

== From chains to measuring rules

Choose a field $F$, such as $QQ$ or $FF_2$. A *$k$-cochain* is a linear rule $lambda$ that assigns a value in $F$ to each $k$-chain. Linearity means it respects addition and multiplication by field elements. To specify it, give its value on every oriented basis simplex and extend by linearity. Write $C^k$ for this space of measuring rules.

A zero-cochain is a list of vertex values, often called a *potential*. A one-cochain gives a signed toll on each edge. The toll of a whole one-chain is the sum of the edge tolls weighted by their coefficients.

Define the *coboundary* of a cochain by
$ (d lambda)(c) = lambda(∂c). $
If $lambda$ measures $k$-chains, then $d lambda$ measures $(k+1)$-chains. For a vertex potential $h$ we have
$ (d h)([u,v])=h(v)-h(u). $
For an edge rule, $d lambda$ measures the total around each oriented face. Twice applying $d$ gives zero since $∂∂=0$.

A *cocycle* is a cochain satisfying $d lambda=0$. Equivalently it vanishes on all boundaries. A *coboundary* is a rule of the form $d h$. Every coboundary vanishes on every cycle, since $(d h)(z)=h(∂z)=0$ when $∂z=0$. This is the formal version of the cancellation along a closed toll route.

#plate[
  #image("../art/algebraic-topology-test.svg", width: 91%, alt: "The bottom edge costs one and each sloping edge costs zero. The first triangle is a wire and the second is filled.")
][The rule $1,0,0$ is a cocycle on the wire because no faces test it. The filled triangle supplies a test. Its boundary costs one, so the rule fails.]

#idea[Cohomology][
  Divide the space of $k$-cocycles by the subspace of $k$-coboundaries to get $H^(k)(K,F)$. The superscript distinguishes it from homology. Adding a coboundary leaves all measurements on cycles unchanged.
]

If a cocycle takes a nonzero value on a cycle, we have two conclusions at once. The cycle cannot be a boundary, and the cocycle cannot be a coboundary. This gives a short certificate for a hole, even in a mesh with thousands of faces.

== Detecting the hole of a frame

Take a square frame divided into eight triangles. Draw a cut from the opening to the outside, crossing edges cleanly and missing vertices. Give each edge its number of crossings modulo two.

#plate[
  #image("../art/algebraic-topology-crossing.svg", width: 99%, alt: "The top cut crosses ab, af and ef of a triangulated square annulus. The right cut crosses fg, bg and bc. The vertices b and f are highlighted.")
][Dots on the dashed cuts mark the three tested edges. On the right, the specially colored vertices $b,f$ will let us move the cut.]

The top cut tests $a b$, $a f$ and $e f$. Each triangle has zero or two of these marked edges. Thus the rule is a cocycle. It gives value one on the outer rim and also on the inner rim. Both rims therefore represent nonzero classes. Adding all eight faces gives the sum of those rims as boundary, so the two rims represent the same class.

Move the cut to the right. Now the marked edges are $b c$, $b g$ and $f g$. Let $h$ be one at $b$ and $f$, and zero at the other six vertices. Then $d h$ is one exactly on edges having one of their two ends in $lr({b,f})$. The shared edge $b f$ itself has both ends there and gets zero. The remaining six affected edges are exactly the two lists of three. Adding $d h$ to the top rule gives the right rule. They represent the same cohomology class.

#worked[How many tests could be independent?][
  The frame has eight vertices, sixteen edges and eight faces, giving $chi=0$. It is connected. No nonzero sum of faces has zero boundary, since each face contains its own edge on one of the two rims. Hence $b_0=1,b_2=0$ and $b_1=1$. A single nonzero test on $H_1$ should be enough to detect all its nonzero classes. We will prove this principle in general.
]

== The duality argument

The *dual* $V^*$ of a vector space $V$ is the vector space of linear maps from $V$ to the field. Evaluating a cocycle on a cycle gives a map
$ H^(k)(K,F) arrow.r (H_(k)(K,F))^*. $
This is well defined in both inputs. Changing the cycle by a boundary leaves the value alone since the rule is a cocycle. Changing the rule by a coboundary leaves it alone since the input is a cycle.

To prove surjectivity take any linear rule on homology classes. Use it to measure cycles by passing to their classes first. This gives a linear rule on $Z_k$, zero on boundaries. Extend it to all chains by extending a basis of cycles to one for chains and assigning zero on the added vectors. The extension is a cocycle because it still vanishes on boundaries.

For injectivity suppose $lambda$ measures zero on every cycle. For $k>0$ define a rule on $(k-1)$-boundaries by
$ h(∂c)=lambda(c). $
This makes sense because two choices of $c$ differ by a cycle. Extend $h$ linearly to all $(k-1)$-chains, again by extending a basis. Now $lambda=d h$ on every chain. For $k=0$ all zero-chains are cycles, so the original rule was already zero.

We have proved that evaluation is an isomorphism over a field. In a finite complex, homology and cohomology in the same degree therefore have equal dimension. The argument also works on singular chains using the general vector-space basis extension theorem.

#practice[
+ A graph has edges from $p$ to $q$, $q$ to $r$, and $p$ to $r$, with rational tolls $-2,5,3$. Find a potential taking value seven at $p$. Describe all other potentials producing these tolls.
+ Show that a zero-cocycle is constant on each connected component. Find the dimension of $H^0$ on a graph with four components.
+ For the frame, measure the cycle $a b f g h e a$ using both cuts. List the marked edges it crosses in each case.
+ Suppose a one-cochain on a connected graph vanishes on every cycle. Choose a root and define a potential directly by path sums. Prove that it is well defined and gives back the one-cochain.
+ A linear map on chains $f_(\#):C_(k)(X) arrow.r C_(k)(Y)$ in each degree commutes with $∂$. For a cochain $lambda$ on $Y$ define $f^* lambda$ on $X$ by measuring $f_(\#)c$ with $lambda$. Show that this *pullback* commutes with $d$. Which way does the induced cohomology map go?
][
+ Set $h(q)=7-2=5$ and $h(r)=5+5=10$. Then $10-7=3$ checks the direct edge. Add any common constant. Every solution arises this way because subtracting two solutions gives zero difference on every edge.
+ Zero differences propagate along paths. Each component has its own constant and there are no nonzero coboundaries in degree zero, giving dimension four.
+ The top cut detects only $a b$, the right cut only $f g$. Each measurement is one modulo two. Neither cut marks $b f$.
+ Set the root potential to zero. To define $h(v)$ sum the tolls along any path from the root to $v$. One path minus another with the same ends is a cycle and has zero toll. The resulting value is independent of the path. Appending the edge $u v$ to a path ending at $u$ proves its toll is $h(v)-h(u)$.
+ On a chain $c$ in $X$, $(d f^*lambda)(c)=lambda(f_(\#)∂c)=lambda(∂ f_(\#)c)=(f^* d lambda)(c)$. Thus cocycles and coboundaries pull back to cocycles and coboundaries. The induced map goes from cohomology of $Y$ to cohomology of $X$, reversing the direction on chains.
]

= Two measurements at once

These spaces have the same Betti numbers in every dimension. Could one be deformed into the other up to homotopy equivalence?

#plate[
  #image("../art/algebraic-topology-wedge.svg", width: 98%, alt: "A torus has a central opening. The comparison space is a sphere with two wire loops attached at the same point on its equator.")
][On the right, two circles and a sphere meet at just one common point. This union is called a wedge $S^2 ∨ S^1 ∨ S^1$.]

Use the field $FF_2$ throughout this lesson. The torus has one vertex, two loop edges and a face whose boundary counts vanish. Give the sphere a triangulation and attach two polygonal wire circles at one vertex. The two graph cycles are new and independent, and every triangle still lies on the sphere. Both spaces have Betti numbers $1,2,1$ and zero thereafter.

Our earlier word calculations suggest looking carefully at the two independent directions on the torus. Do they interact across a two-dimensional cycle? We will make this a question about multiplying two toll measurements.

== The cup product

Choose one total ordering of all the vertices in a finite simplicial complex. List the vertices of every simplex in increasing order. For a $p$-cochain $alpha$ and a $q$-cochain $beta$ define a $(p+q)$-cochain $alpha smile beta$. On one ordered $(p+q)$-simplex give it the value
$ alpha[v_0,dots,v_p] dot beta[v_p,dots,v_(p+q)]. $
Here $alpha[v_0,dots,v_p]$ means the result of applying $alpha$ to the indicated face. Multiply the two field values first, then extend the resulting values on simplices by linearity to chains.

#plate[
  #image("../art/algebraic-topology-cup.svg", width: 94%, alt: "Triangle 012 uses the value of alpha on directed edge 01 times the value of beta on directed edge 12.")
][For two one-cochains use the first edge and then the second, meeting at the middle vertex. The value is one only when both selected tolls are one.]

It is important to use the order consistently across the mesh. Two neighboring triangles then use exactly the same order on the edge they share. A separate local choice of the first corner in every triangle would lose that agreement.

== Why this measures classes

Over $FF_2$, where every minus sign is a plus, the product satisfies
$ d(alpha smile beta)=(d alpha) smile beta + alpha smile (d beta). $
To see the mechanism, start with $p=q=1$. Write $alpha_(i j)$ for $alpha[v_i,v_j]$, and similarly for $beta$. On the tetrahedron $[0,1,2,3]$ the four terms on the left are
$ alpha_(1 2) beta_(2 3) + alpha_(0 2) beta_(2 3)
  + alpha_(0 1) beta_(1 3) + alpha_(0 1) beta_(1 2). $
On the right we expand
$ (alpha_(1 2)+alpha_(0 2)+alpha_(0 1)) beta_(2 3) $
$ + alpha_(0 1)(beta_(2 3)+beta_(1 3)+beta_(1 2)). $
The extra term $alpha_(0 1) beta_(2 3)$ occurs twice and disappears.

For the general proof number the vertices from zero to $p+q+1$. In $d(alpha smile beta)$, deleting any of the vertices from zero through $p$ leaves a front face ending at vertex $p+1$. These are the terms of $(d alpha) smile beta$ except the one omitting $p+1$. Deleting any later vertex gives a back face starting at $p$. These are the terms of $alpha smile (d beta)$ except the one omitting $p$ in that back face. The two excepted terms agree, each measuring vertices zero through $p$ and separately $p+1$ through the end. In the sum they cancel. This proves the formula.

#idea[A product on cohomology][
  Two cocycles have a cocycle as product. If $d beta=0$, changing $alpha$ by $d h$ changes the product by $(d h) smile beta=d(h smile beta)$, a coboundary. The same reasoning applies to changing $beta$ with $alpha$ fixed and closed. We therefore obtain a product of cohomology classes.
]

== A calculation on nine vertices

Divide a square into nine little squares, give each the rising diagonal and identify opposite sides to make a torus. The repeated labels mark identical points. Define $alpha$ to be one on edges that cross from column 2 back to column 0, and $beta$ to be one on edges crossing from row 2 back to row 0. The row and column counts begin at zero. Give every unmarked edge value zero for that rule.

#plate[
  #image("../art/algebraic-topology-periodic.svg", width: 99%, alt: "A three-by-three grid is triangulated on rising diagonals. Alpha marks horizontal and diagonal edges in the final column, beta vertical and diagonal edges in the top row.")
][Each panel shows just one rule. The diagonal of the upper right cell has value one under both. It links vertex 8 to vertex 0.]

Each face has zero or two edges marked for $alpha$ and likewise for $beta$, so both are cocycles. Going once around the horizontal route through $0,1,2$ gives measurements $(1,0)$. The vertical loop through $0,3,6$ gives $(0,1)$. Their measurements are independent.

Let $Z$ be the sum of all eighteen triangles, a cycle because every edge occurs twice. To compute $(alpha smile beta)(Z)$ we need a triangle that contains marked edges for *both* rules. Such triangles occur only in the upper right square.

#plate[
  #image("../art/algebraic-topology-corner.svg", width: 91%, alt: "The cell with top corners 2 and 0 and bottom corners 8 and 6 is cut by diagonal 80. Triangle 028 scores one and triangle 068 scores zero.")
][Order the three numbers of each triangle separately. The displayed value in each half is the product on that triangle.]

For $[0,2,8]$ the first edge crosses the column seam and the next crosses the row seam, giving one. The order is reversed for $[0,6,8]$, giving zero. Hence $(alpha smile beta)(Z)=1$. A coboundary evaluates to zero on every cycle. We have found a nonzero product in degree two.

== What changes on the wedge?

Take any one-cocycle on the wedge. Restrict it to the sphere. Since the sphere has zero first homology, the duality argument gives zero first cohomology there. Thus this restriction is $d h$ for a vertex potential on the sphere. Extend $h$ to the added wire circles, keeping its value at the common point. Add the resulting coboundary to the original cocycle.

The revised cocycle is equivalent and vanishes on all the sphere’s edges, since two copies cancel. Every triangle belongs to the sphere. Its product with any other one-cocycle is now zero on every triangle. So *all* products of two degree-one classes vanish on the wedge.

== Why different products distinguish spaces

The same ordered-face formula defines a product on singular cochains using restrictions to the front and back of each singular simplex. The deletion calculation applies word for word. A continuous map carries those faces to the corresponding faces of the image simplex, so its pullback preserves products.

Restricting singular cochains to the ordered affine simplices of a triangulation also preserves the product. By the homology comparison theorem in Lesson 11 and the evaluation isomorphism in Lesson 14, this restriction induces an isomorphism on cohomology. Indeed evaluating a restricted rule on a simplicial cycle is exactly evaluating the original rule on the corresponding singular cycle. This accounts for the vertex order used in the calculation.

A homotopy equivalence acts by isomorphisms on homology. By evaluation, its pullback is the dual isomorphism on cohomology. As we just saw, this pullback preserves products. A nonzero product of two degree-one classes on the torus would correspond to a nonzero product on the wedge. That contradiction proves the spaces are not homotopy equivalent.

#practice[
+ In the nine-vertex torus, list every marked edge of the route $0,4,8,0$ under each rule. What two measurements does the route give?
+ Compute $(beta smile alpha)(Z)$ on the same torus. Which triangle makes the contribution? Does this product agree with $alpha smile beta$ on each individual face?
+ Show directly from the picture that $(alpha smile alpha)(Z)=0$. Explain why its cohomology class is zero.
+ Suppose a vertex cochain $h$ takes value one just at vertex 0 of a triangle $[0,1,2]$. Evaluate $h smile beta$ and $beta smile h$ on the edge $[0,1]$ if $beta[0,1]=1$. Is $h$ a cocycle?
+ Explain why the wire bouquet $S^1 ∨ S^1$ cannot have a nonzero product of degree-one classes. Give a second reason, involving only homology dimensions, that it differs from the torus.
][
+ The two rising diagonals from 0 to 4 and from 4 to 8 cross neither seam. The final diagonal from 8 to 0 crosses both and is marked for each rule. The totals are $(1,1)$.
+ Now $[0,6,8]$ contributes one because the vertical edge precedes the horizontal one. The other triangle gives zero. The value on the whole cycle is again one. The two individual face values have been exchanged, so the cochains themselves differ.
+ Only the last column can contribute. In the bottom two squares, the ordered triangles $[0,2,3]$, $[2,3,5]$, $[3,5,6]$ and $[5,6,8]$ each have two successive marked edges. The two top triangles each have just one marked edge among the first and second edges. Four contributions of one sum to zero in $FF_2$. The class of $Z$ generates the one-dimensional $H_2$, so the evaluation isomorphism makes this square zero in cohomology.
+ The first product uses $h[0] beta[0,1]=1$. The second uses $beta[0,1] h[1]=0$. The vertex cochain is not closed because $(d h)[0,1]=h[1]-h[0]=1$ over $FF_2$.
+ The graph has no two-simplices. Every degree-two cochain on it is zero, so a product landing there vanishes. Also its second Betti number is zero while that of the torus is one.
]

= Which holes persist?

An inspection robot records which pairs of stations can exchange a signal. Raising the power never removes a connection. At two successive settings the robot reports exactly two independent loops in its network. Did both loops survive the increase in power?

Here is its log. An edge appears at the indicated setting and remains forever. The seven gray edges are present from the beginning. There are no other edges.

#plate[
  #image("../art/algebraic-topology-schedule.svg", width: 99%, alt: "Bottom row 0,1,2,3 and top row 4,5,6,7. Bottom edges and four verticals appear at zero. Edges 45, 56, 67 appear at 1, 1, 2. Diagonals 05, 16, 27 appear at 2, 3, 4.")
][Numbers at vertices name the eight stations. Numbers near edge midpoints give arrival times. The letters name three cells.]

First, we must decide what the connections mean. Suppose any three mutually connected stations can replace a trip around their triangle by staying put. Then fill in a triangle the moment its last edge arrives. This is a rule of the model. Later we will test it against a physical coverage problem.

== Keep the maps between stages

A *filtration* is a growing family of spaces. Our five complexes satisfy
$ K_0 subset.eq K_1 subset.eq K_2 subset.eq K_3 subset.eq K_4. $
Use $FF_2$ throughout this lesson. At setting $i$ let $V_i=H_1 (K_i)$.

An edge cycle present at stage $i$ remains a cycle at any later stage $j$. A boundary stays a boundary because the faces witnessing this remain in the complex. Thus inclusion gives a well-defined linear map
$ f_(i j):V_i arrow.r V_j. $
Studying homology together with these maps is called *persistent homology*.

A cycle that used to represent a nonzero class can become a boundary. Its class then maps to zero. It stays zero under every later map since $f_(j k) f_(i j)=f_(i k)$ for $i lt.eq j lt.eq k$.

#plate[
  #image("../art/algebraic-topology-stages.svg", width: 99%, alt: "At zero the ladder lacks the top rail. At one A and B have closed rims. At two A fills and C closes. At three B fills. At four C fills.")
][Cover the later stages with your hand. At each step decide whether any previously surviving cycle has become a boundary.]

Call the four-edge rims $A,B,C$ from left to right. For example, when present, $B$ runs through $1,2,6,5,1$. Once its diagonal arrives the two triangles on either side add up to its rim. Their common diagonal occurs twice.

Why do the closed, unfilled rims give a basis? They are independent because each has its own top edge. Measuring just that edge defines a cocycle as long as the rim is unfilled. No triangle then uses the edge. The measurement is one on the chosen rim and zero on the others.

To prove we have enough classes, count dimensions. The network is always connected, so the edge boundary has rank $8-1=7$. Each triangle uses a top or bottom edge belonging to no other triangle. Thus the triangle boundaries are independent. For $E$ edges and $T$ triangles we get $dim V_i=E-7-T$.

#plate[
  #table(columns: 6,
    [Setting], [0], [1], [2], [3], [4],
    [Edges], [7], [9], [11], [12], [13],
    [Triangles], [0], [0], [2], [4], [6],
    [$dim V_i$], [0], [2], [2], [1], [0],
    [Basis rims], [none], [$A,B$], [$B,C$], [$C$], [none])
][The dimension agrees with the size of our independent list at every setting. A filled cell adds two triangles at the cost of one new diagonal.]

== Look inside the equal counts

From setting 1 to setting 2 the dimension stays two. But $A$ vanishes and $C$ appears. Write the coefficients in the order of the table. The successive maps from setting 1 to setting 3 act by
$ (a,b) mapsto (b,0), quad (b,c) mapsto c. $
The second map accepts any input in $V_2$. On the image of $V_1$ its output is always zero.

#idea[Persistent rank][
  Define $rho(i,j)=dim "image"(f_(i j))$ for $i lt.eq j$. It counts independent classes from stage $i$ that remain independent at stage $j$. In particular $rho(i,i)=dim V_i$ because $f_(i i)$ is the identity.
]

Here $rho(1,2)=rho(2,3)=1$ but $rho(1,3)=0$. The one direction that comes through the first map is exactly the one erased by the second.

#plate[
  #image("../art/algebraic-topology-bars.svg", width: 92%, alt: "Horizontal bars A from 1 up to 2, B from 1 up to 3, and C from 2 up to 4, each including its left endpoint only.")
][Read across for the life of a class and down for a basis at a particular setting. A hollow dot marks the first stage where that class is already gone.]

This is a *barcode*. Each bar carries a basis class along until it dies or we stop observing. Inclusion sends it to its next copy, or to zero at death.

Why does this work for any finite sequence of linear maps between finite-dimensional spaces? At the earliest nonzero stage choose a nonzero vector. Follow its images up to the last nonzero one. There, extend this image to a basis and take the linear rule reading its coefficient. Pull that rule back along the maps to our starting stage. Each rule reads one on its chosen vector. Thus each space on the bar splits into the vector’s line and the rule’s kernel.

Maps along the bar send kernels into kernels. Outside the bar keep the full spaces. The preceding space, if any, was zero, and the chosen line maps to zero if a stage follows. We have split off one bar. Repeat on the remaining spaces. Total dimension drops each time, proving the interval decomposition theorem.

== Recovering a barcode from ranks

A bar contributes one to $rho(i,j)$ if it spans both stages, zero otherwise. Do these ranks determine the bars?

To count bars born at $a$ surviving through $j$, for $1 lt.eq a lt.eq j$, subtract the count starting one stage earlier,
$ N(a,j)=rho(a,j)-rho(a-1,j). $
Put $N(0,j)=rho(0,j)$. Bars dying at $b>a$ survive through $b-1$ and disappear at $b$. Thus the number with interval $[a,b)$ is
$ N(a,b-1)-N(a,b). $
Here $N(a,4)$ counts bars born at $a$ still alive at the last observation.

#worked[Who survives from the first setting?][
  We get $N(1,1)=2$, $N(1,2)=1$ and $N(1,3)=0$. Taking differences gives one bar ending at 2 and one ending at 3. The ranks recover all intervals with multiplicity, without naming any rims.
]

== Does a triangle of signals cover the floor?

Three sensors at the vertices $p_1,p_2,p_3$ of an equilateral triangle of side 2 cover closed disks of radius $r$. Record an edge when two disks meet. At $r=1$ all edges appear and our model fills the triangle immediately. Its first homology is always zero.

#plate[
  #image("../art/algebraic-topology-disks.svg", width: 98%, alt: "Two equal-scale pictures of three disks centered at the corners of the same triangle. At radius 1.012 the disks intersect in pairs around a central gap. At radius 1.2 all three cover the center.")
][A coverage map records every reachable point. At the left setting, an insect can stand at the center and escape all three sensors.]

For $0 lt.eq r<1$ the union $U_r$ consists of three separate contractible disks.

The altitude of the triangle is $sqrt(2^2-1^2)=sqrt(3)$. Its center $g$ lies two thirds of the way from a vertex along that altitude. So each vertex is at distance #box[$R=2/sqrt(3)$] from $g$. Once $r gt.eq R$, all three disks contain $g$. A straight trip from any covered point to $g$ stays inside at least one disk. This contracts the entire union to $g$.

It remains to understand $1 lt.eq r<R$. Every point on a side is within distance one of an endpoint. Thus the whole perimeter is covered, while $g$ is missing. We claim that the union deformation retracts onto that perimeter.

#plate[
  #image("../art/algebraic-topology-nearest.svg", width: 88%, alt: "A ray from the missing center meets the bottom edge at y, then continues to the covered point x. Both lie in the disk at the right endpoint. The arrow slides x back to y.")
][On every ray from $g$ send a covered point $x$ to the point $y$ where the ray meets the triangle’s perimeter. The issue is whether the whole trip stays covered.]

Take a unit direction $u$. For $t>0$ the squared distance to vertex $p_i$ is
$ norm(g+t u-p_i)^2 = t^2+R^2-2t u dot (p_i-g). $
The closest vertex maximizes $u dot (p_i-g)$, which is independent of $t$. If there is a tie, choose either maximizing vertex. Every covered point on this ray belongs to the disk at the chosen vertex. In particular both $x$ and $y$ do. By convexity their joining segment lies in that disk.

The rule $x mapsto y$ is continuous. Sending each perimeter point to its unit direction from $g$ is a continuous bijection onto the circle. Its inverse is continuous since a closed subset of the compact perimeter has compact, hence closed, image in the circle. To find $y$, take the direction of $x$ and apply this inverse. This construction makes no choice at ties.

Moving $x$ linearly to $y$ now gives the promised deformation retraction. The problem from our opening lesson has returned with a new forbidden region at the center. We can drag each trip to the perimeter, yet a trip once around that perimeter still cannot contract.

== Which alarm should the robot trust?

The perimeter is a circle up to homeomorphism, so the union has one independent homology class in degree one. Its representative, the same perimeter at every intermediate radius, proves that inclusions carry this class forward. The physical map has one bar
$ [1,2/sqrt(3)). $
The network missed it completely. An engineer can repair the rule in this experiment. Insert each edge at the first pairwise contact, but insert the filled triangle only when one point belongs to all three disks. The last two problems ask you to check when this happens and how much patrol time is at stake.

#practice[
+ In the original network, track the class $A+B$ from setting 1 to settings 2 and 3. Which single-edge measurement detects its image at setting 2?
+ Suppose edge $[0,5]$ is delayed until setting 3. Determine the dimensions at all five stages and the revised bars. What is $rho(1,2)$ now?
+ Suppose instead that $[0,5]$ and $[4,5]$ appear together at setting 1. Does $A$ produce a bar? Explain what would go wrong if a program processed the edges one at a time and counted every intermediate stage.
+ Another network has $rho(2,4)=5$, $rho(1,4)=3$, $rho(2,5)=3$ and $rho(1,5)=2$. How many intervals are exactly $[2,5)$?
+ Find two different barcodes, each with two bars, that give dimensions $0,1,2,1,0$ at settings 0 through 4. Give a persistent rank that tells them apart.
+ For the three sensors prove that the disks have a common point only when $r gt.eq R$. Expand the sum of the three squared distances from any point $x$, using $sum_i (p_i-g)=0$.
+ Three new sensors make an equilateral triangle of side 12 meters. Their coverage radius starts at 5 meters and increases by half a meter per minute. Find the time interval during which the physical map has a hole. How early would a controller that declares full triangle coverage at the first three-way network connection sound its signal?
][
+ At the first change $A$ bounds the two new triangles, leaving $B$. The toll on $[5,6]$ is one on $B$ and zero on $C$, and no face yet uses that edge. At setting 3 the two triangles filling $B$ make the remaining class zero.
+ At setting 2 the new rim $C$ has closed and all three rims are still unfilled. At setting 3 both $A$ and $B$ fill. The dimensions are $0,2,3,1,0$. We get two copies of $[1,3)$ and one of $[2,4)$. Both independent classes from setting 1 reach setting 2, so the rank is two.
+ The instant its rim closes, $A$ already bounds two triangles. There is no stage where it is alive. Inserting the top edge first could produce a temporary loop in the computer’s ordering at a setting that never existed in the experiment.
+ Of the bars present at 4, exactly $5-3=2$ were born at 2. At 5 there are $3-2=1$ of this birth still alive. The difference gives one bar with precisely the requested interval.
+ Take $[1,3)$ and $[2,4)$, or $[1,4)$ and $[2,3)$. In each case the second bar starts at 2 and both are present then. Just one survives through 3. In the first list neither covers both positions, so #box[$rho(1,3)=0$]. In the second $rho(1,3)=1$ because the longer bar covers both.
+ Write $x-p_i=(x-g)-(p_i-g)$. Squaring and adding makes the cross term #box[$-2(x-g) dot sum_i (p_i-g)$] vanish. Since each $p_i$ is at distance $R$ from $g$, the mean square is $ 1/3 sum_(i=1)^3 norm(x-p_i)^2=norm(x-g)^2+R^2 gt.eq R^2. $ At least one squared distance must reach that mean. A common point needs all three distances at most $r$, forcing $r gt.eq R$. At that threshold $g$ itself works.
+ Scale all lengths by six. The bar in meters of radius is $[6,4 sqrt(3))$. For time $t$ in minutes, substitute the growing radius and solve $ 6 lt.eq 5+t/2 <4 sqrt(3) quad arrow.r.double quad 2 lt.eq t <8 sqrt(3)-10. $ Once the center is covered, every segment from the center to a perimeter point is covered, so the entire triangle is covered. Full coverage starts about $3.86$ minutes after the sensors switch on. The controller signals at minute 2, early by $8 sqrt(3)-12$, about $1.86$ minutes.
]
