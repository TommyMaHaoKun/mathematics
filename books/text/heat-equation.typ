#import "../press.typ": *
#show: course.with("heat-equation", 18, 21, [Two points on a metal strip are equally hot. Why might one warm up while the other cools?])
#start[You can use the chain rule, integrate by parts, work with sine and cosine in radians, and sum a geometric series.][You will derive a heat balance, predict temperatures by modes and by numerical steps, and use sensor readings to set a cooling time.]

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

= Which thermometer rises?

A row of five metal blocks has a thermometer in each block. At one instant their readings from left to right, in degrees Celsius, are
$ 20, quad 30, quad 40, quad 70, quad 40. $
The two end faces are insulated. Heat passes between neighbors. Which readings have a positive initial rate? Will the two blocks at 40 degrees warm at the same rate? Sketch your prediction before calculating.

== Two measurements of a material

Make two idealizations. Each block has a single temperature throughout. Each contact transfers heat from the hotter block to the cooler one at a rate proportional to the temperature difference. There are no losses elsewhere.

Give each block a *heat capacity* $C$ of 10 joules per kelvin. Adding 10 joules raises its temperature by one kelvin. A temperature change of one kelvin has the same size as a change of one degree Celsius. Give each contact a *conductance* $G$ of 2 watts per kelvin. A one-kelvin difference sends 2 joules per second across the contact, since one watt is one joule per second.

#plate[
  #panel(40, alt: "The five temperatures are 20, 30, 40, 70 and 40 degrees Celsius. The three leftward arrows read 20, 20 and 60 watts. The last arrow points right at 60 watts.", {
    let temps=(20,30,40,70,40)
    for (j,t) in temps.enumerate() {
      let x=2+26*j
      place(top+left,dx:x*1mm,dy:11mm,rect(width:15mm,height:15mm,fill:if t==70 {rgb("f6e6dc")} else {wash},stroke:0.7pt+ink))
      mark(x+4.8,17,str(t))
      mark(x+5.8,31,[$#(j+1)$],c:muted)
    }
    for (j,power) in (20,20,60,-60).enumerate() {
      let x=17+26*j
      let a=if power>0 {x+1} else {x+10}
      let d=if power>0 {1} else {-1}
      seg((a,18.5),(a+9*d,18.5),w:if calc.abs(power)==60 {1.7pt} else {0.95pt},c:rust)
      trace(((a+3*d,16.5),(a,18.5),(a+3*d,20.5)),c:rust,w:1.1pt)
      mark(x+0.5,4,str(calc.abs(power))+" W",c:rust)
    }
  })
][Temperatures are inside the blocks. The arrows show the direction of heat transfer and the numbers above them give its rate. Follow both arrows touching block 3.]

#worked[The two readings of 40][
  Block 3 receives $2(70-40)=60$ watts from the right and sends $2(40-30)=20$ watts left. It gains 40 joules per second. Dividing by its heat capacity gives a warming rate of $40/10=4$ kelvins per second.

  Block 5 receives 60 watts from block 4 and loses nothing at the insulated end. Its temperature rises at 6 kelvins per second. The same reading can hide a different balance of flows.
]

== Read the bend in a profile

Write $T_i$ for the temperature in block $i$. For any interior block, count both neighbor contributions as positive when they flow inward,
$ C T'_i=G(T_(i-1)-T_i)+G(T_(i+1)-T_i). $
Factor out $2G$. The result is twice the conductance times the difference between the neighbors’ average and the block’s own temperature. An interior block warms if it lies below the straight line joining its neighbors on a temperature graph. Even a steep slope can give zero change when the incoming and outgoing rates balance.

#plate[
  #panel(56, alt: "The line connecting blocks 2 and 4 rises from 30 to 70 degrees Celsius. At block 3 the line reaches 50 while the plotted temperature is 40.", {
    let p(i,t)=(12+24*(i - 1),48 - 0.6*t)
    let T=(20,30,40,70,40)
    seg((12,44),(112,44))
    seg((12,44),(12,2))
    for t in (20,40,50,70) {
      seg(p(1,t),p(5,t),c:rulecolor,dash:"dotted")
      mark(5,46.5 - 0.6*t,str(t))
    }
    for i in range(1,6) {mark(11+24*(i - 1),47,str(i))}
    seg(p(2,30),p(4,70),c:rust,w:1pt,dash:"dashed")
    seg(p(3,40),p(3,50),c:rust,w:1pt)
    trace(range(5).map(j=>p(j+1,T.at(j))))
    for j in range(5) {point(..p(j+1,T.at(j)),c:accent)}
    point(..p(3,50))
    mark(29,9,[average 50],c:rust)
    seg((48,12),p(3,50),c:rust)
    mark(0,0,[°C])
  })
][Block 3 lies 10 degrees below the dashed chord. Block 2 lies on the line between blocks 1 and 3, so its temperature is momentarily steady.]

== Predict a short time ahead

Hold the current rates fixed for half a second as a first approximation. The five rates in kelvins per second are $2,0,4,-12,6$. Using the same starting readings for every update gives
$ 21, quad 30, quad 42, quad 64, quad 43. $
This is one Euler step. It will be more accurate over shorter intervals because the changing temperatures keep changing the transfers.

The total of the readings is 200 both before and after the step. Every watt leaving one block enters another. For equal capacities this conserves the arithmetic mean, 40 degrees. If the temperatures eventually agree, each will be 40. With unequal capacities we need to keep track of energy, weighting each reading by its block’s capacity.

== Will the blocks really agree?

Measure spread by $D=1/2 sum_(i=1)^5 (T_i-40)^2$. Look at one contact, between readings $a$ and $b$. Its two contributions to $D'$ are
$ G/C ((a-40)(b-a)+(b-40)(a-b))=-G/C (a-b)^2. $
Each contact removes spread whenever its readings differ. Summing these contributions gives the derivative of $D$.

Here is a quantitative reason that the spread goes to zero. Each reading differs from the mean by at most the sum of the four absolute gaps between neighbors. The square of this sum is at most four times the sum of squared gaps, by expanding and using $2a b<=a^2+b^2$ on every cross term. Thus $D$ is at most ten times the sum of squared gaps. Consequently $D'<=-G D/(10C)$. The product $e^(G t/(10C))D(t)$ can only decrease. So $D(t)$ tends to zero, and every reading tends to 40.

#practice[
+ Compute the rate for block 4 directly from the two contacts. Explain the sign.
+ Replace the five readings by 20, 25, 30, 35, 40. Which temperatures have nonzero initial rates? Keep both ends insulated.
+ Choose a middle reading of 40 between neighbors 20 and 50. Compare its rate with the middle reading of 40 between 30 and 70. How could identical readings move in opposite directions?
+ Take a second half-second Euler step starting from 21, 30, 42, 64, 43. Check the total.
+ Two isolated blocks of capacities 10 and 30 joules per kelvin start at 80 and 20 degrees Celsius. If they reach a common temperature, what is it? Use heat lost equals heat gained.
][
+ Each neighbor reads 40, so each contact carries $2(70-40)=60$ watts away. Net power is $-120$ watts and the rate is $-120/10=-12$ kelvins per second.
+ The interior readings equal the averages of their neighbors, so their rates vanish. The left end receives 10 watts and the right end loses 10 watts. Their rates are $+1$ and $-1$ kelvin per second. The insulated faces block exchange with the exterior.
+ With neighbors 20 and 50 the mean is 35, below 40. The rate is $2G(35-40)/C=-2$ kelvins per second. With neighbors 30 and 70 the mean is 50 and the rate is $+4$. The direction depends on the local bend.
+ The new rates are $1.8,0.6,2,-8.6,4.2$. Add half of each to its own starting value. The results are $21.9,30.3,43,59.7,45.1$, totaling 200 as required.
+ For final temperature $T$, equate $10(80-T)=30(T-20)$. Thus $40T=1400$ and $T=35$ degrees Celsius. The larger capacity makes the colder block’s initial temperature count three times as much.
]

= From a slice to an equation

Now replace the blocks by a long, thin rod. Assume its sides are insulated and each cross section is nearly uniform in temperature. Distance $x$ runs along the rod and time $t$ runs forward. One number no longer describes the whole rod. The temperature *field* $u(x,t)$ gives a number at each position and time.

== Learn to read two derivatives

Hold $t$ fixed and slide along the rod. The partial derivative $u_x=(partial u)/(partial x)$ records the spatial slope in kelvins per meter. Hold $x$ fixed and watch a thermometer there. The partial derivative $u_t=(partial u)/(partial t)$ records its warming rate in kelvins per second. A second spatial derivative $u_(x x)$ measures how the slope changes along the rod.

#worked[The moving thermometer][
  Take the sample field $u=20+3x^2+6t$ with $x$ in meters and $t$ in seconds. At $x=2$, the spatial slope is $6x=12$ and the local warming rate is 6. A sensor moving to the right at $0.5$ meter per second sees the total rate
  $ (dif)/(dif t)u(x(t),t)=u_t+u_x x'=6+12(0.5)=12. $
  Half of its observed warming comes from moving to hotter positions. The heat equation uses the rate at a fixed position.
]

== Make the direction of flow explicit

Write $j$ for heat flux, measured in watts per square meter, positive toward increasing $x$. Model conduction by *Fourier’s law* $j=-k u_x$, where $k>0$ is thermal conductivity. If temperature decreases to the right, $u_x<0$ and $j>0$. The minus sign sends heat toward lower temperatures. For a rod of constant cross-sectional area $A$, total rightward power is $A j$.

Before calculating a warming rate, imagine putting a second identical rod beside the first. The pair carries twice the total power because the cross section doubles. A slice of the pair also has twice the capacity. This suggests that area will cancel in a uniform rod. It also shows why flux and power need separate symbols.

#plate[
  #panel(47, alt: "A rod contains a shaded slice of width b minus a. The two rightward arrows crossing its ends show area times flux at a and b.", {
    place(top+left,dx:7mm,dy:13mm,rect(width:110mm,height:17mm,stroke:0.65pt+ink))
    place(top+left,dx:44mm,dy:13mm,rect(width:36mm,height:17mm,fill:wash,stroke:0.65pt+accent))
    seg((44,10),(44,35),c:accent)
    seg((80,10),(80,35),c:accent)
    for x in (44,80) {
      trace(((x - 11,21.5),(x+11,21.5)),c:rust)
      trace(((x+7,19),(x+11,21.5),(x+7,24)),c:rust,w:1pt)
    }
    mark(28,4,[$A j(a,t)$],c:rust)
    mark(74,4,[$A j(b,t)$],c:rust)
    mark(43,37,[$a$])
    mark(79,37,[$b$])
    mark(54,37,[$b-a$])
    mark(58,16,[slice],c:accent)
  })
][Both arrows use the positive direction. Power entering the slice at the left contributes positively. Power leaving at the right is subtracted.]

Let $c>0$ be the heat capacity per unit volume, in joules per cubic meter per kelvin. Let $Q(x,t)$ denote internal heating in watts per cubic meter. With a fixed reference temperature, the change in energy inside $[a,b]$ is governed by
$ c A integral_a^b u_t dif x=A j(a,t)-A j(b,t)+A integral_a^b Q dif x. $
Assume smooth fields and constant $c,A,k$. Cancel $A$, divide by $b-a$ and let $b$ approach $a$ from above. The integrals become local averages and the flux difference becomes $-j_x$. We obtain
$ c u_t=-j_x+Q=k u_(x x)+Q. $

#idea[The heat equation][
  Without internal heating, $u_t=alpha u_(x x)$ with *thermal diffusivity* $alpha=k/c$. Conductivity measures the power carried by a gradient. Capacity measures how much energy is needed to change a temperature. Increasing conductivity speeds the response. Increasing capacity slows it.
]

== Why a second derivative?

One derivative determines the flow. The next describes whether more arrives than leaves. If $u$ is linear in $x$, the flux is constant along the rod. A fixed interior slice gains nothing even as heat streams through it. If a profile curves upward, the rightward flux decreases along it and heat accumulates.

#worked[Balance the power over a meter][
  Suppose a one-meter rod has $u(x,0)=80-3x-x^2$, with $k=2$, $c=4$, $A=0.5$ in meter, joule and second units, and no source. The rightward power is $-A k u_x=3+2x$ watts. It increases from 3 to 5 watts, so the rod loses 2 joules per second.

  Locally $u_(x x)=-2$, so $u_t=(2/4)(-2)=-1$ kelvin per second. The whole rod’s capacity is $4(0.5)(1)=2$ joules per kelvin. Its local change predicts the same total loss.
]

If conductivity varies with position, keep the derivative on the whole flux. With constant area the equation becomes $c u_t=(k(x)u_x)_x+Q$. Even a straight temperature profile then can have a changing flux.

== What changes in a tapered rod?

If cross-sectional area varies smoothly and each cross section stays nearly uniform, count the power $A(x)j(x,t)$ crossing each face of a short slice. The same limit now gives
$ c A(x) u_t=(A(x)k u_x)_x+A(x)Q. $
In a widening rod with a fixed negative temperature slope and constant conductivity, the rightward power grows from one face to the next. Without a source the slice cools even though the temperature graph is straight. The balance of powers tells us which derivative belongs in the model.

#practice[
+ In meter and second units, find $u_x$, $u_(x x)$ and $u_t$ for $u=50+2x^2+t$. Which constant $alpha$ makes this a source-free solution?
+ Use the units of $j$ and $u_x$ to find the units of $k$. Divide by the units of $c$ to obtain the units of $alpha$.
+ If $u_x=5$ kelvins per meter, $k=8$ and $A=0.02$ in the corresponding units, what is the rightward power? State the actual direction.
+ At an instant $u_(x x)=-6$, $k=3$, $c=12$ and $Q=30$ in consistent units. Is the point warming or cooling? What source strength would hold its temperature momentarily steady?
+ Take $u(x,0)=10-x$, $k(x)=1+x$ on $0<x<1$, $c=2$ and $Q=0$. Find the instantaneous warming rate. Explain why the zero second derivative alone gives the wrong prediction.
][
+ Holding time fixed gives $u_x=4x$ and $u_(x x)=4$. Holding position fixed gives $u_t=1$. Therefore $1=4alpha$ and $alpha=1/4$ square meter per second.
+ Flux has units watts per square meter. Dividing by kelvins per meter gives watts per meter per kelvin for $k$. Since one watt is one joule per second, dividing $k$ by $c$ gives square meters per second.
+ The signed power is $-A k u_x=-0.02(8)(5)=-0.8$ watt. The negative sign means 0.8 watt toward the left, where the rod is cooler.
+ The balance gives $u_t=(3(-6)+30)/12=1$, so it warms. A source of 18 would cancel the conductive loss and make $u_t=0$ at that instant.
+ The flux is $-(1+x)(-1)=1+x$, so $u_t=-j_x/c=-1/2$. Rightward power grows with position because conductivity increases. More leaves each slice than enters.
]

