#import "../press.typ": *
#show: course.with("mathematical-physics", 18, 23, [Why can a vibrating string, a cooling rod and a quantum particle share the same spatial patterns?])
#start[You can solve linear second-order differential equations, find matrix eigenvectors, use complex exponentials and probability, and differentiate and integrate functions of several variables.][You will derive field equations, test conservation laws and use modes, probability and geometry to distinguish physical models from measurements.]

= Two oscillators and a hidden basis

Two identical masses slide without friction on a line. A spring joins them and another spring connects each to a fixed wall. All three springs have stiffness $k$. If both masses are displaced to the right by the same amount, which springs change length? What happens if the two displacements are equal and opposite?

#plate[
  #image("../art/mathematical-physics-pair.svg", width: 91%, alt: "A spring on each side anchors two masses to walls. A third spring joins the masses. One pattern moves both equally right. The other moves them equally toward each other.")
][The arrows specify displacement patterns from equilibrium. In the first pattern the middle spring keeps its length. In the second it changes length twice as much as either outer spring.]

Let $x_1,x_2$ be signed displacements to the right. In the linear regime a spring stretched by $s$ pulls its ends toward each other with force of magnitude $k s$ for $s>0$. Compression reverses the forces. The middle spring has extension $x_2-x_1$. Thus
$ m dot.double(x)_1=-k x_1+k(x_2-x_1), $
$ m dot.double(x)_2=-k x_2-k(x_2-x_1). $
For the column vector $x$ of displacements, this is $m dot.double(x)=-K x$ with
$ K=k mat(2,-1;-1,2). $
We have a coupled system. Pulling one mass affects the acceleration of the other.

== Look for patterns that keep their shape

Try $x(t)=a q(t)$ with constant nonzero vector $a$. Substitution gives $m a dot.double(q)=-K a q$. For a nontrivial solution, $K a$ must be parallel to $a$. If $K a=lambda a$, the single scalar equation becomes $dot.double(q)+(lambda/m)q=0$. Positive $lambda$ gives oscillation at angular frequency $sqrt(lambda/m)$.

#worked[Two normal modes][
  The matrix maps $(1,1)$ to $k(1,1)$ and $(1,-1)$ to $3k(1,-1)$. The common motion has angular frequency $omega_+=sqrt(k/m)$. The opposing motion has $omega_-=sqrt(3k/m)$. These two independent patterns are called *normal modes*.

  Pull only the left mass through distance $A$ and let both go from rest. The starting vector is $A(1,1)/2+A(1,-1)/2$. Each component then follows its own cosine. Consequently
  $ x_1=A/2 (cos(omega_+ t)+cos(omega_- t)), $
  $ x_2=A/2 (cos(omega_+ t)-cos(omega_- t)). $
  The right mass starts at zero yet generally moves at later times. Its initial acceleration from these formulas is $k A/m$, consistent with the spring forces.
]

== Why symmetry is useful

The stiffness matrix is real and symmetric. If $K a=lambda a$ and $K b=mu b$, then $lambda a dot b=(K a) dot b=a dot (K b)=mu a dot b$. Distinct eigenvalues therefore give orthogonal patterns. With equal masses, projections onto normalized modes separate the equations. Later we will replace vectors by functions and the dot product by an integral.

#practice[
+ For $m=2$ kg and $k=8$ N/m find both angular frequencies and periods.
+ Both masses start at zero displacement with velocities $(V,-V)$. Find their positions at time $t$.
+ Keep outer stiffness $k$ and change the middle stiffness to $b>0$. Determine both new eigenvalues by testing the two patterns.
+ Show that $E=1/2 m norm(dot(x))^2+1/2 x dot (K x)$ is constant. Identify the three spring contributions to the second term.
][
+ The frequencies are $sqrt(8/2)=2$ and $sqrt(24/2)=2sqrt(3)$ rad/s. Divide $2pi$ by each to get periods $pi$ and $pi/sqrt(3)$ s.
+ The initial velocity is entirely in the opposing mode. The sine function starts at zero with derivative $omega_-$, so $x=(V/omega_-) sin(omega_- t)(1,-1)$ gives the required initial data.
+ Equal shifts leave the middle spring unchanged, giving eigenvalue $k$. Opposite shifts give an additional restoring force of magnitude $2b$ times the displacement of either mass. The second eigenvalue becomes $k+2b$.
+ Symmetry makes the potential derivative $dot(x) dot K x$. The kinetic derivative is $m dot(x) dot dot.double(x)$, so the sum vanishes by the equation. Expanding the potential gives $k(x_1^2+(x_2-x_1)^2+x_2^2)/2$, one term per spring.
]

= From local forces to a wave equation

Instead of two moving masses, consider a long chain of equally spaced beads. The beads move a little in the transverse direction. Tension $T$ in the string joining them stays approximately constant. How should the bead mass scale as the spacing shrinks if the total mass of a fixed length is to stay unchanged?

Let the spacing be $h$ and assign mass $rho h$ per bead, where $rho$ is mass per unit length. Denote the vertical displacement at horizontal position $x$ and time $t$ by $u(x,t)$. We assume small slopes, negligible horizontal motion and no external transverse load.

#plate[
  #image("../art/mathematical-physics-slice.svg", width: 92%, alt: "A short string segment curves upward between x and x plus h. At the left endpoint tension points up and left. At the right endpoint it points up and right.")
][The vertical scale is exaggerated. The two tensions act along the endpoint tangents. For small slopes their total vertical component is approximately the tension times the difference of slopes.]

== A difference of differences

A segment of slope $s$ makes an angle whose sine is $s/sqrt(1+s^2)$. For $abs(s)<<1$ replace this by $s$. The slope to the right minus the slope to the left then gives the bead equation
$ rho h u_(t t)(x,t)=T ((u(x+h,t)-u(x,t))/h-(u(x,t)-u(x-h,t))/h). $
Subscripts $t t$ and $x x$ denote second partial derivatives. Divide by $rho h$. The spatial expression is now a centered second difference divided by $h^2$. For a smooth function it tends to $u_(x x)$ as $h$ decreases. For instance, the constant and linear terms cancel in the Taylor expansions while two quadratic terms add.

#pagebreak()

#worked[A continuum equation][
  Under a smooth continuum approximation, the chain is described by
  $ u_(t t)=c^2 u_(x x), quad c=sqrt(T/rho). $
  The ratio $T/rho$ has units $( "kg" dot "m"/"s"^2 )/( "kg"/"m" )$, equal to squared speed. Substituting $u=f(x-c t)$ gives $u_(t t)=c^2 f''$ and $u_(x x)=f''$. Every smooth shape translated at speed $c$ satisfies this equation.
]

== A local conservation law

The density of kinetic plus elastic energy in this model is
$ e=1/2 rho u_t^2+1/2 T u_x^2. $
For the elastic term, a short segment originally of length $dif x$ gains approximate length $(sqrt(1+u_x^2)-1)dif x approx 1/2 u_x^2 dif x$. Multiply by tension for the work of stretching.

Differentiate $e$ in time, replace $rho u_(t t)$ by $T u_(x x)$ and use the product rule. This gives $e_t=T (u_t u_x)_x$. Define a rightward energy flux $J=-T u_t u_x$. The result $e_t+J_x=0$ means that change inside any interval is accounted for by transport across its endpoints,
$ dif/(dif t) integral_a^b e dif x=J(a,t)-J(b,t). $
Fixed ends have $u_t=0$ there, so the total energy on a fixed string remains constant. Even as a particular point quiets down, its energy can be traveling elsewhere.

#practice[
+ A string has $T=20$ N and $rho=0.05$ kg/m. Calculate wave speed. If tension quadruples, what happens to speed?
+ Evaluate the centered second difference divided by $h^2$ for $u=x^4$. Find the error compared with the exact second derivative.
+ Find the energy flux of $u=f(x-c t)$ and verify that $J=c e$. How does the sign change for $f(x+c t)$?
+ Suppose $rho u_(t t)=T u_(x x)-b u_t$ with $b>0$ and fixed ends. Derive the time derivative of total energy.
][
+ $c=sqrt(20/0.05)=20$ m/s. Since speed depends on the square root, quadrupling tension doubles it to 40 m/s.
+ Expanding $(x+h)^4-2x^4+(x-h)^4$ gives $12x^2 h^2+2h^4$. Division by $h^2$ leaves $12x^2+2h^2$, an excess of $2h^2$ over $12x^2$.
+ For the rightward shape $u_t=-c f'$ and $u_x=f'$. Thus $J=T c(f')^2$. Since $rho c^2=T$, the two equal energy terms add to $e=T(f')^2$. A leftward shape has $u_t=c f'$, giving $J=-c e$.
+ The additional acceleration term contributes $-b u_t^2$ to $e_t$. Integrate the local equation from 0 to the string length $L$. Both endpoint fluxes vanish. The derivative is $-integral_0^L b u_t^2 dif x<=0$, quantifying the energy loss due to damping.
]

= Which way does a pulse travel?

A string is pulled into a smooth bump and released at rest. Would the bump travel right, left or neither? To answer, use an ideal infinite string with no boundaries, wave speed $c>0$, initial shape $u(x,0)=f(x)$ and initial transverse velocity $u_(t)(x,0)=g(x)$.

#plate[
  #image("../art/mathematical-physics-split.svg", width: 89%, alt: "An initial bump centered on zero splits into two copies of half its height. They move apart at equal speeds, leaving the center flat.")
][A bump released from rest separates into two half-height copies moving in opposite directions. At the initial instant the velocities of the copies cancel.]

== Use coordinates that travel

Set $xi=x-c t$ and $eta=x+c t$. In these coordinates $u(x,t)=w(xi,eta)$. The chain rule gives $u_x=w_xi+w_eta$ and $u_t=-c w_xi+c w_eta$. Differentiate once more, assuming continuous second derivatives, to obtain
$ u_(t t)-c^2 u_(x x)=-4c^2 w_(xi eta). $
Thus $w_xi$ is independent of $eta$. Integrating in $xi$ gives $w=F(xi)+G(eta)$. The arbitrary functions $F$ and $G$ travel right and left respectively.

At time zero $F+G=f$ and $-c F'+c G'=g$. Differentiate the first relation and solve for both derivatives. We get $F'=(f'-g/c)/2$ and $G'=(f'+g/c)/2$. Integrating and adding the translated pieces yields d'Alembert's formula
$ u(x,t)=(f(x-c t)+f(x+c t))/2+1/(2c) integral_(x-c t)^(x+c t) g(s) dif s. $
The constants of integration cancel because $F+G=f$. This formula applies to smooth data, with $f$ twice continuously differentiable and $g$ once continuously differentiable.

