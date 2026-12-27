#import "../press.typ": *
#show: course.with("waves", 16, 19, [An echo and a missing musical note tell different stories. Can you recover the shape of a hidden string?])
#start[You can read graphs, use sine and cosine in radians, differentiate a composite function, and evaluate simple definite integrals.][You will predict the travel, reflection and interference of waves, then use pulses and harmonics to reconstruct a hidden instrument.]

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

= The ribbon and the pulse

Imagine a long horizontal cord with a red ribbon tied to it at the 4-meter mark. Flick the left end upward and back. A hump travels to the right. Draw the ribbon one second before the hump arrives, while the hump passes and one second afterward. Does the ribbon reach the 5-meter mark?

We will make a model in which each small piece of cord moves vertically while the hump travels horizontally. The ribbon moves up and down near the 4-meter mark. The pattern and the pieces that display it have different motions.

== One function, two ways to look

Write $u(x,t)$ for the upward displacement of the cord at position $x$ and time $t$. This is a *transverse* wave, since the displacement points across the direction of travel. A photograph freezes time and displays $u$ against $x$. A sensor fixes one position and records $u$ against $t$. Label the horizontal axis before reading a graph.

Suppose the initial shape $F$ moves to the right at $c=2$ meters per second without changing form. At time $t$ the feature that began at $s$ has reached $x=s+2t$. Solve for its earlier address, $s=x-2t$. The height now seen at $x$ is
$ u(x,t)=F(x-2t). $
The minus sign appears because we are looking back to the point where the height came from. For a leftward copy at the same speed use $F(x+2t)$.

#plate[
  #panel(65, alt: "A triangular hump on the cord spans meters 1 through 3 at first, then 3 through 5. The ribbon at 4 meters rises from the straight section to the peak.", {
    let x(s)=10+16.5*s
    for (j,t) in (0,1).enumerate() {
      let y=23+30*j
      seg((x(0),y),(x(6.3),y))
      trace(((x(0),y),(x(1+2*t),y),(x(2+2*t),y - 15),(x(3+2*t),y),(x(6),y)))
      seg((x(4),y),(x(4),y - 18),c:muted,dash:"dotted")
      point(x(4),y - 15*t)
      mark(1,y - 17,[$t=#t$])
    }
    mark(81,16,[ribbon],c:rust)
    mark(81,34,[ribbon],c:rust)
    for i in range(7) {mark(x(i) - 1,57,str(i))}
    mark(114,57,[m])
  })
][The peak moves from 2 meters to 4 meters in one second. The two red points identify the same piece of cord in the two snapshots.]

== Turn a photograph into a recording

Use the triangular pulse in the picture, with a peak height of 3 centimeters and a base from 1 to 3 meters. Measure $x$ in meters, $t$ in seconds and the value of $F$ in centimeters. An efficient formula is
$ F(x)=3max(1-abs(x-2),0). $
At a point one meter or more from the peak, the maximum picks zero. Between those points the absolute value gives straight sides.

#worked[The ribbon’s history][
  At $x=4$ the reading is $F(4-2t)$. The front of the pulse reaches the ribbon when $4-2t=3$, so $t=0.5$. The peak arrives when $4-2t=2$, at $t=1$. The back passes at $4-2t=1$, or $t=1.5$.

  A pulse two meters wide takes one second to pass a fixed point. On the rising side the ribbon travels 3 centimeters in half a second, an upward speed of 6 centimeters per second. The pulse itself travels 200 centimeters per second.
]

#plate[
  #panel(43, alt: "The ribbon stays at zero until half a second, rises to 3 centimeters by the first second, then falls to zero by 1.5 seconds and stays there.", {
    seg((10,32),(113,32))
    seg((10,32),(10,3))
    trace(((10,32),(35,32),(60,8),(85,32),(110,32)),c:rust)
    for i in range(5) {mark(8+25*i,36,str(i/2))}
    for t in (0.5,1,1.5) {point(10+50*t,if t==1 {8} else {32})}
    mark(5,6.5,[3])
    mark(1,0,[cm])
    mark(115,36,[sec])
    mark(70,7,[recorded at 4 m])
  })
][The horizontal coordinate is now time. The corners idealize sudden changes of velocity. A smooth pulse would round those corners.]

== The first side to arrive

The symmetric triangle makes the photograph and recording look similar. Try an asymmetric pulse instead. If its right flank is steep and its left flank is gentle, a point to the right sees the steep flank first. During a recording at $x=x_0$, the argument $x_0-c t$ runs through the photograph from right to left. The time trace reverses the order of the spatial features.

A wave can also be *longitudinal*. In a row of sliders moving along a track, the sliders can bunch up and spread apart while a region of compression travels down the row. The particle displacement is then parallel to the travel direction. Photographs and fixed-position records are still different cuts through the same changing field.

#plate[
  #panel(52, alt: "Three rows mark the same sliders. The tenth slider moves right, then almost back to its initial position. Close spacing shifts from near this slider to farther right.", {
    let x(j)=9+4.8*j
    for (row,k) in ((0,none),(1,8),(2,13)) {
      let y=8+17*row
      seg((5,y),(119,y),c:rulecolor)
      for j in range(23) {
        let s=if k==none {0} else {8*calc.exp(-calc.pow(j - k,2)/9)}
        point(x(j)+s,y,c:if j==9 {rust} else {accent},r:if j==9 {1.4} else {0.93})
      }
    }
    mark(6,0,[at rest])
    mark(6,16,[first snapshot])
    mark(6,33,[later snapshot])
    mark(73,46,[closer spacing])
  })
][The red slider moves along the row. The crowded region travels farther than this one slider. Track the ninth gap by counting from the left.]

#worked[Locate a compression][
  Two sliders sit at 30 and 35 centimeters in the resting row. In a snapshot the first has moved 4 centimeters to the right and the second only 2. Their new spacing is $37-34=3$ centimeters. The original 5-centimeter gap has closed by 2 centimeters even though both pieces moved in the same direction. Compression depends on the difference of their displacements.
]

#practice[
+ A peak starts at $x=-3$ and moves right at 5 meters per second. Find its position after 1.4 seconds. When does it cross $x=7$?
+ For the illustrated pulse, find the displacement at $x=4$ at times $0.25$, $0.75$ and $1.25$ seconds. At which of these times is the ribbon moving downward?
+ Write a formula for the same initial triangle traveling left at 3 meters per second. Where is its peak at time one?
+ A pulse has base from 0 to 6 meters, reaches its maximum at 5 meters and has straight sides. It moves right at 2 meters per second. At $x=10$, find the duration of the rise and the duration of the fall.
+ A sensor records $h(t)=F(8-4t)$ for a rightward pulse. Express the original photograph $F(x)$ in terms of $h$. Which part of the photograph can be recovered if the sensor runs only for $0<=t<=2$?
][
+ Use $x=-3+5t$. At $t=1.4$ the position is 4 meters. Solve $-3+5t=7$ to get $t=2$ seconds.
+ The arguments $4-2t$ are $3.5,2.5,1.5$. The corresponding heights are $0,1.5,1.5$ centimeters. At the last time the peak has passed and the ribbon is moving down. Equal heights can occur with opposite velocities.
+ The leftward formula is $u(x,t)=F(x+3t)$. The peak satisfies $x+3t=2$, so at time one it is at $x=-1$ meter.
+ The right flank, from 6 back to 5, arrives first. Its width of one meter gives a rise lasting $1/2$ second. The remaining five meters give a fall lasting $5/2$ seconds.
+ Set $8-4t=x$, giving $F(x)=h((8-x)/4)$. The argument of $F$ runs from 8 down to 0 during the recording, so the recoverable interval is $[0,8]$ meters.
]

= A clock inside a repeating wave

A pulse has a front and a back. A long train of identical crests makes a timing problem harder. When a second sensor sees a crest, which crest did the first sensor see? To answer, we need a way of keeping track of position within a cycle.

== Distance, time and phase

Let
$ u(x,t)=A cos(k x-omega t+phi), $
where $A,k,omega$ are positive. The expression inside the cosine is the *phase*. Adding $2pi$ to it leaves the same displacement and the same direction of motion. The amplitude $A$ is the largest displacement from the middle line. The peak-to-trough height is $2A$.

At fixed time, the distance for a phase change of $2pi$ is the *wavelength* $lambda=2pi/k$. At fixed position, the time for one repeat is the *period* $T=2pi/omega$. The frequency $f=1/T$ counts cycles per second, in hertz. The wave number $k$ measures radians per unit distance and angular frequency $omega$ measures radians per second.

#plate[
  #panel(60, alt: "Three consecutive crests occur at distances zero, one and two wavelengths. Troughs halfway between them lie one amplitude below equilibrium.", {
    let x(r)=10+50*r
    let y(r)=31 - 15*calc.cos(2*calc.pi*r)
    seg((7,31),(123,31))
    trace(range(181).map(j=>(x(j/80),y(j/80))))
    for j in (0,1) {seg((x(j),7),(x(j),16),c:rust,dash:"dotted")}
    seg((10,8),(60,8),c:rust)
    mark(34,1,[$lambda$],c:rust)
    seg((85,31),(85,46),c:rust,w:1pt)
    mark(88,37,[$A$],c:rust)
    for j in (0,1,2) {point(x(j),16)}
    for j in range(5) {mark(x(j/2) - 1.6,50,str(j/2))}
    mark(43,56,[distance in wavelengths])
  })
][Successive crests have the same phase modulo $2pi$. A crest and the nearest trough are separated by half a wavelength.]

Follow a crest by holding phase constant. Differentiating $k x(t)-omega t+phi=2pi n$ for a fixed integer $n$ gives $k x'=omega$. Hence the *phase speed* is
$ c=omega/k=lambda/T=f lambda. $
For the plus sign $k x+omega t+phi$, the same calculation gives $x'=-omega/k$. The pattern travels left. The sign of $u$ by itself tells us only which side of the middle line a point occupies.

#worked[Decode a measured formula][
  Suppose $u=0.04cos(5pi x-20pi t+pi/3)$ in meters and seconds. The amplitude is 4 centimeters. One wavelength is $2pi/(5pi)=0.4$ meter. The period is $2pi/(20pi)=0.1$ second. The frequency is 10 hertz, so crests move right at 4 meters per second.

  At the origin at time zero, the displacement is $0.04cos(pi/3)=0.02$ meter. Its vertical velocity is $0.04(20pi)sin(pi/3)>0$. Differentiating the cosine introduced one minus sign and the time dependence introduced another.
]

== A circle records both height and velocity

Picture a point turning on a circle of radius $A$. Its horizontal coordinate is $A cos theta$. With $theta=k x-omega t+phi$ at a fixed position, the phase angle decreases as time advances. Write $u_t$ for the derivative in time with position fixed. The cord’s vertical velocity is $u_t=A omega sin theta$. Thus the ordered pair $(u,u_t/omega)$ tells us where we are on the circle.

#plate[
  #panel(55, alt: "A vertical line at half the amplitude crosses the state circle twice. The upper point has positive velocity and the lower point equally large negative velocity.", {
    let p(x,y)=(30+20*x,27 - 20*y)
    seg(p(-1.22,0),p(1.3,0))
    seg(p(0,-1.24),p(0,1.24))
    trace(range(121).map(i=>p(calc.cos(i*calc.pi/60),calc.sin(i*calc.pi/60))))
    let b=calc.sqrt(3)/2
    seg(p(0.5,-b),p(0.5,b),c:rust,dash:"dashed")
    point(..p(0.5,b))
    point(..p(0.5,-b))
    mark(54,28,[$u$])
    mark(14,0,[$u_t\/omega$])
    mark(48,7,[rising],c:rust)
    mark(48,44,[falling],c:rust)
    mark(73,14,[same displacement])
    mark(73,21,[$u=A\/2$])
    mark(73,33,[opposite velocities])
  })
][Two phases can give the same displacement. The signs of the scaled velocity distinguish them.]

== The cost of missing a cycle

Two sensors are 0.9 meter apart along the wave in the worked example. The same crest takes $0.9/4=0.225$ second to go from one to the other. But the trace repeats every 0.1 second. Comparing identical peaks without labels could suggest a delay of 0.025 second, two whole cycles shorter. A marked pulse, or a sufficiently close pair of sensors with a known speed range, can settle which delay is physical.

== A camera can miss whole cycles

A camera taking eight pictures per second records the value of a cosine wave at $t=n/8$ for integer $n$. Compare 2-hertz and 6-hertz cosines of equal amplitude, both starting at a positive peak. During a frame interval the slower one advances by a quarter cycle and the faster one by three quarters. The recorded heights are identical.

#plate[
  #panel(51, alt: "A 2-hertz cosine and a 6-hertz cosine match at nine dots spaced one eighth of a second apart. Both begin and end at a crest.", {
    let p(t,y)=(10+103*t,23 - 16*y)
    seg(p(0,0),p(1,0))
    for n in (2,6) {
      trace(range(241).map(i=>p(i/240,calc.cos(2*calc.pi*n*i/240))),c:if n==2 {accent} else {rust},dash:if n==2 {"solid"} else {"dashed"},w:1.1pt)
    }
    for j in range(9) {point(..p(j/8,calc.cos(j*calc.pi/2)),c:ink,r:1)}
    mark(8,44,[0])
    mark(55,44,[0.5])
    mark(108,44,[1 sec])
    mark(23,0,[solid  2 Hz],c:accent)
    mark(70,0,[dashed  6 Hz],c:rust)
  })
][Each dot is a frame. Cover the curves and try to decide how many full cycles occurred between the first and last dots.]

#practice[
+ A wave has wavelength 1.2 meters and frequency 5 hertz. Find $k$, $omega$, period and phase speed.
+ For $u=3sin(4x+12t)$, find the propagation direction and speed. With $x$ fixed, what is the largest magnitude of the local velocity?
+ The displacement and velocity at $(0,0)$ for $u=A cos(k x-omega t+phi)$ are zero and $-A omega$, respectively. Give a possible $phi$ in $[0,2pi)$.
+ Two sensors are a quarter wavelength apart. At the instant the first sees a crest, what are the displacement and direction of motion at the sensor a quarter wavelength farther right for a rightward sinusoidal wave?
+ A sensor samples a 7-hertz cosine of zero initial phase at times $n/10$ seconds, where $n$ is an integer. Show that a 3-hertz cosine with the same amplitude and zero initial phase gives the same samples.
][
+ The wave number is $2pi/1.2=5pi/3$ radians per meter. The angular frequency is $2pi(5)=10pi$ radians per second. The period is $1/5$ second and the speed is $5(1.2)=6$ meters per second.
+ Holding $4x+12t$ fixed gives $x'=-3$, so the wave moves left with speed 3. At a fixed position $u_t=36cos(4x+12t)$, of maximum magnitude 36 in the given units.
+ The two conditions are $cos phi=0$ and $sin phi=-1$. They select $phi=3pi/2$.
+ The second phase is greater by $pi/2$. Taking the first crest to have phase zero, the second displacement is $A cos(pi/2)=0$ and its velocity is $A omega sin(pi/2)=A omega$, upward.
+ The sampled phase at 7 hertz is $2pi(7n/10)=2pi n-2pi(3n/10)$. Cosine has period $2pi$ and is even, so this gives the 3-hertz sample exactly. This ambiguity is called aliasing.
]

