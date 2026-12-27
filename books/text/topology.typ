#import "../press.typ": *
#show: course.with("topology", 16, 20, [Can one continuous sensor reading locate a bead on any track?])
#start[You can use sets, intervals, coordinates, functions, and the unit circle. You can follow a proof by contradiction.][You will compare spaces by building maps, prove that certain maps are impossible, and design a position sensor for a moving bead.]

= A track under a cover

A bead slides along a thin track hidden under a cover. A technician can block any one position with a pin. The bead must stay on the track, and it cannot cross the pin. Can you tell which track is under the cover?

#plate[
  #image("../art/topology-tracks.svg", width: 100%, alt: "A is straight, B is a bent arc, C is a ring and D has three arms. The marked pins sit inside both arcs, at the top of the ring and at the fork.")
][Imagine removing the marked point in each track. Count the pieces on which a bead can still travel.]

Try this before reading on. On which tracks could a single pin ever leave three pieces? On which would *every* pin leave just one? Take a moment to try an endpoint, even though none is marked.

The center of D leaves all three arms separate. On C the rest of the ring gives a route between any two remaining points. On A or B a pin in the middle leaves two pieces, but a pin at an endpoint leaves one. The pin test seems to detect a fork and a ring. It does surprisingly little to distinguish A from B.

We are treating each track as a set of positions with a rule about which motions are continuous. A corner can slow down a real bead. Here the bead is a point and has no speed limit. It may turn as sharply as it likes, provided it never jumps.

== A way to match whole tracks

Start with two straight tracks, the intervals $[0,1]$ and $[3,9]$. A point a quarter of the way along the first should go a quarter of the way along the second. The rule
$ f(t) = 3 + 6t $
does this for every fraction $t$. Its inverse $g(x) = (x-3)/6$ reads the fraction from the position. Both rules send small changes to small changes. A movie of a bead moving on one track becomes a movie on the other by converting each frame.

#idea[A homeomorphism][
  A *homeomorphism* is a one-to-one, onto map that is continuous and whose inverse is continuous. Spaces joined by such a map are *homeomorphic*. We will make the no-jump condition precise, including for spaces that have no ruler.
]

A one-to-one, or *injective*, function gives different outputs for different inputs. An onto, or *surjective*, function reaches every target point. Both properties together make a *bijection*. They guarantee an inverse exists. Continuity asks a further question about how the values fit together.

#worked[Turn a line into a roof][
  Take the bent track made of two straight segments from $(0,0)$ to $(1/2,1/2)$ to $(1,0)$. Its point with horizontal coordinate $t$ is
  $ p(t) = (t,min(t,1-t)). $
  At the peak the two height rules agree. Even better, changing $t$ by $h$ changes the height by at most $abs(h)$, including a move across the peak. You can see this by writing the height as $1/2-abs(t-1/2)$.

  Every position occurs exactly once. The inverse simply reads off the horizontal coordinate. Neither direction makes jumps, so we have a homeomorphism.
]

#plate[
  #image("../art/topology-bend.svg", width: 99%, alt: "Points at quarters of the unit interval rise vertically to two segments meeting above one half. The first quarter lands at height one quarter.")
][Each dot on the roof has a unique address on the line. The highlighted dot has address one quarter.]

A track can double back so that a vertical line hits it twice. Then this particular inverse fails. For a bent wire made of finitely many straight pieces with no self-intersections, try distance traveled from one end as the address.

#pagebreak(weak: true)
== Two kinds of argument

To prove two spaces match, give the map and verify its properties. To rule out every possible map, find a feature a homeomorphism must preserve. Such a feature is an *invariant*. A real length changes under $f$, but a travel route that avoids a pin becomes a travel route avoiding the matching pin. The inverse converts routes back. This is why the pin test is promising.

We still owe a proof that a route cannot slip from one side of a missing point to the other. That familiar fact takes us surprisingly deep into the structure of real numbers.

#worked[Which map failed?][
  Imagine bending a straight wire into a horseshoe with ends at $(-1,1)$ and $(1,1)$ and a flat base from $(-1,0)$ to $(1,0)$. Reading the height fails to give a unique address. Reading the horizontal coordinate also fails, since each upright contains many points with the same coordinate.

  Instead place the address $0$ at the left tip, $1$ at the left corner, $3$ at the right corner, and $4$ at the right tip. The formulas on the three pieces are $1-y$, $2+x$, and $3+y$, in travel order. At each corner the neighboring formulas agree. The inverse follows the same three pieces at unit speed. The failed coordinate tests taught us about those two maps. The new address settles the question about the tracks themselves.
]

#practice[
+ Find an increasing homeomorphism from $[-2,2]$ onto $[1,11]$. Write its inverse and check the endpoints.
+ A wire runs from $(0,0)$ to $(3,0)$ to $(3,2)$. Give a rule for its position after traveling $s$ units from the start. Explain how to recover $s$, even at the corner.
+ Can the rule $t mapsto t^2$ match $[-1,1]$ with $[0,1]$? Find a rule that does.
+ A figure eight consists of two rings sharing exactly one point. Give a pin experiment that distinguishes it from C. Would placing the pin at a point chosen without looking always work?
+ A rule sends $t in [0,1)$ to the point at angle $2 pi t$ on the unit circle. It assigns each point exactly once. Describe what happens to the address as a bead passes the point $(1,0)$ counterclockwise.
][
+ The input length is $4$ and the output length is $10$. Travel the fraction $(t+2)/4$ of the new length, giving $f(t)=1+2.5(t+2)$. This sends $-2$ to $1$ and $2$ to $11$. Divide $x-1$ by $2.5$ and subtract $2$ to get $f^(-1)(x)=0.4(x-1)-2$. Both rules are linear in the variable with a constant added, so both are continuous.
+ Use $(s,0)$ up to $s=3$, then $(3,s-3)$ up to $s=5$. Both formulas give $(3,0)$ at the turn. Everywhere on this wire $s=x+y$, so the inverse also works at the corner.
+ Squaring sends both $1$ and $-1$ to $1$. The rule $(t+1)/2$ increases from $0$ to $1$ with continuous inverse $x mapsto 2x-1$.
+ Remove the common point. The two remaining open arcs are separate, while C always leaves a single arc. Removing an ordinary point of the eight keeps both lobes joined at the common point. A single blind test may miss the junction.
+ Just before the crossing the address is near $1$. At the crossing it is $0$ and then slightly positive. This jump in the inverse is the price of choosing a first address on a ring.
]

= How close is close?

Two points can be a block apart on a map and a long walk apart on a street grid. Which distance should govern small changes? We will see how different rulers can agree on which motions are continuous.

#idea[A metric][
  A *metric* on a set $X$ assigns real numbers $d(p,q)$ to pairs of points. Distances are nonnegative and vanish exactly when $p=q$. They obey symmetry $d(p,q)=d(q,p)$ and the triangle inequality
  $ d(p,z) <= d(p,q)+d(q,z). $
  The last rule says that traveling via an extra stop cannot beat the direct distance measured in this metric.
]

On the plane let $a$ and $b$ be the absolute differences of the two coordinates. Ordinary Euclidean distance is $d_2=sqrt(a^2+b^2)$. Taxicab distance $d_1=a+b$ charges separately for horizontal and vertical motion. Maximum distance $d_infinity=max(a,b)$ measures the longer of the two changes. For the taxicab rule, add the ordinary triangle inequalities on the two axes. For the maximum rule, each coordinate change from $p$ to $z$ is at most the sum of the two maximum distances via $q$. Their maximum obeys the same bound.

== A test with room to spare

The *open ball* $B(p,r)$ consists of all $q$ with $d(p,q)<r$, where $r>0$. The strict sign gives room to move. A point at distance exactly $r$ fails the test.

#plate[
  #image("../art/topology-balls.svg", width: 100%, alt: "Three dashed boundaries surround the origin. The point (0.6, 0.6) lies inside the Euclidean disk and maximum-distance square and outside the taxicab diamond.")
][Unit balls at the origin. The point $q=(0.6,0.6)$ lies inside two of them. The dashed edges are excluded.]

Compute the three distances to $q$. They are $sqrt(0.72)$, $1.2$, and $0.6$. A circular ball and a diamond can disagree about a particular radius. Yet any of these balls contains a sufficiently small ball in each of the other metrics with the same center. Indeed,
$ d_infinity <= d_2 <= d_1 <= 2d_infinity. $
The middle inequality follows on squaring because $2a b>=0$. A ball of radius $r/2$ in even the most generous metric fits inside a ball of radius $r$ in the strictest.

A subset $U$ of a metric space is *open* if every $p in U$ has some radius $r>0$ with $B(p,r) subset.eq U$. The radius can depend on the point. The inequalities above show that all three plane metrics give the same open sets.

#worked[Why every open ball is open][
  Let $q$ be inside $B(p,r)$. Give $q$ its own allowance $s=r-d(p,q)$. It is positive. For any $z$ with $d(q,z)<s$, the triangle inequality gives
  $ d(p,z) <= d(p,q)+d(q,z) < d(p,q)+s=r. $
  So all of $B(q,s)$ stays inside the original ball. This works even for a metric whose balls look nothing like circles.
]

#plate[
  #image("../art/topology-room.svg", width: 97%, alt: "A ball about q fits inside the larger ball about p, with z inside the smaller ball. A length diagram divides radius r into distance from p to q and the remaining margin.")
][After reaching $q$, use the remaining margin for the step to $z$.]

== How small must a step be?

On the real line, $(0,1)$ is open. For $x$ in this interval take $r=min(x,1-x)$. An open ball of that radius misses both endpoints. No *single* positive radius works for every $x$, since $x$ can be as close to zero as we please. For $[0,1)$ even the pointwise test fails at $0$ because every ball there contains a negative number. The space around the set matters.

