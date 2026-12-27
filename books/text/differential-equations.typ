#import "../press.typ": *
#show: course.with("differential-equations", 17, 20, [A fountain gains three liters a minute right now. How much will it hold by opening time?])
#start[You can differentiate products and compositions, integrate simple functions, and work with exponentials, logarithms and trigonometry in radians.][You will build rate laws, solve them by hand or in steps, and use measurements to plan a pump schedule that reaches and holds a target level.]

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

= A photograph and a rate

A photograph shows a fountain basin with 10 liters of water. The pump delivers 4 liters per minute. A drain lets out 1 liter per minute at this level. Predict the volume ten minutes later. Write down what you assumed about the drain.

One possible answer is $10+10(4-1)=40$ liters. It would be right for a drain that kept removing one liter every minute. Suppose instead that a second test with 20 liters in the basin measures a discharge of 2 liters per minute. A deeper pool might drain faster. We need a rule for the whole filling process.

== An equation for a function

Call time in minutes $t$ and volume in liters $V(t)$. Assume a constant pump rate and a drain rate proportional to volume. Both observations fit a coefficient of $0.1$ per minute. During a short time $h$, the pump adds $4h$ liters. The drain removes about $0.1 V(t)h$ liters. The approximation improves as the volume changes less during the measurement.

Divide the net change by $h$ and take its limit as $h$ tends to zero. The result, with our starting photograph, is
$ V'(t) = 4 - 0.1 V(t), quad V(0)=10. $

The first statement is an *ordinary differential equation* (ODE). Its unknown is a function of one independent variable, here time. Its *order* is the highest derivative present, here one. The second statement is an *initial condition*. Together they make an initial value problem.

#idea[Audit the units][
  Every term in the rate equation must have units of liters per minute. The factor $0.1$ carries units of inverse minutes. If we change the clock to seconds, both rates on the right change.
]

== A test for any proposed answer

Can a constant volume solve this equation? Setting the rate to zero gives $V=40$. At that volume, the pump and drain balance. This *equilibrium* solves the differential equation, though it misses our photograph.

#worked[Check a proposed path][
  Try $V(t)=40-30e^(-t/10)$. At zero, $e^0=1$, so we have 10 liters. The chain rule gives $V'=3e^(-t/10)$. Substituting the proposed volume in the rate law gives
  $ 4-0.1(40-30e^(-t/10))=3e^(-t/10). $
  The two rates agree for every time. After ten minutes we have $40-30/e approx 28.96$ liters. The drain now removes about $2.90$ liters per minute.
]

#plate[
  #panel(55, alt: "Both paths begin at 10 liters. At ten minutes the straight path reaches 40 liters. The curved path reaches about 29 and rises more slowly toward 40.", {
    for v in (10,20,30,40) {
      let y = 47 - v
      seg((12,y),(112,y),c:rulecolor,dash:"dotted")
      mark(5,y - 1.4,str(v))
    }
    seg((12,47),(114,47))
    seg((12,2),(12,47))
    for t in (0,10,20,30) {
      let x=12 + 3.3*t
      seg((x,47),(x,48))
      mark(x - 1.8,49,str(t))
    }
    mark(114,49,[min])
    mark(5,0,[L])
    seg((12,37),(47.2,5),c:rust,w:1.1pt,dash:"dashed")
    trace(range(101).map(i=>(12+0.99*i,7+30*calc.exp(-0.03*i))))
    seg((45,7),(45,7+30/calc.e),c:muted,dash:"dotted")
    point(45,7)
    point(45,7+30/calc.e,c:accent)
    mark(50,2,[constant net rate],c:rust)
    mark(61,19,[faster drain],c:accent)
  })
][The dashed tangent keeps the initial rate. The solid curve bends away as the drain speeds up. Read both at ten minutes.]

The formula hides a simpler variable. Set $D=40-V$, the gap to equilibrium. Since $D'=-V'$, we obtain $D'=-0.1D$. Every minute, the instantaneous rate of closing the gap is one tenth of the current gap, in liters per minute. Exponentials have precisely this proportional-rate property. That explains the guess.

== From a rate back to a total

If a rate depends on time alone, one integration finishes the job. For $y'=g(t)$ with continuous $g$ and $y(a)=b$, the fundamental theorem of calculus gives
$ y(t)=b+integral_a^t g(s) dif s. $
Here $s$ runs through earlier times. For the basin we could also write $V(t)=10+integral_0^t (4-0.1V(s)) dif s$. This identity still contains the function we seek. It will help us compare two possible solutions.

== What can a water meter tell us?

A meter logs the volume only every five minutes. Here are readings predicted by the formula, rounded to hundredths of a liter. Cover the last row and predict whether successive five-minute gains grow or shrink.

#plate[
  #table(columns: 5,
    table.header([Time (minutes)], [0], [5], [10], [15]),
    [Volume (liters)], [10.00], [21.80], [28.96], [33.31])
][Equal time gaps make adjacent differences comparable.]

#worked[Estimate a rate from two readings][
  Over the first five minutes the average net rate is $(21.80-10)/5=2.36$ liters per minute. It lies between the starting rate 3 and the rate $4-0.1(21.80)=1.82$ at minute five. That order makes sense because the net rate falls throughout the interval.

  To estimate the instantaneous rate at minute five from volumes alone, use readings equally far before and after. The estimate $(28.96-10)/10=1.896$ uses a steeper part of the curve and a flatter part. Shorter measurement intervals reduce the effect of bending, provided the meter still resolves the change.
]

#practice[
+ Differentiate $V(t)=40+8e^(-t/10)$ and test it against the basin equation. Which starting photograph does it fit?
+ Imagine a clock displaying seconds $s$. Write the basin equation in that clock, with volume still in liters.
+ A different pump supplies $2+0.6t$ liters per minute for five minutes. The drain is closed and the basin starts with 3 liters. Find the volume at five minutes.
+ In the original experiment, when will the gap to equilibrium first be 10 liters? Does the basin ever hold exactly 40 liters at a finite time?
+ A measurement at 30 liters shows a discharge of 2.4 liters per minute. Assume exact measurements. Which part of our model needs revision? Compare the two predictions for the net rate at that instant.
][
+ Differentiation gives $-0.8e^(-t/10)$. The expression $4-0.1V$ gives the same rate. At $t=0$ the volume is 48 liters, so this path starts above equilibrium and falls toward it.
+ One second is $1/60$ minute. The chain rule gives $(dif V)/(dif s)=(4-0.1V)/60$, with $V(0)=10$. Both terms use liters per second.
+ Accumulate the inflow to get $3+integral_0^5(2+0.6s)dif s=3+10+7.5=20.5$ liters. Multiplying the final rate by five would overcount earlier inflow.
+ Set $30e^(-t/10)=10$. Taking logs gives $t=10 ln 3 approx 10.99$ minutes. The gap stays positive at every finite time because the exponential does.
+ Proportional drainage would give 3 liters per minute and net gain 1. The observation gives a net gain of $4-2.4=1.6$ liters per minute. Keep the balance of inflow and outflow and revise the discharge law.
]

= A map of possible slopes

Suppose a dial displays a rising target $t$ and a pointer displays $y$. In suitable units the pointer moves at a rate equal to its error,
$ y'=t-y. $
If the pointer is high, it moves down. What happens at the instant it catches the target? Is the chase over?

== Draw a direction field

At a point $(t,y)$, draw a short line of slope $t-y$. Use equal scales on the two axes. At $(0,2)$ the slope is $-2$. At $(2,2)$ it is zero. At $(3,2)$ it is one. A solution must run tangent to a mark each time it passes one.

#plate[
  #panel(69, alt: "Short line segments tilt down above the diagonal y equals t and up below it. The solution from height 2 turns upward just after time 1.", {
    let pos(t,y)=(27 + 12*t,50 - 12*y)
    for i in range(0,13) {
      for j in range(-2,8) {
        let t=i/2
        let y=j/2
        let m=t - y
        let d=0.16/calc.sqrt(1 + m*m)
        seg(pos(t - d,y - d*m),pos(t + d,y + d*m),c:muted,w:0.58pt)
      }
    }
    seg((27,50),(102,50))
    seg((27,4),(27,64))
    for t in (1,2,3,4,5,6) {mark(28.45+12*t,51.1,str(t))}
    for y in (-1,0,1,2,3) {mark(20,49 - 12*y,str(y))}
    mark(103,49,[$t$])
    mark(20,2,[$y$])
    seg(pos(0,0),pos(3.65,3.65),c:rust,w:1pt,dash:"dashed")
    for C in (0,1,3,4) {
      trace(range(91).map(i=>{
        let t=i/20
        pos(t,t - 1 + C*calc.exp(-t))
      }))
    }
    let t=calc.ln(3)
    point(..pos(t,t))
    mark(5,14,[start])
    seg((16,15),pos(0,2),c:rust)
    point(..pos(0,2))
    mark(74,3,[$y=t$],c:rust)
  })
][The horizontal marks lie on the dashed diagonal. Follow the solution starting at 2 to its lowest point, where the pointer and target agree.]

#worked[A horizontal tangent in a chase][
  A family of solutions is $y=t-1+C e^(-t)$. Indeed $y'=1-C e^(-t)=t-y$. The initial value $y(0)=2$ fixes $C=3$. The pointer stops when $1-3e^(-t)=0$, at $t=ln 3$. Before this time the derivative is negative and afterward it is positive, so we have a minimum.

  At the minimum, the pointer has speed zero while the target still has speed one. The target pulls ahead. The gap $t-y=1-3e^(-t)$ approaches one.
]

A curve where the slope is zero is called a *nullcline*. It can be a solution only if its own tangent agrees with the prescribed slope everywhere. Here the diagonal has slope one, so the pointer cannot stay on it over a time interval.

== Can two paths leave the same point?

A field assigns a single slope at every point. Two curves could still leave a point with the same tangent. Consider $y'=2sqrt(abs(y))$ with $y(0)=0$. One solution is zero forever. For each $a>=0$ another is
$ y(t)=cases(0 & quad t<=a, (t-a)^2 & quad t>a). $
Both pieces meet with derivative zero. After departure, $2sqrt((t-a)^2)=2(t-a)$, exactly the new derivative. A whole range of waiting times fits the same starting data.

#plate[
  #panel(46, alt: "Three parabolas leave the horizontal axis at times 0, 1 and 2. Each takes two time units to reach height 4 after leaving.", {
    seg((10,38),(112,38))
    seg((10,38),(10,2))
    for a in (0,1,2) {
      let x=10 + 23*a
      trace(range(51).map(j=>(x + 0.92*j,38 - 8*calc.pow(j/25,2))))
      point(x,38)
      mark(x - 1.4,40,str(a))
      mark(x + 42,1,[$a=#a$],c:accent)
    }
    seg((10,38),(112,38),w:1.1pt,c:rust,dash:"dashed")
    mark(114,38,[$t$])
    mark(0,1,[$y$])
    for v in (1,4) {mark(5,36.5 - 8*v,str(v))}
  })
][Three choices of departure time. Each rising branch begins flat and shares its earlier history with the path along the axis.]

#idea[A practical local test][
  Suppose $f(t,y)$ is continuous on a rectangle around the starting point and obeys $abs(f(t,u)-f(t,v)) <= L abs(u-v)$ there with one finite constant $L$. Then $y'=f(t,y)$ has a unique solution for some time around the start. This bound is called a Lipschitz condition in $y$.
]

The test applies to the pointer with $L=1$. For the square root near zero the ratio $2sqrt(u)/u$ grows without bound as $u$ approaches zero from above. The bound fails, and the waiting paths show what can happen.

== Why the bound works

Start with a flat guess $y_0 (t)=b$ through $(a,b)$. Replace a guess by the accumulated rate along it,
$ y_(n+1)(t)=b+integral_a^t f(s,y_n (s)) dif s. $
On a small closed rectangle let $abs(f)<=M$. Choose the time radius $h$ inside that rectangle so that $M h$ is strictly smaller than its vertical margin and $q=L h<1$. The integral changes the initial value by at most $M h$, so each new guess stays inside.

If two guesses differ by at most $D$ throughout the time window, their rates differ by at most $L D$. Their replacements differ by at most $q D$. Consequently the successive corrections shrink at least as fast as $M h, q M h, q^2 M h, dots$. The geometric tail tends to zero uniformly in time. The guesses approach a continuous limit. The same bound lets us pass to the limit in the integral, and differentiation gives the required equation.

A solution starting at $b$ cannot leave the rectangle within that window. Up to any first exit the rate bound limits its change to $M h$, too little to reach the edge. Two solutions would be unchanged by replacement. Their largest gap would therefore satisfy $D<=q D$, forcing $D=0$. This argument gives a local conclusion. A solution might later leave every bounded rectangle.

#practice[
+ For the pointer, sketch the marks at $(1,3)$, $(2,2)$ and $(3,1)$. Give an equation for the line of all marks of slope two.
+ The pointer begins at $-1$. Find its path and the vertical distance to the target. How can this distance remain constant while $y$ changes?
+ Make one replacement of the constant guess $y_0=2$ for $y'=t-y$, starting at time zero. Check its initial slope.
+ Two pointer paths start 0.2 units apart. Use the explicit family to find their gap at time 3. Can they meet at a later finite time?
+ On $-2<=y<=2$, prove the Lipschitz bound for $f(t,y)=y^2$ with $L=4$. What time radius would make the contraction factor $1/2$?
][
+ Compute $t-y$ at the three points. The slopes are $-2,0,2$. Solving $t-y=2$ gives the line $y=t-2$.
+ The start requires $C=0$, giving $y=t-1$. The target and pointer both move at speed one, maintaining the gap of one.
+ Integrating along the flat guess gives $y_1=2+integral_0^t (s-2)dif s=2+t^2/2-2t$. Its derivative at zero is $-2$, which agrees with the field there.
+ The constants differ by 0.2 in absolute value, so the gap is $0.2 e^(-3) approx 0.00996$ at time 3. At any finite time the gap $0.2 e^(-t)$ remains positive.
+ Factor $abs(u^2-v^2)=abs(u+v)abs(u-v)<=4abs(u-v)$. The equation $4h=1/2$ gives $h=1/8$. For an existence argument we also need room for the vertical change.
]

