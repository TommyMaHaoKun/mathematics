#import "../press.typ": *
#show: course.with("dynamical-systems", 17, 20, [A camera keeps correcting its aim. Why can it settle, swing forever or drift farther off target?])
#start[You can solve quadratics, work with functions, limits, radians and logarithms, and use the product and chain rules of differentiation.][You will predict long-term motion from a rule, prove stability or sensitivity, and decide how a delay changes a feedback system.]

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

= What does the next frame need?

A camera looks along a straight rail. A mark on the rail is at position 8, but the center of the image points at 2. After each frame the camera moves three quarters of the remaining distance to the mark. Before reading on, predict the next two positions. Will the camera ever point exactly at 8?

== Choose a state

A *state* contains enough information to calculate what happens next under the model. The mark stays still. There is no momentum and each move is completed before the next measurement. The current position $x$ is therefore enough. The signed gap is $8-x$, negative if we have passed the mark.

Let $x_n$ be the position at frame $n$, with $x_0=2$. Then
$ x_(n+1)=x_n+3/4(8-x_n)=1/4 x_n+6. $
This is a *discrete-time dynamical system*. The time labels are integers. The same map $F(x)=x/4+6$ gives the next state at every step. The sequence of states starting from a particular value is its forward *orbit*.

#plate[
  #table(columns: 5, align: center,
    table.header([Frame $n$],[0],[1],[2],[3]),
    [Position $x_n$],[2],[6.5],[7.625],[7.90625],
    [Gap $8-x_n$],[6],[1.5],[0.375],[0.09375],
  )
][The amount added changes each time. Each gap is a quarter of the previous gap.]

We can solve for the position at any frame. Put $e_n=x_n-8$, the signed error. Subtracting 8 from the update gives $e_(n+1)=e_n/4$. Repeating,
$ e_n=4^(-n)e_0, quad x_n=8-6 dot 4^(-n). $
At every finite frame the gap is positive, yet it tends to zero. The orbit *converges* to 8.

== Change the size of the correction

Replace three quarters by a gain $g$. The map is $F(x)=x+g(8-x)$, and the error is multiplied by $1-g$. A gain greater than one carries the camera past the mark. Whether it eventually settles depends on the magnitude of that multiplier.

#plate[
  #panel(69, alt: "At gain 0.5 the dots climb toward 8 from below. At gain 1.75 they jump from 2 to 12.5 and then alternate on either side of 8 with shrinking gaps.", {
    let p(n,x)=(10+13*n,58 - 3.85*x)
    seg(p(0,0),p(8.4,0))
    seg(p(0,0),p(0,14.5))
    seg(p(0,8),p(8.3,8),c:muted,dash:"dashed")
    for n in range(9) {mark(8.9+13*n,60,str(n))}
    for x in (2,8,14) {mark(2,56.4 - 3.85*x,str(x))}
    for (g,c) in ((0.5,accent),(1.75,rust)) {
      let pts=range(9).map(n=>p(n,8 - 6*calc.pow(1 - g,n)))
      trace(pts,c:c,w:0.85pt)
      for pt in pts {point(..pt,c:c)}
    }
    mark(29,6,[$g=1.75$],c:rust)
    mark(62,38,[$g=0.5$],c:accent)
    mark(120,56,[$n$])
  })
][Two orbits starting from 2. Only the dots are actual states. Straight segments make the order of the observations visible.]

#worked[Find the whole range that settles][
  Write $a=1-g$. The exact error $e_n=a^n e_0$ goes to zero for all starting errors precisely when $abs(a)<1$. Solving $-1<1-g<1$ gives $0<g<2$.

  At $g=1$ one move reaches the target. At $g=2$ the error reverses sign without changing size, producing a two-frame cycle unless the camera starts on target. At $g=0$ every position is left unchanged.
]

== Composition keeps track of time

Write $F^2(x)=F(F(x))$ and, more generally, $F^n$ for $n$ applications. We take $F^0(x)=x$. For example, $F(x)=x/4+6$ gives $F^2(x)=x/16+7.5$. Here $F^2(x)$ means iteration. We write $(F(x))^2$ for the square of the value. Joining two stretches of an orbit gives
$ F^(m+n)(x)=F^m (F^n (x)). $

Each present state has exactly one next state in a deterministic model. Reversing the clock can be harder. If $F(x)=x^2$ on the real line, both $2$ and $-2$ lead to 4, and nothing leads to $-4$.

#pagebreak(weak: true)
#worked[When position leaves something out][
  Suppose one frame’s motion is half the previous motion plus a correction toward 8. At position 6, a camera that just moved right by 4 will next move 2 units farther right than one that just stood still. The two futures disagree.

  Store the last signed movement $v$ as well. Then $w=v/2+g(8-x)$ is the next movement, and the updated state is $(x+w,w)$. One rule on ordered pairs now determines the future.
]

#plate[
  #panel(40, alt: "An arrow from (6, 4) leads to (9, 3). A second arrow from (6, 0) leads to (7, 1). Each pair gives a position followed by the last movement.", {
    seg((12,32),(115,32))
    mark(9,34,[4.5])
    mark(112,34,[10])
    seg((12,32),(12,3))
    pointer((40,9),(96,14.75),c:accent,w:1.2pt)
    pointer((40,32),(58.67,26.25),c:rust,w:1.2pt)
    for (x,y,c) in ((40,9,accent),(40,32,rust),(96,14.75,accent),(58.67,26.25,rust)) {
      point(x,y,c:c)
    }
    mark(35,3,[$(6,4)$],c:accent)
    mark(98,12,[$(9,3)$],c:accent)
    mark(34,34,[$(6,0)$],c:rust)
    mark(60,22,[$(7,1)$],c:rust)
    mark(2,2,[$v$])
    mark(117,30,[$x$])
  })
][With gain $1/2$, the two states with $x=6$ have different futures. The horizontal scale shows positions from 4.5 to 10. The vertical coordinate records the previous movement.]

A changing outside condition may also need a place in the state. If the controller alternates two gains, storing the current position and which gain comes next gives a single update rule. That idea will let us compare periodically driven systems with simpler maps.

#practice[
+ Start at 12 with gain $3/4$. Find the next three positions and the error after ten moves.
+ From initial position 2, how many moves with gain $1/2$ are needed for the first time within $0.1$ of the mark?
+ Find $F^2(x)$ and $F^3(x)$ for $F(x)=2x-3$. Compare with the ordinary square at $x=4$.
+ A record of consecutive positions begins $2,11,6.5$. Find the gain, predict the next entry and explain whether the positions converge.
+ An alternating controller uses gain $1/2$ and then gain 2, repeating that pair. Write the two-move error rule. Do all positions converge, including the intermediate frames? What if we store the next gain too?
][
+ The initial error is 4, so the successive errors are $1,1/4,1/16$. The positions are $9,8.25,8.0625$. After ten moves the error is $4(1/4)^10=4^(-9)$.
+ Solve $6(1/2)^n<0.1$, or $2^n>60$. The first power above 60 is $2^6=64$, giving six moves.
+ Substitution gives $F^2(x)=2(2x-3)-3=4x-9$ and $F^3(x)=8x-21$. Thus $F^2(4)=7$, whereas $(F(4))^2=5^2=25$.
+ Errors are $-6,3,-1.5$, multiplying by $-1/2$. Hence $g=1.5$. The next error is $0.75$, giving $8.75$. The errors alternate and shrink to zero.
+ The two factors are $1/2$ and $-1$, so $e_(2j+2)=-e_(2j)/2$. The even errors tend to zero. The odd errors are half the preceding even ones, so all positions converge to 8. The pair of position and next gain has no limit, since that gain keeps alternating.
]

= A picture of repeated substitution

Suppose a display updates by $F(x)=0.8-0.6x$ on the interval $[0,1]$. If it ever settles, where can it settle? Once we have a candidate, how can we prove that every starting value reaches it in the limit?

== A graph that feeds itself

If $x_n arrow.r p$ and $F$ is continuous at $p$, then $F(x_n) arrow.r F(p)$. But $F(x_n)=x_(n+1)$ tends to the same $p$. Thus $F(p)=p$. A *fixed point* is a state with this property. Graphically it is the horizontal coordinate of an intersection of $y=F(x)$ with $y=x$. In this case $1.6p=0.8$, so $p=0.5$.

To see an orbit on this graph, move vertically from the current input to the curve. The height gives the output. Move horizontally to the diagonal, where that height becomes the next input. Repeat. This drawing is called a *cobweb diagram*.

#plate[
  #panel(73, alt: "One line rises with slope 0.6 and the other falls with slope minus 0.6. The first set of steps forms a staircase, the second a sequence of shrinking rectangles.", {
    for (j,a,b) in ((0,0.6,0.2),(1,-0.6,0.8)) {
      let x0=7+j*62
      let p(x,y)=(x0+50*x,61 - 50*y)
      seg(p(0,0),p(1.04,0))
      seg(p(0,0),p(0,1.02))
      seg(p(0,0),p(1,1),c:muted,dash:"dashed")
      seg(p(0,b),p(1,a+b),c:accent,w:1.5pt)
      let x=0.08
      let y=0
      for n in range(7) {
        let z=a*x+b
        seg(p(x,y),p(x,z),c:rust,w:0.9pt)
        seg(p(x,z),p(z,z),c:rust,w:0.9pt)
        if n==0 {
          pointer(p(x,y),p(x,z),c:rust)
          pointer(p(x,z),p(z,z),c:rust)
        }
        x=z
        y=z
      }
      point(..p(.5,.5),c:ink)
      mark(x0 - 1,64,[0])
      mark(x0+23,64,[0.5])
      mark(x0+48.5,64,[1])
      if j==0 {mark(x0+9,1,[$0.2+0.6x$],c:accent)}
      else {mark(x0+8,1,[$0.8-0.6x$],c:accent)}
    }
  })
][Read vertically to the solid line, horizontally to the dashed diagonal. From the same start, the left map approaches 0.5 from below and the right one alternates about 0.5.]

An intersection alone tells us what happens at that exact point. To judge the response to a small disturbance we need to compare distances.

== A uniform distance guarantee

Suppose a continuous map takes a closed bounded interval $[a,b]$ into itself. The continuous difference $F(x)-x$ is nonnegative at $a$ and nonpositive at $b$. The intermediate value theorem gives a fixed point somewhere between them, possibly at an endpoint.

A *contraction* on this interval satisfies
$ abs(F(x)-F(y))<=q abs(x-y) $
for every pair $x,y$, with the same constant $0<=q<1$. If $p,r$ are fixed then $abs(p-r)<=q abs(p-r)$, forcing $p=r$. Applying the bound to $x_n$ and $p$ repeatedly gives
$ abs(x_n-p)<=q^n abs(x_0-p). $
This proves uniqueness and convergence for the whole interval. Both maps in the picture are contractions with $q=0.6$.

#worked[Build a guaranteed approximation][
  Iterate $F(x)=sqrt(2+x)$ on $[1,3]$. Its range $[sqrt(3),sqrt(5)]$ lies inside the interval. Its derivative is $1/(2sqrt(2+x))$, always below $0.3$. The mean value theorem says the slope between any two different inputs equals the derivative somewhere between. Hence $q=0.3$ works.

  Solving $p^2=2+p$ gives $p=2$ or $-1$. The positive square root rules out $-1$. From $x_0=1$ we have $abs(x_6-2)<=0.3^6=0.000729$. The derivative bound gives this accuracy before we compute a single square root.
]

A practical bound can avoid using the unknown $p$. The triangle inequality gives
$ abs(x-p)<=abs(x-F(x))+abs(F(x)-p)
 <= abs(x-F(x))+q abs(x-p). $
Thus a remaining error is at most $abs(x-F(x))/(1-q)$. If $q$ is near one, successive iterates can look close while still being far from the limit.

#pagebreak(weak: true)
== Stability near a fixed point

Call $p$ *stable* if for every tolerance $epsilon>0$ there is a starting tolerance $delta>0$ such that $abs(x_0-p)<delta$ keeps every $x_n$ within $epsilon$ of $p$. It is *attracting* if all points sufficiently close converge to it. A fixed point with both properties is *asymptotically stable*.

For a continuously differentiable map the *multiplier* $F'(p)$ predicts this behavior in many cases. If $abs(F'(p))<1$, continuity gives a small interval centered at $p$ where $abs(F')<=q<1$. The mean value theorem gives $abs(x_(n+1)-p)<=q abs(x_n-p)$. Thus the interval maps into itself and $p$ is asymptotically stable. At an endpoint use the part of the interval in the domain, assuming the map preserves that domain.

If $abs(F'(p))>1$, choose $r>1$ below that magnitude. Near $p$ the mean value theorem now gives $abs(F(x)-p)>=r abs(x-p)$. Any sufficiently close starting point other than $p$ eventually leaves this neighborhood. This is a *repelling* fixed point. An orbit can still return later from farther away.

#worked[One slope, two outcomes][
  Both $F(x)=x-x^3$ and $G(x)=x+x^3$ fix zero with derivative 1. For $0<abs(x)<1$, the first multiplies magnitude by $1-x^2$ and preserves sign. The magnitudes decrease to a limit $l>=0$ satisfying $l=l-l^3$, so $l=0$.

  The second multiplies by $1+x^2$. A bounded nonzero orbit near zero would increase in magnitude to a positive limit satisfying $l=l+l^3$, impossible. At multiplier 1 the nonlinear terms decide.
]

#practice[
+ Sketch two cobweb steps for $F(x)=1-x/2$ from zero. Find its fixed point and multiplier.
+ A map on $[0,1]$ is $F(x)=0.2+0.4x^2$. Prove it has exactly one fixed point there and bound the error after 12 steps without solving the quadratic.
+ For a contraction with $q=0.98$, the latest update changes the value from $x$ by $0.002$. Bound $abs(x-p)$. Give a linear example attaining your bound.
+ Classify both fixed points of $F(x)=x^2$ on the real line. Why can a start at $-1$ reach a repelling fixed point?
+ Compare $F(x)=-x$, $G(x)=-x+x^3$ and $H(x)=-x-x^3$ near zero. All have multiplier $-1$. Which behaviors can you prove?
][
+ The first two vertical moves end at $(0,1)$ and $(1,1/2)$, each followed by a horizontal move to the diagonal. Solving $p=1-p/2$ gives $p=2/3$. The multiplier $-1/2$ gives alternating convergence.
+ The range $[0.2,0.6]$ lies inside $[0,1]$ and $abs(F'(x))=0.8x<=0.8$. The contraction argument gives one fixed point and error at most $0.8^12 dot 1 approx 0.06872$ from any start in the interval.
+ The bound is $0.002/(1-0.98)=0.1$. With $F(x)=0.98x$ and $x=0.1$, the update is to $0.098$ and the fixed point is zero, so equality holds.
+ Solving $x^2=x$ gives 0 and 1. Derivatives 0 and 2 give attraction and repulsion, respectively. Repulsion concerns nearby distinct points. The distant point $-1$ maps exactly to 1 and stays there.
+ Under $F$, magnitudes stay fixed, giving stability without attraction. For $0<abs(x)<1$, $G$ reverses sign and multiplies magnitude by $1-x^2$, so the decreasing magnitudes tend to zero. Under $H$ magnitudes grow by a factor $1+x^2$ and leave any small interval, since a positive finite limiting magnitude is impossible.
]

= Two destinations and a boundary

Imagine applying the same contrast adjustment many times to a grayscale image. For a single pixel let 0 mean black and 1 mean white. A designer chooses the smooth rule
$ S(x)=3x^2-2x^3. $
After many passes, what becomes of a pixel that starts at 0.49? How different would its fate be at 0.51?

== A region that keeps its points

A set $I$ is *forward invariant* if $S(x)$ belongs to $I$ whenever $x$ does. Here $S(0)=0$, $S(1)=1$ and $S'(x)=6x(1-x)>=0$ on $[0,1]$. The curve rises from 0 to 1, so this interval is forward invariant.

Subtracting the input from the output reveals the sign of the motion,
$ S(x)-x=x(1-x)(2x-1). $
It is negative between 0 and $1/2$, positive between $1/2$ and 1. Each of those open intervals is itself forward invariant, because $S$ is strictly increasing and fixes the endpoints.

#plate[
  #panel(69, alt: "The S-shaped curve meets the diagonal at 0, one half and 1. Below one half the arrows point toward black. Above one half they point toward white.", {
    let p(x,y)=(6+54*x,59 - 54*y)
    seg(p(0,0),p(1.04,0))
    seg(p(0,0),p(0,1.04))
    seg(p(0,0),p(1,1),c:muted,dash:"dashed")
    let f(x)=x*x*(3 - 2*x)
    trace(range(121).map(i=>p(i/120,f(i/120))))
    for x in (0,0.5,1) {
      point(..p(x,x),c:rust)
      mark(5+54*x,62,str(x))
    }
    for x in (0.25,0.75) {
      pointer(p(x,x),p(x,f(x)),c:rust)
    }
    mark(13,9,[$S(x)$],c:accent)
    let pos(x)=(71+49*x,31)
    seg(pos(0),pos(1))
    for x in (0,0.5,1) {
      point(..pos(x),c:rust)
      mark(70+49*x,34,str(x))
    }
    pointer(pos(.42),pos(.10),w:1.4pt)
    pointer(pos(.58),pos(.90),w:1.4pt)
    mark(79,20,[direction of change])
    for i in range(21) {
      let r=int(calc.round(255*i/20))
      place(top+left,dx:(71+2.35*i)*1mm,dy:44mm,rect(width:2.36mm,height:5mm,fill:rgb(r,r,r),stroke:none))
    }
  })
][At left the vertical arrows give the sign of $S(x)-x$. At right the same sign is drawn along the state interval. Values on opposite sides of the middle gray move apart.]