#worked[An initial velocity with no displacement][
  Take $c=2$, $f=0$ and $g(x)=cos x$ in chosen units. The integral gives
  $ u(x,t)=(sin(x+2t)-sin(x-2t))/4=1/2 cos x sin(2t). $
  At zero time the displacement vanishes. The time derivative is $cos x cos(2t)$, as required initially. A formula using only the initial shape would have incorrectly predicted an undisturbed string.
]

== What can influence a point?

For $t>0$, the value at $(x,t)$ depends only on initial data within $[x-c t,x+c t]$. A disturbance outside that interval has not had time to arrive. Such finite propagation will distinguish waves from diffusion.

On the half-line $x>=0$, suppose the left end is fixed with $u(0,t)=0$. Extend the initial data to negative $x$ by odd reflection and use the whole-line formula. The terms at $x=0$ cancel by oddness. With smooth compatible data the restriction solves the desired problem. A leftward pulse returns inverted. For the free-end condition $u_(x)(0,t)=0$, an even extension makes the slope vanish and returns the pulse upright.

#practice[
+ For $f=cos x$, $g=0$ and $c=3$, find $u(x,t)$ and express it as a product of a spatial factor and a time factor.
+ Choose the initial velocity that sends the whole initial shape $f$ to the right without splitting. Check its sign by differentiation.
+ With $c=2$ find the interval of initial data that can affect $(x,t)=(5,3)$. Could an initial disturbance supported only on $[12,13]$ affect this point?
+ A narrow leftward pulse centered at $x=6$ reaches a fixed end at zero. For $c=2$ when does its center return to $x=4$? How does the sign depend on the boundary?
][
+ The formula gives $(cos(x-3t)+cos(x+3t))/2$. The cosine addition rule simplifies it to $cos x cos(3t)$. The spatial nodes stay in place.
+ A pure rightward solution is $f(x-c t)$. Its initial time derivative is $-c f'(x)$. Substitution into $G'=(f'+g/c)/2$ removes the leftward variation.
+ The interval is $[5-6,5+6]=[-1,11]$. The stated disturbance lies outside. Neither endpoint values of $f$ nor any velocity in the integral can change.
+ The center travels 6 units to the boundary and 4 units back. Time is $(6+4)/2=5$. A fixed end returns the opposite sign by odd reflection. A free end returns the original sign by even reflection.
]

= The boundary chooses the notes

Now fix a string at $x=0$ and $x=L$. We seek motions that keep a single spatial pattern, as the two masses did in Lesson 1. Try $u(x,t)=X(x)q(t)$ in $u_(t t)=c^2 u_(x x)$. Where division is possible,
$ (q'')/(c^2 q)=(X'')/X. $
One side depends only on time and the other only on position. For a nonzero separated solution they share a constant, written $-lambda$. Equivalently choose a point where $X$ is nonzero to determine the time equation, then substitute back. This avoids dividing at nodes.

== A boundary eigenvalue problem

The spatial equation is $-X''=lambda X$, with $X(0)=X(L)=0$. Take real $X$. Multiply by $X$ and integrate by parts. The endpoint term vanishes, leaving
$ lambda integral_0^L X^2 dif x=integral_0^L (X')^2 dif x. $
Thus $lambda>=0$. Equality would force a constant, hence zero by the fixed ends. Only positive values can give nonzero real modes.

#worked[Quantize the wavelength][
  Put $k=sqrt(lambda)$. Then $X=A cos(k x)+B sin(k x)$. The first boundary sets $A=0$. The second requires $sin(k L)=0$, since $B$ must be nonzero. Thus
  $ k_n=(n pi)/L, quad X_(n)(x)=sin(k_n x), quad n=1,2,3,... $
  The time equation $q''+c^2 k_n^2 q=0$ gives angular frequency $omega_n=c k_n$. One complete cycle takes $(2pi)/omega_n$, so the frequencies in cycles per second are $(n c)/(2L)$.
]

#plate[
  #image("../art/mathematical-physics-modes.svg", width: 89%, alt: "Three standing sine patterns fit one, two and three half-waves. The ends are always nodes. The second pattern has a midpoint node, and the third has nodes at one third and two thirds of the string length.")
][Each successive shape fits one more half-wavelength between fixed ends. The marked nodes have zero displacement for all time in that mode.]

== Orthogonality from the endpoints

Define the inner product $⟨X,Y⟩=integral_0^L X Y dif x$ for real shapes. For two eigenfunctions $X,Y$ with eigenvalues $lambda,mu$,
$ (lambda-mu) ⟨X,Y⟩ = integral_0^L (X Y''-X''Y) dif x. $
The integrand is the derivative of $X Y'-X'Y$. Both boundary values vanish. Distinct eigenvalues therefore yield zero inner product. The proof is the continuous version of the symmetric matrix argument from Lesson 1.

Suppose an initial displacement is a finite sum of such modes. Multiply by $X_n$ and integrate. Orthogonality kills every other term, leaving the desired coefficient times $integral_0^L sin^2(k_n x) dif x=L/2$. We can recover each amplitude with one integral. Initial velocity can be projected in exactly the same way.

#practice[
+ A string has $L=0.8$ m and $c=160$ m/s. Calculate its first three frequencies in hertz. Where are the interior nodes of mode three?
+ Use the cosine double-angle identity to verify the squared norm $L/2$.
+ Suppose $u(x,0)=2X_1-X_3$ and $u_(t)(x,0)=V X_2$. Write the full solution and check both initial data.
+ Keep the left end fixed but impose $X'(L)=0$ on the right. Determine the positive wave numbers. What happens to the lowest frequency?
][
+ The lowest frequency is $160/(2(0.8))=100$ Hz. The next two are 200 and 300 Hz. The third has interior nodes at $L/3$ and $2L/3$, about 0.267 m and 0.533 m.
+ Replace $sin^2(k_n x)$ by $(1-cos(2k_n x))/2$. The cosine integrates to a sine vanishing at both endpoints. The constant leaves $L/2$.
+ Use $u=2X_1 cos(omega_1 t)-X_3 cos(omega_3 t)+(V/omega_2)X_2 sin(omega_2 t)$. At zero the cosines give the displacement. Differentiating kills those terms at zero and cancels the factor $1/omega_2$ on the velocity term.
+ The left end again gives $X=B sin(k x)$. The right derivative vanishes when $cos(k L)=0$. Thus $k=(n-1/2)pi/L$ for $n=1,2,...$. The lowest frequency is $c/(4L)$, half the fixed–fixed value.
]

= Reconstruct a plucked string

A string of length $L$ is lifted a small height $A$ at its midpoint and held straight on either side. On the left half the initial shape is $f(x)=(2A x)/L$. The other half satisfies $f(L-x)=f(x)$. Can a sum of smooth sine waves reproduce a shape with a sharp corner?

#plate[
  #image("../art/mathematical-physics-tent.svg", width: 91%, alt: "A triangular initial displacement peaks at half the string length. A single sine reaches about 81 percent of that height. The sum of the first three odd harmonics reaches about 93 percent.")
][The fundamental alone rounds off the peak. Adding the third and fifth modes gives a closer fit to the straight segments.]

== A best approximation with N shapes

Set $X_n=sin(n pi x/L)$ and $S_N=sum_(n=1)^N b_n X_n$. Choose the coefficients by projection,
$ b_n=2/L integral_0^L f(x) X_(n)(x) dif x. $
Then $f-S_N$ is orthogonal to every included $X_n$ by Lesson 4. For any other sum $V$ of the same modes, expand the square of $(f-S_N)+(S_N-V)$. The cross term integrates to zero, so
$ norm(f-V)^2=norm(f-S_N)^2+norm(S_N-V)^2, $
where $norm(w)^2=integral_0^L w^2 dif x$. Projection therefore minimizes integrated squared error. The best fit at one chosen point could require a different criterion.

#pagebreak()

#worked[The midpoint pluck][
  Reflecting around the midpoint preserves $f$ and multiplies $X_n$ by $(-1)^(n+1)$. For even $n$ the two half integrals cancel. For odd $n$ they agree. Write $k=(n pi)/L$. Integration by parts gives
  $ integral_0^(L/2) x sin(k x) dif x=-L/(2k) cos(k L/2)+sin(k L/2)/k^2. $
  The cosine vanishes for odd $n$. Multiplying by the slope $2A/L$, the factor two for symmetry and the normalization $2/L$ yields, for all $n$,
  $ b_n=(8A)/(pi^2 n^2) sin(n pi/2). $
  Thus the nonzero coefficients alternate sign. An initial release from rest multiplies each mode by $cos((n pi c t)/L)$ during the subsequent vibration.
]

== Does the series actually equal the shape?

Decay like $1/n^2$ ensures a uniformly convergent series, since its absolute tail is bounded by a convergent numerical tail independent of $x$. To identify the sum, put $z=pi x/L$ and extend the rescaled tent to an odd, continuous, $2pi$-periodic function $F$. Its Fourier series has only sine terms. In this paragraph $S_N$ is written in the variable $z$.

Define $D_(N)(s)=1+2sum_(n=1)^N cos(n s)$. The addition rules for cosine and the projection integrals give
$ S_(N)(z)=1/(2pi) integral_(-pi)^pi F(z-s)D_(N)(s) dif s. $
Indeed, after substituting $y=z-s$, the cosine terms in $y$ integrate to zero against odd $F$ and the sine terms give the stated coefficients. The kernel integral is $2pi$ because the cosines each have zero integral. Subtract $F(z)$ by replacing $F(z-s)$ in this expression with $F(z-s)-F(z)$.

Now $D_(N)(s)=sin((N+1/2)s)/sin(s/2)$ for nonzero $s$ in this interval. For fixed $z$ the quotient $(F(z-s)-F(z))/sin(s/2)$ is piecewise smooth with bounded one-sided limits and derivatives. Near zero its numerator is linear on each side and the denominator behaves like $s/2$. Integrate the quotient times $sin((N+1/2)s)$ by parts on each smooth piece. Both endpoint and integral terms are bounded by a constant divided by $N+1/2$. There are finitely many pieces. Thus $S_(N)(z)-F(z)$ tends to zero, even at the peak.

#pagebreak()

== What the approximation guarantees