= The ends of the rod

A rod carries a straight temperature profile from 80 degrees at the left end to 20 degrees at the right. Its interior second derivative is zero. Will this profile last? It depends on what the ends are connected to.

A heat problem on $0<x<L$ needs an initial profile $u(x,0)=f(x)$ and rules for both ends for later times. The *boundary conditions* describe the exchange with the outside. For continuity at the corners, prescribed end temperatures must match the initial endpoint values. If the spatial derivative must also be continuous there, the initial slopes must match any prescribed fluxes.

== Three ways to finish a rod

A large temperature bath can impose a value such as $u(0,t)=80$. This is a *Dirichlet condition*. If another bath holds $u(L,t)=20$, they can sustain the straight profile by supplying and removing equal powers.

A specified flux gives a *Neumann condition*. At an insulated end the outward flux vanishes, so $u_x=0$ for positive conductivity. A straight profile with nonzero slope is incompatible with insulation at either end. After insulation is applied, the temperature near the ends begins to readjust.

An end exposed to an environment at $T_a$ may lose heat at a rate per area $h(u-T_a)$ with $h>0$. Equate this to the *outward* flux. At the right and left ends, respectively, the resulting *Robin conditions* are
$ -k u_x (L,t)=h(u(L,t)-T_a), $
$ k u_x (0,t)=h(u(0,t)-T_a). $
The sign changes because outward at the left points toward decreasing $x$. A cold end can receive heat under the same rule.

#worked[One bath and one exposed end][
  Take $L=2$, $k=3$, $u(0,t)=90$, with $h=3$ and $T_a=30$ at the right. Assume no source and consistent units. A *steady state* $S(x)$ has $S''=0$, so $S=90+b x$. At the right, $-3b=3(90+2b-30)$. This gives $b=-20$. The exposed end stays at 50 degrees and sends 60 watts per square meter to the environment.
]

#pagebreak(weak: true)
== A source bends the steady profile

With uniform heating $Q>0$, the steady equation is $k S''+Q=0$. Put both ends in baths at $T_b$. Integrating twice and using the endpoint values gives
$ S(x)=T_b+Q/(2k) x(L-x). $
The temperature peaks at $L/2$, where the slope vanishes. Heat generated on each side escapes through its nearer end. Each outward flux is $Q L/2$, half the heat generated per unit area per unit time.

#plate[
  #panel(53, alt: "A downward parabola joins equal bath temperatures at the ends of the rod. A dot marks the maximum at the midpoint. Heat leaves toward both ends.", {
    let p(x,y)=(10+102*x,42 - 31*y)
    seg(p(0,0),p(1,0))
    seg(p(0,0),p(0,1.22))
    seg(p(0.5,0),p(0.5,1),c:rulecolor,dash:"dotted")
    trace(range(101).map(i=>p(i/100,4*i/100*(1 - i/100))))
    point(..p(0.5,1))
    mark(40,3,[$T_b+Q L^2\/(8k)$],c:accent)
    mark(2,40,[$T_b$])
    mark(9,46,[$0$])
    mark(56,46,[$L\/2$])
    mark(111,46,[$L$])
    for d in (-1,1) {
      let x=61+32*d
      seg((61+9*d,34),(x,34),c:rust,w:1.3pt)
      trace(((x - 4*d,31.5),(x,34),(x - 4*d,36.5)),c:rust,w:1pt)
    }
    mark(44,25,[heat flows out],c:rust)
  })
][Both ends stay at the bath temperature. The middle of the rod is hottest. The horizontal arrows show opposite directions of heat flow.]

What if both ends are insulated? The energy balance over the entire rod then gives $c integral_0^L u_t dif x=Q L$. Its average temperature rises at $Q/c$ per unit time. With a positive source there is no steady state. Solving the steady equation while ignoring the boundary flux would miss this obstruction.

== An interface inside the rod

Join two rods of equal cross section in perfect thermal contact. Temperature is continuous at the join. In a source-free steady state, equal fluxes enter and leave. Different conductivities usually mean different slopes.

#worked[Find the junction temperature][
  Join two one-meter pieces of conductivities 2 and 6. The far ends are held at 100 and 20 degrees. Write $J$ for the common rightward flux. Since $J=-k S'$, the two temperature drops are $J/2$ and $J/6$. Their sum is 80, so
  $ J(1/2+1/6)=80, quad J=120. $
  The drops are 60 and 20 degrees, so the junction is at 40. The less conductive piece needs the steeper slope.
]

#plate[
  #panel(55, alt: "Temperature falls from 100 to 40 degrees Celsius in the first meter with conductivity 2, then from 40 to 20 in the second meter with conductivity 6.", {
    let p(x,t)=(12+49*x,46 - 0.4*t)
    seg((12,46),(114,46))
    seg((12,46),(12,2))
    for t in (20,40,100) {
      seg(p(0,t),p(2,t),c:rulecolor,dash:"dotted")
      mark(3,44.5 - 0.4*t,str(t))
    }
    seg(p(1,0),p(1,100),c:muted,dash:"dashed")
    trace((p(0,100),p(1,40),p(2,20)))
    point(..p(1,40))
    mark(27,8,[$k=2$])
    mark(80,8,[$k=6$])
    mark(63,23,[junction],c:rust)
    for i in (0,1,2) {mark(11+49*i,49,str(i))}
    mark(115,49,[m])
    mark(0,0,[°C])
  })
][The change in slope occurs at the junction. Multiply each slope by the negative of its conductivity to check that the flux is the same on both sides.]

A useful design quantity for a uniform layer of length $d$ and conductivity $k$ is $d/k$. Multiply it by the flux to get the temperature drop. Layers in series carry the same flux, so their values of $d/k$ add. This makes it possible to change the order of two layers without changing the steady flux between fixed baths. The junction temperature generally does change.

#practice[
+ Find the steady profile on $0<=x<=3$ when the ends are at 80 and 20 degrees, $k=5$ and $Q=0$. Compute the flux.
+ An insulated left end and a right bath at 30 degrees enclose a rod of length 2 with $Q=12$, $k=3$. Find the steady profile and the hottest point.
+ At the left end, $k=4$, $h=2$, $u=50$ and $T_a=30$. Find the outward flux and $u_x$. Why is a positive slope consistent with heat loss?
+ A steady composite rod has equal lengths, no sources and conductivities in ratio $1:4$ from left to right. The total drop is 50 degrees. Find each drop and explain why a straight line across the whole rod would violate the balance.
+ A source-free rod has outward flux 3 at the left and outward flux 2 at the right. If $c=5$ and $L=2$, find its mean temperature rate and decide whether a steady profile is possible.
][
+ A straight line has slope $(20-80)/3=-20$. Thus $S=80-20x$ and $J=-5(-20)=100$ watts per square meter to the right in meter units.
+ We need $S''=-4$. Insulation forces $S'(0)=0$, so $S'=-4x$ and $S=-2x^2+B$. From $S(2)=30$ obtain $B=38$. The left end is hottest at 38 degrees.
+ The environment receives $2(50-30)=40$ units of flux. The left condition gives $4u_x=40$, hence $u_x=10$. The interior to the right is hotter, so heat travels left toward the exposed end.
+ At fixed flux, each drop is proportional to length divided by conductivity. The drops are in ratio $4:1$, giving 40 and 10 degrees. Equal slopes with unequal conductivities would produce unequal fluxes at the junction.
+ The rod loses a total of 5 units of power per area. Its capacity per area is $c L=10$, so the mean temperature rate is $-5/10=-1/2$. A steady profile would require zero net loss.
]

= A clock for diffusion

Two rods of the same material have the same shape of temperature profile when drawn on equal-width paper. One rod is twice as long. Both ends of both rods are held at the same bath temperature. If the short rod takes one minute to lose half its initial excess temperature at the center, should the long rod take two minutes?

== Subtract the steady state first

Consider fixed endpoint temperatures $T_0$ and $T_L$, possibly different, with no internal source. The steady part is $S(x)=T_0+(T_L-T_0)x/L$. Write $v=u-S$ for the deviation. Since $S''=0$ and $S$ has no time dependence,
$ v_t=alpha v_(x x), quad v(0,t)=v(L,t)=0. $
The new initial profile is $f(x)-S(x)$. This subtraction makes room for functions that vanish at both ends. When the entire initial deviation is zero, the steady state already solves the problem.

== Measure distance as a fraction of length

Set $xi=x/L$ and write $v(x,t)=B w(xi,tau)$ where $B>0$ is a temperature scale and $tau=t/t_0$ uses a time scale still to be chosen. Applying the chain rule once to time and twice to distance gives
$ v_t=B/t_0 w_tau, quad v_(x x)=B/L^2 w_(xi xi). $
Choose $t_0=L^2/alpha$. Both coefficients now cancel in the heat equation. The scaled problem becomes
$ w_tau=w_(xi xi), quad 0<xi<1, quad tau=(alpha t)/L^2. $
Changing the length modifies two spatial derivatives. Doubling $L$ divides curvature by four at corresponding positions for the same temperature contrast. It therefore takes four times as long to reach a matching scaled profile. Identical scaled data must give the same profile. We will prove this uniqueness by a maximum argument.

#plate[
  #panel(53, alt: "Two rods of lengths L and twice L have equal peak temperatures at their centers. The time scale under the longer rod is four times the first.", {
    for (dx,d) in ((5,34),(51,68)) {
      let p(r)=(dx+d*r,33 - 23*calc.sin(calc.pi*r))
      seg((dx,33),(dx+d,33))
      trace(range(81).map(j=>p(j/80)))
      seg((dx+d/2,33),(dx+d/2,10),c:rulecolor,dash:"dashed")
    }
    mark(17,2,[$B$])
    mark(82,2,[$B$])
    mark(20,36,[$L$])
    mark(82,36,[$2L$])
    mark(10,45,[$t_0=L^2\/alpha$])
    mark(77,45,[$4t_0$])
  })
][The same temperature height is spread over twice the physical distance on the right. The vertical lines identify corresponding centers.]

== An exact test of the clock

Consider $w(xi,tau)=e^(-pi^2 tau)sin(pi xi)$. A time derivative multiplies it by $-pi^2$. Two space derivatives also multiply it by $-pi^2$. It vanishes at both ends, so it supplies a complete solution with initial profile $sin(pi xi)$.

#worked[Wait for a fall of fifteen degrees][
  A 20-centimeter strip has $alpha=0.5$ square centimeter per second. Both ends are held at 20 degrees Celsius. Initially
  $ u(x,0)=20+30sin(pi x/20). $
  The center begins at 50 degrees. To reach 35, its excess must shrink by a factor of two. The model gives $20+30e^(-pi^2 t/800)=35$. Thus
  $ t=(800 ln 2)/pi^2 approx 56.18 " seconds". $
  A similar 40-centimeter strip takes four times as long, about 225 seconds. Doubling the initial excess instead would leave the time to halve that excess unchanged.
]

#plate[
  #panel(51, alt: "The curve for 20 centimeters reaches half its starting excess at about 56 seconds. The 40-centimeter curve does so at about 225 seconds.", {
    let p(t,v)=(11+0.425*t,43 - 36*v)
    seg(p(0,0),p(250,0))
    seg(p(0,0),p(0,1.12))
    seg(p(0,0.5),p(250,0.5),c:muted,dash:"dotted")
    for (L,c,style) in ((20,accent,"solid"),(40,rust,"dashed")) {
      let a=0.5*calc.pi*calc.pi/(L*L)
      trace(range(251).map(t=>p(t,calc.exp(-a*t))),c:c,dash:style,w:1.2pt)
      let t=calc.ln(2)/a
      point(..p(t,0.5),c:c)
      seg(p(t,0.5),p(t,0),c:muted,dash:"dotted")
      mark(8+0.425*t,46,str(calc.round(t)))
    }
    mark(4,5.5,[1])
    mark(2,23.5,[0.5])
    mark(5,41.5,[0])
    mark(76,9,[40 cm],c:rust)
    mark(42,34,[20 cm],c:accent)
    mark(114,46,[sec])
  })
][Fraction of the initial center excess left after the same number of seconds. The horizontal guide is half the excess, measured above the bath.]

== A length scale from a time

Turn the scaling around. After time $t$, the combination $sqrt(alpha t)$ has units of length. A feature whose width is comparable to this length can change substantially. Finer features tend to smooth out sooner. The square root is a characteristic scale. It does not describe a sharp front beyond which the temperature stays unchanged.