#pagebreak(weak: true)
#worked[A ruler that stops at one][
  An instrument reports the true distance on a line until its display reaches $1$. From then on it reports $1$. Does $d(x,y)=min(abs(x-y),1)$ still qualify as a metric?

  Symmetry and the zero test survive. In a detour, if either displayed leg equals $1$, the two displays together already cover any possible direct reading. If both are smaller than $1$, they report true distances and the usual triangle inequality works. This proves the remaining rule.

  Balls of radius $2$ are now the entire line. Balls of radius at most $1$ have exactly their old meaning. To test openness we may always shrink a working radius to one at most $1$. So precisely the same sets pass the open set test. Even the property of having a finite bound on all distances depends on the choice of ruler.
]

#practice[
+ At the origin in the plane, which open balls of radius $5$ contain $(3,-4)$ for the three metrics? Give each distance.
+ In the real line find the largest radius of an open ball about $2.9$ contained in $(1,3)$. Does that radius itself work?
+ Define $d(p,q)$ to be $1$ for distinct points and $0$ for equal points. Check the metric rules. Which sets are open?
+ A student proposes $d(x,y)=(x-y)^2$ as a distance on the line. Test the points $0,1,2$. Which rule fails?
+ On the plane show that the region $x+y>3$ is open by prescribing a taxicab radius. Explain why it is also Euclidean open.
][
+ The Euclidean distance is $5$, which misses the strict cutoff. The taxicab distance is $7$, also outside. The maximum distance is $4$, inside.
+ The right endpoint is only $0.1$ away. The radius $0.1$ works because the ball omits its own endpoints. Every larger ball contains $3$.
+ The only nonzero distance is positive and symmetric. If the destinations differ, a detour must have at least one leg of length $1$, so the triangle inequality holds. The ball of radius $1/2$ about $p$ contains only $p$. Every subset is open in this *discrete metric*.
+ The proposed direct distance from $0$ to $2$ is $4$ while the two legs through $1$ total $2$. This contradicts the triangle inequality.
+ At $(x,y)$ use $r=x+y-3$. A taxicab move of length less than $r$ reduces the sum by less than $r$, since the sum of the absolute changes bounds that reduction. A Euclidean ball of radius $r/2$ fits inside the taxicab ball by the metric inequalities.
]

= A geometry made of tests

A panel has two lights. At least one is on. Its state is $L$ for left only, $R$ for right only, or $D$ for both. The panel sends a pulse from each lit lamp, possibly after a long delay. You can wait for evidence that a lamp is on. Silence at a finite time gives no guarantee that it is off.

#plate[
  #image("../art/topology-switches.svg", width: 91%, alt: "Two overlapping regions contain L on the left, D in the intersection and R on the right.")
][The left pulse certifies $lr({L,D})$. Seeing both pulses certifies $lr({D})$.]

Which states can you recognize positively? In state $D$, both pulses eventually arrive, so the test for $D$ can succeed. In state $L$, a late right pulse could always overturn a guess of “left only.” This little example has a geometry. It specifies the sets for which a positive answer can be observed.

== Rules for combining tests

Tests for $U$ and $V$ give a test for “$U$ or $V$” by accepting either success. For “$U$ and $V$” wait for both. A finite checklist works the same way. The geometric abstraction allows any union, regardless of how many tests a physical panel could run.

#idea[Topology][
  A *topology* on $X$ is a collection $cal(T)$ of subsets of $X$, called open sets. It includes the empty set and $X$. Any union of members belongs to $cal(T)$, and every finite intersection of members belongs to $cal(T)$. Together $X$ and its topology form a *topological space*.
]

The panel gives exactly five open sets,
$ emptyset, quad {D}, quad {L,D}, quad {R,D}, quad X. $
The only two that are incomparable by inclusion are the two lamp tests. Their union is $X$ and their intersection is $lr({D})$. This checks the rules since combining nested sets gives one of them and there are only five distinct sets.

#worked[Why metric open sets pass the rules][
  There is nothing to check at a point of the empty set, and every ball stays in $X$. If $x$ belongs to a union of open sets, at least one member contains $x$. Use the ball that works there.

  If $x$ belongs to a finite intersection, choose a radius for each open set. The smallest of the finitely many positive radii is positive and works in all of them at once. An intersection with no conditions is $X$.
]

#plate[
  #image("../art/topology-shrink.svg", width: 93%, alt: "Open intervals of radius 1, one half, one third and one quarter are centered on the same marked zero.")
][The first four intervals $(-1/n,1/n)$ all contain zero. Every positive radius eventually sticks out.]

The common part of *all* these open intervals is $lr({0})$. For any $x!=0$, an integer $n>1/abs(x)$ gives an interval missing $x$. The singleton is not open in the usual line. This is precisely where the minimum-radius argument breaks down.

== A small vocabulary for a big topology

A *basis* is a family of open sets such that for each $x$ in each open $U$, a basis member $B$ fits between them, $x in B subset.eq U$. It follows that $U$ is a union of basis members. Conversely, a family of open sets forms a basis if each open set is a union of its members. Pick one of the sets in that union covering $x$.

Open balls form a basis in a metric space. The three panel tests $lr({L,D})$, $lr({R,D})$ and $lr({D})$ form a basis for the panel. Dropping the last test would leave us unable to build $lr({D})$ by unions alone.

== Can two points be kept apart?

A space is *Hausdorff* if each pair of distinct points lies in disjoint open sets, one around each point. A metric space always passes. For distance $a>0$ between the points take balls of radius $a/3$. A common point would allow a detour of length less than $2a/3$.

In the panel, every two nonempty opens contain $D$. No metric can have exactly these open sets. We now have a reason to develop topology without always carrying a ruler.

#worked[How many tests does a finite panel need?][
  Suppose every pair of states in a finite space can be separated by disjoint open sets. Fix a state $x$. For each other state $y$ choose an open set containing $x$ but missing $y$. Intersect them all. The list is finite, so the result is open, and the only surviving state is $x$.

  This works at every state. Every subset, being a union of singletons, is open. Thus a finite Hausdorff space is discrete. On an infinite space the intersection step might demand infinitely many tests. The ordinary real line separates each pair, yet a single point never has room for a ball.
]

#practice[
+ On $X={a,b,c}$ consider $emptyset,X,{a,b},{b,c}$. What is missing for a topology? Finish it with the fewest additions.
+ Check that all subsets of a set form a topology. Find a basis using sets of size one. What is the smallest topology on a nonempty set?
+ In the panel, list every open set containing $L$. Can you find an open set containing $D$ but missing $L$?
+ For a fixed point $p$ of a set $X$, take the empty set and all subsets containing $p$. Prove this is a topology. When is it Hausdorff?
+ Show that open intervals with rational endpoints form a basis for the usual real line. Use the fact that every interval of positive length contains a rational number.
][
+ Intersecting the two proper nonempty sets requires $lr({b})$. Adjoin it. Their union is already $X$, and all other pairs are nested. Repeated unions and intersections now stay on the list.
+ Every result of a union or intersection is still a subset. Each set is the union of its singletons, including the empty union for the empty set. The smallest topology has just $emptyset$ and $X$, since both are required and already satisfy the rules.
+ The opens are $lr({L,D})$ and $X$. The singleton $lr({D})$ works in the other direction. This asymmetry is possible because Hausdorff separation was never assumed.
+ Any union with a nonempty member contains $p$. An intersection of sets containing $p$ also contains it. An empty member makes the intersection empty. The whole set contains $p$. If $X$ has at least two points, any two nonempty opens meet at $p$, so separation fails. A one-point space passes vacuously.
+ For $x in U$ choose $r>0$ with $(x-r,x+r) subset.eq U$. Pick rationals $a$ between $x-r$ and $x$, and $b$ between $x$ and $x+r$. Then $x in (a,b) subset.eq U$, which is the basis requirement.
]

= Where is the boundary?

A bead is at the left endpoint of a track. A sensor detects positions less than $0.2$ units from the bead. Is its detection zone open? Name the space before answering.

#plate[
  #image("../art/topology-subspace.svg", width: 100%, alt: "The ball about zero extends to both sides on the real line. On the track only the part from zero inclusive to r exclusive remains.")
][For $0<r<1$ the ball shrinks from $(-r,r)$ to $[0,r)$ in the track $[0,1]$.]

#idea[Subspace topology][
  For a subset $Y$ of $X$, declare $V$ open in $Y$ when $V=Y inter U$ for some open $U$ of $X$. In a metric space this amounts to keeping only the points of each ball that lie in $Y$.
]

The rule respects arbitrary unions and finite intersections because intersecting with $Y$ distributes over unions and intersections. The bead's zone $[0,0.2)$ is open in its track. All positions close to the bead *that are possible on this track* remain detectable.

== Three questions at a point

A set is *closed* if its complement in the given space is open. A *neighborhood* of $x$ is a set containing an open set that contains $x$. To learn how $A$ sits in a space, ask the following questions at each $x$.

#plate[
  #table(columns: (31%, 69%), align: left,
    [*Membership*], [*Test using open neighborhoods of $x$*],
    [Interior of $A$], [Some neighborhood lies entirely in $A$.],
    [Closure of $A$], [Every neighborhood meets $A$.],
    [Boundary of $A$], [Every neighborhood meets both $A$ and its complement.],
  )
][At a boundary point the second test succeeds twice, once for each side.]