#pagebreak(weak: true)
For $0<x_0<1/2$, the sequence decreases and is bounded below by zero. A decreasing sequence with a lower bound has a limit, its greatest lower bound. To see why, take any tolerance above that bound. At least one term falls below the tolerance line, or that line would itself be a larger lower bound. Every later term stays below it.

Continuity forces the limiting value to be fixed. The only fixed point in $[0,x_0]$ is zero. The same argument with increasing sequences gives limit 1 when $1/2<x_0<=1$. Middle gray itself stays put.

== The basin of a destination

The *basin of attraction* of a fixed point is the set of starting values converging to it. For black this is $[0,1/2)$, and for white it is $(1/2,1]$. Their common boundary is the repelling fixed point at $1/2$, with multiplier $3/2$.

#worked[How long does middle gray last?][
  Write $x=1/2+u$. Expansion gives $S(x)-1/2=1.5u-2u^3$. For $abs(u)<=0.1$ the distance from the middle is multiplied by a factor between $1.48$ and $1.5$. From $abs(u_0)=0.01$ it takes six passes to exceed 0.1. Indeed $0.01(1.5)^5<0.1$ while $0.01(1.48)^6>0.1$.

  A pixel initially closer to middle gray can take much longer to reveal its eventual color. Rounding to a limited set of grays can even hold a pixel at a value the continuous rule would leave.
]

== Invert the image after every pass

Now use $G(x)=1-S(x)$. The identity $S(1-x)=1-S(x)$ gives
$ G^2(x)=1-S(1-S(x))=S^2(x). $
The even frames follow the same orbit as before at twice the step interval. From below the midpoint, even frames tend to black and odd frames to white. From above, the roles reverse. The pair $0,1$ forms an attracting *cycle* of period two.

#plate[
  #panel(47, alt: "The first dot is at 0.42. Even-indexed dots approach zero from above, and odd-indexed dots approach one from below.", {
    let p(n,x)=(10+10.3*n,37 - 30*x)
    seg(p(0,0),p(10.3,0))
    seg(p(0,1),p(10.3,1),c:rulecolor)
    seg(p(0,0),p(0,1.1))
    let x=0.42
    let ps=()
    for n in range(11) {
      ps.push(p(n,x))
      x=1 - x*x*(3 - 2*x)
      mark(8.7+10.3*n,40,str(n))
    }
    trace(ps,c:muted,w:.8pt)
    for (n,u) in ps.enumerate() {point(..u,c:if calc.rem(n,2)==0 {accent} else {rust})}
    mark(4,5,[1])
    mark(4,35,[0])
    mark(118,37,[$n$])
  })
][Successive grays under $G$ from 0.42. The even and odd subsequences approach opposite ends of the interval.]

For any map $F$, a point has *least period* $k$ if $F^k (p)=p$ and no smaller positive step count returns it. Each point on that cycle is fixed by $F^k$. If $F$ is differentiable at every point on the cycle, the chain rule gives
$ (F^k)'(p)=F'(p) F'(F(p)) dots.c F'(F^(k-1)(p)). $
When the magnitude of this product is below one, small disturbances contract over a full cycle. For $G$ the product is $G'(0)G'(1)=0$.

#practice[
+ Compute $S(1/4)$ and $S(3/4)$. Which pixels converge to a gray strictly between 0 and 1?
+ A contrasting rule is $F(x)=sqrt(x)$ on $[0,1]$. Find its fixed points and basins by a monotonicity argument.
+ If $F$ is increasing on an interval that it maps into itself, show that every orbit is monotone after inspecting its first step. Can it have a cycle of least period greater than one?
+ Use the preceding result to show that a decreasing map of an interval into itself cannot have a cycle of least period three or more.
+ A three-cycle has derivatives $-2,0.1,3$ in order. Is it attracting or repelling? Estimate the effect of a small signed error after six iterations.
][
+ Substitution gives $5/32$ and $27/32$. Only $1/2$ remains between the extremes in the limit. Every other start lies in one of the two basins.
+ The fixed points solve $x^2=x$, giving 0 and 1. For $0<x<1$, $sqrt(x)>x$. The orbit increases and is bounded above by 1, so its limit is fixed and positive. Exactly zero stays at zero, and $(0,1]$ tends to 1.
+ If $x_1>=x_0$, applying $F$ gives $x_2>=x_1$. Induction continues the inequalities. Reverse them for $x_1<=x_0$. A monotone orbit returning to its starting value must be constant.
+ Applying a decreasing map twice gives an increasing map, so the even subsequence of any periodic orbit is monotone and periodic. It is constant. In particular $F^2(x_0)=x_0$, leaving only periods one and two.
+ The one-circuit multiplier is $(-2)(0.1)(3)=-0.6$. The cycle attracts because its magnitude is less than one. After six steps the linear estimate is $(-0.6)^2=0.36$ times the original error, with the original sign. The error can still grow on some individual steps.
]

= Turn a parameter slowly

A controller applies a correction $a-x^2$ to an error $x$ at every step. The setting $a$ stays constant during one run. We repeat the run with a slightly different setting. Can a stable resting point disappear between the two runs?

A *parameter* selects one rule from a family of rules. A *bifurcation* occurs where a small parameter change makes a qualitative difference, such as the appearance of a pair of fixed points. The first task is to keep two graphs separate. An orbit graph follows one system in time. A bifurcation diagram compares many systems.

== Two fixed points meet

For $F_a (x)=x+a-x^2$ on the real line, a fixed point solves $x^2=a$. There are none for $a<0$, one for $a=0$ and two for $a>0$. This creation or destruction of a pair is a *fold*, also called a saddle-node bifurcation.

#plate[
  #panel(66, alt: "No branch appears for negative a. At zero two branches meet. As a increases the positive branch rises and the negative branch falls symmetrically.", {
    let p(a,x)=(31+121*a,31 - 35*x)
    seg(p(-.18,0),p(.68,0))
    seg(p(0,-.8),p(0,.8))
    for sign in (-1,1) {
      trace(range(81).map(i=>p(i*i/10000,sign*i/100)),c:if sign==1 {accent} else {rust},dash:if sign==1 {"solid"} else {"dashed"})
    }
    let a=0.25
    seg(p(a,-.8),p(a,.8),c:muted,dash:"dotted")
    point(..p(a,.5),c:accent)
    point(..p(a,-.5),c:rust)
    point(..p(0,0),c:ink)
    mark(9,4,[$x$ fixed])
    mark(16,24,[none])
    mark(26,32,[0])
    mark(57,61,[0.25])
    mark(116,30,[$a$])
    mark(72,17,[attracting],c:accent)
    mark(73,39,[repelling],c:rust)
  })
][Follow a vertical line to read the fixed points for one setting. At $a=0.25$ they are $0.5$ and $-0.5$. The solid branch attracts throughout the displayed positive range.]

At $x=-sqrt(a)$ the multiplier $1-2x$ is greater than one. At $x=sqrt(a)$ it lies strictly between $-1$ and 1 for $0<a<1$. So in that range one branch repels and the other attracts.

Exactly at $a=0$ the multiplier is 1. The map $x-x^2$ takes each $0<x<1$ to a smaller positive value, leading to zero. For $x<0$ each step moves farther left. A bounded decreasing orbit there would have to approach a negative fixed point, and none exists. Zero attracts only from the right.

#worked[A long pause can imitate a fixed point][
  Set $a=-0.0001$. Every step is negative. Whenever $abs(x)<=0.01$, its magnitude is between $0.0001$ and $0.0002$. Starting at $0.01$, reaching $-0.01$ or below takes at least 100 steps and at most 200.

  A short observation near zero could suggest that the error is settling. The uniform lower bound on the magnitude of each change proves that the orbit must pass through.
]

== A family on a fixed interval

For a different kind of transition, take a signal $x$ between 0 and 1. Amplify it by $r$ and multiply by the remaining headroom $1-x$. This gives the *logistic map*
$ L_r (x)=r x(1-x), quad 0<=r<=4. $
The identity $x(1-x)=1/4-(x-1/2)^2$ puts its range inside $[0,r/4]$, so the full interval is invariant.

Solving $L_r (x)=x$ by factoring out $x$ gives zero for every $r$ and a second branch $p=1-1/r$ for $r!=0$. The second point lies in $[0,1]$ when $r>=1$ and meets zero at $r=1$. Dividing by $x$ too soon would lose a whole branch.

#plate[
  #panel(66, alt: "The zero branch switches from solid to dashed at r equal to 1. A second branch rises from there and turns dashed at r equal to 3.", {
    let p(r,x)=(8+26*r,54 - 55*x)
    seg(p(0,0),p(4.23,0))
    seg(p(0,0),p(0,.92))
    seg(p(0,0),p(1,0),c:accent,w:2pt)
    seg(p(1,0),p(4,0),c:rust,w:1.4pt,dash:"dashed")
    for (a,b,c,d) in ((1,3,accent,"solid"),(3,4,rust,"dashed")) {
      trace(range(a*50,b*50+1).map(i=>p(i/50,1 - 50/i)),c:c,dash:d)
    }
    for r in range(5) {
      mark(7+26*r,57,str(r))
      if r>1 {seg(p(r,0),p(r,1 - 1/r),c:rulecolor,dash:"dotted")}
    }
    point(..p(1,0),c:ink)
    point(..p(3,2/3),c:ink)
    mark(0,0,[$x$])
    mark(118,51,[$r$])
    mark(30,10,[$p=1-1\/r$],c:accent)
    mark(69,42,[$x=0$],c:rust)
  })
][Fixed points in the state interval. Solid segments have multiplier magnitude below one. Dashed segments have magnitude above one. The dark points need a separate argument.]

The derivative $L'_r (x)=r(1-2x)$ gives multiplier $r$ at zero and $2-r$ at $p$. For $0<=r<1$, zero attracts. At $r=1$ the map becomes $x-x^2$, so all points in $[0,1]$ still converge to zero. For $1<r<3$, zero repels and $p$ attracts nearby starts. Over the full real line the branches cross and exchange stability at 1. This is a *transcritical bifurcation*.

#worked[Locate the transition to alternating errors][
  At $r=1.8$, $p=4/9$ and its multiplier is $0.2$. At $r=2.6$, $p=8/13$ and its multiplier is $-0.6$. Small errors shrink in both cases. In the second they alternate signs. At $r=3$, the multiplier reaches $-1$ and our strict test runs out.
]

== When does the whole interior converge?

The derivative test concerns nearby starts. To reach every starting point $0<x_0<1$ when $1<r<=2$, use the shape of the parabola. The first image lies in $(0,r/4]$, which is contained in $(0,1/2]$. On this interval the rule increases and fixes $p=1-1/r$. From step one onward an iterate below $p$ stays below it, and one above $p$ stays above it.

The factorization $L_r (x)-x=r x(p-x)$ gives the direction in both cases. Below $p$ the steps go up, and above $p$ they go down. Either way, the iterates converge to a positive fixed point by monotonicity and continuity. The only candidate is $p$. Including $x_0=1$ would spoil the claim, since the first step would take us straight to zero.

#practice[
+ For $F_a$ at $a=0.09$, find both fixed points and classify them. At which positive value of $a$ does the upper branch have zero multiplier?
+ For $a<0$, give a simple upper bound on the orbit of $F_a$ after $n$ steps and prove it tends to $-infinity$.
+ Why is 4 the largest nonnegative $r$ for which the full interval $[0,1]$ is forward invariant under $L_r$?
+ At $r=2$ prove that every start strictly between 0 and 1 converges to $1/2$. Use $u=1-2x$ to simplify the iteration.
+ At $r=3.2$ show that the positive fixed point repels. Could a nonzero start still land exactly on it? Find one different from the fixed point itself.
][
+ The points are $-0.3$ and $0.3$. Their multipliers are $1.6$ and $0.4$, so the lower one repels and the upper one attracts. The equation $1-2sqrt(a)=0$ gives $a=1/4$.
+ Since $F_a (x)<=x+a$, induction gives $x_n<=x_0+n a$. The upper bound eventually lies below any prescribed real number and stays there.
+ At the midpoint the output equals the maximum $r/4$. For $r>4$ this exceeds 1. For $0<=r<=4$ all outputs lie between zero and that maximum.
+ From $x_(n+1)=2x_n (1-x_n)$ we get $u_(n+1)=1-4x_n (1-x_n)=u_n^2$. Thus $u_n=u_0^(2^n)$ tends to zero because $abs(u_0)<1$. Solving back gives $x_n arrow.r 1/2$.
+ Here $p=11/16$ and the multiplier is $-1.2$. Reflection about the midpoint preserves the output, so $1-p=5/16$ maps to exactly $p$. An exceptional orbit can land on the repelling point.
]

= Where a cycle comes from

At $r=3.2$ the logistic map sends 0.5 to 0.8 and then to 0.512. The next two values are 0.7995392 and about 0.512884. The orbit seems to be approaching a high value and a low one, in alternation. How can we distinguish a true two-cycle from a slowly fading oscillation?

== Solve for the pair together

Let $x!=y$ be the two states of a cycle for $L_r (x)=r x(1-x)$, with $r>0$. Then
$ y=r x(1-x), quad x=r y(1-y). $
Subtract to get $y-x=r(x-y)(1-x-y)$. Since the two states differ, division gives $x+y=1+1/r$. Neither state is zero, since zero would stay put. Multiplying the original equations and canceling $x y$ gives $(1-x)(1-y)=1/r^2$. Consequently
$ x+y=(r+1)/r, quad x y=(r+1)/r^2. $
They are roots of the quadratic obtained from $(z-x)(z-y)$. The quadratic formula gives
$ x_(plus.minus)= (r+1 plus.minus sqrt((r+1)(r-3)))/(2r). $

For $0<r<3$ the roots are complex. At 3 they coincide at $2/3$. For $3<r<=4$ both are positive, since their sum and product are positive. The two numbers $1-x,1-y$ also have positive sum and product, so both roots are below 1.

#worked[Verify the reverse direction][
  The sum and product were necessary conditions. To see that they suffice, write $1-x=y-1/r$. Then
  $ r x(1-x)=r x y-x=(r+1)/r-x=y. $
  Interchanging the two roots gives the other equation. The distinct roots really do form a cycle.
]