#practice[
+ Find the steady part to subtract if a rod of length 4 has end temperatures 30 and 70 degrees and no source. If the initial midpoint is 45 degrees, what is its initial deviation?
+ In the 20-centimeter example, calculate the center temperature after 120 seconds. What fraction of the original excess remains?
+ A second strip is three times as long and has twice the diffusivity. How long will it take to reach the same scaled profile if the first takes 40 seconds?
+ A student substitutes meters for centimeters in the rod length but keeps $alpha=0.5$ in the same formula. Convert the diffusivity correctly and recover $t_0$.
+ If $u(x,t)$ solves the source-free heat equation on $0<x<L$, verify directly that $U(x,t)=u(x/3,t/9)$ solves it on $0<x<3L$ with the same diffusivity. What has happened to the initial data?
][
+ The steady line is $S=30+10x$. At $x=2$, $S=50$, so the deviation is $45-50=-5$ degrees. A negative deviation is possible even with a positive temperature.
+ The fraction is $e^(-120pi^2/800) approx 0.2275$. Multiply by 30 and add the bath value to obtain $26.83$ degrees Celsius.
+ Matching $alpha t/L^2$ requires the time multiplier $3^2/2=4.5$. The second strip takes $4.5(40)=180$ seconds.
+ A centimeter is $0.01$ meter, so a square centimeter is $10^(-4)$ square meter. Use $alpha=0.00005$ square meter per second. Then $t_0=0.2^2/0.00005=800$ seconds, the same as before.
+ By the chain rule $U_t=u_t/9$ and $U_(x x)=u_(x x)/9$, both evaluated at $(x/3,t/9)$. Thus $U_t=alpha U_(x x)$. The initial profile has stretched horizontally by three, $U(x,0)=u(x/3,0)$.
]

= Shapes that cool without changing form

A sine-shaped temperature excess shrinks but keeps its shape. What other profiles have this property? If we can find a collection of them, we can build more complicated profiles from simple ones.

Consider a uniform rod of length $L$ after subtracting the steady state. We want $v_t=alpha v_(x x)$ with $v(0,t)=v(L,t)=0$. Seek a nonzero product $v=X(x)B(t)$, where $X$ gives the shape and $B$ its amplitude.

== Separate space from time

Substitution gives $X B'=alpha X'' B$. Where both factors are nonzero we have
$ B'/(alpha B)=X''/X. $
The left side depends only on time and the right only on position. Fix one position with $X!=0$ and vary time. The shared value must be constant. Call it $-lambda$. The original product equation then gives
$ X''+lambda X=0, quad B'=-alpha lambda B, $
with $X(0)=X(L)=0$. These equations also apply where the spatial factor vanishes. The sign in front of $lambda$ anticipates a useful fact.

#worked[Why the constant is positive][
  Multiply $-X''=lambda X$ by $X$ and integrate by parts. The boundary term $[-X X']_0^L$ vanishes because both endpoint values are zero. Consequently
  $ lambda integral_0^L X^2 dif x = integral_0^L (X')^2 dif x. $
  The first integral is positive for a nonzero continuous shape. The second is nonnegative and could vanish only for a constant shape. A constant with zero endpoints is zero everywhere. Thus $lambda>0$.
]

== Fit whole half-waves between the ends

Write $q=sqrt(lambda)$. The equation $X''+q^2 X=0$ has solutions $A cos(q x)+D sin(q x)$. You can verify the formula by differentiation. It covers all solutions because one can match $X(0)$ and $X'(0)$, and a difference $Z$ starting with both zero would have $(Z')^2+q^2 Z^2$ constant at zero.

At $x=0$ the cosine coefficient must vanish. At $x=L$ we need $sin(q L)=0$. The surviving values are $q=n pi/L$ for positive integers $n$. The allowed constants and shapes are
$ lambda_n=(n pi/L)^2, quad phi_n (x)=sin((n pi x)/L). $
We call these the *eigenvalues* and *eigenfunctions*. A mode is one such shape evolving with its own amplitude.

#plate[
  #panel(69, alt: "The first sine arch has zeros only at the ends. The second shape also crosses zero halfway along the rod, and the third at one third and two thirds.", {
    for n in (1,2,3) {
      let y=11+(n - 1)*23
      seg((18,y),(111,y))
      trace(range(151).map(j=>(18+93*j/150,y - 8*calc.sin(n*calc.pi*j/150))))
      for j in range(n+1) {point(18+93*j/n,y,c:rust,r:0.74)}
      mark(3,y - 1.5,[$n=#n$])
    }
    mark(114,9,[$L$])
    mark(114,32,[$L$])
    mark(114,55,[$L$])
  })
][The $n$th shape fits $n$ half-waves across the rod. A red point inside the interval is a position where that mode has zero deviation at every time.]

The time equation gives $B(t)=B(0)e^(-alpha lambda_n t)$. For a short clock notation set
$ s=(pi^2 alpha t)/L^2. $
Then mode $n$ is multiplied by $e^(-n^2 s)$. The second mode decays four times as fast as the first in the sense of its exponential rate. Its half-life is one fourth as long. Fine detail can be lost while a broad hill is still visible.

== Add two modes

The heat equation is linear. Derivatives distribute over sums and both endpoint conditions here are zero. Adding any finite number of solutions therefore gives a solution with their summed initial profiles. This property is called *superposition*.

#worked[A warm point that initially gets warmer][
  Take the initial deviation $8phi_1-2phi_3$. Its evolution is
  $ v=8e^(-s)phi_1-2e^(-9s)phi_3. $
  At $x=L/2$, $phi_1=1$ and $phi_3=-1$. Both terms contribute positively there and both decay. At $x=L/4$ the two shapes equal $sqrt(2)/2$. The reading is
  $ sqrt(2)/2 (8e^(-s)-2e^(-9s)). $
  Its derivative in $s$ at zero is $sqrt(2)/2(-8+18)>0$. The negative contribution fades quickly, so this point warms while the center cools. The maximum at this point occurs when $8e^(-s)=18e^(-9s)$, or $s=ln(9/4)/8$.
]

#plate[
  #table(columns: 3,
    table.header([Scaled time $s$], [At $L\/4$], [At $L\/2$]),
    [0], [4.243], [10.000],
    [0.1014], [4.544], [8.032],
    [0.2], [4.398], [6.880],
    [0.5], [3.415], [4.874])
][Excess temperatures for the two-mode profile. The quarter point passes its peak while the center continues cooling.]

You can check the initial warming without solving for the amplitudes. In $v_(x x)$ the third mode’s factor is nine times as large as the first mode’s factor. Its sign in the initial profile is negative, so it contributes positive curvature at the quarter point. The heat equation converts precisely this curvature into a positive local time derivative.

#practice[
+ Show by differentiation that $v=5e^(-4s)sin(2pi x/L)$ solves the heat equation. Identify its initial profile and interior zero.
+ A first mode loses half its amplitude in 36 seconds. How long does the third mode take to lose half? What fraction of the third mode remains at 36 seconds?
+ At $s=ln 2$ find the center deviation for $8phi_1-2phi_3$ and compare it with the first mode alone.
+ Why is a constant spatial mode excluded by two fixed zero endpoints? What changes in the positivity argument if both ends require $X'=0$?
+ Suppose a single unknown sine mode on the rod has two interior zeros and a nonzero amplitude. Identify it and compute its decay rate in ordinary time.
][
+ Since $s_t=pi^2 alpha/L^2$, $v_t=-4pi^2 alpha v/L^2$. Two spatial derivatives give $v_(x x)=-4pi^2 v/L^2$. The factors agree after multiplying by $alpha$. Initially $v=5sin(2pi x/L)$, with its one interior zero at $L/2$.
+ The rate is multiplied by $3^2=9$, so the half-life is four seconds. Nine half-lives leave $2^(-9)=1/512$ of its initial amplitude.
+ At the center $v=8e^(-s)+2e^(-9s)$. The value is $4+2/512=4.00390625$. Dropping the third mode gives 4, an underestimate by $1/256$.
+ A nonzero constant fails the endpoint values. With $X'=0$ at both ends the boundary term still vanishes, but a nonzero constant is allowed. The integral of $(X')^2$ then vanishes and $lambda=0$ becomes possible.
+ A sine mode with $n$ half-waves has $n-1$ interior zeros. Thus $n=3$ and the amplitude decays at rate $9pi^2 alpha/L^2$ in inverse time units.
]

= Measuring the amount of each mode

A heater makes a triangular temperature hill. After the heater is removed the ends remain at the bath temperature. Which sine modes should we add, and with what amplitudes? Guessing from the midpoint could confuse the first and third modes, since both have magnitude one there. The full profile carries more information.

== Multiply two shapes and integrate

For continuous real functions on $[0,L]$ define their inner product by
$ ⟨f,g⟩ = integral_0^L f(x)g(x) dif x. $
Two functions are *orthogonal* when this integral is zero. Their product can be nonzero at many points. Positive and negative contributions cancel.

The identity $2sin a sin b=cos(a-b)-cos(a+b)$ gives, for $phi_n=sin(n pi x/L)$,
$ integral_0^L phi_m phi_n dif x=cases(0 & quad m!=n, L/2 & quad m=n). $
Indeed, for any nonzero integer $j$ the integral of $cos(j pi x/L)$ vanishes because its sine antiderivative is zero at both ends. When $m=n$, the difference term is $cos 0=1$, leaving half the interval length.

#plate[
  #panel(52, alt: "The product rises above zero in the left half of the rod and falls below zero in the right half. A half turn about the midpoint exchanges the lobes.", {
    seg((10,25),(115,25))
    seg((62,5),(62,45),c:rulecolor,dash:"dotted")
    let h(r)=19*calc.sin(calc.pi*r)*calc.sin(2*calc.pi*r)
    for j in range(1,100) {
      let a=j/100
      seg((10+104*a,25),(10+104*a,25 - h(a)),c:if j < 50 {rgb("badad4")} else {rgb("eed0bd")},w:1.6pt)
    }
    trace(range(161).map(i=>(10+104*i/160,25 - h(i/160))))
    mark(28,3,[positive])
    mark(82,45,[negative])
    mark(9,28,[$0$])
    mark(63,20,[$L\/2$])
    mark(114,27,[$L$])
  })
][The product $phi_1 phi_2$ has two lobes with equal areas and opposite signs. Their integral vanishes.]

Suppose first that $f$ is a finite sum of modes. Multiply by $phi_n$ and integrate. All terms disappear except the matching one. Dividing by $L/2$ isolates its amplitude,
$ b_n=2/L integral_0^L f(x) sin((n pi x)/L) dif x. $
These *Fourier sine coefficients* make sense for any piecewise continuous profile. We still have to decide when adding an infinite sequence of modes recovers that profile.

== A useful guarantee even for a finite sum

Let $P_N=sum_(n=1)^N b_n phi_n$. The difference $f-P_N$ is orthogonal to each of the first $N$ modes by construction. For any other combination $R$ of those modes, expand the square of $(f-P_N)+(P_N-R)$. Its cross term integrates to zero. Therefore
$ integral_0^L (f-R)^2 dif x = integral_0^L (f-P_N)^2 dif x + integral_0^L (P_N-R)^2 dif x. $
The last integral is nonnegative. Thus the coefficients we found minimize the integrated squared error among all choices using these modes. Matching the peak exactly could worsen the fit elsewhere.

== A triangular hill

Let the peak be $A$ at $x=L/2$, falling linearly to zero at each end. With $r=x/L$ the left half is $2A r$ and the right half is $2A(1-r)$. Reflection in the midpoint leaves $f$ unchanged. But
$ sin(n pi(1-r))=(-1)^(n+1)sin(n pi r). $
For even $n$, the two halves cancel in the coefficient integral. For odd $n$, the halves are identical.

#worked[Find the odd coefficients][
  Changing variables to $r$ cancels $L$ in the coefficient formula. Double the left half for odd $n$ to get
  $ b_n=8A integral_0^(1/2) r sin(n pi r) dif r. $
  Write $q=n pi$. Integration by parts gives
  $ integral_0^(1/2) r sin(q r) dif r = -cos(q/2)/(2q)+sin(q/2)/q^2. $
  For odd $n$ the cosine vanishes. Thus $b_n=8A sin(n pi/2)/(n pi)^2$, a formula that also gives zero for even $n$. The first three nonzero amplitudes are $8A/pi^2$ times $1,-1/9,1/25$.
]

#plate[
  #panel(57, alt: "Sine approximations on a tent profile all start and end at zero. Including higher odd modes raises the center toward the peak and straightens the flanks.", {
    let p(r,v)=(9+106*r,47 - 40*v)
    seg(p(0,0),p(1,0))
    trace((p(0,0),p(0.5,1),p(1,0)),c:ink,w:0.75pt)
    for n in (1,3,9) {
      let value(r)=range(1,n+1,step:2).map(j=>8*calc.sin(j*calc.pi/2)*calc.sin(j*calc.pi*r)/(calc.pi*calc.pi*j*j)).sum()
      let c=if n==1 {rust} else if n==3 {muted} else {accent}
      trace(range(161).map(i=>p(i/160,value(i/160))),c:c,w:1.1pt,dash:if n==1 {"dashed"} else if n==3 {"dotted"} else {"solid"})
    }
    mark(18,4,[through 9],c:accent)
    mark(18,11,[through 3],c:muted)
    mark(18,18,[mode 1],c:rust)
    mark(61,1,[$A$])
    mark(60,50,[$L\/2$])
    mark(9,50,[$0$])
    mark(114,50,[$L$])
  })
][The straight sides meet at a sharp corner. The dashed first mode rounds the peak. The dotted and solid sums use modes through 3 and 9, respectively.]

#worked[Compare a peak fit with an area fit][
  To match the tent’s peak using one mode, we would choose $A phi_1$. The best fit in integrated squared error is instead $P_1=(8A/pi^2)phi_1$. Insert these two functions into the squared-error identity. Matching the peak adds
  $ L/2 (A-8A/pi^2)^2 $
  to the integrated squared error. This number is strictly positive for a nonzero peak. A design that cares most about the hottest point may require a separate check there.
]