= Separation and stopping times

A storage tank drains through an opening. Suppose the height $h$ in meters falls at a rate proportional to its square root. With time in minutes, a trial gives
$ h'=-0.4 sqrt(h), quad h(0)=4. $
The slope flattens as the tank drains. Will the water level approach zero forever, like the gap in the fountain?

== Make the chain rule work backward

An equation $y'=g(t)k(y)$ is *separable*. On an interval where $k(y)$ is continuous and nonzero, choose a function $H$ with $H'(y)=1/k(y)$. The chain rule cancels the awkward factor,
$ (dif)/(dif t) H(y(t))=(y'(t))/k(y(t))=g(t). $
Integrate from the starting time $a$ to reach
$ integral_(y(a))^(y(t)) 1/k(u) dif u = integral_a^t g(s) dif s. $
This explains the shorthand “separate the variables.” Each integral has its own variable. The left side measures the accumulated change in a transformed scale.

#worked[Find the emptying time][
  While $h>0$, divide by $sqrt(h)$ and integrate. We get
  $ 2sqrt(h(t))-2sqrt(4)=-0.4t. $
  Thus $sqrt(h(t))=2-0.2t$. It reaches zero at ten minutes. Squaring gives $h=(2-0.2t)^2$ up to that time. Afterward, $h=0$ solves the original equation. The two pieces meet with derivative zero.
]

#plate[
  #panel(53, alt: "The water level starts at 4 meters and falls to zero at minute 10. The valid curve stays horizontal while the extra branch turns upward.", {
    seg((11,43),(116,43))
    seg((11,43),(11,3))
    for t in (0,5,10,15) {
      let x=11+6.5*t
      seg((x,43),(x,44))
      mark(x - 1.5,46,str(t))
    }
    for h in (1,2,3,4) {
      seg((10,43 - 9*h),(11,43 - 9*h))
      mark(5,41.5 - 9*h,str(h))
    }
    mark(4,0,[m])
    mark(112,46,[min])
    let p(i)=(11+0.65*i,43 - 9*calc.pow(2 - i/50,2))
    trace(range(101).map(p))
    trace(range(100,161).map(p),c:rust,dash:"dashed",w:1.1pt)
    seg((76,43),(115,43),c:accent,w:1.65pt)
    mark(80,23,[extra branch],c:rust)
    seg((99,27),(105,35),c:rust)
    mark(33,10,[draining],c:accent)
    point(76,43)
  })
][Squaring loses a sign condition. The dashed branch rises after ten minutes, contradicting the discharge law. The empty tank stays empty.]

The original square root is nonnegative. For $t>10$, the right side $2-0.2t$ would be negative. Any nonnegative solution starting at zero must stay there in forward time because the equation allows no increase. This argument settles the continuation even though the Lipschitz test fails at zero.

== What did division remove?

Before dividing by $k(y)$, solve $k(c)=0$. Each root supplies a constant solution $y=c$. Keep a list and check the initial data. When integration produces a logarithm, preserve both signs by taking $ln abs(y)$.

#worked[Start below zero][
  Solve $y'=2t y$ with $y(0)=-3$. Save the equilibrium $y=0$. On the negative branch, separation gives
  $ ln abs(y(t))-ln 3=t^2. $
  Exponentiation gives $abs(y(t))=3e^(t^2)$. The starting sign selects $y(t)=-3e^(t^2)$, which stays negative and differentiates to $2t y(t)$.
]

== A finite lifetime

For $y'=y^2$ and $y(0)=1$, the separated identity is $-1/y+1=t$. Thus $y=1/(1-t)$ on $t<1$. The value grows beyond every bound as $t$ approaches 1 from the left. This is *finite-time blow-up*. The same formula on $t>1$ describes a separate path. No finite continuous value at 1 joins them.

The timescale is visible in the integral. The time needed to grow from 1 to $B$ is $integral_1^B u^(-2)dif u=1-1/B$. The limit as $B$ grows is one. Likewise, the finite emptying time came from the finite area under $1/sqrt(h)$ near zero. A vanishing rate alone leaves the question of arrival open.

== A solution without an isolated variable

Sometimes separation finishes the calculus and leaves awkward algebra. An equation relating $y$ and $t$ is an *implicit solution* if it determines a path satisfying the ODE. We can often learn what we want without writing $y$ alone.

#worked[When does the reading reach one?][
  Suppose $y'=(1+t)/(1+y^2)$ with $y(0)=0$. Multiply by $1+y^2$ and integrate,
  $ y+y^3/3=t+t^2/2. $
  The left side is strictly increasing from negative to positive infinity since its derivative in $y$ is $1+y^2$. Each time therefore selects exactly one real reading. Differentiating the relation recovers the equation.

  At $y=1$, solve $t+t^2/2=4/3$. Completing the square gives $(t+1)^2=11/3$. The first nonnegative time is $sqrt(11/3)-1 approx 0.915$. Finding a time required just a quadratic, even though finding the reading requires a cubic.
]

#practice[
+ Change the initial height to 9 meters while keeping the same drain. Find the height at 5 and 20 minutes.
+ Solve $y'=(1+t)y$ for $y(0)=2$ and for $y(0)=0$. Show where the second answer could get lost.
+ Solve $y'=y^2$ with $y(0)=-2$. Give the largest time interval containing zero and the long-term limit.
+ A tank follows $h'=-0.4h$ with $h(0)=4$. Find the time needed to reach a positive height $b<4$. Use the formula to decide whether it empties in finite time.
+ For $h'=-h^p$ with $h(0)=1$ and $p>0$, determine exactly which exponents give a finite emptying time. Use the time integral.
][
+ Before emptying, $sqrt(h)=3-0.2t$. At five minutes the height is $2^2=4$ meters. Emptying occurs at 15 minutes, so at twenty the height is zero.
+ Dividing by $y$ gives $ln abs(y)-ln 2=t+t^2/2$ for the first start, hence $y=2e^(t+t^2/2)$. Division excludes the second start. Substitution shows that $y=0$ solves it, and the rate law is locally Lipschitz in $y$.
+ Integration gives $1/y=-1/2-t$, so $y=-2/(1+2t)$. The nearest pole is at $-1/2$. On $(-1/2,infinity)$ this solution stays negative and approaches zero from below as time increases.
+ The equation gives $h=4e^(-0.4t)$. Solving $h=b$ gives $t=ln(4/b)/0.4$, which grows without bound as $b$ decreases toward zero. Every positive height below four is reached, but zero takes infinite time.
+ The time from 1 down to $b$ is $integral_b^1 u^(-p)dif u$. For $p!=1$ this is $(1-b^(1-p))/(1-p)$. As $b$ decreases to zero the limit is $1/(1-p)$ for $0<p<1$ and infinite for $p>1$. At $p=1$ the integral is $-ln b$, also divergent.
]

= Reading the future from signs

A museum has 500 seats for a workshop. Each person who books tells others. Early bookings might accelerate publicity. Later, a person who hears the news is increasingly likely to have booked already. How could the booking rate rise, peak and then fall without the organizers changing their plan?

== A model for the two effects

Let $p$ be the fraction of seats booked, treated as continuous. Imagine a pool of 500 potential attendees, one seat per person. Assume contacts are evenly mixed and the number of successful contacts per hour is proportional both to the fraction spreading the news and to the fraction still available. We get the logistic equation
$ p'=r p(1-p), quad r>0. $
The constant $r$ has units of inverse hours. A value of $p=0$ would leave nobody spreading the news. At $p=1$ no one remains to book. Real bookings come in whole seats and publicity can arrive from outside. The equation describes the proposed mechanism on a smooth scale.

This is an *autonomous* equation. The rate depends only on the current value. Draw a *phase line* by marking all values where the rate vanishes and testing its sign in the gaps. A positive rate points toward larger values and a negative rate toward smaller ones.

#plate[
  #panel(50, alt: "A downward parabola crosses zero at booked fractions 0 and 1. The scaled rate peaks at one quarter when half the seats are booked. Arrows point right between the zeros.", {
    let x(p)=31+67*p
    let y(p)=23 - 68*p*(1 - p)
    seg((14,23),(115,23))
    seg((31,2),(31,40))
    trace(range(-20,121).map(j=>(x(j/100),y(j/100))))
    mark(21,0,[$p'\/r$])
    mark(117,22,[$p$])
    seg((64.5,6),(64.5,23),c:muted,dash:"dotted")
    mark(72,0.2,[$1/4$],c:accent)
    for p in (0,0.5,1) {
      point(x(p),y(p))
      mark(x(p) - (if p==0 {8} else if p==1 {4.5} else {2}),25,str(p))
    }
    mark(10,42,[$arrow.l$])
    mark(29,42,[$0$])
    mark(61,42,[$arrow.r$])
    mark(96,42,[$1$])
    mark(111,42,[$arrow.l$])
  })
][The graph shows rate against fraction booked. The arrows below show how the fraction moves. Portions outside the interval from zero to one help classify the equilibria mathematically.]

For $0<p<1$, the fraction rises. It cannot cross the constant solution $p=1$ because uniqueness holds in a neighborhood of that point. It exists for all future times. At any finite stopping time its increasing, bounded values would have a limit, and the local theorem would continue the solution from that point. Being increasing and bounded, the fraction approaches a limit as time tends to infinity. If that limit lay strictly below one, the positive rate there would keep the fraction moving at some minimum speed for all sufficiently late times. It would pass its proposed limit. Thus the limit must be one.

#idea[Attraction and repulsion][
  If arrows point toward an equilibrium from both sides, nearby solutions move toward it. If arrows point away on both sides, it repels. In the logistic equation, one attracts and zero repels. Within the physical interval we see one side of each equilibrium.
]

== When is the rush?

Complete the square, $p(1-p)=1/4-(p-1/2)^2$. The highest possible booking rate occurs when exactly half the seats have gone. To put a time on the peak we need a solution. For $0<p<1$, notice
$ 1/(p(1-p)) = 1/p + 1/(1-p). $
Integration after separation yields
$ ln p-ln(1-p) = r t+C. $
The minus sign comes from differentiating $1-p$. The ratio $p/(1-p)$ is the booked-to-available ratio. Its logarithm grows linearly, so the ratio grows exponentially.

#worked[A clock for the last seats][
  Suppose 50 seats are booked at time zero and $r=0.5$ per hour. The initial ratio is $50/450=1/9$. Hence
  $ p/(1-p) = e^(t/2)/9, quad p(t)=1/(1+9 e^(-t/2)). $
  Half full means the ratio has reached 1. Solve $e^(t/2)=9$ to get $t=2 ln 9 approx 4.39$ hours. The peak rate is $500r/4=62.5$ seats per hour.

  To reach 90 percent, the ratio must be 9. This takes another factor of 9, hence another $2 ln 9$ hours. Equal multipliers in the ratio take equal times.
]

#plate[
  #panel(53, alt: "The S-shaped curve starts at one tenth, reaches one half after 4.39 hours, then reaches nine tenths after 8.79 hours.", {
    let tmid=2*calc.ln(9)
    let x(t)=10+9*t
    let y(t)=44 - 40/(1+9*calc.exp(-t/2))
    seg((10,44),(117,44))
    seg((10,44),(10,2))
    for (p,t) in ((0.1,0),(0.5,tmid),(0.9,2*tmid)) {
      seg((10,y(t)),(x(t),y(t)),c:rulecolor,dash:"dashed")
      seg((x(t),44),(x(t),y(t)),c:rulecolor,dash:"dashed")
      point(x(t),y(t))
      mark(1,y(t) - 1.4,str(p))
      mark(x(t) - 2,47,str(calc.round(t,digits:2)))
    }
    mark(4,0,[$p$])
    mark(107,47,[hours])
    trace(range(119).map(j=>(x(j/10),y(j/10))))
    seg((x(tmid - 3),39),(x(tmid + 3),9),c:rust,dash:"dashed",w:1.1pt)
    mark(65,27,[peak slope],c:rust)
  })
][This time graph has the fraction on the vertical axis. The steepest tangent here corresponds to the highest point on the rate graph.]

== A threshold changes the decision

Consider a different rule for a club project. Volunteers leave if too few others participate. The fraction $u$ taking part follows $u'=u(1-u)(u-0.3)$. Now the middle equilibrium $0.3$ separates two outcomes. For $0<u<0.3$ the last factor is negative, so participation dwindles toward zero. For $0.3<u<1$ all factors are positive and participation rises toward one. The direction of change near zero has reversed. A start at exactly $0.3$ stays there. A small error in measuring that start can change the long-term prediction.

#practice[
+ Sketch the phase line of $x'=x(2-x)$ on the real line. Classify both equilibria and describe the future of $x(0)=3$.
+ At time zero, 100 of 500 workshop seats are booked. Keep $r=0.5$. Find the time to reach 400 bookings.
+ Suppose the booked-to-available ratio doubles every three hours. Find $r$ and predict the fraction after six hours if the initial fraction is $1/5$.
+ For the volunteer rule, compare starts at 0.29 and 0.31. A survey reports $0.30 plus.minus 0.02$. What outcomes remain possible?
+ For $z'=(z-2)^2$, classify the behavior on each side of 2. Explain why the zero derivative of the rate function at 2 does not settle attraction.
][
+ The signs from left to right across 0 and 2 are negative, positive, negative. Zero repels and 2 attracts. Starting at 3 gives a decreasing solution bounded below by 2. Any larger limit would have a strictly negative rate, so it tends to 2.
+ The initial ratio is $1/4$ and the final ratio is $4$. Growth by a factor of 16 requires $e^(t/2)=16$, or $t=2 ln 16 approx 5.55$ hours.
+ The multiplier $e^(3r)=2$ gives $r=(ln 2)/3$ per hour. In six hours the ratio quadruples from $1/4$ to 1, corresponding to a fraction of $1/2$.
+ At $0.29$ the rate is negative, leading toward zero. At $0.31$ it is positive, leading toward one. The survey interval contains starts on both sides and the equilibrium itself. All three limiting values are possible.
+ The rate is positive on both sides. From below, the solution increases toward 2. From above, it increases away from 2. A horizontal tangent to the rate graph at a root leaves open the signs on either side. Here both arrows point right.
]