The interior is the union of all open sets inside $A$, so it is open. Outside the closure a point has an open neighborhood missing $A$. Every point of that neighborhood has the same escape, so the outside is open. Thus the closure $overline(A)$ is closed. It contains $A$, and any closed set $F$ containing $A$ also contains $overline(A)$, since $X without F$ is an open escape for every point outside $F$.

#worked[An endpoint changes jobs][
  Take $A=[0,1)$ in the real line. Its interior is $(0,1)$, its closure is $[0,1]$ and its boundary is $lr({0,1})$. The point $0$ belongs to $A$ while $1$ does not. Both have arbitrarily close points on each side of the membership test.

  Change the space to $Y=[0,2]$. Now the interior is $[0,1)$, the closure is still $[0,1]$ and only $1$ is on the boundary. At zero an open neighborhood in $Y$ can stay entirely in $A$.
]

== Approaching without arriving

A sequence $x_1,x_2,...$ *converges* to $x$ if every open neighborhood of $x$ contains all terms from some point on. In a metric space it suffices to check balls. In a Hausdorff space there is at most one limit. Otherwise two disjoint open neighborhoods of different limits would both have to contain every sufficiently late term.

#plate[
  #image("../art/topology-sequence.svg", width: 97%, alt: "The terms 1, one half, one third, one quarter and smaller reciprocals crowd toward an open circle at zero.")
][The set of terms $1/n$ has a missing point in its closure. No term is zero, but every ball about zero contains a tail.]

In any space the limit of a sequence in $A$ lies in $overline(A)$. In a metric space the converse also works. Given $x in overline(A)$, choose $x_n in A inter B(x,1/n)$ for every positive integer $n$. For any radius $r>0$, all indices $n>1/r$ give $x_n in B(x,r)$. So a sequence in $A$ witnesses each point of its closure.

A set with closure the entire space is *dense*. On the line the rationals are dense because every open interval contains one. To see why, for $(a,b)$ choose a positive integer $n$ with $n(b-a)>1$. The first integer $k$ strictly above $n a$ is less than $n b$, so $k/n$ fits.

#pagebreak(weak: true)
#worked[One point can be dense][
  On the lamp panel, every nonempty open set contains $D$. The singleton $lr({D})$ therefore has closure $X$. It is also open, so its interior is itself. The other two states form its boundary. At $L$, for example, every open neighborhood contains both $L$ and $D$.

  In a metric space a single point $p$ is always closed. A different point $q$ has the ball of radius $(d(p,q))/2$ missing $p$. This gives a second way to see why no metric describes the panel.
]

#practice[
+ Find the interior, closure and boundary of $(0,1] union {2}$ on the real line. Which boundary points belong to the set?
+ Give a nonempty proper subset of $lr({0} union [1,2])$ that is both open and closed in this subspace. Justify both claims.
+ Prove that $A={1/n: n=1,2,...}$ has closure $A union {0}$ in the line. Explain why there are no additional points.
+ What are the limits of the constant sequence $D,D,D,...$ in the two-lamp space? Use the neighborhood test.
+ Let $A$ be the rational numbers on the line. Show that every real number lies on its boundary. You may use that $sqrt(2)$ is irrational.
][
+ The interior is $(0,1)$ since no ball about $1$ or $2$ stays inside. The closure is $[0,1] union {2}$ because zero can be approached and every other outside point has a gap. The boundary is $lr({0,1,2})$, of which $1$ and $2$ belong to the set.
+ Choose $lr({0})$. Intersect the subspace with $(-1,1/2)$ to get this singleton, and with $(1/2,3)$ to get its complement. Both are open in the subspace.
+ The given terms and their limit belong to the closure. A negative point has a ball missing all terms. At $x>0$ outside $A$, all sufficiently late terms are below $x/2$. Shrink a radius of $x/2$ further to avoid the finitely many earlier terms, whose distances to $x$ are positive.
+ All three states are limits. Every open neighborhood of any of the three contains $D$, so it contains the whole sequence. This explains why the uniqueness proof used disjoint neighborhoods.
+ Every interval $(a,b)$ contains a rational. Also choose a rational $q$ in $(a-sqrt(2),b-sqrt(2))$. Then $q+sqrt(2)$ is an irrational in $(a,b)$, since subtracting $q$ from a rational would yield a rational. Each open neighborhood meets both sets.
]

= Pull a test backward

A sensor reports $y=x^2$. Its lamp turns on when $1<y<4$. To decide where to install the lamp along the input track, run the question backward. Which inputs pass the test?

#plate[
  #image("../art/topology-squared.svg", width: 95%, alt: "The output strip between heights 1 and 4 intersects both arms of the parabola. Vertical guides isolate input intervals from −2 to −1 and from 1 to 2, all endpoints excluded.")
][Choose the horizontal strip first. Drop the two highlighted parts of the curve to the input axis.]

The lamp is on exactly for $x in (-2,-1) union (1,2)$. This set of inputs is the *preimage* of $(1,4)$. For a map $f:X arrow.r Y$ and a subset $V$ of $Y$, write
$ f^(-1)(V) = {x in X : f(x) in V}. $
The symbol makes sense even when $f$ has no inverse function. A preimage can include many inputs that give the same output.

#idea[Continuity][
  A function $f:X arrow.r Y$ is *continuous* when the preimage of every open set of $Y$ is open in $X$. It suffices to check a basis of $Y$. Preimages take unions to unions, and unions of open sets are open.
]

Why should a test on the outputs tell us about small moves at the inputs? Suppose $f(x)$ passes some open test $V$. If $f^(-1)(V)$ is open, then there is a whole open neighborhood of $x$ whose images pass. Conversely, if each $x$ in that preimage has such a neighborhood, their union is exactly the preimage. This is a local description of the same condition.

== An error budget

In metric spaces we can specify the output test by an open ball of radius $epsilon>0$ around $f(x)$. An input neighborhood then contains a ball of some radius $delta>0$ around $x$. Thus continuity means that for every $x$ and every positive $epsilon$ we can find a positive $delta$ with
$ d_(X)(x,u)<delta quad ==> quad d_(Y)(f(x),f(u))<epsilon. $
Conversely, this condition works for every open output test by fitting a ball into it first.

#worked[Squaring at an arbitrary point][
  We have $abs(u^2-x^2)=abs(u-x)abs(u+x)$. The first factor is ours to control. To stop the second growing unexpectedly, insist on $abs(u-x)<1$. Then
  $ abs(u+x) <= abs(u-x) + 2 abs(x) < 1+2 abs(x). $
  Choose $delta=min(1,epsilon/(1+2 abs(x)))$. If $abs(u-x)<delta$, multiplication gives the required strict error bound. We have handled all open tests at every input, including zero.
]

The *image* of the open interval $(-1,1)$ under squaring is $[0,1)$, which fails to be open in the real line. Sending opens forward would impose a different condition.

== An inverse with a jump

Let $S^1$ be the unit circle in the plane. In turns, write $e(t)=(cos(2 pi t),sin(2 pi t))$. We use the familiar continuity of sine and cosine. A small change in each coordinate makes the maximum distance small, so $e$ is continuous. On $[0,1)$ it is also a bijection.

#plate[
  #image("../art/topology-wrap.svg", width: 99%, alt: "The highlighted interval from zero up to a wraps onto a short counterclockwise arc. An input near 1 lands close to the start from the clockwise side.")
][The image of $[0,a)$ includes the starting point and approaches it from just one side.]

For $0<a<1$, the set $[0,a)$ is open in $[0,1)$. Its image fails the neighborhood test at $(1,0)$ because points $e(t)$ with $t$ just below $1$ are arbitrarily close. That image is a preimage for the *inverse function*. Thus this continuous bijection fails to be a homeomorphism.

== Following a map by another map

If $f:X arrow.r Y$ and $g:Y arrow.r Z$ are continuous, then $g compose f$ is continuous. For an open $W$ in $Z$, pull it back in reverse order,
$ (g compose f)^(-1)(W)=f^(-1)(g^(-1)(W)). $
The inside is open in $Y$ and the result is open in $X$. We can now convert a whole route through a homeomorphism simply by composing the two functions.

#worked[An output with only two states][
  Suppose a detector on the real line reports “yes” exactly at points of an open set $U$. On the output set use only three open tests, the empty set, “yes” and the whole set. The detector is continuous because the only interesting preimage is $U$.

  If we also declare “no” open, the same detector has to pass another test. The complement of $U$ must be open too. Take $U=(0,infinity)$. The new test fails at zero. To judge continuity we need to know what counts as a neighborhood on *both* sides of a map.
]

#practice[
+ Find the preimages under squaring of $(-1,4)$ and of $(-3,0)$. Why does the first one include zero?
+ The function $h$ is $0$ for $x<0$ and $1$ for $x>=0$. Find one open set in the output line that proves discontinuity.
+ Show that the projection $(x,y) mapsto x$ is continuous for Euclidean distance using an explicit $delta$. Use it to finish the inverse check for the roof in Lesson 1.
+ Which functions from a discrete space into any space are continuous? Which functions in the other direction are continuous if the domain is the two-lamp space and the target is discrete?
+ Prove that if $x_n$ converges to $x$ and $f$ is continuous, then $f(x_n)$ converges to $f(x)$. Use this to give a second proof that the address on the ring jumps.
][
+ They are $(-2,2)$ and $emptyset$. Every square is nonnegative, so zero passes the first test and every input fails the second.
+ The preimage of $(1/2,3/2)$ is $[0,infinity)$. At zero every open interval reaches into the negative half-line, so the preimage fails to be open.
+ A horizontal change is at most the Euclidean distance. Take $delta=epsilon$. Keeping only points on the roof preserves this estimate, and reading the horizontal coordinate is exactly the inverse.
+ All maps out of a discrete space work since every subset there is open. Only constants from the panel to a discrete target work. Two distinct values would have disjoint nonempty open preimages of their singletons, whereas all nonempty panel opens contain $D$. A constant map pulls back any set to the whole space or the empty set.
+ An open neighborhood $V$ of $f(x)$ pulls back to an open neighborhood of $x$. It contains all sufficiently late $x_n$, giving the desired tail in $V$. Now $e(1-1/n)$ approaches $e(1)=e(0)$, but the addresses $1-1/n$ never enter $[0,1/2)$ once $n>=2$. They fail to converge to the address zero.
]