= How tension moves a bend

A straight section of a taut string can have a large upward slope with no vertical acceleration. A level point at the top of a rounded hump can accelerate strongly downward. The key is the difference in the directions in which the neighboring sections pull.

== Balance a short piece

Use a uniform string with mass per unit length $mu$. Neglect gravity and friction. In the string equation, $T$ denotes the nearly constant tension magnitude. Take small slopes so a segment’s length is approximately its horizontal span. We write $u_x$ for the slope, the derivative in $x$ holding time fixed. The partial derivative $u_t$ is vertical velocity at a fixed position. Repeating a derivative gives $u_(x x)$ or $u_(t t)$.

#plate[
  #panel(55, alt: "A short rising segment between x and x plus h curves upward. Tangent arrows of equal length pull down and left at the first end and up and right at the other.", {
    let p(x)=(x,44 - 0.0038*(x - 18)*(x - 18))
    trace(range(18,109).map(p))
    let a=40
    let b=79
    trace(range(a,b+1).map(p),c:rust,w:2.4pt)
    for (x,d) in ((a,-1),(b,1)) {
      let (s,y)=p(x)
      let m=0.0076*(x - 18)
      let dx=24*d/calc.sqrt(1+m*m)
      let x2=x+dx
      let y2=y - dx*m
      seg(p(x),(x2,y2),c:ink,w:1pt)
      trace(((x2 - 4*d,y2+4*d*m - 1.8),(x2,y2),(x2 - 4*d,y2+4*d*m+1.8)),c:ink,w:1.05pt)
      seg((x,y),(x,49),c:muted,dash:"dotted")
      point(x,y)
    }
    mark(11,41,[$T$])
    mark(105,7,[$T$])
    mark(40,50,[$x$])
    mark(75,50,[$x+h$])
    mark(41,29,[small segment],c:rust)
    seg((54,33),p(58),c:rust)
  })
][The highlighted segment is pulled along the two tangent directions. The right tangent is steeper, so its upward component exceeds the downward component at the left. The curvature is exaggerated.]

A tangent at angle $theta$ to the horizontal has slope $tan theta=u_x$. Its sine is $u_x/sqrt(1+u_x^2)$, approximately $u_x$ for small slopes. The vertical components of the two tensions on the segment from $x$ to $x+h$ therefore add to approximately
$ T(u_x (x+h,t)-u_x (x,t)). $
The minus sign belongs to the pull from the left. The mass is approximately $mu h$. Use force equals mass times acceleration, divide by $h$ and pass to the limit within this small-slope model. We obtain the *wave equation*
$ mu u_(t t)=T u_(x x), quad u_(t t)=c^2 u_(x x), quad c=sqrt(T/mu). $

A positive second derivative in space means upward acceleration. A negative one means downward acceleration. Acceleration changes velocity, so a point with downward acceleration may still be traveling upward for a while. To predict the motion we need both initial displacement and initial velocity.

== Check that the coefficient is a speed

Tension has units of kilograms times meters per second squared. Divide by kilograms per meter and we get square meters per square second. The square root is a speed. We can check its meaning by testing a moving shape.

#worked[Any smooth pulse can travel][
  Let $u(x,t)=F(x-c t)$ with $F$ twice differentiable. Differentiating in space gives $u_x=F'(x-c t)$ and $u_(x x)=F''(x-c t)$. Differentiating in time gives $u_t=-c F'(x-c t)$ and $u_(t t)=c^2 F''(x-c t)$. Thus the wave equation holds for every such $F$.

  A leftward copy $G(x+c t)$ also solves it because squaring the speed removes the sign. We can add the two solutions since both derivatives distribute over sums. This *superposition* lets pulses cross without altering one another in the linear model.
]

#plate[
  #table(columns: 3,
    table.header([Travel], [Shape], [Local velocity]),
    [Right], [$F(x-c t)$], [$u_t=-c u_x$],
    [Left], [$G(x+c t)$], [$u_t=c u_x$])
][For a single traveling pulse, a snapshot slope and the propagation direction determine which way the string is moving locally.]

== Estimate a model from measurements

A simulated string has mass 12 grams spread evenly over 2 meters, so $mu=0.006$ kilogram per meter. Its tension parameter is 24 newtons. The predicted speed is $sqrt(24/0.006) approx 63.25$ meters per second. A pulse takes about $0.0316$ second to traverse 2 meters.

If a pulse takes half that time on an otherwise identical string, the speed doubled. Because tension enters under a square root, a factor of four in tension would be needed in this model. If the mass per length also changed, the speed measurement would identify only the ratio $T/mu$.

== How small is a small wave?

For a sinusoidal profile $A cos(k x-omega t)$ the steepest slope in magnitude is $A k=2pi A/lambda$. The ratio of amplitude to wavelength matters more than the height in isolation.

#worked[Compare two ripples][
  A ripple one millimeter high and one meter long has maximum slope $2pi(0.001)/1 approx 0.00628$. Another ripple of the same amplitude but only one centimeter in wavelength has maximum slope $2pi(0.001)/0.01 approx 0.628$. In the first case $sqrt(1+u_x^2)$ stays extremely close to one. In the second it reaches about $1.18$. Replacing it by one in the force rule has a visible cost.
]

A mathematically sharp triangular pulse also has corners where a second derivative is undefined. We can model a rounded version and make the rounded regions very narrow. In later pulse diagrams we use corners to keep the geometry easy to read, applying the differential equation on the smooth pieces.

#practice[
+ A string has $mu=0.004$ kilogram per meter and $T=40$ newtons. Find the speed and the travel time over 0.75 meter.
+ At a point $u_(x x)=-0.02$ per meter and $c=50$ meters per second. Find the vertical acceleration. Can you tell whether this point is moving up or down?
+ For a rightward pulse, $u_x=0.03$ at a marker and $c=12$ meters per second. Find $u_t$. What if the same shape moves left?
+ Does $u=cos(3x)sin(6t)$ satisfy the wave equation with $c=2$? Is this field a single rightward pulse? Test the relation in the table.
+ At slope $0.1$, compare the exact sine of the tangent angle with the approximation $0.1$. Repeat at slope 1. Why does the restriction on slope matter?
][
+ The speed is $sqrt(40/0.004)=100$ meters per second. Travel time is $0.75/100=0.0075$ second.
+ The acceleration is $50^2(-0.02)=-50$ meters per second squared. This fixes the change in velocity. The velocity at that instant could have either sign or be zero.
+ For rightward travel $u_t=-c u_x=-0.36$ meter per second, downward. For leftward travel $u_t=c u_x=0.36$ meter per second, upward.
+ We have $u_(t t)=-36u$ and $u_(x x)=-9u$, so $u_(t t)=4u_(x x)$. At $(0,0)$ the slope is zero but $u_t=6$, violating $u_t=-2u_x$. This solution combines waves traveling in opposite directions.
+ At slope $0.1$, $0.1/sqrt(1.01) approx 0.0995$, close to the approximation. At slope 1 the exact value is $1/sqrt(2) approx 0.707$, well below 1. The linear component rule then substantially overestimates the vertical force.
]

= What an initial kick decides

Stretch a string along the whole number line. Give it a shape $f(x)$ at time zero. One experiment releases it gently. Another gives selected points an upward kick at release. The photographs at time zero agree exactly. The next photographs will differ because the initial velocity $g(x)$ differs.

== Release from rest

Start with a bump and zero initial velocity. Split the shape into two copies of half the height. Send one left and the other right, both at speed $c$. The sum is
$ u(x,t)=1/2 (f(x-c t)+f(x+c t)). $
This solves the wave equation for smooth $f$. At zero it gives $f$. Its time derivative at zero is $(-c f'(x)+c f'(x))/2=0$. The cancellation of velocities explains why the two departing copies have equal heights.

#plate[
  #panel(61, alt: "One rounded hump at time zero becomes two peaks with a dip between them by time 0.65. At 1.5 the peaks are separated by a flat stretch.", {
    let bump(r)=calc.pow(calc.max(0,1 - r*r),3)
    for (j,t) in (0,0.65,1.5).enumerate() {
      let y=16+20*j
      seg((12,y),(115,y))
      trace(range(-150,151).map(i=>{
        let x=i/50
        (63+17*x,y - 7*(bump(x - t)+bump(x+t)))
      }))
      mark(0,y - 10,[$t=#t$])
    }
    mark(34,46,[$arrow.l$],c:rust)
    mark(87,46,[$arrow.r$],c:rust)
  })
][With speed one, half-height copies separate. While they overlap, add their heights at the same position. After they separate, the original center is quiet.]

== Information travels on sloping lines

We can find the effect of any initial velocity by following special paths across a position-time diagram. Along a line moving right at speed $c$, the chain rule gives the rate of change $w=u_t+c u_x$. For continuous second derivatives the mixed derivatives agree. Hence
$ w_t-c w_x=u_(t t)-c^2 u_(x x)=0. $
In words, $w$ remains constant along every line moving to the *left* at speed $c$. Follow such a line backward from $(x,t)$ to its starting point $(x+c t,0)$. We get
$ w(x,t)=g(x+c t)+c f'(x+c t). $
Lines carrying these combinations unchanged are called *characteristics*.

#plate[
  #panel(60, alt: "With position horizontal and time vertical, two slanting lines rise from positions 2 and 10 to meet above position 6 at time 2. The kick overlaps only the left end of this base.", {
    let x(i)=8+9*i
    seg((8,44),(117,44))
    seg((8,44),(8,3))
    trace(((x(2),44),(x(6),8),(x(10),44)),w:1.2pt)
    for j in (1,2,3) {
      let a=x(2+j)
      let h=44 - 9*j
      seg((a,h),(x(2+2*j),44),c:muted,dash:"dotted")
    }
    seg((x(1),49),(x(4),49),c:rust,w:1.7pt)
    seg((x(2),44),(x(4),44),c:rust,w:1.7pt)
    point(x(6),8)
    mark(x(6) - 6,1,[$(6,2)$])
    mark(0,3,[$t$])
    mark(118,43,[$x$])
    for i in (1,2,4,6,10) {mark(x(i) - 1.3,52,str(i))}
    mark(89,18,[speed 2])
  })
][At speed 2, the two paths from $(6,2)$ meet the initial line at 2 and 10. Dotted lines trace earlier paths. The lower red bar marks a kick from 1 to 4. Only its portion from 2 to 4 can affect this reading.]

Now move to the *right* from $x-c t$ to $x$ during the time interval from zero to $t$. Use $s$ as running time and $X(s)=x-c t+c s$ as position. Along this path,
$ (dif)/(dif s)u(X(s),s)=w(X(s),s). $
Integrate. The left side gives $u(x,t)-f(x-c t)$. On the right use the expression for $w$ and substitute $r=x-c t+2c s$. The limits become $x-c t$ and $x+c t$. The integral of $f'$ becomes a difference of endpoint values.

#idea[D’Alembert’s formula][
  Combining the terms gives
  $ u(x,t)= (f(x-c t)+f(x+c t))/2
    + 1/(2c) integral_(x-c t)^(x+c t) g(r) dif r. $
  The initial shape contributes at the two endpoints. The initial velocity contributes over the entire interval. For twice continuously differentiable $f$ and continuously differentiable $g$, the formula gives a classical solution. The derivation shows every smooth solution with these data must agree with it.
]

#pagebreak(weak: true)
To verify existence directly, take $G'=g$. The integral term becomes
$ (G(x+c t)-G(x-c t))/(2c). $
Each summand travels at speed $c$, so this term satisfies the wave equation. At time zero it vanishes and its time derivative is $(g(x)+g(x))/2=g(x)$. The first part of the formula already gives $f$ with zero initial velocity.

== A kick without a bump

Suppose $f=0$ and initially only the portion between 1 and 4 meters moves, at 4 centimeters per second upward. Use $c=2$ meters per second. We idealize sharp changes in velocity by taking limits of smooth transitions. The integral in the formula still gives the displacement, with corners where the moving endpoints encounter jumps.

#worked[How much of the kick reaches a sensor?][
  At 6 meters and 2 seconds the interval is $[2,10]$. It overlaps the kick on $[2,4]$, a length of two meters. The reading is $(4 dot 2)/(2 dot 2)=2$ centimeters. Before one second there is no overlap. From 2.5 seconds onward the whole kick lies inside the interval, giving a constant $(4 dot 3)/4=3$ centimeters.

  In this ideal infinite-string model the region left between the departing disturbances can have a lasting displacement. A finite string with returning reflections requires a new calculation once a reflection arrives.
]

#practice[
+ A smooth bump of maximum height 8 centimeters is released from rest. After the two copies separate, what is the height of each? Verify the initial displacement and velocity for the proposed sum.
+ For the interval kick in the example, find the reading at 6 meters after 1.5 seconds and after 3 seconds.
+ At speed 3, which interval of initial data determines the reading at $(5,2)$? Could a change in the initial velocity confined to $x>12$ matter?
+ Let $f(x)=cos(2x)$ and $g(x)=0$. Use the addition formulas to simplify the solution. Which positions stay at zero throughout?
+ Suppose $g=-c f'$. Evaluate the integral in D’Alembert’s formula and explain which traveling shape remains.
][
+ Each copy has height 4 centimeters. At zero the two half-height copies add to $f$. Their velocities $-c f'/2$ and $c f'/2$ add to zero.
+ The first interval is $[3,9]$, overlapping the kick on one meter. This gives $(4 dot 1)/4=1$ centimeter. The second is $[0,12]$, covering all three meters, so the reading is 3 centimeters.
+ The interval is $[5-6,5+6]=[-1,11]$. The velocity integral never samples $x>12$. A change confined there has no effect yet.
+ The sum is $cos(2x)cos(2c t)$. Zeros fixed in space solve $2x=pi/2+n pi$, or $x=pi/4+n pi/2$ for integers $n$.
+ The velocity contribution is $-(f(x+c t)-f(x-c t))/2$. Adding the displacement contribution leaves $f(x-c t)$ alone. This velocity prepares a purely rightward wave.
]

= Energy carried by the string

Two pulses approach each other, one upward and one downward. At the moment their shapes cancel, a photograph shows a perfectly straight string. The next photograph shows both pulses again. Where was the energy while the string was straight?