For every position and time, omitting all terms after $N$ creates a displacement tail bounded by
$ (8A)/pi^2 sum_(n>N) 1/n^2 <= (8A)/(pi^2 N). $
The inequality compares decreasing rectangles with the area under $1/x^2$ starting at $N$. This bound also applies to the time-dependent sum because the cosine factors have magnitude at most one.

We can also identify the motion for every time. Extend $f$ oddly with period $2L$ to enforce both fixed ends. The average of its translates by $c t$ and $-c t$ is the released shape from Lesson 3. Insert the convergent series in both translates and average term by term. The sine addition rule produces precisely the factors $cos((n pi c t)/L)$.

The sharp corner calls for care with derivatives. Differentiating a mode twice in space multiplies its coefficient by a quantity growing as $n^2$. We cannot use this same bound to justify a classical second derivative at a moving corner. The reflected pulses give a continuous motion that satisfies the wave equation classically between the traveling changes of slope.

#practice[
+ Compute $b_1,b_2,b_3,b_5$. At the midpoint do the three nonzero terms reinforce or cancel? Estimate the reconstructed height there as a fraction of $A$.
+ Find the smallest integer $N$ for which the displayed uniform error bound guarantees less than one percent of the pluck height.
+ Prove the kernel formula by multiplying $D_(N)(s)$ by $sin(s/2)$ and expanding each product of a sine and a cosine.
+ Evaluate the series at the midpoint to derive the sum of the reciprocals of the odd squares. State why inserting a particular point is justified here.
+ A different pluck gives $f=3X_1+2X_4$. Find the integrated squared error of the best approximation using modes 1 through 3. Compare with using modes 1 and 4 only.
][
+ The coefficients are $(8A)/pi^2,0,-(8A)/(9pi^2),(8A)/(25pi^2)$. At the midpoint each sine has the same sign as its coefficient for odd modes, so the contributions reinforce. The height fraction is $8/pi^2 (1+1/9+1/25) approx 0.933$.
+ Require $8/(pi^2 N)<0.01$, giving $N>800/pi^2 approx 81.06$. Thus 82 suffices by this estimate. Since the even coefficient is zero, the sums through 81 and 82 coincide.
+ The product $2 sin(s/2)cos(n s)$ equals $sin((n+1/2)s)-sin((n-1/2)s)$. Summing leaves the last positive term and $-sin(s/2)$. The latter cancels the first term of $D_(N)(s) sin(s/2)$, proving the formula.
+ At $x=L/2$, $f=A$ and every odd mode contributes $(8A)/(pi^2 n^2)$. Cancel $A>0$ to get $sum_(j=0)^infinity 1/(2j+1)^2=pi^2/8$. The convergence argument applied to each fixed position including this corner.
+ Projection onto the first three modes keeps $3X_1$ and misses $2X_4$. The squared norm of the remainder is $4(L/2)=2L$. Using just modes 1 and 4 captures the shape exactly and gives zero error.
]

= Why heat loses the fine detail first

A thin insulated-sided rod has temperature excess $u(x,t)$ over a reference temperature. Ignore any variation across a section. Let $C>0$ be heat capacity per unit length. In this model energy per unit length relative to the reference is $C u$. A heat current $J$ transports energy to the right. Conservation gives the same local structure as for wave energy,
$ C u_t+J_x=0. $
The physics enters through a new relation. Fourier's conduction law in this one-dimensional model is $J=-K u_x$ with constant $K>0$. Heat flows down the temperature gradient. Combining the equations gives
$ u_t=kappa u_(x x), quad kappa=K/C. $
Thermal diffusivity $kappa$ has units of length squared per time. The single time derivative means one initial temperature profile defines the initial-value problem once the boundary conditions are specified.

== Same shapes, different clocks

Hold both ends at the reference temperature. The sine modes $X_n=sin(n pi x/L)$ have zero endpoint values as required. Substitute $u=q_(n)(t)X_(n)(x)$. This time the coefficient obeys
$ q'_n=-kappa((n pi)/L)^2 q_n. $
Thus $q_(n)(t)=q_(n)(0)exp(-n^2 tau)$ with dimensionless time $tau=(kappa pi^2 t)/L^2$. The decay time of the third mode is one ninth that of the first.

#plate[
  #image("../art/mathematical-physics-heat.svg", width: 97%, alt: "At scaled time zero the profile has two peaks with a valley between them. By time 0.2 there is one central peak. By time 1 a lower, nearly sinusoidal profile remains.")
][Cooling from $X_1+0.35X_3$. The twin peaks disappear quickly as the third mode fades. All profiles use the same vertical scale.]

#worked[Can an old temperature profile be recovered?][
  At $tau=1$ an observed third-mode amplitude must be multiplied by $e^9 approx 8103$ to infer its initial value. A measurement error of 0.001 in that mode becomes about 8.10 in the reconstruction. For mode $n$ the amplification factor is $e^(n^2)$. Exact inversion of a finite set of coefficients is straightforward. Its sensitivity to observation errors grows rapidly with spatial resolution.
]

== Boundary conditions decide what survives

Thermally insulated ends impose $u_x=0$. Integrate the heat equation over the rod. The mean temperature then stays fixed since the two endpoint slopes vanish. The constant function is a mode with zero eigenvalue. Every nonconstant cosine mode $cos(n pi x/L)$ for $n>=1$ decays, leaving only the mean for a finite sum.

For either fixed zero temperatures or insulated ends, integrate by parts to get
$ dif/(dif t) integral_0^L u^2/2 dif x=-kappa integral_0^L u_x^2 dif x. $
The boundary term vanishes in either case. This identity proves uniqueness for smooth solutions. The difference of two solutions with identical data satisfies the same homogeneous equation with zero initial squared norm. That norm cannot decrease below zero, so the difference stays zero. The identity concerns squared temperature, which is a different quantity from thermal energy.

#practice[
+ How long does mode $n$ take to fall to half its original amplitude? How does doubling the rod length affect that time at fixed $n$ and $kappa$?
+ For the plotted profile find the ratio of third-mode to first-mode amplitude at $tau=0.2$ and $tau=1$.
+ A rod insulated at both ends starts at $7+4cos(2pi x/L)-cos(5pi x/L)$. Predict its eventual temperature and the slowest nonzero decay rate present.
+ Let the left end have zero temperature excess and the right end be insulated. Find the slowest decay rate and compare it with two fixed ends.
][
+ Set $exp(-n^2 kappa pi^2 t/L^2)=1/2$. Taking logarithms gives $t=(L^2 ln 2)/(n^2 kappa pi^2)$. Doubling length multiplies that time by four.
+ The ratio is $0.35e^(-8tau)$, about $0.0707$ and $0.000117$ respectively. Both amplitudes fall, but the higher mode nearly disappears relative to the first.
+ The mean is 7 since each cosine integrates to zero. All but the constant decay. Of the present nonconstant modes the second is slower, at rate $4kappa pi^2/L^2$.
+ A sine mode satisfies the left condition. Its derivative vanishes at $L$ first for wave number $pi/(2L)$. The rate is $kappa pi^2/(4L^2)$, one quarter of the lowest decay rate with two fixed ends.
]

= A basin that rocks from end to end

A long shallow basin of constant width has level bottom and mean water depth $H$. After a gentle disturbance, the surface rises near one end while falling at the other. How does the return time depend on length and depth? This is a model for a standing oscillation of a body of water, often called a *seiche*.

Use horizontal coordinate $x$, height departure $eta(x,t)$ above the rest surface and depth-averaged horizontal velocity $u(x,t)$. Assume wavelengths much greater than $H$, small surface slopes and $abs(eta)<<H$. Treat the fluid as incompressible. Ignore friction and rotation of the planet. A vertical pressure profile close to hydrostatic and nearly uniform horizontal velocity through the depth are additional shallow-water assumptions.

#plate[
  #image("../art/mathematical-physics-shallow.svg", width: 91%, alt: "The fluid surface undulates about a horizontal rest level at depth H above the bottom. The signed difference is eta. Two vertical sections a distance h apart carry distinct horizontal velocities.")
][A slice between x and x + h gains water when the entering volume flux exceeds the exiting flux. The surface height above the rest level is signed.]

== Two first-order balances

Per unit width, volume per unit horizontal length is $H+eta$ and volume flow rate across a section is $(H+eta)u$. The same interval argument as for energy gives
$ eta_t+((H+eta)u)_x=0. $
At a fixed submerged vertical coordinate $z$ measured from rest level, pressure relative to the atmosphere is approximately $rho g(eta-z)$. The horizontal gradient $rho g eta_x$ gives a force per unit volume $-rho g eta_x$. To see the minus sign, subtract the higher-$x$ face pressure from the lower-$x$ face pressure and divide by their separation.

#pagebreak()

Following a fluid element, its horizontal acceleration is $u_t+u u_x$ by the chain rule. The corresponding momentum equation is $u_t+u u_x=-g eta_x$. For small departures from rest, take both $u$ and $eta$ to be first order. At fixed length and time scales, $u u_x$ and $(eta u)_x$ are then second-order terms. Drop both products. We get
$ eta_t=-H u_x, quad u_t=-g eta_x. $

#worked[Predict the standing wave][
  Differentiate the first equation in time and use the second to get $eta_(t t)=g H eta_(x x)$. Thus $c=sqrt(g H)$. Solid ends at 0 and $L$ require $u=0$ there for all times. The second equation then gives $eta_x=0$ at the ends.

  The first nonconstant mode has surface $eta=A cos((pi x)/L) cos((pi c t)/L)$. It has opposite heights at the two ends and a central node. Its period is $2L/c$. In an ideal basin with $L=500$ m, $H=2.5$ m and $g=10$ m/s², the predicted period is 200 s.
]

The constant surface mode would change the mean level. In a closed basin integrate the first balance to see that this mean is conserved because the end flows vanish. A disturbance made only by redistributing the original water has no constant component. If a nonuniform bottom, an open channel or rotation matters, revisit the balance laws and boundary conditions before interpreting any observed period.

