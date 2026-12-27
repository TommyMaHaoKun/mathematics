#import "../press.typ": *
#show: course.with("calculus-of-variations", 18, 22, [How should a camera travel between two marks if its whole motion matters, from departure to arrival?])
#start[You can take ordinary and partial derivatives, integrate by parts and solve simple differential equations. You are comfortable with vectors and definite integrals.][You will vary curves, derive equations and boundary conditions, prove optimality, and design smooth motion under a timing constraint.]

#let panel(h, body, w: 124, alt: none) = figure(kind: image, numbering: none, alt: alt,
  box(width: w*1mm, height: h*1mm, body))
#let seg(a, b, c: ink, w: 0.65pt, dash: "solid") = place(top+left,
  line(start: (a.at(0)*1mm, a.at(1)*1mm), end: (b.at(0)*1mm, b.at(1)*1mm),
    stroke: (paint: c, thickness: w, dash: dash)))
#let trace(ps, c: accent, w: 1.5pt, dash: "solid") = {
  let pts = ps.map(p => (p.at(0)*1mm, p.at(1)*1mm))
  place(top+left, curve(stroke: (paint: c, thickness: w, dash: dash, join: "round"),
    curve.move(pts.first()), ..pts.slice(1).map(p => curve.line(p))))
}
#let mark(x, y, s, c: ink) = place(top+left, dx: x*1mm, dy: y*1mm, text(size: 9.5pt, fill: c, s))
#let point(x, y, c: rust, r: 0.88) = place(top+left, dx: (x - r)*1mm, dy: (y - r)*1mm, circle(radius: r*1mm, fill: c))
#let pointer(a, b, c: accent, w: 0.85pt, size: 2) = {
  let (x,y)=b
  let u=x - a.at(0)
  let v=y - a.at(1)
  let l=calc.sqrt(u*u+v*v)
  if l > 1e-6 {
    let f=size/l
    seg(a,b,c:c,w:w)
    trace(((x - f*(u+v*0.52),y - f*(v - u*0.52)),(x,y),
      (x - f*(u - v*0.52),y - f*(v+u*0.52))),c:c,w:w)
  }
}

= Choose a whole motion

A camera slides along a rail from position 0 to position 1 in one unit of time. The drive is assigned a cost equal to the integral of its squared speed. Compare $y(t)=t$ with $y(t)=t^2$. Which costs less? Before calculating, sketch each velocity and check that both travel the required distance.

#plate[
  #panel(64, alt: "From time zero to one a straight position line stays above the quadratic until they meet again. One velocity stays at 1 while the other rises from zero to 2.", {
    for j in range(2) {
      let p(t,u)=(7+63*j+46*t,52 - 43*u)
      seg(p(0,0),p(1.08,0))
      seg(p(0,0),p(0,1.07))
      seg(p(0,1),p(1,1),c:rulecolor,dash:"dotted")
      if j==0 {
        seg(p(0,0),p(1,1),c:accent,w:1.4pt)
        trace(range(101).map(i=>p(i/100,i*i/10000)),c:rust,w:1.3pt)
        mark(25,1,[position])
        mark(19,30,[$t$],c:accent)
        mark(41,37,[$t^2$],c:rust)
      } else {
        seg(p(0,.5),p(1,.5),c:accent,w:1.4pt)
        seg(p(0,0),p(1,1),c:rust,w:1.3pt)
        mark(86,1,[velocity])
        mark(64,29,[1])
        mark(106,12,[$2t$],c:rust)
      }
      mark(1+63*j,7,str(j+1))
      mark(5+63*j,56,[0])
      mark(52+63*j,56,[1])
      mark(58+63*j,51,[$t$])
    }
  })
][The area under either velocity curve is one. Squaring the velocity before integrating makes large values more expensive.]

A *functional* assigns a number to each function in its domain. Here the functional is
$ J[y]=integral_0^1 (y'(t))^2 dif t. $
The argument inside brackets is an entire motion. For the straight graph the cost is $integral_0^1 1 dif t=1$. For the parabola it is $integral_0^1 4t^2 dif t=4/3$. A slow beginning is paid for by a more expensive finish.

== Which motions are allowed?

The *admissible class* states the requirements on the competitors. For now let $y$ have a continuous first derivative on $[0,1]$, written $y in C^1[0,1]$, with $y(0)=0$ and $y(1)=1$. The endpoint velocities are unrestricted. A motion can reverse direction. A jump or a sharp corner is excluded.

A *global minimizer* has cost no greater than that of every admissible competitor. Comparing two curves leaves infinitely many others untested. To compare them all, use the endpoint condition inside an integral.

#worked[An identity that decides the race][
  For any admissible motion, $integral_0^1 y' dif t=y(1)-y(0)=1$. Expanding a square gives
  $ integral_0^1 (y'-1)^2 dif t=J[y]-2+1=J[y]-1. $
  Hence $J[y]>=1$. Equality requires the continuous nonnegative function $(y'-1)^2$ to integrate to zero. If it were positive anywhere, it would stay positive on a short interval and contribute a positive amount. So $y'=1$ everywhere. The initial condition forces $y(t)=t$.
]

We have learned more than the winner’s name. The excess cost is exactly the integral of squared deviation from the mean velocity. A change of schedule that preserves the endpoints can only add to this term.

== What does nearby mean?

For $h in C^1[a,b]$ define two measures of size,
$ norm(h)_infinity=max_(a<=x<=b) abs(h(x)), $
$ norm(h)_(C^1)=norm(h)_infinity+norm(h')_infinity. $
A *local minimizer* wins against every admissible competitor within some positive distance. We must say which distance, for example $norm(y-z)_(C^1)$ for two curves $y,z$. Controlling a function and its slope excludes some small-looking disturbances.

#plate[
  #panel(55, alt: "One wave fills the unit interval with a single cycle. Six shorter waves fit the same width at one sixth of that height. Both graphs pass through the origin.", {
    let p(x,y)=(9+105*x,28 - 22*y)
    seg(p(0,0),p(1,0),c:muted,dash:"dashed")
    for (n,c) in ((1,accent),(6,rust)) {
      trace(range(361).map(i=>p(i/360,calc.sin(n*i*1deg)/n)),c:c,w:1.05pt)
    }
    mark(9,50,[0])
    mark(112,50,[1])
    mark(23,0,[$n=1$],c:accent)
    mark(84,16,[$n=6$],c:rust)
  })
][The functions $h_n (x)=sin(2pi n x)/n$ approach the horizontal axis in height. At zero every one has slope $2pi$.]

#worked[Small height, fixed extra cost][
  Let $h_n (t)=sin(2pi n t)/n$ with positive integer $n$. It vanishes at both ends. The perturbed path $y_n (t)=t+h_n (t)$ has maximum height difference $1/n$ from the optimal path. Its extra cost is
  $ integral_0^1 (2pi cos(2pi n t))^2 dif t=2pi^2. $
  The identity $cos^2 u=(1+cos(2u))/2$ gives the integral. The perturbation tends uniformly to zero while the extra cost stays fixed.
]

== Can the best value be out of reach?

Suppose the drive must start at rest. The lower bound 1 still holds, but the only motion that attains it starts at speed 1. Could the true lower bound now be larger?

Take $0<a<1$. Increase the velocity linearly from zero to $V$ on $[0,a]$ and keep it at $V$ thereafter. The velocity is continuous. Its area must be 1, so $V(a/2+1-a)=1$. The cost is
$ V^2 (a/3+1-a)=(1-2a/3)/(1-a/2)^2, $
since squaring the ramp replaces its mean factor $1/2$ by $1/3$. As $a$ tends to zero, the cost tends to 1. This is the *infimum*, the greatest lower bound. Here no admissible motion attains it.

#practice[
+ Compute the squared-speed cost for $y(t)=t^3$ on $[0,1]$. Compare it with the first two motions.
+ A particle travels from $A$ to $B$ in fixed time $T>0$. Prove that the least squared-speed cost is $(B-A)^2/T$ and give the unique minimizing motion.
+ For $y(t)=t+c t(1-t)$, find $J[y]$ as a function of $c$. For which $c$ is the motion nondecreasing?
+ Does the proof of the minimum still work for continuous piecewise linear paths? Explain what happens at their corners.
+ Require rest at both ends. Use two linear velocity ramps of duration $a<1/2$ and a constant speed between them to find the infimum. Is it attained?
][
+ The velocity is $3t^2$, so the cost is $9integral_0^1 t^4 dif t=9/5$. This exceeds $4/3$, which already exceeds the straight path’s cost 1.
+ Put $v=(B-A)/T$. Expanding $integral_0^T (y'-v)^2 dif t$ yields $J[y]-2v(B-A)+v^2 T=J[y]-(B-A)^2/T$. Equality forces $y'=v$ and $y(t)=A+v t$.
+ The excess cost is $c^2 integral_0^1 (1-2t)^2 dif t=c^2/3$. Thus $J=1+c^2/3$. The smallest velocity is $1-abs(c)$, so the motion is nondecreasing for $abs(c)<=1$.
+ Integrate over each straight piece and add. Changes in position telescope because the pieces join continuously. The finitely many corner times have zero effect on the integrals. Equality forces slope one on every piece, leaving just the same straight graph.
+ The two ramps together contribute $a V$ to the distance. Therefore $(1-a)V=1$. Cost is $V^2(2a/3+1-2a)=(1-4a/3)/(1-a)^2$, approaching 1 as $a$ tends to zero. The original lower bound still applies. Equality would force constant velocity 1, conflicting with rest at the ends.
]

= A derivative in every direction

How could ordinary calculus help when the unknown is a whole function? Choose a candidate curve $y$ and another function $eta$ that describes how to move it. The family
$ y_epsilon (x)=y(x)+epsilon eta(x) $
depends on a single real number $epsilon$. We can differentiate the cost along that family. Then we can repeat the test for every admissible direction.

#plate[
  #panel(61, alt: "All three paths pass through the same endpoints and midpoint. The unperturbed path peaks at the center. The other peaks lie to its left and right.", {
    let p(x,y)=(10+102*x,51 - 155*y)
    let f(x)=x*(1 - x)
    let g(x)=4*f(x)*(x - .5)
    seg(p(0,0),p(1.05,0))
    seg(p(0,0),p(0,.31))
    for (e,c,w) in ((-.43,rust,1pt),(.43,rust,1pt),(0,accent,1.5pt)) {
      trace(range(161).map(i=>{
        let x=i/160
        p(x,f(x)+e*g(x))
      }),c:c,w:w,dash:if e==0 {"solid"} else {"dashed"})
    }
    point(..p(0,0),c:ink)
    point(..p(1,0),c:ink)
    mark(9,54,[0])
    mark(111,54,[1])
    mark(17,2,[$epsilon<0$],c:rust)
    mark(91,2,[$epsilon>0$],c:rust)
    mark(53,30,[$epsilon=0$],c:accent)
  })
][Here $y=x(1-x)$ and $eta=4x(1-x)(x-1/2)$. Positive $epsilon$ lowers the left half and raises the right. The endpoints remain pinned.]

== Arrange the endpoint conditions first

If $y(a)$ and $y(b)$ are fixed, use directions $eta in C^1[a,b]$ satisfying $eta(a)=eta(b)=0$. Then every $y_epsilon$ has the required endpoints. For a local minimum, the real function $j(epsilon)=J[y_epsilon]$ has a local minimum at zero whenever both signs of small $epsilon$ are permitted. If its derivative exists, it must vanish.

The *first variation* in direction $eta$ is
$ delta J[y](eta)=j'(0). $
We call $y$ *stationary* if this number is zero for every allowed two-sided direction. Differentiable local extrema satisfy this test. For a one-sided direction with only $epsilon>=0$ permitted, a minimum requires the right derivative to be nonnegative.

== Differentiate the integrand