== Count energy per unit length

A short piece of horizontal width $h$ has mass about $mu h$ and vertical velocity $u_t$. Its kinetic energy per unit length is $mu u_t^2/2$. To count energy associated with stretching, approximate the sloping length of the piece by $h sqrt(1+u_x^2)$. The extra length divided by $h$ is
$ sqrt(1+u_x^2)-1=u_x^2/(sqrt(1+u_x^2)+1) approx u_x^2/2. $
The last step uses small slopes. Force times added length gives the work against tension. In the linear string model the total energy per unit length is
$ e=1/2 mu u_t^2+1/2 T u_x^2. $
Each term is nonnegative. A photograph gives the slope, so it supplies the second term. We also need the motion to find the first.

#worked[Two opposite pulses at the same place][
  Set $u=F(x-c t)-F(x+c t)$ and take the time of complete overlap as zero. At zero both $u$ and $u_x$ vanish. But
  $ u_t (x,0)=-2c F'(x). $
  Wherever the original pulse has a slope, the string is moving. At overlap the energy density is entirely kinetic and equals $2mu c^2 (F')^2=2T(F')^2$. This is the sum of the two individual traveling-pulse energy densities at that location.
]

The energy accounting also works for different shapes. For $u=F(x-c t)+G(x+c t)$, abbreviate the current slopes by $a=F'(x-c t)$ and $b=G'(x+c t)$. Then $u_x=a+b$ and $u_t=c(b-a)$. Thus
$ e=T/2 ((b-a)^2+(a+b)^2)=T a^2+T b^2. $
The cross terms cancel between stored and kinetic energy. Thus pulses traveling in opposite directions have additive energies even during overlap.

#plate[
  #panel(75, alt: "An upward pulse on the left meets a downward pulse on the right. During cancellation the cord is level, moving down on the left and up on the right. The pulses exchange sides.", {
    let f(r)=calc.pow(calc.max(0,1 - r*r),3)
    for (j,t) in (-1.45,0,1.45).enumerate() {
      let y=13+24*j
      seg((22,y),(117,y))
      trace(range(-140,141).map(i=>{
        let x=i/50
        (69+17*x,y - 10*(f(x - t) - f(x+t)))
      }))
      mark(0,y - 1.5,([before],[overlap],[after]).at(j))
    }
    for j in (-4,-3,-2,-1,1,2,3,4) {
      let r=j/5
      let y=37 - 32*r*calc.pow(1 - r*r,2)
      let x=69+17*r
      let d=if j>0 {1} else {-1}
      seg((x,37),(x,y),c:rust,w:0.95pt)
      trace(((x - 1,y+2*d),(x,y),(x+1,y+2*d)),c:rust,w:0.8pt)
    }
  })
][At complete overlap, the red arrows show vertical velocities. The opposing pulses then separate and each travels onward in its original direction.]

== Energy has a direction of travel

Differentiate $e$ with respect to time. Replace $mu u_(t t)$ by $T u_(x x)$ and recognize a product derivative,
$ e_t=mu u_t u_(t t)+T u_x u_(x t)=T(u_t u_x)_x. $
The string to the left of a cut pulls the right piece with vertical force $-T u_x$. Multiplying by its vertical velocity gives the rightward power $P=-T u_t u_x$. We have the local conservation law $e_t+P_x=0$. Integrate it over a fixed interval $[a,b]$,
$ (dif)/(dif t) integral_a^b e dif x=P(a,t)-P(b,t). $
The energy inside increases by the power entering from the left minus the power exiting at the right. A fixed end has $u_t=0$ and a free end with no vertical force has $u_x=0$. Both have zero transmitted power through the end.

For a rightward traveling wave, $u_t=-c u_x$. Since $mu c^2=T$, the two energy terms are equal, $e=T u_x^2$ and $P=c e$. For a leftward traveling wave $P=-c e$. Energy density stays nonnegative while the signed power reverses.

#pagebreak(weak: true)
== Average power in a repeating wave

Take $u=A cos(k x-omega t)$ with $omega=c k$. Substitute its derivatives into the power formula,
$ P=mu c A^2 omega^2 sin^2(k x-omega t). $
The average of sine squared over a full cycle is one half, from $sin^2 z=(1-cos(2z))/2$. The mean power is
$ overline(P)=1/2 mu c omega^2 A^2. $

#worked[Compare two settings][
  In a model with $mu=0.01$ kilogram per meter, $c=50$ meters per second, $f=5$ hertz and $A=0.02$ meter, the mean power is
  $ 1/2 (0.01)(50)(10pi)^2(0.02)^2 approx 0.0987 " W". $
  Doubling the amplitude at the same frequency multiplies power by four. Doubling the frequency while halving the amplitude keeps the product $omega A$ and the mean power unchanged.
]

#practice[
+ For a rightward pulse with slope $u_x=-0.02$, tension 30 newtons and speed 60 meters per second, find $u_t$, $e$ and $P$ in standard units.
+ At an instant $u_x=0.01$, $u_t=0.8$ meter per second and $T=50$ newtons. Determine the signed power and its direction.
+ A section of string receives 3 watts from the left and sends 1.2 watts to the right for 0.5 second. Find its energy change.
+ Two identical upward pulses meet. With $u=F(x-c t)+F(x+c t)$, show where the energy resides at $t=0$. Compare with the opposite-pulse case.
+ At fixed tension and mass density, a sinusoidal wave doubles its frequency and triples its amplitude. What is the factor in mean power? What factor multiplies its steepest slope?
][
+ The velocity is $-c u_x=1.2$ meters per second. Its energy density is $T u_x^2=30(0.02)^2=0.012$ joule per meter. The power $c e=0.72$ watt is rightward.
+ The power is $-50(0.8)(0.01)=-0.4$ watt. The negative sign indicates power traveling left across that position.
+ The net gain rate is $3-1.2=1.8$ watts. Multiplying by 0.5 second gives a gain of 0.9 joule.
+ At zero the velocities cancel and $u_x=2F'$. Thus $e=(T/2)(2F')^2=2T(F')^2$ is entirely stored energy. This is the same total density as for opposite pulses at overlap, but in that case it was kinetic.
+ Mean power scales as $omega^2 A^2$, giving $2^2 dot 3^2=36$. At fixed speed, $k=omega/c$ doubles, so the steepest slope $k A$ increases by six. The small-slope assumption should be checked again.
]

= What comes back from a boundary?

A pulse traveling toward the end of a string sometimes returns upside down. At another end it returns upright. The difference tells us how the end is allowed to move.

== Fix the end or let it slide

Put the end at $x=0$, with the string occupying $x<=0$. Write the incident pulse as $F(x-c t)$. A mirror shape $F(-x-c t)$ moves left. At $x=0$ these two functions have equal values and opposite spatial slopes.

For a *fixed end*, require $u(0,t)=0$. Subtraction satisfies that condition,
$ u(x,t)=F(x-c t)-F(-x-c t). $
The reflected displacement is inverted. For a *free end*, imagine a massless ring sliding without friction on a vertical guide. There is no net vertical force, so $u_x (0,t)=0$. Addition cancels the slopes,
$ u(x,t)=F(x-c t)+F(-x-c t). $
The end itself reaches twice the incident displacement during reflection.

#plate[
  #panel(75, alt: "The incoming hump flattens at a fixed end and returns inverted. At a free end it grows taller at the boundary and returns upright.", {
    let f(x)=calc.pow(calc.max(0,1 - x*x),3)
    for (j,r) in ((0,-1),(1,1)) {
      let x0=13+59*j
      mark(x0+15,0,if r < 0 {[fixed]} else {[free]})
      seg((x0+42,7),(x0+42,73),c:muted,w:1pt)
      for (k,t) in (-1.6,0,1.6).enumerate() {
        let y=19+22*k
        seg((x0,y),(x0+42,y),c:rulecolor)
        trace(range(-120,1).map(i=>{
          let x=i/40
          (x0+42+14*x,y - 8*(f(x - t)+r*f(-x - t)))
        }))
        point(x0+42,y - 8*(1+r)*f(t))
      }
    }
    for j in range(3) {mark(0,17+22*j,([in],[at],[out]).at(j))}
  })
][At the middle instant the incident peak reaches the end. A fixed end has zero displacement. A free end can double its displacement. Both return all the energy in this ideal model.]

== Let the pulse pass into another string

Join two strings at $x=0$ with a massless knot. They carry the same static tension $T$ but have different mass densities and speeds $c_1,c_2$. The incident history measured at the knot would be $h(t)$ in the absence of a junction. A rightward pulse at $x$ uses the delayed time $t-x/c$. Use $r$ for the reflected displacement multiplier and $q$ for the transmitted one,
$ u_1=h(t-x/c_1)+r h(t+x/c_1), $
$ u_2=q h(t-x/c_2). $
Both pieces share the same knot displacement. Therefore $1+r=q$. The knot is massless, so the two vertical tension components must balance. In the small-slope approximation this requires $T u_(1,x)=T u_(2,x)$ at the knot.

The spatial derivative of the incident part is $-(h'(t))/c_1$ there. The reflected part gives $(r h'(t))/c_1$ and the transmitted part gives $-(q h'(t))/c_2$. Introduce the string’s *impedance*
$ Z=T/c=mu c=sqrt(T mu). $
Matching the forces for any pulse history gives $Z_1(1-r)=Z_2 q$. Together with $1+r=q$, this yields
$ r=(Z_1-Z_2)/(Z_1+Z_2), quad q=(2Z_1)/(Z_1+Z_2). $

#worked[Enter a string four times as heavy][
  Take the same tension and four times the mass per unit length on the right. Then $c_2=c_1/2$ and $Z_2=2Z_1$. Substitution gives $r=-1/3$ and $q=2/3$. A 6-millimeter upward crest sends back a 2-millimeter downward pulse and sends on a 4-millimeter upward pulse.

  A pulse lasting $tau$ seconds at the knot has spatial width $c_1 tau$ in the first string and $c_2 tau$ in the second. The transmitted pulse is half as wide. The same duration at one position need not imply the same spatial width.
]

== Check the energy

A rightward traveling wave has $P=mu c u_t^2=Z u_t^2$. The reflected wave travels left, so compare its power magnitude to the incident power. Reflection preserves the impedance, giving a fraction $R=r^2$. Transmission changes the impedance, so the transmitted fraction is $D=(Z_2/Z_1)q^2$. These ratios also hold for total pulse energy after integrating over the pulse duration.

#plate[
  #table(columns: 3,
    table.header([Branch], [Displacement ratio], [Energy fraction]),
    [Reflected], [$-1/3$], [$1/9$],
    [Transmitted], [$2/3$], [$8/9$])
][The incident displacement is the reference. Energy fractions add to one. Squaring displacement ratios alone would miss the change of impedance.]

The general check is
$ R+D=((Z_1-Z_2)^2+4Z_1 Z_2)/(Z_1+Z_2)^2=1. $
A light second string can receive a displacement larger than the incident one. Its lower impedance reduces the energy associated with a given velocity. This is how a large transmitted motion can coexist with energy conservation.

#practice[
+ For the fixed-end and free-end formulas, evaluate both $u(0,t)$ and $u_x (0,t)$. Which quantity doubles at the fixed end?
+ For equal impedances calculate $r,q,R,D$. What does a sensor on the first string record after the incident pulse passes?
+ Reverse the worked example, with $Z_2=Z_1/2$. Find displacement and energy ratios. Which displacement exceeds the incident height?
+ A reflected pulse has the same sign as the incident one and half the height. Find $Z_2/Z_1$, then $mu_2/mu_1$ at equal tension.
+ Let $Z_2/Z_1$ grow without bound and then let it approach zero. Which ideal end does each limit resemble? Compare the two limits of transmitted energy.
][
+ At the fixed end $u=0$ and $u_x=2F'(-c t)$. The slopes add when the displacements cancel. At the free end $u=2F(-c t)$ and $u_x=0$.
+ Equal impedances give $r=0$, $q=1$, $R=0$ and $D=1$. With no other boundary to reflect a pulse, the first sensor sees no returning signal.
+ Substitution gives $r=1/3$ and $q=4/3$. Then $R=1/9$ and $D=(1/2)(16/9)=8/9$. The transmitted height exceeds the incident height even though its energy is smaller.
+ Let $z=Z_2/Z_1$. Then $(1-z)/(1+z)=1/2$ gives $z=1/3$. At equal tension $Z$ scales as $sqrt(mu)$, so $mu_2/mu_1=1/9$.
+ At high relative impedance $r$ tends to $-1$, like a fixed end. At low relative impedance $r$ tends to $+1$, like a free end. In both limits $R$ tends to one, so $D$ tends to zero.
]

= A string chooses its pitches

A student photographs a vibrating string at several instants. Three loops appear between the tied ends. Each loop grows, shrinks to a line and reappears on the opposite side. The two points between the loops stay still. Can traveling waves produce a pattern that appears to stand in place?

== Add waves traveling in opposite directions

Take two waves of amplitude $A$ with the same wave number $k$ and angular frequency $omega=c k$. The sine addition identities give
$ A sin(k x-omega t)+A sin(k x+omega t)
  =2A sin(k x)cos(omega t). $
Spatial and temporal factors have separated. All moving points oscillate with the same frequency. The amplitude depends on position and equals $2A abs(sin(k x))$.

A *node* is a point that always stays at zero displacement, where $sin(k x)=0$. An *antinode* has the largest amplitude, where $abs(sin(k x))=1$. Adjacent nodes are half a wavelength apart. A quarter wavelength separates a node and the nearest antinode.

#plate[
  #panel(62, alt: "An up, down, up pattern becomes straight and then down, up, down. The two ends and the points one third and two thirds along the string stay at zero.", {
    for (j,pair) in ((1,[0]),(0,[$1\/4$]),(-1,[$1\/2$])).enumerate() {
      let (h,label)=pair
      let y=11+20*j
      seg((19,y),(115,y),c:rulecolor)
      trace(range(181).map(i=>(19+96*i/180,y - h*8*calc.sin(3*calc.pi*i/180))))
      for m in range(4) {point(19+32*m,y)}
      mark(4,y - 1.4,label)
    }
  })
][The numbers at left give fractions of a period. The string is straight after a quarter period. Only the four red points stay motionless throughout.]

When the entire string passes through the middle line, its moving parts have their largest speeds. Adjacent loops move in opposite directions because the spatial sine changes sign at the node between them. Each traveling component carries energy, but the mean powers in opposite directions balance. This pattern is a *standing wave*.

== Fix both ends