#practice[
+ Keep the basin length fixed and increase depth from 2.5 to 10 m. Predict the fundamental period in the same model.
+ Find $u(x,t)$ for the worked surface mode, given that $u(x,0)=0$. Where does speed reach its largest value?
+ At a quarter period, calculate $eta$ and describe how water is moving for positive $A$. Use your velocity formula to check the direction.
+ An ideal basin is closed at $x=0$ but held at rest height at $x=L$. Determine its lowest positive angular frequency and period.
][
+ Wave speed increases by $sqrt(10/2.5)=2$. The travel time halves, giving a 100 s period.
+ With $k=pi/L$ the velocity equation gives $u_t=g A k sin(k x)cos(k c t)$. Integrating yields $u=(g A/c)sin(k x)sin(k c t)$. The largest magnitude occurs at the midpoint when the time sine has magnitude one. The result also satisfies the first balance since $c^2=g H$.
+ At $t=L/(2c)$ the cosine factor is zero, so the whole surface is level. The velocity sine in time equals one, making flow positive in the interior. Water moves toward the right from the initially raised left half.
+ Conditions $eta_(x)(0,t)=0$ and $eta(L,t)=0$ give a cosine pattern with lowest wave number $pi/(2L)$. Thus $omega=pi c/(2L)$ and period $4L/c$. The mixed boundary doubles the period relative to two closed ends.
]

= Light paths and interference

A monochromatic scalar wave passes through two narrow openings illuminated in phase. At which points on a distant screen do the contributions reinforce? The key observation is that a change of path length changes the phase at arrival. Let the wave have wavelength $lambda$, wave number $k=(2pi)/lambda$ and angular frequency $omega$.

#plate[
  #image("../art/mathematical-physics-slits.svg", width: 94%, alt: "Two openings separated by d face a screen at distance L. Straight paths from both openings meet at P above the centerline. The path from the lower opening is longer.")
][The openings are separated by d. At P the lower path is longer, so the two waves generally arrive with different phases.]

At a point with path lengths $r_1,r_2$, approximate each contribution by a sinusoid of the same amplitude $A$, with phases $k r_j-omega t$. This ignores variation of spreading and aperture response across the small region of interest. Add the wave amplitudes before averaging their square. By the cosine sum identity,
$ u=2A cos(k(r_2-r_1)/2) cos(k(r_1+r_2)/2-omega t). $
Intensity in this model is proportional to the mean of $u^2$ over one period. The second cosine squared averages to one half. Let $I_0$ be the intensity of one opening alone. Then
$ I=4I_0 cos^2((pi (r_2-r_1))/lambda). $
Equal paths give $4I_0$. A half-wavelength difference gives zero. A dark point is possible because the disturbances add with opposite signs.

#pagebreak()

== Convert a phase condition to a position

Use vertical coordinate $y$ on a screen at distance $L$. The openings have coordinates $plus.minus d/2$. Their squared path lengths differ by
$ r_2^2-r_1^2=(y+d/2)^2-(y-d/2)^2=2y d. $
Dividing by $r_2+r_1$ gives the exact path difference. If $abs(y),d<<L$, each length is close to $L$, so the difference is approximately $y d/L$.

#worked[Spacing between bright points][
  Constructive interference requires $r_2-r_1=n lambda$ for integer $n$. Thus $y_n approx (n lambda L)/d$. For $lambda=600$ nm, $d=0.30$ mm and $L=2$ m, the near-axis spacing is
  $ (6 times 10^(-7) times 2)/(3 times 10^(-4))=0.004 "m". $
  The first dark point lies about 2 mm from the center. The geometry check is favorable here since millimeters are small compared with 2 m.
]

== When phases drift

If an extra phase difference $phi$ enters, replace $k(r_2-r_1)$ by $k(r_2-r_1)+phi$. A fixed offset moves the pattern. A uniformly random offset changing many times during an exposure averages the interference term away. Using $2cos^2(z/2)=1+cos z$, the resulting mean intensity is $2I_0$ throughout the region in this model. Stable relative phase, or coherence, matters as much as matching wavelengths.

#practice[
+ What fraction of the central intensity occurs at path difference $lambda/3$? What if the difference is $3lambda/2$?
+ Adjacent bright points near the axis are 3 mm apart. The screen distance is 1.5 m and slit separation is 0.25 mm. Infer the wavelength.
+ Give the effect of a fixed added phase of $pi$ on the center and on the positions of bright bands.
+ Suppose the two contributions have amplitudes $A$ and $A/2$. Find the ratio of greatest to least intensity for stable phases and explain why no point becomes fully dark.
][
+ The fraction is $cos^2(pi/3)=1/4$. At $3lambda/2$ it is $cos^2(3pi/2)=0$, since this is another odd half-wavelength.
+ Solve $Delta y=lambda L/d$ to obtain $lambda=(0.003 times 0.00025)/1.5=5 times 10^(-7)$ m, or 500 nm.
+ At equal paths the new phase difference is $pi$ and the center becomes dark. Bright points now need path differences $(n-1/2)lambda$. The entire pattern shifts by half a fringe spacing in the near-axis approximation.
+ In phase the amplitudes add to $3A/2$. In opposition the remaining magnitude is $A/2$. The intensity ratio is the square of three, namely nine. Even in exact opposition the weaker wave cancels only half the amplitude.
]

= When amplitudes are complex

Interference suggests a way to model a system with two distinguishable outcomes. Instead of assigning only two probabilities, give the system two complex amplitudes. Which extra information could a relative phase carry?

For an ideal two-state quantum system take the state to be a complex column $psi=(a,b)$ with $abs(a)^2+abs(b)^2=1$. Use the inner product $⟨u,v⟩=sum_j overline(u_j)v_j$, where an overline denotes complex conjugation. The *Born rule* assigns probability $abs(⟨u,psi⟩)^2$ to the outcome represented by a unit vector $u$ in an orthonormal measurement basis. These probabilities sum to one by orthonormal expansion. This rule is a physical postulate of the model.

#worked[An experiment sensitive to phase][
  Write $e_1=(1,0)$, $e_2=(0,1)$ and $u_+=(e_1+e_2)/sqrt(2)$, $u_-=(e_1-e_2)/sqrt(2)$. Either $u_+$ or $u_-$ gives equal chances in the $e_1,e_2$ basis. In the $u_+,u_-$ basis the first state gives outcome $+$ with certainty and the second gives outcome $-$ with certainty. Their relative signs matter.

  Multiplying the whole state by one phase $e^(i phi)$ leaves every probability unchanged. It multiplies every measured amplitude by the same number of magnitude one.
]

== A law for time evolution

In an isolated system take the Schrödinger equation $i ℏ dot(psi)=H psi$, with $ℏ>0$ the reduced Planck constant. The Hamiltonian matrix $H$ is Hermitian, meaning $⟨H u,v⟩=⟨u,H v⟩$. A normalized eigenvector $u$ with $H u=E u$ has real eigenvalue because $E=⟨u,H u⟩=⟨H u,u⟩=overline(E)$. The corresponding time evolution for fixed $H$ is $u e^(-i E t/ℏ)$. Differentiation verifies the equation.

Consider the coupling $H e_1=ℏ Omega e_2$ and $H e_2=ℏ Omega e_1$ with real $Omega>0$. The eigenvectors are $u_+,u_-$ with energies $plus.minus ℏ Omega$. Start in $e_1=(u_++u_-)/sqrt(2)$. Evolve each component by its phase, then expand in the original basis to get
$ psi(t)=cos(Omega t)e_1-i sin(Omega t)e_2. $

#plate[
  #image("../art/mathematical-physics-exchange.svg", width: 87%, alt: "State 1 has probability one at phase zero, zero at pi over two and one again at pi. State 2 has the complementary probability. The two agree at pi over four and three pi over four.")
][The probabilities are the squared magnitudes of the two coefficients. The horizontal coordinate is the angle $Omega t$ in radians.]

Even though neither energy component changes magnitude, the probability of the second outcome rises from zero to one and returns. The relative phase advances at rate $2Omega$, the energy difference divided by $ℏ$.

#practice[
+ Compute the probabilities of $+$ and $-$ for $(e_1+i e_2)/sqrt(2)$. Show the complex amplitude before taking its squared magnitude.
+ For the evolving state above, find the first positive time at which both original outcomes are equally likely and the first time outcome two is certain.
+ Prove directly from the differential equation that $⟨psi,psi⟩$ is constant for Hermitian $H$, even if $H$ depends on time.
+ Add the same real energy $D$ to every diagonal entry of the time-independent Hamiltonian. Prove that all outcome probabilities are unchanged.
][
+ Inner products with $u_+$ and $u_-$ give $(1+i)/2$ and $(1-i)/2$. Both have squared magnitude $(1^2+1^2)/4=1/2$. The imaginary phase contributes through the modulus.
+ Solve $cos^2(Omega t)=sin^2(Omega t)$ for the first positive argument $pi/4$, giving $t=pi/(4 Omega)$. The first maximum of the second probability is at $t=pi/(2 Omega)$.
+ The derivative is $⟨dot(psi),psi⟩+⟨psi,dot(psi)⟩$. Substituting $dot(psi)=-i H psi/ℏ$ gives opposite coefficients $i/ℏ$ and $-i/ℏ$ because the first slot conjugates. Hermiticity makes the two inner products equal, so the terms cancel.
+ If $psi$ solves the original equation, insert $e^(-i D t/ℏ)psi$ into the modified equation. The derivative of the exponential supplies exactly $D$ times the new state. The extra phase is common to every component, so probabilities stay fixed.
]

= A quantum particle between walls

Keep the interval $0<x<L$ from the string problem. Replace the displacement by a complex wave function $psi(x,t)$. In the one-dimensional quantum model its squared magnitude is a probability density. The probability of a position in $[a,b]$ is $integral_a^b abs(psi)^2 dif x$, and the integral over the whole interval must be one. A value of the density can exceed one when the interval is short.

An infinitely confining box is modeled by $psi(0,t)=psi(L,t)=0$. With no potential inside, the Schrödinger equation for mass $m$ is
$ i ℏ psi_t=-ℏ^2/(2m) psi_(x x). $
The same second spatial derivative drove heat flow and string vibration. Here a factor of $i$ changes the time evolution.

== Stationary states

From the fixed-end eigenvalue problem the normalized spatial patterns and energies are
$ phi_(n)(x)=sqrt(2/L)sin((n pi x)/L), quad E_n=(ℏ^2 pi^2 n^2)/(2m L^2). $
Multiplying $phi_n$ by $e^(-i E_n t/ℏ)$ solves the equation and leaves its probability density independent of time. The spectrum has a positive lowest energy because a nonzero constant cannot satisfy both boundary conditions.

#plate[
  #image("../art/mathematical-physics-box.svg", width: 84%, alt: "The first probability density has one peak at the center of the box. The second has peaks at one quarter and three quarters of the length and falls to zero at the center.")
][Probability densities for the first two stationary states. Each has area one. A position near the center is far more likely in the first.]