#practice[
+ Find all sine coefficients of $f=3phi_1-4phi_2+phi_5$ by orthogonality. What remains in $P_3$?
+ For a tent of height 10, find the midpoint values given by $P_1$ and $P_3$. Explain the sign of the third mode’s contribution.
+ A profile is antisymmetric about the midpoint, $f(L-x)=-f(x)$. Which sine coefficients must vanish?
+ A temperature deviation is a constant $A$ in the interior of the interval. Compute its Fourier sine coefficients. What value does every partial sum take at each endpoint?
+ Show that the integrated squared error decreases by exactly $(L/2)b_(N+1)^2$ when one more mode is added.
][
+ Only the named modes have nonzero coefficients, $b_1=3$, $b_2=-4$, $b_5=1$. The projection $P_3$ keeps $3phi_1-4phi_2$ and drops $phi_5$.
+ At the midpoint $P_1=80/pi^2 approx 8.11$. For the third mode both $b_3$ and $phi_3 (L/2)$ are negative, so the contribution is positive. Thus $P_3=(80/pi^2)(1+1/9) approx 9.01$.
+ For odd $n$, the sine is symmetric under reflection while $f$ changes sign. Its product with $f$ integrates to zero. All odd coefficients vanish.
+ Integrating the sine gives $b_n=2A(1-(-1)^n)/(n pi)$. Even terms vanish and odd terms equal $4A/(n pi)$. Every partial sum is zero at the endpoints. If the imposed endpoint value changes abruptly, the endpoint and interior limits deserve separate attention.
+ Write $f-P_N=(f-P_(N+1))+b_(N+1)phi_(N+1)$. The two terms are orthogonal. After squaring and integrating, the extra squared norm is $b_(N+1)^2 integral_0^L phi_(N+1)^2 dif x=(L/2)b_(N+1)^2$.
]

= Why the series works

We have a rule for measuring a mode and another for advancing it in time. Put them together. For zero endpoint values and initial deviation $f$, the proposed solution is
$ v(x,t)=sum_(n=1)^infinity b_n e^(-n^2 s)sin((n pi x)/L), quad s=(pi^2 alpha t)/L^2. $
Three questions need answers. Can we differentiate the sum? Does it give back the initial profile? How many terms should we actually compute?

== Positive time suppresses the tail

Suppose $abs(f)<=M$. The coefficient integral gives $abs(b_n)<=2M$. At scaled times $s>=s_0>0$, every term is bounded in magnitude by $2M e^(-n^2 s_0)$, uniformly in $x$. This bound even beats a geometric sequence since $n^2>=n$.

A time derivative or two space derivatives multiply each term by a constant times $n^2$. The bound still sums. Indeed the ratio of successive terms of $n^2 e^(-n^2 s_0)$ is
$ ((n+1)/n)^2 e^(-(2n+1)s_0), $
which tends to zero. Eventually the ratio stays below $1/2$. The derivative tails are then as small as we please throughout the rod, away from time zero.

This uniform control allows differentiation term by term. One justification is to integrate the derivative sums back over a finite interval. The integral of a tail is bounded by interval length times the largest tail size. We can therefore pass to the limit in the fundamental theorem of calculus. Every term solves the equation, so the sum solves it for $t>0$.

#worked[A one-mode approximation with a guarantee][
  For the tent of height 40, keep just the first mode at $s=1/2$. Omitting modes from 3 onward gives an error at every point bounded by
  $ 320/pi^2 sum_(n=3)^infinity e^(-n^2/2)/n^2
    <= 320/(9pi^2) e^(-9/2)/(1-e^(-7/2)) < 0.042. $
  We included even indices for an easy upper bound. The first term uses $n=3$. Each exponential ratio after that is at most $e^(-7/2)$. At the midpoint the estimate is $(320/pi^2)e^(-1/2) approx 19.6654$ degrees above the bath. The bound controls the error before rounding.
]

== What happens at time zero?

The smoothing factor is then one. We need an argument that the sine series represents $f$. Take a continuous profile with zero endpoints, twice continuously differentiable on finitely many closed pieces, with one-sided first and second derivatives at their ends. The tent is an example.

Change to the angle $theta=pi x/L$. On $[0,pi]$ set $g(theta)=f(L theta/pi)$. Reflect oddly across zero, $g(-theta)=-g(theta)$, then repeat with period $2pi$. The zero endpoint values make the joins continuous. In these coordinates the finite sine sum can be written
$ P_N (theta)=1/(2pi) integral_(-pi)^pi g(theta-z)D_N (z) dif z, $
where $D_N (z)=1+2sum_(n=1)^N cos(n z)$. To check this, substitute $u=theta-z$ and use periodicity to integrate over $[-pi,pi]$. Expand $cos(n(theta-u))$. The constant and cosine integrals against odd $g$ vanish. The remaining sine integrals are exactly the coefficients $b_n$ after the change of scale.

Multiplying by $sin(z/2)$ makes the sum telescope. Use
$ 2sin(z/2)cos(n z)=sin((n+1/2)z)-sin((n-1/2)z). $
Hence $D_N (z)=sin((N+1/2)z)/sin(z/2)$ away from zero. Since $integral_(-pi)^pi D_N (z)dif z=2pi$, subtracting $g(theta)$ gives
$ P_N (theta)-g(theta)=1/(2pi) integral_(-pi)^pi H(z)sin((N+1/2)z) dif z, $
where $H(z)=(g(theta-z)-g(theta))/sin(z/2)$.

Call the numerator $h(z)$. Near zero, the mean value theorem gives $h(z)/z=h'(xi)$ for some $xi$ between 0 and $z$. By the quotient rule, the derivative of $h(z)/z$ equals $(h'(z)-h'(xi))/z$. A second use of the theorem bounds its magnitude by the maximum of $abs(h'')$ on that side. As $z/sin(z/2)$ extends smoothly across zero, both $H$ and $H'$ stay bounded on each side. Elsewhere $H$ is continuously differentiable on finitely many pieces. Integrate by parts on each piece. The sine antiderivative brings a factor $1/(N+1/2)$, while the endpoint terms and integrals of $abs(H')$ before that factor are bounded independently of $N$. The error tends to zero.

#pagebreak(weak: true)
== Returning to the initial condition

For the profiles just considered, integrating the coefficient formula by parts twice on each smooth piece gives $abs(b_n)<=C/n^2$ for a fixed $C$. The first boundary terms cancel by continuity and the zero endpoints. The second boundary terms involve finitely many finite slopes. Each integration supplies a factor $L/(n pi)$.

Since $sum 1/n^2$ converges, the series tails are small uniformly even at $t=0$. To let $t$ decrease to zero, first control the tail, then let the finitely many remaining exponential factors approach one. The result is $v(x,t) arrow.r f(x)$ uniformly. This last step connects a calculation at time zero to a limit from positive time.

#plate[
  #panel(52, alt: "The graph for scaled time zero oscillates around height one. At scaled time 0.04 the middle stays close to one while both edges turn smoothly down toward zero.", {
    let p(x,y)=(8+107*x,43 - 31*y)
    seg(p(0,0),p(1,0))
    seg(p(0,0),p(0,1.28))
    seg(p(0,1),p(1,1),c:rulecolor,dash:"dashed")
    for s in (0,0.04) {
      let g(r)=range(1,12,step:2).map(j=>4/(calc.pi*j)*calc.exp(-s*j*j)*calc.sin(j*calc.pi*r)).sum()
      trace(range(241).map(i=>p(i/240,g(i/240))),c:if s==0 {rust} else {accent},dash:if s==0 {"dashed"} else {"solid"},w:1.15pt)
    }
    mark(2,10.5,[1])
    mark(2,41.5,[0])
    mark(10,46,[$0$])
    mark(112,46,[$L$])
    mark(39,24,[$s=0$  truncated],c:rust)
    mark(39,31,[$s=0.04$],c:accent)
  })
][An abrupt start lies outside the continuous-endpoint proof. Here the interior starts at 1 and both ends are fixed at 0. Sums through mode 11 overshoot near the initial jump. Positive time quickly damps the ripples.]

#practice[
+ Prove $abs(b_n)<=2M$ directly from the coefficient integral if $abs(f)<=M$.
+ For any $s>0$, show that the error after retaining modes through $N$ is at most $2M e^(-(N+1)^2 s)/(1-e^(-(2N+3)s))$.
+ Apply that estimate at $s=0.2$ and $M=10$ to show five modes guarantee error below $0.02$.
+ Calculate $D_2 (0)$ from its sum. Verify that the sine quotient gives the same limiting value as $z$ tends to zero.
+ A series with all sine modes has value zero at both ends. Why can it never converge uniformly on the closed interval to a continuous profile equal to 1 at the left end?
][
+ The absolute value of an integral is at most the integral of the absolute value. Bound $abs(f sin(n pi x/L))$ by $M$ and multiply the resulting $M L$ by $2/L$.
+ The first omitted bound is $2M e^(-(N+1)^2 s)$. For $n>=N+1$ the ratio $e^(-(2n+1)s)$ is at most $e^(-(2N+3)s)$. Sum the geometric majorant to obtain the stated result.
+ At $N=5$ we get $20e^(-7.2)/(1-e^(-2.6)) approx 0.0161$, less than $0.02$ everywhere.
+ At zero both cosines equal one, giving $1+2(1+1)=5$. The quotient $sin(5z/2)/sin(z/2)$ tends to $(5/2)/(1/2)=5$ using $(sin u)/u arrow.r 1$.
+ At the left endpoint every partial sum has error exactly one. The maximum error on the interval is therefore at least one for every partial sum. Even pointwise convergence to the desired endpoint value fails there.
]

= Keeping the heat inside

A long rod has been heated more at one end than the other. Now wrap both ends in insulation. No heat enters or leaves. The temperature should approach a common value, but which value? The fixed-end sine modes all die away. Here a lasting mode is essential.

== A measurement that never changes

With constant capacity and no source, integrate the equation along the rod. Insulation says $u_x (0,t)=u_x (L,t)=0$, so
$ (dif)/(dif t) integral_0^L u dif x=alpha [u_x]_0^L=0. $
The mean $overline(u)=1/L integral_0^L f(x) dif x$ stays fixed. For initial halves at 10 and 30 degrees, it is 20 degrees. This is the continuous counterpart of the mean for equal blocks.

The separated spatial equation remains $X''+lambda X=0$. Integrating by parts again gives $lambda>=0$. At $lambda=0$, $X$ is linear, and zero slopes at both ends force it to be constant. Its time multiplier is one.

For $lambda=q^2>0$, $X=A cos(q x)+B sin(q x)$. Now $X'(0)=0$ forces $B=0$. The other end requires $sin(q L)=0$, yielding $q=n pi/L$. Insulation chooses cosines.

#idea[Insulated expansion][
  With $s=pi^2 alpha t/L^2$ the solution has the form
  $ u=overline(u)+sum_(n=1)^infinity a_n e^(-n^2 s)cos((n pi x)/L), $
  $ a_n=2/L integral_0^L f(x)cos((n pi x)/L) dif x. $
  The constant uses $1/L$ because the squared constant 1 integrates to $L$. Each nonconstant cosine squared integrates to $L/2$. Orthogonality follows from the cosine product identity, or by extending the initial profile evenly across the origin.
]

For a continuous, piecewise twice continuously differentiable profile as in Lesson 7, reflect evenly and repeat with period $2L$. Both joins are continuous for any endpoint values. The same kernel proof recovers the initial profile, with the sine integrals now zero. At positive times the differentiated sum has zero end slopes.

If $abs(f)<=M$, then $abs(a_n)<=2M$. Since $e^(-n^2 s)<=e^(-n s)$ for $n>=1$, the whole deviation from the mean is bounded by $2M e^(-s)/(1-e^(-s))$ for $s>0$. Every point therefore tends to the same temperature.

#worked[An end thermometer can change direction][
  Suppose $f(x)=25+6cos(pi x/L)-3cos(2pi x/L)$. The mean is 25. At the left end,
  $ u(0,t)=25+6e^(-s)-3e^(-4s). $
  It begins at 28. Its derivative with respect to $s$ starts at $-6+12=6$, so it warms at first. The derivative changes sign when $e^(3s)=2$. After $s=(ln 2)/3$ this end cools toward 25. An insulated face can change temperature through exchange with the adjacent interior.
]

#plate[
  #panel(54, alt: "The initial curve has a high point in the left half and a low point near 16 at the right end. At scaled times 0.5 and 2 the profiles lie progressively closer to 25.", {
    let p(r,v)=(11+103*r,43 - 2.1*(v - 15))
    seg(p(0,15),p(1,15))
    seg(p(0,15),p(0,34))
    seg(p(0,25),p(1,25),c:muted,dash:"dotted")
    for t in (15,20,25,30) {mark(4,41.5 - 2.1*(t - 15),str(t))}
    for s in (0,0.5,2) {
      trace(range(161).map(j=>{
        let x=j/160
        p(x,25+6*calc.exp(-s)*calc.cos(calc.pi*x) - 3*calc.exp(-4*s)*calc.cos(2*calc.pi*x))
      }),c:if s==0 {accent} else if s==0.5 {rust} else {ink},w:1.15pt,dash:if s==0.5 {"dashed"} else if s==2 {"dotted"} else {"solid"})
    }
    mark(9,47,[$0$])
    mark(60,47,[$L\/2$])
    mark(113,47,[$L$])
    mark(75,0,[solid  $s=0$],c:accent)
    mark(75,6,[dashed  $s=0.5$],c:rust)
    mark(75,12,[dotted  $s=2$])
  })
][The endpoints are horizontal at every time. The signed area of the excess above 25 remains zero as the two nonconstant modes fade.]

== A bath on one end only

Put the left end in a zero-temperature bath and insulate the right. The separated conditions $X(0)=0$, $X'(L)=0$ first remove the cosine term and then require $cos(q L)=0$. Thus
$ q_n=((n+1/2)pi)/L, quad n=0,1,2,dots $
and the modes are $sin(q_n x)e^(-alpha q_n^2 t)$. The slowest rate is now $alpha pi^2/(4L^2)$, a quarter of the first rate for two fixed zero ends. Heat has only one exit.

You can also reflect a mixed rod evenly across its insulated end. The reflected rod has length $2L$ with zero values at both outer ends. Its symmetric sine modes have zero slope at the center and exactly the allowed half-integer frequencies when restricted to the original rod.