Set $x=0$ and $x=L$ at the tied ends. The sine shape already vanishes at zero. For the other end to stay still at all times we need $sin(k L)=0$. Thus $k L=n pi$ for a positive integer $n$,
$ lambda_n=2L/n, quad f_n=c/lambda_n=(n c)/(2L). $
The lowest frequency $f_1$ is the *fundamental*. The allowed frequencies $n f_1$ are its harmonics. A pure pattern at the $n$th harmonic has $n$ loops and $n-1$ interior nodes.

#worked[Read a photograph with three loops][
  A 0.75-meter string has wave speed 120 meters per second. For a pure mode, three loops mean $n=3$, so the wavelength is $2(0.75)/3=0.50$ meter. The frequency is $120/0.50=240$ hertz. This is three times the 80-hertz fundamental. The interior nodes are at $x=0.25$ and $0.50$ meter.

  A sensor at $x=0.25$ can miss a strong third harmonic. Moving it to $x=0.125$ places it at an antinode of that same pattern.
]

#plate[
  #panel(65, alt: "Three rows show one, two and three loops. In every row the solid and dashed arches are reflections across the level string, sharing all nodes.", {
    for n in (1,2,3) {
      let y=11+21*(n - 1)
      seg((17,y),(114,y),c:rulecolor)
      for d in (-1,1) {
        trace(range(121).map(i=>(17+96*i/120,y - 8*d*calc.sin(n*calc.pi*i/120))),c:if d==1 {accent} else {muted},dash:if d==1 {"solid"} else {"dashed"},w:1.1pt)
      }
      for j in range(n+1) {point(17+96*j/n,y)}
      mark(2,y - 1.5,[$f_#n$])
    }
  })
][The solid and dashed profiles are half a period apart for each mode. Count the spaces between nodes to identify the harmonic.]

#pagebreak(weak: true)
== Change one boundary

Now keep $x=0$ fixed while the end at $x=L$ can move vertically without a vertical force. Its slope must stay zero. Since the derivative of $sin(k x)$ is $k cos(k x)$, the allowed wave numbers now obey $cos(k L)=0$. The length holds an odd number of quarter-wavelengths,
$ L=(2n-1)lambda_n/4, quad f_n=((2n-1)c)/(4L). $
Here $n=1,2,3,dots$ counts modes. The allowed frequencies are one, three, five and so on times the new fundamental. A missing second harmonic can be a clue about a boundary. It can also be a clue about the location of a sensor or how the string was excited.

#worked[Where the energy goes in one loop][
  Take the fixed-end fundamental $u=B sin(pi x/L)cos(omega t)$, where $omega=c pi/L$. At zero the string is momentarily stationary. Its slope is $B(pi/L)cos(pi x/L)$. Integrate $T u_x^2/2$ along the string. The squared cosine averages to one half over this interval, so the stored energy is $T B^2 pi^2/(4L)$.

  A quarter period later the string is straight, with velocity $-B omega sin(pi x/L)$. Integrating $mu u_t^2/2$ gives $mu B^2 omega^2 L/4$. Use $mu c^2=T$ to see that the two energies agree. The pattern stands still even though the energy changes form.
]

#practice[
+ A fixed string of length 1.2 meters has speed 96 meters per second. Find its first four allowed frequencies and the wavelength of the fourth harmonic.
+ At what positions does the fourth harmonic have nodes on that string? Give two antinode positions.
+ Why can a single photograph of a straight string fail to distinguish a resting string from a standing wave? Which other measurement would help?
+ Change the right end of the 1.2-meter string to a free end without changing speed. Find the first three frequencies. How many interior nodes does the second mode have?
+ A fixed string is shortened to $3/4$ of its original length. Its mass per length remains constant. By what factor must the tension change to keep the same fundamental?
][
+ The fundamental is $96/(2(1.2))=40$ hertz. Its first four frequencies are 40, 80, 120 and 160 hertz. The fourth wavelength is $2(1.2)/4=0.6$ meter.
+ Nodes occur at multiples of $0.6/2=0.3$ meter, namely $0,0.3,0.6,0.9,1.2$. Antinodes lie halfway between neighbors, for example at 0.15 and 0.45 meter.
+ A standing wave is straight whenever its time factor vanishes. A measurement of transverse velocity away from a node would reveal motion then. A second snapshot after a suitable fraction of a period would also help.
+ The fundamental becomes $96/(4(1.2))=20$ hertz. The next two are 60 and 100 hertz. The second mode contains three quarter-wavelengths, so it has one interior node, at $2L/3$.
+ Since $f_1=sqrt(T/mu)/(2L)$, keeping $f_1$ fixed requires the speed to be multiplied by $3/4$. Tension must be multiplied by $(3/4)^2=9/16$.
]

= What the plucking point changes

Two notes have the same fundamental frequency. One sounds different after the string is plucked nearer its end. In an ideal string model, moving the plucking point leaves the permitted frequencies unchanged. It changes the amount of each mode in the starting shape. A pickup at another point can change the recorded mixture again.

== Choose a triangular start

Use a string fixed at both ends, of length $L$. Let $r=x/L$, so the ends correspond to $r=0$ and $r=1$. Pull the point $r=p$ with $0<p<1$ to height $H>0$ and release the string from rest. The two straight pieces give
$ F(r)=cases(H r/p & quad 0<=r<=p, H(1-r)/(1-p) & quad p<=r<=1). $

#plate[
  #panel(53, alt: "The string rises in a straight line to H at one third of its span, then descends over the remaining two thirds. The rising slope is twice as steep.", {
    let x(r)=9+105*r
    seg((9,43),(114,43))
    seg((9,43),(9,3))
    trace(((9,43),(44,7),(114,43)))
    seg((44,7),(44,43),c:rust,dash:"dashed")
    point(44,7)
    mark(3,6,[$H$])
    mark(6,46,[$0$])
    mark(39,46,[$p=1\/3$],c:rust)
    mark(113,46,[$1$])
    mark(16,14,[steep])
    mark(79,15,[gentle])
  })
][The pluck is one third of the way along the string. The two line segments have slopes $H/p$ and $-H/(1-p)$ with respect to the fractional position.]

The shape of mode $n$ is $sin(n pi r)$. For a finite combination of modes, we can measure the part belonging to mode $n$ by multiplying by its shape and integrating. Why does that isolate one mode?

#pagebreak(weak: true)
== A way to separate the notes

The identity $2sin a sin b=cos(a-b)-cos(a+b)$ turns the product of two modes into cosines. Every $cos(j pi r)$ with nonzero integer $j$ integrates to zero from 0 to 1. When the mode numbers agree the difference term is $cos 0=1$. Thus
$ integral_0^1 sin(m pi r)sin(n pi r) dif r
  =cases(0 & quad m!=n, 1/2 & quad m=n). $
The cancellation for different modes is called *orthogonality*. Multiplying by the matching sine and dividing by the integral of its square gives the Fourier sine coefficient
$ b_n=2integral_0^1 F(r)sin(n pi r) dif r. $

#worked[Measure the triangular pluck][
  Put $q=n pi$. Integrate by parts on each side of $p$. The endpoint terms vanish at 0 and 1, and the two terms at $p$ cancel since the height is continuous. The slopes of the two pieces remain,
  $ b_n=2/q (H/p integral_0^p cos(q r)dif r
    -H/(1-p) integral_p^1 cos(q r)dif r). $
  The first cosine integral is $sin(q p)/q$, and the second is $-sin(q p)/q$ since $sin q=0$. Therefore
  $ b_n=(2H sin(n pi p))/(n^2 pi^2 p(1-p)). $
  The sign describes which side of the middle line this mode begins on near the left end.
]

We use the theorem that a continuous piecewise linear function with zero endpoints equals its Fourier sine series. The omitted terms after $N$ have total magnitude at most
$ (2H)/(pi^2 p(1-p))sum_(n=N+1)^infinity 1/n^2
 <= (2H)/(pi^2 p(1-p)N). $
The last estimate follows by comparing the decreasing terms with the integral of $1/x^2$ from $N$ to infinity.

#pagebreak(weak: true)
== Predict a recording

Zero initial velocity selects a cosine in time for each mode. Thus
$ u(x,t)=sum_(n=1)^infinity b_n sin(n pi x/L)cos(2pi n f_1 t). $
Each partial sum is a smooth solution. The same tail bound applies at every time because $abs(cos(2pi n f_1 t))<=1$.

#plate[
  #panel(53, alt: "Only odd modes appear after a center pluck. With a pluck at one third, modes 3 and 6 disappear while the second mode has one quarter the amplitude of the first.", {
    for (k,p) in ((0,0.5),(1,1/3)) {
      let x0=4+61*k
      seg((x0,43),(x0+53,43))
      for n in range(1,9) {
        let value=2*calc.abs(calc.sin(n*calc.pi*p))/(n*n*calc.pi*calc.pi*p*(1 - p))
        let x=x0+5.9*n
        seg((x,43),(x,43 - 37*value),c:accent,w:5pt)
        if value < 0.00001 {point(x,43,c:rust,r:0.72)}
        mark(x - 1,47,str(n))
      }
      if k==0 {mark(x0+15,2,[center pluck])}
      else {mark(x0+14,2,[one-third pluck])}
    }
  })
][Magnitudes of the first eight coefficients for the same pull height. Red dots mark exact zeros. Both plots use the same vertical scale.]

At $p=1/2$ even modes vanish. At $p=1/3$ every third mode vanishes. A triangular pluck at a node leaves that mode silent.

A pickup at $r=d$ records the signed displacement coefficient $b_n sin(n pi d)$. A mode also vanishes from the record at a pickup on its node. Measuring velocity introduces a further factor of angular frequency.

#practice[
+ For a center pluck, compute $b_1$, $b_2$ and $b_3$ in terms of $H$. Compare the signs of the first and third coefficients.
+ A string is plucked at $p=2/5$. Identify the missing modes among the first ten. Why does the numerator of the formula vanish there?
+ For a pluck at one third and a pickup at the midpoint, which of the first eight harmonics can be recorded?
+ Show that $b_2/b_1=cos(pi p)/2$ for $0<p<1$. Compare $p$ and $1-p$ using this ratio. Can a measurement of magnitudes alone distinguish the two?
+ With $p=1/2$ and $H=1$ centimeter, use the tail bound to find a number of retained modes guaranteeing displacement error below 0.01 centimeter everywhere.
][
+ At $p=1/2$, the common factor becomes $8H/pi^2$. Thus $b_1=8H/pi^2$, $b_2=0$, $b_3=-8H/(9pi^2)$. The third coefficient is negative. At the midpoint its spatial sine is also negative, so it reinforces the first mode there.
+ We need $sin(2n pi/5)=0$, which occurs when $2n/5$ is an integer. The missing modes are 5 and 10.
+ The pluck removes 3 and 6. The pickup removes every even mode. The surviving numbers are 1, 5 and 7.
+ Divide the expressions to get $sin(2pi p)/(4sin(pi p))=cos(pi p)/2$. Replacing $p$ by $1-p$ reverses the sign. More generally the magnitudes are identical since $sin(n pi(1-p))=(-1)^(n+1)sin(n pi p)$, so magnitudes alone leave the two placements ambiguous.
+ The bound is $8/(pi^2 N)$ centimeter. Requiring it below $0.01$ gives $N>800/pi^2 approx 81.06$. Keeping modes through 82 suffices. Counting the known zero coefficients separately could improve the bound.
]

= Beats and a resonant response

Two nearly tuned notes play at once. The combined signal swells, almost disappears, then swells again. Is either source changing its strength? A second experiment drives a resonator with just one note. This time the response can build for many cycles. Different mechanisms produce these two changes of amplitude.

== Two frequencies on the same microphone

Add two cosine signals with equal amplitude $A>0$ and distinct frequencies $f_1$ and $f_2$. Define $f_m=(f_1+f_2)/2$ and $d=abs(f_1-f_2)$. The cosine addition formulas give
$ A cos(2pi f_1 t)+A cos(2pi f_2 t)
  =2A cos(pi d t)cos(2pi f_m t). $
When $d$ is small compared with $f_m$, the second factor oscillates quickly while the first changes slowly. The amplitude envelope is $2A abs(cos(pi d t))$. Its maxima occur at $t=n/d$ for integers $n$. Thus there are $d$ *beats* per second. The absolute value matters. A negative multiplier reverses the rapid oscillation but gives the same peak magnitude.

#plate[
  #panel(58, alt: "In one second a rippling wave fills three broad regions between the dashed curves. The largest magnitudes of 2 occur at the start, middle and end.", {
    let p(t,v)=(9+105*t,26 - 10*v)
    seg(p(0,0),p(1.03,0))
    for d in (-1,1) {
      trace(range(301).map(i=>p(i/300,d*2*calc.abs(calc.cos(2*calc.pi*i/300)))),c:rust,dash:"dashed",w:1pt)
    }
    trace(range(601).map(i=>p(i/600,2*calc.cos(2*calc.pi*i/600)*calc.cos(20*calc.pi*i/600))),w:1pt)
    for t in (0,0.25,0.5,0.75,1) {
      mark(7+105*t,51,str(t))
    }
    mark(117,51,[s])
    mark(1,5,[2])
    mark(0,45,[$-2$])
  })
][Nine and eleven hertz combine into a rapid ten-hertz oscillation. The dashed bounds meet at a quarter and three quarters of a second. Maxima of the envelope are half a second apart.]

#worked[Which way should the note move?][
  A reference signal is 440 hertz. A second steady signal produces 3 beats per second, so it could be 437 or 443 hertz. Raise the second frequency by one hertz. If the beat rate falls to two, the new signal must be 438 and the original was 437. If the rate rises to four, the original was 443.
]

For unequal amplitudes, let two vectors of lengths $A,B>0$ rotate at the two angular frequencies. The signal is the horizontal component of their sum. Their phase difference grows at $2pi d$. By the cosine rule the envelope is $sqrt(A^2+B^2+2A B cos(2pi d t))$, ranging from $abs(A-B)$ to $A+B$.

== Drive a mode near its own frequency

Represent one mode by a coordinate $q(t)$ with natural angular frequency $omega_0>0$. Drive it at angular frequency $Omega>0$ with force amplitude $F>0$ per unit effective mass. Ignoring damping, the model is
$ q''+omega_0^2 q=F cos(Omega t). $
If $Omega!=omega_0$, the solution starting from rest at zero is
$ q(t)=F/(omega_0^2-Omega^2)
  (cos(Omega t)-cos(omega_0 t)). $
Check by differentiating twice. The first cosine supplies the drive. The second solves the unforced equation and cancels the initial displacement. Both have zero initial velocity. Near the natural frequency, the two terms form a beat pattern.

== The limiting case

What happens at $Omega=omega_0$? Both the cosine difference and the denominator vanish. Use the identity
$ cos(Omega t)-cos(omega_0 t)
  =-2sin(((Omega+omega_0)t)/2)sin(((Omega-omega_0)t)/2). $