#pagebreak()

#worked[Two energies in a single state][
  Prepare $psi(x,0)=(phi_1+phi_2)/sqrt(2)$. Orthogonality gives norm one. Each mode acquires its own phase. Multiply the result by its conjugate to get
  $ abs(psi)^2=(phi_1^2+phi_2^2)/2+phi_1 phi_2 cos(((E_2-E_1)t)/ℏ). $
  The interference term integrates to zero over the box. On the left half, however, both sines are positive. Its integral there is positive at time zero and reverses sign by $t=(pi ℏ)/(E_2-E_1)$. Probability moves between halves without changing the total.
]

== A current for probability

The local balance law can be recovered by multiplying the equation by $overline(psi)$ and pairing it with its conjugate. For a complex number $z$, write $"Im"(z)$ for its imaginary part. From $psi_t=i ℏ psi_(x x)/(2m)$ we find
$ partial_t abs(psi)^2=-ℏ/m "Im"(overline(psi) psi_(x x)). $
The product derivative of $overline(psi)psi_x$ adds $abs(psi_x)^2$, which is real. Consequently
$ partial_t abs(psi)^2+partial_x J=0, quad J=ℏ/m "Im"(overline(psi)psi_x). $
For smooth solutions with fixed zero endpoints the boundary current vanishes, so the total probability is conserved. The same integration technique in different models tracked energy, water volume and now probability.

#practice[
+ Show that $phi_1$ is normalized and find the probability of observing the particle in the middle half of the box.
+ Compute $E_2/E_1$ and $E_3/E_1$. How would doubling the width affect all energies?
+ For the two-mode state find the probability of measuring each energy and the expected energy. What is the period of the interference term?
+ Show that a single stationary state has zero current everywhere. Then calculate $J$ for a traveling plane wave $A e^(i(k x-omega t))$ on a line, using it as a local wave model.
][
+ The integral of $sin^2(pi x/L)$ is $L/2$ over the box, canceled by $2/L$. For the middle half integrate $(1-cos(2pi x/L))/L$ from $L/4$ to $3L/4$. The result is $1/2+1/pi$, about 0.818.
+ The energy grows as $n^2$, so the ratios are four and nine. Since $E_n$ is proportional to $1/L^2$, doubling the width divides every energy by four.
+ Projection onto the two normalized modes gives amplitudes of magnitude $1/sqrt(2)$, hence probabilities $1/2$ each. The mean is $(E_1+E_2)/2=5E_1/2$. The density oscillation has period $2pi ℏ/(E_2-E_1)$.
+ In a stationary state the phase cancels from $overline(psi)psi_x$, leaving the real product $phi_n phi'_n$. For a plane wave $psi_x=i k psi$, so $J=ℏ k abs(A)^2/m$. A nonzero plane wave on the whole line has infinite squared norm and requires a wave packet for a normalized position distribution.
]

= Count the ways to share energy

An isolated model contains sixteen distinguishable sites. Each site holds either zero energy or one unit $epsilon>0$. Exactly four sites are excited. Divide the sites into two groups of eight, A and B. If all allowed arrangements are equally likely, how likely is an equal energy split?

A *microstate* specifies which sites are excited. A *macrostate* might report only the number $j$ in A. For each choice of $j$ sites in A, there are $binom(8,4-j)$ independent ways to select the occupied sites in B. The number of microstates realizing the macrostate, its *multiplicity*, is
$ W(j)=binom(8,j)binom(8,4-j). $

#plate[
  #image("../art/mathematical-physics-multiplicity.svg", width: 86%, alt: "For zero, one, two, three and four excited sites in A, the numbers of joint arrangements are 70, 448, 784, 448 and 70.")
][The numbers of arrangements total $binom(16,4)=1820$. An assignment of equal probabilities to the five bars would describe a different experiment.]

#worked[What is typical in a small system?][
  For $j=2$, $binom(8,2)^2=28^2=784$. The equal split is most likely with probability $784/1820 approx 0.431$. More than half the observations still give an unequal split. The probability of $1<=j<=3$ is $(448+784+448)/1820 approx 0.923$.
]

#pagebreak()

== Why the logarithm appears

For independent choices of microstates in two groups at specified energies, multiplicities multiply. We want an additive quantity. Define the entropy at specified energy $U$ for equally likely microstates by
$ S(U)=k ln W(U), $
where $k$ is Boltzmann's constant, written here as a positive conversion factor from a natural logarithm to entropy units. The most numerous energy split maximizes $S_(A)(U_A)+S_(B)(U-U_A)$ because the logarithm increases.

For a finite system $U_A$ may be discrete. Compare neighboring multiplicities by ratios. For macroscopic models in which a smooth approximation is justified, an interior maximum instead gives
$ S'_(A)(U_A)=S'_(B)(U_B), quad U_B=U-U_A. $
All other external parameters, such as volume, are kept fixed. The derivatives are *inverse temperatures*, $1/T=(partial S)/(partial U)$ at fixed volume and particle count. Increasing concave entropies therefore favor an energy transfer from higher to lower temperature until the two slopes agree.

== Fluctuations and scale

For $N$ independent sites excited with fixed probability $0<p<1$, take $X_i=1$ for an excited site and zero otherwise. The total has mean $N p$ and variance $N p(1-p)$ since independent centered cross terms have zero expectation. The standard deviation of the excited fraction is $sqrt(p(1-p)/N)$. The absolute fluctuations in count grow even as relative fluctuations shrink. This independent model differs from our opening example, where knowing the total ties the sites together.

#practice[
+ For six distinguishable sites and two excitations, divide the system into two groups of three. Count the three possible energy splits and find their probabilities.
+ For $N$ sites and $0<=n<N$ excitations show that $W(n+1)/W(n)=(N-n)/(n+1)$. Which energy maximizes multiplicity when $N=10$?
+ Two systems have smooth entropies $S_A=a ln(U_A/U_0)$ and $S_B=b ln(U_B/U_0)$ for positive constants $a,b,U_0$. Given total energy $U>0$, find the maximizing split and verify a maximum.
+ If A is hotter than B with both temperatures positive, determine the first-order entropy change when a small positive energy $q$ passes from A to B.
][
+ The counts are $binom(3,0)binom(3,2)=3$, $binom(3,1)^2=9$ and 3. Divide by $binom(6,2)=15$ to get probabilities $1/5,3/5,1/5$.
+ Divide $N!/((n+1)!(N-n-1)!)$ by $N!/(n!(N-n)!)$. All but the indicated factors cancel. For ten sites the ratio is greater than one through $n=4$ and below one from $n=5$ onward. Five excitations maximize the count.
+ The derivative condition is $a/U_A=b/(U-U_A)$. Thus $U_A=a U/(a+b)$ and $U_B=b U/(a+b)$. The second derivative $-a/U_A^2-b/U_B^2$ is negative throughout the allowed interval. The unique stationary point is the maximum.
+ Linearize each entropy. A contributes $-q/T_A$ and B contributes $q/T_B$. The sum $q(1/T_B-1/T_A)$ is positive because $T_A>T_B>0$.
]

= A small system in a large bath

A model has finitely many microscopic states indexed by $j$, with energies $E_j$. It can exchange energy with a much larger reservoir, or bath. Why should low-energy states be favored if every permitted microstate of the combined isolated system is equally likely?

Fix total energy $U$. Neglect the interaction energy. For a specified state $j$ the bath has remaining energy $U-E_j$. The number of combined arrangements with this system state is proportional to the bath multiplicity $W_(B)(U-E_j)$. Use the entropy relation from the preceding lesson. Choose the system energy origin near its typical values so exchanging $E_j$ has little effect on the bath temperature $T>0$. Taylor expansion gives
$ S_(B)(U-E_j) approx S_(B)(U)-E_j/T. $
Exponentiate after dividing by $k$. The common factor cancels when probabilities are normalized. With $beta=1/(k T)$ the canonical probabilities are
$ p_j=e^(-beta E_j)/Z, quad Z=sum_j e^(-beta E_j). $
The *partition function* $Z$ sums over states. If three states share the same energy, all three enter the sum.

== Extract moments by differentiating

Hold energy levels fixed as temperature changes. Differentiating $Z$ with respect to $beta$ brings down a factor $-E_j$ in each term. Thus for mean energy $overline(E)$,
$ overline(E)=-Z'/Z=-(dif ln Z)/(dif beta). $
A second derivative gives $Z''/Z-(Z'/Z)^2=sum_j p_j E_j^2-overline(E)^2$, the energy variance. Since $(dif beta)/(dif T)=-1/(k T^2)$, the heat capacity at fixed external parameters is
$ C=(dif overline(E))/(dif T)=("Var"(E))/(k T^2). $
This equilibrium relation ties sensitivity to a change in temperature to fluctuations at a fixed temperature.

#worked[Two energy levels][
  For one state of energy zero and one of energy $epsilon>0$, set $x=epsilon/(k T)$. Then $Z=1+e^(-x)$ and $p_1=1/(1+e^x)$ for the excited state. Its probability tends to zero at low temperature and to one half at high temperature. The energy variance is $epsilon^2 p_1(1-p_1)$, so $C/k=x^2 e^(-x)/(1+e^(-x))^2$.
]

#plate[
  #image("../art/mathematical-physics-capacity.svg", width: 84%, alt: "The graph of heat capacity divided by Boltzmann's constant rises from zero, peaks near 0.44 at x about 2.4, then falls toward zero as x increases.")
][High temperature is on the left because x varies inversely with temperature. At either extreme a temperature change has little effect on occupancy.]

== Entropy away from equal probabilities

For a discrete distribution take $S=-k sum_j p_j ln p_j$, omitting zero probabilities. Uniform weights $1/W$ reproduce $k ln W$. In the canonical distribution $-ln p_j=beta E_j+ln Z$, so
$ S=k ln Z+overline(E)/T. $
The combination $overline(E)-T S=-k T ln Z$ is the Helmholtz free energy. With this relation a single function of temperature and external parameters determines several observable averages.