= Turning a sum into a derivative

A room temperature controller follows a target that changes through the day. The difference between target and reading determines how fast the reading moves. When the target is a general function of time, how can we separate that difference into a product of a time factor and a reading factor?

Usually we cannot. A different use of the product rule gives a method for every first-order *linear* equation
$ y'+p(t)y=q(t) $
on an interval with continuous $p$ and $q$. Linear means the unknown and its derivative appear only to the first power, multiplied by known coefficients. The term $p(t)y$ may have any continuous time dependence. Terms such as $y^2$ and $y y'$ would change the problem.

== Build a product

Suppose we multiply the whole equation by a function $mu(t)$. The left side becomes $mu y'+mu p y$. Compare this with $(mu y)'=mu y'+mu' y$. A match requires $mu'=p mu$, an equation we can separate. For initial time $a$ take
$ mu(t)=exp(integral_a^t p(s) dif s). $
This *integrating factor* is positive and $mu(a)=1$. With $y(a)=b$, the product equation integrates to
$ mu(t)y(t) = b+integral_a^t mu(s)q(s) dif s. $
Only known functions appear in the integral. Divide by $mu(t)$ to recover $y$. A nonzero constant multiple of the factor works equally well if we adjust the initial product.

#worked[A new look at the pointer][
  Write $y'=t-y$ as $y'+y=t$. Multiply by $e^t$ to get $(e^t y)'=t e^t$. Integration by parts gives
  $ integral t e^t dif t = t e^t - integral e^t dif t = (t-1)e^t + C. $
  Dividing produces $y=t-1+C e^(-t)$, the family we checked against the direction field. The apparently arbitrary shift by one came from differentiating $t$ in the product.
]

== Divide by the leading coefficient first

In $t y'+2y=t^2$, the coefficient of $y'$ matters. On the interval $t>0$, divide through by $t$ to obtain $y'+(2/t)y=t$. Use $mu=t^2$, since its logarithmic derivative $mu'/mu$ is $2/t$. Then
$ (t^2 y)'=t^3, quad y=t^2/4+C/t^2. $
With $y(1)=2$, $C=7/4$. This solution diverges as $t$ decreases to zero. The original equation at zero would require $2y(0)=0$. The choice $C=0$ gives a path $t^2/4$ that does pass through zero. A vanishing leading coefficient deserves its own check.

== How much of an early input remains?

Return to a basin with drain coefficient $k>0$ and an adjustable inflow $q(t)$. For $V'+k V=q(t)$ on $t>=0$, use $mu=e^(k t)$ and bring the final division inside the integral,
$ V(t)=V(0)e^(-k t)+integral_0^t e^(-k(t-s)) q(s) dif s. $
Each small volume $q(s) dif s$ supplied near time $s$ contributes only the fraction $e^(-k(t-s))$ at observation time $t$. The longer it has been in the basin, the smaller the retained fraction. If the pump switches to a new setting, apply the formula on each interval and carry the final volume into the next interval. Altering just the value of $q$ at the single switching instant leaves the integral unchanged.

#plate[
  #panel(49, alt: "The fraction left at minute 20 rises from about 0.14 for an addition at the start to 1 for an addition at minute 20. The two marked fractions at minutes 5 and 15 are about 0.22 and 0.61.", {
    seg((9,40),(114,40))
    seg((9,40),(9,3))
    for s in (0,5,10,15,20) {
      let x=9 + 5*s
      let y=40 - 35*calc.exp(-0.1*(20 - s))
      seg((x,40),(x,y),c:muted,dash:"dotted")
      point(x,y)
      mark(x - 1,43,str(s))
    }
    for p in (0.5,1) {mark(0.5,38.5 - 35*p,str(p))}
    trace(range(101).map(i=>(9+i,40 - 35*calc.exp(-2+i/50))))
    mark(17,6,[fraction left at minute 20])
    mark(116,43,[$s$])
  })
][For a drain coefficient of 0.1 per minute, compare equal additions made at minutes 5 and 15. The horizontal axis records the time of addition.]

#worked[Two deliveries with the same total][
  Start empty. Deliver 2 liters per minute for the first ten minutes, then turn off the pump for ten. At minute ten, constant input gives $V=20(1-e^(-1))$. During the second interval the volume decays by a factor $e^(-1)$. At minute twenty about $4.65$ liters remain.

  Reverse the schedule. Now the first interval leaves the basin empty and the second produces $20(1-e^(-1)) approx 12.64$ liters. Both schedules supply 20 liters. The later one gives the drain less time to work.
]

The same formula helps compare starting errors. With the same input but a difference $delta$ in the initial volume, the two predictions differ by $delta e^(-k t)$. A gap larger than this prediction calls for a check of the inputs and coefficients.

== A shortcut for a sequence of pump settings

During a time interval of length $h$ with constant inflow $Q$, write $S=Q/k$ for the equilibrium and $a=e^(-k h)$ for the fraction of the original gap left. Solving for the gap gives a rule that you can apply repeatedly,
$ V_"end"=S+(V_"start"-S)a=a V_"start"+(1-a)S. $
This is a weighted average. For $h>0$, its weights are positive and add to one. Every volume during that interval lies between the starting volume and the equilibrium. At a switch, $V$ is continuous because a finite pump rate cannot add a finite volume in zero time. Its slope may jump. Use the old ending volume and the new equilibrium in the next interval.

#practice[
+ Which equations are linear in $y$? For each linear one identify $p$ and $q$ after normalization on $t>0$. Use $t y'+y=cos t$, $y'+y^2=t$, and $y'-t^2 y=0$.
+ Solve $y'+3y=6$, $y(0)=5$, and check the sign of its initial slope.
+ Solve $y'+2y=e^(-2t)$, $y(0)=0$. Why would a trial particular solution $A e^(-2t)$ fail?
+ For $t y'+2y=t^2$ and $y(2)=0$, find the solution on $t>0$. Does it extend continuously to zero?
+ A basin has $k=0.1$ per minute and starts empty. Approximate a delivery as an instantaneous addition. How many liters must arrive at minute 5 to contribute exactly as much at minute 20 as 3 liters delivered at minute 15?
][
+ Dividing the first equation by $t$ gives $p=1/t$ and $q=(cos t)/t$. The square of $y$ makes the second nonlinear. The third has $p=-t^2$ and $q=0$.
+ Multiplication by $e^(3t)$ gives $(e^(3t)y)'=6e^(3t)$. Integrate to find $y=2+C e^(-3t)$. The start gives $C=3$. Its derivative at zero is $-9$, consistent with $6-3(5)$.
+ The factor $e^(2t)$ turns the right side into 1. Thus $e^(2t)y=t$ and $y=t e^(-2t)$. The suggested trial would give zero on the left for every $A$, since it solves the equation with zero input.
+ Use $y=t^2/4+C/t^2$. Then $0=1+C/4$, so $C=-4$. The term $-4/t^2$ diverges as $t$ approaches zero and prevents a continuous extension.
+ Write $A$ for the earlier amount. Equal retained volumes give $A e^(-1.5)=3e^(-0.5)$, hence $A=3e approx 8.15$ liters. The extra factor offsets ten more minutes of drainage.
]

= Hidden level curves

A small cart moves in a plane. At $(x,y)$ it must steer so that $x+y y'=0$, where $y'=(dif y)/(dif x)$. We can integrate after separation, but try reading the rule as a statement about distance. The derivative of $x^2+y^2$ along a graph is $2x+2y y'$. Our rule sets this derivative to zero. The cart traces part of a circle.

Can we recognize a conserved quantity when the terms are entangled?

== Read a total derivative

Let $F(x,y)$ be a smooth function, like a height assigned to every point on a map. The partial derivative $F_x$ measures the rate of change as $x$ increases while $y$ stays fixed. Similarly $F_y$ holds $x$ fixed. Along the path $y=y(x)$, both coordinates contribute. The chain rule gives
$ (dif)/(dif x) F(x,y(x)) = F_x + F_y y'. $
For instance $F=x^2 y+sin y$ has $F_x=2x y$ and $F_y=x^2+cos y$. The ordinary derivative along a path is their combination $2x y+(x^2+cos y)y'$.

An equation $M(x,y)+N(x,y)y'=0$ is *exact* if there is a function $F$ with $F_x=M$ and $F_y=N$. We can then write $F(x,y)=C$, a level curve. When $N$ is nonzero, the slope is $-M/N$ and the curve can locally be read as a graph over $x$.

#plate[
  #panel(62, alt: "Concentric circles of radii 1 and 2 have center (0, 0). On the larger circle a tangent slopes downward in the upper right quadrant and another is vertical at the right edge.", {
    let p(x,y)=(60 + 12*x,31 - 12*y)
    seg(p(-2.8,0),p(3.1,0))
    seg(p(0,-2.4),p(0,2.4))
    for r in (1,2) {
      trace(range(121).map(i=>{
        let a=calc.pi*i/60
        p(r*calc.cos(a),r*calc.sin(a))
      }),c:if r==1 {muted} else {accent})
    }
    let a=calc.sqrt(2)
    seg(p(a - 0.8,a+0.8),p(a+0.8,a - 0.8),c:rust,w:1.1pt)
    seg(p(2,-0.9),p(2,0.9),c:rust,w:1.1pt)
    point(..p(a,a))
    point(..p(2,0))
    mark(99,29,[$x$])
    mark(55,1,[$y$])
    mark(86,10,[slope $-1$],c:rust)
    mark(87,34,[vertical],c:rust)
    mark(6,42,[$x^2+y^2=4$])
    seg((25,43),(40,44),c:muted)
    mark(20,14,[$x^2+y^2=1$])
    seg((39,16),(50,24),c:muted)
  })
][On the outer circle, the rule gives slope $-1$ where both coordinates are $sqrt(2)$. At $(2,0)$ the tangent is vertical and the graph description ends.]

== Reconstruct the height function

If $M,N$ have continuous first partial derivatives and come from one $F$, then $M_y=N_x$ by equality of the mixed second derivatives. On an open rectangle this test also suffices. The reason is visible in a reconstruction.

Choose a fixed $x_0$ inside the rectangle and form $G(x,y)=integral_(x_0)^x M(s,y) dif s$. Any candidate $F$ must have the form $G(x,y)+g(y)$. The extra function plays the role of the constant of integration because differentiating it with respect to $x$ gives zero.

We want $g'(y)=N-G_y$. Differentiate the right side with respect to $x$. The result $N_x-M_y$ vanishes by the test. Thus $N-G_y$ depends only on $y$ on this rectangle. Integrating it supplies the missing function.

#worked[A missing term that matters][
  Consider the equation
  $ (2x y+3)+(x^2+2y)y'=0, quad y(0)=2. $
  Here $M_y=2x=N_x$. Integrate $M$ with respect to $x$, keeping $y$ fixed, to get $F=x^2 y+3x+g(y)$. Match $F_y=x^2+g'(y)$ with $N=x^2+2y$. Thus $g(y)=y^2$ up to an additive constant.

  At the starting point $F(0,2)=4$. Our path satisfies
  $ x^2 y+3x+y^2=4. $
  Differentiating this implicit equation recovers all three contributions to the original rule. Leaving out $g$ would lose the term $2y y'$.
]

== Which branch carries the cart?

For the circle $x^2+y^2=4$, a start at $(0,2)$ chooses $y=sqrt(4-x^2)$ on $-2<x<2$. At $x=2$, continuity gives a perfectly good point of the circle. Yet $x+y y'=0$ would require $2+0 y'=0$, impossible with any finite slope. Geometry lets the cart continue by turning around in $x$. Locally we could use $x=sqrt(4-y^2)$ with $y$ as the independent variable. The representation matters when reporting a solution interval.

== Why specify a rectangle?

In a region with a hole, the cross-derivative test can succeed even though a single height function is impossible. Remove the origin and take
$ M=(-y)/(x^2+y^2), quad N=x/(x^2+y^2). $
The quotient rule gives $M_y=N_x=(y^2-x^2)/(x^2+y^2)^2$. Every small rectangle that stays away from the origin passes the test.

#worked[Go once around the hole][
  Suppose a single height $F$ with these partial derivatives existed everywhere off the origin. Trace the unit circle using $x=cos t$, $y=sin t$. The chain rule would give
  $ (dif F)/(dif t)=M x'+N y'=sin^2 t+cos^2 t=1. $
  From time zero to $2pi$, the height would increase by $2pi$. But the trip ends at the very point where it began. A function must assign that point the same value both times. So a single such $F$ cannot exist on this entire region.
]