Factor $omega_0^2-Omega^2=-(Omega+omega_0)(Omega-omega_0)$ and take the limit using $(sin z)/z arrow.r 1$. The result is
$ q(t)=(F t)/(2omega_0)sin(omega_0 t). $
The envelope grows linearly. At $t=2pi n/omega_0$ we have $q=0$ and $q'=F t/2$, so kinetic energy at these times grows like $t^2$. This is resonance without energy loss.

#worked[What if the resonator loses energy?][
  Add $2gamma q'$ on the left, with $gamma>0$. At $Omega=omega_0$, trying $q_p=B sin(omega_0 t)$ leaves just $2gamma B omega_0 cos(omega_0 t)$ on the left. Thus
  $ B=F/(2gamma omega_0). $
  This bounded periodic response starts with velocity $B omega_0$.
]

#pagebreak(weak: true)
To start from rest, add a free motion that cancels this initial velocity. Suppose $0<gamma<omega_0$ and let $nu=sqrt(omega_0^2-gamma^2)$. Substituting $q=e^(-gamma t)y$ in the unforced damped equation gives $y''+nu^2 y=0$. Thus the added motion is
$ -(B omega_0)/nu e^(-gamma t)sin(nu t). $
It starts at zero with velocity $-B omega_0$ and fades away.

#plate[
  #panel(68, alt: "The 1-hertz drive produces swings that keep growing over ten seconds. With a 0.9-hertz drive the swings grow for about five seconds before shrinking.", {
    let scale=36
    for (j,c) in ((0,accent),(1,rust)) {
      let y=18+31*j
      seg((22,y),(116,y),c:rulecolor)
      let w=2*calc.pi
      trace(range(501).map(i=>{
        let t=i/50
        let q=if j==0 {t*calc.sin(w*t)/(2*w)} else {(calc.cos(0.9*w*t) - calc.cos(w*t))/(0.19*w*w)}
        (22+9.3*t,y - 0.5*scale*q)
      }),c:c,w:0.9pt)
      mark(1,y - 1.5,if j==0 {[1 Hz]} else {[0.9 Hz]},c:c)
    }
    for t in (0,2,4,6,8,10) {mark(21+9.3*t,61,str(t))}
    mark(120,61,[s])
  })
][Two undamped resonators start at rest with natural frequency 1 hertz and the same driving strength. At 1 hertz the envelope grows. At 0.9 hertz the motion returns to rest at second ten, when both cosines have completed whole cycles.]

#practice[
+ Signals at 256 and 259 hertz have equal amplitudes. Find the mean frequency, beat rate and interval between successive envelope maxima.
+ Two signals start in phase at 320 and 324 hertz. When is the first minimum of their combined envelope? If their amplitudes are 5 and 2, what is that minimum?
+ A student counts 8 envelope maxima from one marked peak to a final marked peak 3.5 seconds later, including both marked peaks. Find the beat rate.
+ Take $omega_0=4$, $F=7$ and $Omega=3$. Write the undamped motion from rest at zero and verify the forcing equation.
+ Driven at $Omega=omega_0$, a damped mode has $F=12$, $gamma=0.5$, $omega_0=8$. Find its periodic amplitude. What change in amplitude follows if the damping coefficient doubles with all else fixed?
][
+ The mean is $(256+259)/2=257.5$ hertz. The difference is 3 hertz, so maxima are separated by $1/3$ second.
+ The relative phase first reaches $pi$ when $2pi(4)t=pi$, at $1/8$ second. With opposite vectors the magnitude is $abs(5-2)=3$.
+ Eight marked maxima make seven intervals. Thus the beat rate is $7/3.5=2$ hertz.
+ The denominator is $4^2-3^2=7$. Hence $q=cos(3t)-cos(4t)$. Its second derivative plus $16q$ is $(-9+16)cos(3t)+(16-16)cos(4t)=7cos(3t)$. Both starting values vanish.
+ The periodic amplitude is $12/(2(0.5)(8))=1.5$. Doubling $gamma$ doubles the denominator, so the amplitude halves to $0.75$.
]

= Air moving inside a tube

In a string wave the motion we drew was sideways. In a narrow tube, sound can be modeled by small back-and-forth motions along the tube. A graph of air displacement may look like the old sine curve, but its vertical axis now records how far a parcel has moved along the tube.

== Displacement, compression and pressure

Label each parcel by its resting position $x$. Write $xi(x,t)$ for its displacement to the right. A short portion with resting length $h$ now has length
$ h+xi(x+h,t)-xi(x,t). $
Its fractional length change is about $xi_x$. With fixed cross section this is also the fractional volume change. A negative value means compression. Model the pressure change from the resting pressure by $p=-B xi_x$, where $B>0$ measures resistance to compression.

The pressure change on area $A$ contributes force $p A$. The resting pressures on opposite ends cancel. With resting density $rho$, its mass is approximately $rho A h$. The net force to the right is about $-A h p_x$. Thus
$ rho xi_(t t)=-p_x=B xi_(x x), quad c=sqrt(B/rho). $
Pressure itself obeys the same wave equation for smooth solutions. Differentiate the displacement equation in $x$ and multiply by $-B$ to check this.

#worked[What a pressure sensor records][
  In a rightward wave $xi=D cos(k x-omega t)$ we have $p=B k D sin(k x-omega t)$. Since $B=rho c^2$ and $k=omega/c$, the pressure amplitude is $rho c omega D$.

  Suppose the model uses $rho=1.2$ kilograms per cubic meter, $c=340$ meters per second, $f=200$ hertz and $D=10^(-6)$ meter. The pressure amplitude is $1.2(340)(400pi)10^(-6) approx 0.513$ pascal. Pressure is greatest at a compression, where the displacement gradient is most negative.
]

== Translate an end condition into sound

At a rigid cap $xi=0$, a displacement node. At the effective opening into a large space, model the pressure change as zero. Then $p=0$ and $xi_x=0$, a pressure node and, for a single standing mode, a displacement antinode.

#plate[
  #panel(67, alt: "Displacement vanishes at the cap and pressure variation vanishes at the opening. The first mode fits a quarter wavelength in the tube, the next fits three quarters.", {
    for (row,n) in ((0,1),(1,3)) {
      let y=16+34*row
      seg((17,y),(114,y),c:rulecolor)
      seg((17,y - 13),(17,y+13),w:1.9pt)
      for j in (0,1) {
        trace(range(141).map(i=>{
          let a=n*calc.pi*i/280
          (17+96*i/140,y - 10*(if j==0 {calc.sin(a)} else {-calc.cos(a)}))
        }),c:if j==0 {accent} else {rust},dash:if j==0 {"solid"} else {"dashed"},w:1.15pt)
      }
      point(17,y,c:accent)
      point(113,y,c:rust)
      mark(3,y - 1.5,if n==1 {[$f_1$]} else {[$3f_1$]})
    }
    mark(19,0,[cap])
    mark(99,0,[opening])
  })
][Two standing modes of a capped tube. Solid displacement and dashed pressure are drawn at one instant, each divided by its own peak magnitude. Their nodes are a quarter wavelength apart.]

For a cap at zero and an opening at $L$, the displacement shape is $sin(k x)$. The open-end condition gives $cos(k L)=0$, so the permitted frequencies are $((2n-1)c)/(4L)$ for $n=1,2,dots$. With two open ends, use a cosine shape, whose slope vanishes at zero. At the other end $sin(k L)=0$, producing positive frequencies $n c/(2L)$. The constant displacement with zero frequency describes no oscillating sound.

== Use two resonances to measure speed

Real openings can act as if the pressure node sits slightly beyond the physical end. Model the effective length as the measured length plus a fixed correction $0<=e<lambda/4$ over one measurement series. With a fixed driving frequency, consecutive resonant lengths differ by half a wavelength. Their difference removes the unknown correction.

#worked[Two lengths, one tone][
  A model experiment drives a capped tube at 500 hertz. The shortest two resonant lengths are measured as 0.16 and 0.50 meter. Their effective lengths must be $lambda/4$ and $3lambda/4$. Subtraction gives $lambda/2=0.34$ meter, so $lambda=0.68$ meter and $c=f lambda=340$ meters per second.

  The first effective length is $0.68/4=0.17$ meter. The correction is $0.17-0.16=0.01$ meter. Using the second length gives $3(0.17)-0.50=0.01$ meter too. A predicted third resonant length of 0.84 meter provides a further check.
]

== Which signal reverses on reflection?

Send a short rightward compression toward a rigid cap. The air at the cap must have zero velocity. The reflected velocity pulse therefore has the opposite sign. The pressure changes of the two pulses, however, reinforce at the wall. A pressure sensor there can record twice the incident pressure change in the ideal model.

At the ideal opening the pressure changes must cancel, so an incident compression reflects as a decrease in pressure. The velocity pulses reinforce there. Specifying the quantity on a graph matters whenever we call an echo inverted.

#practice[
+ In a standing sound wave $xi=D sin(k x)cos(omega t)$, find the pressure change $p$. Where are the nearest pressure node and displacement node to the right of zero, excluding zero?
+ An effective length of 0.50 meter and $c=340$ meters per second apply to two tubes. One has a cap at one end and the other is open at both. List the first three positive frequencies for each.
+ A microphone is placed halfway along an ideal tube open at both ends. Which pressure harmonics can it miss? Use the displacement shape $cos(n pi x/L)$.
+ A fixed tone of 400 hertz gives two consecutive resonant lengths of 0.205 and 0.630 meter in a capped tube. Find the sound speed. If these are the first two resonances, find the correction.
+ For the rightward wave in the worked example, compare the signs of pressure change and parcel velocity. How does the comparison change for a leftward wave?
][
+ Differentiating in $x$ gives $p=-B k D cos(k x)cos(omega t)$. The first positive pressure node satisfies $k x=pi/2$, so it lies at $lambda/4$. The first positive displacement node lies at $lambda/2$.
+ The capped tube has fundamental $340/(4(0.50))=170$ hertz and the next two are 510 and 850 hertz. The open tube has fundamental $340/(2(0.50))=340$ hertz and the next two are 680 and 1020 hertz.
+ Differentiating the cosine makes the pressure shape proportional to $sin(n pi x/L)$. At the midpoint it vanishes for every even $n$. A pressure microphone there misses the even harmonics.
+ The difference is $0.425$ meter, so $lambda=0.850$ meter and $c=400(0.850)=340$ meters per second. The first effective length is $0.850/4=0.2125$ meter, giving a correction of $0.0075$ meter.
+ For rightward travel $xi_t=-c xi_x$, so $p=(B/c)xi_t=rho c xi_t$. The signs agree. Leftward travel gives $xi_t=c xi_x$, so $p=-rho c xi_t$ and the signs are opposite.
]

= Counting crests from a moving source

A source emits one short pulse every second as it moves along a track. An observer ahead hears pulses less than a second apart. Has the source changed its clock? Count the distances traveled by two successive pulses before deciding.

== Put the medium at rest

Use a coordinate system in which the medium is stationary and the waves travel at speed $c$. Consider waves moving to the right. The source moves at signed velocity $v_s$ and the observer at signed velocity $v_o$. Positive means rightward for both. Assume both velocities are constant with magnitudes below $c$ and the observer stays ahead.

A source with frequency $f_s$ emits successive crests $T_s=1/f_s$ apart in time. During that interval the older crest travels $c T_s$ and the source travels $v_s T_s$. The next crest therefore starts a distance $(c-v_s)T_s$ behind the first. The wavelength in front is
$ lambda=(c-v_s)/f_s. $

#plate[
  #panel(77, alt: "Centers of the four circles lie on a line moving right. Older, larger circles have centers farther left. The fronts crowd together toward the observer on the right.", {
    let x=51
    let y=37
    for j in range(4) {
      let r=8*(4 - j)
      let a=x+4*j
      place(top+left,dx:(a - r)*1mm,dy:(y - r)*1mm,circle(radius:r*1mm,stroke:0.85pt+accent))
      point(a,y,c:muted,r:0.75)
    }
    seg((9,y),(114,y),c:rulecolor,dash:"dotted")
    point(67,37,c:rust,r:1.25)
    point(98,37,c:ink,r:0.85)
    mark(91,31,[observer])
    mark(4,7,[behind])
    mark(84,7,[ahead])
    mark(39,71,[source travels right $arrow.r$],c:rust)
  })
][Four circular fronts at the same instant. Each is centered at an earlier source position. For source speed $c/2$, the crest spacing on the right is one third of the spacing on the left.]

The crests overtake the observer at relative speed $c-v_o$. Dividing that speed by the crest spacing gives the observed frequency,
$ f_o=f_s (c-v_o)/(c-v_s). $
This frequency change is the *Doppler effect*. Source motion changes the spacing in the medium. Observer motion changes the rate of encountering that spacing. For leftward propagation, redraw the positive axis along the direction of travel from source to observer before using the formula.

#worked[The same approach speed, two readings][
  Take $c=340$ meters per second and $f_s=600$ hertz. If the source moves toward a stationary observer at 20 meters per second, $v_s=20$, $v_o=0$ and
  $ f_o=600(340/320)=637.5 " Hz". $
  Now let the source remain still while the observer moves toward it at 20 meters per second. Then $v_s=0$, $v_o=-20$ and $f_o=600(360/340) approx 635.3$ hertz. The same closing speed produces different spacings and hence different frequencies.
]

== A check using arrival times

Suppose the source starts at zero and the observer starts at $D>0$. A crest emitted at time $t$ meets the observer at time $a$. Its path satisfies
$ v_s t+c(a-t)=D+v_o a. $
Solving yields $a=(D+(c-v_s)t)/(c-v_o)$. The difference between arrivals of successive crests is $(c-v_s)T_s/(c-v_o)$. Taking the reciprocal gives the same Doppler formula. The starting separation changes the first arrival time, while the frequency ratio is fixed by the velocities.

== What happens at reflection?

A moving reflector first receives crests, then returns them. In an ideal model, one crest is reflected for every incident crest and the reflection does not change the frequency measured on the reflector itself. We can therefore apply the count twice.

#pagebreak(weak: true)
#worked[A returning tone][
  A stationary emitter sends a tone rightward toward a panel moving left at speed $v$. The panel receives frequency $f_s (c+v)/c$. For the return trip choose leftward as positive. The panel now acts as a source moving at $+v$ toward the stationary receiver. The echo has frequency
  $ f_"echo"=f_s (c+v)/c dot c/(c-v)=f_s (c+v)/(c-v). $
  With $v=0$ the original frequency returns. With a receding panel reverse the sign of $v$ to get a lower echo frequency.
]

== Passing beside an observer