#plate[
  #panel(41, alt: "An arch climbs from zero to a peak at length L, then a dashed copy descends to zero at twice L. The two parts join with a horizontal tangent.", {
    let p(r,y)=(8+108*r,31 - 24*y)
    seg(p(0,0),p(1,0))
    seg(p(0.5,0),p(0.5,1.2),c:muted,dash:"dashed")
    trace(range(81).map(j=>p(j/160,calc.sin(calc.pi*j/160))))
    trace(range(80,161).map(j=>p(j/160,calc.sin(calc.pi*j/160))),c:rust,dash:"dashed",w:1.25pt)
    mark(10,5,[rod],c:accent)
    mark(91,5,[reflection],c:rust)
    mark(6,34,[$0$])
    mark(60,34,[$L$])
    mark(112,34,[$2L$])
    mark(51,0,[zero slope])
  })
][The lowest mixed mode fills a quarter of a sine cycle on the rod. Its even reflection makes one half-wave on the doubled interval.]

#practice[
+ An insulated rod has initial profile $18+7cos(3pi x/L)$. Give the mean, the solution, and the midpoint temperature at all times.
+ For the end thermometer in the worked example, compute the maximum temperature. Use $a=2^(-1/3)$ to simplify.
+ A rod is initially $A$ on its left half and zero on its right. For insulated ends, compute the mean and the coefficients $a_n$ by integration.
+ Swap the mixed conditions. Insulate the left end and fix the right at zero. Find the allowed spatial functions and the slowest decay rate.
+ Two rods have the same length and diffusivity. One has two fixed zero ends and one has a fixed zero end and an insulated end. Each starts in its slowest decaying mode. When the first mode has fallen to $1/16$ of its initial amplitude, what fraction remains in the second?
][
+ Every nonconstant cosine has mean zero, so the mean is 18. The solution is $18+7e^(-9s)cos(3pi x/L)$. At the midpoint the cosine is $cos(3pi/2)=0$ and the reading stays 18.
+ At $s=(ln 2)/3$, $e^(-s)=a$ and $e^(-4s)=a^4=a/2$. Substitution gives $25+(9/2)a approx 28.57$ degrees.
+ The mean is $A/2$. Integrating on $0<x<L/2$ gives $a_n=(2A/(n pi))sin(n pi/2)$. Even indices vanish and the odd coefficients alternate in sign.
+ The zero left slope selects $cos(q x)$. The right value requires $cos(q L)=0$, so $q=(n+1/2)pi/L$ with $n>=0$. The slowest rate remains $alpha pi^2/(4L^2)$.
+ The second exponential rate is one quarter of the first, so the remaining fraction is $(1/16)^(1/4)=1/2$. Both are measured relative to their own starting amplitudes.
]

= A ceiling on every prediction

A numerical simulation starts with all temperatures between 10 and 50 degrees. Both end temperatures stay in the same range. Later one interior grid point reads 53. The model has no heat source. Could a large inflow from both neighbors produce this new high?

== A local observation and a global result

At a smooth interior spatial maximum, $u_(x x)<=0$. The heat equation then gives $u_t<=0$. This seems to settle the question until we remember a flat maximum can have both derivatives zero. We also need to account for a peak that moves. A small tilt in time resolves both problems.

#idea[Maximum principle][
  Suppose $u$ is continuous on $0<=x<=L$, $0<=t<=T$, has the derivatives in the equation in the spatial interior for positive times, and solves $u_t=alpha u_(x x)$ there with $alpha>0$. Its largest value is attained somewhere on the initial line or on one of the two ends. Its smallest value has the same property.
]

#plate[
  #panel(54, alt: "A rectangle spans positions zero to L and times zero to T. A marked interior point lies well away from the initial readings and from both ends.", {
    place(top+left,dx:18mm,dy:6mm,rect(width:81mm,height:39mm,fill:wash,stroke:none))
    seg((18,6),(99,6),c:muted,dash:"dashed")
    trace(((18,6),(18,45),(99,45),(99,6)),c:accent,w:1.8pt)
    mark(8,5,[$T$])
    mark(8,43,[$0$])
    mark(11,23,[$t$])
    mark(97,48,[$L$])
    mark(45,48,[position $x$])
    mark(43,37,[initial readings],c:accent)
    mark(25,12,[possible high point],c:rust)
    point(73,22)
    seg((59,15),(73,22),c:rust)
    mark(102,22,[end],c:accent)
    mark(52,0,[final time])
  })
][Time increases upward. The solid sides and bottom supply the bounding data. The dashed final edge records an outcome.]

#worked[Make the inequality strict][
  For any $epsilon>0$ consider $w=u-epsilon t$. Then
  $ w_t-alpha w_(x x)=-epsilon. $
  The continuous function $w$ attains a maximum on the closed rectangle. Suppose a maximum occurs at a spatial interior point with positive time. There $w_(x x)<=0$. Since the value is at least as large as at immediately earlier times in the same position, $w_t>=0$. This argument even works at time $T$ using the derivative from the left.

  These signs give $w_t-alpha w_(x x)>=0$, a contradiction. Thus the maximum of $w$ lies on the solid edges. If $u<=M$ there, then $w<=M$ throughout and $u<=M+epsilon T$. Let $epsilon$ decrease to zero. Apply the result to $-u$ to obtain the lower bound.
]

The claim is a bound over all positions and times. A particular point may warm while the global maximum falls. In our simulation, a reading of 53 violates the bound. We should examine the numerical step and the implementation of the boundary values.

== Comparison, uniqueness and error

If two solutions $u$ and $v$ with the same diffusivity and source have $u<=v$ on the initial line and both ends, their difference solves the source-free equation. Applying the maximum principle to $u-v$ gives $u<=v$ throughout. This is the *comparison principle*.

If the data agree, comparison works in both directions and the solutions coincide. If the readings differ by at most $delta$ on those three edges, apply the two bounds to $u-v$. Then $abs(u-v)<=delta$ everywhere. The forward problem cannot amplify such input errors in the largest absolute difference.

#worked[Bound a source without solving the equation][
  Suppose the interior also has $0<=Q/c<=r$ and the initial and end readings never exceed $M$. Then $w=u-r t$ satisfies $w_t-alpha w_(x x)<=0$. The same tilt proof applies because subtracting $epsilon t$ still gives a strict negative inequality. Thus $u<=M+r t$. A heater capable of raising temperature by at most 2 degrees per minute can add at most 6 degrees to the bound in three minutes.
]

== A second proof using a squared quantity

Let $z$ solve the source-free equation with either zero temperatures or zero fluxes at both ends. Its squared size $E=1/2 integral_0^L z^2 dif x$ obeys
$ E'=alpha [z z_x]_0^L-alpha integral_0^L (z_x)^2 dif x. $
This comes from multiplying the equation by $z$ and integrating by parts. Either boundary condition makes the first term vanish. Hence $E'<=0$. Applied to the difference of two smooth solutions with identical data, $E(0)=0$ forces $E$ to stay zero. A continuous function of zero integrated square vanishes everywhere. This proves uniqueness for insulated ends too.

This squared quantity measures variation when we take $z=u-overline(u)$ for an insulated rod. It differs from physical heat content. The total heat stays fixed while variation decreases as long as a nonzero gradient remains.

== A rate that works for every shape

If $z(0,t)=0$, we can bound the squared size by the gradients that dissipate it. At fixed time $z(x,t)=integral_0^x z_x (y,t)dif y$. Squaring and applying the Cauchy–Schwarz inequality gives
$ z(x,t)^2 <= x integral_0^L z_x (y,t)^2 dif y. $
For $x>0$ the inequality follows by integrating the nonnegative square $(z_x (y,t)-z(x,t)/x)^2$ from 0 to $x$ and then extending the upper bound to $L$. Integrate the displayed estimate in $x$ to obtain $2E<=(L^2/2)integral_0^L z_x^2 dif y$, with the derivative evaluated at $y$.

If the other end is fixed at zero or insulated, the energy identity now gives $E'<=-(4alpha/L^2)E$. Multiplying by $e^(4alpha t/L^2)$ and integrating yields $E(t)<=E(0)e^(-4alpha t/L^2)$. This estimate works without finding a single Fourier coefficient. The true decay can be faster.

#practice[
+ Initial temperatures lie in $[12,30]$. The left end stays at 20 while the right ranges from 18 to 35. Give bounds valid for all times when there is no source.
+ Two source-free solutions with the same diffusivity start within 0.4 degree of each other. The corresponding ends stay within 0.7 degree. Bound their difference after one hour.
+ For an insulated rod initially at 40 with $Q/c=3$ everywhere, find a spatially constant solution. Explain why this example needs the source term in the bound.
+ Let $z=e^(-s)sin(pi x/L)$. Calculate $E$ and $E'$ and verify the squared-size identity directly.
+ With $z(0,t)=0$ and $z_x (L,t)=0$, can the same squared-size proof establish uniqueness? Identify the boundary term at each end.
][
+ All given initial and boundary values lie between 12 and 35. Applying the maximum principle to $u$ and $-u$ gives $12<=u<=35$.
+ The difference solves the homogeneous equation and has absolute value at most 0.7 on the three data edges. Its absolute value is at most 0.7 degree after an hour and throughout the preceding hour.
+ The field $u=40+3t$ has zero spatial slope, obeys insulation and satisfies $u_t=3$. Its maximum exceeds 40 immediately because the source adds energy throughout the rod.
+ Since the sine squared integrates to $L/2$, $E=(L/4)e^(-2s)$. With $s_t=pi^2 alpha/L^2$, $E'=-(pi^2 alpha/(2L))e^(-2s)$. Squaring $z_x=(pi/L)e^(-s)cos(pi x/L)$ and integrating gives the same result after multiplying by $-alpha$.
+ Yes. At the left $z z_x=0$ because $z=0$, and at the right $z z_x=0$ because $z_x=0$. The boundary term vanishes, so a difference with zero starting data has zero squared size forever.
]

= A pulse on an endless wire

Imagine a thin wire so long that we ignore its ends. At time zero, add a narrow pulse of heat near the origin. Measure temperature above the earlier uniform level. In a wire of constant area and capacity, the area under the resulting temperature graph is proportional to the added energy. What shape could spread out while keeping this area fixed?

== Use the diffusion length

Look for the response $K$ to an ideal pulse of unit area. At positive times the natural width is proportional to $sqrt(alpha t)$. Keeping area one suggests that the height should be proportional to its reciprocal. Try
$ K(x,t)=1/sqrt(alpha t) F(z), quad z=x/sqrt(alpha t). $
The factor outside makes $integral_(-infinity)^infinity K(x,t)dif x=integral_(-infinity)^infinity F(z)dif z$ after a change of variables. Now $z_t=-z/(2t)$ and $z_x=1/sqrt(alpha t)$. Thus
$ K_t=-(F+z F')/(2t sqrt(alpha t)), quad alpha K_(x x)=F''/(t sqrt(alpha t)). $
Equating the two gives $2F''+z F'+F=0$. This is the derivative of $2F'+z F$. Since we want an even, smooth shape around zero, $F'(0)=0$. The constant of integration is zero. Separating $F'/F=-z/2$ for a positive profile gives $F=C e^(-z^2/4)$.

#worked[Give the pulse area one][
  To evaluate $I=integral_(-infinity)^infinity e^(-u^2)dif u$, multiply by a second copy with variable $v$. Squaring with cutoffs $plus.minus R$ gives the integral of $e^(-(u^2+v^2))$ on a square between disks of radii $R$ and $sqrt(2)R$. Both disks give the same limit. On a thin circular ring of radius $r$ the integrand is $e^(-r^2)$, and the area element is circumference times thickness. Therefore
  $ I^2=integral_0^infinity 2pi r e^(-r^2) dif r=pi. $
  Take the positive root. With $u=z/2$ the integral of $e^(-z^2/4)$ is $2sqrt(pi)$. Hence $C=1/(2sqrt(pi))$.
]

#block(breakable: false)[
The resulting *heat kernel* on the whole line is
$ K(x,t)=1/sqrt(4pi alpha t) e^(-x^2/(4alpha t)), quad t>0. $
]
As time approaches zero, the peak grows without bound and the width shrinks. The ideal start has unit area concentrated at one point. It is understood through this limit of narrowing profiles.

#plate[
  #panel(59, alt: "Bell curves centered at zero broaden and flatten from time 0.5 through 2 to 8. The peak at time 8 is one quarter of the first peak.", {
    let p(x,y)=(62+8*x,50 - 100*y)
    seg(p(-7,0),p(7,0))
    seg(p(0,0),p(0,0.46),c:rulecolor,dash:"dotted")
    for x in (-6,-4,-2,0,2,4,6) {mark(60+8*x,53,str(x))}
    for (t,c,style) in ((0.5,accent,"solid"),(2,rust,"dashed"),(8,muted,"dotted")) {
      trace(range(-180,181).map(j=>{
        let x=j/26
        p(x,calc.exp(-x*x/(4*t))/calc.sqrt(4*calc.pi*t))
      }),c:c,dash:style,w:1.3pt)
    }
    mark(8,6,[solid   $t=0.5$],c:accent)
    mark(8,14,[dashed   $t=2$],c:rust)
    mark(8,22,[dotted   $t=8$],c:muted)
    mark(116,53,[$x$])
    mark(63,1,[$K$])
  })
][With $alpha=1$, multiplying time by four doubles every width measured at a fixed fraction of the peak and halves the peak itself. Each complete curve has area one.]

#worked[A distant sensor][
  A pulse of area $A>0$ starts at $x=a$. Its contribution to a sensor at $x=b$ is $A K(b-a,t)$. Write $d=abs(b-a)>0$. The logarithm of this reading has derivative
  $ -1/(2t)+d^2/(4alpha t^2). $
  It is positive before $t=d^2/(2alpha)$ and negative afterward. The time of the highest reading grows as the square of distance. The ideal diffusion equation predicts a positive contribution at every distance for every positive time, however small the early contribution may be.
]

== Assemble a whole profile from pulses

A thin portion of a starting graph near $y$ has area about $f(y) Delta y$. Shift a copy of $K$ to $y$, weight it by this area and add all the contributions. The limit is the *convolution*
$ u(x,t)=integral_(-infinity)^infinity K(x-y,t)f(y) dif y. $
For bounded continuous $f$ this is a weighted average. The kernel is nonnegative and has integral one in $y$. At fixed positive time its derivatives are polynomials times rapidly decreasing exponentials. On a small closed window around any $(x,t)$ with $t>0$, these derivatives have an integrable bound independent of the chosen point. Differentiation under the integral therefore gives $u_t=alpha u_(x x)$.