== Ask about one full lap

The multiplier at either point for the two-step map is
$ M=r^2(1-2x)(1-2y)
  =r^2(1-2(x+y)+4x y)
  =4+2r-r^2. $
This decreases from 1 as $r$ rises above 3. It reaches $-1$ at $r=1+sqrt(6) approx 3.44949$. Hence the cycle attracts nearby points for
$ 3<r<1+sqrt(6). $
At $r=3.2$ the two values are about $0.51304$ and $0.79946$. Here $M=0.16$, so the error at a given phase shrinks quickly every two steps.

#plate[
  #panel(66, alt: "The solid branch splits near height two thirds when r reaches 3. The two new branches move apart and turn dashed near 3.45.", {
    let p(r,x)=(10+103*(r - 2.65),55 - 94*(x - .36))
    let root(r,s)=(r+1+s*calc.sqrt(calc.max(0,(r+1)*(r - 3))))/(2*r)
    let cut=1+calc.sqrt(6)
    seg(p(2.65,.36),p(3.7,.36))
    seg(p(2.65,.36),p(2.65,.925))
    for r in (2.7,3,3.2,3.45,3.65) {
      let x=p(r,.36).at(0)
      seg((x,55),(x,4),c:rulecolor,dash:"dotted")
      mark(x - 2.8,58,str(r))
    }
    for v in (.4,.6,.8) {mark(1,p(3,v).at(1) - 1.5,str(v))}
    trace(range(36).map(i=>{let r=2.65+i/100
      p(r,1 - 1/r)}))
    trace(range(71).map(i=>{let r=3+i/100
      p(r,1 - 1/r)}),c:rust,dash:"dashed",w:1pt)
    for s in (-1,1) {
      trace(range(91).map(i=>{
        let r=3+(cut - 3)*i*i/8100
        p(r,root(r,s))
      }))
      trace(range(36).map(i=>{
        let r=cut+(3.7 - cut)*i/35
        p(r,root(r,s))
      }),c:rust,dash:"dashed",w:1.1pt)
      point(..p(cut,root(cut,s)),c:ink)
    }
    point(..p(3,2/3),c:ink)
    mark(69,6,[$x_+$],c:accent)
    mark(63,47,[$x_-$],c:accent)
    mark(120,53,[$r$])
  })
][The single stable fixed point loses stability as a stable two-cycle appears. Dashed branches are repelling. Each vertical slice describes one rule.]

The event at 3 is a *period-doubling bifurcation*. The new orbit needs twice as many steps to return. The multiplier calculation also pinpoints where the two-cycle itself loses this strict attraction test.

== What happens right at 3?

Write $x=2/3+u$. One step changes $u$ to $-u-3u^2$. Substituting this expression once more produces
$ u_(n+2)=u_n (1-18u_n^2-27u_n^3). $
For $0<abs(u_n)<=0.1$ the parenthesis lies strictly between zero and one, because $0<u_n^2 (18+27u_n)<=0.207$. The even errors decrease in magnitude without switching sign. Their limit must be fixed by this two-step rule, and zero is the only such small error. The odd errors then tend to zero by continuity. The ratio of successive even errors approaches one, so this attraction becomes slow.

#pagebreak(weak: true)
== Use a numerical diagram as evidence

For each setting, start at 0.37 and run a long initial stretch before plotting a short record of subsequent values. In an attracting cycle the dots may gather around a few heights. For slow convergence they may still be moving. A narrow range of settings can be missed entirely between sampled parameter values.

#plate[
  #panel(61, alt: "A single trace splits at 3, then splits again near 3.45. Bands of scattered dots widen and merge as the parameter approaches 4, interrupted by narrow clear gaps.", {
    let p(r,x)=(10+99*(r - 2.9),51 - 47*x)
    seg(p(2.9,0),p(4.01,0))
    seg(p(2.9,0),p(2.9,1))
    for r in (3,3.2,3.4,3.6,3.8,4) {
      mark(p(r,0).at(0) - 2.5,54,str(r))
    }
    for v in (0,0.5,1) {mark(2,p(3,v).at(1) - 1.4,str(v))}
    for j in range(221) {
      let r=2.9+1.1*j/220
      let x=.37
      for i in range(220) {x=r*x*(1 - x)}
      for i in range(28) {
        x=r*x*(1 - x)
        point(..p(r,x),c:accent,r:.19)
      }
    }
  })
][Here the first 220 steps were set aside and 28 more plotted at each of 221 settings from 2.9 to 4. The branches near 3 can be checked against the exact calculation.]

#practice[
+ Evaluate the cycle multiplier at $r=3.1$ and $r=3.5$. Predict the response to small errors over two steps in each case.
+ Find the setting above 3 giving multiplier zero. Show that one member of that cycle must be $1/2$.
+ Prove that the separation of the cycle points is $sqrt((r+1)(r-3))/r$. What happens to its ratio to $sqrt(r-3)$ as $r$ decreases to 3?
+ At $r=3$, start with $u_0=0.01$. Calculate $u_2$ exactly. Explain the difficulty of distinguishing the orbit from a permanent two-cycle in a short record.
+ A plot drawn from $x_0=0$ has a single horizontal line. Explain why it differs from the numerical diagram and what conclusion about the diagram is justified by our algebra.
][
+ The values of $4+2r-r^2$ are $0.59$ and $-1.25$. A small error shrinks over a full lap in the first case. In the second it grows and reverses sign in the linear approximation, so the cycle repels.
+ Solve $4+2r-r^2=0$ to obtain the positive root $1+sqrt(5)$. The product of the two derivatives vanishes only if $r(1-2x)$ vanishes at one of the points, which means $x=1/2$.
+ Subtracting the two root expressions cancels the common term. The ratio becomes $sqrt(r+1)/r$ and tends to $2/3$. A small change above the threshold therefore creates a separation of square-root order.
+ The expression gives $0.01(1-0.0018-0.000027)=0.00998173$. The change over two steps is only $0.00001827$, easily lost if positions are rounded to three decimal places. The exact contraction in magnitude proves that this pair of errors is still changing.
+ Zero is fixed at every setting, even where it repels. A record of that orbit sees only zero. The calculation establishes the existence and local attraction of a two-cycle for $3<r<1+sqrt(6)$, giving an explanation for the pair of visible branches there. A finite plot alone samples particular initial conditions and times.
]

= Stretch, fold and lose a forecast

To understand how a simple rule can produce intricate motion, start with a strip of length one. Stretch it to twice its length. Fold the right half back over the left. Mark one point before stretching and follow its location through repeated folds.

The resulting *tent map* on $[0,1]$ is
$ T(x)=cases(2x & quad 0<=x<=1/2, 2-2x & quad 1/2<=x<=1). $
Both formulas agree at the peak. Each half of the domain maps onto the entire unit interval.

== Itineraries

Write L if the current point lies to the left of $1/2$ and R for the right. For points exactly on the boundary we allow either choice when describing a closed interval. A word such as LRL prescribes three consecutive locations, starting at time zero.

#plate[
  #panel(65, alt: "One peak becomes two and then four. Reading the eight branches left to right gives LLL, LLR, LRR, LRL, RRL, RRR, RLR and RLL.", {
    for j in range(3) {
      let p(x,y)=(3+41*j+35*x,41 - 35*y)
      let n=calc.pow(2,j+1)
      seg(p(0,0),p(1,0))
      seg(p(0,0),p(0,1))
      seg(p(0,.5),p(1,.5),c:muted,dash:"dotted")
      trace(range(n+1).map(i=>p(i/n,calc.rem(i,2))),w:1.2pt)
      for i in range(n+1) {
        let (x,y)=p(i/n,0)
        seg((x,y),(x,44),c:muted,w:.53pt)
      }
      if j==0 {mark(16,46,[$T$])}
      if j==1 {mark(56,46,[$T^2$])}
      if j==2 {mark(97,46,[$T^3$])}
    }
    for (i,w) in ([LLL],[LLR],[LRR],[LRL],[RRL],[RRR],[RLR],[RLL]).enumerate() {
      let x=4+i*14.3
      seg((x,55),(x+14.3,55),c:if calc.rem(i,2)==0 {accent} else {rust},w:1.3pt)
      mark(x+2,57,w)
    }
  })
][Each further iteration doubles the number of full branches. The row gives the eight intervals for the first three letters, ordered by starting position. A right-hand fold reverses order.]

To follow a word backward, the inverse for a left branch is $A(y)=y/2$. On the right it is $B(y)=1-y/2$. Each inverse shrinks distances by half. For a word of length $n$, start with the full range $[0,1]$ and use inverse branches in reverse letter order. You get a closed interval of length $2^(-n)$ that $T^n$ maps onto $[0,1]$.

#worked[Locate LRL without guessing][
  The final L gives $A([0,1])=[0,1/2]$. The preceding R gives $B([0,1/2])=[3/4,1]$. The first L gives $[3/8,1/2]$. As a check, $0.4$ visits $0.8$ and then $0.4$, so it starts with LRL. The shared endpoints permit two descriptions.
]

== A periodic point in every interval

For each $n$ the $2^n$ intervals from the words tile $[0,1]$, sharing only endpoints. This follows inductively. Each branch maps onto $[0,1]$ linearly, so a further step splits it at its midpoint into two full branches.

On any one of these intervals, $T^n$ is continuous and covers the whole range from 0 to 1, or from 1 to 0. The graph must cross the diagonal, possibly at an endpoint. This gives a point whose period divides $n$. Every open subinterval contains a whole small branch when $n$ is sufficiently large. Thus periodic points are *dense*. Every neighborhood contains at least one.

#worked[Force a period-three orbit][
  To repeat the word LLR choose $x=A(A(B(x)))=(1-x/2)/4$. Solving gives $x=2/9$. The successive values are $4/9,8/9,2/9$. The orbit has least period three and returns with multiplier $2 dot 2 dot (-2)=-8$. It repels nearby starts.
]

== Uncertainty becomes the full interval

If an initial measurement specifies only an interval with positive width, then some $T^n$ maps that interval onto $[0,1]$. It contains at least one full branch of $T^n$, and the image stays full at all later steps. Even an interval tightly around a particular starting value contains points whose eventual position differs from its forecast by at least $1/2$. This is *sensitive dependence on initial conditions*.

#plate[
  #panel(50, alt: "Start with the interval from three sixteenths to one quarter. Successive image intervals run from three eighths to one half, three quarters to one, zero to one half, and finally zero to one.", {
    for n in range(5) {
      let y=5+9.2*n
      let x(a)=22+94*a
      let lo= (3/16,3/8,3/4,0,0).at(n)
      let hi= (4/16,4/8,1,1/2,1).at(n)
      mark(1,y - 2,[$n=#n$])
      seg((22,y),(116,y),c:rulecolor)
      seg((x(lo),y),(x(hi),y),c:accent,w:4pt)
      point(x(lo),y,c:rust,r:.73)
      point(x(hi),y,c:rust,r:.73)
    }
    mark(21,45,[0])
    mark(66,45,[0.5])
    mark(115,45,[1])
  })
][All possible states starting in the interval from $3/16$ to $4/16$. Four iterations turn this narrow uncertainty into the entire range.]

One common definition of *chaos* combines sensitivity, dense periodic points and transitivity. Transitivity means that some forward image of any nonempty open interval meets any other such interval. We proved a stronger covering property for this map. The existence of a perfectly predictable fixed orbit such as zero is compatible with all three statements.

== Smooth the corner with a coordinate change

Set $h(x)=sin^2(pi x/2)$. This is a continuous increasing bijection of $[0,1]$ onto itself with continuous inverse. Since $sin(pi(1-x))=sin(pi x)$, either branch gives
$ h(T(x))=sin^2(pi x)=4h(x)(1-h(x))=L_4 (h(x)). $
The tent and logistic maps at this setting are *conjugate*. Iterating either one and changing coordinates gives the same result as changing coordinates first and iterating the other. Intervals go to intervals, so the density and full-coverage proofs transfer. A smooth parabola can hide exactly the same folding dynamics.

#practice[
+ Find both preimages of $0.7$ under $T$. For which output do the two formulas give the same input?
+ Find the interval of starts with initial word RLR. Check one interior point.
+ Find a two-cycle using the word LR. Verify its least period and multiplier.
+ Give a sufficient $n$ for every interval of length $0.01$ to cover $[0,1]$ under $T^n$. Allow for misalignment with branch boundaries.
+ Use $h$ to transfer the fixed tent point $2/3$ and the two-cycle from question 3 to $L_4$. Why are the periods preserved exactly?
][
+ The left and right inputs are $0.7/2=0.35$ and $1-0.7/2=0.65$. They coincide only for output 1, at the peak $x=1/2$.
+ Working backward gives $[1/2,1]$, then $[1/4,1/2]$, then $[3/4,7/8]$. For example $0.8 arrow.r 0.4 arrow.r 0.8$ fits RLR.
+ Solve $x=A(B(x))=(1-x/2)/2$, obtaining $x=2/5$. Its image is $4/5$ and the next is $2/5$. The two distinct points give least period two and multiplier $2(-2)=-4$.
+ A length larger than two branch widths guarantees that one entire branch fits. Since $2 dot 2^(-8)=0.0078125<0.01$, eight steps suffice. The need to fit a branch makes this a sufficient bound.
+ The fixed point becomes $sin^2(pi/3)=3/4$. The two-cycle becomes $sin^2(pi/5),sin^2(2pi/5)$. Conjugacy sends each step to a step. Injectivity of $h$ ensures that no distinct points of a cycle merge, so the least period stays the same.
]

= What remains predictable?

Release many points along a unit strip. Each follows the tent map. For a single poorly measured point the long-term location can be uncertain. For a collection of points we can still ask precise questions. What fraction should we expect in the left quarter? What happens to the distribution after another fold?

== Follow a whole distribution

Suppose the starting position $X$ is chosen uniformly from $[0,1]$. This means the probability of any subinterval equals its length. A point lands in $[a,b]$ after one step precisely when it starts in one of two intervals,
$ [a/2,b/2] quad "or" quad [1-b/2,1-a/2]. $
They overlap at most at a single point, which has probability zero under this distribution. Their combined length is $b-a$. Thus $T(X)$ is uniform too.

#plate[
  #panel(62, alt: "Two highlighted portions on opposite slopes of a tent project to the intervals from 0.2 to 0.4 and from 0.6 to 0.8.", {
    let p(x,y)=(12+97*x,50 - 45*y)
    seg(p(0,0),p(1,0))
    seg(p(0,0),p(0,1))
    for y in (.4,.8) {
      seg(p(0,y),p(1,y),c:muted,dash:"dashed")
      mark(3,48 - 45*y,str(y))
      for x in (y/2,1 - y/2) {seg(p(x,0),p(x,y),c:muted,dash:"dotted")}
    }
    trace((p(0,0),p(.5,1),p(1,0)),w:1.1pt)
    seg(p(.2,.4),p(.4,.8),c:rust,w:2.3pt)
    seg(p(.6,.8),p(.8,.4),c:rust,w:2.3pt)
    seg(p(.2,0),p(.4,0),c:rust,w:3pt)
    seg(p(.6,0),p(.8,0),c:rust,w:3pt)
    for x in (0,.2,.4,.6,.8,1) {mark(10+97*x,54,str(x))}
    mark(79,3,[output band])
  })
][The target band from 0.4 to 0.8 has two source intervals of length 0.2 each. Their combined length is exactly the width of the band.]

A distribution is *invariant* when one update sends it to the same distribution. A uniform start stays uniform at every step by induction. In particular, the chance of landing in the left quarter stays $1/4$.

#pagebreak(weak: true)
#worked[Is every pair of observations independent?][
  For a uniformly chosen start, each word of length $n$ in L and R has probability $2^(-n)$ by the branch calculation. The letters have the same joint probabilities as independent fair coin tosses.

  Yet if $X$ is in $[0,0.1]$, then $T(X)$ is certainly in $[0,0.2]$. Without the first observation the probability of the second event is only 0.2. The full positions are dependent. Observing only a half-interval discards information.
]