#practice[
+ Find $F_x$ and $F_y$ for $F=x y^2+e^x$. Write an ODE whose solutions follow its level curves.
+ Test $(3x^2+2y)+(2x+4y)y'=0$ for exactness and find the level through $(1,0)$.
+ A student says $y+2x y'=0$ is exact because both terms involve $x$ or $y$. Apply the test. Show that multiplying through by $y$ produces an exact equation.
+ For $y+2x y'=0$ with $y(1)=-3$, use the new level curves to solve on $x>0$. Check the original equation.
+ For the level $x^2 y+3x+y^2=4$, find the two possible values of $y$ at $x=1$. Which lies on the path starting at $(0,2)$? Explain why the branch cannot switch before 1.
][
+ Holding $y$ fixed gives $F_x=y^2+e^x$. Holding $x$ fixed gives $F_y=2x y$. The derivative along a level curve is zero, giving $y^2+e^x+2x y y'=0$.
+ The cross derivatives are both 2. Integrate $3x^2+2y$ in $x$ to get $x^3+2x y+g(y)$. Matching $2x+g'(y)$ with $2x+4y$ gives $g(y)=2y^2$. The level is $x^3+2x y+2y^2=1$.
+ We have $M_y=1$ but $N_x=2$, so the equation fails the test. Multiplying by $y$ gives $y^2+2x y y'=0$, the derivative of $x y^2$ along a path. Check the original rule wherever a multiplier vanishes, since multiplying by zero can erase a constraint.
+ The start fixes $x y^2=9$. Take the negative branch $y=-3/sqrt(x)$. Its derivative is $(3/2)x^(-3/2)$, so $y+2x y'=-3/sqrt(x)+3/sqrt(x)=0$.
+ At $x=1$ the equation is $y^2+y-1=0$, giving $(-1 plus.minus sqrt(5))/2$. On $0<=x<=1$, the discriminant $x^4+4(4-3x)$ is strictly positive, so the roots stay distinct. The larger one starts at 2. It reaches $(-1+sqrt(5))/2$.
]

= Following a dye through a tank

An exhibit uses colored water. A tank starts with 20 liters of clear water. For ten minutes, a pump adds 3 liters per minute of water containing 4 grams of dye per liter. At the same time, 2 liters per minute leave through a hose. A stirrer keeps the contents evenly mixed. Assume the tank holds at least 30 liters and the dye stays dissolved.

How much dye has gone down the hose in those ten minutes? The outgoing water starts clear and gradually darkens. Multiplying the final concentration by the total outflow would charge every liter for dye that arrived later.

#plate[
  #panel(44, alt: "The tank holds M grams in V liters. Liquid enters at 3 liters per minute carrying 4 grams per liter. It leaves at 2 liters per minute carrying M divided by V grams per liter.", {
    place(top+left,dx:39mm,dy:14mm,rect(width:46mm,height:23mm,fill:wash,stroke:none))
    trace(((39,7),(39,37),(85,37),(85,7)),c:ink,w:1pt)
    seg((39,14),(85,14),c:accent)
    trace(((4,10),(48,10),(48,20)),c:accent)
    trace(((46,17),(48,20),(50,17)),c:accent,w:1pt)
    trace(((79,32),(117,32)),c:rust)
    trace(((114,30),(117,32),(114,34)),c:rust,w:1pt)
    mark(5,2,[3 L/min],c:accent)
    mark(5,14,[4 g/L],c:accent)
    mark(50,22,[$M(t)$ grams])
    mark(49,28,[$V(t)$ liters])
    mark(91,24,[2 L/min],c:rust)
    mark(91,36,[$M\/V$ g/L],c:rust)
  })
][Label each pipe with a volume rate and a concentration. Their product is a mass rate. The outlet samples the current mixture.]

== Choose a quantity you can count

Let $V$ be the volume in liters, $M$ the dye mass in grams and $C=M/V$ the concentration. Since volume increases by 1 liter per minute, $V=20+t$ until the pump switches. Mass enters at $3 dot 4=12$ grams per minute and leaves at $2C$ grams per minute. The balance is
$ M'=12-2M/(20+t), quad M(0)=0. $

The term $2M/(20+t)$ uses the instantaneous volume. Replacing the denominator by 20 keeps the old tank size even as the water rises. Concentration itself is a ratio. Writing $C'=12-2C$ would confuse grams per minute with grams per liter per minute.

#worked[Track the mass][
  Put the equation in linear form, $M'+2M/(20+t)=12$. The factor $(20+t)^2$ makes the left side a derivative. Thus
  $ ((20+t)^2 M)'=12(20+t)^2. $
  Integrating from zero to $t$ with the initial mass zero gives
  $ (20+t)^2 M=4((20+t)^3-20^3). $
  Divide once by $(20+t)^2$ to find the mass and once more by $20+t$ to find the concentration,
  $ C(t)=4(1-(20/(20+t))^3). $
  At ten minutes the concentration is $76/27$ grams per liter. The 30 liters hold $760/9 approx 84.44$ grams. Of the 120 grams supplied, $320/9 approx 35.56$ grams have left.
]

== A second calculation as a check

The product rule applied to $M=V C$ gives $M'=V C'+V' C$. Substitute $V'=1$ and the mass balance, then solve for $C'$,
$ (20+t)C'+C=12-2C, quad C'=3(4-C)/(20+t). $
This predicts zero change if the tank already matches the incoming concentration. The concentration rises most quickly at the start. To check the exponent 3, set $D=4-C$ and separate $D'=-3D/(20+t)$. The result $D=4(20/(20+t))^3$ agrees with the mass calculation.

More generally, if inflow is $a$ and outflow is $b$ liters per minute, with incoming concentration $c$, then $V'=a-b$ and $M'=a c-b C$. Subtraction gives $V C'=a(c-C)$. Outflow removes dye and water in their current ratio. Its influence on future concentrations comes through the changing volume.

== A switch to clear water

At minute ten, replace the inflow with clear water at 2 liters per minute. The hose continues at 2 liters per minute, so the volume stays at 30 liters. The new rule is $C'=-C/15$. Start its clock at the switch,
$ C(t)=76/27 e^(-(t-10)/15), quad t>=10. $
The concentration is continuous but its slope changes sign. At what time does it first fall back to 1 gram per liter? Solving for the elapsed rinse time gives $15 ln(76/27)$ minutes. On the original clock the reading is about 25.52 minutes.

#plate[
  #panel(52, alt: "Concentration rises from zero to about 2.8 grams per liter at minute 10. It falls to one near minute 26 and continues to fall during rinsing.", {
    let p(t,c)=(11+2.65*t,43 - 13*c)
    for c in (1,2,3) {
      seg(p(0,c),p(40,c),c:rulecolor,dash:"dotted")
      mark(7,41.5 - 13*c,str(c))
    }
    seg(p(0,0),p(40,0))
    seg(p(0,0),p(0,3.18))
    for t in (0,10,20,30,40) {mark(9+2.65*t,46,str(t))}
    mark(0,0,[g/L])
    mark(97,46,[min])
    trace(range(51).map(i=>p(i/5,4*(1 - calc.pow(20/(20+i/5),3)))))
    trace(range(151).map(i=>p(10+i/5,76/27*calc.exp(-i/75))),c:rust)
    seg(p(10,0),p(10,76/27),c:muted,dash:"dotted")
    point(..p(10,76/27))
    point(..p(10+15*calc.ln(76/27),1))
    mark(43,1,[switch to clear water])
    mark(82,19,[rinsing],c:rust)
  })
][There are two times when the concentration is 1 gram per liter. The word “back” selects the falling branch.]

#practice[
+ How much dye is in the tank at minute five? How much has left by then?
+ A worker suggests $M'=12-2M/20$ during filling. At minute ten, evaluate this proposed discharge rate using the actual mass and compare with the correct discharge rate.
+ Find the first time concentration reaches 1 gram per liter during the filling stage.
+ How long after switching will 90 percent of the dye present at the switch have washed out? Compute the remaining mass.
+ In another tank, 6 liters of mixture at 5 grams per liter drain at 1 liter per minute. There is no inflow. Find $M$ and $C$ while the tank contains water. What happens to the definition of $C$ at the last instant?
][
+ At minute five the volume is 25 liters and the concentration is $4(1-(4/5)^3)=1.952$ grams per liter. The mass is $25(1.952)=48.8$ grams. The pump supplied $12(5)=60$ grams, so $11.2$ grams have left.
+ The proposed loss is $2(760/9)/20=76/9$ grams per minute. The correct loss is $2(760/9)/30=152/27$ grams per minute. Using the smaller volume overstates the loss by a factor of $3/2$.
+ Setting $4(1-(20/(20+t))^3)=1$ gives $(20/(20+t))^3=3/4$. Hence $t=20((4/3)^(1/3)-1) approx 2.01$ minutes, inside the filling interval.
+ Volume stays fixed, so mass and concentration retain the same fraction. Set $e^(-s/15)=0.1$ to obtain $s=15 ln 10 approx 34.54$ minutes after the switch. The remaining mass is $76/9$ grams.
+ With no inflow, $V C'=0$ and the concentration remains 5 grams per liter while $V=6-t>0$. Thus $M=5(6-t)$ grams. At minute six both mass and volume vanish. The quotient $M/V$ is undefined for the empty tank.
]

= Following a slope in steps

Consider a display whose reading satisfies $y'=t+y$, $y(0)=1$. You have to estimate the reading at time one using only arithmetic. A direction field suggests a construction. Draw a short tangent from the current point, move along it, then read a fresh slope from the new point. The end of each tangent becomes the start of the next.

== Euler’s method

Choose a positive step $h$. Write $t_n=n h$ and let $Y_n$ approximate $y(t_n)$. For $y'=f(t,y)$, Euler’s update is
$ Y_(n+1)=Y_n+h f(t_n,Y_n). $
Use the slope at the beginning of the step. With $h=0.5$ the first slope is $0+1=1$, giving $Y_1=1.5$. The second slope is $0.5+1.5=2$, giving $Y_2=2.5$.

We can check the calculation against a solution here. The substitution $w=y+t+1$ gives $w'=w$ and $w(0)=2$, so $y=2e^t-t-1$. At time one this is about $3.437$. Our two-step estimate falls well short.

#plate[
  #panel(58, alt: "Starting at (0, 1), Euler steps pass through (0.5, 1.5) and (1, 2.5). The exact curve ends above 3, with a widening gap.", {
    let p(t,y)=(11+99*t,49 - 17*(y - 1))
    seg(p(0,1),p(1.07,1))
    seg(p(0,1),p(0,3.65))
    for y in (1,2,3) {mark(5,47.5 - 17*(y - 1),str(y))}
    for t in (0,0.5,1) {mark(9+99*t,52,str(t))}
    mark(117,52,[$t$])
    mark(5,1,[$y$])
    trace(range(101).map(i=>p(i/100,2*calc.exp(i/100) - i/100 - 1)))
    trace((p(0,1),p(0.5,1.5),p(1,2.5)),c:rust,w:1.25pt,dash:"dashed")
    for pos in (p(0,1),p(0.5,1.5),p(1,2.5)) {point(..pos)}
    mark(81,5,[exact],c:accent)
    mark(88,35,[Euler],c:rust)
    seg(p(1,2.5),p(1,2*calc.e - 2),c:muted,dash:"dotted")
  })
][The first tangent lies below a curve whose slope is increasing. The second step begins too low and therefore also uses too small a slope.]

== Sample nearer the middle

The error in a tangent step comes from pretending the rate is constant. A rate sampled halfway through might represent the interval better. We need a prediction for the halfway value before taking that sample.

#worked[Two explicit midpoint steps][
  First predict a halfway value with a half Euler step, then use its slope over the full interval,
  $ Z=Y_n+h/2 f(t_n,Y_n), quad Y_(n+1)=Y_n+h f(t_n+h/2,Z). $
  From $(0,1)$ with $h=0.5$ we get $Z=1.25$. The midpoint slope at time $0.25$ is $1.5$, so $Y_1=1+0.5(1.5)=1.75$.

  Next $Z=1.75+0.25(0.5+1.75)=2.3125$. The new midpoint slope is $0.75+2.3125=3.0625$. Hence $Y_2=1.75+0.5(3.0625)=3.28125$. Each full step begins at $Y_n$, even after the temporary value $Z$ has been found.
]

#plate[
  #table(columns: 4,
    table.header([Step $h$], [Euler], [Midpoint], [Exact]),
    [$1/2$], [2.5000], [3.2813], [3.4366],
    [$1/4$], [2.8828], [3.3897], [3.4366],
    [$1/8$], [3.1316], [3.4237], [3.4366],
    [$1/16$], [3.2759], [3.4332], [3.4366])
][All entries estimate the same value at time one. Read down a column to see how a method responds to halving the step.]

The last two Euler errors are about $0.305$ and $0.161$. The last two midpoint errors are about $0.0129$ and $0.0034$. With sufficiently smooth equations, halving a small step typically halves the global Euler error and quarters the global midpoint error. The midpoint method uses two rate evaluations per step. A fair comparison at equal cost pairs its row with the Euler row just below it.

== How local errors accumulate

Suppose $abs(y'')<=M$ along the true path and $f$ satisfies the Lipschitz bound in $y$ with constant $L>=0$ across the region we use. In a step of length $h$ beginning on the exact path, the slope can drift by at most $M s$ after elapsed time $s$. Integrating that bound gives a one-step error of at most $M h^2/2$.

If we already have error $D_n=abs(Y_n-y(t_n))$, the slope we use may be wrong by another $L D_n$. Adding all contributions gives
$ D_(n+1)<=(1+h L)D_n+M h^2/2. $
Starting exactly, after $n$ steps we have at most $n$ such local errors, each amplified by no more than $(1+h L)^n<=e^(L t_n)$. Therefore
$ D_n <= M t_n h e^(L t_n)/2. $
For fixed final time the bound shrinks in proportion to $h$. It can be much larger than the actual error.

== A step can invent an oscillation

For $y'=-4y$ the true multiplier per step is $e^(-4h)$. Euler uses $1-4h$. At $h=0.3$ it gives $-0.2$, shrinking the magnitude while reversing the sign. At $h=0.75$ it gives $-2$, producing a growing oscillation from a decaying process. Any computed negative volume or rapidly growing oscillation deserves a check against the rate law and a repeat with smaller steps.