To recover the initial reading at $x$, subtract $f(x)$ inside the integral and set $z=(x-y)/sqrt(alpha t)$. The difference becomes
$ integral_(-infinity)^infinity F(z)(f(x-z sqrt(alpha t))-f(x)) dif z. $
Choose $R$ so the area of $F$ outside $[-R,R]$ is tiny. If $abs(f)<=M$, that outer contribution is at most $2M$ times the tiny area. On the remaining interval, $abs(z)sqrt(alpha t)<=R sqrt(alpha t)$ tends to zero, and continuity makes the difference of readings uniformly small there. The total error tends to zero.

#practice[
+ Verify directly that $K_x=-x K/(2alpha t)$ and use it to check $K_t=alpha K_(x x)$.
+ At what distances from the origin is the kernel exactly half its peak height? How does the distance change when $t$ is multiplied by nine?
+ A pulse is detected 12 centimeters away on a wire with $alpha=2$ square centimeters per second. When is the peak reading? When would the peak occur 24 centimeters away?
+ Express the solution for two ideal pulses, of areas 3 and 5 at $-2$ and $4$. Find its total area and the reading at $x=1$.
+ For an initial profile $f(x)=B$ everywhere, evaluate the convolution. Why is the result independent of time?
][
+ Differentiate the exponent to get $K_x=-x K/(2alpha t)$. Another derivative gives $K_(x x)=(x^2/(4alpha^2 t^2)-1/(2alpha t))K$. The time derivative is $(x^2/(4alpha t^2)-1/(2t))K$, which equals $alpha K_(x x)$.
+ Divide by the peak to get $e^(-x^2/(4alpha t))=1/2$. Thus $abs(x)=2sqrt(alpha t ln 2)$. Multiplying time by nine triples this distance.
+ Use $d^2/(2alpha)$. At 12 centimeters this gives $144/4=36$ seconds. Doubling the distance gives $576/4=144$ seconds.
+ The response is $3K(x+2,t)+5K(x-4,t)$. Each shifted kernel has unit area, so the total is 8. At $x=1$ the distances are both 3 and the kernel is even, giving $8K(3,t)$.
+ Take $B$ outside the integral. The kernel integrates to one, so $u(x,t)=B$. There is no temperature gradient to drive a change.
]

= A boundary built by reflection

A wire occupies $x>0$. A narrow pulse starts at $a>0$. The whole-line kernel would let heat diffuse into $x<0$, but the actual wire stops at zero. Can we place a second, imaginary pulse so that the combined field satisfies the boundary rule exactly?

== Two images of the same pulse

At $x=0$, $K(-a,t)$ and $K(a,t)$ are equal because $K$ is even in distance. Their spatial derivatives have opposite signs. Subtract the shifted kernels to cancel the value, or add them to cancel the slope.

#plate[
  #panel(74, alt: "For a fixed end at zero the reflected bump lies below the axis. For an insulated end the two bumps are mirror images above the axis.", {
    let p(x,y,h)=(62+13*x,h - 16*y)
    for (h,b) in ((20,-1),(60,1)) {
      seg((7,h),(117,h))
      seg((62,h - 19),(62,h+12),c:muted,dash:"dotted")
      let f(x)=calc.exp(-(x - 1.45)*(x - 1.45)/2)+b*calc.exp(-(x+1.45)*(x+1.45)/2)
      trace(range(-82,1).map(j=>p(j/20,f(j/20),h)),c:rust,dash:"dashed",w:1.1pt)
      trace(range(0,83).map(j=>p(j/20,f(j/20),h)))
      point(..p(0,f(0),h))
    }
    mark(7,3,[opposite image],c:rust)
    mark(87,24,[fixed zero])
    mark(7,36,[same image],c:rust)
    mark(84,64,[insulated])
    mark(59,65,[$0$])
    mark(113,65,[$x$])
  })
][The dotted line is the end of the wire. The dashed extension is imaginary. The upper curve crosses zero at the end and the lower curve has a horizontal tangent there.]

For a unit pulse the responses on $x>0$ are
$ K_D (x,a,t)=K(x-a,t)-K(x+a,t), $
$ K_N (x,a,t)=K(x-a,t)+K(x+a,t). $
Each solves the heat equation by superposition. The image is centered outside the physical interval. Its contribution at each fixed positive position tends to zero as $t$ decreases to zero. For a pulse well away from the end at early times, both profiles look much like a single whole-line pulse near its center.

#worked[How much stays in the wire?][
  Integrate $K_N$ over $x>0$. After translating the two integrals, we obtain
  $ integral_(-a)^infinity K(z,t)dif z+integral_a^infinity K(z,t)dif z=1 $
  by symmetry. The insulated wire keeps all its area. With subtraction instead, the remaining area for a zero-temperature end is
  $ integral_(-a)^a K(z,t) dif z. $
  The integral is positive, smaller than one and tends to zero as the pulse spreads. Lost area corresponds to heat transferred to the bath.
]

== A sudden cold bath

Suppose the wire starts at a uniform excess $B>0$ for $x>0$, and its left end is suddenly held at zero. Sum the fixed-value responses over all starting positions $a>0$, each weighted by $B dif a$. With the same translations as before,
$ u(x,t)=B integral_(-x)^x K(z,t) dif z. $
Use $r=z/(2sqrt(alpha t))$. The resulting integral is common enough to have a name, the *error function*,
$ "erf"(w)=2/sqrt(pi) integral_0^w e^(-r^2) dif r. $
We have
$ u(x,t)=B "erf"(x/(2sqrt(alpha t))). $
At the end this gives zero. At any fixed $x>0$, as $t$ decreases to zero the upper limit tends to infinity and the reading approaches $B$. These two limits disagree at the corner. The idealized sudden change deliberately prescribes different temperatures there before and after contact.

#plate[
  #panel(55, alt: "Three curves rise from zero toward one with increasing distance from the cold end. The curve for time 0.25 rises fastest and the one for time 4 rises slowest.", {
    let p(x,v)=(11+16.5*x,44 - 37*v)
    seg(p(0,0),p(6.25,0))
    seg(p(0,0),p(0,1.1))
    for v in (0.5,1) {
      seg(p(0,v),p(6.2,v),c:rulecolor,dash:"dotted")
      mark(2,42.5 - 37*v,str(v))
    }
    for (t,c,dash) in ((0.25,accent,"solid"),(1,rust,"dashed"),(4,ink,"dotted")) {
      let h=0.04/(2*calc.sqrt(t))
      let val=0.0
      let pts=(p(0,0),)
      for j in range(1,151) {
        let w=(j - 0.5)*h
        val += 2/calc.sqrt(calc.pi)*h*calc.exp(-w*w)
        pts.push(p(j*0.04,val))
      }
      trace(pts,c:c,dash:dash,w:1.25pt)
    }
    for i in range(7) {mark(10+16.5*i,47,str(i))}
    mark(116,47,[$x$])
    mark(77,27,[solid  $t=0.25$],c:accent)
    mark(77,33,[dashed  $t=1$],c:rust)
    mark(77,39,[dotted  $t=4$])
  })
][Fraction of the starting excess left at each position, with $alpha=1$. At later times a given fraction occurs farther from the cold end.]

== Reading a contact experiment

Now join two long pieces of the same material at zero. The initial left and right temperatures are $T_l$ and $T_r$. At the contact, symmetry of the kernel puts half the weight on each starting temperature. Therefore $u(0,t)=(T_l+T_r)/2$ at every positive time. On the right we may subtract this fixed contact temperature and use the cold-bath formula with a signed starting difference. On the left use reflection.

#worked[A temperature contour moves][
  Join pieces at 80 and 20 degrees, so the contact remains at 50 degrees. On the cooler right side the field is
  $ u=50-30 "erf"(x/(2sqrt(alpha t))). $
  Suppose a sensor 3 centimeters from the join first reads 35 after 12 seconds. The equation for 35 fixes the argument of the error function because its derivative is positive. For the same reading at 6 centimeters, $x/sqrt(t)$ must stay fixed. Doubling the distance therefore gives 48 seconds. We never needed a table of error-function values.
]

== When the materials differ

Suppose the pieces have different conductivities and capacities but the same cross section and perfect contact. Try a constant contact temperature $T_c$ and separate error-function profiles on each side. The right-hand expression is
$ T_c+(T_r-T_c)"erf"(x/(2sqrt(alpha_r t))). $
The left uses $T_l$, $alpha_l$ and $-x$ in place of $x$. Both match the proposed contact temperature. To check the model we still need to match the rightward heat fluxes.

Because $"erf"'(0)=2/sqrt(pi)$, the rightward flux at zero from the left piece is $(k_l (T_l-T_c))/sqrt(pi alpha_l t)$. The right piece receives $(k_r (T_c-T_r))/sqrt(pi alpha_r t)$. Equate these expressions and cancel the shared time dependence. Writing $e=k/sqrt(alpha)=sqrt(k c)$ for each material gives
$ T_c=(e_l T_l+e_r T_r)/(e_l+e_r). $
The equality of fluxes is now satisfied for all positive times. The material with larger $e$ has more influence on the contact temperature. For identical pieces the simple mean returns.

#practice[
+ Differentiate the two kernel combinations at zero. Which one has zero derivative, and why?
+ For $x,a>0$ prove $K_D (x,a,t)>0$. Use the relative distances to the real and imaginary pulses.
+ Express the fraction of the original pulse area left in a wire with a zero end in terms of the error function. What happens if both $a$ and $sqrt(t)$ are doubled?
+ For the sudden cold bath, calculate the outward flux at $x=0$. How does it change between time $t$ and time $4t$?
+ Join identical wires with initial temperatures 10 on the left and 70 on the right. Give the field for $x>0$ and check both the contact value and the remote value. How would the contact temperature change if the left material had twice the value of $e$ of the right?
][
+ The derivative $K_x$ is odd. Thus $K_x (-a,t)+K_x (a,t)=0$ for the insulated sum. In the difference the derivatives reinforce, giving $-2K_x (a,t)$, positive for $a>0$.
+ Since $abs(x-a)<x+a$ for positive $x,a$, the first Gaussian has smaller squared distance and greater value. Their difference is positive even though the image has a negative weight.
+ Substitute $r=z/(2sqrt(alpha t))$ in the area integral from $-a$ to $a$. The result is $"erf"(a/(2sqrt(alpha t)))$. Doubling both $a$ and $sqrt(t)$ leaves this fraction unchanged.
+ Differentiating the upper limit gives $u_x (0,t)=B/sqrt(pi alpha t)$. At a left end the outward flux is $k u_x$, so its magnitude is $k B/sqrt(pi alpha t)$. Replacing $t$ by $4t$ halves the flux.
+ The contact value is $(10+70)/2=40$. On the right, $u=40+30 "erf"(x/(2sqrt(alpha t)))$. At zero the added part vanishes. Far to the right the error function tends to one and the value approaches 70. With twice the weight on the left, the contact would be $(2(10)+70)/3=30$ degrees.
]

= Turning the heater on and off

A thin strip is held at zero excess temperature at both ends. A patterned heater supplies energy throughout the interior. If the heater is left on, will the temperature keep rising? Once it is switched off, how much of each earlier input still matters?

Write the heating rate per unit heat capacity as $g(x,t)=Q(x,t)/c$. Then
$ u_t=alpha u_(x x)+g(x,t), quad u(0,t)=u(L,t)=0. $

== Project the source and the response

Let $phi_n (x)=sin(n pi x/L)$ and $lambda_n=alpha(n pi/L)^2$. In this lesson $lambda_n$ includes diffusivity and is a decay rate per unit time. Define
$ a_n (t)=2/L integral_0^L u(x,t)phi_n (x) dif x, $
$ g_n (t)=2/L integral_0^L g(x,t)phi_n (x) dif x. $
Multiply the equation by $2phi_n/L$ and integrate. For a smooth solution the left side is $a'_n$. Integrate the second derivative on the right twice,
$ integral_0^L u_(x x) phi_n dif x = [u_x phi_n - u phi'_n]_0^L
  + integral_0^L u phi''_n dif x. $
At the ends both $u$ and $phi_n$ vanish. Since $phi''_n=-(n pi/L)^2 phi_n$, the remaining equation is
$ a'_n+lambda_n a_n=g_n (t). $
Each spatial projection responds as its own first-order system. This derivation obtains the coefficient equation directly by integration and works even before we sum a series.

#worked[Track a single pattern][
  Suppose $g=6sin(pi x/L)$ degrees per minute, the strip starts with zero excess and $lambda_1=0.2$ per minute. Only the first mode is driven. Its amplitude solves $a'+0.2a=6$ with $a(0)=0$. Multiplying by $e^(0.2t)$ gives $(e^(0.2t)a)'=6e^(0.2t)$. Integration gives
  $ u(x,t)=30(1-e^(-0.2t))sin(pi x/L). $
  The center approaches 30 degrees above the bath. As the hill grows, its downward curvature increases in magnitude until conduction balances the input.
]

== A memory of every earlier minute

Multiplying the general coefficient equation by $e^(lambda_n t)$ and integrating from zero gives
$ a_n (t)=a_n (0)e^(-lambda_n t)+integral_0^t e^(-lambda_n (t-r))g_n (r) dif r. $
Each contribution made at time $r$ decays for time $t-r$. Fine spatial patterns have larger $lambda_n$, so they lose memory of early input more quickly.

For the single heater, switch off at minute ten. The temperature at the center then equals $30(1-e^(-2)) approx 25.94$. From that instant the coefficient follows the free equation, giving
$ a_1 (t)=30(1-e^(-2))e^(-0.2(t-10)), quad t>=10. $
At the switching time the temperature stays continuous. Its time derivative drops by the former input rate where the heater was acting.