== A change of coordinates changes the counts

We found that $Y=h(X)=sin^2(pi X/2)$ follows the logistic rule at 4 whenever $X$ follows the tent rule. If $X$ is uniform then $h(T(X))$ has the same distribution as $h(X)$. This gives an invariant distribution for $L_4$.

Since $h$ increases, the probability of $Y<=y$ is the length of $[0,h^(-1)(y)]$. For $0<=y<=1$ it is
$ P(Y<=y)=2/pi arcsin(sqrt(y)). $
For example, the left quarter has probability $2/pi dot pi/6=1/3$. Differentiating this cumulative probability gives the density on $0<y<1$,
$ rho(y)=1/(pi sqrt(y(1-y))). $
A density integrates to the probability in a range. Near each endpoint it is large because $h$ compresses a comparatively wide range of $X$ into a narrow range of $Y$.

#plate[
  #panel(56, alt: "Twelve bars form a symmetric U. Both end bars rise well above one twelfth. Every interior bar is lower, with the middle pair shortest.", {
    let cdf(y)=2*calc.asin(calc.sqrt(y))/180deg
    let p(j,v)=(9+8.9*j,45 - 160*v)
    seg(p(0,0),p(12,0))
    seg(p(0,0),p(0,.25))
    for j in range(12) {
      let v=cdf((j+1)/12) - cdf(j/12)
      let (x,y)=p(j,v)
      place(top+left,dx:(x+.45)*1mm,dy:y*1mm,rect(width:7.95mm,height:(45 - y)*1mm,fill:accent))
    }
    seg(p(0,1/12),p(12,1/12),w:1.2pt,c:rust,dash:"dashed")
    for j in (0,3,6,9,12) {mark(7+8.9*j,48,str(j/12))}
    mark(31,5,[probability for each twelfth])
  })
][Exact probabilities for twelve equal intervals under the logistic invariant distribution. A uniform distribution would give the same height $1/12$ in every interval, shown by the dashed line.]

#pagebreak(weak: true)
These predictions concern a randomly chosen start with the given distribution. Zero stays at zero, defining a different invariant distribution concentrated there.

== A rate of amplification

The chain rule writes the derivative of $F^n$ as a product. Suppose all factors along an orbit exist and are nonzero. Logarithms of their magnitudes turn the product into a sum. The *Lyapunov exponent* is the following limit when it exists,
$ lambda=lim_(n arrow.r infinity) 1/n sum_(j=0)^(n-1) ln abs(F'(x_j)). $
If all derivatives exist but one is zero, later products vanish and we may use the extended value $-infinity$. Positive exponents describe exponential growth of infinitesimal errors. Finite errors may stop growing after they reach a fold or the scale of the interval.

#worked[Estimate a forecast horizon][
  Along a tent orbit avoiding the corners the slope has magnitude 2 at every step, so $lambda=ln 2$. If two points stay on the same branch at each step, an initial separation of $10^(-6)$ grows to $2^n dot 10^(-6)$. Reaching $0.01$ requires $2^n>=10^4$, first possible at step 14. If they straddle a fold, the distance may instead shrink.
]

There is another limitation to numerical forecasts. A starting number $k/2^m$ drops one power of two from the denominator under each tent step. After at most $m$ steps it reaches 0 or 1 and one more step gives zero. A grid of this form can therefore create a misleading picture of universal convergence.

#practice[
+ For a uniform start, find the probability that $T^7(X)$ lies in $[0.2,0.55]$.
+ With the same distribution, compute the probability that the first three letters are LRR. Given that the first two are LR, what is the probability of the third R?
+ For the logistic invariant distribution above, compute the probability in $[1/4,3/4]$. Compare it with the probability under a uniform start on $[0,1]$.
+ A two-cycle has full-lap multiplier $-1/4$. Find the Lyapunov exponent per step. What does its sign tell you?
+ Replace the tent peak by $(c,1)$ with $0<c<1$, keeping straight sides from $(0,0)$ and to $(1,0)$. Prove that the uniform distribution stays invariant. Are the L and R branches still equally likely?
][
+ Invariance keeps the seventh position uniform, so the probability equals $0.55-0.2=0.35$.
+ The LRR interval has length $1/8$ and the LR interval has length $1/4$. The conditional probability is their ratio, $1/2$.
+ At $3/4$ the cumulative probability is $2/pi dot pi/3=2/3$. Subtract $1/3$ at $1/4$ to obtain $1/3$. A uniform start would give $1/2$ to the same region.
+ The sum of the two logarithms equals $ln(1/4)$. Each step contributes an average of $(ln(1/4))/2=-ln 2$. The negative sign expresses exponential contraction of sufficiently small disturbances over repeated laps.
+ For a target interval of width $w$, the two inverse images have lengths $c w$ and $(1-c)w$. Their sum is $w$, proving invariance. The chances of starting on the left and right are $c$ and $1-c$, equal only at $c=1/2$.
]

= A clock that never repeats

A wheel turns at constant speed. Each time a lamp flashes, we record the position of a painted dot on its rim. Some flash rates show just five positions. Others put the dot arbitrarily close to every angle, with no exact repetition. Is this another kind of chaos?

== Wrap an interval into a circle

Measure angle in turns. Zero and one mark the same location. Write $\{x\}=x-floor(x)$ for the fractional part, always in $[0,1)$. If the wheel makes $alpha$ turns between flashes then
$ R_alpha (x)=\{x+alpha\}, quad
  R_alpha^n (x)=\{x+n alpha\}. $
The second equation follows because discarding a whole turn early makes no difference at the end.

Numbers near 0 and near 1 are close on the circle. Use the shorter arc length
$ d(x,y)=min(abs(x-y),1-abs(x-y)) $
for representatives in $[0,1)$. The difference of two angles is unchanged by a common rotation up to whole turns. Their circular distance stays exactly constant.

#plate[
  #panel(65, alt: "A turn of two fifths per flash traces a five-pointed star. With a step of the square root of two minus one turns, dots spread around the circle.", {
    for (i,a,N) in ((0,.4,5),(1,calc.sqrt(2) - 1,37)) {
      let c=31+62*i
      let p(x,r:22)=(c+r*calc.sin(2*calc.pi*x),29 - r*calc.cos(2*calc.pi*x))
      trace(range(121).map(j=>p(j/120)),c:muted,w:.75pt)
      for j in range(N) {
        if i==0 {
          pointer(p(j*a,r:20),p((j+1)*a,r:20),c:accent,w:.72pt)
          let pos=p(j*a,r:26)
          mark(pos.at(0) - 1,pos.at(1) - 1.2,str(j))
        }
        point(..p(j*a),c:if j==0 {rust} else {accent},r:if i==0 {if j==0 {1.4} else {.87}} else if j==0 {.94} else {.68})
      }
      if i==0 {mark(c - 13,56,[$alpha=2\/5$])}
      else {mark(c - 17,56,[$alpha=sqrt(2)-1$])}
    }
  })
][Both start at the top and turn clockwise. Left, the labels count flashes and the chords give their order. Right, 37 successive observations occupy distinct positions.]

#pagebreak(weak: true)
If $alpha=p/q$ in lowest terms with $q>0$, the first return occurs when $n p/q$ is an integer. The smallest positive $n$ is $q$. The orbit contains $q$ equally spaced points, though successive points may skip neighbors. If $alpha$ is irrational, a repetition would give an integer $(n-m)alpha$ with $n!=m$, a contradiction.

== Why an irrational orbit fills every arc

Nonrepetition is only the first step. We must also show the orbit leaves no open arc unvisited.

#worked[Find a very small rotation inside a large one][
  Fix a positive integer $N$ and divide $[0,1)$ into $N$ equal half-open intervals. Among $N+1$ observations, two must lie in the same interval. Let $q>0$ be the difference of their time labels. Since the points are distinct, a block of $q$ steps rotates the wheel by some distance $delta$ with $0<delta<1/N$, either forward or backward around the shorter arc.

  Observe every $q$th flash from the start. In one direction the dot now takes equal small steps of size $delta$. Up through $floor(1/delta)$ such steps, the gaps around the circle are at most $delta$, including the last gap back to the start. Every arc of length greater than $1/N$ contains one of these observations.

  We can make $1/N$ smaller than any given positive arc length. This proves density for every starting point.
]

Even though its orbit is dense, the rotation keeps nearby starts nearby forever. It has no sensitive dependence on the circle. Contrast this with a tent map, in which the image of any interval of positive length eventually covers the full range.

== Recover what a lamp can tell us

If the wheel rotates at $f$ turns per second and the lamp flashes $s$ times per second, then $alpha=f/s$. Counts of whole turns are missing. Frequencies $f+k s$ for integer $k$ yield identical samples. This ambiguity is called *aliasing*.

#worked[The wheel appears to turn backward][
  At 18 turns per second under 20 flashes per second, each frame advances $0.9$ turn. Taking the shorter displacement gives $-0.1$ turn per frame, an apparent rate of $-2$ turns per second. The two signed rates differ by precisely one flash rate.

  A second lamp at 19 flashes per second would give increments $18/19$ and $-2/19$, distinct even after removing whole turns. The extra observation separates these candidates.
]

#plate[
  #panel(43, alt: "One line gains 0.9 turn per flash and the other loses 0.1 turn. After ten flashes the totals are nine turns and minus one turn.", {
    let p(t,x)=(9+10.4*t,32 - 3*x)
    seg(p(0,0),p(10.6,0),c:muted)
    seg(p(0,-1),p(0,9.5),c:muted)
    seg(p(0,0),p(10,9),c:accent,w:1.3pt)
    seg(p(0,0),p(10,-1),c:rust,w:1.3pt)
    for n in range(11) {
      seg(p(n,.9*n),p(n,-.1*n),c:muted,dash:"dotted")
      point(..p(n,.9*n),c:accent,r:.74)
      point(..p(n,-.1*n),c:rust,r:.74)
    }
    mark(17,7,[accumulated turns])
    mark(69,38,[flash number])
    mark(113,37,[10])
  })
][Unwrapped positions for the two rates. At each flash the vertical difference is a whole number of turns. On the wheel the two dots would coincide.]

#practice[
+ Find the next five states from $0.1$ under rotation by $3/5$. What is the least period?
+ A display gives positions 0.99 and 0.03. Find their circular distance. Does this distance change after 100 rotations by $sqrt(2)$?
+ Prove that if two orbits under the same rotation agree at the same flash, they began together. Compare the tent map.
+ A wheel advances one quarter turn per flash at 16 flashes per second. Find all possible signed rates between $-25$ and 25 turns per second.
+ Compare two wheels, one advancing $alpha$ and one $alpha+0.001$ per frame, from the same start. After how many frames is their circular distance first $1/4$? Explain why this agrees with the absence of sensitive dependence.
][
+ Adding 0.6 and removing whole turns gives $0.7,0.3,0.9,0.5,0.1$. The denominator 5 is relatively prime to 3, so this is the least period.
+ The straight difference is 0.96. The shorter arc has length $1-0.96=0.04$. Common rotations preserve it, even after 100 steps.
+ The distance at meeting is zero and has been constant, so it was zero at the start. Under the tent map different points such as 0.2 and 0.8 both map to 0.4.
+ Rates have form $16(1/4+k)=4+16k$ with integer $k$. The values in range are $-12,4,20$.
+ The accumulated difference is $0.001n$ turns before removing wraps. It first reaches 0.25 at $n=250$. This experiment changes the rule applied to one wheel. Sensitivity compares nearby initial states under the same rule.
]

= Let the clock run continuously

A camera that corrects after every frame makes discrete jumps. A different design steers continuously. The signed error $x(t)$ now has an instantaneous rate of change proportional to the negative of the current error,
$ dot(x)=-k x, quad k>0. $
Here a dot denotes differentiation with respect to time. Does a very large $k$ eventually make the motion unstable, as a large gain did for the frame-by-frame controller?

== Follow a flow

Direct differentiation verifies the solution $x(t)=x_0 e^(-k t)$. To see that this is forced, use the product rule. The derivative of $e^(k t)x(t)$ is zero, so the product is constant. Every positive $k$ gives monotone decay of the magnitude. The sign of a nonzero initial error stays fixed.

A rule $dot(x)=f(x)$ assigns a velocity to each state, with no explicit time dependence. It is an *autonomous differential equation*. Write $Phi_t (x_0)$ for the state after time $t$ from $x_0$. Where unique solutions exist, their *flow* satisfies
$ Phi_0(x)=x, quad Phi_(s+t)(x)=Phi_s (Phi_t (x)). $
After time $t$, restarting at the state reached gives the same continuation. For the camera this identity follows from the multiplication rule for exponentials.

#worked[Why uniqueness matters][
  From zero, $dot(x)=sqrt(abs(x))$ admits the constant solution. For any $b>=0$ another solution waits at zero up to time $b$ and then follows $x(t)=(t-b)^2/4$. Its derivative is zero at the join and equals $(t-b)/2=sqrt(abs(x))$ afterward.

  The velocity rule is continuous but has no finite derivative at zero. The rule and starting point alone leave the waiting time undetermined.
]

#worked[Sample a flow or replace it by steps?][
  With $k=2$ and time interval $h=1.2$, exact sampling multiplies the error by $e^(-2.4) approx 0.09072$ each time.

  Holding the starting velocity constant for the full step gives the Euler approximation $x_(n+1)=x_n-2h x_n=-1.4x_n$. This artificial orbit oscillates and grows. In general the approximation contracts precisely when $0<k h<2$. A measurement at long intervals and a calculation with long steps have different effects.
]

#plate[
  #panel(61, alt: "The exact curve decreases toward zero from above. Steps of length 1.2 give Euler values 1, minus 1.4, 1.96 and minus 2.744.", {
    let p(t,x)=(10+25*t,27 - 10*x)
    seg(p(0,0),p(3.96,0))
    seg(p(0,-2.95),p(0,2.2))
    trace(range(191).map(i=>p(i/50,calc.exp(-2*i/50))))
    let ps=range(4).map(n=>p(1.2*n,calc.pow(-1.4,n)))
    trace(ps,c:rust,w:.95pt,dash:"dashed")
    for n in range(4) {
      point(..p(1.2*n,calc.exp(-2.4*n)),c:accent)
      point(..ps.at(n),c:rust)
    }
    for n in (1,2,3) {
      mark(7+30*n,29,str(calc.round(1.2*n,digits:1)))
    }
    for y in (-2,-1,0,1,2) {mark(2,25.5 - 10*y,str(y))}
    mark(24,13,[exact],c:accent)
    mark(79,6,[Euler],c:rust)
    mark(112,25,[$t$])
  })
][Both start from 1. The solid curve shows the exact solution. The dashed segments prolong the starting slope of each approximate step.]

== Read a phase line

An *equilibrium* $p$ satisfies $f(p)=0$. To predict the motion, mark each equilibrium on a line and draw a rightward arrow where $f$ is positive, a leftward arrow where it is negative.

We use the existence and uniqueness theorem for continuously differentiable $f$. A solution exists locally through any state in its open domain, is unique forward and backward, and can be continued while it stays in a closed bounded subinterval of the domain. A moving solution therefore cannot meet a stationary one in finite time. If they met, uniqueness backward would give identical histories.

#worked[Two attracting states][
  For $dot(x)=x-x^3=x(1-x)(1+x)$ the equilibria are $-1,0,1$. A start between 0 and 1 moves right, and a start above 1 moves left. Neither can cross 1, so both stay bounded and converge.

  Their limit must be an equilibrium. If $f$ at the limit were positive, for instance, continuity would keep the speed bounded below by a positive number for all sufficiently late times. That would force the position past any finite bound. The same argument applies for negative velocity. Thus all positive starts converge to 1. Negative starts converge to $-1$.
]