= What keeps a track in one piece?

Imagine coloring a track with two colors. Your rule requires every point to have an open neighborhood of its own color. Could you use both colors on an interval? At a change of color there seems to be nowhere to put the transition point. We need to prove that a transition would have to occur somewhere.

#idea[Connectedness][
  A *separation* of a space $X$ is a pair of disjoint nonempty open sets whose union is $X$. A space is *connected* if it has no separation. Either piece of a separation is also closed because its complement is open.
]

For example, $RR without {0}$ splits into negative and positive halves. The two-lamp space is connected because its nonempty opens all overlap.

== A proof that uses the real line

We use the least upper bound property of the reals. Any nonempty set bounded above has a smallest upper bound, called its *supremum*. The bound may be missing from the set. For instance the supremum of $(0,1)$ is $1$. Points of the set come arbitrarily close to the bound, since otherwise a smaller bound would do.

#worked[Every real interval is connected][
  Suppose an interval splits into open red and blue pieces. Choose two points of different colors. Call the left one $a$ and its color red, the right one $b$ and its color blue. The interval contains all of $[a,b]$.

  Let $s$ be the supremum of the red points in $[a,b]$. This set contains $a$ and is bounded by $b$, so $a<=s<=b$. The point $s$ cannot be blue. A blue neighborhood would force a gap between $s$ and all the red points, contradicting the supremum property.

  Thus $s$ is red. Since $b$ is blue we have $s<b$. A red neighborhood of $s$ then supplies a red point just to its right within $[a,b]$, exceeding the upper bound. Both colors have led to contradictions.
]

This proof locates the change even if the colors try to alternate infinitely often. A line with a gap can defeat the argument because $s$ might lie in the gap.

#pagebreak(weak: true)
== Transporting connectedness

A continuous image of a connected space is connected. Indeed, a separation of the image would pull back to disjoint nonempty open pieces covering the domain. Here we use the subspace topology on the image. If $V=f(X) inter U$ for open $U$, its preimage is simply $f^(-1)(U)$.

#plate[
  #image("../art/topology-crossing.svg", width: 95%, alt: "A curve from a to b starts below height c and ends above it. An intermediate input t is marked where the curve crosses that level.")
][A continuous real output cannot pass from below $c$ to above $c$ while skipping $c$.]

A connected subset of the line contains every number between any two of its points. A missing intermediate number would separate it into points below and above that number. Therefore a continuous real function on an interval takes every intermediate value. This is the *intermediate value theorem*.

== Travel routes and pins

A *path* from $p$ to $q$ in $X$ is a continuous $gamma:[0,1] arrow.r X$ with $gamma(0)=p$ and $gamma(1)=q$. A space is *path connected* when every pair can be joined. Such a space is connected because a path between opposite pieces of a separation would have a disconnected image. For ruling out a path it is often enough to find a separation.

#plate[
  #image("../art/topology-pins.svg", width: 100%, alt: "Removing an interior point splits the interval into two pieces. An open ring remains in one piece, while removing the fork's junction separates all three arms.")
][The missing points leave different numbers of pieces reachable by paths.]

The points reachable from a given point form its *path component*. You can reverse a path and you can concatenate two paths with a matching endpoint by giving each half the time. The combined map is continuous even at the join. For any open test at the join, the first path passes near its end and the second near its start, so a whole time interval passes.

#worked[Finish the pin test][
  A pin inside an interval leaves two intervals. Each has straight paths, while the intermediate value theorem prevents travel between them. A pinned circle is a continuous image of $(0,1)$ under $e$, after rotating the missing point to $(1,0)$. Any two remaining points can be joined by following the parameter interval between their addresses.

  At the fork's center a pin leaves three arms. Each arm is open in the remaining track, since a small ball at any point misses the other arms. Its complement is open for the same reason. So no path crosses between arms.

  A homeomorphism restricts to a homeomorphism after deleting matching points, using the subspace rule. It and its inverse carry paths to paths. Thus the number of path components after deletion really does distinguish all three track types.
]

#practice[
+ Give a separation of the rational numbers using $sqrt(2)$. Why does the same cut fail on the whole line?
+ Prove that every continuous $f:[0,1] arrow.r [0,1]$ has a fixed point, a number $x$ for which $f(x)=x$. Consider $f(x)-x$.
+ Two disks in the plane touch at a single point included in both. Show their union is path connected. What happens when you remove the touching point?
+ A ring and a straight tail share just the tail's endpoint. Which single points, if removed, leave exactly two path components? Use this to distinguish the shape from a straight track.
+ Prove that the union of two connected subspaces that share a point is connected, without assuming paths exist.
][
+ Intersect the rational numbers with $(-infinity,sqrt(2))$ and $(sqrt(2),infinity)$. They are disjoint open pieces, both nonempty. Together they cover the rationals because $sqrt(2)$ is irrational. On the line the point $sqrt(2)$ would be left uncolored.
+ The continuous difference is nonnegative at $0$ and nonpositive at $1$. If either endpoint gives zero we are done. Otherwise zero is intermediate and is attained somewhere between them.
+ Join a point to the touching point by a straight segment in its disk, then follow a segment in the other disk. Removing the contact leaves the two pieces on opposite sides of the common tangent line. Each is still path connected by segments through its center, so there are exactly two path components.
+ Deleting an interior tail point separates the outer fragment from the rest. Deleting the junction leaves an open arc and the remaining tail. Any other deletion leaves one path component. A straight closed interval has exactly two points whose deletion leaves one component, whereas here every ordinary ring point does so.
+ In a separation of the union, each connected subspace must lie entirely in one piece. Otherwise intersecting it with the pieces gives a separation in its own topology. The shared point forces both into the same piece, leaving the other empty.
]

= How many sensors suffice?

Five sensors watch the unit track. Each works on an open zone in the track, so a detected bead has a little room to move without leaving that zone. Which sensors could you unplug while keeping every possible position under observation?

#plate[
  #image("../art/topology-subcover.svg", width: 100%, alt: "A covers zero and overlaps B near 0.25. B overlaps D near 0.65, and D reaches 1. C and E lie inside B and D respectively.")
][A solid dot includes an endpoint. A hollow dot leaves it out. Try following the coverage from left to right.]

You need A and D for the endpoints. B overlaps each of them and covers the gap. C and E are dispensable. Now imagine an infinite supply of different sensors. If all of them together cover every position, must some *finite* selection already do the job?

#idea[Compactness][
  An *open cover* of $X$ is a family of open sets whose union is $X$. A *subcover* is a selection from that family that still covers $X$. A space is *compact* if every open cover has a finite subcover.
]

You may choose only from the offered zones. If you could replace them by an entirely new sensor covering $X$, every space would pass. The question also differs from finding a fixed number of sensors that works for all possible covers.

#pagebreak(weak: true)
#worked[A missing endpoint defeats the guarantee][
  On $(0,1]$ offer the zones $(1/n,1]$ for integers $n>=2$. Each is open in the track, and each $x>0$ belongs to one by choosing $n>1/x$.

  In a finite selection the largest index $N$ gives the biggest zone. Even that zone misses $1/N$. This one open cover proves the space is not compact. Adding the missing endpoint changes which families count as covers.
]

== Why the closed interval passes

Suppose an open cover of $[0,1]$ has no finite subcover. Call a closed subinterval difficult if no finite selection from this cover covers that subinterval. Bisect the track. At least one closed half is difficult. If both were easy, combining the two finite selections would cover the whole track. Keep a difficult half and repeat.

#plate[
  #image("../art/topology-bisect.svg", width: 97%, alt: "Starting with the closed unit interval, the highlighted halves alternate right, left, right and left. A vertical line at p meets all five intervals.")
][One possible sequence of retained halves. Each contains the point $p$ determined by the entire sequence.]

We obtain nested intervals $I_n=[a_n,b_n]$ of lengths $2^(-n)$, starting with $I_0=[0,1]$. Put $p=sup{a_n:n>=0}$. Every $b_n$ is an upper bound for *all* the left endpoints. Earlier left endpoints are no larger than $a_n$, and later ones belong to $I_n$. Thus $a_n<=p<=b_n$ for every $n$.

Some zone $U$ of the cover contains $p$. Since $U$ is open in the track, all track points within some radius $r>0$ of $p$ lie in $U$. Choose $n$ with $2^(-n)<r$. Every point of $I_n$ lies within that radius, so this one zone covers a difficult interval. The contradiction proves compactness. The same argument works for every closed bounded real interval.

== How to carry compactness

If $f$ is continuous on compact $X$, then $f(X)$ is compact. Pull an open cover of the image back to $X$, choose finitely many preimages covering $X$, and return to the corresponding sets in the image. Every image point is hit, so those sets cover.

A closed subspace $F$ of compact $X$ is compact. Write its covering sets as $F inter U_i$ with $U_i$ open in $X$. Add the open complement of $F$ to the $U_i$ to cover $X$. Take a finite subcover and discard the complement. Restrict what remains to $F$.