#plate[
  #panel(56, alt: "The center excess rises from zero to about 26 degrees by minute 10, when the heater switches off. It then falls to about one degree by minute 25.", {
    let p(t,v)=(10+4*t,46 - 1.32*v)
    seg(p(0,0),p(25,0))
    seg(p(0,0),p(0,33))
    for v in (10,20,30) {
      seg(p(0,v),p(25,v),c:rulecolor,dash:"dotted")
      mark(3,44.5 - 1.32*v,str(v))
    }
    for t in (0,5,10,15,20,25) {mark(8+4*t,49,str(t))}
    seg(p(10,0),p(10,30),c:muted,dash:"dashed")
    let v(t)=30*(1 - calc.exp(-0.2*calc.min(t,10)))*calc.exp(-0.2*calc.max(0,t - 10))
    trace(range(101).map(i=>p(i/10,v(i/10))))
    trace(range(100,251).map(i=>p(i/10,v(i/10))),c:rust,w:1.35pt)
    point(..p(10,v(10)))
    mark(23,1,[heater on],c:accent)
    mark(59,1,[heater off],c:rust)
    mark(116.5,49,[min])
  })
][At the center the slope changes suddenly at minute ten. The guide at 30 is the steady excess that would be reached in the limit with continuous heating.]

== Moving boundary temperatures

An input can also act through the ends. Suppose $u(0,t)=A(t)$ and $u(L,t)=B(t)$. Subtract a line joining the two current end readings,
$ p(x,t)=A(t)+(B(t)-A(t))x/L. $
Then $v=u-p$ has zero end values. Its spatial second derivative matches that of $u$, but its time derivative has an extra term. The transformed equation is
$ v_t=alpha v_(x x)+g-p_t. $
Subtracting a time-dependent line creates a new interior forcing term. Dropping that term would treat the entire rod as if it adjusted to its new endpoints instantly.

#worked[Both baths warm at the same speed][
  Set $A=B=R t$ with $R>0$ and $g=0$. Then $v_t=alpha v_(x x)-R$. A steady deviation $S$ satisfies $S''=R/alpha$ with zero ends. Hence
  $ S(x)=-R/(2alpha)x(L-x). $
  The field $u=R t+S(x)$ exactly follows the moving ends with a fixed lag in the interior. A different initial profile adds a transient solving the zero-end heat equation. At the midpoint the eventual lag is $R L^2/(8alpha)$.
]

#practice[
+ A rod starts cold. Its heater supplies $g=10phi_1$, with $lambda_1=0.5$ per minute. Find the time to reach a center excess of 15 degrees.
+ In the ten-minute switching example, when does the center fall back to 10 degrees above the bath? Distinguish elapsed cooling time from time since the start.
+ Suppose $g=3phi_1+2phi_2$ is constant in time and $lambda_1=1$. Find the steady amplitudes and verify the result by substitution.
+ If $A(t)=0$ and $B(t)=2t$ with no heater, find the forcing after the boundary subtraction. What sign do you expect for the deviation if the rod starts at zero?
+ A single mode starts at zero and is driven by $g_n (t)=G e^(-lambda_n t)$. Evaluate the memory integral and determine when its amplitude reaches its maximum for $G>0$.
][
+ The equilibrium amplitude is $10/0.5=20$. Solve $20(1-e^(-0.5t))=15$ to find $e^(-0.5t)=1/4$, so $t=2 ln 4 approx 2.77$ minutes.
+ With elapsed cooling time $d$, solve $30(1-e^(-2))e^(-0.2d)=10$. Thus $d=5 ln(3(1-e^(-2))) approx 4.77$ minutes. The original clock reads about 14.77 minutes.
+ The second decay rate is 4. At steady state $a_1=3/1=3$ and $a_2=2/4=1/2$. Applying $alpha partial_(x x)$ to $3phi_1+(1/2)phi_2$ gives $-3phi_1-2phi_2$, canceling the input.
+ Subtract $p=2t x/L$. The new forcing is $-p_t=-2x/L$, nonpositive. With zero initial and boundary deviations, the upper-bound argument gives $v<=0$. The interior lags behind the line joining the baths.
+ The product inside the integral becomes $G e^(-lambda_n t)$, independent of $r$. Integration gives $a_n (t)=G t e^(-lambda_n t)$. Its derivative has the sign of $1-lambda_n t$, so the maximum occurs at $1/lambda_n$.
]

= Heat on a rectangular plate

A thin rectangular tile is insulated across its broad faces. Heat can spread toward four edges. A point can be as hot as both its left and right neighbors and still cool rapidly. To know why, inspect the neighbors above and below as well.

== Curvature in two directions

For an isotropic material the same conductivity applies in every direction. Balance heat across a small rectangle. The difference between the fluxes through its vertical sides contributes $k u_(x x)$ per unit volume. The difference through its horizontal sides contributes $k u_(y y)$. With constant properties and no source,
$ u_t=alpha(u_(x x)+u_(y y))=alpha Delta u. $
The sum $Delta u$ is the *Laplacian*. Both curvatures matter. The surface $u=30+x^2-y^2$ is a saddle. Its two curvatures are 2 and $-2$, so they cancel. With its boundary values held fixed, this field is steady despite having slopes in both directions.

#worked[One local reading][
  At a point in a plate, suppose a horizontal section has curvature $-5$ and a vertical section has curvature 8 in degrees per square centimeter. With $alpha=0.4$ square centimeter per second the warming rate is $0.4(-5+8)=1.2$ degrees per second. A horizontal line of sensors alone could suggest the opposite sign.
]

== Fit a mode to all four edges

Consider $0<x<a$, $0<y<b$, with zero temperature deviation on all edges. A product of two sine functions vanishes on each edge,
$ Phi_(m n)(x,y)=sin((m pi x)/a)sin((n pi y)/b), $
where $m,n$ are positive integers. Differentiating twice in $x$ multiplies by $-(m pi/a)^2$. Differentiating twice in $y$ adds a second such contribution. Hence the mode evolves as $e^(-lambda_(m n)t)Phi_(m n)$ with
$ lambda_(m n)=alpha pi^2 ((m/a)^2+(n/b)^2). $
The slowest rate is $lambda_(1 1)$. Increasing either side length slows the decay, but making one side extremely long still leaves heat a route to the other two edges.

#plate[
  #panel(48, alt: "Mode (1, 1) is positive inside. Mode (2, 1) has positive left and negative right halves. Mode (2, 2) is positive at lower left and upper right, negative in the other two quarters.", {
    for (j,pair) in ((1,1),(2,1),(2,2)).enumerate() {
      let (m,n)=pair
      let x0=3+42*j
      for a in range(24) {
        for b in range(24) {
          let v=calc.sin(m*calc.pi*(a+0.5)/24)*calc.sin(n*calc.pi*(b+0.5)/24)
          let shade=if v>0 {accent} else {rust}
          place(top+left,dx:(x0+1.4*a)*1mm,dy:(2+1.4*(23 - b))*1mm,
            rect(width:if a==23 {1.4mm} else {1.68mm},height:if b==0 {1.4mm} else {1.68mm},stroke:none,fill:shade.lighten((1 - calc.abs(v))*100%)))
        }
      }
      place(top+left,dx:x0*1mm,dy:2mm,rect(width:33.6mm,height:33.6mm,stroke:0.6pt+ink,fill:none))
      for h in range(m) {
        for k in range(n) {
          let i=x0+33.6*(h+0.5)/m
          let j=35.6 - 33.6*(k+0.5)/n
          seg((i - 1.7,j),(i+1.7,j),c:white,w:1.2pt)
          if calc.rem(h+k,2)==0 {seg((i,j - 1.7),(i,j+1.7),c:white,w:1.2pt)}
        }
      }
      mark(x0+11.5,40,[$(#m,#n)$])
    }
  })
][Top views of three square-plate modes, with $x$ increasing to the right and $y$ upward. Signs show deviations from a reference temperature. White seams are zero lines separating lobes.]

For a starting profile $f(x,y)$, multiply by a product mode and integrate first in one coordinate and then the other. Orthogonality in each coordinate cancels the unwanted terms. The squared norm is $(a/2)(b/2)$, so the coefficient is
$ c_(m n)=4/(a b) integral_0^b integral_0^a f(x,y)Phi_(m n)(x,y) dif x dif y. $
On a square, $(2,1)$ and $(1,2)$ have the same decay rate despite different shapes. Their sum therefore keeps its shape as it decays. A measurement of the exponential rate alone would not distinguish them.

== A steady edge pattern

Hold three edges at zero and the top edge $y=b$ at $A sin(pi x/a)$. A steady field solves $Delta S=0$, called Laplace’s equation. Try $S=sin(pi x/a)Y(y)$. Write $q=pi/a$. The two second derivatives must cancel, so $Y''=q^2 Y$, with $Y(0)=0$ and $Y(b)=A$.

#worked[How far does a heated edge reach?][
  The exponentials $e^(q y)$ and $e^(-q y)$ both solve the equation for $Y$. Half their difference is $sinh(q y)$ and vanishes at zero. Normalizing at $b$ gives
  $ S(x,y)=A sin(q x)sinh(q y)/sinh(q b). $
  For a square of side $a$, the center value is $A sinh(pi/2)/sinh(pi)$. Use $sinh(2z)=2sinh(z)cosh(z)$, with $cosh(z)=(e^z+e^(-z))/2$, to get $A/(2cosh(pi/2)) approx 0.199A$. The center receives about one fifth of the peak edge temperature above the reference.
]

To study the approach to this steady field, subtract $S$. The remaining time-dependent problem has all four edges at zero and a known initial deviation. We can then use the same product modes as before.

== When can a strip be treated as a rod?

Fix the two ends $x=0,a$ at zero and insulate the sides $y=0,b$. Cosines in $y$ enforce the zero side slopes. A mode now has shape
$ sin((m pi x)/a)cos((n pi y)/b), quad m>=1, quad n>=0. $
The same rate formula applies, but now $n=0$ is allowed. Those modes have no variation across the width and obey exactly the rod equation.

Take $a=10b$. For the same first sine along the length, compare $n=1$ with $n=0$. The ratio of rates is $(1/a^2+1/b^2)/(1/a^2)=101$. By the time the width-independent pattern has faded by half, the first crosswise variation has fallen to $2^(-101)$ of its original size. This calculation explains how a thin insulated strip can quickly become nearly uniform across its width.

#practice[
+ Find the source-free time derivative for the instantaneous profile $u=40-3x^2+y^2$ with $alpha=0.25$. Is it steady?
+ On a plate with $a=2$, $b=1$, compare the decay rates of modes $(2,1)$ and $(1,2)$. Which persists longer?
+ Sketch the interior zero lines of $Phi_(3 2)$ and count the regions of constant sign. How many of the regions are positive?
+ A square plate starts with $f=6Phi_(1 1)+2Phi_(2 1)$. Find the center temperature as a function of time. Why does the center miss one term?
+ If the top edge is instead held at $A sin(3pi x/a)$, write the steady solution and compare the magnitude at the center of a square with the first-pattern case.
][
+ The curvatures are $-6$ and 2, so $u_t=0.25(-6+2)=-1$. It is cooling at that instant.
+ Divide both rates by $alpha pi^2$. The first gives $(2/2)^2+1=2$ and the second $(1/2)^2+4=4.25$. The smaller rate, for $(2,1)$, persists longer.
+ The vertical zeros are $x=a/3,2a/3$ and the horizontal zero is $y=b/2$. These split the plate into six rectangles. The signs alternate in each row and column, with three positive rectangles.
+ At the center $sin(pi/2)=1$ but $sin pi=0$. Thus the reading is $6e^(-2alpha pi^2 t/a^2)$ because the second pattern has a zero line through the sensor.
+ Use $q=3pi/a$ and $S=A sin(q x)sinh(q y)/sinh(q b)$. With $b=a$, the center is $-A/(2cosh(3pi/2))$. Its magnitude is smaller because $cosh$ increases for positive arguments. A finer edge pattern penetrates less deeply.
]

= Calculating on a grid

A strip has an initial temperature profile recorded at a row of sensors. The data are irregular and a short Fourier sum is awkward. How can we predict the next set of readings using only nearby values? The five metal blocks already gave us a clue.

== Approximate the flux difference

Use positions $x_j=j h$, $j=0,dots,N$, with $N h=L$, and times $t_n=n d$. Let $U_j^n$ approximate $u(x_j,t_n)$. The right slope is about $(U_(j+1)^n-U_j^n)/h$. Subtract the left slope and divide by $h$ again to estimate the second derivative. Advance time with the current rate,
$ U_j^(n+1)=U_j^n+r(U_(j-1)^n-2U_j^n+U_(j+1)^n), $
where $r=alpha d/h^2$. This is the forward Euler method with a centered spatial difference. Set endpoint values from the boundary rule at each new time.

#plate[
  #panel(43, alt: "The update at position j receives weight r from each neighboring old value and weight one minus twice r from the old value directly below.", {
    for (x,label) in ((19,[$U_(j-1)^n$]),(62,[$U_j^n$]),(105,[$U_(j+1)^n$])) {
      seg((x,30),(62,9),c:muted,w:0.85pt)
      point(x,30,c:accent)
      mark(x - 5,35,label)
    }
    point(62,9)
    mark(56,0,[$U_j^(n+1)$],c:rust)
    mark(33,14,[$r$])
    mark(65,18,[$1-2r$])
    mark(88,14,[$r$])
    mark(2,28,[old])
    mark(2,5,[new])
  })
][All three inputs come from the old row. Store a separate new row so a value just calculated cannot slip into its neighbor’s update.]

#worked[Two steps with fixed ends][
  Use $r=1/4$ and the row $0,0,80,0,0$. The weights from left to right are $1/4,1/2,1/4$. The middle value becomes $40$, and each adjacent interior value becomes $20$. Keep both endpoints at zero.

  On the next step the middle gives $(20+2(40)+20)/4=30$. The neighbor on its left gives $(0+2(20)+40)/4=20$, with the same result on the right. We have $0,20,30,20,0$. Declining interior heat is consistent with cold ends that carry energy away.
]

== The size of a stable step

When $0<=r<=1/2$, the weights are nonnegative and add to one. The update is a weighted average. A new interior value cannot exceed the old maximum or fall below the old minimum. This is a discrete maximum principle. The same argument bounds differences between two numerical solutions. At fixed spatial resolution, choose
$ d<=h^2/(2alpha). $
Halving $h$ reduces this upper bound by four.