#practice[
+ For the two-level system find the excited probability, mean energy and heat capacity in units of $k$ when $x=ln 3$.
+ Let the excited energy have three distinct states and the ground energy one. Calculate the total excited probability at $x=ln 3$ and in the high-temperature limit.
+ Show how adding a constant $D$ to every energy changes $Z$, probabilities, entropy and mean energy.
+ For two independent systems whose joint energy is $E_i+F_j$, prove that the partition function factors and the mean energies add.
][
+ $e^x=3$, so $p_1=1/4$. The mean is $epsilon/4$. The dimensionless capacity is $x^2 p_1(1-p_1)=(3(ln 3)^2)/16 approx 0.226$.
+ The combined excited weight is $3e^(-x)$ versus ground weight one. At $x=ln 3$ these are equal, so the excited probability is $1/2$. At high temperature all four states become equally likely, giving $3/4$.
+ Each weight gains the same factor $e^(-beta D)$, multiplying $Z$ by it. Normalizing cancels the factor, leaving probabilities and their entropy unchanged. Averaging $E_j+D$ raises the mean by $D$.
+ For a product set of states $sum_(i,j) e^(-beta(E_i+F_j))=(sum_i e^(-beta E_i))(sum_j e^(-beta F_j))$. Take the natural logarithm and differentiate with the minus sign from the mean formula. The product has become a sum of two mean energies.
]

= Heat, work and a closed cycle

An idealized gas expands slowly against a piston. During a small displacement $dif x$, pressure $P$ exerts force $P A$ on piston area $A$. The work done by the gas is $P A dif x=P dif V$. The equality of gas pressure and boundary pressure is the quasistatic approximation, appropriate when imbalance and friction can be neglected.

Use the sign convention $Q>0$ for heat received by the gas and $W>0$ for work done by the gas. The first law of thermodynamics gives the internal energy change $Delta U=Q-W$. The internal energy depends on state. The heat and work depend on the path between states.

#plate[
  #image("../art/mathematical-physics-work.svg", width: 80%, alt: "A clockwise pressure-volume cycle rises at 2 liters from 100 to 300 kilopascals, expands to 5 liters, drops back to 100 kilopascals and compresses to 2 liters. The area gives net work.")
][The top expansion does positive work. The bottom compression costs less because pressure is lower. The vertical steps at fixed volume do no piston work.]

#worked[The area in a pressure diagram][
  Traverse the rectangle A, B, C, D, A. Take pressures 300 and 100 kPa and volumes 2 and 5 liters. At the top $W=300000(0.003)=900$ J. At the bottom $W=100000(-0.003)=-300$ J. The net work of 600 J is the area enclosed. Because the final state equals the initial one, $Delta U=0$ and net heat input equals 600 J. Total positive heat input could be larger if heat is also rejected during part of the cycle.
]

A process is reversible in the ideal limit where the system and surroundings can retrace it with zero total entropy production. A quasistatic path with heat exchanged across a finite temperature difference can still produce entropy.

#pagebreak()

== A reversible path through ideal gas states

For $N$ ideal gas particles, $P V=N k T$ and $U$ depends only on $T$. At fixed $N$ and $T$ the expansion work is
$ W=integral_(V_1)^(V_2) (N k T)/V dif V=N k T ln(V_2/V_1). $
With $Delta U=0$, heat received equals work. If heat reaches the gas reversibly at that temperature, entropy increases by $Q/T=N k ln(V_2/V_1)$.

== An efficiency bound

Take a cyclic device receiving $Q_H>0$ from a hot bath at absolute temperature $T_H$ and rejecting magnitude $Q_C>0$ to a cooler bath at $T_C$. The first law gives $W=Q_H-Q_C$. The device returns to its original entropy. By the second law, the total entropy change of device and baths is nonnegative, so
$ -Q_H/T_H+Q_C/T_C>=0. $
The efficiency $eta=W/Q_H$ therefore obeys
$ eta<=1-T_C/T_H. $
Equality requires reversibility. For more than two baths add an entropy term for every heat exchange.

#practice[
+ Traverse the pictured rectangle backward with the given numbers. Find net work, net heat input and internal energy change.
+ An ideal gas expands reversibly at fixed temperature from $V$ to $3V$. Find entropy change. Compare with three successive expansions each by a volume factor $3^(1/3)$ at the same temperature.
+ A cyclic device receives 900 J from a 600 K bath and rejects 400 J to a 300 K bath. Check both the claimed work output and the entropy balance if 500 J of work is reported.
+ Reverse a reversible two-bath engine to remove heat $Q_C$ from a cold bath. Derive the ratio $Q_C/W_"in"$ of heat removed to required work in terms of the temperatures.
][
+ Reversing the path changes the sign of the work integral to $-600$ J. The device still ends where it began, so $Delta U=0$ and net heat input is $-600$ J. Net heat flows out.
+ The entropy increase is $N k ln 3$. Each smaller step adds $N k ln(3^(1/3))=(N k ln 3)/3$, hence all three add to the same change, as required for a state function.
+ Energy balances since $900-400=500$ J. Entropy changes by $-900/600+400/300=-1/6$ J/K, violating the second law. The greatest possible work with that heat input and these baths is $900(1-300/600)=450$ J.
+ Reversibility gives $Q_H/T_H=Q_C/T_C$ for exchange magnitudes. Required work is $Q_H-Q_C=Q_(C)(T_H/T_C-1)$. Rearranging yields $Q_C/W_"in"=T_C/(T_H-T_C)$. The ratio can exceed one because energy removed from the cold bath is also delivered to the hot bath.
]

= A geometry for space and time

Two flashes occur at different places. Which pairs of events could happen at a single clock's position in some inertial frame? In special relativity, changing frames mixes time with position. Physics singles out a quadratic expression that survives this mixing.

Work in one spatial dimension. An event has coordinates $(c t,x)$, both measured in units of length, with $c$ now denoting the invariant speed of light in vacuum. Take the spacetime interval
$ s^2=(c Delta t)^2-(Delta x)^2 $
as invariant under changes between inertial frames. This is the defining geometric postulate we will use. The minus sign allows nonzero separations with zero interval, precisely those along a light ray.

#plate[
  #image("../art/mathematical-physics-cone.svg", width: 87%, alt: "Two light rays leave O with slopes plus and minus one on a diagram of ct against x. The clock path is steeper than the rightward ray and reaches A at x equal to 1.8 and ct equal to 3.")
][A clock moving right from O at $0.6c$ reaches A inside the future light cone. The two edges are the paths of light from O.]

For $s^2>0$ the separation is *timelike*. A constant-velocity clock can connect the events. For $s^2<0$ it is *spacelike*, outside each other's light cones. For $s^2=0$ distinct events have *null* separation. In our sign convention a clock with speed below $c$ records proper time $Delta tau=sqrt(s^2)/c$ along a straight segment of its path.

#pagebreak()

== Construct a boost

Let $X=c t$, $beta=v/c$ and $abs(beta)<1$. A frame moving at velocity $v$ has its origin on $x=beta X$. Seek a linear transformation with $x'=a(x-beta X)$. A matching time coordinate $X'=a(X-beta x)$ preserves the slopes of both light lines. Check the interval by subtraction,
$ X'^2-x'^2=a^2(1-beta^2)(X^2-x^2). $
Take $a=gamma=1/sqrt(1-beta^2)$ to preserve the interval and the direction of future time. This gives the Lorentz transformation between aligned frames with coincident origins at time zero. Replacing $beta$ by $-beta$ gives its inverse, as substitution verifies.

#worked[A clock and a pair of flashes][
  Let $beta=0.6$, giving $gamma=1.25$. In the room A occurs at $X=3$, $x=1.8$. Transforming gives $x'=0$ and $X'=1.25(3-0.6(1.8))=2.4$. The clock records $2.4/c$ in the chosen units while the room time is $3/c$.

  For two simultaneous flashes in the room separated by $Delta x=4$ instead, $Delta X'=1.25(0-0.6(4))=-3$. Events simultaneous in one frame may occur at distinct times in another.
]

== Decide which coordinate can vanish

For a timelike separation choose $beta=(Delta x)/(Delta X)$. Its magnitude is below one and it sets $Delta x'=0$. For a spacelike separation the reciprocal choice $beta=(Delta X)/(Delta x)$ sets $Delta X'=0$. A null separation would require $abs(beta)=1$ to achieve either, outside the set of inertial clock frames.

#practice[
+ Classify the separations $(Delta X,Delta x)=(5,3),(3,5),(4,-4)$. For the timelike case find $c Delta tau$.
+ Find the boost making $(3,5)$ simultaneous. Calculate the spatial separation in that frame.
+ A clock travels at $0.8c$ for 15 s of room time. How much time does it record?
+ Divide $dif x'$ by $dif t'$ to derive the transformation law for velocity $u=(dif x)/(dif t)$. Verify that a rightward light ray still has speed $c$.
][
+ The squared intervals are $16,-16,0$, so the separations are respectively timelike, spacelike and null. The first has $c Delta tau=4$.
+ Choose $beta=3/5$. Then $gamma=5/4$ and $Delta x'=(5/4)(5-(3/5)3)=4$. This also follows from interval invariance with $Delta X'=0$.
+ The proper time is $15sqrt(1-0.8^2)=9$ s. In its own inertial frame this is the elapsed time at the clock's fixed position.
+ Differentiate the boost with fixed $v$. The common factor $gamma$ cancels, leaving $u'=(u-v)/(1-u v/c^2)$. For $u=c$ the numerator is $c(1-v/c)$ and the denominator is $1-v/c$, giving $c$.
]

= Energy and momentum as one vector

A room observer and a moving observer assign different energies to the same body. Which combination of energy and momentum can they agree on? Use the geometry of the preceding lesson to construct a quantity with a fixed interval.

For a particle of rest mass $m>0$ and velocity $u$, divide the displacement $(c dif t,dif x)$ along its trajectory by its proper time $dif tau=dif t sqrt(1-u^2/c^2)$. Multiply by $m$ and define the energy–momentum vector
$ (E/c,p)=m gamma_(u)(c,u), quad gamma_u=1/sqrt(1-u^2/c^2). $
These are the time and space components of four-momentum in one-dimensional motion. Since proper time is invariant, the vector transforms by the same boost as a displacement.

#plate[
  #image("../art/mathematical-physics-mass.svg", width: 92%, alt: "Energy is vertical and momentum times c is horizontal. The massive-particle curve has a positive minimum at rest and approaches the two straight massless branches at large momentum magnitude.")
][At fixed positive mass the allowed positive energies form a hyperbola in the plane of E and pc. The red lines describe zero invariant mass.]

Subtracting the squares gives
$ E^2-p^2 c^2=m^2 c^4. $
At rest the energy is $m c^2$. For $abs(u)<<c$, the first two terms in $1/sqrt(1-u^2/c^2)$ are $1+u^2/(2c^2)$. Subtracting the rest energy leaves approximately $m u^2/2$. This check recovers the low-speed kinetic energy.