Now take $J[y]=integral_a^b F(x,y(x),y'(x)) dif x$. Use $p$ as the independent third argument of $F(x,y,p)$. The direction changes height by $epsilon eta$ and slope by $epsilon eta'$. The chain rule gives
$ delta J[y](eta)=integral_a^b (F_y eta+F_p eta') dif x. $
Both partial derivatives are evaluated along $(x,y(x),y'(x))$. Differentiating with respect to $epsilon$ holds $x$ fixed. We are changing the curve at each horizontal position.

Why can we move a derivative inside the integral? Assume $F$ is continuously differentiable on a neighborhood of the arguments for all small $epsilon$ on a finite closed interval. The difference quotient at each $x$ is an average of the derivative along a short segment in $epsilon$. Those derivatives approach their values at zero uniformly in $x$ by continuity on a compact set. Integrating the error can enlarge its maximum by at most the length of the interval.

#worked[A string under an uneven load][
  For fixed ends at height zero and a continuous load $f$, consider
  $ J[y]=integral_0^1 (1/2 (y')^2-f(x)y) dif x. $
  The first term penalizes slope. The second favors positive displacement where the load $f$ is positive. We have $F_p=p$, $F_y=-f(x)$. Direct expansion confirms the formula,
  $ J[y+epsilon eta]-J[y]=epsilon integral_0^1(y'eta'-f eta) dif x
    +epsilon^2/2 integral_0^1(eta')^2 dif x. $
  If the coefficient of $epsilon$ is nonzero, choose its opposite sign for the perturbation and make it small enough to beat the quadratic term.
]

== A family that conceals the descent

Put $f(x)=x-1/2$ and start with $y=0$. The load is negative on the left and positive on the right. Try a symmetric test shape $s(x)=x(1-x)$. Reflection about the midpoint changes the sign of $f s$, so its integral is zero. Thus every curve in this trial family has
$ J[c s]=c^2/2 integral_0^1 (s')^2 dif x=c^2/6. $
Within this family zero looks optimal.

#worked[Match the change of sign][
  Try $g(x)=x(1-x)(x-1/2)$. Write $u=x-1/2$ to get $g=u/4-u^3$. Integrating the even powers from $-1/2$ to $1/2$ gives
  $ integral_0^1 f g dif x=1/48-1/80=1/120, $
  $ integral_0^1 (g')^2 dif x=1/16-1/8+9/80=1/20. $
  Thus $J[c g]=c^2/40-c/120$. It is negative for $0<c<1/3$ and smallest in this family at $c=1/6$. The zero curve fails the stationarity test.
]

#plate[
  #panel(49, alt: "The symmetric arch lies above zero from 0 to 1. The second test dips below zero on the left and climbs above zero on the right, crossing at one half.", {
    let p(x,y)=(10+103*x,24 - 74*y)
    seg(p(0,0),p(1.03,0),c:muted)
    for j in range(2) {
      trace(range(101).map(i=>{
        let x=i/100
        p(x,x*(1 - x)*(if j==0 {1} else {5*(x - .5)}))
      }),c:if j==0 {accent} else {rust},w:1.08pt)
    }
    mark(53,0,[$s$],c:accent)
    mark(27,43,[$5g$],c:rust)
    mark(111,27,[1])
    mark(7,28,[0])
  })
][The symmetric test misses the imbalance. The sign-changing test agrees in sign with the load on each half. Its height is multiplied by five for visibility.]

#practice[
+ With both endpoint heights fixed on $[0,1]$, which directions are allowed among $1$, $x(1-x)$, $sin(pi x)$ and $x^2$?
+ Find the first variation of $integral_a^b ((y')^2+y^2) dif x$. Identify both partial derivatives.
+ For the uneven load above, compute $J[g/6]$ and verify that $g/6$ improves on zero.
+ Suppose $J[y]=integral_0^1 y dif x$ and the constraint is $y>=0$ with zero endpoints. Why is the minimum at $y=0$ consistent with a positive first variation in direction $s(x)$?
+ Add a term $b(x)y y'$ to an integrand, with differentiable $b$. Find its first variation contribution. If $b$ is constant and the endpoints are fixed, why does this contribution vanish?
][
+ For fixed heights at $x=0,1$ we need both direction values to vanish. This holds for $x(1-x)$ and $sin(pi x)$. The constant fails at both ends and $x^2$ fails at the right.
+ With $F=p^2+y^2$, the derivatives are $F_y=2y$ and $F_p=2p$. Hence the first variation is $2integral_a^b (y eta+y'eta') dif x$.
+ Substitution gives $1/(36 dot 40)-1/(6 dot 120)=-1/1440$. This is below $J[0]=0$.
+ All admissible integrals are nonnegative and zero attains zero. In direction $s$, the derivative is $integral_0^1 x(1-x) dif x=1/6$, but negative perturbations would violate the constraint. Only a right-hand minimum is needed.
+ The product rule gives $integral b(x)(eta y'+y eta') dif x=integral b(x)(y eta)' dif x$ over the given interval. A constant $b$ pulls out, leaving the difference of endpoint products, both zero since $eta$ vanishes there.
]

= From all tests to one equation

Stationarity for $J[y]=integral_a^b F(x,y,y') dif x$ means that
$ integral_a^b (F_y eta+F_p eta') dif x=0 $
for every $C^1$ direction vanishing at both ends. How can this infinite family of tests tell us what happens at one particular position?

== Transfer the derivative

Assume $F$ has continuous second partial derivatives and $y in C^2[a,b]$. Then $P(x)=F_p (x,y(x),y'(x))$ can be differentiated along the path. Integration by parts gives
$ integral_a^b P eta' dif x=[P eta]_a^b-integral_a^b P' eta dif x. $
At fixed ends, $eta(a)=eta(b)=0$. The boundary term vanishes. We are left with
$ integral_a^b (F_y-P')eta dif x=0. $
The two functions $eta$ and $eta'$ were linked. Integrating by parts has put all the unknown weighting into a single test function.

#plate[
  #panel(60, alt: "A rounded test bump lies entirely beneath a positive arch of the residual. It ends before the residual crosses the axis and becomes negative.", {
    let p(x,y)=(6+111*x,35 - 21*y)
    let f(x)=.8*calc.sin(2*calc.pi*x) - .36*calc.cos(4*calc.pi*x)
    seg(p(0,0),p(1,0))
    trace(range(201).map(i=>p(i/200,f(i/200))),w:1.1pt)
    let h(x)=if calc.abs(x - .25) < .12 {calc.pow(1 - calc.pow((x - .25)/.12,2),2)} else {0}
    trace(range(401).map(i=>p(i/400,h(i/400))),c:rust,w:1.25pt,dash:"dashed")
    for x in (.13,.37) {seg(p(x,0),p(x,f(x)),c:muted,dash:"dotted")}
    mark(25,2,[$F_y-P'$],c:accent)
    mark(46,15,[$eta$],c:rust)
    mark(2,36,[$a$])
    mark(119,36,[$b$])
  })
][The dashed test is positive within an interval where the solid residual is positive. Outside that interval the test is zero. Their product would have a positive integral.]

== The fundamental lemma

Suppose $R$ is continuous and $integral_a^b R eta dif x=0$ for every $C^1$ test vanishing at the ends. If $R$ were positive somewhere, continuity would give an interior interval $[u,v]$ on which it is positive. Let $eta$ equal $(x-u)^2(v-x)^2$ inside and zero elsewhere. It is $C^1$ because both its height and slope vanish at each join. Then $R eta$ is nonnegative and positive on $(u,v)$, contradicting the integral. Apply the same argument to $-R$ if $R$ is negative somewhere. Thus $R=0$ everywhere.

#idea[The Euler–Lagrange equation][
  For a smooth stationary curve with fixed endpoints the fundamental lemma yields
  $ (dif)/(dif x) F_p (x,y,y')=F_y (x,y,y'). $
  Conversely, this equation makes the first variation vanish under all fixed-end tests by integration by parts. It is a stationarity equation. We still have to classify its solutions.
]

The derivative on the left follows the entire curve. The chain rule gives
$ (dif)/(dif x) F_p=F_(p x)+F_(p y)y'+F_(p p)y''. $
For instance, if $F_p=(1+x)y'$, its derivative is $y'+(1+x)y''$. Dropping the first term would silently change the problem.

#worked[An unevenly loaded string][
  With $F=p^2/2-(x-1/2)y$ on $[0,1]$ and both endpoint heights zero, the equation gives $y''=1/2-x$. Integrating twice gives
  $ y=x^2/4-x^3/6+C x+D. $
  The ends give $D=0$ and $C=-1/12$. Factoring produces $y=x(1-x)(x-1/2)/6$. This is exactly the best member of the sign-changing family from the preceding lesson. We have now checked every direction.
]

== The quantity that balances a load

For positive $C^1$ stiffness $k(x)$ and continuous load $f(x)$, use the small-slope energy
$ J[y]=integral_0^1 (1/2 k(x)(y')^2-f(x)y) dif x. $
We only need $P=k y'$ to be continuously differentiable and $F_y=-f$ continuous for the integration by parts and the fundamental lemma. Thus $(k y')'=-f$. The product $k y'$ changes by the negative of the integrated load between any two positions. A stiffer section needs a smaller slope to transmit the same value of this product.

#worked[Stiffness increasing toward the right][
  Take $k=1+x$, $f=1$ and zero endpoint heights. Integrating once yields $(1+x)y'=C-x$, or $y'=(C+1)/(1+x)-1$. A second integration gives $y=(C+1)ln(1+x)-x+D$. The endpoints fix $D=0$ and $C+1=1/(ln 2)$. The maximum occurs at $x=C=1/(ln 2)-1 approx 0.443$.
]

#plate[
  #panel(51, alt: "The uniform string forms a symmetric arch. The string with stiffness one plus x stays lower and reaches its maximum near x equal to 0.443.", {
    let p(x,y)=(8+107*x,40 - 250*y)
    seg(p(0,0),p(1.04,0))
    seg(p(0,0),p(0,.15))
    trace(range(151).map(i=>{
      let x=i/150
      p(x,.5*x*(1 - x))
    }),c:muted,dash:"dashed",w:.93pt)
    let f(x)=calc.ln(1+x)/calc.ln(2) - x
    trace(range(151).map(i=>p(i/150,f(i/150))))
    let c=1/calc.ln(2) - 1
    seg(p(c,0),p(c,f(c)),c:rust,dash:"dotted")
    point(..p(c,f(c)))
    mark(48,43,[0.443])
    mark(5,43,[0])
    mark(114,43,[1])
    mark(74,2,[$k=1$],c:muted)
    mark(57,28,[$k=1+x$],c:accent)
  })
][Equal unit loads on two strings. The stiffer right side reduces displacement and shifts the peak left. The dashed comparison solves $y''=-1$.]

#practice[
+ Derive the stationarity equation for $F=p^2/2+2y^2$. Solve for $y(0)=0$, $y(1)=1$ using exponentials.
+ Find the equation for $F=e^x p^2/2$. With $y(0)=0$, $y(1)=1$, solve it and check that $F_p$ stays constant.
+ For smooth $G$, show that adding $(dif)/(dif x) G(x,y(x))$ to an integrand leaves its fixed-end stationary curves unchanged.
+ For the variable-stiffness string find a formula for $k(x)y'(x)$ in terms of a constant and the load. What determines the constant for two prescribed endpoint heights?
+ A continuous residual has zero integral against the single test $eta=x(1-x)$ on $[0,1]$. Give a nonzero example and explain which condition of the fundamental lemma is missing.
][
+ Here $F_p=p$ and $F_y=4y$, so $y''=4y$. The endpoint at zero requires opposite coefficients of $e^(2x)$ and $e^(-2x)$. The value at one fixes $y=(e^(2x)-e^(-2x))/(e^2-e^(-2))$.
+ Since $F_y=0$, the equation is $(e^x y')'=0$. Thus $y'=C e^(-x)$ and $y=C(1-e^(-x))$ after the first endpoint. The second gives $C=1/(1-e^(-1))$. This is the constant value of $e^x y'$.
+ The added integral is $G(b,y(b))-G(a,y(a))$. It is the same for all competitors with those endpoints, so every first variation and every cost difference is unchanged.
+ Integrating gives $k(x)y'(x)=C-integral_0^x f(t) dif t$. Divide by $k(x)$ and integrate from zero to one. The result must equal $y(1)-y(0)$. The coefficient of $C$ is $integral_0^1 1/k(x) dif x>0$, determining one value.
+ Take $R=x-1/2$. Reflection about the midpoint reverses $R eta$, giving integral zero. The lemma needs the identity for every test, including ones supported entirely where $R$ is positive.
]

= When stationarity proves a minimum

Solving the Euler–Lagrange equation can give a candidate. The next question is harder. How can a test based on tiny perturbations compare the candidate with a distant competitor? Start by looking at the shape of the integrand.

== A tangent below the graph

A function $f$ on an interval is *convex* if the straight chord between any two points of its graph lies on or above the graph in between. For differentiable $f$ this implies
$ f(q)>=f(p)+f'(p)(q-p). $
Indeed, for $0<s<=1$ convexity gives
$ (f(p+s(q-p))-f(p))/s<=f(q)-f(p). $
Letting $s$ shrink to zero gives the tangent inequality. If $f''>0$ throughout, the slope increases strictly and the tangent inequality is strict for $q!=p$.

#plate[
  #panel(60, alt: "A rising straight line touches the convex curve at 1. At the marked negative argument q a dashed vertical segment separates the line from the curve.", {
    let p(x,y)=(43+24*x,53 - 13*y)
    let f(x)=calc.sqrt(1+x*x)
    let tangent(x)=(1+x)/calc.sqrt(2)
    seg(p(-1.52,0),p(3.08,0),c:muted,w:.55pt)
    seg(p(0,0),p(0,3.65),c:muted,w:.55pt)
    trace(range(-75,151).map(i=>p(i/50,f(i/50))))
    seg(p(-.93,tangent(-.93)),p(3,tangent(3)),c:rust,w:1.2pt)
    seg(p(-.85,f(-.85)),p(-.85,tangent(-.85)),c:muted,dash:"dashed")
    for x in (-.85,1) {point(..p(x,f(x)))}
    mark(16,19,[positive gap])
    mark(74,3,[$sqrt(1+p^2)$],c:accent)
    mark(91,38,[tangent],c:rust)
    mark(19,55,[$q$])
    mark(66,55,[1])
  })
][A tangent at slope variable $p=1$ supports the arc-length integrand from below. At $q$ the gap is strictly positive.]

== Apply the idea twice

Suppose that for each fixed $x$, the integrand $F(x,y,p)$ is jointly convex in the pair $(y,p)$. This means its restriction to each straight line in that pair of variables is convex. For now allow every $C^1$ curve with the prescribed endpoints. Then the difference of any two competitors is an allowed two-sided direction.

Take a stationary $u$ and any competitor $v=u+h$. Apply the tangent inequality at each $x$ along the line from $(u,u')$ to $(v,v')$. We get
$ F(x,v,v')-F(x,u,u')>=F_y (x,u,u')h+F_p (x,u,u')h'. $
Integrating yields
$ J[v]-J[u]>=delta J[u](h)=0. $
So $u$ is a global minimizer. If the tangent inequality is strict whenever the slopes differ, equality forces the continuous slopes to agree everywhere. One fixed value then makes the paths identical.

With extra constraints, a segment from $u$ to $v$ may allow motion only toward $v$. If each such segment is admissible, the same bound proves optimality as soon as the right derivative $delta J[u](v-u)>=0$ for every competitor.

#worked[The shortest graph between two points][
  For a graph $y(x)$, a short segment has length approximately $sqrt((Delta x)^2+(Delta y)^2)$. The arc-length integral is $J[y]=integral_a^b sqrt(1+(y')^2) dif x$.

  The integrand is independent of $y$, so $F_p=p/sqrt(1+p^2)$ must be constant on a stationary path. Its derivative with respect to $p$ is $(1+p^2)^(-3/2)>0$. This means $p$ is constant and the integrand is strictly convex in $p$. The line segment joining the endpoints is the unique shortest graph.

  For $(0,1)$ and $(3,5)$ it has equation $y=1+(4/3)x$ and length $3sqrt(1+16/9)=5$.
]

== Exact cost differences

For a quadratic functional the tangent gap has a particularly useful form. Consider
$ J[y]=integral_a^b (1/2 k(y')^2+1/2 q y^2-f y) dif x, $
where $k,q,f$ depend on $x$, $k$ is positive and continuously differentiable, $q>=0$, and $q,f$ are continuous. The equation is $-(k u')'+q u=f$. For any admissible difference $h$, direct expansion yields
$ J[u+h]-J[u]=delta J[u](h)+1/2 integral_a^b (k(h')^2+q h^2) dif x. $
At a stationary $u$ only the last integral remains. This proves uniqueness with fixed ends and turns an error in a curve into an exact loss in cost.

#pagebreak(weak: true)
#worked[Pay for a ripple][
  On $[0,1]$ take $k=1$, $q=4$, $h=c sin(n pi x)$ with positive integer $n$. Both squared sine and squared cosine integrate to $1/2$, so the cost increase is
  $ c^2/4 ((n pi)^2+4). $
  Doubling frequency quadruples only the slope contribution.
]

#plate[
  #panel(49, alt: "One curve has a single positive arch. The other reaches the same height but traces four half-waves, alternating above and below zero.", {
    let p(x,y)=(9+106*x,23 - 15*y)
    seg(p(0,0),p(1.04,0),c:muted)
    for (n,c) in ((1,accent),(4,rust)) {
      trace(range(241).map(i=>p(i/240,calc.sin(calc.pi*n*i/240))),c:c,w:1.05pt)
    }
    mark(58,1,[$n=1$],c:accent)
    mark(40,41,[$n=4$],c:rust)
    mark(6,26,[0])
    mark(115,26,[1])
  })
][Two errors of identical maximum height. Rapid oscillations increase the integral of squared slope.]

== Convex in which variables?

On $[0,1]$ with zero ends, take $F=p^2-16y^2$. Although $F_(p p)=2>0$, the stationary curve zero is a saddle. Indeed $h=sin(pi x)$ gives cost $(pi^2-16)/2<0$ and $h=sin(2pi x)$ gives positive cost. Scaling either test down preserves its sign.

#practice[
+ Find the shortest graph from $(1,-2)$ to $(5,1)$. Explain where uniqueness enters the proof.
+ Show that $F=(p-y)^2$ is jointly convex by restricting it to a line in $(y,p)$. Why is it not strictly convex in this pair?
+ For $J[y]=integral_0^1 ((y')^2/2-2y) dif x$ with zero endpoints, find the unique minimizer and its cost.
+ Let $k>=3$ and $q>=0$. A path with correct endpoints costs 0.06 above the optimum. Bound $integral_a^b (h')^2 dif x$ for its error $h$.
+ For $F=p^2-16y^2$ and zero ends show that cost is unbounded below. Does a stationary curve exist?
][
+ The line is $y=-2+(3/4)(x-1)$, of length $sqrt(4^2+3^2)=5$. Strict convexity in slope forces equality of derivatives for any other minimizer. The fixed endpoint then gives equality of functions.
+ On a line $(y+s u,p+s v)$ the expression is $(p-y+s(v-u))^2$, a quadratic with second derivative $2(v-u)^2>=0$. If $u=v!=0$, the expression stays constant along a nontrivial line, preventing strict convexity.
+ We have $y''=-2$ and $y=x(1-x)$. The quadratic gap with $k=1$, $q=0$ proves uniqueness. Substitution gives $1/2 integral_0^1(1-2x)^2 dif x-2integral_0^1 x(1-x) dif x=1/6-1/3=-1/6$.
+ The gap is at least $(3/2) integral_a^b (h')^2 dif x$. Therefore the requested integral is at most $(2/3)(0.06)=0.04$.
+ The cost at $c sin(pi x)$ equals $c^2(pi^2-16)/2$ and tends to $-infinity$ with increasing magnitude of $c$. Zero still satisfies the stationary equation $y''+16y=0$ and the endpoints.
]

= A missing variable gives a constant

Two symmetries simplify the Euler–Lagrange equation. Can we shift the graph vertically, or slide a piece horizontally, without changing its contribution?

== If the height is absent

When $F=F(x,p)$, the equation immediately gives $F_p=C$. This conserved quantity is a *first integral*, a relation involving the unknown function and its first derivative, with no second derivative.

#worked[Pay more for speed late in the journey][
  Minimize $J[y]=integral_0^1 (1+x)^2(y')^2 dif x$ with $y(0)=0$ and $y(1)=1$. Since $F_p=2(1+x)^2 y'$ is constant, write $y'=K/(1+x)^2$. Integration from zero yields $y=K x/(1+x)$. The last condition gives $K=2$.

  This path moves faster at the start because a given speed costs more near the end. Strict convexity in slope proves the minimum. Its cost is $4integral_0^1(1+x)^(-2) dif x=2$, compared with $7/3$ for uniform motion.
]

== If the horizontal position is absent

Along a smooth stationary curve put $p=y'$. The product and chain rules give
$ (dif)/(dif x)(F-p F_p)
  =F_x+F_y p+F_p p'-p' F_p-p (dif)/(dif x)F_p
  =F_x. $
When $F$ has no explicit $x$, the *Beltrami identity* follows,
$ F-y'F_p=C. $
It is useful at a horizontal tangent, where the value of $C$ can often be read off. In recovering a solution, keep the original equation available. Differentiating the identity gives the Euler–Lagrange equation multiplied by $y'$ up to sign, so a horizontal interval deserves a separate check.

== A surface between two rings

Rotate a positive profile $y(x)$ about the $x$ axis between rings of radius $R>0$ at $x=plus.minus d$ with $d>0$. A band swept by an arc of length $dif s$ has area $2pi y dif s$, giving
$ S[y]=2pi integral_(-d)^d y sqrt(1+(y')^2) dif x, quad y(plus.minus d)=R. $
We allow continuous piecewise $C^1$ competitors and first look for smooth stationary profiles.

#plate[
  #panel(74, alt: "Equal end rings at minus d and d are joined by a smooth surface. The circular sections shrink toward the central neck and grow again symmetrically.", {
    let p(x,t)=(62+38*x+9*calc.cosh(x)*calc.cos(t),36+17*calc.cosh(x)*calc.sin(t))
    seg((5,36),(119,36),c:muted,dash:"dotted")
    for t in (0deg,45deg,90deg,135deg,180deg,225deg,270deg,315deg) {
      trace(range(-60,61).map(i=>p(i/60,t)),c:if t==90deg or t==270deg {accent} else {rulecolor},w:if t==90deg or t==270deg {1.3pt} else {.61pt})
    }
    for x in (-1,-.66,-.33,0,.33,.66,1) {
      trace(range(91).map(i=>p(x,4deg*i)),c:if calc.abs(x)==1 {rust} else {muted},w:if calc.abs(x)==1 {1.15pt} else {.5pt})
    }
    mark(18,65,[$x=-d$])
    mark(95,65,[$x=d$])
    mark(56,6,[neck])
  })
][A meridian curve generates the whole surface by rotation. Cross sections are circles, shown here as ellipses. A smaller neck reduces circumference but makes the sides steeper.]

Drop the constant $2pi$. With $F=y sqrt(1+p^2)$, the Beltrami identity gives
$ y/sqrt(1+p^2)=a>0. $
The full Euler–Lagrange equation is $y y''=1+(y')^2$. Combine the two to get $y''=y/a^2$ without dividing by the slope. Recall
$ cosh t=(e^t+e^(-t))/2, quad sinh t=(e^t-e^(-t))/2. $
The general solution is $A cosh(x/a)+B sinh(x/a)$. Equal endpoint values force $B=0$. The slope at zero is now zero, so the first integral gives $A=a$. The surface generated by
$ y=a cosh(x/a), quad R=a cosh(d/a) $
is a *catenoid*. The neck radius is $a$.

== There can be two stationary surfaces

Set $w=d/a$. The boundary equation becomes $d/R=w/(cosh w)$. This last function starts at zero, then rises and falls back toward zero. Its derivative has the sign of $1-w tanh w$, where $tanh w=(sinh w)/(cosh w)$. The product $w tanh w$ increases from zero to infinity for $w>0$, so there is one maximum.

#plate[
  #panel(61, alt: "The graph of w divided by hyperbolic cosine of w rises from zero, peaks above one half, then falls through one half a second time.", {
    let p(w,z)=(9+24*w,49 - 63*z)
    seg(p(0,0),p(4.55,0))
    seg(p(0,0),p(0,.725))
    trace(range(221).map(i=>p(i/50,i/50/calc.cosh(i/50))))
    seg(p(0,.5),p(4.4,.5),c:rust,dash:"dashed")
    for w in (.589388,2.1268) {
      seg(p(w,0),p(w,.5),c:muted,dash:"dotted")
      point(..p(w,.5))
    }
    for w in range(5) {mark(8+24*w,53,str(w))}
    mark(1,16,[0.5],c:rust)
    mark(34,0,[$w\/cosh w$],c:accent)
    mark(119,47,[$w$])
  })
][At $d/R=0.5$ the two intersections are near 0.5894 and 2.1268. They yield two different radii for the same pair of rings.]

#worked[Compare the actual areas][
  Substituting the profile gives $sqrt(1+(y')^2)=cosh(x/a)$. With $t=x/a$ and $2cosh^2 t=1+cosh(2t)$ we obtain
  $ S=2pi a^2(w+1/2 sinh(2w)). $
  Since $R=a cosh w$, division by $2pi R^2$ gives $tanh w+w/(cosh^2 w)$. For the two roots above, the ratios are about 0.954 and 1.090. The thinner neck has greater area than another admissible profile, so it cannot be a global minimizer.

  We can check this comparison without relying on the rounded ratios. At either root, $cosh w=2w$. The area ratio is therefore $(sqrt(4w^2-1)+1/2)/(2w)$. Since $w>=1/2$, squaring shows this exceeds one exactly when $w>5/8$. The two roots straddle $5/8$, since $cosh(5/8)<5/4$ and $w/(cosh w)$ there exceeds $1/2$. For the last inequality, compare the series for $cosh t$ with $1/(1-t^2/2)$, using $(2n)!>=2^n$ at $t=5/8$.
]

#plate[
  #panel(61, alt: "At the midpoint the wider neck has radius about 0.848 and the narrower one about 0.235. A third path descends steeply to a long, nearly axial section.", {
    let p(x,y)=(60+92*x,51 - 44*y)
    seg(p(-.55,0),p(.55,0),c:muted)
    for (a,c) in ((.84833794,accent),(.23509499,rust)) {
      trace(range(-100,101).map(i=>p(i/200,a*calc.cosh(i/(200*a)))),c:c,w:1.25pt)
      point(..p(0,a),c:c)
    }
    trace((p(-.5,1),p(-.43,.07),p(.43,.07),p(.5,1)),c:muted,dash:"dashed",w:.84pt)
    mark(49,3,[$a=0.848$],c:accent)
    mark(47,29,[$a=0.235$],c:rust)
    mark(6,53,[$-0.5$])
    mark(103,53,[0.5])
    mark(114,49,[$x$])
  })
][Two stationary profiles between unit rings. A third, piecewise linear profile in dashes keeps a small radius over most of the span.]