At $r=0.6$, the center weight is $-0.2$. Starting with the same row, the new center is $-16$ and its neighbors become 48. The negative excess contradicts the continuous maximum principle. On a long grid with alternating values $+1,-1,+1,dots$, the multiplier in the interior is $1-4r=-1.4$, amplifying the alternating error.

#plate[
  #table(columns: 4,
    table.header([Update], [Left interior], [Center], [Right interior]),
    [Start], [0], [80], [0],
    [$r=0.25$, step 1], [20], [40], [20],
    [$r=0.25$, step 2], [20], [30], [20],
    [$r=0.6$, step 1], [48], [$-16$], [48],
    [$r=0.6$, step 2], [$-19.2$], [60.8], [$-19.2$])
][The two runs use different time steps on the same spatial grid. The alternating signs expose the failure of the larger step.]

== Does a stable calculation approach the answer?

Assume enough smoothness for Taylor expansions with bounded derivatives up to order two in time and four in position. The forward time difference has error bounded by a constant times $d$. In the centered second difference the odd spatial powers cancel. The leading neglected terms are of order $h^4$ before division by $h^2$, hence of order $h^2$ afterward.

Starting from exact readings, one time update therefore has error at most $C d(d+h^2)$ for a fixed constant $C$. With stable weights an existing maximum error cannot grow during the averaging part. Over $T/d$ steps, exact boundary data give an error at most $C T(d+h^2)$. As $h$ decreases, choosing $d$ proportional to $h^2$ makes the global error shrink like $h^2$ for such smooth data.

== Use the next row’s slopes

Backward Euler evaluates the second difference on the new row,
$ -r U_(j-1)^(n+1)+(1+2r)U_j^(n+1)-r U_(j+1)^(n+1)=U_j^n. $
Solve all new values together. If an interior point gives the new maximum, its new second difference is nonpositive. Thus the maximum is at most the old value there. The analogous minimum bound holds. This gives stability for every $r>0$, though large steps may sacrifice accuracy.

#worked[A three-unknown solve][
  For the original cold ends and hot center, use backward Euler with $r=1$. By symmetry write the new row as $0,a,b,a,0$. Its equations reduce to
  $ 3a-b=0, quad 3b-2a=80. $
  Substitution gives $a=80/7$ and $b=240/7$. Both are between 0 and 80. The explicit method at the same step size would have produced a center of $-80$.
]

== Test a calculation against an exact mode

Set $L=alpha=1$ and start with $sin(pi x)$. At time $1/64$ the exact center value is $e^(-pi^2/64) approx 0.85709$. With $h=1/4$ and $r=1/4$, a single step takes us there. The center update gives $1/2+sqrt(2)/4 approx 0.85355$.

Halving $h$ at fixed $r$ requires four steps. By the addition identities, the neighboring sines sum to $2cos(pi h)$ times the central sine. Thus each update multiplies the profile by $(1+cos(pi h))/2$. Four steps give $((1+cos(pi/8))/2)^4 approx 0.85623$. The error fell from $0.00354$ to $0.00086$, close to a factor of four.

#practice[
+ For $h=0.5$ centimeter and $alpha=0.2$ square centimeter per second, find the largest time step allowed by the explicit averaging rule. Repeat for $h=0.25$.
+ With $r=0.4$, update the row $0,10,30,20,0$ once. Find what the center would incorrectly become if the left new value were used immediately.
+ Prove that a linear temperature profile with fixed endpoints stays unchanged after every explicit step.
+ For an alternating row at $r=1/2$, what does one step do to interior values away from the ends? Are the oscillations damped?
+ With zero ends and one interior value 60, compare explicit and backward Euler updates at $r=2$.
][
+ The bound $d<=h^2/(2alpha)$ gives $0.25/0.4=0.625$ second. Halving the spacing gives $0.0625/0.4=0.15625$ second, one quarter as large.
+ The weights are $0.4,0.2,0.4$. The correct row is $0,14,18,16,0$. Substituting 14 for the old 10 at the center gives $0.4(14)+0.2(30)+0.4(20)=19.6$. This error depends on the direction of the sweep.
+ For a linear profile, consecutive differences are equal. Thus $U_(j-1)-2U_j+U_(j+1)=0$, so the formula leaves every interior value unchanged. The prescribed ends also stay unchanged.
+ Both neighbors have the opposite sign and the center weight is zero, so averaging the neighbors reverses the sign without shrinking the magnitude. The stability limit can preserve an unwanted rapid oscillation. Taking a smaller positive $r$ damps this alternating pattern.
+ The implicit equation gives $(1+4)b=60$, so $b=12$. The explicit center weight is $1-4=-3$, yielding $-180$, well below the boundary minimum.
]

= Choosing a cooling time from sensors

A gallery projection uses a 30-centimeter strip that changes color with temperature. Its ends are held at 20 degrees Celsius. Each repeat of the demonstration starts with the same heating pattern. The next color sequence should begin at the first whole second when *every point* is at or below 40 degrees and will remain so.

An earlier trial recorded temperatures at two positions. The starting pattern is known to contain only the first two fixed-end modes. Assume constant diffusivity, no continuing heater and exact readings until the final uncertainty questions. Can two sensors select a start time for the entire strip?

== Turn two readings into two amplitudes

Write $theta=pi x/30$ and measure excess $v=u-20$. The model is
$ v(x,t)=a(t)sin theta+b(t)sin(2theta). $
With $rho(t)=e^(-pi^2 alpha t/900)$, the amplitudes are $a(t)=A rho(t)$ and $b(t)=B rho(t)^4$. The fourth power matters. A fast mode leaves less information in a later reading.

#plate[
  #panel(54, alt: "The first mode makes one arch and the second makes opposite lobes over the 30-centimeter strip. Sensor dots at 10 and 20 centimeters pick out the two mode values.", {
    let p(x,y)=(10+3.45*x,25 - 18*y)
    seg(p(0,0),p(30,0))
    for x in (10,20) {
      seg(p(x,-1.1),p(x,1.15),c:muted,dash:"dotted")
      for n in (1,2) {point(..p(x,calc.sin(n*calc.pi*x/30)),c:if n==1 {accent} else {rust})}
    }
    for n in (1,2) {
      trace(range(151).map(j=>p(j/5,calc.sin(n*calc.pi*j/150))),c:if n==1 {accent} else {rust},dash:if n==1 {"solid"} else {"dashed"},w:1.2pt)
    }
    for x in (0,10,20,30) {mark(8+3.45*x,47,str(x))}
    mark(30,35,[first mode],c:accent)
    mark(81,29,[second mode],c:rust)
    mark(116,47,[cm])
  })
][At 10 centimeters both sines are positive and equal. At 20 centimeters the first has the same value but the second has the opposite sign.]

Let the two excess readings be $P$ at 10 centimeters and $Q$ at 20 centimeters. Since $sin(pi/3)=sin(2pi/3)=sqrt(3)/2$,
$ P=sqrt(3)/2 (a+b), quad Q=sqrt(3)/2 (a-b). $
#block(breakable: false)[
Adding the two readings isolates the slow amplitude. Subtracting them isolates the fast one.
$ a=(P+Q)/sqrt(3), quad b=(P-Q)/sqrt(3). $
]

#worked[Try a calibration pair][
  If $P=9sqrt(3)$ and $Q=5sqrt(3)$, then $a=14$ and $b=4$. An interval that halves $a$ reduces the second amplitude to $4/16=0.25$ degree. At the center the second sine vanishes, so a single midpoint thermometer would read the first amplitude only.
]

== Bound a peak between the sensors

When $a>0$ and $b>0$, the estimate $v<=a+b$ is valid but expensive in waiting time. The two sines reach their maxima in different places. Use $z=abs(cos theta)$ and $sin theta=sqrt(1-z^2)$ for $0<=theta<=pi$. Then
$ v<=a sqrt(1-z^2)+2b z. $
Squaring both nonnegative sides verifies $sqrt(1-z^2)<=1-z^2/2$. Completing a square gives
$ v<=a+2b^2/a-a/2 (z-2b/a)^2 <= a+2b^2/a. $
This upper bound works across the entire strip. The maximum principle makes a successful check last. Once every reading is at most 40, the zero source and the 20-degree baths keep it there.

#worked[Why the center can mislead][
  The derivative of $a sin theta+b sin(2theta)$ with respect to $theta$ at $pi/2$ is $-2b$. For $b>0$ the curve is descending there. Positions immediately to the left are hotter than the center. A center reading exactly at the limit therefore leaves some of the strip above it.
]

#pagebreak(weak: true)
== The trial record

The entries below are excesses above the 20-degree bath, in degrees Celsius. Use the sum to infer a decay factor, then check whether the difference responds at the predicted rate.

#plate[
  #table(columns: 3,
    table.header([Time (seconds)], [At 10 cm], [At 20 cm]),
    [0], [$28sqrt(3)$], [$12sqrt(3)$],
    [60], [$21sqrt(3)/2$], [$19sqrt(3)/2$])
][The previous trial has the same geometry, bath temperature and initial profile as the demonstration.]

The final three questions probe the limits of this plan. A possible extra pattern, rounding errors and a change in diffusivity each affect the decision differently. Investigate each change separately, keeping the other assumptions fixed.

#practice[
+ Recover both amplitudes at time 0 and time 60. Infer $rho(60)$ from the first amplitude. Does the second amplitude confirm the diffusivity model? Calculate $alpha$ in square centimeters per second.
+ Find the center temperature at 60 seconds. Show that the whole strip fails the 40-degree test then and at every earlier time.
+ Evaluate the uniform peak bound at 61 seconds. Identify the first whole second at which the next sequence may begin, and explain why the level remains acceptable afterward.
+ An independent measurement allows a third starting term $C sin(3theta)$ with $abs(C)<=4$ degrees. Explain why both existing sensors miss it. Under the same calibrated diffusivity, does the chosen whole second still guarantee the limit? Could an earlier second be guaranteed for every allowed $C$?
+ Return to the two-mode model and assume the diffusivity is known. If each excess reading has an error at most 0.05 degree, bound the error in $B$ recovered from a pair at 60 seconds and then from a pair at 120 seconds. Which experiment would you choose to estimate the initial fine pattern?
+ The strip used today has the same initial two modes but its diffusivity may be between 97 and 103 percent of the trial value. Show that the first whole second guaranteed to work is 63. Try the point at 14 centimeters at second 62 in the slowest case.
][
+ Addition and subtraction give $(A,B)=(40,16)$ and $(a(60),b(60))=(20,1)$. Thus $rho(60)=1/2$. The prediction $16(1/2)^4=1$ agrees. Solving $e^(-60pi^2 alpha/900)=1/2$ gives $alpha=(15 ln 2)/pi^2 approx 1.05346$ square centimeters per second.
+ At the center $theta=pi/2$ and the excess is $a$. At 60 seconds the temperature is $20+20=40$. Because $b=1>0$, the slope in $theta$ is negative there and points just to the left are hotter. Before 60 seconds $a>20$, so even the center is too hot.
+ At 61 seconds use $rho=2^(-61/60)$. This gives $a approx 19.7703$, $b approx 0.95484$. The bound $a+2b^2/a approx 19.8625$ is below 20, putting the absolute temperature below 40 throughout. The first qualifying whole second is 61. With both ends at 20 and no source, the maximum principle prevents a later excess above 20.

  #plate[
    #panel(54, alt: "The graph at 60 seconds peaks just above 20 excess degrees near 14 centimeters. The lower curve at 61 seconds stays below 20 throughout.", {
      let p(x,v)=(15+23*(x - 12),43 - 36*(v - 19.2))
      seg(p(12,19.2),p(16.35,19.2))
      seg(p(12,19.2),p(12,20.26))
      for v in (19.2,19.6,20) {
        mark(4,41.5 - 36*(v - 19.2),str(v))
        seg(p(12,v),p(16.35,v),c:muted,dash:"dotted")
      }
      for j in range(12,17) {mark(13+23*(j - 12),47,str(j))}
      for t in (60,61) {
        let r=calc.pow(2,-t/60)
        trace(range(211).map(i=>{
          let x=12+i/50
          let a=calc.pi*x/30
          p(x,40*r*calc.sin(a)+16*calc.pow(r,4)*calc.sin(2*a))
        }),c:if t==60 {rust} else {accent},w:1.2pt,dash:if t==60 {"dashed"} else {"solid"})
      }
      point(..p(15,20))
      mark(42,2,[60 seconds],c:rust)
      mark(48,30,[61 seconds],c:accent)
      mark(109,47,[cm])
    },w:119)
  ][A closer view of the hottest part of the strip. The vertical scale shows excess degrees. At second 60 the midpoint just meets the limit while the peak to its left is higher.]
+ At both sensors $3theta$ is a multiple of $pi$. The third term vanishes there for all time. At 61 seconds it can add at most $4rho^9<4/512<0.008$ degree anywhere. Even adding this to 19.863 leaves a margin. The start at second 61 is still guaranteed. The allowed case $C=0$ already fails at 60 and earlier.
+ The difference $P-Q$ has error at most $0.10$, giving error at most $0.10/sqrt(3)$ in $b(t)$. To recover $B$ divide by $rho(t)^4$. At 60 seconds this multiplies the error by 16, giving at most $1.6/sqrt(3) approx 0.924$ degree. At 120 seconds it multiplies by 256, giving at most $25.6/sqrt(3) approx 14.78$ degrees. Choose the earlier measurement. Reversing diffusion magnifies errors most severely in rapidly decaying modes.
+ If the diffusivity ratio is $d$, the new profile at time $t$ equals the trial profile at time $d t$. In the slowest case at second 62, this clock reads $0.97(62)=60.14$. At $x=14$ the excess is about $20.065$ degrees after substituting $rho=2^(-60.14/60)$. This case fails, and the maximum principle excludes any earlier success in that run. Even the slowest clock reaches 61.11 trial seconds by second 63. Every run has therefore passed the verified trial time of 61 seconds.
]