#practice[
+ Starting from $y(0)=1$, take two Euler steps of length $0.25$ for $y'=t+y$. Compare the result with the single half-unit step.
+ Use one explicit midpoint step of length $0.5$ for $y'=1-y^2$, $y(0)=0$. State the temporary value, slope and updated value.
+ For $y'=-k y$ with $k>0$, find the positive step sizes that make Euler values decay in magnitude. Which also preserve a positive sign for positive starts?
+ For the display example, justify $M=2e$ and $L=1$ on $0<=t<=1$. Use the bound to choose an integer number of equal Euler steps that guarantees error below $0.01$ at time one.
+ To reproduce the table efficiently, set $W_n=Y_n+t_n+1$. Show that Euler multiplies $W_n$ by $1+h$ and midpoint by $1+h+h^2/2$.
][
+ The first step gives $1+0.25(1)=1.25$. The second gives $1.25+0.25(0.25+1.25)=1.625$. The single half-unit step gives 1.5. The shorter steps update the growing slope sooner.
+ The initial slope is one. Thus $Z=0.25$, the midpoint slope is $1-0.25^2=15/16$ and the update is $0+0.5(15/16)=15/32$.
+ Decay requires $abs(1-k h)<1$, so $0<h<2/k$. Strict positivity also requires $1-k h>0$, giving $0<h<1/k$. At the endpoint $h=1/k$ the value becomes zero in one step.
+ Since $y''=2e^t$, we have $abs(y'')<=2e$. The rate $t+y$ changes by exactly the change in $y$ at fixed $t$. The final error bound is $e^2 h$. Taking $h=1/n$ requires $n>100e^2 approx 738.91$, so 739 steps suffice.
+ Euler gives $W_(n+1)=W_n+h(t_n+Y_n+1)=(1+h)W_n$. At the midpoint, $t_n+h/2+Z+1=W_n+(h/2)W_n$. The full update adds $h(1+h/2)W_n$ to $W_n$. Start at $W_0=2$, apply the chosen multiplier $1/h$ times for the listed step sizes and subtract 2 at time one.
]

= When position is only half the story

Two carts pass a painted line at the same instant. One runs left and the other runs right. A photograph gives the same position for both. To predict where they go next we need their velocities. A spring provides a simple example in which the present position determines the *change* in velocity.

== Turn a force rule into a rate rule

Measure displacement $x$ from the rest position of a horizontal spring. Choose rightward as positive. Assume a cart of mass $m>0$, negligible friction and restoring force $-k x$ with $k>0$. A positive displacement gives a leftward pull. Newton’s law gives
$ m x''=-k x, quad x''+omega^2 x=0, quad omega=sqrt(k/m). $
Here $x'$ is velocity and $x''$ is acceleration. With kilograms, meters and seconds, $k$ is measured in newtons per meter and $k/m$ in inverse seconds squared. Thus $omega$ has units of inverse seconds and $omega t$ is a phase angle in radians.

Both $cos(omega t)$ and $sin(omega t)$ differentiate twice to give $-omega^2$ times themselves. Because differentiation distributes over sums and constant multiples, any linear combination works,
$ x(t)=A cos(omega t)+B sin(omega t). $
At time zero $x(0)=A$ and $x'(0)=omega B$. The two starting measurements fix the two constants independently.

#worked[A moving start][
  Take $m=2$ kilograms, $k=18$ newtons per meter. Then $omega=3$. Let the cart begin 4 centimeters to the right and travel left at 9 centimeters per second. In centimeters its displacement is
  $ x(t)=4 cos(3t)-3 sin(3t). $
  Differentiating gives $x'=-12 sin(3t)-9 cos(3t)$. At zero the velocity is $-9$, as required. The first crossing of the painted rest line occurs when $tan(3t)=4/3$ in the first quadrant, at $t=arctan(4/3)/3 approx 0.309$ seconds.
]

== A circle behind the motion

Write $R=sqrt(A^2+B^2)$. For $R>0$ choose an angle $phi$ so that $A=R cos phi$ and $B=R sin phi$. The angle subtraction identity gives $x=R cos(omega t-phi)$. The maximum displacement from rest is $R$, the *amplitude*. A complete cycle takes $T=2pi/omega$ seconds. The frequency in cycles per second is $1/T$.

For the moving start the amplitude is $5$ centimeters even though the cart starts only $4$ centimeters from rest. To see the extra centimeter geometrically, plot the state $(x,x'/omega)$. The second coordinate also has units of length.

#plate[
  #panel(60, alt: "With displacement horizontal and velocity divided by omega vertical, the state (4, minus 3) lies on the lower right arc of the circle centered at zero.", {
    let p(x,v)=(32+4.5*x,29 - 4.5*v)
    seg(p(-6,0),p(6,0))
    seg(p(0,-5.8),p(0,5.8))
    trace(range(121).map(j=>{
      let a=j*calc.pi/60
      p(5*calc.cos(a),5*calc.sin(a))
    }))
    seg(p(4,0),p(4,-3),c:muted,dash:"dotted")
    seg(p(0,-3),p(4,-3),c:muted,dash:"dotted")
    seg(p(0,0),p(4,-3),c:rust,w:1pt)
    point(..p(4,-3))
    mark(51,43,[$(4,-3)$],c:rust)
    mark(58,24,[$x$])
    mark(19,0,[$x'\/omega$])
    mark(26,42,[$-3$])
    mark(48,24,[$4$])
    mark(38,36,[$5$],c:rust)
    trace(((29,4),(33,6.5),(29,9)),c:accent,w:1pt)
    mark(72,7,[right turning point])
    mark(72,13,[$x=5, quad x'=0$],c:accent)
    mark(72,26,[moving left fastest])
    mark(72,32,[$x=0, quad x'=-15$],c:accent)
    mark(72,45,[left turning point])
    mark(72,51,[$x=-5, quad x'=0$],c:accent)
  })
][The state travels clockwise. At the rightmost point, acceleration is negative, so velocity begins to decrease. The radius is fixed at 5 centimeters.]

== Why these are all the motions

Multiply the spring equation by $x'$. The product $m x' x''+k x x'$ is a derivative. Its antiderivative is the sum of kinetic energy and stored spring energy,
$ E=1/2 m(x')^2+1/2 k x^2, quad E'=0. $
In the absence of friction or external work, energy stays fixed. At a turning point all energy is stored in the spring. At $x=0$ all energy is kinetic. Dividing the energy equation by $k/2$ yields the circle equation $x^2+(x'/omega)^2=2E/k$.

Suppose two solutions share the same initial position and velocity. Subtract them to get a difference $z$ satisfying $m z''+k z=0$ with $z(0)=z'(0)=0$. Its energy starts at zero and stays zero. Both terms are nonnegative, so $z=0$ at every time. The sine and cosine formula supplies a solution for any two starting values, and this argument proves uniqueness.

#worked[Read a speed without finding the time][
  When the moving cart is 3 centimeters from rest, $x^2=9$. The circle gives $(x'/3)^2=25-9=16$. The speed is therefore $12$ centimeters per second. Either direction is possible. The energy equation alone does not specify which passage through that position we are observing.
]

== Read a time graph and a state graph together

Start a new trial at the right turning point with $x(0)=5$ centimeters and zero velocity. Keep $omega=3$. At a quarter period the cart has traveled to the rest line. Its state has traversed a quarter of the circle, down to $(0,-5)$. The time graph makes the same statement in two traces.

#plate[
  #panel(57, alt: "At successive quarter periods the displacements are 5, 0, minus 5, 0 and 5. The corresponding scaled velocities are 0, minus 5, 0, 5 and 0.", {
    let q(t,u)=(11+102*t,26 - 3.8*u)
    seg(q(0,0),q(1.02,0))
    seg(q(0,-5.6),q(0,5.8))
    for (j,s) in ((0,[$0$]),(1,[$T\/4$]),(2,[$T\/2$]),(3,[$3T\/4$]),(4,[$T$])) {
      seg(q(j/4,-5),q(j/4,5),c:rulecolor,dash:"dotted")
      mark(9+25.5*j,49,s)
    }
    for u in (-5,5) {mark(3,24.5 - 3.8*u,str(u))}
    trace(range(161).map(i=>q(i/160,5*calc.cos(i*calc.pi/80))))
    trace(range(161).map(i=>q(i/160,-5*calc.sin(i*calc.pi/80))),c:rust,dash:"dashed",w:1.15pt)
    point(..q(0.25,-5))
    mark(17,1,[$x$],c:accent)
    mark(78,0,[$x'\/3$],c:rust)
    mark(117,24,[$t$])
  })
][Solid displacement and dashed scaled velocity over one period. Read each vertical pair of values as a point on the circle.]

At half a period the displacement is $-5$ and the velocity is zero. The same zero velocity occurred at the start with the opposite displacement. Reading both traces distinguishes the two turning points.

#practice[
+ Solve $x''+16x=0$ with $x(0)=-2$, $x'(0)=12$. Give its amplitude and period.
+ The mass in the worked example is quadrupled with the same spring. What happens to angular frequency and period? Explain using the equation.
+ Convert the original moving start to meters and find the total energy in joules. Use it to verify the highest speed.
+ Two carts use the same $m$ and $k$. Their paths are $x_1$ and $x_2$. Show that the average displacement also satisfies the spring equation. Which initial data does it have?
+ A cart has $x(0)=x(t_1)=0$, where the elapsed time is half a period, $t_1=pi/omega$. Do these two measurements determine a unique motion? Compare with specifying $x(0)$ and $x'(0)$.
][
+ The angular frequency is 4. The constants are $A=-2$ and $B=12/4=3$, giving $x=-2cos(4t)+3sin(4t)$. The amplitude is $sqrt(13)$ and the period $2pi/4=pi/2$.
+ Replacing $m$ by $4m$ gives $sqrt(k/(4m))=omega/2$. One cycle now takes twice as long, since the phase accumulates at half the old rate.
+ The start is $x=0.04$, $x'=-0.09$ in meter units. Energy is $(2/2)(0.09)^2+(18/2)(0.04)^2=0.0225$ joule. At the rest line $m v^2/2=E$, so $abs(v)=0.15$ meter per second, or 15 centimeters per second.
+ For $u=(x_1+x_2)/2$, the expression $m u''+k u$ is the average of $m x''_1+k x_1$ and $m x''_2+k x_2$, hence zero. Both the starting position and the starting velocity are the averages of the respective starting values.
+ The first condition forces $A=0$. The second reads $B sin pi=0$ for every $B$. Any initial velocity is possible. Giving $x'(0)$ would fix $B=(x'(0))/omega$ and select one path.
]

= A spring that settles

Attach a damper to the cart. It exerts a force opposite to velocity, of magnitude $c abs(x')$ with $c>0$. The equation becomes
$ m x''+c x'+k x=0. $
The damper changes the energy calculation. Multiply by $x'$ and use the same energy $E$ as before. This time $E'=-c(x')^2<=0$. The damper extracts energy whenever the cart moves. Does that guarantee a smooth return without crossing the rest line?

== Remove a first derivative

Divide by $m$ and write $2 gamma=c/m$ and $omega_0^2=k/m$. We seek a factor that accounts for the decay. Substituting $x=e^(-gamma t)u$ gives
$ x'=e^(-gamma t)(u'-gamma u), $
$ x''=e^(-gamma t)(u''-2gamma u'+gamma^2 u). $
In $x''+2gamma x'+omega_0^2 x$ the terms in $u'$ cancel. Divide out the positive exponential and obtain
$ u''+(omega_0^2-gamma^2)u=0. $
The sign of one number now distinguishes three types of response. A convenient check for every case is $u(0)=x(0)$ and $u'(0)=x'(0)+gamma x(0)$.

== A positive coefficient gives oscillation

For $0<gamma<omega_0$, put $beta=sqrt(omega_0^2-gamma^2)$. The transformed equation is the undamped oscillator, so
$ x=e^(-gamma t)(A cos(beta t)+B sin(beta t)). $
This is *underdamping*. The oscillation takes longer than it did without the damper because $beta<omega_0$. Its displacement stays between the shrinking envelopes $plus.minus sqrt(A^2+B^2)e^(-gamma t)$.

#worked[Find the first return to the line][
  For $x''+2x'+5x=0$, $x(0)=2$ and $x'(0)=-2$, we have $gamma=1$ and $beta=2$. The transformed start is $u(0)=2$, $u'(0)=-2+2=0$. Thus $x=2e^(-t)cos(2t)$. The exponential stays positive. The first zero occurs when $2t=pi/2$, giving $t=pi/4$.
]

== The threshold and beyond it

At $gamma=omega_0$ the equation becomes $u''=0$, so $u=A+B t$. This is *critical damping*, with
$ x=(A+B t)e^(-gamma t). $
The second independent term $t e^(-gamma t)$ is essential. With just a multiple of the exponential we could fit the position or the velocity, but we could not choose both independently.

When $gamma>omega_0$, set $a=sqrt(gamma^2-omega_0^2)$. Now $u''=a^2u$. To solve it, let $v=u'-a u$. Then $v'=-a v$ and $v=C e^(-a t)$. Multiply $u'-a u=C e^(-a t)$ by $e^(-a t)$ and integrate to obtain $u=A e^(a t)+B e^(-a t)$. Thus in *overdamping*,
$ x=A e^((-gamma+a)t)+B e^((-gamma-a)t). $
Both exponents have negative rates since $a<gamma$. Increasing the damping can make the slower decay very slow. Indeed $gamma-a=omega_0^2/(gamma+a)$ becomes small for large $gamma$.

#plate[
  #panel(63, alt: "Only the underdamped curve crosses zero. The critically damped curve stays below the overdamped curve as both approach zero.", {
    let p(t,x)=(11+21*t,37 - 31*x)
    seg(p(0,0),p(5.08,0))
    seg(p(0,-0.57),p(0,1.08))
    for i in (0,1,2,3,4,5) {
      seg(p(i,-0.53),p(i,1),c:rulecolor,dash:"dotted")
      mark(10 + 21*i,56,str(i))
    }
    mark(5,4.5,[$1$])
    mark(5,35.5,[$0$])
    mark(0,51,[$-0.5$])
    mark(118,56,[$t$])
    let b=calc.sqrt(3.75)
    trace(range(201).map(j=>{
      let t=j/40
      p(t,calc.exp(-t/2)*(calc.cos(b*t)+0.5/b*calc.sin(b*t)))
    }))
    trace(range(201).map(j=>{
      let t=j/40
      p(t,(1+2*t)*calc.exp(-2*t))
    }),c:rust,dash:"dashed",w:1.2pt)
    trace(range(201).map(j=>{
      let t=j/40
      p(t,(4*calc.exp(-t) - calc.exp(-4*t))/3)
    }),c:muted,dash:"dotted",w:1.5pt)
    mark(60,4,[solid   underdamped],c:accent)
    mark(60,11,[dashed   critical],c:rust)
    mark(60,18,[dotted   overdamped],c:muted)
  })
][Three carts start at rest one unit to the right, all with $omega_0=2$. The values of $gamma$ are 0.5, 2 and 2.5. Compare the positions after two seconds.]

== A second way to recognize the cases

With constant coefficients, try $x=e^(r t)$ directly. Substitution gives the *characteristic equation* $r^2+2gamma r+omega_0^2=0$. Its roots are $-gamma plus.minus sqrt(gamma^2-omega_0^2)$. Distinct real roots give the two overdamped rates. A repeated root marks the critical case. If the square root has a negative argument, the real sine and cosine formula comes from the transformed equation above.

== Measuring damping with a stopwatch

In the underdamped formula, the trigonometric factor repeats after $T=2pi/beta$. The exponential then shrinks by a fixed multiplier. Consequently $x(t+T)=e^(-gamma T)x(t)$ and the same relation holds for velocity. Successive positive peaks occur one such period apart.

Suppose the first two positive peaks are 8 and 4 centimeters, four seconds apart. Then $e^(-4gamma)=1/2$, so $gamma=(ln 2)/4$ per second. The observed angular frequency is $beta=2pi/4=pi/2$. Reconstruct the undamped angular frequency as $sqrt(beta^2+gamma^2)$. A third peak eight seconds after the first should be 2 centimeters. That prediction lets you test the model with a measurement you did not use to choose the parameters.

#worked[Can a critically damped cart cross zero?][
  For $x''+4x'+4x=0$, $x(0)=1$ and $x'(0)=-5$, the repeated rate is $-2$. Use $x=(1+B t)e^(-2t)$. At zero the derivative is $B-2=-5$, giving $B=-3$. This cart crosses once at $t=1/3$. The factor $1-3t$ cannot vanish a second time. Critical damping prevents recurring oscillation, even with an initial push strong enough for one crossing.
]

#practice[
+ Classify $x''+6x'+13x=0$. Find the decay rate of the envelope and the angular frequency of oscillation.
+ Solve $x''+5x'+4x=0$ with $x(0)=1$, $x'(0)=0$. Identify its slowest term.
+ For $x''+4x'+4x=0$ with $x(0)=1$, find all initial velocities that lead to a future zero.
+ A motion has $m=2$, $c=3$, $k=7$ and current velocity $-4$ in meter units. Find the current rate of change of energy. Would reversing the velocity change that rate?
+ In the graph, evaluate the critical and overdamped positions at time two. Which is closer to the line? Derive the critical formula from the stated start.
][
+ We have $gamma=3$ and $omega_0^2=13$. Since $13-9=4>0$, the response is underdamped. Its envelope has the factor $e^(-3t)$ and the angular frequency is 2.
+ The roots are $-1,-4$, giving $A e^(-t)+B e^(-4t)$. The data require $A+B=1$ and $-A-4B=0$. Thus $x=(4e^(-t)-e^(-4t))/3$. The term $(4/3)e^(-t)$ decays more slowly.
+ With initial velocity $v$, the solution is $(1+(v+2)t)e^(-2t)$. A positive root of the linear factor exists precisely when $v+2<0$, or $v< -2$.
+ The rate is $-c(x')^2=-3(16)=-48$ joules per second. Reversing velocity leaves its square unchanged.
+ Critical damping gives $(1+B t)e^(-2t)$ and zero initial velocity forces $B=2$. At time two the value is $5e^(-4) approx 0.0916$. The overdamped solution from the second problem gives $(4e^(-2)-e^(-8))/3 approx 0.1803$. The critical cart is closer.
]

= Pushing in rhythm

A motor pushes a cart alternately right and left. The average force over a cycle is zero. Yet if the cart happens to move right during a rightward push and left during a leftward push, the motor adds energy in both halves. How does the timing enter the equation?

Let the force be $F cos(Omega t)$, with $F>0$ and driving angular frequency $Omega>0$. The equation and energy rate are
$ m x''+c x'+k x=F cos(Omega t), $
$ E'=F x' cos(Omega t)-c(x')^2. $
The first term in $E'$ involves a product. Its average depends on the relative timing of force and velocity.

== One response plus a free motion

Write $L[x]=m x''+c x'+k x$. This operation is linear, so $L[x_1+x_2]=L[x_1]+L[x_2]$. If $x_p$ is any *particular solution* with the required input and $x_h$ is any *homogeneous solution* with zero input, their sum has the required input. Conversely every solution differs from $x_p$ by a homogeneous solution. Use the free motion to fit initial conditions.

#worked[A drive below the natural frequency][
  Solve $x''+9x=5cos(2t)$ from rest at the origin. A trial $x_p=A cos(2t)$ gives $(-4+9)A cos(2t)$ on the left, so $A=1$. Add $B cos(3t)+C sin(3t)$.

  At zero we need $1+B=0$ and $3C=0$. The result is $x=cos(2t)-cos(3t)$. Two distinct frequencies remain in the motion because no damping removes the free part.
]

== Resonance

Now drive the same cart with $6cos(3t)$. A trial multiple of $cos(3t)$ disappears when we apply $L$, just as the repeated exponential did in a first-order problem. Multiplying by time creates new terms when we differentiate. Let $u=t sin(3t)$. Then
$ u'=sin(3t)+3t cos(3t), $
$ u''=6cos(3t)-9t sin(3t). $
So $u''+9u=6cos(3t)$. Also $u(0)=u'(0)=0$, giving the desired start. The envelope grows in proportion to time. This is *resonance* in the ideal undamped model.

#plate[
  #panel(63, alt: "A wave grows between the lines x equals t and x equals minus t. Its third trough approaches minus 6 just before time 6.", {
    let p(t,y)=(9+16.5*t,30 - 4*y)
    seg(p(0,0),p(6.6,0))
    seg(p(0,-6.5),p(0,6.5))
    for t in (0,2,4,6) {
      seg(p(t,-6.3),p(t,6.3),c:rulecolor,dash:"dotted")
      mark(8+16.5*t,57,str(t))
    }
    for y in (-6,6) {mark(1,28.5 - 4*y,str(y))}
    seg(p(0,0),p(6.4,6.4),c:rust,dash:"dashed",w:1pt)
    seg(p(0,0),p(6.4,-6.4),c:rust,dash:"dashed",w:1pt)
    trace(range(321).map(i=>p(i/50,i/50*calc.sin(3*i/50))))
    mark(48,8,[$x=t$],c:rust)
    mark(48,49,[$x=-t$],c:rust)
    mark(117,57,[$t$])
  })
][The resonant motion $t sin(3t)$ touches its expanding envelopes whenever the sine is $1$ or $-1$. The cart starts at the origin with zero velocity and positive acceleration.]