#worked[Compact sets in Hausdorff spaces are closed][
  Fix $p$ outside a compact subset $K$. For every $x in K$ choose disjoint open neighborhoods $U_x$ of $x$ and $V_x$ of $p$. The $U_x$ cover $K$, so finitely many suffice.

  Intersect the corresponding finitely many $V_x$. This gives an open neighborhood of $p$ missing every selected $U_x$, hence all of $K$. The complement is open. Finiteness mattered because an infinite intersection could lose openness.
]

Now a continuous bijection from a compact space to a Hausdorff space is automatically a homeomorphism. A closed input set is compact, its image is compact, and that image is closed. The inverse therefore pulls closed sets back to closed sets. Taking complements proves continuity. This shortcut will let us certify rather complicated gluings.

#practice[
+ Cover the real line by the intervals $(-n,n)$ for positive integers $n$. Why does this disprove compactness? Adapt the argument to show that every compact subset of the line is bounded.
+ Prove that a discrete space is compact precisely when it is finite.
+ Use the interval cover argument to show that $S^1$ is compact. Which domain makes the map $e(t)$ useful here?
+ A continuous function $f$ on a nonempty compact space takes real values. Prove that it attains a maximum. Explain where closedness enters.
+ Show that $K={0} union {1/n:n>=1}$ is compact directly from any open cover, without using compactness of a closed interval.
][
+ Any finite selection with largest index $N$ misses $N$ and everything larger. On a compact subset the restrictions of these intervals must have a finite subcover, so one sufficiently large interval contains the subset. The empty set is bounded too.
+ In a finite space choose one covering set for each point. In an infinite discrete space the open singleton cover has no finite subcover, since a finite selection covers only finitely many points.
+ Use $e$ on $[0,1]$, with both endpoints present. The map is continuous and its image is the whole circle. A repeated value is harmless for the compact image argument.
+ The image is nonempty and compact, hence bounded and closed on the line. Its supremum is in its closure by the least upper bound property. Closedness puts the supremum in the actual image, so some input realizes it.
+ Choose a covering set containing $0$. It contains all sufficiently late terms $1/n$ by convergence. Only finitely many terms can remain, so add one covering set for each of them.
]

= Two controls at once

Two sliders control a camera. One chooses a horizontal position, the other a vertical position. An operator specifies acceptable settings by two open ranges. A pair passes when both readings pass. What if the acceptable region is a disk?

#plate[
  #image("../art/topology-product.svg", width: 100%, alt: "The first pair of open axis ranges forms a shaded rectangle. On the right a point inside a disk has a smaller rectangle around it lying entirely in the disk.")
][Each point inside a disk has room for a smaller open rectangle around it.]

#idea[Product topology][
  The product $X times Y$ consists of pairs $(x,y)$ with $x in X$, $y in Y$. Its open sets are unions of rectangles $U times V$ with both factors open.
]

Rectangles cover the product. To intersect two rectangles, intersect the horizontal ranges and the vertical ranges separately. This verifies that unions of rectangles form a topology. On $RR times RR$ every point inside an open rectangle admits a small open square, and every open square is a rectangle. Maximum-distance balls are such squares. So this construction recovers the familiar plane topology.

== How to check a pair of functions

The projection $pi_(1)(x,y)=x$ is continuous because the preimage of $U$ is $U times Y$. Likewise for the second projection. Let $h(z)=(f(z),g(z))$. If $h$ is continuous, compose with the projections to see that $f$ and $g$ are continuous. Conversely, if both are continuous, then
$ h^(-1)(U times V) = f^(-1)(U) inter g^(-1)(V) $
is open. Rectangles are a basis, so $h$ is continuous.

#worked[A camera with two turning joints][
  A rotating base has a setting in $S^1$. A second joint can turn independently all the way around, so its setting also lies in $S^1$. The space of settings is $S^1 times S^1$, a *torus*.

  From $(e(a),e(b))$ to $(e(c),e(d))$ one possible motion at time $t in [0,1]$ is
  $ ( e((1-t)a+t c), e((1-t)b+t d) ). $
  The two coordinates are continuous, so this is a path. We can choose addresses separately for the two endpoints even though one continuous address rule on the entire ring is impossible.
]

This proof also shows that a product of path connected spaces is path connected. Move along a chosen path in each coordinate at the same time. No distances or angles are required.

== Why a compact partner helps

Does compactness also pass to a product? Start with an open cover of $X times Y$ for compact $X$ and $Y$. Fix one $x$ and consider the vertical slice $lr({x}) times Y$. Around each point $(x,y)$ choose an open rectangle lying inside a member of the cover.

#plate[
  #image("../art/topology-tube.svg", width: 97%, alt: "Four overlapping open rectangles cover the full vertical slice at x. Their horizontal intervals overlap in a narrow band that spans the height of the product.")
][The vertical line fits inside four rectangles. Their common horizontal range gives the shaded strip.]

The vertical ranges of these rectangles cover $Y$. By compactness choose finitely many. Intersect their horizontal ranges to obtain an open set $U_x$ containing $x$.

#pagebreak(weak: true)
#worked[Check the whole strip][
  Take any $(u,v)$ with $u in U_x$. Some selected vertical range contains $v$. Its paired horizontal range contains $u$ since $u$ belongs to *all* the selected horizontal ranges. So the chosen rectangles cover $U_x times Y$. The finitely many original cover members containing them do too.
]

As $x$ varies, the sets $U_x$ cover $X$. Compactness of $X$ gives finitely many strips. Each needs only finitely many members of the given cover. Combining the selections proves compactness of the product.

== A practical test in ordinary space

A closed bounded subset of $RR^2$ fits in a large closed square. That square is compact by the product proof. The subset is closed in it and hence compact. Conversely a compact subset is closed since the plane is Hausdorff. Its two projections are compact and hence bounded, so it lies in some large square. Repeating the product argument gives the same criterion in any finite-dimensional Euclidean space. This is the *Heine–Borel theorem*.

The qualification about the space matters. An infinite discrete set with all distinct points one unit apart is closed in itself and bounded, yet its singleton cover defeats compactness.

#practice[
+ Find an explicit open rectangle around $(1,2)$ contained in $x^2+y^2<6$. Give a numerical check for every point of the rectangle.
+ Show that the projection onto $X$ maps open sets in $X times Y$ to open sets of $X$. Does it always map closed sets to closed sets? Try the curve $x y=1$ in the plane.
+ Prove the torus of camera settings is compact. Explain why a pair of positions always has disjoint neighborhoods if the positions differ.
+ A continuous function on the closed unit disk records temperature. Why must there be a hottest point? Give a continuous counterexample on the open disk.
+ Suppose $K$ is compact, and $W$ is open in $X times K$ and contains $lr({p}) times K$. Prove that some open $U$ containing $p$ satisfies $U times K subset.eq W$. Use this to prove that projecting a closed subset of $X times K$ onto $X$ gives a closed set.
][
+ Take $(0.9,1.1) times (1.9,2.1)$. The sum of squares is less than $1.1^2+2.1^2=5.62$, which is safely below $6$.
+ A nonempty open rectangle projects onto its open first factor. Projection respects unions and an empty rectangle has empty image. The set $x y=1$ is closed as the preimage of $lr({1})$ under continuous multiplication. Its projection consists of all nonzero real numbers, missing the limit $0$.
+ Each circle is compact, so their product is compact. Distinct pairs differ in some coordinate. Separate the two values there by disjoint open sets in the circle and pull those sets back by the projection.
+ The closed disk is closed and bounded, hence compact. A continuous real output attains a maximum there. On the open disk $f(x,y)=x^2+y^2$ approaches $1$ along a radius but always stays below $1$.
+ Fit a rectangle inside $W$ around each point of the slice, use compactness of $K$ to choose finitely many vertical ranges, and intersect the corresponding horizontal ranges as in the strip proof. Now if $p$ lies outside the projection of a closed set, its whole slice belongs to the open complement. The resulting $U$ misses the projection. The complement of the projection is therefore open, making the projection closed.
]

= What happens at the seam?

Take the closed interval $I=[0,1]$ and declare its endpoints to be the same position. This time we keep both endpoints in the material we start from. Which portions of the material become open neighborhoods of the new seam?

#plate[
  #image("../art/topology-glued.svg", width: 100%, alt: "The two end neighborhoods, each with its inner endpoint excluded, join into one open arc containing the seam P on the circle.")
][A short open arc about $P$ pulls back to $[0,a) union (1-a,1]$ for $0<a<1/2$.]

Points approaching $0$ from the right and points approaching $1$ from the left both approach the same position. Looking at just one end would lose half of the new neighborhood.

== Build a space from a rule

An *equivalence relation* tells us which points count as the same. It is reflexive, symmetric and transitive. Each point counts as itself, reversing a match is allowed, and a chain of matches counts as a match. These rules partition the original set into *classes*. In our example there is one class $lr({0,1})$ and every other class contains a single point.

#idea[Quotient topology][
  Let $Q$ be the set of classes and $q:X arrow.r Q$ send a point to its class. Declare $V$ open in $Q$ exactly when $q^(-1)(V)$ is open in $X$. This is the *quotient topology*. Preimages respect unions and intersections, so the topology rules hold.
]

The projection $q$ is continuous by construction. To work in the other direction, suppose a continuous function $f:X arrow.r Y$ takes the same value on each entire class. We can define $g:Q arrow.r Y$ by $g(q(x))=f(x)$. Different representatives of a class give the same answer, so the formula is well defined.

#worked[Why the new function is continuous][
  For any open $U$ in $Y$, pull the proposed test $g^(-1)(U)$ back to $X$. The result is
  $ q^(-1)(g^(-1)(U))=(g compose q)^(-1)(U)=f^(-1)(U). $
  The right side is open by continuity of $f$. The quotient rule now says $g^(-1)(U)$ is open. This is often called the *quotient property*. It saves checking each seam by hand.
]