The last comparison leaves the thick-neck candidate to be tested against all profiles. The usual convexity argument encounters a difficulty. For $F=y sqrt(1+p^2)$ the second partial $F_(y y)$ is zero while $F_(y p)=p/sqrt(1+p^2)$ is generally nonzero. The quadratic expression in a height change $h$ and a slope change $k$ includes $2F_(y p)h k$ but no $h^2$ term. At a point with $p!=0$, fixing a nonzero $k$ and choosing $h$ can make that expression negative. The integrand lacks joint convexity.

#practice[
+ For $F=(1+x)p^2$ on $[0,1]$ and endpoint heights 0 and 1, find the minimizing curve.
+ Derive $y y''=1+(y')^2$ directly from the surface area integrand.
+ A constant profile $y=R$ satisfies the Beltrami identity for the rings. Why does it fail the stationarity test?
+ For $R=1$, $d=0.5$, find the two neck radii from the approximate roots. Which solution has larger endpoint slopes in magnitude?
+ Build a competitor that falls linearly from $R$ to $epsilon$ over horizontal distance $delta$ at each end and stays at $epsilon$ in between. Show its area tends to $2pi R^2$ as $epsilon,delta$ tend to zero. Why is this relevant to the thinner neck?
][
+ Constancy of $2(1+x)y'$ gives $y=C ln(1+x)+D$. The conditions force $D=0$ and $C=1/(ln 2)$. Strict convexity in slope proves uniqueness.
+ We have $F_p=y p/sqrt(1+p^2)$ and $F_y=sqrt(1+p^2)$. Differentiating $F_p$ gives $p^2/sqrt(1+p^2)+y y''/(1+p^2)^(3/2)$. Equating this to $F_y$ and multiplying by $(1+p^2)^(3/2)$ yields $y y''=1+p^2$.
+ The conserved expression is constant at $R$, yet the full equation would require $0=1$. Multiplication by $y'$ erased the equation for this horizontal profile.
+ The values $a=d/w$ are about 0.8483 and 0.2351. Since the endpoint slopes are $plus.minus sinh(w)$, the larger $w$ gives steeper ends and the smaller neck.
+ Each sloping part has length $sqrt(delta^2+(R-epsilon)^2)$ and average radius $(R+epsilon)/2$. The area divided by $2pi$ is therefore $(R+epsilon)sqrt(delta^2+(R-epsilon)^2)+epsilon(2d-2delta)$, tending to $R^2$. The thinner stationary surface has area above this limit at $d/R=0.5$. A sufficiently thin positive competitor already beats it.
]

= What survives a corner?

A route crosses a straight interface. Motion on either side has a constant speed, but the speeds differ. The quickest route may have a corner. If we demanded one smooth graph for the entire trip, we would exclude exactly the shape we need to find.

== Two pieces, one crossing height

Let the interface be the vertical line $x=0$. The start is $(-a,0)$ and the finish is $(b,H)$, with $a,b,H>0$. Speeds are $c_1$ to the left and $c_2$ to the right. Consider continuous piecewise smooth graphs traveling from left to right. A crossing at $(0,u)$ fixes the endpoints of both pieces. The shortest graph on each side is a line segment, so minimize
$ T(u)=sqrt(a^2+u^2)/c_1+sqrt(b^2+(H-u)^2)/c_2. $

#plate[
  #panel(77, alt: "The bent path rises steeply from (minus a, 0) on the left to (0, u) at a vertical interface. Its slope decreases as it continues right to (b, H).", {
    let p(x,y)=(54+8.8*x,65.2 - 8.8*y)
    seg(p(0,-.9),p(0,7.9),c:muted,w:1pt)
    seg(p(-4.5,4),p(5.4,4),c:muted,w:.5pt,dash:"dashed")
    trace((p(-3,0),p(0,4),p(4,7)),w:1.6pt)
    trace((p(-3,0),p(0,3),p(4,7)),w:.85pt,c:rust,dash:"dotted")
    trace(range(31).map(j=>(54 - 13*calc.cos(j*53.13deg/30),30+13*calc.sin(j*53.13deg/30))),c:muted,w:.7pt)
    trace(range(31).map(j=>(54+13*calc.cos(j*36.87deg/30),30 - 13*calc.sin(j*36.87deg/30))),c:muted,w:.7pt)
    for q in ((-3,0),(0,4),(4,7)) {point(..p(..q),c:ink)}
    mark(15,68,[$(-a,0)$])
    mark(93,2,[$(b,H)$])
    mark(41,23,[$(0,u)$])
    mark(34,36,[$theta_1$])
    mark(70,26,[$theta_2$])
    mark(5,12,[speed $c_1$],c:accent)
    mark(79,56,[speed $c_2$],c:accent)
    mark(57,66,[interface])
  })
][Measure angles from the horizontal normal to the boundary. The solid route spends more of the vertical climb in the faster medium. The dotted route goes straight.]

Differentiate with respect to the crossing height,
$ T'(u)=u/(c_1 sqrt(a^2+u^2))
 -(H-u)/(c_2 sqrt(b^2+(H-u)^2)). $
This derivative is negative at zero and positive at $H$. Both distance functions have strictly positive second derivative, so one crossing gives the unique minimum. For that crossing, both segments rise and
$ (sin theta_1)/c_1=(sin theta_2)/c_2. $
This is Snell’s law. Measuring from the interface itself would exchange the sines for cosines.

#worked[A bend that saves time][
  Take $a=3$, $b=4$, $H=7$, $c_1=4$, $c_2=3$. At $u=4$ both segment lengths are 5. The two terms of the derivative are $4/(4 dot 5)$ and $3/(3 dot 5)$, so this is the optimum. The time is $5/4+5/3=35/12$. At $u=3$ the segments lie on one line and the time is $(3sqrt(2))/4+(4sqrt(2))/3$, slightly longer.
]

== Match the boundary terms

For a graph with a fixed join at $x=s$, take one integrand on the left and another on the right. The height $y(s)$ is shared but free. Tests supported inside one side force its own Euler–Lagrange equation. After integration by parts the only remaining terms for fixed outer endpoints are
$ delta J=(P_- - P_+)eta(s), quad P=F_p. $
The subscripts refer to the two one-sided limits. The minus sign before $P_+$ comes from the lower limit of the right integral. Since $eta(s)$ is arbitrary, stationarity requires $P_-=P_+$.

In the travel problem $F=sqrt(1+p^2)/c$. Thus $P=p/(c sqrt(1+p^2))$. With $p=tan theta$ this is precisely $(sin theta)/c$. The geometry of refraction is a matching condition on the derivative of the integrand.

#worked[A string joined from two materials][
  On $[0,2]$ let $F=k p^2/2$ with $k=1$ on the first half and $k=3$ on the second. Fix $y(0)=0$, $y(2)=1$. Each half is straight. Writing $y(1)=u$, the slopes are $u$ and $1-u$. Matching $k p$ gives $u=3(1-u)$, hence $u=3/4$.

  At the join the slope drops by a factor of three. The transmitted quantity $k p$ stays continuous. The energy $u^2/2+3(1-u)^2/2$ is strictly convex in $u$, confirming the unique minimum.
]

#pagebreak(weak: true)
== If the location can also move

Move the join by $(delta s,delta u)$ to first order, keeping the integrands fixed. The chain rule gives the two vertical variations at the old join,
$ eta_- (s)=delta u-p_- delta s, quad eta_+ (s)=delta u-p_+ delta s. $
Each subtracts the rise along its own tangent.

#plate[
  #panel(59, alt: "Moving the join right by delta s adds p times delta s in height along the tangent. A vertical segment accounts for the rest of the change in height.", {
    seg((14,48.5),(94,8.5),c:muted,dash:"dashed")
    trace(((14,34),(74,4),(114,20)),c:accent,w:1.15pt)
    seg((45,18.5),(74,18.5),c:muted,w:.5pt,dash:"dotted")
    seg((45,33),(45,18.5),c:rust,w:1pt)
    mark(31,28,[$eta_- (s)$],c:rust)
    point(45,33,c:ink)
    point(74,4)
    seg((45,33),(74,33),c:muted,w:.7pt)
    seg((74,33),(74,18.5),c:muted,w:1.2pt)
    seg((74,18.5),(74,4),c:rust,w:1.3pt)
    mark(21,35,[old join])
    mark(54,38,[$delta s$])
    mark(78,26,[$p_- delta s$])
    mark(46,1,[new join],c:rust)
    mark(92,4,[$delta u-p_- delta s$],c:rust)
  })
][The dashed line is the old left tangent. The displacement is enlarged.]

The moving upper limit adds $F_- delta s$ to the left boundary term. Its total is $P_- delta u+(F_- -p_- P_-)delta s$. The right gives the negative of its counterpart. Independent shifts yield the *Weierstrass–Erdmann corner conditions*
$ P_-=P_+, quad F_- -p_- P_-=F_+ -p_+ P_+. $
A fixed interface forbids horizontal motion of the join. Only the first condition then applies.

#practice[
+ In the travel problem prove $T''(u)>0$ by differentiating both terms. Explain why the minimum lies between zero and $H$.
+ If $c_1=c_2$, find the optimal crossing height. Show it gives a single straight segment.
+ Replace the two string stiffnesses by positive numbers $k_1,k_2$. Find the join height for the same endpoints. Which side takes more of the height change?
+ A fixed join at $s$ carries an extra cost $V(y(s))$. Derive the new condition on $P_+-P_-$. Apply it to $V(u)=-Q u$.
+ Suppose a freely placed corner has the same strictly slope-convex integrand on both sides, with $F_(p p)>0$. Can it have two different one-sided slopes?
][
+ The derivative is $a^2/(c_1(a^2+u^2)^(3/2))+b^2/(c_2(b^2+(H-u)^2)^(3/2))$, strictly positive. Thus $T'$ increases from its negative value at 0 to its positive value at $H$, with one zero in between.
+ At equal speed the two acute angles agree. Their tangents give $u/a=(H-u)/b$, so $u=a H/(a+b)$. The two slopes are equal.
+ Solve $k_1 u=k_2(1-u)$ to get $u=k_2/(k_1+k_2)$ and $1-u=k_1/(k_1+k_2)$. The less stiff segment takes the greater change for unequal stiffnesses.
+ The added first variation is $V'(y(s))eta(s)$. The coefficient of $eta(s)$ now gives $P_+-P_-=V'(y(s))$. For $V=-Q u$ the jump is $-Q$.
+ At the same $(s,u)$ the function $p arrow.r F_p (s,u,p)$ increases strictly. Equality of its two values forces $p_-=p_+$, ruling out a slope jump.
]

= Let the endpoint choose its place

A taut string is fixed at its left end. The right end can slide vertically in a guide. A spring pulls that end toward a particular height. Which condition replaces the prescribed endpoint value? The answer comes from the term that disappeared when both endpoints were fixed.

== A free height at a fixed location

Let
$ J[y]=integral_a^b F(x,y,y') dif x+Phi(y(b)), $
with $y(a)$ fixed. First use variations supported away from $b$ to recover the Euler–Lagrange equation. With this equation satisfied, the first variation for a general direction with $eta(a)=0$ reduces to
$ delta J=(F_p (b,y(b),y'(b))+Phi'(y(b))) eta(b). $
A direction can take any desired value at $b$. Hence the coefficient must vanish. This is the *natural boundary condition*. With no terminal cost the result is $F_p (b)=0$, using shorthand for evaluation along the path.

If the *left* height is free, the integration-by-parts term there has the opposite sign. For a cost $Psi(y(a))$ the condition is $-F_p (a)+Psi'(y(a))=0$. Signs follow from which endpoint enters as the lower limit.

#worked[A spring at the right end][
  On $[0,L]$, take $y(0)=0$, $F=k p^2/2$, $Phi(u)=K(u-H)^2/2$ with $k,K>0$. The interior solution is a straight line $y=m x$. The endpoint equation is
  $ k m+K(m L-H)=0, quad m=(K H)/(k+K L). $
  For $k=2$, $K=3$, $L=2$, $H=4$, this gives $m=1.5$ and $y(L)=3$. The spring’s pull $K(H-y(L))=3$ balances $k m$. Strict convexity in slope and the fixed left height prove uniqueness.
]

#plate[
  #panel(65, alt: "A straight string rises from a fixed point to a sliding end at x equal to L. A vertical spring connects that end to a fixed point at height H.", {
    seg((90,3),(90,59),c:muted,w:.95pt)
    seg((9,56),(102,56),c:muted,w:.57pt)
    seg((10,56),(90,20),c:accent,w:1.6pt)
    trace(((90,20),(90,18),(87,17),(93,15),(87,13),(93,11),(90,10),(90,8)),c:rust,w:1.06pt)
    point(10,56,c:ink)
    point(90,20)
    point(90,8,c:ink)
    mark(4,59,[fixed])
    mark(34,31,[string],c:accent)
    mark(96,6,[$H$])
    mark(96,19,[$y(L)$],c:rust)
    mark(84,59,[$L$])
    mark(71,11,[spring],c:rust)
  })
][The guide fixes the horizontal coordinate. The endpoint height can change. A stiffer terminal spring brings it closer to its preferred height.]

== A point that can move in both coordinates

Now allow the right endpoint $(b,Y)$ to move along a smooth target curve. A first-order change $(delta b,delta Y)$ in its coordinates produces the vertical change $eta(b)=delta Y-y'(b)delta b$ at the previous horizontal location. The shifting upper integration limit contributes $F(b)delta b$.

Writing $P=F_p$ and $p=y'$ at the right end, and allowing a terminal cost $Phi(b,Y)$, we obtain the boundary expression
$ (F-p P+Phi_b)delta b+(P+Phi_Y)delta Y. $
This must vanish for every allowed endpoint displacement at a stationary curve. In particular, if the target is $Y=g(b)$ then $delta Y=g'(b)delta b$, giving the *transversality condition*
$ F-p P+Phi_b+(P+Phi_Y)g'(b)=0. $
This equation assumes the endpoint can move either way along the target.

#worked[Meet a line by the shortest graph][
  From the origin, reach any point $(b,2-b)$ with $b>0$ using a graph of minimum length. There is no terminal cost. The interior graph is straight. For $F=sqrt(1+p^2)$ we have $P=p/sqrt(1+p^2)$ and $F-p P=1/sqrt(1+p^2)$. Thus the condition becomes $1+p g'(b)=0$.

  Here $g'=-1$, so $p=1$. The endpoint lies on both $y=x$ and $y=2-x$, giving $(1,1)$. Its squared distance from the origin is smallest because $b^2+(2-b)^2=2(b-1)^2+2$. The shortest path meets the target at a right angle.
]