#plate[
  #panel(56, alt: "For a equal to minus one and zero all arrows point toward zero. For a equal to one, arrows on the left approach minus one and those on the right approach one.", {
    for (j,a) in ((0,-1),(1,0),(2,1)) {
      let y=6+18*j
      let p(x)=(73+23*x,y)
      mark(0,y - 2,[$a=#a$])
      seg(p(-1.98),p(1.98),c:muted,w:.55pt)
      for x in (if a==1 {(-1,0,1)} else {(0,)}) {
        point(..p(x),c:rust,r:1.16)
        mark(72+23*x,y+3,str(x))
      }
      for x in (-1.5,-.5,.5,1.5) {
        let s=if x*(a - x*x)>0 {1} else {-1}
        pointer(p(x - .29*s),p(x+.29*s),w:1.2pt)
      }
    }
  })
][Phase lines for $dot(x)=a x-x^3$. With positive $a$, the origin repels and two attracting states have appeared.]

More generally, the equilibria of $dot(x)=a x-x^3$ are 0 and, for $a>0$, the two points $plus.minus sqrt(a)$. As $a$ changes sign, the central equilibrium loses stability while a symmetric pair of attracting equilibria appears. The branches form a *pitchfork bifurcation*.

== Test the sign of a derivative

If $f'(p)<0$, then $f(x)/(x-p)<0$ near $p$ by the definition of the derivative. The arrows point in on both sides. If $f'(p)>0$, they point out. For a zero derivative, inspect the actual signs. At $a=0$ above, $-x^3$ still points inward.

A rate $lambda$ in $dot(x)=lambda x$ becomes a multiplier $e^(lambda h)$ after time $h$. Thus a negative rate corresponds to a multiplier between zero and one. Keeping this conversion in mind prevents using the discrete stability test on a continuous equation.

#practice[
+ For $dot(x)=-5x$, sample at intervals of 0.5. Compare the exact multiplier with the Euler multiplier.
+ Draw the phase line for $dot(x)=(x+2)(x-1)$. Classify each equilibrium. Find the limit from $x_0=0$.
+ For $dot(x)=4x-x^3$ determine the equilibria and basins. Check your classification by the signs of the derivatives.
+ Show that a continuously differentiable autonomous velocity on the real line cannot produce a nonconstant periodic solution.
+ Verify the solution $x(t)=x_0/(1-t x_0)$ of $dot(x)=x^2$. For which positive times does it exist when $x_0>0$? Why does this agree with the continuation theorem?
][
+ The exact multiplier is $e^(-2.5) approx 0.08208$, whereas Euler gives $1-2.5=-1.5$. The first contracts and the second reverses sign and expands.
+ Signs from left to right are positive, negative, positive. Arrows converge at $-2$ and diverge at 1. Starting at 0 gives decreasing motion bounded below by $-2$, so the limit is $-2$.
+ Equilibria are $-2,0,2$ with derivatives $4-3x^2$ equal to $-8,4,-8$. All negative starts tend to $-2$ and all positive starts tend to 2 by the arrows and no crossing. Zero stays fixed.
+ A periodic solution attains a maximum over a period. Its derivative there is zero, so the maximum is an equilibrium. The solution meeting that equilibrium must be constant by uniqueness.
+ Differentiation gives $x_0^2/(1-t x_0)^2=x(t)^2$, and $x(0)=x_0$. For $x_0>0$ the forward solution exists up to but excluding $t=1/x_0$. It grows beyond every bound, so it leaves every closed bounded interval before that time.
]

= Two readings, one update

Two neighboring sensors smooth their displays by sharing information. At each step each keeps three quarters of its own reading and takes one quarter of the other reading. From $(10,2)$, the next readings are $(8,4)$ and then $(7,5)$. What will remain after many steps? Which part of the original information is being lost?

== Find directions that keep their shape

In column form the rule is
$ vec(x_(n+1),y_(n+1))=
  mat(3/4,1/4;1/4,3/4) vec(x_n,y_n). $
A *matrix* is an array specifying a linear transformation. For a matrix $A$ with rows $(a,b)$ and $(c,d)$, multiplication sends $(x,y)$ to $(a x+b y,c x+d y)$. Use the same old pair for both new readings.

Equal readings stay unchanged. Opposite readings shrink to half their size. In vector notation this says
$ A vec(1,1)=vec(1,1), quad A vec(1,-1)=1/2 vec(1,-1). $
A nonzero vector $v$ satisfying $A v=lambda v$ is an *eigenvector* with *eigenvalue* $lambda$. For real $v$ and $lambda$, every multiple of $v$ maps to a point on its line through the origin.

#worked[Separate agreement from disagreement][
  Split the initial state into two pieces,
  $ vec(10,2)=6 vec(1,1)+4 vec(1,-1). $
  Matrix multiplication respects sums, so after $n$ steps the state is
  $ 6 vec(1,1)+4(1/2)^n vec(1,-1). $
  The common part is conserved. Each sensor converges to the original average, 6. A different average leads to a different resting point. The whole line of equal readings consists of fixed points.
]

#plate[
  #panel(73, alt: "Three sets of dots approach the diagonal at (3, 3), (6, 6) and (9, 9). The start at (10, 2) approaches (6, 6) from below and to the right.", {
    let p(x,y)=(15+7.5*x,64 - 5.1*y)
    seg(p(0,0),p(12.5,0))
    seg(p(0,0),p(0,12.2))
    seg(p(0,0),p(12,12),c:muted,dash:"dashed")
    for s in (6,12,18) {
      let m=s/2
      let w=if s==12 {5} else {2.65}
      for d in (-1,1) {
        let pts=range(5).map(i=>p(m+w*d/calc.pow(2,i),m - w*d/calc.pow(2,i)))
        if s==12 and d==1 {pts=range(5).map(i=>p(6+4/calc.pow(2,i),6 - 4/calc.pow(2,i)))}
        trace(pts,w:.8pt)
        pointer(pts.first(),pts.at(1),w:.9pt)
        for u in pts {point(..u,c:accent,r:.78)}
      }
      point(..p(m,m),c:rust,r:1.03)
    }
    for j in (0,3,6,9,12) {
      mark(13.5+7.5*j,66,str(j))
      if j>0 {mark(8,62.4 - 5.1*j,str(j))}
    }
    mark(111,61,[$x$])
    mark(2,2,[$y$])
    mark(67,0,[equal readings],c:muted)
    seg((89,4),(101,5.52),c:muted,w:0.6pt)
    mark(90,55,[$(10,2)$])
  })
][Each sloping path toward the diagonal has constant sum. The red points are three possible destinations. Arrows indicate the first update on each path.]

== Find the multipliers from the entries

The equations for an eigenvector are
$ (a-lambda)x+b y=0, quad c x+(d-lambda)y=0. $
To have a nonzero solution the two equations must fail to be independent. For example, eliminating $y$ leaves $((a-lambda)(d-lambda)-b c)x=0$. Eliminating $x$ gives the same factor on $y$. When that factor vanishes the two rows are proportional or one vanishes, so a nonzero solution exists.

Expanding gives the *characteristic equation*
$ lambda^2-tau lambda+Delta=0, quad tau=a+d, quad Delta=a d-b c. $
The quantities $tau$ and $Delta$ are the *trace* and *determinant*. For two distinct real roots, their eigenvectors are independent since a single nonzero vector cannot scale by two different factors. They give coordinates for every vector in the plane. In those coordinates the update multiplies each component by its own eigenvalue.

#worked[A saddle for a discrete map][
  For $A=mat(1.1,0.4;0.4,1.1)$ the diagonal directions $(1,1)$ and $(1,-1)$ scale by $1.5$ and $0.7$. Points on the second line approach the origin. Any nonzero amount of the first eventually dominates. The origin is a *saddle*, attracting along one direction and repelling along another.
]

== What if the roots are complex?

Let $i$ denote a square root of $-1$. A complex pair $a plus.minus i b$ with $b!=0$ describes rotation and scaling in suitable real coordinates. First consider
$ B=mat(a,-b;b,a), quad r=sqrt(a^2+b^2). $
Write $a=r cos theta$, $b=r sin theta$. Applying $B$ to $(cos u,sin u)$ gives $r(cos(u+theta),sin(u+theta))$ by the addition formulas. Each update rotates by $theta$ and multiplies length by $r$.

For a general real matrix with these eigenvalues, write a complex eigenvector for $a+i b$ as $u-i v$, where $u,v$ are real vectors. Comparing parts gives $A u=a u+b v$ and $A v=-b u+a v$. The vectors must be independent, since a real line cannot have a nonreal scaling factor. In the coordinates along $u,v$ the matrix is exactly $B$. Circles in those coordinates can look like ellipses in the original ones.

#plate[
  #panel(60, alt: "Both discrete paths turn counterclockwise. Multiplying each radius by 0.84 draws the dots inward. Multiplying by 1.05 sends them outward.", {
    for (j,q) in ((0,.84),(1,1.05)) {
      let O=31+62*j
      let p(x,y)=(O+23*x,26 - 23*y)
      seg(p(-1.15,0),p(1.15,0),c:rulecolor)
      seg(p(0,-1.01),p(0,1.01),c:rulecolor)
      let r=if j==0 {1} else {.4}
      let pts=range(20).map(i=>p(r*calc.pow(q,i)*calc.cos(i*48deg),r*calc.pow(q,i)*calc.sin(i*48deg)))
      trace(pts,w:.82pt)
      pointer(pts.first(),pts.at(1))
      for t in pts {point(..t,r:.64,c:accent)}
      point(..pts.first(),r:1.3)
      mark(O - 10,53,[$r=#q$])
    }
  })
][A turn of $48 degree$ per step combined with two different scale factors. The red point is the start. Only the marked positions belong to the orbit.]

== A repeated root needs another check

For a repeated eigenvalue $lambda$, put $N=A-lambda I$, where $I$ is the identity. Direct multiplication gives $A^2-tau A+Delta I=0$ for any two-by-two matrix. Here $tau=2lambda$, $Delta=lambda^2$, so $N^2=0$. Expanding powers leaves only
$ A^n=lambda^n I+n lambda^(n-1) N quad (n>=1), $
with the first power understood as $A$ itself. If $lambda=0$, two steps give the zero matrix. Otherwise the extra factor $n$ still permits decay when $abs(lambda)<1$. To check that claim, the ratio of consecutive magnitudes $n abs(lambda)^(n-1)$ is $(1+1/n) abs(lambda)$, eventually bounded by a constant below one. On the boundary $abs(lambda)=1$, the extra term causes growth for states with $N v!=0$.

#idea[The unit circle test][
  Every orbit of a real two-by-two linear update goes to zero exactly when both eigenvalues have magnitude less than one. Distinct real, complex and repeated roots explain all three ways the calculation can unfold.
]

== Test the coefficients directly

There is a shortcut when we only want to know whether every orbit tends to zero. Let $Q(z)=z^2-tau z+Delta$ have roots $lambda,mu$. They lie strictly inside the unit circle exactly when
$ Q(1)=1-tau+Delta>0, quad Q(-1)=1+tau+Delta>0, quad Delta<1. $

Nonreal roots come in conjugate pairs, so $Q(1)$ and $Q(-1)$ are squared distances from a root to the respective endpoints. Both are positive, and $Delta=abs(lambda)^2$ gives the decisive test.

For real roots inside $(-1,1)$ the three inequalities follow from $Q(z)=(z-lambda)(z-mu)$ and $Delta=lambda mu$. Conversely, positivity at 1 puts both roots below 1 or both above 1. Positivity at $-1$ puts both above $-1$ or both below $-1$. If both were beyond the same endpoint, their product would exceed one. That leaves only the desired interval.

#worked[Check a pair of coupled updates][
  For $A=mat(0.8,-0.2;0.4,0.4)$ the trace is 1.2 and the determinant is 0.4. Both endpoint values, 0.2 and 2.6, are positive. Since $0.4<1$, all states approach zero.
]

#practice[
+ The sensors start at $(-2,8)$. Find both readings after four updates and their limit.
+ Find the eigenvalues and two eigenvectors of $mat(2,1;0,1/2)$. Which starts converge to the origin?
+ Analyze $mat(0,-0.9;0.9,0)$. What does it do in one step and in four?
+ For $A=mat(1,2;0,1)$, calculate $A^n vec(x,y)$. Why does a repeated eigenvalue of 1 fail to guarantee bounded orbits?
+ Each sensor now takes a fraction $g$ of its neighbor’s reading and retains $1-g$ of its own. Find all real $g$ for which the sensors reach agreement in the limit from every initial pair.
][
+ The mean is 3 and half the signed difference is $-5$. At step four the readings are $3-5/16=2.6875$ and $3+5/16=3.3125$, tending to 3.
+ The characteristic equation is $(lambda-2)(lambda-1/2)=0$. For 2 take $(1,0)$ and for $1/2$ take $(2,-3)$. Only multiples of the second vector converge to zero, since any component along the first grows by 2 each step.
+ This is a quarter turn counterclockwise followed by scaling by 0.9. Four steps restore the direction and multiply length by $0.9^4=0.6561$.
+ The second component stays $y$, and the first gains $2y$ each step. Hence the result is $(x+2n y,y)$. If $y!=0$, linear growth occurs despite the repeated unit eigenvalue.
+ Equal readings have multiplier 1. Opposite readings have multiplier $1-2g$. Agreement means that the latter component decays, requiring $abs(1-2g)<1$, or $0<g<1$. At $g=1$ the readings merely exchange places.
]

= Read a portrait of motion

A point moves across a plane with velocity depending on its position. A *phase portrait* shows the paths traced by many initial states. Its horizontal and vertical axes are state variables. The direction along a path gives the order of events. The spacing of timed marks, if provided, gives the speed.

Consider the continuous system $dot(z)=A z$, with $z=(x,y)$ and $A$ a real two-by-two matrix. The matrix now specifies an instantaneous velocity. How will the eigenvalues describe the motion?

== Each real direction has its own clock

If $A v=lambda v$ then $z(t)=e^(lambda t)v$ has derivative $lambda e^(lambda t)v=A z(t)$. For independent eigenvectors $v,w$ with real eigenvalues $lambda,mu$, start from $z(0)=c v+d w$. The solution is
$ z(t)=c e^(lambda t) v+d e^(mu t) w. $
Differentiation verifies the equation, and uniqueness gives the motion for all time. In these coordinates the two components evolve independently.

#plate[
  #panel(57, alt: "Paths curve into a stable node, move toward a saddle along the vertical axis and away along the horizontal, or wind counterclockwise toward a stable spiral point.", {
    for (j,kind) in ((0,[stable node]),(1,[saddle]),(2,[stable spiral])) {
      let p(x,y)=(20.5+41.5*j+17*x,23 - 17*y)
      seg(p(-1.1,0),p(1.1,0),c:rulecolor)
      seg(p(0,-1.1),p(0,1.1),c:rulecolor)
      if j==0 {
        for u in (-1,1) {
          for v in (-1,1) {
            let pts=range(41).map(i=>{let r=1 - i/40
              p(u*r,v*r*r)})
            trace(pts,w:.75pt)
            pointer(pts.at(6),pts.at(9),size:1.45)
          }
        }
      }
      if j==1 {
        for u in (-1,1) {
          for v in (-1,1) {
            let pts=range(51).map(i=>{let s=calc.exp(i*calc.ln(6)/50)
              p(u*s/6,v/s)})
            trace(pts,w:.85pt)
            pointer(pts.at(22),pts.at(25),size:1.5)
          }
        }
        for d in (-1,1) {
          pointer(p(0,d*.92),p(0,d*.4),c:rust,size:1.45)
          pointer(p(d*.4,0),p(d*.92,0),c:rust,size:1.45)
        }
      }
      if j==2 {
        let pts=range(361).map(i=>{
          let t=i/20
          p(calc.exp(-.16*t)*calc.cos(t),calc.exp(-.16*t)*calc.sin(t))
        })
        trace(pts,w:.9pt)
        pointer(pts.at(19),pts.at(22),size:1.6)
        pointer(pts.at(94),pts.at(97),size:1.4)
      }
      point(..p(0,0),c:ink,r:.79)
      mark(11+41*j,47,kind)
    }
  })
][The node has $dot(x)=-x$, $dot(y)=-2y$. The saddle has $dot(x)=x$, $dot(y)=-y$. The spiral turns at one radian per time unit while its radius decays.]