A source can move quickly across a listener’s field of view with very little frequency shift. Let $R(t)$ be the distance from a moving source to a stationary observer at emission time $t$. The signal arrives at $a=t+R(t)/c$. For two closely spaced crests, the ratio of the arrival interval to the emission interval approaches
$ (dif a)/(dif t)=1+(R'(t))/c. $
Thus a continuously emitted tone has instantaneous received frequency $f_s/(1+(R'(t))/c)$, measured at the corresponding arrival time. Here $R'$ is negative during approach and positive during retreat. At a smooth closest approach with positive distance, $R'=0$. A crest emitted just then arrives with the original local frequency, even though the source is moving.

#practice[
+ A source at rest emits 500 hertz in a medium with $c=300$ meters per second. An observer ahead moves right at 12 meters per second. Find the frequency heard and explain why it falls.
+ A rightward-moving source has speed $c/4$. Compare the wavelengths directly ahead and directly behind. Give their ratio.
+ A source and observer travel together to the right at the same speed below $c$. Find the Doppler shift and describe the spacing in the medium ahead of the source.
+ A stationary observer hears 660 hertz from a source approaching directly along the line of sight and emitting 600 hertz. With $c=330$ meters per second, find the source speed.
+ An echo from a panel moving toward a stationary emitter has $f_"echo"/f_s=1.1$. Find the approach speed as a fraction of $c$. State which assumption would break down if the source caught up with its own crests.
][
+ The spacing is $300/500=0.6$ meter. The encounter speed is $300-12=288$ meters per second, so the frequency is $288/0.6=480$ hertz. Moving with the wave reduces the number of crests encountered each second.
+ Ahead, the spacing is $(3c/4)/f_s$. Behind, choose leftward as positive so the signed source velocity becomes $-c/4$ and the spacing is $(5c/4)/f_s$. The ratio ahead to behind is $3/5$.
+ The numerator and denominator match, so $f_o=f_s$ and the shift is zero. The spacing ahead is reduced to $(c-v_s)/f_s$. The encounter speed is reduced in the same proportion.
+ From $660/600=330/(330-v_s)$ we get $330-v_s=300$ and $v_s=30$ meters per second.
+ Solve $(c+v)/(c-v)=1.1$, giving $2.1v=0.1c$ or $v=c/21$. The derivation requires positive spacing between ordered successive crests. At $v_s=c$ the forward spacing formula gives zero and that counting argument fails.
]

= Interference across a room

Two loudspeakers play the same steady tone in phase. A listener walking across the room finds alternating loud and quiet regions. Why can moving a small distance matter if both speakers keep their signals unchanged?

Model the direct contributions only. At a chosen point let the source distances be $r_1$ and $r_2$. First suppose the received amplitudes are both $A$, the frequency is the same, and the sources maintain a fixed phase relationship. Such sources are *coherent*. The phase accumulated over distance $r$ is $k r$, with $k=2pi/lambda$.

== Compare phases where the waves meet

For in-phase sources the phase difference at the listener has magnitude $abs(Delta phi)=2pi abs(r_1-r_2)/lambda$. Sum the two cosines. The result has an amplitude
$ 2A abs(cos((Delta phi)/2)). $
Define the signal intensity at a detector to be proportional to the time average of the squared signal. If either wave alone gives $I_0$, then
$ I=4 I_0 cos^2((Delta phi)/2). $
Two equal contributions in phase give four times one signal’s intensity. If they differ by an odd multiple of $pi$, the detector signal cancels. Unequal amplitudes leave a nonzero minimum.

#plate[
  #table(columns: 3,
    table.header([Path difference], [Phase difference], [Intensity]),
    [0], [0], [$4I_0$],
    [$lambda/4$], [$pi/2$], [$2I_0$],
    [$lambda/2$], [$pi$], [0],
    [$lambda$], [$2pi$], [$4I_0$])
][One full extra wavelength changes the phase by a complete turn. The wave that traveled farther then reinforces the other.]

#worked[Three listening positions][
  For speed 340 meters per second and frequency 680 hertz, $lambda=0.5$ meter. Equal paths reinforce. Paths of 2.00 and 2.25 meters differ by half a wavelength and cancel for equal amplitudes. Paths of 2.00 and 2.50 meters reinforce again.
]

== Draw the quiet paths

The points whose distances from two fixed sources have a given nonzero absolute difference smaller than the source separation form a hyperbola. Each source is a focus. The zero-difference points lie on the perpendicular bisector. Consequently the lines of equal interference phase bend near the sources.

#plate[
  #panel(59, alt: "Two sources lie side by side below a symmetric fan of curves. On each side of the central maximum, two dashed minima alternate with two solid maxima.", {
    let p(x,y)=(62+12.5*x,43 - 12.5*y)
    seg(p(-4.45,0),p(4.45,0))
    seg(p(0,0),p(0,2.8),c:accent,w:1.15pt)
    for a in (0.25,0.5,0.75,1.0) {
      for d in (-1,1) {
        let bright=(a==0.5 or a==1.0)
        trace(range(101).map(j=>{
          let y=2.8*j/100
          let x=d*a*calc.sqrt(1+y*y/(1.44 - a*a))
          p(x,y)
        }),c:if bright {accent} else {rust},dash:if bright {"solid"} else {"dashed"},w:1.05pt)
      }
    }
    point(..p(-1.2,0),c:ink,r:1.1)
    point(..p(1.2,0),c:ink,r:1.1)
    mark(39,48,[source 1])
    mark(72,48,[source 2])
    mark(36,0,[maxima],c:accent)
    mark(78,0,[minima],c:rust)
  })
][Two in-phase sources are 2.4 wavelengths apart. Solid lines mark integer path differences in wavelengths. Dashed lines mark half-integer differences. The central line remains a maximum.]

The triangle inequality limits the possible difference. If the separation is $d$, then $r_1<=d+r_2$ and $r_2<=d+r_1$. Thus $abs(r_1-r_2)<=d$. For $d<lambda/2$ there is no position where in-phase contributions arrive exactly half a cycle apart.

== Far from the sources

Put the sources at horizontal coordinates $-d/2,d/2$ and a screen a perpendicular distance $D$ away. At screen coordinate $x$,
$ r_1^2=D^2+(x+d/2)^2, quad r_2^2=D^2+(x-d/2)^2. $
Subtract the squares and factor their difference. This gives the exact path difference
$ r_1-r_2=(2d x)/(r_1+r_2). $
Far away, $r_1+r_2 approx 2sqrt(D^2+x^2)$. If $theta$ is measured from the perpendicular bisector, $x/sqrt(D^2+x^2)=sin theta$, so the difference is approximately $d sin theta$.

#plate[
  #panel(55, alt: "Two rays from sources a distance d apart meet the screen at one point. The screen lies a distance D away, and the point is displaced by x from the center line.", {
    seg((15,8),(117,8),w:1.1pt)
    seg((60,8),(60,46),c:muted,dash:"dashed")
    seg((60,46),(106,8),c:muted,dash:"dashed")
    seg((43,46),(106,8),c:accent,w:1.05pt)
    seg((77,46),(106,8),c:rust,w:1.05pt)
    seg((43,46),(77,46))
    point(43,46,c:accent)
    point(77,46)
    point(106,8,c:ink)
    mark(17,2,[screen])
    mark(80,0,[$x$])
    mark(51,25,[$D$])
    mark(60,49,[$d$])
    mark(72,22,[$r_1$],c:accent)
    mark(94,28,[$r_2$],c:rust)
    mark(62.8,36.5,[$theta$])
    trace(range(21).map(j=>(60+5*calc.sin(j*0.044),46 - 5*calc.cos(j*0.044))),c:muted,w:0.7pt)
    mark(27,45,[source 1])
    mark(81,45,[source 2])
    seg((60,5),(106,5),c:muted,dash:"dotted")
  })
][The observation angle is measured at the midpoint between the sources, from the perpendicular toward the observation point. The source spacing is exaggerated.]

For maxima, $d sin theta=m lambda$, where $m$ is an integer order. Near the center, $abs(x)$ is small compared with $D$, so $sin theta approx x/D$. Adjacent maxima then have spacing approximately $lambda D/d$.

#worked[Projected fringes][
  Use a model with $lambda=0.0006$ millimeter, $d=0.30$ millimeter and $D=2000$ millimeters. The central spacing is $0.0006(2000)/0.30=4$ millimeters. The nearest minima lie about 2 millimeters to either side of the center. Doubling the separation halves the spacing.
]

#practice[
+ Two equal in-phase signals reach a point with path difference $1.5lambda$. Determine the phase difference in radians and the detected intensity.
+ For $d>lambda/2$, let one source start half a cycle behind the other. What happens to the central line? Where is the nearest maximum in terms of path difference?
+ In the hyperbola diagram, how many distinct integer orders are possible, counting the central order and opposite signs separately?
+ At $x=0.6$ meter on a screen with $D=0.8$ meter and separation $d=0.02$ meter, compare $d sin theta$ with $d x/D$. Which approximation is at fault if these differ substantially?
+ For a pair of in-phase sources with separation 3 wavelengths, find the far-field directions for orders 0, 1 and 2 on the positive side. Why would order 3 fail to appear at a finite point on a parallel screen?
][
+ The relative phase is $3pi$. The amplitude is $2A abs(cos(3pi/2))=0$, so the intensity is zero.
+ The extra $pi$ changes the zero-path-difference line to a minimum. A path difference of $lambda/2$ in either direction supplies another half-cycle and produces a maximum.
+ Allowed orders obey $abs(m)<=2.4$. They are $-2,-1,0,1,2$, giving five orders.
+ Here $sin theta=0.6/sqrt(0.8^2+0.6^2)=0.6$. The far-field estimate is 0.012 meter. The small-angle estimate gives $0.02(0.6)/0.8=0.015$ meter. The screen is far relative to $d$, but $x/D=0.75$ is too large to treat the angle as small.
+ We need $sin theta=m/3$. The angles are zero, $arcsin(1/3) approx 19.47 degree$ and $arcsin(2/3) approx 41.81 degree$. Order 3 would require $90 degree$, parallel to the screen and giving no finite intersection.
]

= When a slit has width

A two-source calculation predicts a regular row of bright fringes. A real opening has a finite width, and some fringes may fade or disappear. To find the missing ones, treat a slit as a line of closely spaced sources. Their contributions can cancel even when there is only one opening.

== A first minimum by pairing

Let a plane wave arrive normally at a slit of width $a$. Assume equal amplitude per unit width and equal starting phase across it. Observe in a direction at angle $theta$ from the central axis. Far enough away, the rays from different parts of the slit to one observation point are nearly parallel. The path difference between the two extreme rays is approximately $a sin theta$.

If $a sin theta=lambda$, divide the slit into two halves. Pair each point in the first half with the corresponding point in the second. Every pair is separated by $a/2$, so its path difference is $lambda/2$. Each pair cancels. The central direction has all contributions in phase. For $a>=lambda$, the angular spread from the center to this first minimum increases as the opening narrows.

#plate[
  #panel(54, alt: "Five parallel rays slope up to the right from a vertical slit. The second and fourth rays start half a slit width apart along the opening.", {
    seg((17,12),(17,46),c:muted,w:1.3pt)
    seg((17,29),(105,29),c:muted,dash:"dotted")
    for j in range(5) {
      let y=12+8.5*j
      point(17,y,c:if calc.rem(j,2)==0 {accent} else {rust})
      seg((17,y),(82,y - 11),c:if calc.rem(j,2)==0 {accent} else {rust},w:0.95pt)
      trace(((77,y - 12),(82,y - 11),(78,y - 8.3)),c:muted,w:0.8pt)
    }
    seg((11,12),(11,29),c:rust)
    seg((11,12),(15,12),c:rust)
    seg((11,29),(15,29),c:rust)
    mark(1,18,[$a\/2$],c:rust)
    mark(86,10,[parallel rays])
    mark(45,47,[slit viewed from the side])
    mark(88,30,[axis])
  })
][The two red points form one pair separated by half the slit width. Their direction is shared by all the rays in the far-field approximation.]

#pagebreak(weak: true)
== Find the intensity between the zeros

Label points in the slit by $y$, measured from its center. Their phase shifts relative to the center are $k y sin theta$ up to a sign depending on the orientation. Let the center phase at the observation point be $psi$. Relative to the on-axis amplitude, the summed signal is
$ 1/a integral_(-a/2)^(a/2) cos(psi+k y sin theta) dif y. $
Expand the cosine. The term containing $sin(k y sin theta)$ integrates to zero by odd symmetry. Put $q=k sin theta$ and integrate the even term,
$ (cos psi)/a integral_(-a/2)^(a/2) cos(q y) dif y
  =cos psi (sin(q a/2))/(q a/2). $
With $beta=(pi a sin theta)/lambda$, the intensity relative to the central intensity is
$ I(theta)/I(0)=((sin beta)/beta)^2. $
At zero use the limit $(sin beta)/beta arrow.r 1$. The zeros occur at $a sin theta=m lambda$ for nonzero integers $m$ with feasible angles. When both first zeros exist, the central lobe is twice the width of either neighboring lobe on the horizontal scale below, provided all three lobes fit.

#plate[
  #panel(55, alt: "Relative intensity reaches one at the center. Zeros occur at plus and minus 1, 2 and 3. The curve rises only slightly above zero between consecutive zeros on each side.", {
    let p(x,y)=(62+16*x,43 - 36*y)
    seg(p(-3.45,0),p(3.45,0))
    seg(p(0,0),p(0,1.1),c:rulecolor,dash:"dotted")
    trace(range(-315,316).map(i=>{
      let z=calc.pi*i/100
      let a=if i==0 {1} else {calc.sin(z)/z}
      p(i/100,a*a)
    }))
    for i in range(-3,4) {
      mark(60+16*i,47,str(i))
      if i!=0 {point(..p(i,0),r:0.65)}
    }
    mark(65,3,[1])
    mark(77,22,[central maximum])
    mark(10,17,[$I\/I(0)$])
  })
][The horizontal axis is $(a sin theta)/lambda$. The central lobe runs from $-1$ to 1. Each neighboring lobe spans one unit. The side peaks are small because many contributions almost cancel.]

#pagebreak(weak: true)
== Combine two finite slits

Put two equal slits a center-to-center distance $d>a$ apart. The pattern from each slit has the same angular amplitude factor. Their centers differ in phase by $(2pi d sin theta)/lambda$. Thus the two-source interference pattern is multiplied by the single-slit intensity factor,
$ I(theta)/I(0)=((sin beta)/beta)^2 cos^2((pi d sin theta)/lambda). $
The simple two-source maxima mark where the squared cosine reaches one. The varying envelope can shift a nearby peak slightly or suppress an order completely.