#pagebreak()

== Light and a frequency shift

For a massless light quantum, take $E=abs(p)c$ from the zero-mass relation. The massive-particle construction with a proper-time clock is unavailable on a null path. Use the postulate $E=ℏ omega$ to relate energy to light frequency. Apply the boost to the vector,
$ E'=gamma(E-v p), quad p'=gamma(p-v E/c^2). $

#worked[Chasing a light crest][
  For a rightward light ray $p=E/c$. An observer moving right at $beta=v/c$ measures
  $ omega'/omega=gamma(1-beta)=sqrt((1-beta)/(1+beta)). $
  At $beta=0.6$ the ratio is $sqrt(0.4/1.6)=1/2$. The frequency halves even though the speed of the ray is unchanged. The wavelength measured in the moving frame doubles.
]

== Treat several bodies as a system

For an isolated interaction, take total energy and total momentum as conserved. Because the transformation is linear, summing the individual vectors gives another vector transforming by the same rule. Define the system's invariant mass $M$ by
$ M^2 c^4=E_"total"^2-c^2 p_"total"^2. $
This mass can include internal motion. Two identical bodies moving oppositely at equal speeds have zero total momentum and combined mass $2gamma_u m$. If they stick and retain their energy internally, their final rest mass includes the energy of that prior motion.

#practice[
+ A particle travels at $0.6c$. Express energy, momentum and kinetic energy in terms of $m$ and $c$. Check the invariant.
+ A massive particle has energy $5m c^2/3$ and moves right. Find $p$ and $u$.
+ Two light pulses carry equal energies $E$ and move in opposite directions. Find the invariant mass of the pair. Repeat for the same direction.
+ An observer moving toward an approaching light source measures twice its emitted frequency. Assuming only collinear relative motion, find the magnitude of the relative speed.
][
+ $gamma_u=1.25$. Hence $E=1.25m c^2$, $p=0.75m c$ and kinetic energy $0.25m c^2$. The squared coefficient difference is $1.25^2-0.75^2=1$, giving the correct mass.
+ The squared relation gives $p c=m c^2 sqrt(25/9-1)=4m c^2/3$ for positive momentum. Divide the definitions to get $u=p c^2/E=4c/5$.
+ Opposite momenta cancel, leaving $M=2E/c^2$. Parallel pulses have total momentum $2E/c$ and total energy $2E$, so the invariant mass is zero. The angular arrangement changes the vector sum.
+ In the source frame take the light to move right. The observer then has negative $beta$. Squaring the frequency ratio gives $4=(1-beta)/(1+beta)$. Thus $5beta=-3$, so the speed magnitude is $0.6c$.
]

= An orbit written in the angle

For an ideal Newtonian orbit around a fixed central mass the force is radial. That symmetry makes angular momentum constant. Can we use the angle itself as a clock to discover the path, then recover the time of a revolution from an area?

Take a particle moving in a plane under inward acceleration $mu/r^2$ with $mu>0$. Set the polar unit vectors $e_r=(cos theta,sin theta)$ and $e_theta=(-sin theta,cos theta)$. Differentiation rotates the pair,
$ dot(e)_r=dot(theta)e_theta, quad dot(e)_theta=-dot(theta)e_r. $
Differentiate position $r e_r$ twice and match acceleration components to obtain
$ dot.double(r)-r dot(theta)^2=-mu/r^2, $
$ r dot.double(theta)+2 dot(r)dot(theta)=0. $
Multiply the second equation by $r$. The left side is the derivative of $r^2 dot(theta)$. Write this constant as $ell$, choosing the orientation so $ell>0$. We exclude purely radial motion.

== A reciprocal radius

Let $w(theta)=1/r$ and use a prime for differentiation in angle. Then $dot(theta)=ell w^2$. Apply the chain rule to $r=1/w$,
$ dot(r)=-ell w', quad dot.double(r)=-ell^2 w^2 w''. $
Also $r dot(theta)^2=ell^2 w^3$. Divide the radial equation by $-ell^2 w^2$ and get the surprising linear equation
$ w''+w=mu/ell^2. $
Its solutions are a constant plus a sine and cosine. Choose the angular origin at closest approach, where $w$ is largest, to write
$ r=p/(1+e cos theta), quad p=ell^2/mu, quad e>=0. $

#plate[
  #image("../art/mathematical-physics-ellipse.svg", width: 90%, alt: "An ellipse surrounds a focus to the right of its center. A radial segment joins the focus to a point on the upper arc. The right tip is nearest the focus and the left tip is farthest.")
][For $0<e<1$ the center of attraction lies at one focus of an ellipse. The near and far points lie on opposite rays through that focus.]

#worked[Prove the ellipse and recover the period][
  Write $x=r cos theta$, $y=r sin theta$. Then $r=p-e x$. Squaring gives $(1-e^2)x^2+2p e x+y^2=p^2$. For $e<1$, complete the square to get
  $ ((x+a e)^2)/a^2+y^2/b^2=1, $
  where $a=p/(1-e^2)$ and $b=a sqrt(1-e^2)$. The center is $(-a e,0)$, one focal distance $sqrt(a^2-b^2)=a e$ from the origin.

  The signed area swept per unit time is $r^2 dot(theta)/2=ell/2$. The ellipse area is $pi a b$, by scaling a unit circle. Thus the period is $T=2pi a b/ell$. Substitute $ell^2=mu a(1-e^2)$ to obtain $T^2=4pi^2 a^3/mu$.
]

For $e=0$ the formula reduces to a circle. At $e=1$ the denominator reaches zero at $theta=pi$, giving an unbounded parabolic path. For $e>1$ only angles with positive denominator describe the physical branch of the hyperbola. The origin of time and initial direction still matter when predicting where the body will be on its path.

#practice[
+ For $p=3$ and $e=1/2$, find the nearest and farthest radii, the semimajor axis and the semiminor axis.
+ Compare the tangential speeds at the two extremes of that orbit. Explain why the angular speed ratio differs.
+ Two ellipses have the same semimajor axis and different eccentricities. Compare their periods and angular momenta per unit mass at fixed $mu$.
+ Show that the total energy per unit mass $E=(dot(r)^2+r^2 dot(theta)^2)/2-mu/r$ is $mu(e^2-1)/(2p)$. Evaluate it at closest approach.
][
+ Put $cos theta=1$ and $-1$ to obtain $3/(1+1/2)=2$ and $3/(1-1/2)=6$. Thus $a=(2+6)/2=4$ and $b=4sqrt(3/4)=2sqrt(3)$.
+ The near-end tangential speed $ell/r$ is three times the far-end value. Angular speed $ell/r^2$ increases by a factor of nine. Each radian sweeps a shorter arc at smaller radius.
+ The periods coincide by the derived law. The angular momentum $ell=sqrt(mu a(1-e^2))$ is smaller for the more eccentric ellipse. Its area is also smaller, keeping the period the same.
+ At closest approach $dot(r)=0$, $r=p/(1+e)$ and $ell^2=mu p$. Substitution gives $mu(1+e)^2/(2p)-mu(1+e)/p=mu(e^2-1)/(2p)$. The radial equation or the work–energy theorem keeps this energy constant elsewhere.
]

= Clocks in a gravitational field

In flat spacetime an inertial clock measures $c^2 dif tau^2=c^2 dif t^2-dif x^2$. General relativity describes gravity through a spacetime metric, a rule assigning intervals to small displacements. Its coefficients can vary with position. We will take a metric as given and calculate what clocks and light signals would do in it.

For radial motion in a static spherically symmetric exterior, use
$ c^2 dif tau^2=A(r)c^2 dif t^2-B(r)dif r^2, $
where $A,B>0$ in the region considered. The coordinates of angle stay fixed for radial motion. The label $r$ is chosen so a sphere has area $4pi r^2$. In general $dif r$ differs from the local radial distance $sqrt(B)dif r$ between neighboring stationary observers.

#plate[
  #image("../art/mathematical-physics-clocks.svg", width: 87%, alt: "Time runs upward and radius increases to the right. Two outgoing light paths connect vertical emitter and receiver worldlines. Their vertical time separation is the same at both clocks.")
][Two outgoing light crests follow paths related by a time translation. The coordinate time between them is unchanged. The two stationary clocks can assign different proper durations.]

== A frequency comparison

For a supported clock at constant $r$, proper time satisfies $dif tau=sqrt(A(r))dif t$. A radial light ray has zero interval, giving $(dif r)/(dif t)=plus.minus c sqrt(A/B)$. Since this equation is independent of $t$, shifting one solution by a coordinate time $Delta t$ produces another. Successive crests therefore have the same coordinate separation at emission and reception along the same route.

#pagebreak()

#worked[Gravitational redshift][
  Let the subscripts E and R denote a fixed emitter and receiver. The received period divided by the emitted period is $sqrt(A_R/A_E)$. Frequency is reciprocal period, so
  $ omega_R/omega_E=sqrt(A_E/A_R). $
  In the Schwarzschild exterior model of a spherical nonrotating mass set $A=1-2mu/(c^2 r)$ and $B=1/A$, where $mu$ is the gravitational parameter. Use only the exterior where $A>0$. If the receiver is farther out, then $A_R>A_E$ and it observes a lower frequency.
]

The coordinate light speed depends on the chart. At one location divide local radial distance $sqrt(B) abs(dif r)$ by local stationary clock time $sqrt(A) dif t$. For light their ratio is $c$. Comparing widely separated clocks and measuring light locally pose different questions.

== Free fall and a geodesic

A supported clock stays at constant radius because a force holds it there. A freely falling clock follows a timelike *geodesic*, a path stationary for elapsed proper time. Using proper time as the parameter the geodesic equations can be written as the Euler–Lagrange equations of
$ L=1/2 (A c^2 dot(t)^2-B dot(r)^2), $
where dots now mean derivatives with respect to $tau$. For a coordinate $q$, these equations set $dif/(dif tau)((partial L)/(partial dot(q)))=(partial L)/(partial q)$. The quadratic form gives the same stationary paths as the proper-time integrand when the speed in spacetime is constant. Indeed along such a path the square root's derivative multiplies both variations by one constant.