Two distinct negative eigenvalues give a stable *node*. Except on the faster line, the direction eventually approaches the slower line since its component decays less rapidly. With opposite signs we get a saddle. Only the line for the negative eigenvalue approaches the origin.

#worked[An invariant along a saddle path][
  For $dot(x)=x$ and $dot(y)=-y$ we have $x=x_0 e^t$, $y=y_0 e^(-t)$. Their product is constant. Hence states with $x_0 y_0!=0$ lie on hyperbolas. The axes need separate treatment. Along the horizontal axis the motion goes outward. Along the vertical one it goes inward.
]

== Rotation in continuous time

For a complex pair $a plus.minus i b$ we can use the real coordinates from the preceding lesson to write
$ dot(x)=a x-b y, quad dot(y)=b x+a y. $
Starting from $(r_0 cos theta_0,r_0 sin theta_0)$, the formula
$ x(t)=r_0 e^(a t)cos(theta_0+b t), quad
  y(t)=r_0 e^(a t)sin(theta_0+b t) $
works by the product rule. The real part $a$ controls growth. The imaginary part gives the angular speed with its sign. If $a=0$ and $b!=0$, every nonzero orbit is closed in these coordinates. This is a *center*.

With a repeated root and $N=A-lambda I$, the solution is
$ z(t)=e^(lambda t)(I+t N)z(0). $
Use $N^2=0$ to check it by differentiation. Even a term $t e^(lambda t)$ decays for $lambda<0$. An initial increase in size is still possible.

#worked[Large motion before decay][
  Take $dot(x)=-x+10y$, $dot(y)=-y$ starting at $(0,1)$. The repeated eigenvalue is $-1$. The solution is $x=10t e^(-t)$ and $y=e^(-t)$. At time 1, $x=10/e approx 3.68$. A signal initially of length one has grown severalfold, though both coordinates eventually vanish.
]

== A single diagram of linear systems

Compute the trace $tau$ and determinant $Delta$. The characteristic equation gives
$ lambda_1,lambda_2=(tau plus.minus sqrt(tau^2-4Delta))/2. $
A negative determinant gives two real roots of opposite signs. A positive determinant with real roots gives two of the same sign, determined by the trace. Complex roots have real part $tau/2$. Thus every solution decays precisely for $Delta>0$ and $tau<0$.

#plate[
  #panel(75, alt: "Negative determinant gives a saddle. Above the horizontal axis, nodes lie below the parabola and spirals above it. With positive determinant, negative trace gives decay, zero trace a center and positive trace growth.", {
    let p(t,d)=(62+11*t,51 - 9*d)
    seg(p(-5,0),p(5,0))
    seg(p(0,-2.15),p(0,5.1))
    trace(range(-88,89).map(i=>p(i/20,i*i/1600)),w:1.05pt)
    mark(119,49,[$tau$])
    mark(64,1,[$Delta$])
    mark(26,8,[stable spiral])
    mark(73,8,[unstable spiral])
    mark(1,41,[stable node])
    mark(96,41,[unstable node])
    mark(30,61,[saddles])
    mark(66,25,[centers])
    seg(p(0,.12),p(0,4.9),c:rust,w:1.15pt)
    seg((62,26),(65,26),c:rust)
  })
][The parabola $Delta=tau^2/4$ separates complex from real roots. On the positive vertical axis the real parts vanish. The horizontal axis indicates a zero eigenvalue.]

The curve itself gives repeated roots. Along the horizontal axis, a zero eigenvalue leaves an entire line of equilibria for a nonzero singular matrix. At the origin of this diagram, the zero matrix fixes every state, while a nonzero matrix with both eigenvalues zero fixes a line. Other starts drift parallel to this line because $A^2=0$ makes $A z(0)$ a fixed vector.

#practice[
+ Classify the origin for $A=mat(-2,1;0,-3)$ and find its slow direction.
+ For $dot(x)=-2y$ and $dot(y)=2x$, find the period. What map results from observing every $pi/2$ time units?
+ For $A=mat(0,1;-6,-5)$ use the trace and determinant to classify the origin. Find the eigenvalues.
+ Show by differentiating that the repeated-root solution in the lesson is correct. When $A=mat(0,1;0,0)$, which solutions stay bounded?
+ A differential equation has eigenvalues $-0.2 plus.minus 3i$. Compare exact sampling at interval $h$ with Euler steps of size $h$. For which positive $h$ does Euler give decay?
][
+ The eigenvalues $-2,-3$ give a stable node. For $-2$ the equation requires $y=0$, so the horizontal line is the slow direction.
+ The angle increases at 2 radians per time unit. The period is $2pi/2=pi$. A sample every $pi/2$ gives a half turn, or $z arrow.r -z$.
+ Here $tau=-5$ and $Delta=6$. The polynomial $lambda^2+5lambda+6$ factors into $(lambda+2)(lambda+3)$. The two negative roots give a stable node.
+ Differentiating produces $e^(lambda t)(lambda I+lambda t N+N)z(0)$. Multiplying by $A=lambda I+N$ gives the same result since $N^2=0$. For the displayed matrix $x=x_0+t y_0$ and $y=y_0$. Exactly the starts with $y_0=0$ stay bounded.
+ In rotating coordinates the exact multiplier magnitude is $e^(-0.2h)<1$. Euler gives the matrix $I+h A$ with eigenvalues $1-0.2h plus.minus 3h i$. Its squared magnitude is $1-0.4h+9.04h^2$. Requiring this below one gives $0<h<0.4/9.04 approx 0.04425$.
]

= Find the motion near a crossroads

The two readings $x$ and $y$ on a display adjust continuously. The first tries to match $y$ and the second tries to match $2x-x^3$. With both adjustment rates set to one,
$ dot(x)=y-x, quad dot(y)=2x-x^3-y. $
Will the two numbers settle together? We can predict the local motion near each of three resting states.

== Where a coordinate pauses

For $dot(x)=f(x,y)$, $dot(y)=g(x,y)$, the curves $f=0$ and $g=0$ are *nullclines*. Velocity is vertical on the first, horizontal on the second and zero at their intersections, the equilibria.

#plate[
  #panel(83, alt: "An S-shaped cubic intersects the diagonal at (minus 1, minus 1), the origin and (1, 1). Short arrows indicate the directions in the surrounding regions.", {
    let p(x,y)=(61+25*x,40 - 16*y)
    seg(p(-2,0),p(2.03,0),c:muted,w:.48pt)
    seg(p(0,-2.27),p(0,2.36),c:muted,w:.48pt)
    for i in range(-4,5) {
      for j in range(-4,5) {
        let x=i*.45
        let y=j*.48
        let dx=25*(y - x)
        let dy=-16*(2*x - x*x*x - y)
        let l=calc.sqrt(dx*dx+dy*dy)
        if l>.0001 {
          let (u,v)=p(x,y)
          pointer((u - 2.6*dx/l,v - 2.6*dy/l),(u+2.6*dx/l,v+2.6*dy/l),w:.58pt,size:1.35,c:muted)
        }
      }
    }
    trace(range(-178,179).map(i=>{let x=i/100
      p(x,2*x - x*x*x)}),w:1.45pt)
    seg(p(-1.96,-1.96),p(1.96,1.96),c:rust,w:1.3pt,dash:"dashed")
    for x in (-1,0,1) {
      point(..p(x,x),c:ink,r:1.24)
      mark(59+25*x,77,str(x))
    }
    mark(116,38,[$x$])
    mark(59,0,[$y$])
  })
][The dashed line $y=x$ stops horizontal motion. The solid cubic $y=2x-x^3$ stops vertical motion. Arrows show direction only. Numbers along the bottom align with the three intersections.]

Above $y=x$, $x$ increases. Below the cubic, $y$ increases. At $(1,0)$ the velocity is $(-1,1)$, up and left.

A nullcline can be crossed. At $(1/2,1/2)$ we have $dot(x)=0$ but $dot(y)=3/8$. The state rises through the line and $x$ starts increasing.

== Zoom in on an equilibrium

Let $(p,q)$ be an equilibrium. Use small deviations $u=x-p$, $v=y-q$. Keeping the linear parts of $f$ and $g$ gives
$ vec(dot(u),dot(v)) approx
  mat(f_x,f_y;g_x,g_y) vec(u,v). $
The matrix of partial derivatives is the *Jacobian*, evaluated at $(p,q)$. A partial derivative such as $f_x$ differentiates with respect to $x$ while $y$ stays fixed.

#worked[Measure what we leave out][
  Here $p=q$ and $p=2p-p^3$, so $p=-1,0,1$. Substitution gives the exact deviation equations
  $ dot(u)=v-u, quad dot(v)=(2-3p^2)u-v-3p u^2-u^3. $
  At $p=1$, ignoring the last two terms produces an error in the vertical velocity of at most $3(0.01)^2+(0.01)^3=0.000301$ when $abs(u)<=0.01$. At $abs(u)=1$ the same estimate is 4. The linear model is local.
]

At the origin the Jacobian is $mat(-1,1;2,-1)$, with determinant $-1$. Its eigenvalues $-1 plus.minus sqrt(2)$ reveal a saddle. At both outer equilibria the matrix is $mat(-1,1;-1,-1)$, with eigenvalues $-1 plus.minus i$. The nearby motion spirals inward.

#idea[Linearization theorem for a flow][
  For a continuously differentiable planar system, if every eigenvalue at an equilibrium has negative real part, it is asymptotically stable. If an eigenvalue has positive real part, it is unstable. Two real eigenvalues of opposite signs give a local saddle. We use this theorem here. When the real parts include zero and none is positive, further analysis is needed.
]

== A direct check at the outer equilibria

The squared distance $D=u^2+v^2$ avoids a square root. At $p=plus.minus 1$, differentiating along the actual path gives
$ dot(D)=-2D-6p u^2 v-2u^3 v. $
When $abs(u),abs(v)<=0.1$ the last two terms together have magnitude at most $0.62u^2<=0.62 D$. Hence $dot(D)<=-1.38D$. Start inside the radius-0.1 disk. The distance decreases, so the trajectory stays in the disk and the bound continues to apply. Differentiating $e^(1.38t)D(t)$ now shows
$ D(t)<=D(0)e^(-1.38t). $
To check the turning, use the angular rate derived in Lesson 14. Away from the center it is $(u dot(v)-v dot(u))/D=-1-(3p u^3+u^4)/D$. The correction has magnitude at most $0.31$ in the disk. The motion spirals clockwise.

== One linear picture, three different fates

Near zero compare
$ dot(x)=-y+a x(x^2+y^2), quad dot(y)=x+a y(x^2+y^2). $
The Jacobian at zero is $mat(0,-1;1,0)$ for every $a$, with eigenvalues $plus.minus i$. For $D=x^2+y^2$ the exact derivative is $dot(D)=2a D^2$. The angular rate $(x dot(y)-y dot(x))/D$ is 1 away from zero. Thus the sign of $a$ separates inward spirals, circles and outward spirals.

#plate[
  #panel(54, alt: "Three counterclockwise motions start on the positive horizontal axis. At parameters minus one, zero and one they spiral inward, follow a circle and spiral outward respectively.", {
    for (j,a) in ((0,-1),(1,0),(2,1)) {
      let p(x,y)=(20.5+41.5*j+20*x,22 - 20*y)
      seg(p(-1,0),p(1,0),c:rulecolor)
      seg(p(0,-1),p(0,1),c:rulecolor)
      let pts=range(321).map(i=>{
        let t=i/25
        let r=if a==0 {.75} else {1/calc.sqrt(1+2*(if a < 0 {t} else {12.8 - t}))}
        p(r*calc.cos(t),r*calc.sin(t))
      })
      trace(pts,w:.95pt)
      pointer(pts.at(39),pts.at(43),size:1.4)
      point(..pts.first(),r:.88)
      mark(12+41.5*j,47,[$a=#a$])
    }
  })
][In the outer panels the radius changes even though the linearized motion is circular. Red dots mark starting positions. All three angular speeds are one.]

#practice[
+ For the display system find the velocity at $(0,-1)$ and $(1,2)$. Give its direction in each case.
+ At which points on the line $y=x$ does the display cross upward? Factor the vertical component there.
+ For $dot(x)=y-x$ and $dot(y)=a x-y$, classify zero when $a=2$, $a=-1$ and $a=1$. What additional equilibria occur at $a=1$?
+ For the outer display equilibria show that the larger disk of radius $0.2$ also guarantees convergence using the same squared-distance method.
+ For the last family with $a=1$, derive the time at which the squared radius first doubles from $D_0>0$. Explain why the equilibrium is unstable.
][
+ At $(0,-1)$ the vector is $(-1,1)$, up and left. At $(1,2)$ it is $(1,-1)$, down and right.
+ Along $y=x$ we have $dot(y)=x-x^3=x(1-x)(1+x)$. The sign is positive for $x< -1$ and $0<x<1$. Since $dot(x)=0$ there, the difference $y-x$ increases through zero at each of those points.
+ The trace is $-2$ and determinant $1-a$. At 2 the determinant is negative, giving a saddle. At $-1$ the roots are $-1 plus.minus i$, giving a stable spiral. At 1 the roots are 0 and $-2$. Every point with $x=y$ is stationary, while $x-y$ decays at rate 2. The origin is stable without attraction from all nearby states.
+ With both magnitudes at most 0.2, the nonlinear terms are bounded by $(6 dot 0.2+2 dot 0.2^2)u^2=1.28u^2$. Hence $dot(D)<=-0.72D$. The disk stays invariant and $D(t)<=D(0)e^(-0.72t)$.
+ Since $dot(D)=2D^2$, the derivative of $1/D$ is $-2$. Thus $1/D=1/D_0-2t$. Setting $D=2D_0$ gives $t=1/(4D_0)$. No matter how small the positive start, the solution reaches any prescribed larger radius before $1/(2D_0)$, violating stability.
]

= A quantity that can only fall

The coupled display has two attracting equilibria. The local calculation guarantees convergence in two small disks. But what happens if the readings start farther away? Introduce $v=y-x$, the velocity of the first reading. Since $y=x+v$, the equations become
$ dot(x)=v, quad dot(v)=x-x^3-2v. $
These equations also describe a unit mass in a landscape with two low points. The term $-2v$ is a drag force. This interpretation suggests a quantity we can follow without solving for either coordinate.

== Build a landscape from a force

For $dot(v)=-U'(x)-b v$ with $b>=0$, define the energy
$ E(x,v)=1/2 v^2+U(x). $
The chain rule gives the cancellation
$ dot(E)=v(-U'(x)-b v)+U'(x)v=-b v^2. $
To get the desired force $x-x^3$, choose $U(x)=(x^2-1)^2/4$. Its minimum value is zero at $x=plus.minus 1$. At zero the intervening peak has height $1/4$.

#plate[
  #panel(64, alt: "Potential reaches zero at positions minus one and one and rises to one quarter between them. A horizontal line at one eighth cuts the curve four times.", {
    let p(x,y)=(61+31*x,54 - 100*y)
    seg(p(-1.8,0),p(1.8,0))
    seg(p(0,0),p(0,.5),c:muted,w:.5pt)
    trace(range(-154,155).map(i=>{
      let x=i/100
      p(x,(x*x - 1)*(x*x - 1)/4)
    }))
    for x in (-1,0,1) {
      point(..p(x,if x==0 {.25} else {0}),c:ink)
      mark(60+31*x,57,str(x))
    }
    seg(p(-1.5,.125),p(1.5,.125),c:rust,dash:"dashed")
    seg(p(-1.5,.25),p(1.5,.25),c:muted,dash:"dotted")
    mark(2,25,[$1\/4$])
    mark(2,38,[$1\/8$],c:rust)
    mark(66,11,[barrier])
    mark(119,51,[$x$])
    mark(35,6,[$U(x)$],c:accent)
  })
][The potential energy has two wells. A total energy of $1/8$ can only reach places where the curve is at or below the dashed line. The middle barrier is out of reach.]