Apply the argument to $e(t)=(cos(2 pi t),sin(2 pi t))$ on $I$. The only distinct points it identifies are the endpoints. The induced map from $Q$ to $S^1$ is therefore one-to-one and onto. The space $Q$ is compact as the image of $I$ under $q$, and the circle is Hausdorff. Our compactness shortcut proves the induced map is a homeomorphism. The closed interval with its ends identified really does give the circle with its usual open sets.

== A whole edge at once

Glue the left and right edges of $I times I$ by identifying $(0,s)$ with $(1,s)$ for every height $s$. Keep all other points separate.

#plate[
  #image("../art/topology-cylinder.svg", width: 100%, alt: "Both vertical edges carry upward arrows. Their points at the same height coincide at the cylinder seam, and the horizontal line through them closes into a ring.")
][The paired arrows point the same way. Each horizontal row closes up, while the two horizontal edges remain two distinct rings.]

The map $(t,s) mapsto (e(t),s)$ onto $S^1 times I$ is continuous by the pair test. Equality of outputs means equal heights and equal positions on the ring, exactly our chosen identifications. The quotient property supplies a continuous bijection from the glued square. The square is compact, and the target is Hausdorff by separation in a differing coordinate. Thus the glued space is a cylinder.

#pagebreak(weak: true)
#worked[Can a painted pattern survive gluing?][
  A real-valued paint intensity $f(t,s)=s+t$ gives $s$ and $s+1$ at paired points. It assigns two intensities to one seam point and fails before continuity even enters the question.

  The design $f(t,s)=s+t(1-t)$ takes value $s$ on both edges. It is continuous on the square and hence induces a continuous design on the cylinder. The slope may change at the seam. Continuity asks that values fit together.
]

== Give the edge a half twist

Now pair $(0,s)$ with $(1,1-s)$. A paper strip rolled with this reversal forms a *Möbius band*. The old height pattern $f(t,s)=s$ breaks at the new seam. It asks the same point to have both height zero and height one at a pair of corners.

Try instead $f(t,s)=(2t-1)(2s-1)$. At $(0,s)$ the value is $1-2s$. At $(1,1-s)$ the value is also $1-2s$. The quotient property proves continuity across the twist. Following the bottom edge now leads to the top edge, and both together form a single boundary circuit. We have changed the global shape by changing only a matching rule.

#practice[
+ In the glued interval, the set $[0,1/4)$ is open before gluing. Is its image open? Compute the entire preimage of that image.
+ Decide whether each function on $I$ gives a continuous function on the glued circle. Test $t^2$, $sin(pi t)$ and $abs(t-1/2)$.
+ Glue both pairs of opposite edges of a square with equal coordinates matched. How many corner classes are there? Exhibit a homeomorphism of the quotient with the torus.
+ Suppose $X$ is compact and $f:X arrow.r Y$ is continuous onto Hausdorff $Y$. Identify points exactly when their outputs agree. Prove the quotient is homeomorphic to $Y$.
+ In $[0,1]$ collapse the entire interval $[0,1/3]$ to a single point. Determine the resulting space by writing down a continuous function with exactly these identifications.
][
+ The preimage is $[0,1/4) union {1}$ because the class of $0$ also contains $1$. No relative neighborhood of $1$ fits inside this set. Thus the image is not open.
+ All three are continuous on $I$. The squared values at the ends differ, so the first fails. The sine values are both zero and the absolute values are both $1/2$. These two pass the quotient test.
+ All four corners become one class by following two edge matches. The map $(t,s) mapsto (e(t),e(s))$ hits every torus point. Two inputs give the same output precisely when each coordinate is equal or paired at its endpoints. This gives the required continuous bijection on classes, and compactness of the quotient and Hausdorff separation of the torus give the inverse continuity.
+ The induced map is continuous by the quotient property. It is onto because $f$ is, and injective because equal outputs define the classes. The quotient is a continuous image of compact $X$, so the compact-to-Hausdorff argument finishes the proof.
+ Use $f(t)=max(0,(3t-1)/2)$. It is continuous, constant on the chosen interval and strictly increasing from $0$ to $1$ afterward. It maps onto $[0,1]$, so the preceding argument identifies the quotient with another closed interval.
]

= One margin for the whole trip

A bead travels the interval $[0,1]$. Three cameras have open viewing zones A, B and C. The operator must choose a camera from a reported position. Can one positive error tolerance work *everywhere*, even when the report is near a handoff?

#plate[
  #image("../art/topology-cameras.svg", width: 100%, alt: "Camera A covers [0, 0.48), B covers (0.42, 0.80) and C covers (0.74, 1]. The centers of the overlap intervals are 0.45 and 0.77.")
][The viewing zones overlap. Place a handoff halfway through each overlap.]

Use A through $0.45$, B after that through $0.77$, then C. The true position can be anywhere on the track less than $0.03$ from the report. At a report of $0.45$ every possible position is strictly below $0.48$. Just after $0.45$ the true position is above $0.42$. At $0.77$ all possibilities are below $0.80$. Just after $0.77$ they are above $0.74$. This rule gives the operator one tolerance for the entire trip.

== A general margin argument

Let any open cover of a nonempty compact metric space be given. At each point $p$, choose a radius $r_p>0$ so small that $B(p,2r_p)$ lies inside some cover member. Openness gives a ball, and halving its radius gives the required $r_p$.

#plate[
  #image("../art/topology-margin.svg", width: 95%, alt: "A point x lies in the radius r ball about p. The whole radius r ball about x, including y, lies in the radius 2r ball about p.")
][If $x$ is within $r$ of $p$ and $y$ is within $r$ of $x$, then $y$ is within $2r$ of $p$.]

The smaller balls $B(p,r_p)$ still cover the space. Compactness gives finitely many, with centers $p_1,...,p_m$. Let $lambda$ be the smallest of their radii. This is positive.

#worked[Why the smallest radius works everywhere][
  Fix any report $x$. Choose a selected smaller ball containing $x$, say one with center $p$ and radius $r_p$. If $d(x,y)<lambda$, then
  $ d(p,y) <= d(p,x)+d(x,y)< r_p + lambda <= 2r_p. $
  Every such $y$ lies in the same original cover member. Thus each ball of radius $lambda$ lies inside some one member of the cover, even if its center was never selected.
]

This is a ball version of the *Lebesgue number lemma*. The selected cover member may depend on $x$. The size of the allowance does not. The half-radius step reserves room for a second move. Taking the minimum of arbitrary radii without that reserve could put a report right next to an edge.

== A tolerance for a function

For an ordinary continuous map the choice of $delta$ can depend on both $x$ and $epsilon$. A device whose error budget cannot track the current position needs a stronger condition.

#idea[Uniform continuity][
  A map between metric spaces is *uniformly continuous* if for every $epsilon>0$ there is a $delta>0$ such that *all* pairs $x,y$ with $d(x,y)<delta$ have output distance less than $epsilon$.
]

Every continuous map on a compact metric space into a metric space is uniformly continuous. Fix an output tolerance $epsilon>0$. Cover the domain by preimages of open output balls of radius $epsilon/2$. These sets are open by continuity. Use the margin lemma to obtain $delta>0$ so each input ball of radius $delta$ fits into one preimage. Two inputs less than $delta$ apart now have outputs within $epsilon/2$ of the same center. The triangle inequality gives an output distance less than $epsilon$.

#pagebreak(weak: true)
#worked[Where the guarantee breaks][
  The function $f(x)=x^2$ is continuous on the real line. Compare inputs $n$ and $n+1/n$. Their distance tends to zero, yet their output difference is
  $ (n+1/n)^2-n^2 = 2+1/n^2. $
  For tolerance $1$ and any proposed $delta>0$, choose $n>1/delta$. This pair violates the specification. On $[-10,10]$ the same function has $abs(x+y)<=20$, so $delta=epsilon/20$ works everywhere there.
]

The compactness argument guarantees a margin without computing the best one. A numerical estimate can do more when a formula is available.

#worked[A test with paired sequences][
  To disprove uniform continuity, the squaring example used input pairs whose distances tend to zero while the output distances stay above a fixed positive amount. Could this method ever miss a failure?

  If uniform continuity fails, there is some $epsilon>0$ for which *every* proposed $delta$ fails. Take $delta=1/n$ in turn. Each failure supplies a pair less than $1/n$ apart with output distance at least $epsilon$. These are exactly the pairs we need. Conversely, any such sequence of pairs defeats every fixed positive tolerance on the input side.
]

#practice[
+ Prove that no tolerance greater than $0.03$ works for the three cameras, even with a different handoff rule. Use the report $0.45$.
+ Find an explicit uniform tolerance for $f(x)=3x-7$ on the whole line. Is compactness necessary for a particular map to be uniformly continuous?
+ Show that $x mapsto 1/x$ on $(0,1]$ fails uniform continuity by comparing $1/n$ and $1/(n+1)$.
+ A continuous path $gamma:[0,1] arrow.r X$ is watched by open zones covering $X$. Prove that the trip can be divided into finitely many equal time intervals, each spent entirely in one zone. The zone may vary from interval to interval.
+ Show directly that $sqrt(x)$ is uniformly continuous on $[0,infinity)$. Try squaring the difference of two square roots.
][
+ At report $0.45$, any tolerance larger than $0.03$ allows both $0.42$ and $0.48$ as true positions. A misses $0.48$, B misses $0.42$ and C misses both. No single choice can work.
+ The difference of two outputs has magnitude $3 abs(x-y)$, so $delta=epsilon/3$ works. The whole line is not compact, showing that a particular function can have the property without compactness.
+ The input distances are $1/(n(n+1))$, which become arbitrarily small. The outputs are $n$ and $n+1$, always one unit apart. Output tolerance $1/2$ is impossible.
+ Pull the zones back to an open cover of the time interval. Choose a margin $lambda$ and a positive integer $N$ with $1/N<lambda$. Each closed time step of length $1/N$ lies in the relative ball of radius $lambda$ about its left endpoint, hence in one zone's preimage. The argument needs no metric on $X$.
+ Assume $x>=y>=0$. Then $(sqrt(x)-sqrt(y))^2=x+y-2sqrt(x y)<=x-y$ because $sqrt(x y)>=y$. Exchanging the inputs gives the symmetric bound. Thus $abs(x-y)<epsilon^2$ forces the output difference below $epsilon$ on the whole half-line.
]