#plate[
  #panel(63, alt: "Three segments run from the origin to the line y equals 2 minus x. The middle one ends at (1, 1) and meets the line at a right angle.", {
    let p(x,y)=(29+23*x,54 - 23*y)
    seg(p(-.5,0),p(2.45,0),c:muted)
    seg(p(0,-.25),p(0,2.25),c:muted)
    seg(p(-.15,2.15),p(2.2,-.2),c:rust,w:1.15pt)
    for x in (.36,1,1.72) {
      seg(p(0,0),p(x,2 - x),c:if x==1 {accent} else {muted},w:if x==1 {1.4pt} else {.68pt},dash:if x==1 {"solid"} else {"dashed"})
      point(..p(x,2 - x))
    }
    trace((p(.89,.89),p(1,.78),p(1.11,.89)),c:ink,w:.65pt)
    mark(55,22,[$(1,1)$])
    mark(15,55,[start])
    mark(75,14,[$y=2-x$],c:rust)
  })
][For length, the endpoint expression is the dot product of the path’s unit tangent with the displacement along the target. A right angle makes it zero.]

== The cost of choosing a duration

For $y(0)=0$ and $y(T)=D>0$ with free time $T>0$, take $F=1+p^2/2$. The constant term charges for elapsed time. A horizontal movement of the endpoint has $delta Y=0$, so $F-p P=1-p^2/2=0$. The positive velocity is $sqrt(2)$, giving $T=D/sqrt(2)$. At each fixed $T$ the straight path minimizes cost by Lesson 1. Its cost $T+D^2/(2T)$ is strictly convex in $T$, confirming the global minimum.

#practice[
+ A string has $y(0)=1$, integrand $F=(p-2)^2/2$ and free right height at $x=3$. Find the natural condition and minimizer.
+ In the spring example find the limits of the right height as $K$ tends to zero and to infinity. Interpret each.
+ On $[0,1]$, minimize $integral_0^1 (y')^2/2 dif x+y(0)^2$ with $y(1)=3$ and free left height.
+ From $(0,0)$ find the shortest graph to $y=5-2x$ with positive terminal $x$. Use transversality and verify by distance.
+ Replace the duration charge 1 by $c>0$. Find the optimum speed and duration for distance $D$. What happens when the charge is zero?
][
+ Since $F_p=p-2$, the right condition is $y'(3)=2$. Constancy of $F_p$ gives the same slope everywhere, so $y=1+2x$. This attains zero cost.
+ The endpoint is $K H L/(k+K L)$. It tends to zero for vanishing spring stiffness, leaving a horizontal string. It tends to $H$ as $K$ grows, enforcing the preferred height in the limit.
+ Put $y=m x+b$. The left condition is $-m+2b=0$ and the right one gives $m+b=3$. Thus $b=1$, $m=2$. Convexity with one fixed end proves uniqueness.
+ The slope satisfies $1-2p=0$, giving $p=1/2$. Intersecting $y=x/2$ with the target yields $(2,1)$. The squared distance is $x^2+(5-2x)^2=5(x-2)^2+5$, minimized at 2.
+ The free-time condition is $c-p^2/2=0$, so speed is $sqrt(2c)$ and time $D/sqrt(2c)$. The minimized-over-paths cost for fixed time is $c T+D^2/(2T)$. At $c=0$ it decreases toward zero as time grows, with no finite minimizing duration.
]

= A constraint on the whole curve

A light ribbon is stretched between two pins at equal height. Choose its graph above the baseline so that it encloses a prescribed area, while keeping its squared slope cost as low as possible. The endpoints say what happens at two places. An area requirement couples every place to every other.

For a first calculation allow signed heights. On $[0,1]$ require $y(0)=y(1)=0$ and
$ A[y]=integral_0^1 y dif x=M>0, quad J[y]=1/2 integral_0^1(y')^2 dif x. $
If our eventual winner is nonnegative, it also wins among the graphs confined above the baseline.

== Which variations keep the area?

A fixed-end perturbation $y+epsilon eta$ has area $M+epsilon integral_0^1 eta dif x$. Thus only directions with zero integral preserve the constraint. A bump above the graph has to be paid for by an equal signed area below it.

#plate[
  #panel(62, alt: "The original and perturbed arches meet at both endpoints and at one half. Shading between the arches moves area from one side to the other.", {
    let p(x,y)=(8+107*x,50 - 37*y)
    let f(x)=4*x*(1 - x)
    let g(x)=f(x)*(1+1.3*(x - .5))
    for i in range(1,80) {
      let x=i/80
      seg(p(x,f(x)),p(x,g(x)),c:if x < .5 {rgb("EAC6B2")} else {rgb("A4D5CF")},w:2.9pt)
    }
    seg(p(0,0),p(1,0),c:muted)
    trace(range(121).map(i=>p(i/120,f(i/120))),c:ink,w:.82pt,dash:"dashed")
    trace(range(121).map(i=>p(i/120,g(i/120))),c:accent,w:1.1pt)
    mark(11,11,[removed],c:rust)
    mark(85,2,[added],c:accent)
    mark(7,54,[0])
    mark(58,54,[0.5])
    mark(113,54,[1])
  })
][The change in height is odd about the midpoint. Each narrow strip removed on the left is matched by an equal strip added on the right.]

The fundamental lemma needs every test, so we must first account for the missing directions. Choose one fixed-end function $w$ of integral one, such as $w=6x(1-x)$. From an arbitrary fixed-end test $h$, form
$ eta=h-w integral_0^1 h dif x. $
This direction has zero area. At the constrained minimum $delta J[y](eta)=0$. By linearity of the first variation,
$ delta J[y](h)=lambda integral_0^1 h dif x, quad lambda=delta J[y](w). $
Thus $J-lambda A$ is stationary for *all* fixed-end tests. The scalar $lambda$ is a *Lagrange multiplier*. It is one number because we imposed one scalar area condition.

== Solve the augmented equation

#worked[The cheapest area][
  For $F=p^2/2-lambda y$ the equation is $y''=-lambda$. Zero endpoints give $y=(lambda/2)x(1-x)$. Since $integral_0^1 x(1-x) dif x=1/6$, we have $M=lambda/12$. Therefore
  $ y=6M x(1-x), quad lambda=12M. $
  This curve is positive inside. Its squared slope cost is
  $ J[y]=18M^2 integral_0^1(1-2x)^2 dif x=6M^2. $
]

For any other admissible graph $y+h$, the linear term in the cost difference is $lambda integral_0^1 h dif x=0$. The remaining term is $1/2 integral_0^1 (h')^2 dif x$, positive unless $h=0$. This is a global uniqueness proof.

The least cost as a function of $M$ is $V(M)=6M^2$. Notice that $V'(M)=12M=lambda$. For a small increase $Delta M$ the cost rises by $lambda Delta M+6(Delta M)^2$. The multiplier has the units and meaning of marginal cost per unit area under the convention $J-lambda A$.

#plate[
  #panel(51, alt: "The minimum cost curve rises as six times area squared. A rising line touches the graph at area 0.6 and otherwise stays below it.", {
    let p(m,v)=(11+88*m,43 - 5*v)
    seg(p(0,0),p(1.18,0))
    seg(p(0,0),p(0,8))
    trace(range(111).map(i=>p(i/100,6*i*i/10000)))
    seg(p(.3,0),p(1.1,7.2*1.1 - 2.16),c:rust,w:.95pt)
    seg(p(.6,0),p(.6,2.16),c:muted,dash:"dashed")
    point(..p(.6,2.16))
    mark(60,46,[0.6])
    mark(117,42,[$M$])
    mark(1,2,[$V$])
    mark(20,10,[$V=6M^2$],c:accent)
    mark(88,34,[slope 7.2],c:rust)
  })
][The supporting line at area 0.6 has slope $12(0.6)=7.2$. It predicts the first-order cost of changing the area.]

== If the constraint is nonlinear

Impose $A[y]=M$ and assume $J,A$ are continuously differentiable in the parameters of each two-direction family below. The test $delta A[y](eta)=0$ preserves the constraint to first order. Yet $y+epsilon eta$ can still miss the prescribed value.

Suppose a fixed-end direction $w$ has $delta A[y](w)!=0$. For a fixed-end test $h$, form
$ G(s,t)=A[y+s h+t w]-M. $
It vanishes at the origin and has nonzero partial derivative in $t$ there. The implicit function theorem for continuously differentiable $G$ gives a differentiable correction $t(s)$ near zero with $t(0)=0$ and $G(s,t(s))=0$. Differentiating this identity gives
$ t'(0)=-(delta A[y](h))/(delta A[y](w)). $
At a constrained minimum the derivative of $J$ along this corrected family also vanishes. Substitution yields
$ delta J[y](h)=lambda delta A[y](h), quad
  lambda=(delta J[y](w))/(delta A[y](w)). $
Thus the same multiplier rule survives under the nonzero derivative assumption.

#worked[Why the assumption matters][
  If $A[y]=integral_0^1 y^2 dif x=0$, the only continuous competitor is zero. It minimizes $J[y]=integral_0^1 y dif x$ within that class. But $delta A[0]$ vanishes in every direction, while $delta J[0](x(1-x))=1/6$. No finite scalar can turn the former into the latter.
]

#practice[
+ For $M=1/3$ in the ribbon problem find the minimizer, its peak height, cost and multiplier.
+ Repeat the calculation on $[0,L]$, keeping total signed area $M$ and zero endpoints. How does the cost depend on $L$?
+ Construct a fixed-end area-preserving direction from $h=x^2(1-x)$ using $w=6x(1-x)$. Check its integral.
+ Assume the nonlinear constraint $integral_0^1 y^2 dif x=1$. Give a fixed-end direction with nonzero constraint derivative when the endpoints of $y$ are zero. Derive the augmented equation for the squared slope cost.
+ For $M=0.5$ predict the change in minimum cost when the area increases to 0.51 using the multiplier. Compare with the exact increase.
][
+ The profile is $2x(1-x)$ with peak $1/2$ at the midpoint. The cost is $6/9=2/3$ and $lambda=4$.
+ Solving $y''=-lambda$ with zero ends gives $y=(lambda/2)x(L-x)$. Integration gives $M=lambda L^3/12$, so $y=6M x(L-x)/L^3$. Its cost is $6M^2/L^3$. The positive quadratic gap still proves uniqueness.
+ The integral of $h$ is $1/3-1/4=1/12$. Subtract $w/12$ to obtain $eta=x(1-x)(x-1/2)$. Its antisymmetry gives integral zero.
+ Take $w=y$, which respects the zero endpoints. Then $delta A[y](w)=2integral_0^1 y^2 dif x=2$. This auxiliary direction need not preserve the constraint. With $F=p^2/2-lambda y^2$ the equation is $y''+2lambda y=0$.
+ The slope $lambda=12(0.5)=6$ predicts $6(0.01)=0.06$. The exact change is $6(0.51^2-0.5^2)=0.0606$. The difference $0.0006=6(0.01)^2$ is the quadratic correction.
]

= The quickest descent above a floor

A bead starts from rest on a frictionless wire. Its destination is a horizontal distance $D>0$ away and a vertical distance $Y>0$ lower. The track may touch the floor at depth $Y$ but cannot go below it. When does it pay to reach the floor early and travel along it?

This is a version of the *brachistochrone*, the problem of least travel time under gravity. We begin with $D>=pi Y/2$, including the initial point where the speed is zero, then extend the argument to closer destinations.

== The singular starting point

Measure $y$ downward from the start, so $0<y(x)<=Y$ for $0<x<=D$. Assume constant gravitational acceleration $g>0$ and conservation of mechanical energy. A drop through $y$ gives speed $v=sqrt(2g y)$. Dividing the arc element by speed gives
$ T[y]=1/sqrt(2g) integral_0^D sqrt(1+(y')^2)/sqrt(y) dif x. $
We admit graphs continuous from $(0,0)$ to $(D,Y)$, piecewise $C^1$ away from zero, with finite time and no energy loss even at corners. Take the integral as a limit from positive lower endpoints. A vertical tangent at departure is allowed.

#plate[
  #panel(57, alt: "A curved track drops below the straight route immediately after the start. It joins the horizontal floor before the finish and continues along it.", {
    let p(x,y)=(8+24*x,7+19*y)
    let c(t)=p(t - calc.sin(t),1 - calc.cos(t))
    seg(p(0,2),p(4.6,2),c:muted,w:.65pt)
    seg(p(0,0),p(4.3,2),c:rust,dash:"dashed",w:.88pt)
    trace(range(181).map(i=>c(calc.pi*i/180))+(p(4.3,2),),w:1.5pt)
    for q in (p(0,0),p(4.3,2),p(calc.pi,2)) {point(..q,c:ink)}
    mark(13,4,[start])
    mark(61,14,[straight track],c:rust)
    mark(72,49,[contact])
    mark(105,49,[finish])
    mark(8,49,[floor])
  })
][Depth increases downward. The solid candidate descends steeply, reaches the floor with a horizontal tangent and continues over the last part at maximum speed.]

#pagebreak(weak: true)
#worked[A straight comparison][
  The straight track has $y=Y x/D$. Its time is
  $ T_"line"=(2sqrt(D^2+Y^2))/sqrt(2g Y). $
  To obtain it, the integral of $x^(-1/2)$ from zero to $D$ is $2sqrt(D)$. An unbounded integrand can have a finite improper integral.
]

== Find a candidate in the interior

On a smooth portion with $0<y<Y$, drop the constant factor $1/sqrt(2g)$. The integrand has no explicit $x$, so the Beltrami identity gives
$ 1/sqrt(y(1+(y')^2))=1/sqrt(2a) $
for some $a>0$. If an increasing profile reaches $Y$ horizontally, then $2a=Y$. We use this contact as a guess and will test it against every competitor.

Set $y=a(1-cos theta)$ for $0<theta<=pi$. On the increasing part,
$ y'=sqrt((2a-y)/y)=cot(theta/2). $
Since $(dif y)/(dif theta)=a sin theta$, division by $y'$ for $0<theta<pi$ gives $(dif x)/(dif theta)=a(1-cos theta)$. Integration from zero yields a *cycloid*,
$ x=a(theta-sin theta), quad y=a(1-cos theta). $
The tangent is vertical in the limit at zero and horizontal at $theta=pi$. The horizontal distance to contact is $D_*=pi a=pi Y/2$.

#worked[The clock on the cycloid][
  Differentiating the two coordinates gives
  $ (dif s)/(dif theta)=a sqrt((1-cos theta)^2+sin^2 theta)
    =2a sin(theta/2). $
  The speed is $2sqrt(g a)sin(theta/2)$. Their ratio simplifies to $sqrt(a/g)$, constant. The apparent singularity at departure has canceled in the time integral. From zero to $pi$ the time is $pi sqrt(a/g)$. Any remaining distance $D-D_*$ along the floor adds $(D-D_*)/sqrt(2g Y)$.
]

#pagebreak(weak: true)
== A lower bound for every path

Use $u dot v<=norm(u) norm(v)$ to compare even paths that climb again. For $p=y'$ set
$ u=(1,p), quad v=(1/sqrt(Y),sqrt(1/y-1/Y)). $
The second vector has length $1/sqrt(y)$. We obtain
$ sqrt(1+p^2)/sqrt(y)>=1/sqrt(Y)+p sqrt(1/y-1/Y). $
Equality requires the two vectors to point in the same direction, hence $p=sqrt(Y/y-1)$. Exactly this slope occurs on the cycloid, and at depth $Y$ it is zero.

#plate[
  #panel(51, alt: "Two vectors leave a common point. The tangent u has horizontal component 1 and vertical component p. The comparison vector v is drawn at a steeper angle.", {
    let o=(12,39)
    pointer(o,(77,8),c:accent,w:1.25pt,size:3)
    pointer(o,(47,4),c:rust,w:1.25pt,size:3)
    seg((77,8),(77,39),c:muted,dash:"dotted")
    seg((12,39),(77,39),c:muted,dash:"dotted")
    mark(80,6,[$u=(1,p)$],c:accent)
    mark(45,0,[$v$],c:rust)
    mark(43,42,[1])
    mark(79,23,[$p$])
  })
][Component space with positive second coordinate upward. At each depth $v$ is fixed. Aligning $u$ with it gives equality.]

Define $G(y)=integral_0^y sqrt(1/s-1/Y) dif s$. It is continuous at zero since the integrand is bounded above by $1/sqrt(s)$. At positive depths the second term equals $(dif)/(dif x) G(y(x))$.

Integrate from a positive lower endpoint, splitting at corners. The differences telescope even on a track that rises again. Passing to zero gives
$ sqrt(2g) T[y]>=D/sqrt(Y)+G(Y). $
Set $s=Y sin^2 u$ to evaluate the last term,
$ G(Y)=2sqrt(Y) integral_0^(pi/2) cos^2 u dif u=(pi sqrt(Y))/2. $
The proposed path attains equality on both pieces and so minimizes time globally.

== When the destination is closer

For $D<pi Y/2$, the equality curve above needs too much horizontal distance. Introduce a *virtual* bottom at depth $Z>Y$. Replace $Y$ by $Z$ only in the comparison vector, keeping the actual target $(D,Y)$. The same argument gives
$ sqrt(2g) T[y]>=D/sqrt(Z)+integral_0^Y sqrt(1/s-1/Z) dif s. $
Equality now calls for $y'=sqrt(Z/y-1)$. This is a cycloid with $2a=Z$, stopped before its horizontal tangent. We need to choose $Z$ so it reaches depth $Y$ at the right distance.

#worked[Fit a shorter cycloid][
  The required horizontal distance is
  $ d(Z)=integral_0^Y sqrt(y/(Z-y)) dif y. $
  Increasing $Z$ decreases the integrand strictly for $y>0$. The bound $d(Z)<=Y sqrt(Y/(Z-Y))$ gives limit zero as $Z$ grows.

  In the cycloid formula put $theta=arccos(1-2Y/Z)$. Then $d(Z)=(Z/2)(theta-sin theta)$, continuous for $Z>=Y$ and equal to $pi Y/2$ at $Z=Y$. Thus exactly one $Z>Y$ fits any shorter positive distance. Its cycloid segment attains the new bound and ends with a positive slope.
]