At the end of $n$ complete driving cycles, $t=2pi n/3$. Then $x=0$ and $x'=3t$. For unit mass, the energy is $9t^2/2$ at those instants. A zero average force has supplied a growing amount of work.

== What damping changes

For $c>0$, the free part decays. The surviving oscillation can lag behind the motor, so try both components,
$ x_p=A cos(Omega t)+B sin(Omega t). $
Put $D=k-m Omega^2$ and $H=c Omega$. Matching cosine and sine coefficients gives
$ D A+H B=F, quad -H A+D B=0. $
Multiply the first equation by $D$ and subtract $H$ times the second to find $A$. A similar combination gives $B$. Thus
$ A=(F D)/(D^2+H^2), quad B=(F H)/(D^2+H^2). $
The amplitude $sqrt(A^2+B^2)=F/sqrt(D^2+H^2)$ stays finite. At $Omega=sqrt(k/m)$, the spring and acceleration contributions cancel in the cosine coefficient and the damping term carries the response.

#worked[Starting a damped motor][
  Take $x''+2x'+9x=6cos(3t)$. Here $D=0$ and $H=6$, so $A=0$, $B=1$. The surviving motion is $sin(3t)$. Its velocity $3cos(3t)$ follows the force exactly in phase.

  Starting at rest at the origin requires a free part with position zero and velocity $-3$. From the underdamped formula this is $-(3/sqrt(8)) e^(-t)sin(sqrt(8)t)$. Adding it to the surviving motion gives the full solution. The initial cancellation gradually disappears.
]

The largest displacement amplitude need not occur exactly at $sqrt(k/m)$. The damping term $c Omega$ also varies when we turn the motor faster. The last problem asks you to locate the peak.

#plate[
  #panel(49, alt: "Amplitude rises from about two thirds to just over one, falls to one at motor frequency 3 and drops below one half before 5.", {
    let p(u,r)=(11+17*u,39 - 29*r)
    seg(p(0,0),p(6.2,0))
    seg(p(0,0),p(0,1.21))
    for i in range(7) {mark(10+17*i,42,str(i))}
    for r in (0.5,1) {
      seg(p(0,r),p(6,r),c:rulecolor,dash:"dotted")
      mark(3,37.5 - 29*r,str(r))
    }
    trace(range(181).map(i=>{
      let u=i/30
      p(u,6/calc.sqrt(calc.pow(9 - u*u,2)+4*u*u))
    }))
    point(..p(calc.sqrt(7),6/calc.sqrt(32)))
    point(..p(3,1))
    mark(59,1,[peak])
    mark(84,17,[amplitude],c:accent)
    mark(117,42,[$Omega$])
  })
][Each horizontal coordinate represents a different motor setting. The surviving displacement amplitude peaks just to the left of 3.]

#practice[
+ Find the solution of $x''+4x=3cos t$ with $x(0)=x'(0)=0$. Verify it by substitution.
+ For $omega>0$, differentiate $t sin(omega t)$ twice. Use the result to solve $x''+omega^2 x=F cos(omega t)$ from rest at zero.
+ With $m=1$, $k=9$, $c=2$ and $F=6$, find the surviving cosine and sine coefficients at $Omega=2$. Give the amplitude.
+ In the damped motor example, find the power supplied by the motor and the power lost to damping in the surviving motion. Check the energy balance at each instant.
+ For the same motor, let $z=Omega^2$. Minimize $(9-z)^2+4z$ over $z>=0$. Compare the peak amplitude with the amplitude at $Omega=3$.
][
+ A particular solution is $cos t$ because $-1+4=3$. The free part $-cos(2t)$ cancels its initial value and both derivatives start at zero. Applying the operator to $cos t-cos(2t)$ gives $3cos t+0$.
+ For $u=t sin(omega t)$, $u'=sin(omega t)+omega t cos(omega t)$ and $u''=2omega cos(omega t)-omega^2 t sin(omega t)$. Thus $x=F t sin(omega t)/(2omega)$ supplies the input and both starting values vanish.
+ Use $D=9-4=5$ and $H=2(2)=4$. Then $A=30/41$, $B=24/41$ and the amplitude is $6/sqrt(41) approx 0.937$.
+ The velocity is $3cos(3t)$. Input power is $6cos(3t) dot 3cos(3t)=18cos^2(3t)$. Loss is $2(3cos(3t))^2$, equal at every moment. The energy of this particular motion stays constant.
+ Completing the square gives $(z-7)^2+32$, minimized at $z=7$. Thus the largest amplitude is $6/sqrt(32) approx 1.061$ at $Omega=sqrt(7)$. At $Omega=3$ the amplitude is 1. The peak shifts slightly below the undamped natural frequency.
]

= Two tanks, two simpler motions

Two 10-liter tanks circulate water. A pump sends 1 liter per minute from the first tank to the second and another sends the same amount back. Each tank is stirred. At time zero, the first holds 8 grams of dye and the second holds 2 grams. Nobody adds or removes dye. When will the two concentrations agree?

== A system keeps both readings

Let $x$ and $y$ be the masses in grams. The first tank sends dye at the current rate $x/10$ grams per minute and receives it at rate $y/10$. The second has the opposite balance. Hence
$ x'=-0.1x+0.1y, quad y'=0.1x-0.1y. $
Neither equation by itself determines its own next rate. The pair does. One can record the coefficients in a matrix,
$ vec(x',y')=mat(-0.1,0.1;0.1,-0.1) vec(x,y). $
Each row multiplies the state entries and adds the products. Reading the first row returns the first balance equation.

== Search for quantities that evolve alone

Add the equations. Every transfer appears once with each sign, so $S=x+y$ satisfies $S'=0$. Now subtract them. The difference $D=x-y$ satisfies $D'=-0.2D$. We have exchanged two coupled equations for two familiar independent ones.

#worked[Recover the individual masses][
  The start gives $S(0)=10$ and $D(0)=6$. Hence $S=10$ and $D=6e^(-0.2t)$. Solve $x+y=S$ and $x-y=D$ to obtain
  $ x=5+3e^(-0.2t), quad y=5-3e^(-0.2t). $
  Both masses approach 5 grams, but their difference is positive at every finite time. A sensor that reports concentrations to limited precision could show agreement long before the mathematical limit.
]