= One piece, yet no way across

So far every connected track we have met in the plane has allowed a bead to move between any two points. We can test whether the two properties always agree by building a track with infinitely many turns.

Place a point above $1/n$ for each positive integer $n$. Give it height $1$ for odd $n$ and height $0$ for even $n$. Join consecutive points by line segments to form a zigzag $G$. Beside it place the entire vertical segment $V={0} times [0,1]$. Our space is $X=G union V$.

#plate[
  #image("../art/topology-zigzag.svg", width: 100%, alt: "The graph joins alternating heights 1 and 0 at horizontal coordinates 1, one half, one third and so on. The gaps to the vertical segment at zero shrink.")
][Only the first few turns can be drawn. Every further turn still goes all the way between heights zero and one.]

Make a prediction. If you color $G$ and $V$ differently, is each color open in $X$? If a bead tries to reach $V$ by moving faster and faster along $G$, where would its height settle?

== Holding the space together

Any two points on $G$ can be joined by tracing only finitely many segments. The smaller of their two horizontal coordinates is positive, leaving all sufficiently late turns to the left. Hence $G$ is path connected and therefore connected.

Every point $(0,y)$ of $V$ lies in the closure of $G$. On the segment between horizontal coordinates $1/(n+1)$ and $1/n$, choose a point of height $y$. Its distance to $(0,y)$ is at most $1/n$. No open neighborhood of $(0,y)$ in $X$ can avoid $G$.

#pagebreak(weak: true)
#worked[Adding points in the closure][
  Suppose a connected set $A$ sits in a larger space $B$, and every point of $B$ lies in the closure of $A$ within $B$. If $B$ had a separation, $A$ would lie entirely on one side because it is connected. The other side would be nonempty and open yet miss $A$. That contradicts the closure assumption.

  Apply this with $A=G$ and $B=X$. The whole zigzag together with the vertical segment is connected.
]

== The last moment on the vertical segment

Assume a path $gamma(t)=(u(t),v(t))$ starts on $V$ and ends on $G$. Its two coordinate functions are continuous. The set of times with $u(t)=0$ is closed in $[0,1]$ and nonempty. It is compact, so it has a largest element $s$. We have $s<1$, and $u(t)>0$ for every $t>s$.

Continuity of height at $s$ gives a short interval just after $s$ in which all heights lie within $1/3$ of $v(s)$. Choose any time $t$ in it. Since $u(t)>0$, we can choose $n$ so large that
$ 0 < 1/(n+1) < 1/n < u(t). $
By the intermediate value theorem the horizontal coordinate must have passed through both $1/(n+1)$ and $1/n$ between times $s$ and $t$. At those positions the only possible heights are $0$ and $1$, in some order.

But two heights both within $1/3$ of $v(s)$ differ by less than $2/3$. The full change of height is impossible on that short interval. Thus $X$ is connected and has exactly two path components, $G$ and $V$. The argument allowed the bead to reverse direction, wait or move arbitrarily fast.

== A second experiment with a comb

#plate[
  #image("../art/topology-comb.svg", width: 98%, alt: "A base links vertical teeth at zero and all positive reciprocals of integers. A dashed box halfway up the leftmost tooth meets many more teeth and misses the base.")
][A horizontal base joins the unit teeth at $0,1,1/2,1/3,...$. Look near $p=(0,1/2)$ above the base.]

This time any point can reach the base and travel along it. Yet a point on a nearby tooth cannot reach $p$ while remaining in the dashed neighborhood. Such a path would have to cross all intermediate horizontal coordinates, including some with no tooth at all.

A space is *locally path connected* if every open neighborhood of every point contains a path connected open neighborhood of that point. At $p$, each smaller open neighborhood still meets some other tooth. The comb fails the local test even though it passes the global one.

#practice[
+ Show that $V$ is closed in $X$ and $G$ is open in $X$. Why is this consistent with connectedness?
+ Suppose the height of the $n$th zigzag vertex is changed to $1/n$ for odd $n$ and $0$ for even $n$. Keep $V$. Can a bead now get from $G$ to $V$? Construct a path.
+ Prove that no continuous map from $[0,1]$ can have the original space $X$ as its whole image.
+ Give a precise proof that the comb fails the local test at $p=(0,1/2)$. You may choose a particular open neighborhood of $p$.
+ Prove that every connected, locally path connected space is path connected. First show that every path component is open.
][
+ The first coordinate is continuous and $V$ is the preimage of the closed set $lr({0})$. Its complement $G$ is open. A separation needs both pieces open, and every open neighborhood of a point of $V$ meets $G$.
+ Travel along the modified graph with horizontal coordinate $t$ for $0<t<=1$. At $t=0$ set the position to $(0,0)$. Each straight piece lies between heights $0$ and $t$ at coordinate $t$, since the inequality holds at both endpoints and is linear along the piece. Both coordinates therefore approach zero. Reversing this path reaches $V$, and one may then move vertically.
+ A continuous image of an interval is path connected. For any two image points choose preimages $a,b$ and follow the function along $(1-t)a+t b$. The proof above gives points of $X$ with no such path.
+ Restrict to the open band $1/4<y<3/4$ in the comb. Every relative open neighborhood of $p$ within the band contains $(1/n,1/2)$ for large $n$. A path within the band to that point would take an irrational horizontal coordinate strictly between $0$ and $1/n$. The band has no point of the comb at that coordinate.
+ Each point has an open path connected neighborhood by applying the local condition to the whole space. This neighborhood stays in its path component, so every component is open. If there were more than one, a component and the union of all the others would give a separation.
]

= A space of endless decisions

A recorder writes an infinite row of zeros and ones. You may request finitely many digits, but the recorder never declares a sequence finished. How should we describe a neighborhood of a particular record?

Use the space $D$ of all infinite binary sequences. If $w$ is a finite string, let $C(w)$ be all sequences beginning with $w$. Call this a *cylinder*. Declare unions of cylinders to be open. Two cylinders are either disjoint or nested, so this gives a topology. Specifying any finite collection of digits gives an open set too. Read up through the last specified digit and take the union of all permitted prefixes.

#plate[
  #image("../art/topology-prefixes.svg", width: 96%, alt: "A binary tree divides all records into those starting with 0 or 1, then into four prefixes of length two and eight prefixes of length three. The marked path ends at 100.")
][Every cylinder splits into two smaller ones. The highlighted route first chooses $1$, then $0$, then $0$.]

Different records eventually disagree at a digit. Taking both prefixes up through that digit gives disjoint open neighborhoods. Each cylinder is also closed, since its complement is a union of the other cylinders of the same length. Two distinct records in any subset can thus be separated within that subset by a cylinder and its complement. Every connected subset with a point consists of just one point. Yet no point is isolated. Every finite prefix still allows a different choice at the next digit.

#pagebreak(weak: true)
== Compactness without a last digit

#worked[Follow a branch that cannot be covered][
  Give $D$ an open cover. Suppose no finite selection covers the whole space. At least one of $C(0)$ and $C(1)$ also cannot be covered by a finite selection. Choose such a piece. Of its two children, choose one with the same difficulty, and continue.

  These choices define an infinite record $b$. A member of the original cover contains $b$. It is open, so it contains a full cylinder determined by some finite prefix of $b$. But that cylinder was chosen precisely because no finite selection would cover it. This one member suffices, a contradiction.
]

The proof echoes bisection of a closed interval. Here the nested choices themselves supply a point. No least upper bound is needed.

== Put the records on a ruler

Start with $[0,1]$. Remove its open middle third. For the next step remove the open middle third of each remaining interval, then repeat forever. The points never removed make up the *Cantor set* $K$. Read a digit $0$ as “take the left third” and a digit $1$ as “take the right third.”

#plate[
  #image("../art/topology-thirds.svg", width: 96%, alt: "Three rounds of removing open middle thirds leave eight closed intervals. The marked path chooses the right third, then the left third twice.")
][The prefix $100$ chooses a closed interval of length $1/27$. Every endpoint of every retained interval survives.]

After $n$ choices the interval length is $3^(-n)$. The nested intervals have a point by the supremum argument from Lesson 7. They have at most one, since two distinct points eventually lie farther apart than the length. Write $F(b)$ for this point.

#pagebreak(weak: true)
Two records that first differ at digit $k$ choose disjoint intervals at that step, so $F$ is one-to-one. A surviving point belongs to exactly one retained interval at each stage, so it determines a record. Thus $F$ maps onto $K$.

To check continuity, take any open neighborhood of $F(b)$ in $K$. It contains all surviving points within some positive radius $r$. Choose $n$ with $3^(-n)<r$. All records sharing the first $n$ digits of $b$ map inside that neighborhood. This is the open neighborhood test for continuity. Since $D$ is compact and $K$ is Hausdorff, $F$ is a homeomorphism.