#practice[
+ Show that $y(1+(y')^2)=2a$ for the parametric cycloid by using half-angle identities.
+ At $D=D_*$ compare the straight travel time with the cycloid time. Give their ratio independently of $g$ and $Y$.
+ For $Y=2$, $D=5$ and $g=10$ in consistent units, calculate the contact distance and minimum time.
+ Explain why the equality condition rules out an upward part of positive length in an optimal track for $D>=D_*$.
+ Suppose near departure $y=C x^alpha$ exactly, with $C>0$ and $alpha>0$. Find the range of $alpha$ giving finite time near zero. Consider separately $alpha<1$ and $alpha>=1$.
][
+ With $y=2a sin^2(theta/2)$ and $y'=cot(theta/2)$ we have $1+(y')^2=1/sin^2(theta/2)$. The product is $2a$.
+ The cycloid time is $pi sqrt(Y/(2g))$. Insert $D=pi Y/2$ into the straight formula and divide. The ratio is $sqrt(4+pi^2)/pi approx 1.185$, with the straight line slower.
+ Here $a=1$, so contact occurs at $D_*=pi$. The minimum time is $pi/sqrt(10)+(5-pi)/sqrt(40)=(5+pi)/sqrt(40) approx 1.287$.
+ The required equality slope is nonnegative. On any smooth interval with $y'<0$ the inequality is strict. Such a piece would add a positive amount to the integral above a bound already attained.
+ For $0<alpha<1$ the slope grows without bound. The integrand is asymptotic to $abs(y')/sqrt(y)=alpha sqrt(C)x^(alpha/2-1)$, integrable since the exponent exceeds $-1$. For $alpha>=1$ the numerator tends to a positive finite value and the integrand behaves like a constant times $x^(-alpha/2)$. This is integrable precisely for $alpha<2$. Combining gives $0<alpha<2$.
]

= Can a buckle lower the cost?

Consider a strip pinned at zero height at both ends of $[0,1]$. In a model with parameter $mu>=0$, slope costs energy and displacement saves energy,
$ J_mu [y]=integral_0^1 ((y')^2-mu y^2) dif x. $
The flat strip is stationary for every $mu$. Both partial derivatives of $p^2-mu y^2$ vanish at $(y,p)=(0,0)$. When can a small buckle lower the energy?

#plate[
  #panel(57, alt: "A single half-wave on the unit interval costs pi squared over two in squared slope. A full wave has the same height and costs four times as much.", {
    for n in range(1,3) {
      let p(x,y)=(6+(n - 1)*62+49*x,30 - 18*y)
      seg(p(0,0),p(1,0),c:muted,dash:"dashed")
      trace(range(161).map(i=>p(i/160,calc.sin(n*i*180deg/160))),c:if n==1 {accent} else {rust})
      for x in (0,1) {point(..p(x,0),c:ink)}
      mark(21+(n - 1)*62,1,if n==1 {[$sin(pi x)$]} else {[$sin(2pi x)$]})
      mark(5+(n - 1)*62,33,[0])
      mark(54+(n - 1)*62,33,[1])
      mark(21+(n - 1)*62,51,if n==1 {[$pi^2/2$]} else {[$(4pi^2)/2$]})
    }
  })
][Both profiles have the same integral of squared height. The numbers below give the integrals of squared slope. More oscillations demand a larger slope cost.]

#worked[Try one oscillation at a time][
  For $eta_n (x)=sin(n pi x)$, $n=1,2,...$, the integrals of $sin^2(n pi x)$ and $cos^2(n pi x)$ are both $1/2$ on the unit interval. Hence
  $ J_mu [epsilon eta_n]=epsilon^2/2 (n^2 pi^2-mu). $
  For $mu>pi^2$ the first mode lowers the cost. A sufficiently high mode raises it. Thus zero is a saddle. The two signs occur arbitrarily close to zero even in the $C^1$ norm.
]

For $mu<=pi^2$ every individual mode has nonnegative cost. Could a different shape succeed where each of these trials failed?

== The second variation

For the general integral $J=integral_a^b F(x,y,y') dif x$, take $F$ twice continuously differentiable. Along a fixed $C^1$ direction $eta$ vanishing at both ends, the *second variation* is
$ Q[eta]=(dif^2)/(dif epsilon^2) J[y+epsilon eta] bar.v_(epsilon=0). $
Apply the chain rule twice, as in the first variation, to obtain
$ Q[eta]=integral_a^b (F_(y y) eta^2+2 F_(y p) eta eta'+F_(p p) (eta')^2) dif x. $
With only fixed endpoint values, a local minimum requires $Q[eta]>=0$ for every such $eta$, since an ordinary function with a minimum at zero has nonnegative second derivative there. A negative direction rules out minimality.

#worked[Test the coefficient of the slopes][
  Suppose $F_(p p)<0$ at an interior point $x_0$ of the candidate. By continuity it is at most $-c$ on a small interval for some $c>0$. Let $psi(u)=(1-u^2)^2$ for $abs(u)<=1$ and zero elsewhere. Test with
  $ eta(x)=ell psi((x-x_0)/ell) $
  for small $ell>0$. Changing variable to $u=(x-x_0)/ell$, the slope term contributes at most $-c ell integral_(-1)^1 (psi')^2 dif u$. The integral is strictly positive.

  The mixed term is bounded in absolute value by a constant times $ell^2$, since $eta$ brings a factor $ell$ and $dif x$ brings another. The height term is bounded by a constant times $ell^3$. For small $ell$ the negative contribution dominates. This proves the necessary *Legendre condition* $F_(p p)>=0$ in the interior and, by continuity, at the ends.
]

#plate[
  #panel(48, alt: "Three continuously differentiable bumps centered at the same point have matching proportions. Narrower bumps have lower peaks but reach the same steepest slope.", {
    let p(x,y)=(61+52*x,40 - 30*y)
    seg(p(-1.09,0),p(1.09,0),c:muted)
    for (s,c) in ((1,accent),(.55,rust),(.27,ink)) {
      trace(range(-80,81).map(i=>p(s*i/80,s*calc.pow(1 - i*i/6400,2))),c:c,w:1.05pt)
    }
    for (x,c,v) in ((9,accent,1),(46,rust,.55),(87,ink,.27)) {
      seg((x,3),(x+7,3),c:c,w:1.1pt)
      mark(x+9,1.5,[$ell=#v$],c:c)
    }
    mark(59,42,[$x_0$])
  })
][Shrink both dimensions by the same factor. At corresponding points the slopes are unchanged, so the slope penalty dominates on a small interval.]

In the strip problem $F_(p p)=2$ for every $mu$. This local test misses the energy saving from a long buckle. We need a relation comparing the height of each entire curve with its slope.

== The sharp bound for pinned ends