#worked[Certify a destination from the start][
  Let $x_0=1$ and $y_0=1.5$ in the original display. Then $v_0=0.5$ and $E_0=1/8$. Since $E$ never increases and the kinetic part is nonnegative, $U(x)<=1/8$ at every future time. In particular $x$ stays positive. In fact,
  $ sqrt(1-1/sqrt(2))<=x<=sqrt(1+1/sqrt(2)). $
  These bounds follow by solving $(x^2-1)^2<=1/2$ on the positive side. The only equilibrium here has $(x,v)=(1,0)$. We still need to prove the motion settles.
]

== From a decrease to a limit

A *Lyapunov function* near an equilibrium is a scalar function that vanishes there, is positive at nearby distinct states and does not increase along their trajectories. Its low level sets can trap the motion. For a continuously differentiable function and flow, a strictly negative time derivative at nearby distinct states yields attraction. Our energy has $dot(E)=0$ everywhere on the line $v=0$, even at points that immediately begin to move.

The following argument handles the whole plane for $b>0$. The region $E<=E_0$ is closed and bounded. Indeed $abs(v)<=sqrt(2E_0)$ and $x^2<=1+2sqrt(E_0)$. The smooth solution stays in this region, so it continues for all future time. The decreasing energy tends to a limit $l>=0$.

#worked[Which states can recur arbitrarily late?][
  Select times tending to infinity at which $(x,v)$ approaches some point $P$. Such a sequence exists because the path is bounded. Continuity gives $E(P)=l$.

  Follow the trajectory from $P$ for any fixed duration $s>0$. Smooth differential equations depend continuously on their initial states over finite times. Therefore the points reached $s$ later along the selected sequence approach the state reached from $P$. Their energies still tend to $l$.

  Thus the entire forward trajectory from $P$ has energy exactly $l$. It must have $v=0$ throughout since $dot(E)=-b v^2$. To stay on that line we need $dot(v)=x-x^3=0$. Every possible late accumulation point is an equilibrium.
]

The three equilibria are isolated. If the trajectory accumulated at two of them, it would repeatedly cross outside small disjoint disks around all three. Boundedness would then produce an accumulation point outside those disks, a contradiction. Hence there is just one accumulation point and the path tends to it. For the example above, the destination in the original readings is $(1,1)$.

#worked[Check continuous dependence for this system][
  Take two solutions with energy at most $E_0$. Both positions satisfy $abs(x_i)<=M=sqrt(1+2sqrt(E_0))$. Write $u=x_1-x_2$ and $w=v_1-v_2$. Subtracting the equations gives
  $ dot(u)=w, quad dot(w)=(1-x_1^2-x_1 x_2-x_2^2)u-b w. $
  For $D=u^2+w^2$, use $2abs(u w)<=D$ and $b>0$ to get
  $ dot(D)=2(2-x_1^2-x_1 x_2-x_2^2)u w-2b w^2<=(2+3M^2)D. $
  As in the preceding lesson, $D(s)<=D(0)e^((2+3M^2)s)$. At fixed $s$, the right side tends to zero with the initial separation. This proves the claim at $P$.
]

== Remove the drag

With $b=0$ the energy is constant. The possible velocities at position $x$ are
$ v=plus.minus sqrt(2(E-U(x))). $
Below the barrier and above zero energy, there are two separate closed curves. Each is a periodic path around one well. The speed along a closed curve in the phase plane stays positive because it contains no equilibrium. Above the barrier there is one closed curve around both wells.

#plate[
  #panel(70, alt: "Two small clockwise loops surround the two wells separately. A dashed figure eight meets at the origin. A larger outer loop surrounds both wells together.", {
    let p(x,v)=(61+33*x,33 - 28*v)
    seg(p(-1.76,0),p(1.76,0),c:muted,w:.55pt)
    seg(p(0,-1.06),p(0,1.06),c:muted,w:.55pt)
    for (E,c) in ((.1,accent),(.25,rust),(.46,ink)) {
      let lo=calc.sqrt(calc.max(0,1 - 2*calc.sqrt(E)))
      let hi=calc.sqrt(1+2*calc.sqrt(E))
      for u in (-1,1) {
        for d in (-1,1) {
          let pts=range(181).map(i=>{
            let x=lo+(hi - lo)*(1 - calc.cos(i*1deg))/2
            p(u*x,d*calc.sqrt(calc.max(0,2*E - (x*x - 1)*(x*x - 1)/2)))
          })
          trace(pts,c:c,w:1.1pt,dash:if E==.25 {"dashed"} else {"solid"})
          if E==.1 {
            pointer(pts.at(90),pts.at(90+u*d*7),c:c,size:1.5)
          }
        }
      }
    }
    for x in (-1,0,1) {point(..p(x,0),c:ink,r:.98)}
    mark(119,34,[$x$])
    mark(57,1,[$v$])
    mark(24,64,[$-1$])
    mark(60,64,[0])
    mark(93,64,[1])
  })
][Energy levels 0.10, 0.25 and 0.46 in the undamped phase plane. The dashed level separates one-well from two-well motion. In the upper half $v>0$, so the motion is to the right.]

#pagebreak(weak: true)
At exactly the barrier energy the dashed loops meet at the saddle. A moving trajectory cannot pass through that point by uniqueness. It takes infinite time to approach it. The loops form a *separatrix*, a boundary between kinds of motion. Restoring drag changes the paths. The old energy curves then give bounds on where the moving state can go.

#worked[Time along the right loop][
  At $E=1/4$ the equation for speed simplifies to $v^2=x^2(1-x^2/2)$. The rightmost turning point is $x=sqrt(2)$. Put it at time zero and try
  $ x(t)=(2sqrt(2))/(e^t+e^(-t)). $
  With $w=(e^t-e^(-t))/(e^t+e^(-t))$, differentiation gives $v=-x w$. Squaring the formula for $w$ yields $w^2=1-x^2/2$, so this motion stays exactly on the loop. A second differentiation using $dot(w)=1-w^2$ gives
  $ dot(v)=x w^2-x(1-w^2)=x-x^3. $
  Thus the motion satisfies the undamped equations even at the turning point. As $t$ tends to either positive or negative infinity, both $x$ and $v$ tend to zero. A nonconstant trajectory approaching the same equilibrium both as $t arrow.r -infinity$ and as $t arrow.r infinity$ is a *homoclinic orbit*.
]

#practice[
+ From $(x_0,y_0)=(-1,-0.4)$ in the display, compute $v_0,E_0$ and determine the final readings.
+ For $x_0=1$, what range of $v_0$ guarantees $E_0<1/4$? If the energy starts higher, does it force a crossing when drag is present?
+ Prove that positive drag rules out every nonconstant periodic solution. Explain why isolated instants of zero speed do not invalidate the proof.
+ Without drag, find the two extreme positive positions for energy $9/64$. What is the maximum magnitude of velocity along the right-hand orbit?
+ For the simpler force law $dot(v)=-4x-v$ with $dot(x)=v$, construct an energy and use the accumulation-point argument to identify the limit for every start.
][
+ The velocity is $-0.4-(-1)=0.6$ and energy is $0.6^2/2=0.18$. This is below the barrier, so $x$ stays negative and approaches $-1$ while $v$ tends to zero. The readings both tend to $-1$.
+ We need $v_0^2/2<1/4$, giving $abs(v_0)<1/sqrt(2)$. Higher energy allows a crossing in the energy bound, but drag can remove energy before the state reaches zero. For example, at the barrier energy a nonzero starting speed at 1 gives an immediate energy drop. By continuous dependence, nearby slightly higher energies also fall below the barrier while still on the right.
+ A periodic solution would restore its initial energy each period. A continuous nonincreasing quantity with equal endpoint values is constant throughout the interval. Thus $v=0$ at all times and the state is stationary.
+ At a turn $v=0$, so $(x^2-1)^2=9/16$, giving $x^2=1 plus.minus 3/4$. The extreme positions are $1/2$ and $sqrt(7)/2$. The maximum speed occurs at $x=1$, where $U=0$, and is $sqrt(18/64)=3sqrt(2)/8$.
+ Choose $E=v^2/2+2x^2$ so $dot(E)=-v^2$. Each energy sublevel is bounded. Any accumulation point must lead to a trajectory staying on $v=0$. Then $dot(v)=-4x$ forces $x=0$. The origin is the only possible limit.
]

= Take a reading once per lap

A rotating indicator brightens with distance from the center. From a small initial radius the glow strengthens. From too large a radius it fades. Eventually both starts give nearly the same brightness, though the indicator never comes to rest. To study this kind of stability we need to separate distance from the center and position around the circle.

== Two coordinates for a turning motion

Write $x=r cos theta$, $y=r sin theta$, with $r>0$. Differentiating $x^2+y^2=r^2$ and using the product rule in the two coordinates gives
$ dot(r)=(x dot(x)+y dot(y))/r, quad
  dot(theta)=(x dot(y)-y dot(x))/r^2. $
In the second numerator, the terms involving $dot(r)$ cancel, leaving $r^2 dot(theta)$. The angle is measured continuously in radians along each trajectory.

Consider the family
$ dot(x)=-omega y+gamma x(a-r^2), quad
  dot(y)=omega x+gamma y(a-r^2), $
where $omega>0$, $gamma>0$ and $a$ is a real parameter. Inserting these expressions gives two simple equations,
$ dot(r)=gamma r(a-r^2), quad dot(theta)=omega. $
The origin is an equilibrium in Cartesian coordinates. The angle is undefined there.

#worked[A stable radius][
  For $a>0$ the radial velocity points outward below $sqrt(a)$ and inward above it. Any positive radius tends to $sqrt(a)$. At that radius the angular speed is $omega$, so the point follows a periodic orbit of period $T=(2pi)/omega$.

  This is an attracting *limit cycle*, an isolated closed orbit attracting nearby starts. For $a<=0$ all positive radii decrease to zero. The transition as $a$ increases through zero is a supercritical Hopf bifurcation in this family.
]

#plate[
  #panel(78, alt: "Two counterclockwise spirals approach the same circle. One starts to its right and curls inward. The other starts near zero and expands.", {
    let p(x,y)=(58+24*x,38 - 24*y)
    seg(p(-1.5,0),p(1.87,0),c:rulecolor)
    seg(p(0,-1.44),p(0,1.44),c:rulecolor)
    trace(range(181).map(i=>p(calc.cos(i*2deg),calc.sin(i*2deg))),c:ink,w:1.05pt,dash:"dashed")
    for (r,c) in ((.24,accent),(1.55,rust)) {
      let pts=range(801).map(i=>{
        let t=i/32
        let s=1/calc.sqrt(1+(1/(r*r) - 1)*calc.exp(-.22*t))
        p(s*calc.cos(t),s*calc.sin(t))
      })
      trace(pts,c:c,w:.85pt)
      pointer(pts.at(48),pts.at(57),c:c)
      point(..pts.first(),c:c,r:1.03)
    }
    seg(p(.1,0),p(1.74,0),w:.7pt,c:muted)
    point(..p(0,0),c:ink)
    mark(102,37,[section])
    mark(2,6,[start outside],c:rust)
    mark(2,65,[start inside],c:accent)
  })
][Two paths for $a=1$, $omega=1$ and $gamma=0.11$. Each crosses the positive horizontal ray once per revolution. The dashed unit circle is the limit cycle.]

== A return map removes the angle

Choose the ray $x>0,y=0$ as a *section*. Trajectories cross it in the same direction. Take one point on the ray and follow its path until the next crossing. The rule mapping a crossing to its next crossing is a *Poincaré return map*. A fixed point of that map gives a closed orbit of the flow.

Here all return times equal $T$. The equation for $r$ is nonlinear, but set $q=1/r^2$. The chain rule gives
$ dot(q)=-2r^(-3) dot(r)=2gamma(1-a q). $
For $a>0$, subtract $1/a$ and solve the resulting decay equation. From one crossing to the next,
$ P(q)=1/a+(q-1/a)e^(-2gamma a T). $
The return multiplier $e^(-2gamma a T)$ is strictly between zero and one. The fixed point $q=1/a$ represents the whole limit cycle.

#worked[Count turns before settling][
  Take $a=1$, $omega=2pi$ and $gamma=(ln 2)/2$. The period is 1 and the multiplier is $1/2$. Starting at radius $1/2$ gives $q_0=4$, so $q_n=1+3 dot 2^(-n)$.

  To reach radius at least 0.95 we need $q_n<=1/0.95^2 approx 1.1080$. At four turns $q_4=1.1875$. At five $q_5=1.09375$, giving $r_5 approx 0.956$. The first qualifying crossing is the fifth return.
]

#plate[
  #panel(55, alt: "The plotted radius rises from 0.5 at crossing zero. At crossing 4 it is below 0.95. Crossing 5 is the first above the dashed threshold.", {
    let p(n,r)=(11+14*n,45 - 35*r)
    seg(p(0,0),p(7.45,0))
    seg(p(0,0),p(0,1.18))
    seg(p(0,1),p(7.3,1),c:muted,dash:"dotted")
    seg(p(0,.95),p(7.3,.95),c:rust,dash:"dashed")
    let pts=range(8).map(i=>p(i,1/calc.sqrt(1+3*calc.pow(.5,i))))
    trace(pts,w:.94pt)
    for (i,pt) in pts.enumerate() {
      point(..pt,c:if i==5 {rust} else {accent},r:.9)
      mark(10+14*i,48,str(i))
    }
    mark(4,8,[1])
    mark(1,26,[0.5])
    mark(32,34,[radius at each crossing])
    mark(117,42,[$n$])
  })
][The dashed threshold is 0.95. The radius converges to one. The transformed coordinate $q$ makes the remaining error exactly geometric.]

== Which distance should shrink?

Two points already on the same cycle with a quarter-turn separation stay that far apart in angle. They will never meet. *Orbital stability* means that starts close to the curve as a set stay close. Here the distance $abs(r-sqrt(a))$ even decreases to zero. The return map deliberately removes the phase along the cycle.

For a general return map the travel time may vary with the starting point. We must check that nearby trajectories actually cross the section again with velocity pointing across it. A grazing contact may fail to define a return map. Timing every second and timing every return are different experiments.

#practice[
+ For $a=9$, $gamma=1/4$, $omega=pi$, give the radius, period and return multiplier of the attracting cycle.
+ At $a=0$ solve the equation for $q$ and use it to give $r(t)$ from $r_0>0$. Is the decay exponential?
+ In the numerical example start at radius 2. How many returns are needed until the radius is at most 1.05?
+ For $a>0$ let $R$ be the return map in radius. Explain why $R'(sqrt(a))$ is the same multiplier as $P'(1/a)$ despite the nonlinear coordinate transformation.
+ A section consists of the entire horizontal line except the origin. If both crossing directions are counted, what is the least period of the resulting map on the circular orbit? How can you restore a fixed point?
][
+ Radius $sqrt(9)=3$ and period $2pi/pi=2$ give multiplier $e^(-2(1/4)(9)(2))=e^(-9)$.
+ We have $dot(q)=2gamma$, so $q(t)=1/r_0^2+2gamma t$ and $r(t)=r_0/sqrt(1+2gamma r_0^2 t)$. For large time this decreases like $1/sqrt(t)$, much more slowly than exponential decay.
+ Here $q_0=1/4$, so $q_n=1-(3/4)2^(-n)$. The threshold requires $q_n>=1/1.05^2 approx 0.90703$. At step three $q_3=0.90625$ falls just short. At step four $q_4=0.953125$ suffices.
+ Put $H(r)=r^(-2)$. Then $H(R(r))=P(H(r))$. At $r=sqrt(a)$ the chain rule puts the same nonzero factor $H'(sqrt(a))$ on each side. Cancel it to obtain the equality.
+ Opposite points on the orbit are visited alternately, so the period is two. Restrict to the positive ray or count only crossings with positive vertical velocity to obtain a fixed point.
]