#worked[Predict a missing order][
  Let $a=0.15$ millimeter, $d=0.45$ millimeter and $lambda=0.0006$ millimeter. The first diffraction zero is at $sin theta=lambda/a=0.004$. A two-source order $m$ has $sin theta=m lambda/d$. Equating these gives $m=d/a=3$. So order 3 falls exactly at a zero, as does order $-3$.

  On a screen 2000 millimeters away, the central lobe has approximate width $2(2000)(0.004)=16$ millimeters. The five orders $-2,-1,0,1,2$ lie strictly inside it. The apparent absence of an order has an explanation in the width of each opening.
]

#practice[
+ A slit is 10 wavelengths wide. Find the angle of its first minimum and the angular width of its central maximum.
+ A slit is narrower than one wavelength. Does the formula permit a first zero at a real angle? Explain how this fits the trend as width decreases.
+ Calculate the intensity relative to the center when $a sin theta=lambda/2$. Why is it nonzero even though the extreme rays are half a wavelength apart in path?
+ For two slits with $d=4a$ and $a>=lambda$, which nonzero interference orders coincide with diffraction zeros? Count the orders strictly inside the central diffraction lobe.
+ Double both slit width and separation, leaving wavelength and screen distance fixed. In the small-angle regime, what happens to the main lobe’s width, the fringe spacing and the count of interference orders within the central lobe?
][
+ The first zero satisfies $sin theta=1/10$, so $theta approx 5.74 degree$. The first zeros lie on opposite sides of the center, giving a width about $11.48 degree$.
+ The first zero would require $abs(sin theta)=lambda/a>1$, impossible. The pattern broadens as the opening narrows until no first zero fits in the forward angular range of this model.
+ Here $beta=pi/2$, so the ratio is $(2/pi)^2 approx 0.405$. Only the extreme contributions are half a cycle apart. Corresponding points in the two halves of the slit differ by just a quarter cycle.
+ Interference order $m$ and diffraction zero $j$ coincide when $m/d=j/a$. Thus $m=4j$ for nonzero integers $j$ whenever the angle exists. The central lobe contains orders $-3$ through 3, seven in all, assuming $a>=lambda$.
+ The width $2lambda D/a$ halves, and so does the spacing $lambda D/d$. The ratio $d/a$ is unchanged, so the number of orders inside the central lobe is unchanged under the stated small-angle assumption.
]

= A change of direction

A row of straight wave crests reaches a boundary obliquely. On the far side, crests move more slowly. The part of each crest that crosses first slows first. The line of the crest turns. How much does it turn?

== Match the phase along the boundary

Take a flat stationary interface, with coordinate $x$ along it and $y$ perpendicular to it, increasing into the second medium. A straight crest belongs to a *plane wave*. A possible phase is
$ k_x x+k_y y-omega t. $
Two points on the same crest at a given time have the same phase. If one is displaced from the other by $(Delta x,Delta y)$, then
$ k_x Delta x+k_y Delta y=0. $
This says the wave vector $(k_x,k_y)$ is perpendicular to the crest. Write $k=sqrt(k_x^2+k_y^2)$. Move a distance $s$ in the direction of that vector. The coordinates change by $(s k_x/k,s k_y/k)$, so the phase increases by $s k$. Consecutive crests differ by $2pi$, giving $k=2pi/lambda$.

In a time interval $Delta t$ the crest must move a distance $s$ along that direction with $s k=omega Delta t$. Hence its speed is $omega/k$. For an incoming ray at angle $theta$ from the normal, $k_x=k sin theta$ and $k_y=k cos theta$.

The incident, reflected and transmitted waves must meet the same boundary conditions at every point and time. For steady plane waves at a stationary interface this requires the same frequency and the same phase progression along the interface. At $y=0$ the phase is $k_x x-omega t$, so $omega$ and $k_x$ agree across the boundary. A constant phase offset is possible.

#plate[
  #panel(85, alt: "A horizontal interface separates speeds c and 0.6 times c. The transmitted ray lies closer to the vertical normal. Both sets of wavefronts cross their rays at right angles.", {
    let a=50deg
    let b=calc.asin(0.6*calc.sin(a))
    let o=(62,40)
    seg((7,40),(117,40),w:1.05pt)
    seg((62,1),(62,81),c:muted,dash:"dashed")
    let ray(z,r)=(62+r*calc.sin(z),40+r*calc.cos(z))
    seg(ray(a,-54),o,w:1.35pt,c:accent)
    seg(o,ray(b,43),w:1.35pt,c:accent)
    for (z,step,sign) in ((a,12,-1),(b,7.2,1)) {
      for j in range(1,5) {
        let (x,y)=ray(z,sign*step*j)
        let d=if j==1 {7} else {10}
        seg((x - d*calc.cos(z),y+d*calc.sin(z)),(x+d*calc.cos(z),y - d*calc.sin(z)),c:rust,w:0.9pt)
      }
      trace(range(21).map(j=>ray(z*j/20,sign*12)),c:muted,w:0.7pt)
    }
    mark(51,22,[$theta_1$])
    mark(64.8,56,[$theta_2$])
    mark(79,11,[speed $c_1$])
    mark(10,55,[speed $0.6c_1$])
    mark(91,34,[interface])
    mark(43,77,[normal])
  })
][The teal ray points from top left to bottom right. Short copper segments represent parts of successive wavefronts. At lower speed they become closer and the ray bends toward the normal.]

== Snell’s law in speed form

Since $k=omega/c$, equality of the tangential components gives
$ (sin theta_1)/c_1=(sin theta_2)/c_2. $
The reflected wave stays in the same medium and reverses its normal component. Its angle to the normal equals the incident angle. The transmitted wave keeps its frequency but its wavelength changes in proportion to its speed.

#worked[Follow a crest into the slower region][
  Let $c_1=5$ meters per second, $c_2=3$ meters per second and $theta_1=50 degree$. Then $sin theta_2=(3/5)sin(50 degree)$, giving $theta_2 approx 27.36 degree$. At a frequency of 2 hertz the wavelength changes from 2.5 to 1.5 meters. The crests cross the interface at the same rate on both sides.
]

== When a traveling solution runs out

Reverse the speeds. For incidence from the slower side $c_1<c_2$, the predicted $sin theta_2$ can exceed one. At the *critical angle* $theta_c=arcsin(c_1/c_2)$ the transmitted ray lies along the interface. Above that angle there is no traveling plane wave with a real normal wave number in the second medium.

A field can still exist there. To see it mathematically, take the two-dimensional scalar wave equation
$ u_(t t)=c_2^2(u_(x x)+u_(y y)). $
Try $u=e^(-a y)cos(k_x x-omega t)$ with $a>0$. The equation becomes $-omega^2=c_2^2(-k_x^2+a^2)$. Thus
$ a=sqrt(k_x^2-omega^2/c_2^2). $
This is positive and real precisely when the tangential wave number is too large for a traveling transmitted wave. The resulting *evanescent field* fades exponentially with distance from the interface.

The field carries no net energy across the boundary over a period. To see why, multiply the wave equation by $u_t$ and use the product rule as in Lesson 5. For the normalized energy density
$ e=1/2 (u_t^2+c_2^2(u_x^2+u_y^2)), $
we obtain $e_t=c_2^2((u_t u_x)_x+(u_t u_y)_y)$. In these units the normal power is $-c_2^2 u_t u_y$. In this field $u_t$ contains a sine while $u_y$ contains the cosine of the same phase. Their product averages to zero over one cycle. With no losses or other transmission channel, all incident power returns on average. This is total internal reflection.

== A second route using time

Join a source at $(0,-h)$ to a receiver at $(D,b)$, with $D,h,b>0$. Suppose a ray crosses the interface at $(s,0)$ and travels in straight segments at the respective speeds. The total travel time is
$ T(s)=sqrt(h^2+s^2)/c_1+sqrt(b^2+(D-s)^2)/c_2. $
Differentiation gives
$ T'(s)=s/(c_1 sqrt(h^2+s^2))-(D-s)/(c_2 sqrt(b^2+(D-s)^2)). $
The two fractions are sines of the angles divided by their speeds. Setting $T'=0$ recovers the phase-matching rule. Each distance has positive second derivative as a function of $s$. For example, $sqrt(h^2+s^2)$ contributes $h^2/(c_1 (h^2+s^2)^(3/2))$ to $T''$. Hence $T'$ increases strictly. It starts negative at $s=0$ and ends positive at $s=D$, so there is exactly one minimum.

#plate[
  #panel(53, alt: "The direct route crosses the horizontal interface nearer the source. The bent route crosses farther right at (s, 0) and descends more steeply toward the receiver.", {
    let S=(10,6)
    let D=(110,45)
    let O=(80,27)
    let P=(63.85,27)
    seg((4,27),(119,27))
    trace((S,P,D),c:muted,dash:"dashed",w:1.1pt)
    trace((S,O,D),w:1.35pt)
    seg((80,8),(80,45),dash:"dotted",c:rust)
    for p in (S,D,O) {point(..p)}
    mark(1,0,[source])
    mark(98,48,[receiver])
    mark(49,31,[straight],c:muted)
    mark(82,21,[$(s,0)$])
    mark(88,5,[fast side],c:accent)
    mark(6,43,[slow side],c:accent)
    mark(6,21,[$y=0$])
  })
][Moving the crossing to the right puts more horizontal travel on the fast side. How far we should move it depends on the speeds.]

#worked[Place the crossing by comparing marginal times][
  Take $h=3$, $b=4$, $D=7$, $c_1=4$ and $c_2=3$. Try $s=4$. Each segment has length 5. Increasing $s$ by a small $delta$ adds about $(4delta)/(5 dot 4)$ to the first travel time and subtracts about $(3delta)/(5 dot 3)$ from the second. They balance. Thus $T'(4)=0$, giving the minimum time $5/4+5/3 approx 2.917$. The straight path crosses at $s=3$ and takes $2.946$ time units to three decimal places.
]

#practice[
+ A wave enters a region at half its original speed with incident angle $30 degree$. Find the transmitted angle and wavelength ratio.
+ Why does a wave at normal incidence keep its direction even though its wavelength changes?
+ For $c_1=3$ and $c_2=5$ in matching units, find the critical angle. What does the plane-wave calculation predict at $45 degree$?
+ A transmitted field is $e^(-3y)cos(5x-8t)$ with distance in meters and time in seconds. Find the wave speed parameter $c_2$ for which it solves the two-dimensional wave equation. At what distance does its amplitude fall to $1/e$ of the boundary amplitude?
+ For equal speeds in the travel-time problem, show that the minimizing crossing lies on the straight line from source to receiver. Find $s$ in terms of $D,h,b$.
][
+ The transmitted sine is $(1/2)sin(30 degree)=1/4$, so the angle is about $14.48 degree$. Frequency is fixed, so wavelength halves with speed.
+ The incident tangential component is zero. The transmitted wave also has $k_x=0$, pointing along the normal. The normal wave number changes as $omega/c$.
+ The critical angle is $arcsin(3/5) approx 36.87 degree$. At $45 degree$ the formula would require $sin theta_2=(5/3)sin(45 degree)>1$. No real transmitted ray exists. A decaying field can remain near the interface.
+ Substitute into the equation to get $-64=c_2^2(-25+9)$. Thus $c_2=2$ meters per second. Solving $e^(-3y)=e^(-1)$ gives $y=1/3$ meter.
+ Equal speeds imply equal angles. Their tangents give $s/h=(D-s)/b$, so $s=D h/(h+b)$. This divides the horizontal distance in proportion to the vertical distances and gives one straight line.
]

= The speed of a packet

A group of ripples moves across a display. One crest seems to enter the group at the back, pass through it and disappear at the front. Which speed should we measure? We can follow a crest, or we can follow the region where the ripples are strongest.

== Two nearby wave numbers

Take two rightward sinusoids with distinct wave numbers $k_1,k_2$ and angular frequencies $omega_1,omega_2$. Let $k_m,omega_m$ be their arithmetic means and $Delta k=k_2-k_1$, $Delta omega=omega_2-omega_1$. Adding their unit-amplitude cosines with zero phase constants gives
$ 2cos((Delta k x-Delta omega t)/2)cos(k_m x-omega_m t). $
When the two wave numbers and the two frequencies are close, the second factor is a rapidly varying carrier. Its crests travel at $omega_m/k_m$. A maximum of the slow first factor travels at $(Delta omega)/(Delta k)$. This spatial version of beating produces repeating groups. A localized packet uses a band of many nearby wave numbers.

#worked[Track different features][
  Set $k_1=4$, $k_2=6$, $omega_1=6$ and $omega_2=8$ in radians, meters and seconds. The combined signal is $2cos(x-t)cos(5x-7t)$. A carrier crest initially at zero follows $x=7t/5$. The central envelope maximum follows $x=t$. After one second they are 0.4 meter apart. A crest of the carrier need not be an exact maximum of the product when the envelope is sloping.
]

To locate all the groups, look for maxima of the envelope magnitude $2 abs(cos((Delta k x-Delta omega t)/2))$. Its value is 2 whenever
$ Delta k x-Delta omega t=2pi n, quad n in ZZ. $
Neighboring group centers are $2pi/abs(Delta k)$ apart. In our example the separation is $pi$ meters and every center moves one meter per second. The envelope has twice as many maxima as the signed slow cosine, since each negative trough also counts.

#plate[
  #panel(76, alt: "Two markers start at zero on a pair of waves added together. One second later the envelope marker is at 1 meter and the carrier marker at 1.4 meters.", {
    let p(x,y,h)=(10+23*(x+1.5),h - 7*y)
    for (t,h) in ((0,17),(1,49)) {
      seg(p(-1.5,0,h),p(3,0,h),c:rulecolor)
      for d in (-1,1) {
        trace(range(301).map(j=>{
          let x=j*0.015 - 1.5
          p(x,d*2*calc.abs(calc.cos(x - t)),h)
        }),c:rust,dash:"dashed",w:0.9pt)
      }
      trace(range(401).map(j=>{
        let x=j*0.01125 - 1.5
        p(x,2*calc.cos(x - t)*calc.cos(5*x - 7*t),h)
      }),w:1.1pt)
      point(..p(t,2,h),c:rust)
      point(..p(1.4*t,2*calc.cos(0.4*t),h),c:accent)
      mark(0,h - 2,[$t=#t$])
    }
    for i in range(-1,4) {
      let x=p(i,0,0).at(0)
      seg((x,64),(x,65.5),c:muted,w:0.5pt)
      mark(x - 1.1,66,str(i))
    }
    mark(47,71,[position in meters])
  })
][The two marked features start together. In the second snapshot the carrier marker lies to the right of the red envelope marker. Both snapshots use the same horizontal scale.]

== A rule relating frequency to wave number