For every $C^1$ curve $h$ with $h(0)=h(1)=0$ we will show
$ integral_0^1 (h')^2 dif x>=pi^2 integral_0^1 h^2 dif x. $
To discover the right square, seek equality for $h=sin(pi x)$. Its slope divided by its height is $b(x)=pi cot(pi x)$ inside the interval, so try $(h'-b h)^2$. Differentiating $b$ gives $b'+b^2=-pi^2$. Expanding and using the product rule yields
$ (h')^2-pi^2 h^2=(h'-b h)^2+(b h^2)'. $

Integrate first on $[r,1-r]$ with $0<r<1/2$. Near zero, $abs(h(x))<=x norm(h')_infinity$ and $x b(x)$ tends to 1. Thus $b h^2$ tends to zero. At the other end use $1-x$ in place of $x$ and the same reasoning. Let $r$ tend to zero. The boundary terms disappear, leaving the integral of a square. This proves the bound.

Equality requires $h'=b h$ at every interior point. Equivalently the derivative of $h(x)/sin(pi x)$ vanishes there. Thus $h=C sin(pi x)$, and any such multiple attains equality. The constant $pi^2$ cannot be increased.

#idea[The threshold][
  Below $pi^2$, $J_mu [h]>= (pi^2-mu) integral_0^1 h^2 dif x$, strictly positive for every nonzero admissible $h$. At $pi^2$ the minimizers are precisely the first-mode multiples. Above $pi^2$ arbitrarily large first-mode multiples drive the cost to $-infinity$ in this quadratic model.
]

#pagebreak(weak: true)
== What would be sufficient in general?

For a stationary $y$, a useful stronger condition is a *uniform* bound
$ Q[h]>=c integral_a^b (h^2+(h')^2) dif x $
with one $c>0$ for all fixed-end directions. Taylor expansion of $F$ at each $x$ then proves a strict local minimum in the $C^1$ norm. Here is why the word uniform matters.

The linear terms integrate to zero by stationarity. The quadratic terms integrate to $Q[h]/2$. The second partials vary uniformly little on a compact neighborhood of the graph when $norm(h)_(C^1)$ is small. Make the change in each second partial less than $c/4$ along every displacement segment. Using $2abs(h h')<=h^2+(h')^2$ in Taylor’s remainder bounds its integrated magnitude by
$ c/4 integral_a^b (h^2+(h')^2) dif x. $
This leaves a strictly positive cost increase for every nonzero small disturbance. The same neighborhood works for every direction.

#worked[Zero curvature in one direction][
  The functionals $J_(pi^2)[y]+integral_0^1 y^4 dif x$ and $J_(pi^2)[y]-integral_0^1 y^4 dif x$ have identical first and second variations at zero. The added term scales as $epsilon^4$. With the plus sign zero uniquely minimizes the cost by the sharp bound. With the minus sign any nonzero first-mode multiple beats zero. Higher powers decide the outcome on the directions where the quadratic term vanishes.
]

#practice[
+ Compute $Q[eta]$ for $F=p^2/2+x y p+y^2$. Simplify the mixed term by parts for fixed ends.
+ On the unit interval with zero ends, use the sharp bound to prove $J_4 [h]>= (1-4/pi^2) integral_0^1 (h')^2 dif x$.
+ Change variables to prove the sharp inequality on $[0,L]$. Identify the equality profiles.
+ Why does the Legendre condition hold at the flat strip even for $mu=16$? Give two directions of opposite sign for the second variation.
+ Consider $F=p^4-y^2$ on $[0,1]$ with zero ends. Test the Legendre condition at zero and study the cost along any one fixed direction. Is zero a local maximum in the $C^1$ norm? Try $n^(-3/2) sin(n pi x)$ as $n$ grows.
][
+ The formula gives $integral_a^b ((eta')^2+2x eta eta'+2eta^2) dif x$. Since $2x eta eta'=x(eta^2)'$, its integral is $-integral_a^b eta^2 dif x$. Thus $Q=integral_a^b ((eta')^2+eta^2) dif x$.
+ Multiply the bound $integral h^2<=pi^(-2)integral (h')^2$ by $-4$, reversing the inequality. Add $integral (h')^2$ to get the stated result.
+ Set $u(s)=h(L s)$. Then $integral_0^1 (u')^2 dif s=L integral_0^L (h')^2 dif x$ and $integral_0^1 u^2 dif s=(1/L) integral_0^L h^2 dif x$. Divide by $L$ to get constant $pi^2/L^2$. Equality holds precisely for $h(x)=C sin(pi x/L)$.
+ Here $F_(p p)=2>0$ regardless of $mu$. For $eta_n$ the second variation is $n^2 pi^2-16$. It is negative for $n=1$ and positive for $n=2$.
+ At zero $F_(p p)=12p^2=0$, meeting the necessary sign tests for both a minimum and a maximum. For fixed nonzero $eta$, $J[epsilon eta]=epsilon^4 integral (eta')^4- epsilon^2 integral eta^2<0$ for small nonzero $epsilon$. Yet $h_n=n^(-3/2) sin(n pi x)$ tends to zero in $C^1$ and has cost $3 pi^4/(8 n^2)-1/(2n^3)>0$, using the mean $3/8$ of $cos^4$. Thus zero is a saddle. The size allowed by each directional test depends on that direction.
]

= The price of bending

A camera must start and end at rest. The least-cost straight graph for squared speed violates both requirements. One way to make the changes of velocity count is to charge for squared acceleration. A similar expression models a thin elastic beam with small slopes, where we approximate curvature by the second derivative of displacement.

#plate[
  #panel(59, alt: "A rising S-shaped curve starts below the straight path, passes through it halfway and flattens above it toward the finish.", {
    let p(x,y)=(10+103*x,48 - 40*y)
    seg(p(0,0),p(1.04,0),c:muted)
    seg(p(0,0),p(0,1.08),c:muted)
    seg(p(0,0),p(1,1),c:rust,w:1pt,dash:"dashed")
    trace(range(141).map(i=>{
      let x=i/140
      p(x,3*x*x - 2*x*x*x)
    }))
    for x in (0,1) {
      seg(p(x - .066,x),p(x+.066,x),w:1pt)
      point(..p(x,x),c:ink)
    }
    mark(38,42,[slow start],c:accent)
    mark(64,3,[slow finish],c:accent)
    mark(21,21,[constant speed],c:rust)
    mark(7,51,[0])
    mark(112,51,[1])
    mark(118,47,[$t$])
  })
][The solid graph has prescribed heights and horizontal tangents. In the beam interpretation a clamp fixes both displacement and slope.]

== Integrate by parts twice

Use a fourth argument $q$ to represent $y''$, so $J[y]=integral_a^b F(x,y,y',y'') dif x$. Write $P=F_p$ and $M=F_q$ along a smooth candidate, assuming the indicated derivatives exist and are continuous. Testing with a $C^2$ direction $eta$ gives
$ delta J=integral_a^b (F_y eta+P eta'+M eta'') dif x. $
The last term needs two transfers of differentiation,
$ integral_a^b M eta'' dif x=[M eta'-M' eta]_a^b+integral_a^b M'' eta dif x. $

Combine this with one integration by parts of the middle term,
$ delta J=[(P-M')eta+M eta']_a^b $
$ quad + integral_a^b (F_y-P'+M'')eta dif x. $
Interior tests yield the fourth-order Euler–Lagrange equation
$ F_y-P'+M''=0. $
The fundamental lemma still works with $C^2$ tests. Use a bump with a third power at each edge so its first two derivatives vanish there.

For a fourth-order equation we generally need two conditions at each endpoint. A *clamped* end has fixed height and slope, so $eta=eta'=0$. At a *hinged* end only the height is fixed, leaving $eta'$ free and requiring $M=0$. At a completely free end with fixed horizontal coordinate, the two independent values of $eta,eta'$ require $P-M'=0$ and $M=0$. Here there is no additional terminal cost.

If a height is prescribed and the slope is free, the coefficient of $eta$ need not vanish. It measures the energy change per small change in that height at the right end, with opposite sign at the left. The support supplies the corresponding reaction. For instance, the two ends of a uniformly loaded beam can balance the load even when $M$ vanishes there.

#worked[Rest to rest in unit time][
  Minimize $J[y]=1/2 integral_0^1 (y'')^2 dif t$ with $y(0)=0$, $y(1)=1$, $y'(0)=y'(1)=0$. Now $P=0$ and $M=y''$. Thus $y^((4))=0$ and $y$ is cubic or lower. The initial data remove the constant and linear terms. For $y=A t^3+B t^2$ the remaining equations are $A+B=1$ and $3A+2B=0$. We get
  $ u(t)=3t^2-2t^3, quad u''(t)=6-12t. $
  Integration gives $J[u]=6$. For every other admissible motion $u+h$, the cross term $integral_0^1 u''h'' dif t$ vanishes by stationarity. Therefore
  $ J[u+h]-J[u]=1/2 integral_0^1 (h'')^2 dif t. $
  Equality forces $h$ to be linear, then zero by the endpoint heights. The cubic is the unique global minimizer.
]

== A beam under a uniform load

For $F=q^2/2-24y$, the interior equation is $y^((4))=24$. If we insist on zero displacement at both ends of $[0,1]$, does the choice of support change the midpoint displacement?

#plate[
  #panel(60, alt: "Both profiles vanish at the two supports. The hinged beam has a central deflection five times that of the clamped beam. Only the clamped profile ends horizontally.", {
    let p(x,y)=(10+103*x,49 - 133*y)
    seg(p(0,0),p(1,0),w:.8pt)
    for (j,c) in ((0,accent),(1,rust)) {
      trace(range(151).map(i=>{
        let x=i/150
        p(x,x*x*(1 - x)*(1 - x)+j*x*(1 - x))
      }),c:c,w:1.27pt)
    }
    for x in (0,1) {point(..p(x,0),c:ink)}
    mark(55,1,[hinged],c:rust)
    mark(54,34,[clamped],c:accent)
    mark(9,52,[0])
    mark(110,52,[1])
  })
][The hinged ends rotate. In this model those rotations allow a much larger deflection under the same load.]

#worked[Change only the supports][
  With zero slopes at the ends, $u=x^2(1-x)^2$ works. Its leading term is $x^4$ and its double zeros impose the four data. For hinges we need $v''(0)=v''(1)=0$. Since $u''(0)=u''(1)=2$, add $x(1-x)$, whose second derivative is $-2$. It keeps the endpoints and the fourth derivative unchanged.

  At the midpoint $u=1/16$ and $v=5/16$. The same squared-gap proof as for the camera applies in each class. The linear load term contributes to the first variation only.
]

== A smooth curve through three marks

Allow a flexible ruler to pass through $(0,0)$, $(1,1)$ and $(2,0)$ with no prescribed slopes. Minimize $1/2 integral_0^2 (y'')^2 dif x$ among $C^1$ curves that are $C^2$ on each closed piece. On each open piece a smooth stationary curve must be cubic or lower. The end slopes can vary freely, so $y''(0)=y''(2)=0$.

At the join, $eta(1)=0$, but the common $eta'(1)$ is free. Integrating by parts on each piece leaves the join term
$ (y''(1^-)-y''(1^+)) eta'(1). $
The second derivatives must agree. The third derivatives can jump because their boundary term multiplies the fixed-height variation. Such a piecewise cubic with continuous second derivative and zero second derivatives at the ends is a *natural cubic spline*.

#pagebreak(weak: true)
Try a symmetric curve. On $[0,1]$ the endpoint conditions remove the constant and quadratic terms. Imposing $y(1)=1$ and symmetry’s $y'(1)=0$ yields $y=(3x-x^3)/2$. Reflect this formula about $x=1$ for the second piece. Its second derivatives agree at the join. The boundary terms vanish and the squared-gap proof works again. The symmetry guess has produced a minimizer among all admissible curves.

#plate[
  #panel(59, alt: "The spline and the parabola agree at 0, 1 and 2. Both peak at 1. The spline stays slightly lower between the marked points.", {
    let p(x,y)=(7+52*x,48 - 41*y)
    let r(x)=calc.min(x,2 - x)
    let f(x)=(3*r(x) - calc.pow(r(x),3))/2
    seg(p(0,0),p(2,0),c:muted)
    seg(p(1,0),p(1,1),c:muted,dash:"dotted")
    trace(range(201).map(i=>p(i/100,f(i/100))),w:1.4pt)
    trace(range(201).map(i=>p(i/100,i*(200 - i)/10000)),c:rust,w:1pt,dash:"dashed")
    for x in (0,1,2) {point(..p(x,f(x)),c:ink)}
    mark(19,6,[parabola],c:rust)
    mark(74,28,[spline],c:accent)
    mark(5,51,[0])
    mark(58,51,[1])
    mark(110,51,[2])
  })
][Two twice continuously differentiable interpolants through the same marks. The spline straightens near either end and bends more tightly near the middle.]

A single parabola $x(2-x)$ would also fit. It has constant second derivative $-2$, giving cost $4$. A flexible ruler can do better by allowing the second derivative to vary. Check the size of the saving in the practice below.

#practice[
+ Derive the equation and the two natural conditions at a free right end for $F=(q^2+p^2)/2-f(x)y$.
+ For the rest-to-rest cubic, find the peak speed and largest absolute acceleration. Rescale for distance $D>0$ in time $T>0$.
+ Prove that the endpoint variations really can be independent. Construct cubics with zero height and slope at zero and final data $(1,0)$ or $(0,1)$ at one.
+ Compute the third derivative on each side of the spline join and the value of the bending cost. Why is the jump allowed?
+ Minimize $1/2 integral_0^1 (y'')^2 dif x$ with $y(0)=y'(0)=0$ and $y(1)=1$ but free final slope. Compare the cost with the clamped camera.
][
+ Here $F_y=-f$, $P=y'$ and $M=y''$. Hence $y^((4))-y''=f$. At the free end the coefficients of $eta$ and $eta'$ give $y'-y'''=0$ and $y''=0$.
+ The speed $6t(1-t)$ peaks at $t=1/2$ with value $3/2$. The linear acceleration reaches magnitude 6 at the ends. For $D u(t/T)$ the corresponding values are $3D/(2T)$ and $6D/T^2$ by the chain rule.
+ The first cubic is $3x^2-2x^3$. For the second take $x^2(x-1)$. Its double zero gives the initial data and its simple factor $x-1$ gives final height zero and derivative one. Linear combinations prescribe arbitrary final data. Reflection gives the analogous freedom at the other end.
+ On the left $y''=-3x$ and $y'''=-3$. Reflection reverses the third derivative to $+3$ on the right. Its jump multiplies $eta(1)=0$. By symmetry the cost is $2 dot 1/2 integral_0^1 9x^2 dif x=3$.
+ Write $y=A x^3+B x^2$. Now $A+B=1$ and $6A+2B=0$ from $M(1)=0$. Thus $y=(3x^2-x^3)/2$, $y''=3(1-x)$ and the cost is $3/2$ instead of 6. The free-end boundary term vanishes, giving the same nonnegative gap and uniqueness.
]

= A stretched membrane

Replace a string between two pins with a taut film stretched over a rectangular frame. The unknown is now a height $u(x,y)$ at every point of a rectangle $R=[0,a] times [0,b]$. Suppose a continuous load $f(x,y)$ favors upward displacement where $f$ is positive. Which slopes should we charge for?

#plate[
  #panel(69, alt: "A surface rises from a rectangular frame to a central high point. Two arched sections intersect at the top, one running in each coordinate direction.", {
    let p(x,y,z)=(10+66*x+36*y,56+9*x - 31*y - 31*z)
    let f(x,y)=calc.sin(x*180deg)*calc.sin(y*180deg)
    for j in range(11) {
      let y=j/10
      trace(range(81).map(i=>p(i/80,y,f(i/80,y))),w:.65pt,c:if j==5 {rust} else {accent})
      trace(range(81).map(i=>p(y,i/80,f(y,i/80))),w:.65pt,c:if j==5 {rust} else {accent})
    }
    mark(48,63,[$x$])
    mark(98,48,[$y$])
    mark(58,1,[$u$],c:rust)
  })
][Each colored centerline cuts out a one-dimensional profile. A small patch has a slope in each coordinate direction.]

The gradient $nabla u=(u_x,u_y)$ records the two slopes. Adopt the small-slope energy with unit tension
$ J[u]=integral.double_R (1/2 norm(nabla u)^2-f u) dif A, $
where $norm(nabla u)^2=u_x^2+u_y^2$. The double integral adds contributions over area. For a continuous integrand integrate first along rows with $y$ fixed and then over $0<=y<=b$, or first along columns and then over $x$.

For now fix $u=0$ on all four edges. Compare $C^1$ profiles on the closed rectangle. For example $u(x,y)=x(a-x)y(b-y)$ belongs to this class. A profile of the form $u=x(a-x)$ misses the two horizontal edges. A boundary condition now constrains values along whole segments.

Deriving an equation for a smooth candidate will take one integration by parts in each coordinate direction.

== A boundary term for each edge

Let $h$ be a $C^1$ direction, zero on the prescribed edges. The first variation is
$ delta J[u](h)=integral.double_R (u_x h_x+u_y h_y-f h) dif A. $
Hold $y$ fixed and integrate the first product in $x$. Assuming $u in C^2$, we get
$ integral_0^a u_x h_x dif x=[u_x h]_0^a-integral_0^a u_(x x) h dif x. $
The endpoint contribution at the right edge has a plus sign and that at the left a minus sign. Integrating these terms in $y$ gives integrals along the two vertical edges. The other product similarly gives integrals along the top and bottom edges.

#plate[
  #panel(64, alt: "Four arrows point away from a rectangle. The outward derivatives are minus u sub x on the left and u sub x on the right, minus u sub y below and u sub y above.", {
    let p(x,y)=(27+67*x,48 - 33*y)
    trace((p(0,0),p(1,0),p(1,1),p(0,1),p(0,0)),c:ink,w:.84pt)
    for (a,b) in ((p(.5,0),p(.5,-.27)),(p(.5,1),p(.5,1.27)),(p(0,.5),p(-.17,.5)),(p(1,.5),p(1.17,.5))) {
      pointer(a,b,w:1.2pt)
    }
    mark(4,29,[$-u_x$],c:accent)
    mark(109,29,[$u_x$],c:accent)
    mark(65,2,[$u_y$],c:accent)
    mark(65,54,[$-u_y$],c:accent)
    mark(57,29,[$R$])
    mark(91,50,[$a$])
    mark(21,13,[$b$])
    mark(22,50,[0])
  })
][The outward unit vector $n$ changes from edge to edge. Each signed derivative is the normal derivative $partial_n u=nabla u dot n$.]

Let $Delta u=u_(x x)+u_(y y)$, the *Laplacian*. Writing $partial R$ for the four edges and $dif s$ for length along them gives
$ delta J=integral_(partial R) h partial_n u dif s
    -integral.double_R (Delta u+f) h dif A. $
On a fixed boundary $h=0$. A nonzero continuous interior residual would have constant strict sign on a small rectangle. The product of two one-dimensional bumps supported there would give a nonzero integral. Thus the interior equation, called *Poisson’s equation*, is
$ -Delta u=f. $

== An exact load and response

#worked[A square frame][
  On the unit square let $f=2pi^2 sin(pi x)sin(pi y)$. Try $u=sin(pi x)sin(pi y)$, which vanishes on the four edges. Each pure second derivative is $-pi^2 u$. Adding and changing sign gives exactly the load. Hence $u$ is stationary.

  For any competitor $u+h$, the linear part of the cost change vanishes and the rest is
  $ J[u+h]-J[u]=1/2 integral.double_R norm(nabla h)^2 dif A. $
  Equality requires both slopes of $h$ to be zero everywhere. Then $h$ is constant along every row and every column. The fixed boundary gives $h=0$, proving a unique global minimum.
]

#plate[
  #panel(67, alt: "Four rounded square contours nest about the center of a unit square. At y equal to one half the cross section rises from zero to one and falls back to zero.", {
    let p(x,y)=(9+53*x,58 - 53*y)
    trace((p(0,0),p(1,0),p(1,1),p(0,1),p(0,0)),c:ink,w:.74pt)
    for j in range(1,5) {
      let h=j/5
      let x0=calc.asin(h)/180deg
      let path=range(161).map(i=>{
        let x=x0+(1 - 2*x0)*(1 - calc.cos(180deg*i/160))/2
        let y=calc.asin(calc.min(1,h/calc.sin(180deg*x)))/180deg
        p(x,y)
      })
      trace(path+path.rev().map(q=>(q.at(0),63 - q.at(1))),w:.86pt)
    }
    seg(p(0,.5),p(1,.5),c:rust,dash:"dashed",w:.95pt)
    mark(5,60,[0])
    mark(61,60,[1])
    mark(4,3,[1])
    let q(x,y)=(75+43*x,58 - 46*y)
    seg(q(0,0),q(1.07,0))
    seg(q(0,0),q(0,1.11))
    trace(range(121).map(i=>q(i/120,calc.sin(i*180deg/120))),c:rust,w:1.3pt)
    mark(71,60,[0])
    mark(117,60,[1])
    mark(70,10,[1])
    mark(86,2,[$y=1/2$],c:rust)
  })
][The contours mark heights 0.2, 0.4, 0.6 and 0.8, increasing inward. A slice along the dashed line gives the profile on the right.]

At this solution we can take $h=u$ as a test because $u$ itself vanishes along every edge. We get $integral.double_R norm(nabla u)^2 dif A=integral.double_R f u dif A$. Thus the minimum energy is $-1/2 integral.double_R f u dif A$. Each squared sine integrates to $1/2$, so this energy is $-pi^2/4$.

The amplitude one serves as a normalization. To model a small deflection, multiply the load and the resulting profile by the same small factor. All slopes shrink by that factor, and the energy scales by its square.

#pagebreak(weak: true)
== Releasing a boundary

If an edge is free, its variation can take arbitrary smooth values away from the corners. The interior equation still holds by interior tests. The remaining boundary integral then gives the natural condition $partial_n u=0$ along that edge. Prescribing the height gives *Dirichlet* data. Prescribing the outward derivative gives *Neumann* data.

What if every edge is free? Any constant shift leaves the slopes unchanged. Direct substitution yields
$ J[u+c]-J[u]=-c integral.double_R f dif A. $
When the total load is nonzero, a shift of the right sign and large magnitude can lower the cost without bound. When the total load vanishes, each constant shift has the same cost. One could fix the mean height to choose a single representative.

#worked[A load that balances][
  On the unit square set $f=pi^2 cos(pi x)$. The integral over $x$ is zero. Take $u=cos(pi x)$. Both vertical edges have $u_x=0$, while $u_y$ is identically zero. We get $-Delta u=f$, so the same square expansion proves minimality. Now the equality case leaves precisely the freedom to add a constant.
]

#practice[
+ On the unit square with fixed zero height, find the minimizer for $f=sin(2pi x)sin(3pi y)$. Explain your amplitude.
+ For zero load, show that $u=x y$ uniquely minimizes the energy among profiles agreeing with it on the boundary.
+ Let $u(0,y)=0$ and let the other three edges of the unit square be free. Under $f=2$ find a minimizing profile independent of $y$.
+ Replace the slope cost by $(3u_x^2+2u_y^2)/2$. Derive the interior equation and the boundary term along the left edge.
+ For a film of area cost $integral.double_R sqrt(1+norm(nabla u)^2) dif A$, derive the interior equation for fixed edges. Does $u=x y$ satisfy it in the open unit square?
][
+ The second derivatives multiply the sine product by $-4pi^2$ and $-9pi^2$. Thus $u=f/(13pi^2)$ satisfies $-Delta u=f$ and all four boundary conditions. The positive square gap proves unique minimality.
+ Both pure second derivatives vanish, so $Delta u=0$. For any difference $h$ with zero boundary values the first variation vanishes. The integral of $norm(nabla h)^2/2$ is positive unless $h$ is constant and thus zero.
+ Solve $-u_(x x)=2$ with $u(0)=0$ and $u_x (1)=0$ to get $u=2x-x^2$. The other free-edge derivatives are $plus.minus u_y=0$. The square gap proves minimality with the fixed left value removing constant shifts.
+ Integration by parts now moves derivatives from $h_x$ and $h_y$ to $3u_x$ and $2u_y$. The equation is $-3u_(x x)-2u_(y y)=f$. The left edge gives $-integral_0^b 3u_x (0,y)h(0,y) dif y$. The minus sign comes from the lower $x$ endpoint.
+ With $W=sqrt(1+u_x^2+u_y^2)$ the slope derivatives are $u_x/W,u_y/W$. Thus $(u_x/W)_x+(u_y/W)_y=0$. For $u=x y$, $W=sqrt(1+x^2+y^2)$ and the left side is $-2x y/W^3$, strictly negative in the open square. This harmonic profile fails the exact area test.
]

= Why mechanics uses stationary action

A ball moves from one point to another in a prescribed time. The straight path is shortest. In a uniform gravitational field a freely moving ball traces a parabola. Can one variational principle account for both the horizontal motion and the vertical acceleration?

#plate[
  #panel(63, alt: "Three arcs share a lower left starting point and a raised right endpoint. The solid arc runs between two dashed alternatives with higher and lower peaks.", {
    let p(t,y)=(9+104*t,53 - 43*y)
    seg(p(0,0),p(1.04,0))
    seg(p(0,0),p(0,1.14))
    for k in (.5,1,1.5) {
      trace(range(121).map(i=>{
        let t=i/120
        p(t,.45*t+k*2.2*t*(1 - t))
      }),c:if k==1 {accent} else {rust},w:if k==1 {1.42pt} else {.93pt},dash:if k==1 {"solid"} else {"dashed"})
    }
    point(..p(0,0),c:ink)
    point(..p(1,.45),c:ink)
    mark(6,56,[$A$])
    mark(116,31,[$B$])
    mark(11,2,[$y$])
    mark(116,54,[$x$])
    for i in (1,2,3) {
      let t=i/4
      point(..p(t,.45*t+2.2*t*(1 - t)),c:accent,r:1.03)
    }
  })
][The marks divide the flight time into quarters. Horizontal steps are equal. The dashed trial motions use the same timestamps and endpoints but different vertical velocities.]

== Vary one coordinate at a time

Write the position as $q(t)=(q_1 (t),...,q_n (t))$ and velocity as $v=q'$. The *action* assigns to a path the integral
$ S[q]=integral_0^T L(t,q(t),q'(t)) dif t. $
The integrand $L$ is the *Lagrangian*. For a point of mass $m>0$ in Cartesian coordinates under a smooth potential $V(q)$ we use
$ L=m/2 norm(v)^2-V(q), $
kinetic energy minus potential energy. The units of action are energy times time. We model ideal conservative motion by stationarity with the times and endpoint positions fixed. We can check this principle against the force law.

The endpoints are held fixed as whole vectors. For example, changing $x$ while leaving $y$ unchanged is permitted provided both endpoint values of $x$ stay the same.

Take a variation in just coordinate $i$. The one-dimensional derivation gives
$ (dif)/(dif t) L_(v_i)=L_(q_i), quad i=1,...,n. $
All the other coordinates keep their original values as functions of $t$ during this test. Conversely, if these equations hold for every coordinate then adding the component variations gives zero for any vector test. For the particle, $L_(v_i)=m q'_i$ and $L_(q_i)=-V_(q_i)$, giving $m q''=-nabla V$. The negative gradient gives the force. A problem with $n$ independent position coordinates thus gives $n$ second-order equations which may be coupled.

#worked[Landing at a prescribed height][
  Put $q=(x,y)$ with height upward and $V=m g y$. The two equations give $x''=0$ and $y''=-g$. To go from $(0,0)$ to $(D,H)$ in time $T$, we need
  $ x(t)=(D t)/T, quad y(t)=(H t)/T+g/2 t(T-t). $
  Differentiate twice and check both endpoints. A vertical rise costs initial speed even though the horizontal speed is fixed.

  Here stationarity actually gives a minimum. Expanding $S[q+h]$ with fixed ends kills the linear terms by the equations we just solved. The potential is linear. Thus the exact excess is $(m/2) integral_0^T norm(h')^2 dif t$, strictly positive for every nonzero variation.
]

== Two conservation laws

Define momentum components $p_i=L_(v_i)$. If $L$ is independent of a coordinate $q_i$, then $p'_i=0$. Such a coordinate is called *cyclic*. In the flight problem $x$ is cyclic, so horizontal momentum stays constant.

Let $E=p dot v-L$. Along a smooth stationary path, using $p'=nabla_q L$ and $p=nabla_v L$,
$ E'=p' dot v+p dot v'-L_t-nabla_q L dot v-nabla_v L dot v'=-L_t. $
Here $L_t$ means explicit time dependence with $q,v$ fixed. Thus $E$ is constant when $L$ has no explicit time dependence. For the particle, $p=m v$, so $E=m norm(v)^2/2+V(q)$. The sign of the potential has changed from that in the action.

== From velocity to momentum

Suppose in one coordinate we can solve $p=L_v (t,q,v)$ smoothly for $v=v(t,q,p)$. For instance $v=p/m$ works for a particle of positive mass. Define the *Hamiltonian*
$ H(t,q,p)=p v(t,q,p)-L(t,q,v(t,q,p)). $
At fixed $t$ the chain rule gives $H_p=v+(p-L_v)v_p=v$ and $H_q=(p-L_v)v_q-L_q=-L_q$. So the equations of motion become two first-order equations,
$ q'=H_p, quad p'=-H_q. $
When $L$ is linear in velocity, the momentum may fail to determine the velocity. The change of variables then needs separate analysis.

#plate[
  #panel(67, alt: "Two closed loops centered at zero have clockwise arrows. The larger energy level reaches greater magnitudes of both position q and momentum p.", {
    let p(x,y)=(58+19*x,31 - 10*y)
    seg(p(-2.53,0),p(2.82,0))
    seg(p(0,-2.76),p(0,2.86))
    for r in (1,2.25) {
      let c=if r==1 {rust} else {accent}
      let a(t)=p(r*calc.cos(t),-r*calc.sin(t))
      trace(range(181).map(i=>a(2*i*1deg)),c:c,w:1.04pt)
      for z in (0,90,180,270) {
        pointer(a((z - 4)*1deg),a((z+4)*1deg),c:c,w:1.06pt,size:2.3)
      }
    }
    mark(113,29,[$q$])
    mark(62,0,[$p$])
    mark(87,4,[higher $H$],c:accent)
    seg((88,9),(84,13),c:accent)
    mark(67,45,[lower $H$],c:rust)
    seg((71,44),(69,39.4),c:rust)
  })
][For $m=1$ and $V=q^2/2$, each energy level $q^2+p^2=2H$ is a circle, shown with different axis scales. At the rightmost point $p=0$ and $p'=-q<0$.]

#worked[An oscillator has a time limit for minimality][
  Take $L=(v^2-omega^2 q^2)/2$ with $omega>0$ and zero endpoint positions. The rest path $q=0$ is stationary. For a competitor $h$,
  $ S[h]=1/2 integral_0^T ((h')^2-omega^2 h^2) dif t. $
  Apply the sharp pinned-end bound on $[0,T]$, whose constant is $pi^2/T^2$. If $T<pi/omega$ the rest path uniquely minimizes the action.
]

At $T=pi/omega$, all multiples of $sin(pi t/T)$ minimize the action and solve $q''=-omega^2 q$. For longer times, the first mode lowers action below zero and a sufficiently high mode raises it. The rest path is then a saddle.

== A geometric reason for the time limit

Start the oscillator at zero with velocity $w$. Solving the differential equation gives $q(t)=(w/omega) sin(omega t)$. Every one of these trajectories passes through zero again at $pi/omega$. Differentiating this family in $w$ gives a nonzero variation $eta(t)=sin(omega t)/omega$ that solves the linearized motion equation and vanishes at both meeting times. The second time is therefore *conjugate* to the first. The graph shows a whole family of exact trajectories sharing the same endpoints and action up to that conjugate point.

#plate[
  #panel(57, alt: "Four sinusoidal paths leave zero at different slopes. They meet at time pi over omega and again at twice that time. Between meetings their order reverses.", {
    let p(t,y)=(7+50*t,26 - 19*y)
    seg(p(0,0),p(2.13,0),c:muted)
    for w in (-1,-.5,.5,1) {
      trace(range(201).map(i=>p(i/100,w*calc.sin(i*1.8deg))),c:if w < 0 {rust} else {accent},w:1.07pt)
    }
    for t in (0,1,2) {point(..p(t,0),c:ink)}
    mark(6,49,[0])
    mark(53,48,[$pi/omega$])
    mark(101,48,[$(2pi)/omega$])
    mark(117,25,[$t$])
  })
][Different initial velocities give distinct paths before the first meeting. Their shared zero at the far right is already beyond the minimum threshold.]

#practice[
+ A particle travels from $(0,0)$ to $(4,1)$ in two time units with $g=10$. Find the launch velocity and the time of peak height.
+ For $L=m(v_1^2+v_2^2)/2-k(q_1-q_2)^2/2$, derive the equations and identify a conserved total momentum.
+ Find the Hamiltonian of the oscillator above and recover its second-order equation.
+ When $T=3pi/(2omega)$, evaluate the action on the first two unit-amplitude sine modes. Confirm their signs.
+ Suppose $L=m v^2/2-k(t)q^2/2$. Along a stationary trajectory, how does the energy change as $k$ increases? Explain using the distinction between partial and total derivatives.
][
+ The formulas give $x'=4/2=2$ and $y'(0)=1/2+10=10.5$. Thus $y'=10.5-10t$ vanishes at $t=1.05$, a maximum since $y''<0$.
+ Differentiation gives $m q''_1=-k(q_1-q_2)$ and $m q''_2=k(q_1-q_2)$. The forces cancel on addition, so $m(q'_1+q'_2)$ is constant.
+ With $p=v$ we get $H=p^2-(p^2-omega^2 q^2)/2=(p^2+omega^2 q^2)/2$. Hence $q'=p$ and $p'=-omega^2 q$. Differentiating $q'$ recovers $q''=-omega^2 q$.
+ The action is $T/4 ((n pi/T)^2-omega^2)$ from the two squared integrals. Substitution gives $-5T omega^2/36$ for $n=1$ and $7T omega^2/36$ for $n=2$.
+ The explicit partial derivative is $L_t=-k'(t)q^2/2$. The total derivative of energy along the path is $E'=-L_t=k'(t)q^2/2$. The contributions from $q'$ and $v'$ cancel by the equation of motion. Thus energy is nondecreasing if $k'>=0$, with zero instantaneous change when $q=0$.
]

= Does a best curve exist?

A cost is bounded below. For every positive tolerance we can find a curve costing less than that tolerance above the bound. Is there a curve at the bound itself? A lower bound approached arbitrarily closely is the *infimum*. Attainment makes it a *minimum*.

== Push the work toward one end

On $[0,1]$ let $y in C^1$ with $y(0)=0$, $y(1)=1$. Consider the cost
$ J[y]=integral_0^1 x^2(y')^2 dif x. $
The coefficient makes slope very cheap near the left end. Try completing the entire rise by $x=epsilon$ for $0<epsilon<1$.

#plate[
  #panel(59, alt: "Three paths rise from zero to one and then stay level. They first reach one at 0.15, 0.45 and 0.92. The earlier the arrival, the steeper the initial slope.", {
    let p(x,y)=(9+105*x,49 - 40*y)
    seg(p(0,0),p(1.05,0))
    seg(p(0,0),p(0,1.12))
    for (e,c) in ((.92,accent),(.45,rust),(.15,ink)) {
      trace(range(151).map(i=>{
        let x=i/150
        let u=calc.min(1,x/e)
        p(x,2*u - u*u)
      }),c:c,w:1.23pt)
      seg(p(e,0),p(e,1),c:c,w:.62pt,dash:"dotted")
      point(..p(e,1),c:c)
      mark(5+105*e,52,str(e),c:c)
    }
    mark(4,7,[1])
    mark(6,52,[0])
    mark(114,52,[1])
  })
][Each curve joins a horizontal segment with matching slope. As the rise narrows, the largest slope grows. The marks give the width $epsilon$.]

#worked[Finite cost without a minimizer][
  Put $y_epsilon=2u-u^2$ with $u=x/epsilon$ on $[0,epsilon]$ and $y_epsilon=1$ afterward. At the join the slope reaches zero, so this is $C^1$. Substitution gives
  $ J[y_epsilon]=4epsilon integral_0^1 u^2(1-u)^2 dif u=(2epsilon)/15. $
  The infimum is zero since all costs are nonnegative. Equality would force $y'=0$ for every $x>0$. Continuity would then give identical endpoint heights, a contradiction.
]

At every fixed $x>0$ these profiles eventually equal one. At zero each equals zero. The pointwise limit has a jump and is outside the admissible class. Any argument that takes a limit of improving competitors has to keep the limit admissible and control the cost there.

== A small existence theorem

Suppose we impose $abs(y')<=M$ and also
$ abs(y'(x)-y'(z))<=K abs(x-z) $
for fixed finite $M,K>=0$. The second condition bounds how fast slopes can change. Keep fixed heights at zero and one, and suppose the class is nonempty. Then every continuous integrand $F(x,y,p)$ defined on all arguments yields a minimum for $J=integral_0^1 F(x,y,y') dif x$ in this class.

Here is the argument behind the *direct method*. The heights remain within $M$ of the initial height by integration. Thus $(x,y,y')$ stays in a fixed closed bounded box. Continuity on the box bounds $F$, so the infimum is finite. Choose a sequence $y_n$ with cost within $1/n$ of the infimum.

#worked[Extract a uniformly converging sequence of slopes][
  At the endpoints the slope sequences are bounded. Pass to a subsequence on which both endpoint slopes converge, using the fact that every bounded real sequence has a convergent subsequence. Repeat at the midpoint, then the quarter points, then each finer grid with spacing $2^(-j)$. At each stage keep only a subsequence of the previous one.

  Take the first term of the first subsequence, the second of the second, and so on. Beyond any fixed stage the selected terms lie in that stage’s subsequence. Thus the slopes converge at all points of every grid.

  At any $x$ two slope functions differ by at most their difference at a nearby grid point plus $2K 2^(-j)$. Choose a fine grid first, then go far enough in the sequence to control differences at its finitely many points. This gives arbitrarily small differences uniformly in $x$. The slopes therefore converge uniformly to a function $v$ satisfying the two bounds.
]

Integrate from the common initial value. The chosen curves converge uniformly to $y(x)=y(0)+integral_0^x v(s) dif s$ with $y'=v$. The endpoint at one is preserved. On the compact box $F$ is uniformly continuous, so the integrands also converge uniformly. Integrating now shows that the admissible limit has cost equal to the infimum.

These bounds are sufficient conditions for this argument. Other functionals may control their own minimizing sequences without imposing the bounds explicitly.

== When a curve touches an obstacle

A string runs from $(-2,0)$ to $(2,0)$ over an obstacle of height $psi(x)=1-x^2$. Minimize
$ J[y]=1/2 integral_(-2)^2 (y')^2 dif x $
among $C^1$ graphs with these endpoint heights and $y>=psi$. Where a proposed minimizer stays strictly above the obstacle, either sign of a small interior test is allowed. The equation there is $y''=0$ for a smooth portion. At contact, a downward test could be forbidden.

#plate[
  #panel(65, alt: "Straight sections rise from positions minus 2 and 2 to contact points at minus a and a. Between them the string traces the top of a downward parabola.", {
    let p(x,y)=(62+26*x,46 - 33*y)
    let a=2 - calc.sqrt(3)
    let f(x)=1 - x*x
    let u(x)=if calc.abs(x) <= a {f(x)} else {2*a*(2 - calc.abs(x))}
    seg(p(-2.18,0),p(2.18,0),c:muted)
    trace(range(-116,117).map(i=>p(i/100,f(i/100))),c:rust,w:1pt,dash:"dashed")
    trace(range(-200,201).map(i=>p(i/100,u(i/100))),w:1.32pt)
    for x in (-a,a) {
      point(..p(x,u(x)),c:ink)
      seg(p(x,0),p(x,u(x)),c:muted,dash:"dotted")
    }
    mark(49,3,[contact])
    mark(7,49,[$-2$])
    mark(112,49,[2])
    mark(49,48,[$-a$])
    mark(68,48,[$a$])
    mark(78,54,[obstacle],c:rust)
    mark(92,22,[string],c:accent)
  })
][The solid string follows a short arc of the obstacle and leaves along tangents. The dashed continuation drops below the string on both sides.]

Try a symmetric contact interval $[-a,a]$. On the right the straight segment through $(2,0)$ with slope $-2a$ has height $2a(2-x)$. Matching heights at $x=a$ requires
$ 2a(2-a)=1-a^2, quad a^2-4a+1=0. $
The only root in $(0,2)$ is $a=2-sqrt(3)$. The tangent exceeds the obstacle by $(x-a)^2$ on the right. Reflect to the left to complete an admissible curve $u$.

== A one-sided optimality proof

If $z$ is any competitor, let $h=z-u$. At contact $h>=0$. Outside contact it may have either sign. All the intermediate curves $u+s h$ with $0<=s<=1$ are admissible, because a weighted average of two heights above the obstacle stays above it.

#worked[Take account of the reaction][
  Expand the cost difference exactly,
  $ J[z]-J[u]=integral_(-2)^2 u' h' dif x+1/2 integral_(-2)^2 (h')^2 dif x. $
  Integrate the first term by parts on each of the three pieces. The endpoint values of $h$ vanish. The join terms cancel because $u'$ is continuous. The straight pieces have zero second derivative and on the contact interval $u''=-2$. Therefore
  $ integral_(-2)^2 u' h' dif x=2 integral_(-a)^a h dif x>=0. $
  Both terms of the difference are nonnegative. Equality requires $h'=0$ everywhere, hence $h=0$. This proves existence and uniqueness directly.
]

The condition $delta J[u](z-u)>=0$ for every feasible $z$ is a *variational inequality*. It is necessary at a minimum when every segment to a competitor is feasible. For a convex functional the tangent inequality also makes it sufficient. At a contact point, the sign of the permitted variation is crucial.

#practice[
+ For the shrinking rise, find $norm(y'_epsilon)_infinity$. Explain how a fixed slope bound excludes very small $epsilon$.
+ Use the same profiles for cost $integral_0^1 x^3 (y')^2 dif x$. Compute the cost and decide attainment.
+ If $K=0$ in the existence theorem, what curves remain? State when the class is nonempty for heights $A,B$.
+ Replace the obstacle endpoints by $(-L,0)$ and $(L,0)$ with $L>1$. Find the contact radius for the same obstacle and check which root is feasible.
+ Suppose someone proposes the graph $max(0,1-x^2)$ for the original obstacle. Diagnose its admissibility. Even if corners are allowed, why is it more expensive than the tangent solution?
][
+ On the rise $y'_epsilon=(2/epsilon)(1-x/epsilon)$, whose largest magnitude is $2/epsilon$ at zero. A positive fixed bound $M$ forces $epsilon>=2/M$.
+ Substitution gives $4epsilon^2 integral_0^1 u^3(1-u)^2 dif u=4epsilon^2 (1/4-2/5+1/6)=epsilon^2/15$. Costs approach zero. Equality again forces constant height on $(0,1]$, contradicting continuity and the data.
+ All slopes agree at every pair of points. The only candidate is $y=A+(B-A)x$. It is feasible exactly when $abs(B-A)<=M$.
+ Height matching gives $2a(L-a)=1-a^2$, so $a=L plus.minus sqrt(L^2-1)$. The plus root exceeds $L$. The smaller root $1/(L+sqrt(L^2-1))$ is positive and below one. The tangent gap and sign proof remain the same.
+ The slopes jump at $x=plus.minus 1$, violating $C^1$. For a continuous piecewise smooth competitor we can integrate by parts over the extra pieces too. The join terms still cancel since $u'$ and $h$ are continuous. Here $h'$ is nonzero on a whole interval, making the square term strictly positive.
]

= Turn a curve into a linear system

Suppose we can store only a handful of heights on a string. Connecting those heights by straight segments gives a trial family. How should we choose the numbers? Minimizing energy over this family produces the *finite element method* in one dimension.

Consider the fixed-end problem
$ J[y]=integral_0^1 (1/2 (y')^2-f y) dif x, quad y(0)=y(1)=0, $
for continuous $f$ and continuous piecewise $C^1$ competitors. Integrating $-u''=f$ twice with these endpoints gives
$ u(x)=x integral_0^1 (1-t)f(t) dif t-integral_0^x (x-t)f(t) dif t. $
Integration by parts now gives
$ integral_0^1 u' v' dif x=integral_0^1 f v dif x $
for every test $v$ in this class. The internal boundary terms cancel at any test corners. This integral equation is the *weak form*. It requires only first derivatives of the candidate and tests.

#plate[
  #panel(65, alt: "Four triangular hats peak at nodes 1 to 4. The highlighted second hat rises from zero at node 1 to one at node 2 and returns to zero at node 3.", {
    let p(x,y)=(8+106*x,52 - 41*y)
    seg(p(0,0),p(1.04,0))
    seg(p(0,0),p(0,1.12))
    for i in range(1,5) {
      let c=if i==2 {rust} else {accent}
      trace((p((i - 1)/5,0),p(i/5,1),p((i+1)/5,0)),w:if i==2 {1.51pt} else {.9pt},c:c)
      mark(6+106*i/5,3,[$phi_#i$],c:c)
    }
    for i in range(6) {
      point(..p(i/5,0),c:ink,r:.68)
      mark(5+106*i/5,56,[$x_#i$])
    }
    mark(3,8,[1])
  })
][Each hat function reaches one at its own node and zero at every other node. Only adjacent hats overlap on an interval.]

== Local basis functions

Divide $[0,1]$ into $N$ intervals of length $h=1/N$, with nodes $x_i=i h$. The interior hat $phi_i$ is zero outside $[x_(i-1),x_(i+1)]$, rises linearly from zero to one on the left interval and falls linearly back to zero on the right. Its slopes are $1/h$ and $-1/h$.

Write the trial curve as
$ U(x)=sum_(i=1)^(N-1) U_i phi_i (x). $
At interior node $x_i$ only the $i$th hat survives, so the coefficient $U_i$ really is the height there. Take $U_0=U_N=0$. Varying one coefficient moves the trial curve in the direction of a single hat.

#worked[One row of the system][
  Set the derivative of $J[U]$ with respect to $U_i$ to zero,
  $ integral_0^1 U' phi'_i dif x=integral_0^1 f phi_i dif x. $
  On the left interval the trial slope is $(U_i-U_(i-1))/h$. Multiply by the hat slope $1/h$ and by interval length $h$. The contribution is $(U_i-U_(i-1))/h$. On the right the hat slope reverses. The whole row becomes
  $ (2U_i-U_(i-1)-U_(i+1))/h=integral_0^1 f phi_i dif x. $
  Each equation involves at most three neighboring heights.
]

These equations have a unique solution. With zero right sides, all consecutive differences must be equal by the row formula. Both endpoints are zero, so all differences and all heights vanish. A square linear system with only the zero solution for zero data is invertible. The stationary curve in this family minimizes its energy uniquely by the squared-slope gap.

== Solve a four-interval problem

For $f=2$ the right side is twice the area of a hat, namely $2h$. Take $N=4$ so $h=1/4$. Multiplying each row by $h$ gives
$ 2U_1-U_2=1/8, quad -U_2+2U_3=1/8, $
$ -U_1+2U_2-U_3=1/8. $
The outer equations give $U_1=U_3$. The middle gives $U_2-U_1=1/16$, and substituting back yields $U_1=U_3=3/16$, $U_2=1/4$.

#plate[
  #panel(60, alt: "Four chords join five points on a downward parabola, sampled at 0, one quarter, one half, three quarters and one.", {
    let p(x,y)=(9+105*x,49 - 160*y)
    let f(x)=x*(1 - x)
    seg(p(0,0),p(1.04,0))
    seg(p(0,0),p(0,.28))
    trace(range(201).map(i=>p(i/200,f(i/200))),w:1.25pt)
    trace(range(5).map(i=>p(i/4,f(i/4))),c:rust,w:1.08pt)
    for i in range(5) {
      let x=i/4
      seg(p(x,0),p(x,f(x)),c:muted,dash:"dotted")
      point(..p(x,f(x)),c:ink,r:.79)
      mark(6+105*x,52,str(x))
    }
    mark(49,2,[exact $u$],c:accent)
    mark(66,24,[trial $U$],c:rust)
  })
][The solution of $-u''=2$ is $u=x(1-x)$. The trial curve hits it at every node but lies below it between nodes.]

== Why every node is exact here

Let $I u$ connect the exact nodal values by straight segments. On each interval the slope of $I u$ is the average of $u'$ by the fundamental theorem of calculus. For a piecewise linear test $V$ on the same grid, $V'$ is constant on that interval. Consequently
$ integral_0^1 (u'-(I u)') V' dif x=0. $
Using each hat as $V$ shows that $I u$ and $u$ give exactly the same row integrals. Since $u$ solves the weak form and the discrete system is unique, $U=I u$. This result uses constant stiffness in one dimension and exact integration of the load. The next practice explores what changes with variable stiffness.

== Measure the error by an energy difference

For any piecewise linear competitor $V$ on the grid, expand $(u'-V')^2$ by adding and subtracting $U'$. The cross term integrates to zero by the identity just proved with test $U-V$. Therefore
$ integral_0^1 (u'-V')^2 dif x=integral_0^1 (u'-U')^2 dif x+integral_0^1 (U'-V')^2 dif x. $
The numerical solution gives the smallest possible integrated squared slope error among these competitors.

#worked[The exact rate for the parabola][
  For $u=x(1-x)$, the slope $1-2x$ is linear, so its average on each interval equals its value at the midpoint $m$. The local slope error is $-2(x-m)$. Therefore each element contributes
  $ integral_(-h/2)^(h/2) 4s^2 dif s=h^3/3 $
  to the integrated squared error. There are $1/h$ elements. The energy gap is half the total, so
  $ J[U]-J[u]=h^2/6. $
  Halving the spacing divides this gap by four.
]

#practice[
+ Solve the two-interval problem for $f=2$ and check the midpoint. What is the energy gap?
+ For $f=x$ and $N=2$, evaluate the hat load by symmetry, solve the row and compare with $u=(x-x^3)/6$.
+ For $f=2$, show that the greatest height error is $h^2/4$ on every element. Where is it attained?
+ For energy $integral_0^1 ((1+x)(y')^2/2-y) dif x$, compute the single unknown for $N=2$. Compare it with the exact midpoint $ln(1.5)/(ln 2)-1/2$. Identify the step in the nodal proof that fails.
+ If $abs(u'')<=M$, bound $abs(u'-U')$ within each element and deduce a bound for $J[U]-J[u]$ with constant stiffness $k>0$.
][
+ Now $h=1/2$ and $2U_1=2h^2=1/2$, so $U_1=1/4=u(1/2)$. The gap is $h^2/6=1/24$.
+ The hat area is $1/2$ and its center of symmetry is $1/2$, giving $integral_0^1 x phi_1 dif x=1/4$. The row is $4U_1=1/4$, so $U_1=1/16$. Direct substitution gives $(1/2-1/8)/6=1/16$.
+ On $[a,a+h]$ the difference between the quadratic and its chord is quadratic with leading coefficient $-1$ and zeros at the ends. Thus $u-U=(x-a)(a+h-x)$. Completing the square gives maximum $h^2/4$ at $a+h/2$.
+ For $U=U_1 phi_1$, $(phi'_1)^2=4$ on both elements. Hence $4U_1 integral_0^1 (1+x) dif x=1/2$, giving $U_1=1/12 approx 0.08333$. The exact value is about $0.08496$. A zero mean for the slope error need not give zero after multiplication by the varying weight $1+x$.
+ The mean value theorem bounds the range of $u'$ on each element by $M h$. Its mean $U'$ lies in this range. Thus $abs(u'-U')<=M h$ on element interiors. A constant $k$ leaves the nodal identity intact since it factors out of every slope integral. Squaring the error bound and integrating over total length one gives $J[U]-J[u]<=k M^2 h^2/2$ for the energy with slope term $k(y')^2/2$.
]

= Design the camera move

A camera slides along a straight rail from 0 to 2 meters. It starts and ends at rest. The director wants the camera to spend more of the shot near the far end. The specification is a time-averaged position of 1.2 meters. For a fixed duration $T$, find the motion with the smallest integrated squared acceleration. Then choose a duration for this motion using two limits on the drive.

#plate[
  #panel(60, alt: "Both motions cover 2 meters. For the symmetric motion the average position is 1 meter. For the earlier rise it is 1.2 meters, and the last dots cluster nearer the finish.", {
    for j in range(2) {
      let y=20+j*29
      seg((9,y),(114,y),w:.85pt)
      let f(s)=3*s*s - 2*s*s*s+3*j*s*s*(1 - s)*(1 - s)
      for i in range(7) {
        point(9+105*f(i/6),y,c:if j==0 {accent} else {rust},r:.63)
      }
      let a=9+105*(.5+.1*j)
      seg((a,y - 8),(a,y+5),c:ink,dash:"dotted")
      mark(a - 7,y - 15,if j==0 {[1 m]} else {[1.2 m]})
      mark(8,y - 14,if j==0 {[symmetric]} else {[earlier rise]})
    }
    mark(7,54,[0])
    mark(109,54,[2 m])
  })
][Each row shows camera positions at seven equally spaced times, with close marks near the stops. The vertical line marks the continuous time average. A finite set of samples gives an approximation to that average.]

== Separate timing from shape

For distance $D$ write the physical position as $X(t)=D y(s)$ where $s=t/T$ ranges from zero to one. Then
$ X'(t)=D/T y'(s), quad X''(t)=D/T^2 y''(s). $
Primes on $y$ refer to $s$. With $dif t=T dif s$ the cost, including a convenient factor $1/2$, is
$ 1/2 integral_0^T (X'')^2 dif t=D^2/T^3 J[y], quad J[y]=1/2 integral_0^1 (y'')^2 dif s. $
The positive multiplier has no effect on which shape wins at fixed $T$. The units of the physical cost are square meters per second cubed.

Doubling the duration at fixed shape quarters every acceleration. The squared values are divided by sixteen, but we accumulate them over twice the time. The total is divided by eight, in agreement with the factor $T^(-3)$.

#worked[What the ordinary rest-to-rest cubic misses][
  The mean position is
  $ 1/T integral_0^T X(t) dif t=D integral_0^1 y(s) dif s. $
  With $D=2$ the target demands $integral_0^1 y dif s=0.6$. The cubic $u=3s^2-2s^3$ minimizes $J$ without this condition. Its mean is $1-1/2=1/2$ in normalized units, or one meter. Changing the duration rescales the clock but leaves this mean unchanged.
]

== A correction that keeps both stops

To change the average without changing either endpoint height or slope, we need a correction with a double zero at each end. The simplest polynomial is
$ w(s)=s^2(1-s)^2. $
Its fourth derivative is 24. Adding a multiple of it is worth trying because a multiplier for a prescribed area acts as a constant load in the fourth-order equation.

#plate[
  #panel(57, alt: "A symmetric rounded bump starts and ends at zero with level tangents. After magnification its central height is one.", {
    let p(s,y)=(8+106*s,46 - 37*y)
    seg(p(0,0),p(1.05,0))
    seg(p(0,0),p(0,1.12))
    trace(range(161).map(i=>{
      let s=i/160
      p(s,16*s*s*(1 - s)*(1 - s))
    }),c:rust,w:1.36pt)
    for x in (0,1) {point(..p(x,0),c:ink)}
    mark(4,7,[1])
    mark(5,49,[0])
    mark(113,49,[1])
    mark(53,1,[$16w(s)$],c:rust)
    mark(120,46,[$s$])
  })
][The correction is shown magnified by sixteen. It lifts the middle while preserving both horizontal endpoint tangents.]

#worked[A competitor with a known mean change][
  Since $integral_0^1 w dif s=1/3-1/2+1/5=1/30$, the curve $u-2w$ has average $1/2-2/30=13/30$. All four endpoint data survive. This proves feasibility for that average. A proof of optimality must also account for competitors outside the polynomial family.
]

One possible extra term is $d(s-1/2)w(s)$ with any real $d$. Its integral is zero by reflection, and its endpoint data vanish. Even within polynomials we can keep altering the shape without changing the average. A calculation that compares just the family $u+c w$ would miss these alternatives.

== Check the design against the drive

Use the normalized admissible class of $C^2$ curves with
$ y(0)=0, quad y(1)=1, quad y'(0)=y'(1)=0, $
$ integral_0^1 y(s) dif s=3/5. $
First minimize over this class. Then check that the winning motion moves forward and stays on the rail. Finally choose the shortest allowed duration *for that minimizing shape*. The timing question compares rescalings of one motion.

#plate[
  #table(columns: (1.25fr,1fr),align:center,
    table.header([Drive setting],[Requirement]),
    [Duration $T$],[Positive multiple of 0.5 s],
    [Speed],[At most 0.80 m/s],
    [Acceleration magnitude],[At most 1.25 m/s²],
  )
][Both limits must hold throughout the motion, including departure and arrival. The continuous maxima can fall between sample times.]

For a shape with peak speed $V=max abs(y')$ and peak acceleration magnitude $A=max abs(y'')$, the physical bounds require
$ (D V)/T<=0.80, quad (D A)/T^2<=1.25 $
in meters and seconds. Peak speed decreases as $1/T$ and peak acceleration as $1/T^2$. If the speed bound alone allows four seconds, an acceleration check could still require a longer shot.

#plate[
  #panel(56, alt: "When the duration doubles, the speed curve ends at one half of the starting value and the acceleration curve at one quarter.", {
    let p(x,y)=(9+100*(x - 1),46 - 39*y)
    seg(p(1,0),p(2.09,0))
    seg(p(1,0),p(1,1.1))
    for (n,c) in ((1,accent),(2,rust)) {
      trace(range(101).map(i=>{
        let x=1+i/100
        p(x,1/calc.pow(x,n))
      }),c:c,w:1.21pt)
      point(..p(2,1/calc.pow(2,n)),c:c)
    }
    mark(6,49,[1])
    mark(105,49,[2])
    mark(4,5,[1])
    mark(111,23,[$1/2$],c:accent)
    mark(111,33,[$1/4$],c:rust)
    mark(73,10,[speed],c:accent)
    mark(33,37,[acceleration],c:rust)
    mark(40,50,[duration factor])
  })
][If the duration is multiplied by a factor $r$, peak speed becomes $1/r$ and peak acceleration becomes $1/r^2$ of their original values. The two curves start at the same fraction, one.]

#idea[How to defend a proposed move][
  Verify feasibility before calculating the cost. Derive the boundary conditions used in each integration by parts. Show the sign of the difference between the proposed cost and the cost of a general competitor. Finish by converting the largest derivatives back into physical units.
]

The following investigation joins the multiplier, the higher-derivative boundary terms and the global gap argument. Keep $s$ and $t$ distinct in your calculations. The duration enters only after the shape is determined.

#practice[
+ Find $c$ so the adjusted motion $y=u+c w$ has the prescribed average. Expand your polynomial and check all four endpoint data.
+ Apply the multiplier rule to $J[y]-lambda integral_0^1 y dif s$. Explain why the constraint is regular and derive the interior equation. Compute $lambda$ for the candidate.
+ Prove the candidate is the unique global minimizer among the stated $C^2$ competitors. Work directly with the cost difference for $y+h$ and use the constraint on $h$.
+ Compute $J[y]$ and its increase above the unrestricted rest-to-rest value. Use integration by parts to evaluate $integral_0^1 (w'')^2 dif s$.
+ Prove that the motion stays on the rail and moves forward. Find $V$ and $A$, including all possible endpoint extrema.
+ Determine the least permitted duration for this shape. Check both physical maxima at the chosen time and show why the previous setting fails.
+ A revised normalized average $m$ is requested. Express the minimum normalized cost as a function of $m$ in the same $C^2$ class. Check that its derivative at $m=3/5$ equals your multiplier. For which averages is the resulting optimal shape nondecreasing?
+ Now require forward motion or waiting, so $y'>=0$. For $3/5<m<1$ try completing the motion from question 1 in a fraction $tau$ of the unit time, then waiting at 1. Fit $tau$, verify $C^2$ regularity and prove optimality. In the cross term integrate twice up to $tau$ and use the sign of the competitor’s error afterward. Find the cost, then handle $0<m<2/5$ by reflection. Are the averages 0 and 1 possible?
][
+ The equation is $1/2+c/30=3/5$, so $c=3$. We get $y=6s^2-8s^3+3s^4$. At zero it vanishes, and at one it is $6-8+3=1$. Its derivative $12s(1-s)^2$ vanishes at both ends.
+ The direction $w$ respects the endpoint conditions and changes area by $1/30!=0$, proving regularity. The first variation is $integral_0^1 (y''eta''-lambda eta) dif s$. Both $eta$ and $eta'$ vanish at the ends. For a smooth stationary curve, integration by parts twice gives $y^((4))=lambda$. The candidate has fourth derivative $3 dot 24=72$.

  Stationarity of the augmented functional forces this smoothness even in the stated $C^2$ class. Put $q=y''-lambda s^2/2$. Integrating the polynomial term twice shows $integral_0^1 q eta'' dif s=0$ for all clamped tests. Choose constants $A,B$ so $r=q-A-B s$ satisfies $integral_0^1 r dif s=integral_0^1 s r dif s=0$. The two equations for $A,B$ have determinant $1/3-1/4=1/12$. Take $eta(s)=integral_0^s (s-t) r(t) dif t$. The two moments make $eta(1)=eta'(1)=0$ and both initial data vanish. Since $eta''=r$, testing gives $0=integral_0^1 q r dif s=integral_0^1 r^2 dif s$. Continuity forces $r=0$. Thus $y''$ is quadratic or lower and $y^((4))=lambda$.
+ The difference $h$ has zero endpoint heights and slopes and $integral_0^1 h dif s=0$. Expand the square. The cross term $integral_0^1 y'' h'' dif s=integral_0^1 y^((4))h dif s=72 integral_0^1 h dif s=0$. The remaining $1/2 integral_0^1 (h'')^2 dif s$ is nonnegative and vanishes only for linear $h$. The endpoint data then give $h=0$.
+ Since $u^((4))=0$, the cross term $integral_0^1 u'' w'' dif s$ vanishes by two integrations by parts. Similarly $integral_0^1 (w'')^2 dif s=24 integral_0^1 w dif s=4/5$. Thus $J[y]=6+9/2 dot 4/5=48/5=9.6$. The mean requirement costs an additional $18/5$.
+ The speed $12s(1-s)^2$ is positive inside, so the position increases from zero to one. The acceleration $12(1-s)(1-3s)$ vanishes at $1/3$ and one. Hence $V=y'(1/3)=16/9$ since both endpoint speeds are zero. The acceleration takes values 12 and zero at the endpoints and reaches its minimum $-4$ at the vertex $s=2/3$. Thus $A=12$.
+ Speed requires $T>=(2 dot 16/9)/0.80=40/9$ seconds. Acceleration requires $T>=sqrt(24/1.25) approx 4.382$ seconds. The first allowed setting is $4.5$ seconds. Peak speed is $64/81 approx 0.790$ m/s and peak acceleration magnitude is $32/27 approx 1.185$ m/s². At four seconds the speed alone reaches $8/9$ m/s, too high.
+ Now $c=30(m-1/2)$. The same proof gives $J_"min"=6+(2/5)c^2=6+360(m-1/2)^2$. Its derivative $720(m-1/2)$ is 72 at $3/5$. The slope factors as $2s(1-s)(3+c(1-2s))$. The linear factor in parentheses stays nonnegative precisely when $abs(c)<=3$, or $2/5<=m<=3/5$. Outside that range it becomes negative on an interval near one end. A forward-only requirement would then change the optimization problem.
+ Write $p(s)=6s^2-8s^3+3s^4$. Use $v(s)=p(s/tau)$ up to $tau$ and $v(s)=1$ afterward. The join is $C^2$ because $p(1)=1$ and $p'(1)=p''(1)=0$. The slope is nonnegative. The mean is $3tau/5+1-tau$, giving $tau=5(1-m)/2$ in $(0,1)$.

  For any feasible competitor $v+h$, the mean of $h$ is zero. The competitor ends at 1 without decreasing, so $h<=0$ on $[tau,1]$. Since $p'''(1)=24$, integration by parts on $[0,tau]$ gives
  $ integral_0^1 v''h'' dif s
    =-24/tau^3 h(tau)+72/tau^4 integral_0^tau h dif s. $
  The first term is nonnegative and the last integral equals $-integral_tau^1 h dif s>=0$. Adding the squared term $1/2 integral_0^1 (h'')^2 dif s$ proves global optimality and uniqueness. Rescaling the moving part gives $J[v]=48/(5tau^3)$.

  For $0<m<2/5$ solve the problem for $1-m$, then use $1-v(1-s)$. This reversible operation preserves cost and monotonicity, giving an initial wait and moving time $tau=5m/2$. The endpoint heights and continuity of a nondecreasing path force its average strictly between zero and one.
]