= When a disturbance keeps returning

A light display fades between electrical pulses. Each pulse raises the brightness abruptly. How bright will the display get? To compare successive cycles, choose the same moment in each.

== From a continuous path to a recurrence

Let $x$ denote brightness above the dark baseline. Between pulses suppose $dot(x)=-k x$ with $k>0$. Equal pulses arrive every $T$ seconds, each adding $b>0$. Write $x_n$ for the brightness immediately after pulse $n$. Over one interval it falls to $a x_n$, where $a=e^(-k T)$. Then
$ x_(n+1)=a x_n+b. $
This is a model with both continuous motion and discrete jumps. Its one-period map is a contraction because $0<a<1$.

#plate[
  #panel(63, alt: "Brightness begins at 2, falls to 1, then jumps to 3. Subsequent peaks rise toward 4 and troughs toward 2.", {
    let p(t,x)=(9+17*t,52 - 11*x)
    seg(p(0,0),p(6.46,0))
    seg(p(0,0),p(0,4.35))
    seg(p(0,4),p(6.4,4),c:muted,dash:"dotted")
    seg(p(0,2),p(6.4,2),c:muted,dash:"dotted")
    let x=2
    for n in range(6) {
      trace(range(35).map(j=>p(n+j/34,x*calc.pow(.5,j/34))))
      pointer(p(n+1,x/2),p(n+1,x/2+2),c:rust,w:1.1pt)
      point(..p(n,x),r:.89)
      x=x/2+2
    }
    point(..p(6,x))
    for j in range(7) {mark(8+17*j,55,str(j))}
    for v in (0,2,4) {mark(3,50.5 - 11*v,str(v))}
    mark(121,50,[$t$])
  })
][Here one time unit halves the brightness, and each pulse adds 2. Red dots give the after-pulse readings. The two dotted levels are the eventual high and low values.]

#worked[Find both extremes of the limiting motion][
  The fixed point of the after-pulse map satisfies $x_*=a x_*+b$, so $x_*=b/(1-a)$. The limiting value just before a pulse is $a b/(1-a)$. Their difference is exactly the pulse size $b$.

  For $a=1/2$ and $b=2$, the limiting extremes are 4 and 2. Starting just after the first pulse at $x_0=2$ gives $x_n=4-2(1/2)^n$. Between pulses at elapsed time $s$ the value is $x_n e^(-k s)$. Each phase of the cycle therefore settles into a repeating pattern.
]

== Two different pulses in succession

Now let the additions alternate between 1 and 3 while the fading factor stays $1/2$. Observe just after each large pulse. If that reading is $H$, the next after-pulse reading is $L=H/2+1$. One further pulse gives
$ H_"next"=L/2+3=H/4+3.5. $
The fixed reading is $H=14/3$, with $L=10/3$. As a check, $L/2+3=14/3$. Any initial mismatch is quartered each pair of pulses.

#plate[
  #panel(40, alt: "Halving four and two thirds and adding 1 gives three and one third. Halving that low reading and adding 3 returns to four and two thirds.", {
    let nodes=((16,20),(61,20),(106,20))
    for (j,u) in nodes.enumerate() {
      point(..u,c:if j==1 {rust} else {accent},r:1.2)
    }
    pointer((19,20),(58,20))
    pointer((64,20),(103,20))
    mark(25,11,[$x\/2+1$])
    mark(72,11,[$x\/2+3$])
    mark(7,25,[$H=14\/3$])
    mark(53,25,[$L=10\/3$])
    mark(97,25,[$H=14\/3$])
    mark(38,2,[one full driving period])
  })
][The whole forcing pattern repeats every two pulses. Looking after each large pulse gives a fixed reading. Looking after every pulse gives two values.]

In a general periodically driven system, comparing states one driving period apart is called *stroboscopic sampling*. The clock determines when to record. In a return map a crossing event determines when to record. Here both viewpoints give a useful discrete rule if the clock phase is included in the state.

== How strongly can small disturbances build up?

Suppose the update has an extra term $w_n$ with $abs(w_n)<=eta$ at every step,
$ x_(n+1)=a x_n+b+w_n, quad abs(a)<1. $
With $e_n=x_n-x_*$ and $q=abs(a)$, the triangle inequality gives $abs(e_(n+1))<=q abs(e_n)+eta$. Repeating,
$ abs(e_n)<=q^n abs(e_0)+eta (1-q^n)/(1-q). $
The bound follows by summing $1+q+dots.c+q^(n-1)$, or multiplying that sum by $1-q$ to cancel interior terms. The first contribution fades. The second can persist.

#pagebreak(weak: true)
#worked[Distinguish calm behavior from accuracy][
  Suppose $a=0.9$ and the added error is always 0.02. The shifted fixed point is higher by $0.02/(1-0.9)=0.2$. The sequence can settle smoothly to a persistent offset ten times the single-step error.

  If the errors alternate $0.02,-0.02$, the limiting responses instead alternate with magnitude $0.02/(1+0.9)$. To check this, substitute the pair $-d,d$ into $d=-0.9d+0.02$. Any other response to these inputs approaches the pair, since subtracting the two responses cancels the input and leaves a difference multiplied by 0.9 each step. The order of equally large disturbances matters.
]

#practice[
+ The brightness falls to one quarter between pulses of size 3. Find the limiting high and low readings.
+ At $k=ln 2$ per second, how should $T$ be chosen so that pulses of size 1 give an eventual high of 1.5?
+ With alternating additions of 1 and 3, suppose the fade factor is $1/3$. Find the two limiting after-pulse readings.
+ For $e_(n+1)=-0.8e_n+w_n$ with $abs(w_n)<=0.01$, prove that $abs(e_n)<=0.05$ forever whenever it holds initially. Give a sequence of errors that keeps the bound sharp.
+ Two displays have different initial readings but receive the same arbitrary pulses in the same order. Prove their difference tends to zero if they share the same fade factor $0<a<1$. Does either display have to converge to a constant?
][
+ With $a=1/4$ and $b=3$, the high is $3/(1-1/4)=4$ and the low is $4/4=1$. Their difference is 3, matching the added brightness.
+ Solving $1/(1-a)=1.5$ gives $a=1/3$. Thus $2^(-T)=1/3$ and $T=(ln 3)/(ln 2) approx 1.585$ seconds.
+ Set $L=H/3+1$ and $H=L/3+3$. Then $H=H/9+10/3$, giving $H=15/4$ and $L=9/4$. The pair map contracts by $1/9$, so these are the limiting readings.
+ If $abs(e_n)<=0.05$ then $abs(e_(n+1))<=0.8(0.05)+0.01=0.05$. Induction proves the claim. Starting at $e_0=0.05$, take $w_n=-0.01(-1)^n$. Then $e_n=0.05(-1)^n$ at all times.
+ Subtracting the two equations cancels the common input, so their difference is $a^n$ times its initial value. This tends to zero. Alternating additions as above give a common limiting cycle with two distinct readings, so convergence to a constant is unnecessary.
]

= The camera with a late measurement

Return to the rail with a mark at position 8. The controller receives a signed error, multiplies it by the gain $g$ and subtracts that correction from the current position. The camera now processes each image for a full frame before sending its reading. Will the setting that worked best before the delay still work?

Assume each movement finishes within its frame, there are no mechanical limits, and the target is fixed. Let $e_n=x_n-8$ be the true error at frame $n$. To start the test, hold the camera at position 2 for frames $-1$ and 0, then turn the controller on. The following signed errors are exact in the model.

#plate[
  #table(columns: 8, align: center,
    table.header([Frame],[$-1$],[0],[1],[2],[3],[4],[5]),
    [Error],[$-6$],[$-6$],[$-3$],[0],[1.5],[1.5],[0.75],
  )
][The camera is on target at frame 2, yet it moves again. At frame 4 the error is still positive, yet the camera has just made no correction.]

== Identify a rule before testing its stability

Two hypotheses are an immediate correction and a correction using the preceding frame. In the immediate model the next error is $(1-g)e_n$. The delayed model gives
$ e_(n+1)=e_n-g e_(n-1). $
The two hypotheses agree on the very first move, since the two initial errors are equal. To discriminate between them, calculate later moves using the *same* gain.

#worked[Learn from a different trial][
  Suppose the two initial errors are both 4, followed by 3 and 2. The first decrease of 1 gives $g=1/4$. The immediate model would next predict $3-(1/4)3=2.25$. The delayed rule predicts $3-(1/4)4=2$, in agreement with the trial. The next move will subtract $3/4$, giving 1.25.
]

== Store the preceding frame

For the delayed rule store the column $z_n=(e_n,e_(n-1))$. The next state is
$ z_(n+1)=mat(1,-g;1,0) z_n. $
The second row copies the current error into memory. The characteristic equation of the matrix is
$ lambda^2-lambda+g=0. $
Its roots give the multipliers of the two-state update. For positive $g$ below $1/4$ they are real and distinct, at $1/4$ they coincide, and above it they form a complex pair.

#plate[
  #panel(58, alt: "At gain 0.16 two real roots lie at 0.2 and 0.8. At 0.25 they merge at 0.5. At 0.64 a conjugate pair has real part 0.5 and modulus 0.8.", {
    for (j,g) in ((0,.16),(1,.25),(2,.64)) {
      let c=20.5+41.5*j
      let p(x,y)=(c+16*x,23 - 16*y)
      seg(p(-1.17,0),p(1.17,0),c:muted,w:.5pt)
      seg(p(0,-1.17),p(0,1.17),c:muted,w:.5pt)
      trace(range(121).map(i=>p(calc.cos(3deg*i),calc.sin(3deg*i))),c:accent,w:.85pt)
      for s in (-1,1) {
        let x=.5+s*calc.sqrt(calc.max(0,.25 - g))
        let y=s*calc.sqrt(calc.max(0,g - .25))
        point(..p(x,y),r:1.09)
      }
      mark(c - 12,45,[$g=#g$])
      if j==1 {mark(c - 9,51,[double root])}
    }
  })
][Both axes use the same scale, with the real part horizontal and the imaginary part vertical. Each red root must lie inside the unit circle for all errors to decay.]

An engineering choice requires a criterion. Here use the larger root magnitude, called the *spectral radius*, as a measure of the long-term decay factor. A smaller value improves the eventual exponential rate. A repeated root can add a factor proportional to the frame number. To test a finite deadline, examine actual errors as well.

#worked[Handle a double root without two eigenvectors][
  For a scalar recurrence with characteristic equation $(lambda-r)^2=0$ and $r!=0$, the rule reads $e_(n+2)=2r e_(n+1)-r^2 e_n$. Divide by $r^(n+2)$ and put $u_n=e_n/r^n$. Then
  $ u_(n+2)-u_(n+1)=u_(n+1)-u_n. $
  The increments are constant, so $u_n=A+B n$ and the original error is $(A+B n)r^n$. The first two observations determine both constants.
]

== Make a decision from the record

Two gains can both give eventual convergence while acting quite differently during the first few frames. To test a design, plot errors against a tolerance band or prove a bound on all errors after a specific frame. Reaching the target once can leave a large correction waiting in memory.

#plate[
  #panel(58, alt: "Both errors begin at minus 6. With gain 0.16 the error approaches zero from below. With gain 0.64 it rises to about 3 by frame 3 and then oscillates with shrinking amplitude.", {
    let p(n,x)=(10+7.1*n,21 - 4.4*x)
    seg(p(0,-6.4),p(0,3.3))
    seg(p(0,0),p(14.6,0),c:muted,dash:"dotted")
    for n in range(0,15,step:2) {mark(8.7+7.1*n,52,str(n))}
    for x in (-6,-3,0,3) {mark(2,19.5 - 4.4*x,str(x))}
    for (g,c) in ((.16,accent),(.64,rust)) {
      let prev=-6
      let e=-6
      let ps=()
      for n in range(15) {
        ps.push(p(n,e))
        let z=e - g*prev
        prev=e
        e=z
      }
      trace(ps,c:c,w:.85pt)
      for q in ps {point(..q,c:c,r:.72)}
    }
    mark(57,37,[$g=0.16$],c:accent)
    mark(63,7,[$g=0.64$],c:rust)
    mark(116,51,[$n$])
  })
][The same initial hold followed by two different gains. The horizontal scale counts frames. Only the higher gain carries the camera past the mark.]

The following tasks use the delayed model unless stated otherwise. Decide how to choose the gain, test its timing, and then investigate a persistent bias in the instrument.

#practice[
+ Infer $g$ from the table. Check both candidate rules at frame 2. Reproduce frames 3 through 5 and predict the next two errors.
+ Find the exact range of real $g$ for which every delayed orbit tends to zero. Treat real, repeated and complex roots. Compare it with the immediate controller.
+ What happens at $g=1$, the immediate controller’s one-step choice? From the stated starting errors list one cycle and prove the period of this orbit.
+ Prove that among asymptotically stable settings the smallest spectral radius occurs at $g=1/4$. Find that radius.
+ With this setting derive the error formula for the original start. Find the first frame at which the absolute error is below 0.1 and remains below 0.1 forever. Does the camera ever pass the mark?
+ Suppose every measurement sent to the controller is the true error plus a constant 0.04. For any asymptotically stable gain find the limiting true position. Can changing the gain alone restore the correct aim?
][
+ The first change is $-3-(-6)=3$, so $6g=3$ and $g=1/2$. Immediate correction gives $e_2=-1.5$, conflicting with zero. The delayed rule gives $e_2=-3+3=0$. Then $e_3=0+1.5=1.5$, $e_4=1.5-0=1.5$ and $e_5=1.5-0.75=0.75$. The next values are $0$ and $-0.375$.
+ For $g<=0$ the larger real root $(1+sqrt(1-4g))/2$ is at least one. For $0<g<1/4$ both roots lie strictly between zero and one. At $1/4$ the double root $1/2$ gives decay even with a linear factor in $n$. For $g>1/4$ the conjugate roots have product $g$, so each has magnitude $sqrt(g)$. Thus all errors decay exactly for $0<g<1$. The immediate range was $0<g<2$.
+ From frame 0 the sequence begins $-6,0,6,6,0,-6,-6,0$. The state $(e_6,e_5)=(-6,-6)$ matches $(e_0,e_(-1))$ for the first time. The least period is six. For any starting pair, $e_(n+3)=e_(n+2)-e_(n+1)=-e_n$. All magnitudes are bounded by the sum of the two starting magnitudes. The origin is stable, yet every nonzero pair keeps cycling.
+ For $0<g<1/4$ the larger magnitude is $(1+sqrt(1-4g))/2$, decreasing strictly toward $1/2$. Above $1/4$ it is $sqrt(g)$, increasing strictly from $1/2$. At the meeting point the repeated root attains the minimum $1/2$.
+ The first two errors are $e_0=-6$, $e_1=-4.5$. In $e_n=(A+B n)2^(-n)$ this gives $A=-6$ and $A+B=-9$, hence $e_n=-6(1+n/2)2^(-n)$. It stays negative, with successive magnitude ratio $(n+3)/(2(n+2))<1$. At frame 8 the magnitude is $30/256>0.1$ and at frame 9 it is $33/512<0.1$. Frame 9 is the first that qualifies, and there is no overshoot.
+ Set $u_n=e_n+0.04$. The new recurrence is $u_(n+1)=u_n-g u_(n-1)$, exactly the unbiased rule in the shifted variable. Thus $u_n$ tends to zero. The true error therefore tends to $-0.04$ and the true position to $7.96$. Every gain in $(0,1)$ has this offset. Subtracting the calibrated bias from the reading would restore the original target.
]