== A surprise when the gaps disappear

Repeat the construction with closed *halves* in place of outer thirds. Write $H(b)$ for the unique point in the resulting nested intervals. Their lengths $2^(-n)$ shrink to zero, so the same proof gives continuity. Every point of $[0,1]$ determines at least one route because the halves leave no gaps. At a shared endpoint either choice works if later choices keep the endpoint.

The two records starting $0$ followed by all ones and $1$ followed by all zeros both give $1/2$. Losing injectivity has a remarkable effect. The continuous map $H compose F^(-1)$ takes the Cantor set onto a whole connected interval, although every nonempty connected part of the Cantor set is a singleton.

#practice[
+ For the prefix $100$ find the exact retained interval in the thirds construction and the interval in the halves construction.
+ Give the records for $1/3$ and $2/3$ in $K$. Where does the map to $[0,1]$ send them?
+ Prove that $D$ is uncountable by imagining a list of records and changing a diagonal digit. What follows for $K$?
+ Explain why there is no continuous surjection from the interval onto $K$. Which direction of the connected-image theorem matters?
+ Define the distance between distinct records to be $2^(-k)$ when their first disagreement is at digit $k$ starting at $1$, and zero for identical records. Show this is a metric and find its open ball of radius $2^(-n)$ for each positive integer $n$.
][
+ In thirds choose $[2/3,1]$, then $[2/3,7/9]$, then $[2/3,19/27]$. In halves the choices are $[1/2,1]$, then $[1/2,3/4]$, then $[1/2,5/8]$.
+ The point $1/3$ is the rightmost point of the first left third, so take $0$ followed by all ones. Similarly $2/3$ gives $1$ followed by all zeros. In the halves construction they both give $1/2$.
+ From any proposed list form a new record whose $n$th digit differs from digit $n$ of row $n$. It differs from every listed row, so the list was incomplete. The bijection $F$ shows that $K$ is uncountable as well.
+ The interval is connected, so every continuous image is connected. The set $K$ splits into two nonempty relatively open parts across its first gap. A map out of a disconnected space can still have a connected image, as the halves construction demonstrated.
+ Symmetry and the zero condition hold by definition. If two records first disagree at $k$, a third record differs from at least one of them by digit $k$. At least one leg of the detour is at least $2^(-k)$, which proves the triangle inequality. The strict ball of radius $2^(-n)$ consists of records agreeing through digit $n$, exactly the cylinder of that prefix.
]

= Can a sensor name every position?

Return to the covered track. A technician offers a perfect sensor that produces one real number $f(p)$ at each position $p$. As the bead moves, the reading changes continuously. There is no rounding error. Can the reading identify every position uniquely?

On a straight segment, use distance from the left end. On the roof in Lesson 1, use horizontal position. On the ring, the angle address has a jump. A failed design leaves open the possibility of a cleverer formula. Our task is to decide whether *any* continuous design can work.

== What a perfect reading would imply

Suppose a nonempty compact connected track $X$ has an injective continuous reading $f:X arrow.r RR$. Its image is compact and connected. Therefore it has a minimum $a$ and a maximum $b$ and contains every intermediate value. So $f:X arrow.r [a,b]$ is a continuous bijection. The target is Hausdorff. Compactness now gives a continuous inverse.

#idea[A criterion for one real reading][
  A nonempty compact connected space admits a continuous, one-to-one real reading exactly when it is homeomorphic to a closed interval, allowing a one-point interval. For the reverse direction just use the homeomorphism as the reading.
]

The ring and the fork are compact and connected. The ring is a continuous image of a closed interval. The fork is a finite union of closed arms meeting at the center. A cover of the fork restricts to each compact arm, so combine three finite selections. The pin experiments show that neither track is homeomorphic to an interval. No single continuous real reading can locate every bead on either track.

== A stronger answer on the ring

Could a sensor on a ring at least guarantee that positions with equal readings are close together? Paint two beads in opposite colors and put them at opposite points of the unit circle. Turn them together halfway around. The beads have exchanged places.

#plate[
  #image("../art/topology-opposite.svg", width: 100%, alt: "Two beads rotate together at opposite ends of a diameter. For horizontal coordinate readings their difference graph crosses zero after one quarter turn.")
][For the reading $f(x,y)=x$, the difference of opposite readings starts at $2$, reaches $0$, and ends at $-2$.]

#worked[An unavoidable pair of opposite positions][
  For any continuous real reading define the difference
  $ D(t)=f(e(t))-f(e(t+1/2)), quad 0<=t<=1/2. $
  It is continuous by composition and subtraction. Since $e(1)=e(0)$, the final difference is the negative of the initial one.

  If $D(0)=0$, we have our pair. Otherwise the differences at the endpoints have opposite signs. The intermediate value theorem gives a time with $D(t)=0$. The two positions at that time are opposite and have exactly equal readings.
]

Thus every continuous real reading confuses some points as far apart as a diameter. Two continuous readings suffice for any track in the plane. Report $(x,y)$ itself. This is a homeomorphism onto its image by the subspace definition.

== Build a locator from distance measurements

Suppose the equipment can only measure distances to fixed stations. Install stations at $A=(0,0)$ and $B=(b,0)$ with $b>0$. Points reflected across their line give the same two distances. Add a third station $C=(0,c)$ with $c>0$.

#plate[
  #image("../art/topology-beacons.svg", width: 96%, alt: "Two points P and Q on opposite sides of the line through A and B form mirror triangles. The extra station C lies on P's side and is closer to P than Q.")
][The two reflected positions $P$ and $Q$ agree on distances to A and B. Station C separates them.]

For a position $(x,y)$, let the three measured distances be $u,v,w$ in station order. Squaring gives
$ u^2=x^2+y^2, quad v^2=(x-b)^2+y^2, $
$ w^2=x^2+(y-c)^2. $
Subtract the first equation from each of the others. The quadratic terms cancel, leaving
$ x=(u^2-v^2+b^2)/(2b), quad y=(u^2-w^2+c^2)/(2c). $
Each distance is continuous because moving a point by $d$ changes its distance to any fixed station by at most $d$, by the triangle inequality. The recovery formulas give a continuous inverse on the set of valid distance triples.

For a compact metric track there is one more benefit. Any continuous injective sensor system with metric output has a continuous inverse on its image by compactness. That image is compact too, so the inverse is uniformly continuous. For a desired accuracy in position there is a single reading tolerance that works over the entire track, when comparing two valid sets of readings.

== Field test

In the following problems, separate three questions. Do the proposed readings vary continuously? Can two positions give the same readings? If they cannot, how does a small reading error affect the recovered position?

#practice[
+ With $A=(0,0)$, $B=(6,0)$ and $C=(0,8)$, the squared distances are $25,25,25$. Recover the position and verify all three readings.
+ For the same stations, each squared distance can have an error of magnitude at most $0.12$. Bound the errors in the calculated $x$ and $y$ coordinates, even if the three noisy readings do not come from an actual point.
+ A bead stays on the unit circle. Use only the distances to $(1,0)$ and $(0,1)$ to recover its position. Why would two stations at opposite ends of a diameter fail?
+ A designer wants one real reading for a track made of two disjoint closed intervals. Give a working design. Identify the missing hypothesis in the one-interval criterion.
+ The bead moves on the unit circle and the sensor reports $2x+y$. Find a pair of opposite points with equal readings. Explain why a constant added to the formula cannot fix the ambiguity.
+ Two identical beads occupy positions $s,t$ on $[0,1]$, possibly together. Exchanging their names changes nothing. Show that the space of unordered configurations is homeomorphic to the closed triangle $0<=u<=v<=1$. Give two continuous real readings that identify every configuration and prove that one reading cannot suffice.
][
+ Substitution gives $12x=25-25+36$ and $16y=25-25+64$. Thus $x=3$ and $y=4$. The three squared distances are $3^2+4^2$, $(-3)^2+4^2$ and $3^2+(-4)^2$, all $25$.
+ A difference of two squared readings can have error at most $0.12+0.12=0.24$ by the triangle inequality. Dividing by $12$ and $16$ gives coordinate errors at most $0.02$ and $0.015$. In Euclidean distance the combined error is at most $sqrt(0.02^2+0.015^2)=0.025$.
+ On the circle $x^2+y^2=1$. The two squared distances are $2-2x$ and $2-2y$, so subtract each from $2$ and divide by $2$. Stations at opposite ends of a diameter give the same readings for points reflected across that diameter, for instance the two ends of the perpendicular diameter.
+ Assign the first interval increasing readings from $0$ to $1$ and the second from $2$ to $3$, using linear maps on each nondegenerate interval. A singleton may receive just its first reading. Each component is open in this disjoint union of two closed components, so preimages of open tests are open there. Connectedness is missing.
+ Opposite points give opposite readings, so equality requires $2x+y=0$. Substitute $y=-2x$ in $x^2+y^2=1$ to get the pair $plus.minus ((1,-2))/sqrt(5)$. Both readings are zero. Adding a constant changes both readings by the same amount.
+ Use the quotient of the square that pairs $(s,t)$ with $(t,s)$. The map to $(min(s,t),max(s,t))$ is continuous, using $(s+t plus.minus abs(s-t))/2$ for the two coordinates. It takes exactly the same values on each class and hits the entire triangle. The induced continuous bijection is a homeomorphism by compactness and Hausdorff separation. Its two coordinates are the desired readings. A small circle centered at $(1/3,2/3)$, for instance of radius $1/10$, lies inside the triangle. Restricting a single injective continuous reading to this circle would contradict the opposite-point result.
]