Here $t$ is absent from $L$ except through its derivative, giving a constant $A c^2 dot(t)$. For the radial equation let primes denote derivatives in $r$. Differentiating $-B dot(r)$ and equating to $(partial L)/(partial r)$ yields
$ B dot.double(r)=-1/2 A' c^2 dot(t)^2-1/2 B' dot(r)^2. $
For release from rest $dot(r)=0$ and $dot(t)=1/sqrt(A)$ initially. In the stated exterior metric the initial radial acceleration in proper time becomes
$ dot.double(r)=-(A' c^2)/(2A B)=-mu/r^2. $
This result concerns the coordinate radius differentiated in the clock's own time. A freely falling accelerometer with no other force reads zero proper acceleration. The radial coordinate can accelerate even during force-free motion.

== Which time is used for acceleration?

For a clock initially at rest, the chain rule gives
$ (dif^2 r)/(dif tau^2)= (dif^2 r)/(dif t^2) dot(t)^2+(dif r)/(dif t) dot.double(t). $
Only the first term survives at release. Since $dot(t)^2=1/A$, the initial acceleration computed with coordinate time is $-A mu/r^2$. This differs from the proper-time calculation by a factor that tends to one far from the center. The two predictions describe the same path. They attach different time labels to its events.

The metric in this example was an input. The task of finding the metric from the distribution of matter and energy is a separate part of general relativity. Once a solution is available, its symmetries can simplify the geodesic equations just as angular symmetry simplified the Newtonian orbit.

#practice[
+ Two supported clocks have $A_E=0.81$ and $A_R=0.96$. Find the reception-to-emission frequency ratio and the proper periods if $Delta t=2$ coordinate time units.
+ For the exterior metric compare the outgoing coordinate speed of radial light with its locally measured speed at a point where $A=0.8$.
+ Write $A=1+2Phi/c^2$ for a weak field with $abs(Phi)/c^2<<1$. Expand the frequency ratio to first order in the potential difference.
+ Use the conserved quantity $epsilon=A dot(t)$ and the metric to derive a first-order equation for $dot(r)^2$ when $A B=1$. A clock starts at rest at radius $r_0$. Find its inward speed in the coordinate $r$ per unit proper time at a smaller radius.
][
+ The ratio is $sqrt(0.81/0.96) approx 0.919$. The emitting clock measures $2sqrt(0.81)=1.8$ and the receiving clock $2sqrt(0.96) approx 1.960$. The longer received period corresponds to lower frequency.
+ With $B=1/A$, the coordinate speed is $c A=0.8c$. Converting to local distance and time multiplies by $sqrt(B/A)=1/A$, restoring $c$.
+ For small $x$, $sqrt(1+2x) approx 1+x$. The ratio becomes $(1+Phi_E/c^2)/(1+Phi_R/c^2) approx 1+(Phi_E-Phi_R)/c^2$. Products of small potential terms were dropped.
+ Divide the metric by $dif tau^2$ to obtain $c^2=A c^2 dot(t)^2-B dot(r)^2$. Multiply by $A$ and substitute $epsilon$ to get $dot(r)^2=c^2(epsilon^2-A)$. Initially $epsilon^2=A(r_0)$. The exterior expression gives inward speed $sqrt(2mu(1/r-1/r_0))$ for $r<r_0$. The signed derivative takes the negative root.
]

= Identify the law from its traces

A laboratory simulation uses the interval $0<x<pi$ in scaled units. Three experiments start with the same spatial pattern up to normalization. One represents a string released from rest, one a rod with its ends held at zero temperature excess, and one a quantum particle in a box. You receive three records with their labels removed. Can you recover the models and their parameters? Which conclusions depend on the sampling times?

Use orthonormal patterns $phi_n=sqrt(2/pi)sin(n x)$. The first two experiments start from $f=phi_1+phi_2/4$ and record signed projections $b_1,b_2$. A projection of a real field $u$ is $b_n=integral_0^pi u phi_n dif x$. The quantum experiment starts in $f/norm(f)$ and counts positions in the left half of the box. All three use zero endpoint values.

#plate[
  #image("../art/mathematical-physics-records.svg", width: 93%, alt: "Each pair of bars shows first and second mode amplitudes. From an initial 1 and 0.25, record A falls to 0.6 and 0.0324. Record B has zero first amplitude and second amplitude minus 0.25.")
][Left bars show $b_1$ and right bars $b_2$. Initially $(1,0.25)$, they become $(0.6,0.0324)$ in A and $(0,-0.25)$ in B at time one.]

== Derive the fingerprints

For heat let the unknown diffusivity be $kappa>0$. For the string take wave speed $c>0$. With only two modes present the predictions are
$ b_(n)(t)=b_(n)(0)e^(-kappa n^2 t) quad "for heat", $
$ b_(n)(t)=b_(n)(0)cos(n c t) quad "for the string". $
Absolute mode amplitudes depend on how the experiment was prepared. Divide each by its own initial value to obtain ratios $r_n$. At any given time the two models require
$ r_2=r_1^4 quad "or" quad r_2=2r_1^2-1, $
respectively. The second identity follows from the cosine double-angle formula. These tests use neither unknown parameter.

#worked[Two signed measurements][
  For A we have $r_1=0.6$ and $r_2=0.0324/0.25=0.1296$. The fourth power of 0.6 is 0.1296. A string from rest would have $r_2=2(0.6)^2-1=-0.28$. Thus A is the heat model, with $kappa=-ln(0.6) approx 0.511$.

  For B, $r_1=0$ and $r_2=-1$. The wave test succeeds and no finite positive diffusivity can make a nonzero heat coefficient change sign. To infer the wave speed solve $cos c=0$. Every positive odd multiple of $pi/2$ fits both observations. An independent bound $0<c<pi$ would select $c=pi/2$.
]

== A record of probabilities

Record C is a fraction of detections. Its ideal left-half probability starts at $1/2+32/(51pi)$ and falls to $1/2$ at time one. Here the measured quantity is a quadratic function of amplitudes. Write the energy frequencies as $E_n/ℏ=alpha n^2$ with $alpha>0$. The normalized state is
$ psi=(4phi_1 e^(-i alpha t)+phi_2 e^(-4i alpha t))/sqrt(17). $
Squaring its magnitude gives
$ abs(psi)^2=(16phi_1^2+phi_2^2+8phi_1 phi_2 cos(3alpha t))/17. $
Each squared mode has integral one half on the left half, by symmetry. The cross term survives because the integration interval stops at the midpoint. Using $sin(2x)=2sin x cos x$ gives
$ integral_0^(pi/2) phi_1 phi_2 dif x=4/pi integral_0^(pi/2) sin^2 x cos x dif x=4/(3pi). $
Consequently $P_("left")(t)=1/2+32/(51pi)cos(3alpha t)$. This predicts the stated starting probability. If $0<3alpha<pi$, the second observation selects $alpha=pi/6$. Adding the two stationary probabilities with weights $16/17$ and $1/17$ would erase the interference and predict one half throughout.

#pagebreak()

== Plan one more observation

An exact fit at one time can leave a sampling ambiguity. For B every allowed odd multiple of $pi/2$ gives the same two sequences at all integer times. Even measuring forever on that schedule would fail to distinguish those speeds. A fractional time or a direct velocity reading adds information about the motion between frames.

A practical test also needs a tolerance. In A suppose the first ratio lies between 0.59 and 0.61. The heat model then predicts $r_2$ between $0.59^4$ and $0.61^4$, both positive. The wave model predicts a negative second ratio throughout that range. This sign test distinguishes the two when errors in the second observation are small enough to preserve its sign.

#worked[Change the measurement basis][
  Suppose a recorder reports only the value of a field at the midpoint. There $phi_2=0$. Any amount of the second mode would leave that trace unchanged. Place two probes instead at $pi/4$ and $3pi/4$. At those points the first mode has equal values and the second has opposite values.

  Adding the readings cancels the second mode and subtracting them cancels the first. The sum is $2b_1/sqrt(pi)$ and the first reading minus the second is $2sqrt(2/pi)b_2$. These two measurements therefore recover the signed coefficients of a field made of those two modes. A third mode would require a new check. Spatial resolution, like the observation schedule, determines which questions the data can answer.
]

#practice[
+ Predict both signed coefficients in A at time two. If the observed second coefficient were rounded to the nearest 0.01, what information would be lost?
+ For B compare $c=pi/2$ with $c=3pi/2$. Predict $b_1,b_2$ at time one half. Which measured component would be useful? Give a reason the integer-time observations coincide.
+ For C assume the stated bound on $alpha$. Predict the left-half fraction at time two. Compare the total box probability at times zero and two.
+ A student proposes measuring just the sum of squared projections $b_1^2+b_2^2$ to test wave energy conservation. Explain the problem and write the correct conserved expression for this string when mass per length is one.
+ A fourth record of signed ratios gives $r_1=0.8$ and $r_2=0.35$, each accurate to within 0.01. Test both laws including tolerance. Name one assumption you would check if both tests fail.
][
+ The heat ratios square when time doubles. Thus $b_1(2)=0.6^2=0.36$ and $b_2(2)=0.25(0.1296)^2=0.00419904$. The latter rounds to 0.00. The sign and the small residual amplitude are lost. A reported zero at that precision is compatible with heat.
+ At $t=1/2$, $b_1$ is $cos(pi/4)=sqrt(2)/2$ or $cos(3pi/4)=-sqrt(2)/2$. Both second coefficients are zero. Measure the signed first coefficient. At integer $j$ the angles $3pi j/2$ and $-pi j/2$ differ by $2pi j$, and cosine is even. The doubled angles likewise agree in cosine.
+ Here $3alpha=pi/2$. At time two the cosine is $-1$, so the probability is $1/2-32/(51pi) approx 0.300$. The whole-box integral is one at both times. The cross term integrates to zero on the full interval and each stationary density integrates to one.
+ The proposed sum is the squared norm of displacement. Energy also contains kinetic energy and weights spatial gradients more for high modes. Integrating the density of Lesson 2, orthogonality gives $E=1/2 sum_(n=1)^2 (dot(b)_n^2+c^2 n^2 b_n^2)$. Each term is constant because $dot.double(b)_n=-c^2 n^2 b_n$. At a zero of $b_n$, that mode's energy is entirely kinetic.
+ The observed second ratio lies in $[0.34,0.36]$. Heat requires at least $0.79^4 approx 0.390$ and the wave law gives at most $2(0.81)^2-1=0.3122$. Neither interval overlaps the record. Check the assumption of zero initial velocity, for instance. A string with a nonzero sine-in-time component need not obey the double-angle ratio test.
]