#plate[
  #panel(65, alt: "Three descending segments cross the diagonal at (3, 3), (5, 5) and (7, 7). The marked initial masses of 8 and 2 grams approach 5 grams each.", {
    let p(x,y)=(11+5*x,56 - 5*y)
    seg(p(0,0),p(10.7,0))
    seg(p(0,0),p(0,10.7))
    for z in (0,5,10) {
      mark(9+5*z,59,str(z))
      mark(4,54.5 - 5*z,str(z))
    }
    seg(p(0,0),p(10,10),c:muted,dash:"dashed")
    for s in (6,10,14) {
      let lo=calc.max(0,s - 10)
      let hi=calc.min(10,s)
      seg(p(lo,hi),p(hi,lo),c:accent,w:1.1pt)
      for d in (-1,1) {
        let x=s/2+1.65*d
        let y=s/2 - 1.65*d
        trace((p(x,y - 0.8*d),p(x,y),p(x+0.8*d,y)),c:accent,w:1pt)
      }
      point(..p(s/2,s/2),c:accent)
    }
    point(..p(8,2))
    mark(65,4,[same concentration])
    seg((60,7),(64,6),c:muted)
    mark(72,20,[total 14 g])
    seg(p(9,5),(70,21),c:muted)
    mark(72,30,[total 10 g])
    seg(p(7,3),(70,31),c:muted)
    mark(72,44,[start $(8,2)$],c:rust)
    seg(p(8,2),(70,45),c:rust)
    mark(67,55,[$x$])
    mark(5,1,[$y$])
  })
][Every point is a pair of masses, in grams. Each solid segment has a fixed total. The arrows point toward its intersection with the dashed line $x=y$.]

== The geometry of two modes

The state can be decomposed into two directions,
$ vec(x,y)=5 vec(1,1)+3e^(-0.2t) vec(1,-1). $
The equal part persists. The unequal part fades. Multiplying $(1,1)$ by the coefficient matrix gives zero. Multiplying $(1,-1)$ gives $-0.2(1,-1)$. Each direction evolves without turning into the other.

#idea[An eigenvector gives a solution][
  If a constant matrix $A$ takes a nonzero column $v$ to $lambda v$, call $v$ an eigenvector and $lambda$ its eigenvalue. Then $X=e^(lambda t)v$ solves $X'=A X$, since both sides equal $lambda e^(lambda t)v$. If the eigenvectors form a basis, their solutions can be combined to fit any initial state.
]

#worked[One direction grows][
  Consider $u'=v$, $v'=u$. The directions $(1,1)$ and $(1,-1)$ now have eigenvalues 1 and $-1$, respectively. Starting at $(2,0)$ gives one copy of each. The result is $u=e^t+e^(-t)$ and $v=e^t-e^(-t)$. Differentiating swaps the two functions.

  A start exactly on $v=-u$ has no growing part. A tiny change that introduces a component along $(1,1)$ eventually dominates. The same addition and subtraction that solved the tanks now reveals sensitivity to starting data.
]

== Change the tank sizes

Suppose the second tank holds 20 liters while the first still holds 10. With the same flow rates, the first balance becomes $x'=-x/10+y/20$ and the second still gives $y'=-x'$. Mass conservation survives, but equal masses would give different concentrations. At equilibrium $x/10=y/20$, so the second tank holds twice the mass. If the total is 10 grams, the limiting masses are $10/3$ and $20/3$ grams. Substitution of $y=10-x$ turns the first equation into a single linear equation you can solve.

#worked[Use concentration as the difference][
  Suppose the first and second tanks have volumes $V_1$ and $V_2$, with a common transfer rate $q$. Denote their concentrations by $C_1$ and $C_2$. Divide each mass balance by its fixed volume,
  $ C'_1=frac(q,V_1)(C_2-C_1), quad C'_2=frac(q,V_2)(C_1-C_2). $
  Subtract to see that the concentration gap decays with rate $q(1/V_1+1/V_2)$. Together with total mass $V_1 C_1+V_2 C_2$, this gap determines both concentrations. Increasing either tank size while holding flow fixed slows the decay. In the unequal example the rate is $1/10+1/20=3/20$ per minute.
]

#practice[
+ In the equal tanks, when does the concentration difference first fall to 0.1 gram per liter?
+ With equal tanks and initial masses 7 and 7, predict both masses at all times. Explain how exchange can continue while both derivatives vanish.
+ Solve the unequal tank problem for the original masses 8 and 2. Check that the limiting concentrations agree.
+ For $x'=-3x+y$ and $y'=x-3y$, find equations for $S=x+y$ and $D=x-y$. Solve for $x,y$ with start $(4,0)$.
+ Turn $x''+2x'+5x=0$ into a first-order system by setting $v=x'$. Give the matrix and the direction of motion in the $(x,v)$ plane at $(1,0)$.
][
+ The concentration difference is $(x-y)/10=0.6e^(-0.2t)$. Setting it equal to $0.1$ yields $t=5 ln 6 approx 8.96$ minutes.
+ Here $D(0)=0$ so $D$ stays zero. The total stays 14 and each mass stays 7 grams. Each outgoing transfer carries exactly as much dye as the incoming transfer at that instant.
+ Use $x'=1/2-(3/20)x$. The gap from $10/3$ decays at rate $3/20$. Thus $x=10/3+(14/3)e^(-3t/20)$ and $y=20/3-(14/3)e^(-3t/20)$. The limiting concentrations are $(10/3)/10=(20/3)/20=1/3$ gram per liter.
+ Addition gives $S'=-2S$ and subtraction $D'=-4D$. Both start at 4, so $x=2e^(-2t)+2e^(-4t)$ and $y=2e^(-2t)-2e^(-4t)$. Their sum and difference reproduce the two independent modes.
+ The equations $x'=v$, $v'=-5x-2v$ have matrix $mat(0,1;-5,-2)$. At $(1,0)$ the derivative pair is $(0,-5)$, pointing straight down. The cart is momentarily at rest and accelerating left.
]

= A motor that starts late

A motor delivers a constant unit push, starting exactly two seconds after a timer begins. We could solve separately on each time interval. For a long sequence of switches it is convenient to have an algebra of delays. The *Laplace transform* gives one by recording many weighted totals of the same motion.

== A family of weighted areas

For a function $y$ defined from time zero onward, define
$ Y(s)=cal(L){y}(s)=integral_0^infinity e^(-s t)y(t) dif t. $
Read this integral as the limit of integrals up to a finite time $R$ as $R$ tends to infinity. We use real $s$ large enough for the integral to converge. Larger $s$ gives less weight to late events. With time in seconds, $s$ is in inverse seconds. For $y=1$ and $s>0$, integrating the exponential gives $Y(s)=1/s$. Replacing 1 by $e^(a t)$ gives $1/(s-a)$ for $s>a$.

This transformation is linear because integration is linear. It also turns differentiation into an algebraic operation. Integrate by parts, first up to time $R$,
$ integral_0^R e^(-s t)y'(t) dif t = [e^(-s t)y(t)]_0^R +s integral_0^R e^(-s t)y(t) dif t. $
Suppose the function and derivatives used here are piecewise smooth and grow no faster than a constant times an exponential. Take $s$ larger than that growth rate. The upper endpoint term tends to zero. For continuous $y$, interior boundary terms cancel. Applying the rule again when $y'$ is also continuous gives
$ cal(L){y'}=s Y-y(0), $
$ cal(L){y''}=s^2 Y-s y(0)-y'(0). $
Starting data appear inside the transformed equation. At a switching time we use the differential equation on each open interval and match the continuous quantities.

#worked[Build two entries for a transform table][
  The function $y=cos(omega t)$ obeys $y''+omega^2 y=0$ with $y(0)=1$, $y'(0)=0$. Transforming gives $(s^2+omega^2)Y=s$. For $y=sin(omega t)$ the starting values are 0 and $omega$, so the right side becomes $omega$.

  Thus $s/(s^2+omega^2)$ comes from the cosine and $omega/(s^2+omega^2)$ comes from the sine. Recognizing these forms lets us return to the time variable.
]

== A delay becomes a factor

Write $H_a (t)$ for a unit step, zero for $t<a$ and one for $t>=a$, with $a>=0$. A delayed copy of $g$ is zero until $a$ and then follows $g(t-a)$. If $G$ is the transform of $g$, the substitution $u=t-a$ gives
$ integral_a^infinity e^(-s t)g(t-a) dif t = e^(-a s) integral_0^infinity e^(-s u)g(u) dif u. $
The factor $e^(-a s)$ records the delay. In particular the transform of $H_a$ is $e^(-a s)/s$.

#worked[Switch on the push][
  Solve $x''+4x=H_2 (t)$ from rest at zero. With $X$ the transform of $x$, we obtain
  $ (s^2+4)X=e^(-2s)/s, $
  $ X=e^(-2s)/4 (1/s - s/(s^2+4)). $
  To check the second line, put the fractions over a common denominator. The numerator becomes 4.

  The expression in parentheses comes from $1-cos(2t)$. Delay the whole response by two seconds,
  $ x(t)=cases(0 & quad t<2, (1-cos(2(t-2)))/4 & quad t>=2). $
  Check directly. Both position and velocity are zero at the switch. Afterward $x''=cos(2(t-2))$, so $x''+4x=1$. The check verifies the solution without requiring a general inversion theorem.
]

== A pulse is the difference of two steps

Switch off after a duration $d$. The input $H_2-H_(2+d)$ has a positive jump and then a negative jump. By linearity, subtract a second copy of the step response delayed by another $d$. After switch-off the two constant parts cancel. The phase difference between the cosines determines how much motion remains.

#plate[
  #panel(61, alt: "Both motors switch on at time 2. A pulse lasting pi gives one rounded hump and a flat tail. One lasting pi over two ends at the crest of an oscillation.", {
    let x(t)=8+13*t
    let r(t)=if t < 0 {0} else {(1 - calc.cos(2*t))/4}
    for (offset,d) in ((14,calc.pi),(45,calc.pi/2)) {
      seg((8,offset),(114,offset))
      let a=x(2)
      let b=x(2+d)
      seg((a,offset - 11),(a,offset+9),c:rulecolor,dash:"dotted")
      seg((b,offset - 11),(b,offset+9),c:rulecolor,dash:"dotted")
      trace(((8,offset),(a,offset),(a,offset - 11),(b,offset - 11),(b,offset),(112,offset)),c:rust,dash:"dashed",w:1pt)
      trace(range(401).map(i=>{
        let t=i/50
        (x(t),offset - 18*(r(t - 2) - r(t - 2 - d)))
      }))
    }
    mark(80,3,[$d=pi$])
    mark(80,29,[$d=pi\/2$])
    for i in (0,2,4,6,8) {mark(x(i) - 1,56,str(i))}
    mark(117,56,[$t$])
  })
][The dashed line shows when the motor is on, using a separate vertical scale. The solid line is displacement. A full-period pulse leaves the cart still. A half-period pulse leaves it moving through repeated cycles.]

#practice[
+ Find the transform of $3-2e^(-5t)$. State a range of real $s$ for which both defining integrals converge.
+ Transform $y'+2y=0$, $y(0)=4$, and recover the familiar solution.
+ Find a continuous signal whose transform is $e^(-3s) 2/(s^2+4)$. Would changing its value only at time 3 affect the transform?
+ For the motor pulse of duration $pi$, show algebraically that the cart stays still after switch-off.
+ For duration $pi/2$, find displacement and velocity at switch-off, then solve the free motion using elapsed time since switch-off. What is its amplitude?
][
+ Linear combination of the two basic transforms gives $3/s-2/(s+5)$. Both converge for $s>0$.
+ The derivative rule gives $s Y-4+2Y=0$, hence $Y=4/(s+2)$. The exponential transform identifies $y=4e^(-2t)$, which starts at 4 and has derivative $-2y$.
+ The fraction is the transform of $sin(2t)$. The exponential delays it by three time units. Use zero before time 3 and $sin(2(t-3))$ afterward, with value zero at the join for continuity. Changing the value at one instant leaves every integral unchanged.
+ For $t>=2+pi$ the cosine arguments differ by $2pi$, so the step responses agree and their difference vanishes. At switch-off the first response has completed one cycle with both position and velocity zero.
+ Evaluate the step response with $t-2=pi/2$. The position is $(1-cos pi)/4=1/2$ and the velocity is $(sin pi)/2=0$. With $u=t-(2+pi/2)$, the free solution is $(1/2)cos(2u)$, of amplitude $1/2$.
]

= Building a solution term by term

What if the coefficient of $y$ changes with time? In
$ y''=t y, quad y(0)=1, quad y'(0)=0, $
a trial $e^(r t)$ would require $r^2=t$ for every $t$. A single constant rate cannot do that. Instead, use the equation to build a polynomial with the right behavior near the start, then keep adding terms.

== Ask for derivatives at zero

The equation gives $y''(0)=0$. Differentiate to get $y'''=y+t y'$, hence $y'''(0)=1$. A cubic term $a_3 t^3$ has third derivative $6a_3$, so we need $a_3=1/6$. The first approximation is $1+t^3/6$.

Substituting this polynomial gives $y''=t$ on the left and $t+t^4/6$ on the right. We need another term whose second derivative is $t^4/6$. The term $t^6/180$ works, because $6 dot 5/180=1/6$. The new mismatch begins at $t^7$. Every correction pushes the mismatch three powers farther out.

== Write the repeating rule

A power series is an infinite sum of the form $sum_(n=0)^infinity a_n t^n$. First match coefficients as if the series and its derivatives converge. Then check that the resulting series allows those steps.

The two starting values give $a_0=1$ and $a_1=0$. After two differentiations the coefficient of $t^n$ on the left is $(n+2)(n+1)a_(n+2)$. On the right, multiplication by $t$ shifts the coefficient one place to the right. For $n=0$ the right side has no constant term, so $2a_2=0$. For $n>=1$ we get
$ (n+2)(n+1)a_(n+2)=a_(n-1). $
Shift the index by writing $j=n-1$ to obtain
$ a_(j+3)=a_j/((j+3)(j+2)), quad j>=0. $