A *dispersion relation* is a function $omega(k)$ that gives the angular frequency of a traveling sinusoid. Its phase speed is $c_p=omega(k)/k$. Hold $k_1$ fixed. When $omega$ is differentiable there, the ratio $Delta omega/Delta k$ tends to its derivative as $k_2$ approaches $k_1$. This defines the *group velocity*
$ c_g=(dif omega)/(dif k). $
For a narrow band around $k_0$, approximating $omega(k)$ by a tangent line gives a common translation of the envelope at speed $c_g$ evaluated at $k_0$. If the slope varies appreciably across the band, different parts separate and the packet can spread.

For an ideal continuous string $omega=c k$ on the positive branch. Both speeds equal $c$. This explains why an arbitrary shape could translate without distortion. A model with separate masses gives a curved relation.

#pagebreak(weak: true)
#worked[Why the derivative moves an envelope][
  Choose the central frequency $omega_0=omega(k_0)$ and write another wave number as $k_0+q$. The tangent approximation makes its phase
  $ (k_0 x-omega_0 t)+q(x-c_g t). $
  All components share the first term, while the second depends on a single moving coordinate. Expand the cosine of the sum and add. The result takes the form
  $ A(x-c_g t)cos(k_0 x-omega_0 t)
    +B(x-c_g t)sin(k_0 x-omega_0 t). $
  Here $A$ and $B$ are sums of the slowly varying factors. The amplitude $sqrt(A^2+B^2)$ translates at $c_g$. The approximation lasts until the discarded frequency errors, multiplied by time, give appreciable phase errors.
]

== Replace the cord by equally spaced beads

Place identical point masses $m$ at horizontal spacing $h$ on a light string under tension $T$. With small slopes the force on bead $j$ is the difference of the vertical pulls from the two straight links. Let $u_j$ be its displacement. Then
$ m u''_j=T/h (u_(j+1)-2u_j+u_(j-1)). $
Try $u_j=A cos(k j h-omega t)$. The two neighboring cosines add to $2cos(k h)u_j$. The time derivative twice gives $-omega^2 u_j$. Therefore
$ omega^2=(2T)/(m h)(1-cos(k h))
  =(4T)/(m h)sin^2(k h/2). $
Consider $0<k<=pi/h$, down to a wavelength of two bead spacings. This covers the positive wave numbers before the spatial samples repeat a reflected pattern. Taking the positive square root,
$ omega=2sqrt(T/(m h))sin(k h/2). $

Write $z=k h/2$ and $c_0=sqrt(T h/m)$. The two speeds become
$ c_p=c_0 (sin z)/z, quad c_g=c_0 cos z. $
For long waves, $z$ is small and both approach $c_0$. For the shortest distinct alternating pattern, $z=pi/2$ and group velocity vanishes. Neighboring beads oscillate opposite to each other.

#plate[
  #panel(36, alt: "Beads spaced a distance h apart trace a smooth wave of wavelength 8h above. Below, a wavelength of 2h puts alternating beads at a crest and a trough.", {
    for (j,n) in ((0,8),(1,2)) {
      let y=8+18*j
      seg((29,y),(117,y),c:rulecolor)
      let pts=range(13).map(i=>(31+7*i,y - 6*calc.cos(2*calc.pi*i/n)))
      trace(pts,w:1.0pt)
      for (x,u) in pts {point(x,u,c:rust,r:0.86)}
      mark(1,y - 2,[$lambda=#n h$])
    }
  })
][In the second row each bead is at an extreme. A quarter of a period later they all pass through zero together.]

The last pattern is $u_j=A(-1)^j cos(omega t)$. Reversing the sign of $k$ leaves each displacement unchanged. The beads cannot distinguish the two directions of a crest.

#plate[
  #panel(50, alt: "Both speed ratios start at one. As the horizontal coordinate rises to one, the group speed ratio falls to zero while the phase speed ratio ends near 0.64.", {
    let p(r,v)=(11+101*r,36 - 30*v)
    seg(p(0,0),p(1.04,0))
    seg(p(0,0),p(0,1.12))
    for r in (0,0.5,1) {
      mark(9+101*r,38.5,str(r))
      mark(3,34.5 - 30*r,str(r))
    }
    trace(range(121).map(i=>{
      let z=calc.pi*i/240
      p(i/120,if i==0 {1} else {calc.sin(z)/z})
    }))
    trace(range(121).map(i=>p(i/120,calc.cos(calc.pi*i/240))),c:rust,dash:"dashed",w:1.2pt)
    mark(75,5,[phase],c:accent)
    mark(63,27,[group],c:rust)
    mark(58,44,[$k h\/pi$])
  })
][Phase and group speeds $c_p$ and $c_g$ divided by $c_0$. As $k h$ approaches $pi$, their predictions differ sharply.]

#practice[
+ A model has $omega=3k$ for $k>0$. Find both speeds. What happens to a packet made of many such rightward components?
+ For $omega=a sqrt(k)$ with $a>0$, show that group velocity is half the phase speed.
+ For two components with $k_1=9$, $k_2=11$, $omega_1=15$ and $omega_2=16$, compute the carrier and envelope speeds. Which passes the other?
+ In the bead chain at wavelength $4h$, compute $c_p/c_0$ and $c_g/c_0$.
+ The spacing is halved while the mass per length $m/h$ and tension stay fixed. What happens to $c_0$? For a fixed physical wavelength, explain how the speed difference changes as this refinement is repeated.
][
+ The ratio $omega/k$ and derivative $(dif omega)/(dif k)$ are both 3. Every term has phase $k(x-3t)$, so the whole packet translates at 3 without a change in shape.
+ Phase speed is $a/sqrt(k)$. Differentiating gives $c_g=a/(2sqrt(k))$, exactly half.
+ The carrier speed is $15.5/10=1.55$. The envelope speed is $(16-15)/(11-9)=0.5$. The carrier crests pass forward through the envelope.
+ Here $k=2pi/(4h)$ and $z=pi/4$. Thus $c_p/c_0=(sin(pi/4))/(pi/4)=2sqrt(2)/pi approx 0.900$, while $c_g/c_0=cos(pi/4)=sqrt(2)/2 approx 0.707$.
+ Because $c_0=sqrt(T/(m/h))$, it stays fixed. With wavelength fixed $k$ stays fixed while $z=k h/2$ tends to zero. Both speed ratios tend to one, so their difference tends to zero.
]

= A string inside a box

An opaque box has a ruler along its side and a pickup that measures vertical displacement. Can two short recordings tell us the length of a hidden string, the way its ends are held, and the shape it had at the instant of release?

We will use an idealized experiment. A uniform string, fixed on the left at $x=0$, has an unknown length $L>0.90$ meter. Its right end is either fixed or free to move vertically. The pickup is at $x=0.30$ meter. It reports signed displacement, positive above equilibrium and negative below. Assume small slopes, negligible loss, constant wave speed and exact timing.

== Calibrate the reasoning on a visible string

#worked[Which distance did an echo travel?][
  On a different string of length $L>0.80$ meter, a source at $x=0.20$ meter launches identical upward pulses at time zero. A sensor at $x=0.50$ meter first sees a direct pulse at 3 milliseconds, a downward pulse at 7 milliseconds and an upward return at 13 milliseconds. Its known left end is fixed at zero.

  The direct distance $0.30$ meter gives $c=0.30/0.003=100$ meters per second. The route via zero has length $0.20+0.50=0.70$ meter. Its travel time and inversion match the second pulse. A right-end reflection has total distance
  $ (L-0.20)+(L-0.50)=100(0.013). $
  Thus $L=1$ meter. The upward return identifies a free right end. This reasoning uses the sign of the measured displacement. A record of energy alone would lose it.
]

#plate[
  #panel(51, alt: "On the visible one-meter string, paths run from 0.20 to 0.50 meter directly, via the end at zero, or via the end at one meter.", {
    for (j,s) in ((0,[direct]),(1,[via left]),(2,[via right])) {
      let y=11+16*j
      mark(1,y - 2,s)
      seg((22,y),(117,y),c:rulecolor)
      let x(r)=22+95*r
      let a=x(.2)
      let b=x(.5)
      let target=if j==0 {b} else if j==1 {22} else {117}
      let tint=if j==1 {rust} else {accent}
      for r in (0,0.2,0.5,1) {
        seg((x(r),y - 5),(x(r),y+5),c:muted,w:0.4pt)
      }
      if j==0 {
        seg((a,y),(b,y),c:tint,w:1.5pt)
      } else {
        trace(((a,y - 3),(target,y - 3),(target,y+3),(b,y+3)),c:tint)
      }
      let h=if j==0 {y} else {y+3}
      let d=if j==2 {3} else {-3}
      trace(((b+d,h - 1.7),(b,h),(b+d,h+1.7)),c:tint,w:1pt)
    }
    mark(21,0,[0])
    mark(37,0,[source])
    mark(65,0,[sensor])
    mark(114,0,[$L$])
  })
][Paths for the visible string. The small vertical offsets separate outward and returning journeys on the same line. Only horizontal distances count.]

== Recording A · short pulses

Now return to the box. An upward pulse of duration less than one millisecond leaves $x=0.10$ meter in each direction at $t=0$. The three earliest arrivals at the pickup are shown below. Use the center of each pulse for timing. A pulse passes the pickup without disturbing its onward journey.

#plate[
  #panel(49, alt: "An upward triangular pulse at 2 milliseconds is followed by equally large downward pulses at 4 and 20 milliseconds. Displacement is zero between them.", {
    let x(t)=10+4.65*t
    seg((8,22),(118,22))
    for t in (0,2,4,8,12,16,20) {
      seg((x(t),22),(x(t),24),w:0.6pt)
      mark(x(t) - 1.5,37,str(t))
    }
    for (t,d) in ((2,1),(4,-1),(20,-1)) {
      let y=22 - 12*d
      trace(((x(t - .45),22),(x(t),y),(x(t+.45),22)),c:if d==1 {accent} else {rust})
      point(x(t),y,c:if d==1 {accent} else {rust})
    }
    mark(13,2,[up])
    mark(34,28,[down])
    mark(108,28,[down])
    mark(48,44,[time in milliseconds])
  })
][The pulses arrive at 2, 4 and 20 milliseconds. The vertical scale is the same for all three.]

== Recording B · a plucked note

An upward pull at a single point $p L$, with $0<p<1$, forms a triangle of height $H$. The string is released from rest. The pickup initially reads $3.0$ millimeters. A recording over many cycles shows the following lines through 340 hertz. Use the exact frequencies implied by recording A when matching these rounded values to mode numbers.

#plate[
  #table(columns: 2, align: (center,center),
    table.header([Frequency in hertz],[Signed cosine coefficient / first coefficient]),
    [41.67],[$1$],
    [83.33],[$sqrt(2)/4$],
    [208.33],[$1/25$],
    [291.67],[$-1/49$],
  )
][The clock starts at release. The sign tells whether the cosine term initially adds to or subtracts from the measured displacement. All other coefficients in the frequency range are zero.]

#pagebreak(weak: true)
== Separate the two causes of silence

For a fixed pair of ends, a pickup at fractional position $d$ records a cosine coefficient
$ S_n=b_n sin(n pi d), quad
  b_n=(2H sin(n pi p))/(n^2 pi^2 p(1-p)). $
The pluck sets $b_n$ while the pickup multiplies by its own spatial factor. Moving the pickup changes only the second part of this calculation. Treat each exact zero as a clue to one of these two positions.

#idea[Keep one measurement in reserve][
  Use the two strongest lines to infer the pull position. Predict the weaker two and the missing lines independently. A wrong sign or an extra line would send us back to check the end conditions, the assumed triangular release or the sensor position.
]

#practice[
+ Use the first two arrivals in recording A to find $c$ and check which pulse came from the left end.
+ Determine $L$ and the right-end condition. Calculate the earliest arrival via both ends to check your identification.
+ Predict the fundamental frequency. Identify the observed modes among the first eight. Which missing modes can be explained by the pickup alone?
+ Derive $S_2/S_1$ in terms of $p$ for this pickup. Find the pull position in meters and the height $H$. If the coefficient signs had been lost, what other pull position would fit the magnitude ratios?
+ Predict the signed ratios for the two weaker lines and explain the remaining missing modes. Which of the first eight modes appear if the pickup moves to $L/6$?
+ The mass per unit length is $0.006$ kilogram per meter. Find the tension, then the tension giving a 50-hertz fundamental at the same length and mass per unit length. Predict the new right-end return time for recording A.
][
+ The direct path gives $c=(0.30-0.10)/0.002=100$ meters per second. A left reflection covers $0.10+0.30=0.40$ meter in $0.004$ second. The fixed end reverses the displacement, explaining the negative sign.
+ A right reflection covers $2L-0.40$ meters. The two routes via both ends cover $2L-0.20$ and $2L+0.20$, both longer. Hence $2L-0.40=100(0.020)=2$, so $L=1.20$ meters. Inversion identifies a fixed right end. The first double reflection arrives at $2.20/100=0.022$ second, after the first three pulses.
+ The fundamental is $100/(2 dot 1.20)=125/3$ hertz. The lines are modes 1, 2, 5 and 7. The pickup fraction $d=0.30/1.20=1/4$ removes multiples of 4, so it explains 4 and 8.
+ The double-angle identity gives $b_2/b_1=cos(pi p)/2$. The pickup contributes a factor $1/sin(pi/4)=sqrt(2)$, so $S_2/S_1=cos(pi p)/sqrt(2)$. Thus $cos(pi p)=1/2$, giving $p=1/3$ and $p L=0.40$ meter. The sensor is on the rising side, so $3.0=H(0.30/0.40)$ in millimeters and $H=4.0$ millimeters. Reflecting the pluck to $p=2/3$, at $0.80$ meter, preserves all magnitude ratios. To retain the initial reading we would then need $3.0=H(0.30/0.80)$, or $H=8.0$ millimeters. This doubles every absolute spectral magnitude, so a calibrated first coefficient could also distinguish the positions.
+ For $n=5$, the factors $sin(5pi/3)$ and $sin(5pi/4)$ both reverse sign relative to mode 1. The ratio is $1/25$. For 7 only the pickup factor reverses sign, giving $-1/49$. The pluck removes 3 and 6. At $d=1/6$ only mode 6 of the first eight is removed by the pickup itself. Modes 1, 2, 4, 5, 7 and 8 appear.
+ From $c=sqrt(T/mu)$ the tension is $0.006(100)^2=60$ newtons. The new speed is $2(1.20)(50)=120$ meters per second, requiring $0.006(120)^2=86.4$ newtons. The unchanged 2-meter route takes $2/120$ second, about $16.67$ milliseconds. All three pulse times scale by $100/120$, while the harmonic frequency ratios stay fixed.
]