#plate[
  #table(columns: 4,
    table.header([Seed], [After one step], [After two], [After three]),
    [$a_0=1$], [$a_3=1/6$], [$a_6=1/180$], [$a_9=1/12960$],
    [$a_1=0$], [$a_4=0$], [$a_7=0$], [$a_10=0$],
    [$a_2=0$], [$a_5=0$], [$a_8=0$], [$a_11=0$])
][Each row follows its own chain in steps of three. A zero seed keeps its entire row zero.]

== Does the infinite sum make sense?

Fix any finite window $abs(t)<=R$. The magnitude of each nonzero term is at most $abs(a_j)R^j$. The next such bound is obtained by multiplying by
$ R^3/((j+3)(j+2)). $
As $j$ grows, this factor becomes smaller than $1/2$ and stays smaller. The remaining bounds then sum to at most twice the first remaining bound, just like a geometric series. The tail becomes small throughout the whole window. This is uniform convergence.

The first and second derivative terms introduce at most two factors of the index. Their successive bound ratios still tend to zero. For instance, in the second derivative series the bound for index $j+3$ divided by that for $j>=3$ is $R^3/(j(j-1))$ for $R>0$. Thus the derivative series converge uniformly too.

To see why this licenses differentiation, take a finite partial sum $P$ and write $P'(t)=P'(0)+integral_0^t P''(s)dif s$. Uniform error in $P''$ makes the integral error at most $R$ times as large. Pass to the limit, then repeat for $P$ and $P'$. The fundamental theorem gives the claimed derivatives. The coefficient calculation has now constructed a solution at every real time.

#worked[Give an approximation with a guarantee][
  At $t=1$, the terms through degree six add to $1+1/6+1/180=1.172222 dots$. The first omitted term is $1/12960$. Every ratio after it is at most $1/(12 dot 11)=1/132$. The positive tail is bounded above by
  $ 1/12960 dot 1/(1-1/132) < 0.000078. $
  Thus $1.17222<y(1)<1.17231$. Keeping one more term would make the remaining error less than one millionth.
]

== The interval matters

Consider instead $y'=y^2$, $y(0)=1$. The exact solution $1/(1-t)$ has a geometric expansion $1+t+t^2+ dots$ for $abs(t)<1$. At $t=-2$ the function still has the finite value $1/3$, but the series terms grow in magnitude. A power series centered at zero can have a shorter reach than the real solution itself.

#plate[
  #panel(50, alt: "All three approximations rise from height 1. At time 2.4 the cubic is near 3.3 while the other two exceed 4.", {
    let x(t)=12+42*t
    let y(v)=43 - 8.5*v
    seg((12,43),(115,43))
    seg((12,43),(12,3))
    for i in (0,1,2,2.4) {mark(x(i) - 1.5,46,str(i))}
    for v in (1,2,3,4) {mark(6,y(v) - 1.5,str(v))}
    mark(117,45,[$t$])
    mark(6,0,[$y$])
    for d in (3,6,15) {
      let f(t)={
        let p=1.0
        let total=p
        for j in range(3,d+1,step:3) {
          p *= t*t*t/(j*(j - 1))
          total += p
        }
        total
      }
      let shade=if d==3 {rust} else if d==6 {muted} else {accent}
      let style=if d==3 {"dashed"} else if d==6 {"dotted"} else {"solid"}
      trace(range(0,121).map(i=>(x(i/50),y(f(i/50)))),c:shade,dash:style,w:if d==15 {1.25pt} else {1pt})
    }
    mark(19,6,[dashed   degree 3],c:rust)
    mark(19,13,[dotted   degree 6],c:muted)
    mark(19,20,[solid   degree 15],c:accent)
  })
][For $y''=t y$, the cubic, sixth-degree and fifteenth-degree sums nearly coincide near zero. Near time two the dashed cubic is visibly low and the dotted sum is already close to the solid one.]

#practice[
+ Starting with $a_0=1$, use the recurrence to compute $a_12$. Give the first four nonzero terms of $y'$.
+ Keep $y''=t y$ but change the start to $y(0)=0$, $y'(0)=1$. Find all terms through degree ten.
+ For $P=1+t^3/6+t^6/180$, find the residual $P''-t P$. Does its size at time one equal the error in the value?
+ Replace the equation by $z''=-t z$, with $z(0)=1$, $z'(0)=0$. Use $y(-t)$ to find the first four nonzero terms. Verify the sign change by the chain rule.
+ At $t=2$ bound the error of the degree-nine approximation to the original problem. Use a geometric bound beginning with the term of degree twelve.
][
+ Divide $1/12960$ by $12 dot 11$ to get $a_12=1/1710720$. Differentiating the terms of degrees 3, 6, 9 and 12 gives $t^2/2+t^5/30+t^8/1440+t^11/142560$.
+ Here $a_1=1$, with the other two seeds zero. The successive divisors are $4 dot 3$, $7 dot 6$, $10 dot 9$. Thus the terms are $t+t^4/12+t^7/504+t^10/45360$.
+ We have $P''=t+t^4/6$ and $t P=t+t^4/6+t^7/180$. The residual is $-t^7/180$. At time one its magnitude is about $0.00556$. The error in value is below $0.000078$. The residual measures how closely the polynomial obeys the equation.
+ For $z(t)=y(-t)$, $z'=-y'(-t)$ and $z''=y''(-t)=-t y(-t)$. The starting data hold. Substituting $-t$ gives $1-t^3/6+t^6/180-t^9/12960$ through degree nine.
+ The first omitted term is $2^12/1710720$. Every following ratio is at most $8/(15 dot 14)$. The error is bounded by $(4096/1710720)/(1-8/210)<0.00250$.
]

= Opening the fountain on time

A new fountain is due to open in twenty minutes. The basin must hold exactly 60 liters at opening and stay there for the next fifteen minutes. Its operating limit is 64 liters. The pump can deliver any constant setting from 0 to 12 liters per minute and can switch settings instantly. The drain remains open.

Assume $V'=Q-k V$ with an unknown constant $k>0$. During the first fifteen minutes the pump is left at one unrecorded setting. You have four volume readings. You must infer what the apparatus does and decide what to do next.

== Work backward from equal time intervals

For a constant pump setting $Q$, the equilibrium is $S=Q/k$. Over a fixed interval $h$, the fraction of a gap that remains is $a=e^(-k h)$. Thus successive readings satisfy
$ V_(n+1)=a V_n+(1-a)S. $
Subtract the preceding version of this equation. The unknown equilibrium cancels,
$ V_(n+1)-V_n=a(V_n-V_(n-1)). $
For a positive drain coefficient, the ratio of successive nonzero increments must lie strictly between zero and one. This condition works for both rising and falling sequences.

#worked[Try the method on a smaller basin][
  A trial basin reads 4, 10 and 12 liters at two-minute intervals. The increments are 6 and 2, so $a=1/3$. Solve $e^(-2k)=1/3$ to get $k=(ln 3)/2$. From the first update,
  $ S=(10-4/3)/(1-1/3)=13. $
  The pump delivers $Q=13(ln 3)/2$ liters per minute. The next predicted gain is $2/3$ liter. A fourth observation could check this prediction.
]

Why are three readings useful? With just two different readings, many choices of $a$ yield an equilibrium that fits. With three identical readings, the tank may be at equilibrium already, so even a long run of identical readings would reveal only the ratio $Q/k$. A controlled change of setting would give more information.

== Design a switch

Start an interval with volume $U$ and choose a new constant pump rate. You want volume $W$ exactly $h$ minutes later. The weighted-average update gives
$ W=a U+(1-a)Q/k, quad Q=k (W-a U)/(1-a). $
Check the computed setting against the pump limits. For $W>U$, the equilibrium must be above $W$ to reach it in finite time. At the moment you reach $W$, reduce the inflow to $k W$ to keep it there.

#worked[Plan a two-minute rise][
  In the trial basin, suppose the current reading is 12 and the target is 14 after two more minutes. With $a=1/3$, the needed equilibrium is $(14-4)/(2/3)=15$ liters. Use $Q=15(ln 3)/2$ during the rise and $Q=14(ln 3)/2$ to hold. Setting the holding rate immediately would give $14-(14-12)/3=40/3$ liters at the deadline.
]

== The opening log

Use these readings as exact for the main calculation. The planned maintenance period begins at minute 20 and ends at minute 35.

#plate[
  #table(columns: 6,
    table.header([Minute], [0], [5], [10], [15], [20]),
    [Volume (L)], [10], [30], [40], [45], [target 60])
][Use the first three readings to fit the model. Reserve the fourth for a prediction check.]

#plate[
  #panel(59, alt: "Points at minutes 0, 5, 10 and 15 show 10, 30, 40 and 45 liters. At minute 20 a horizontal target begins at 60 liters, beneath a limit of 64.", {
    let p(t,v)=(10+3*t,49 - 0.68*v)
    for v in (10,30,45,60) {
      seg(p(0,v),p(35,v),c:rulecolor,dash:"dotted")
      mark(3,47.5 - 0.68*v,str(v))
    }
    seg(p(0,0),p(35,0))
    seg(p(0,0),p(0,69))
    for t in (0,5,10,15,20,25,30,35) {mark(8+3*t,52,str(t))}
    for (t,v) in ((0,10),(5,30),(10,40),(15,45)) {point(..p(t,v),c:accent)}
    seg(p(0,64),p(35,64),c:rust,dash:"dashed",w:1pt)
    seg(p(20,60),p(35,60),c:accent,w:1.4pt)
    point(..p(20,60))
    mark(86,0,[64 L limit],c:rust)
    mark(80,12,[hold 60 L],c:accent)
    mark(49,26,[choose the pump rate])
    mark(2,0,[L])
  })
][Copy the plot and complete the path. Time is in minutes. Mark the switch at opening and show what would happen if the switch were late.]

== Check what a real meter could resolve

If a volume is rounded to the nearest liter, its error can be as large as half a liter. A difference of two readings can have an error as large as one liter. Ratios of very small differences are therefore fragile. A useful test run starts far enough from equilibrium to make the increments clearly visible. The final problems separate a delay in timing from an error in the fitted drain coefficient.

#worked[Allow for a rounded display][
  If the first three log entries were rounded to whole liters, the first true increment could lie between 19 and 21 liters. The second could lie between 9 and 11 liters. Their ratio must lie between $9/21$ and $11/19$. Using the displayed increments gives $10/20=1/2$ and can hide this range.

  To investigate a suspect drain, repeat the test over a larger volume change, then check several consecutive ratios. A systematic drift in ratios even with a fine meter would challenge the assumption of a constant proportional discharge.
]

#practice[
+ Determine $a$ for five minutes, the drain coefficient $k$, the original equilibrium and the original pump setting. Predict the reading at minute 15 and compare with the log.
+ Plan the pump settings for minutes 15 to 20 and 20 to 35. Check both the pump limit and the basin limit over the entire schedule. Find the volume at minute 20 if you had used the holding setting five minutes early.
+ Compute the total liters pumped in and drained out between minutes 0 and 35. Include the original fifteen minutes and check the net change.
+ Suppose the switch from the higher rate to the holding rate is delayed by $d$ minutes after opening. Find the longest delay before the volume would exceed 64 liters. What happens after the delayed switch?
+ In another trial, start again at 45 liters at minute 15. The actual drain coefficient during the remaining time is 10 percent larger than your estimate. Find the opening volume under the original plan and the revised two settings needed to achieve the target.
+ A replacement pump can run only at 0 or 12 liters per minute. With the original drain coefficient and the same start at minute 15, let it remain off for a while and then run at 12 until minute 20. How long must it run? Can either setting alone keep the level exactly at 60 afterward?
][
+ The gains are 20 and 10 liters, hence $a=1/2$. Solving $e^(-5k)=1/2$ gives $k=(ln 2)/5$ per minute. From $30=10/2+S/2$ we obtain $S=50$ liters, so $Q=50k=10 ln 2 approx 6.93$ liters per minute. The next gain is $10/2=5$ liters and $40+5=45$ agrees with the log.
+ For the rise, $60=45/2+S/2$ gives $S=75$, hence $Q=75k=15 ln 2 approx 10.40$ liters per minute. Hold with $60k=12 ln 2 approx 8.32$. All settings are below 12. The volume rises monotonically from 10 to 45, then to 60, then stays at 60. The operating limit is respected even though the temporary equilibrium is 75. Using the holding rate early would give $(45+60)/2=52.5$ liters.
+ Total inflow is $(15 dot 10+5 dot 15+15 dot 12)ln 2=405 ln 2 approx 280.72$ liters. The tank gains $60-10=50$ liters, so the drain removes $405 ln 2-50 approx 230.72$ liters. During the hold alone the pump and drain each transfer $180 ln 2$ liters.
+ With the higher rate still on, the volume is $75-15e^(-k d)$. Setting it equal to 64 gives $e^(-k d)=11/15$, hence $d=5 ln(15/11)/(ln 2) approx 2.24$ minutes. After switching, any excess above 60 decays exponentially. A late switch misses the exact hold even when the limit is respected.
+ Let $K=1.1k$ and $b=e^(-5K)=2^(-1.1)$. The original boost gives $45b+(1-b)75/1.1 approx 57.37$ liters at opening. To correct it, use $K(60-45b)/(1-b) approx 11.15$ liters per minute during the rise and $60K approx 9.15$ during the hold. Both are feasible.
+ Let the full-power run last $r$ minutes. The initial 45 liters contribute $45/2$ after five minutes regardless of the switch. The pump contributes $(12/k)(1-e^(-k r))$. Setting the sum to 60 yields $r=-ln(1-37.5k/12)/k approx 4.10$ minutes, so wait about $0.90$ minute before starting. An exact hold requires $60k$ liters per minute, strictly between 0 and 12. Either fixed setting moves the volume away from 60.
]
