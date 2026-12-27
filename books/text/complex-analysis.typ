#import "../press.typ": *
#show: course.with("complex-analysis", 18, 23, [Why can a function's values on one circle determine its values and derivatives throughout the interior?])
#start[You can use complex arithmetic, trigonometry, partial derivatives, line and double integrals, compactness, and uniform convergence of power series.][You will prove the circle formula, locate zeros, compute residues, solve a boundary problem, and extract an integer count from complex poles.]

= Geometry of complex multiplication

Which is larger, $abs(3+4i)$ or $abs((3+4i)i)$? Work out both. Then sketch the two points in the plane. The first has coordinates $(3,4)$ and the second $(-4,3)$. Both lengths equal five, yet the direction changes by a quarter turn. The factor $i$ is a rotation.

== Measure displacement

Identify $z=x+i y$ with $(x,y)$. Its conjugate $overline(z)=x-i y$ reflects across the real axis. Its modulus $abs(z)=sqrt(x^2+y^2)$ satisfies $abs(z)^2=z overline(z)$. Since conjugation respects multiplication,
$ abs(z w)=abs(z)abs(w). $
For $w!=0$ this gives $abs(z/w)=abs(z)/abs(w)$, and $1/w=overline(w)/abs(w)^2$.

The distance between two points is $abs(z-w)$. The triangle inequality $abs(z+w)<=abs(z)+abs(w)$ comes from following two displacements in succession. Applying it to $z=(z-w)+w$ and then reversing roles gives
$ abs(abs(z)-abs(w))<=abs(z-w). $
Both inequalities will control error terms even when their directions are unknown.

#idea[Polar form][
  For $z!=0$ write $z=r e^(i theta)$, where $r=abs(z)>0$ and $e^(i theta)=cos theta+i sin theta$. An argument $theta$ is defined up to integer multiples of $2 pi$. For $w!=0$ with argument $phi$, the addition formulas give $w z=abs(w)r e^(i(theta+phi))$. Thus multiplying by $w$ scales lengths by $abs(w)$ and rotates directions through $phi$.
]

== Roots are equally spaced

#worked[Solve $z^5=-32$][
  In polar form the required modulus satisfies $r^5=32$, so $r=2$. The argument satisfies $5 theta=pi+2 pi k$ for some integer $k$. Thus the distinct roots are
  $ z_k=2 e^(i(2k+1)pi/5), quad k=0,1,2,3,4. $
  Increasing $k$ by five repeats the same point. The choice $k=2$ gives the real root $-2$. The other four occur in conjugate pairs.
]

#plate[
  #image("../art/complex-analysis-roots.svg", width: 95%, alt: "Five points on the circle of radius 2 have arguments 1, 3, 5, 7 and 9 times pi over five. The leftmost point is minus 2.")
][Each fifth power has argument $pi$ modulo $2 pi$. The five roots lie at the vertices of a regular pentagon.]

For any nonzero $w=r e^(i phi)$ and positive integer $n$, the same calculation gives $n$ distinct $n$th roots, of radius $r^(1/n)$ and arguments $(phi+2 pi k)/n$. Choosing another starting argument merely relabels them.

== Neighborhoods in the plane

The open disk $D(a,R)$ consists of points satisfying $abs(z-a)<R$. A set is open if every one of its points has a small disk around it contained in the set. A domain is a nonempty connected open set. Connected means that the set cannot be partitioned into two nonempty disjoint relatively open pieces. On a domain any two points can be joined by a polygonal path inside it.

#worked[Why polygonal paths suffice][
  Fix a starting point $a$ in the domain. The points reachable by a finite succession of straight segments form a nonempty set. A disk around any reachable point stays reachable by adding one segment. A disk within the domain around an unreachable point cannot contain any reachable one, by the same argument in reverse. Thus reachability and its complement are both relatively open. Connectedness makes the complement empty.
]

A complex limit $f(z)->L$ as $z->a$ means that every tolerance $epsilon>0$ admits a $delta>0$ with $abs(f(z)-L)<epsilon$ for all allowed $z$ with $0<abs(z-a)<delta$. This quantifier includes every approach direction and every curved path.

#worked[All straight-line tests can miss a path][
  For $z=x+i y!=0$ consider
  $ F(z)=frac(x^2 y,x^4+y^2). $
  Along $y=m x$ with $m!=0$ the expression reduces to $m x/(x^2+m^2)$, tending to zero as $x->0$. On both axes it is identically zero away from the origin. Yet on $y=x^2$ it equals $1/2$. Hence there is no limit at zero. Finding two incompatible paths disproves a limit. Establishing a limit requires control over all sufficiently nearby points.
]

#practice[
+ Compute $(2-i)/(1+2i)$ and interpret its modulus and argument.
+ Locate the four solutions of $z^4=16i$ in polar form. Give their angular spacing.
+ Describe the locus $abs(z-1)=abs(z+i)$ by an equation in $x,y$. Interpret it geometrically.
+ Show $abs(z^2-4)<=5abs(z-2)$ when $abs(z-2)<1$. Use this to give a $delta$ for the limit at two.
+ Prove that the roots of $z^n=1$ sum to zero for $n>=2$. Then explain why the same holds for the $n$th roots of any nonzero complex number.
][
+ Multiplying by $1-2i$ gives numerator $-5i$ and denominator five. The quotient is $-i$ of modulus one and argument $-pi/2$ modulo $2 pi$. It turns a vector clockwise by a quarter turn.
+ The radius is $16^(1/4)=2$ and the angles are $pi/8+k pi/2$ for $k=0,1,2,3$. The spacing is $pi/2$.
+ Squaring gives $(x-1)^2+y^2=x^2+(y+1)^2$, or $y=-x$. This is the perpendicular bisector of the segment from 1 to $-i$.
+ Factor the difference. Since $abs(z+2)<=abs(z-2)+4<5$, we have $abs(z^2-4)=abs(z-2)abs(z+2)<=5abs(z-2)$. Taking $delta=min(1,epsilon/5)$ proves $z^2->4$.
+ Set $omega=e^(2 pi i/n)$. The roots are $1,omega,dots.c,omega^(n-1)$. Their sum is $(1-omega^n)/(1-omega)=0$ since $omega!=1$. Multiplication by any one $n$th root of a nonzero number rotates and scales this list to its full set of roots, preserving a zero sum.
]

= Lines, circles, and fractional maps

How can an unbounded half-plane be fitted into a disk while sending a chosen interior point to the center? Compare distances from a point $z$ to $i$ and $-i$. Above the real axis the first distance is smaller. Putting them in a quotient turns this geometric fact into a map.

== A useful quotient

#worked[Map the upper half-plane onto the disk][
  Put $T(z)=(z-i)/(z+i)$. For $z=x+i y$,
  $ abs(z+i)^2-abs(z-i)^2=4y. $
  Hence $abs(T(z))<1$ exactly when $y>0$. The point $i$ goes to zero and the real axis maps into the unit circle.

  To check that every point $w$ in the disk occurs, solve $w=(z-i)/(z+i)$ for $z$. The answer is
  $ z=i frac(1+w,1-w). $
  The denominator is nonzero for $abs(w)<1$. The resulting $z$ satisfies $T(z)=w$, so the distance calculation puts it in the upper half-plane. Uniqueness follows from the same algebra.
]

#plate[
  #image("../art/complex-analysis-mobius.svg", width: 96%, alt: "The upper half-plane maps to the unit disk. The point i maps to the center, and zero on the real axis maps to minus one on the circle.")
][The shaded regions correspond under $T$. The boundary point one on the right is approached as a real input becomes unbounded.]

== One more point

A Möbius transformation has the form
$ T(z)=frac(a z+b,c z+d), quad a d-b c!=0. $
When $c!=0$ the denominator vanishes at $-d/c$, where the numerator stays nonzero. As $abs(z)->infinity$, the quotient tends to $a/c$. Adjoin a symbol $infinity$ to the complex plane and set $T(-d/c)=infinity$, $T(infinity)=a/c$. If $c=0$, the map is a nonconstant affine function and fixes infinity.

#idea[The extended plane][
  A sequence tends to infinity when its modulus tends to infinity. On the extended plane define the reciprocal map by exchanging zero and infinity. A generalized circle is either an ordinary circle or a line together with infinity.
]

Solving for $z$ gives $T^(-1)(w)=(d w-b)/(a-c w)$ with the same conventions. For $c!=0$, division also gives
$ T(z)=a/c+frac(b c-a d,c^2) frac(1,z+d/c). $
Thus a translation, a reciprocal, a nonzero multiplication and another translation suffice. This decomposition explains which shapes are preserved.

== Follow a circle through inversion

Every line or circle in the finite plane has an equation
$ A abs(z)^2+B z+overline(B) overline(z)+C=0, $
where $A,C$ are real. For $A!=0$, completing the square gives center $-overline(B)/A$ and squared radius $(abs(B)^2-A C)/A^2$. A genuine circle or line satisfies $abs(B)^2-A C>0$. For $A=0$ the equation is a line and includes infinity in the extended picture.

#worked[The reciprocal preserves generalized circles][
  Substitute $z=1/w$ and multiply by $abs(w)^2$. The equation becomes
  $ C abs(w)^2+overline(B)w+B overline(w)+A=0. $
  The positivity condition is unchanged. A circle through zero has $C=0$ and becomes a line. A line has $A=0$ and its image contains zero, coming from infinity. These observations account for the exceptional points discarded in clearing denominators.
]

Translations, rotations and nonzero real scalings preserve lines and circles. The decomposition therefore proves preservation for every Möbius transformation. For instance $abs(z-1)=1$ becomes $1-w-overline(w)=0$, the vertical line with real coordinate $1/2$ plus infinity.

#worked[Design a map from three correspondences][
  Send three distinct finite points $p,q,r$ to $0,1,infinity$ in that order. Choose a numerator vanishing at $p$ and a denominator vanishing at $r$. The value at $q$ then fixes the scale,
  $ T(z)=frac(z-p,z-r) frac(q-r,q-p). $
  To send the same points to a different ordered triple of distinct finite targets, construct the analogous map $U$ from the target triple to $0,1,infinity$, then take $U^(-1)∘T$. Substituting one fractional formula into another and clearing denominators shows that the composition is again a Möbius map.
]

#practice[
+ For the opening map $T$, find the images of $0,1,i,2i,infinity$.
+ Find a Möbius map taking $1,2,3$ to $0,1,infinity$ in that order.
+ Under $w=1/z$ find the image of the line $x=2$ in the extended plane. Give its center and radius.
+ Show that $T_a (z)=(z-a)/(1-overline(a)z)$ maps the open unit disk bijectively onto itself when $abs(a)<1$. Find its inverse.
+ A Möbius transformation fixes three distinct points of the extended plane. Prove it must be the identity.
][
+ Substitution gives $-1,-i,0,1/3,1$ respectively. For one, multiply numerator and denominator of $(1-i)/(1+i)$ by $1-i$ to obtain $(-2i)/2=-i$. The last value comes from the equal leading coefficients.
+ Put $T(z)=K(z-1)/(z-3)$ to force the zero and pole. At two the value is $-K$, so $K=-1$ and $T(z)=(z-1)/(3-z)$.
+ The equation is $z+overline(z)=4$. Substitution gives $w+overline(w)=4abs(w)^2$. Completing the square yields $abs(w-1/4)=1/4$. The origin is included as the image of infinity.
+ Expand $abs(1-overline(a)z)^2-abs(z-a)^2=(1-abs(a)^2)(1-abs(z)^2)$. This is positive inside the disk and the denominator cannot vanish there. Solving gives $z=(w+a)/(1+overline(a)w)=T_(-a)(w)$, also mapping the disk into itself. The formulas are mutual inverses.
+ If infinity is fixed then $c=0$ and the transformation is affine. Two finite fixed points force slope one and intercept zero by subtraction. Otherwise all three fixed points are finite, each satisfying $c z^2+(d-a)z-b=0$. A quadratic with three distinct roots is identically zero, forcing $c=b=0$ and $a=d$, hence the identity.
]

= One derivative in every direction

For $f(z)=overline(z)$ the graph is an undistorted reflection. Does it have a complex derivative? Along horizontal increments $h$ the quotient $overline(h)/h$ is one. Along vertical increments it is negative one. Each direction has a perfectly good slope, but no single complex number serves both.

== Complex differentiability

On an open set the complex derivative at $a$ is
$ f'(a)=lim_(h->0) frac(f(a+h)-f(a),h), quad h in CC. $
When this limit exists, we can write
$ f(a+h)=f(a)+f'(a)h+h epsilon(h) $
with $epsilon(h)->0$. In particular $f$ is continuous at $a$. A function is holomorphic on an open set if it has a complex derivative at every point there. An entire function is holomorphic on all of $CC$.

#worked[First-order geometry of a square][
  For $f(z)=z^2$, expanding gives $(a+h)^2-a^2=2a h+h^2$. Division by $h$ gives $f'(a)=2a$. When $a!=0$ the leading displacement multiplies lengths by $2abs(a)$ and rotates directions by an argument of $a$. The remaining error has magnitude $abs(h)^2$, small relative to the increment.
]

#plate[
  #image("../art/complex-analysis-derivative.svg", width: 96%, alt: "A square grid becomes a fan of curved cells. The horizontal and vertical lines through the highlighted point become perpendicular arcs at three quarters plus i.")
][The image of the grid under $z ↦ z^2$ is drawn at a smaller scale. The highlighted curves meet at a right angle at the image of $1+i/2$.]

More generally any derivative $f'(a)!=0$ multiplies tangent vectors by the same nonzero complex number. The chain rule along real curves follows by substituting their first-order expansions into that of $f$. Thus oriented angles between nonzero tangents are preserved. Such a map is conformal there. At zero the squaring map doubles the angle between rays, so the nonvanishing condition matters.

== The Cauchy–Riemann equations

Write $f(x+i y)=u(x,y)+i v(x,y)$ with real $u,v$. Taking horizontal increments gives $f'=u_x+i v_x$. Taking vertical increments gives $f'=(u_y+i v_y)/i=v_y-i u_y$. Consequently
$ u_x=v_y, quad u_y=-v_x. $
These equations are necessary. Testing axes alone gives no guarantee for arbitrary approaches.

#idea[A sufficient differentiability test][
  Suppose $u,v$ are real differentiable at the point, as holds when their first partial derivatives are continuous nearby. If the Cauchy–Riemann equations hold at the point, their joint first-order part for $h=s+i t$ is
  $ (u_x+i v_x)s+(u_y+i v_y)t=(u_x+i v_x)h. $
  The remaining error divided by $abs(h)$ tends to zero by real differentiability. Dividing the complex increment by $h$ therefore gives derivative $u_x+i v_x$.
]

#worked[A derivative at just one point][
  Let $f(z)=abs(z)^2=x^2+y^2$. Its imaginary part is zero. The equations become $2x=0$ and $2y=0$. They hold only at zero, where the real differentiability test gives derivative zero. Directly, $abs(h)^2/h=overline(h)->0$. No open disk consists of differentiability points.
]

The sum, product and quotient rules follow from the same algebra on difference quotients as in real calculus, with a nonzero denominator required for division. Composing first-order expansions gives $(g ∘ f)'(a)=g'(f(a)) f'(a)$, including the case $f'(a)=0$. In particular polynomials are entire and rational functions are holomorphic wherever their denominators are nonzero.

== A real matrix with special structure

#worked[Recover the rotation and area factor][
  Put $A=u_x$ and $B=v_x$ at a point of complex differentiability. The Cauchy–Riemann equations force the real derivative matrix to be
  $ mat(A,-B;B,A). $
  Its columns are perpendicular and have equal length $sqrt(A^2+B^2)=abs(f')$. Its determinant $A^2+B^2$ is the local area scale. For $f(z)=z^2$ at $a=1+i/2$ the derivative is $2+i$. The two coordinate directions go to $(2,1)$ and $(-1,2)$, giving a length factor $sqrt(5)$ and an area factor five. The corresponding reflection matrix for conjugation has determinant $-1$, impossible for such a complex derivative.
]

#practice[
+ Find the complex derivative of $(z^2+1)/(z-2)$ and state where it exists.
+ Verify the Cauchy–Riemann equations for $u=x^2-y^2$ and $v=2x y$. Compute $f'$.
+ Show that a real-valued holomorphic function on a domain is constant. Use polygonal paths.
+ Define $f(x+i y)=x y/sqrt(x^2+y^2)$ off zero and $f(0)=0$. Show it is continuous and satisfies the Cauchy–Riemann equations at zero, but lacks a complex derivative there.
+ For $T(z)=(a z+b)/(c z+d)$ with $a d-b c!=0$, compute $T'$ at finite points of its domain. Explain its local effect on angles.
][
+ The quotient rule gives $(2z(z-2)-(z^2+1))/(z-2)^2=(z^2-4z-1)/(z-2)^2$ for $z!=2$. At two the denominator vanishes and the numerator of the original function does not.
+ We have $u_x=2x=v_y$ and $u_y=-2y=-v_x$. All first partials are continuous. Thus $f'=u_x+i v_x=2x+2i y=2z$.
+ The imaginary part is identically zero, forcing $u_x=u_y=0$. The derivative of the real part along each line segment in the domain is zero by the first-order expansion. The real mean value theorem gives constancy on each such segment. Joining any two points by a polygonal path gives the same value.
+ Since $2abs(x y)<=x^2+y^2$, the magnitude is at most $abs(z)/2$ near zero. Along both axes the function vanishes, so all four partial derivatives at zero are zero. The complex quotient along the real axis is zero. For $h=t(1+i)$ with $t>0$ it equals $1/(sqrt(2)(1+i))$, so the limit fails.
+ Differentiating gives $T'(z)=(a(c z+d)-c(a z+b))/(c z+d)^2=(a d-b c)/(c z+d)^2$. It never vanishes where finite, so the map preserves oriented angles there.
]

= Exponentials and logarithm branches

A real exponential never takes the value $-1$. In the complex plane the simple equation $e^z=-1$ has infinitely many solutions. Trying to undo this repeating behavior forces a choice of angle, and a choice that works along a short arc may fail around a loop.

== An entire periodic function

For $z=x+i y$ define
$ exp z=e^x (cos y+i sin y). $
The addition formulas give $exp(z+w)=exp(z)exp(w)$. Its modulus is $e^x$, so it never vanishes. For the real and imaginary parts $u=e^x cos y$, $v=e^x sin y$, the partials satisfy $u_x=v_y=u$ and $v_x=-u_y=v$. They are continuous. Thus $exp$ is entire with derivative $exp z$. We write it as $e^z$.

#worked[Solve the full inverse problem][
  Let $w=r e^(i phi)!=0$. Equality $e^(x+i y)=w$ requires $e^x=r$ and $y=phi+2 pi k$ for some integer $k$. All solutions are
  $ z=ln r+i(phi+2 pi k). $
  For $w=-1$ this becomes $z=(2k+1)pi i$. In particular the periods of the exponential are precisely the multiples of $2 pi i$, excluding zero if periods are required to be nonzero.
]

Define $cos z=(e^(i z)+e^(-i z))/2$ and $sin z=(e^(i z)-e^(-i z))/(2i)$. They agree with the real functions on the real axis. Differentiation gives the familiar derivatives $-sin z$ and $cos z$. Complex sizes differ sharply from real ones. At $z=i y$, $cos(i y)=(e^y+e^(-y))/2$ grows without bound as $y$ increases.

== Choose a logarithm

A logarithm branch on a domain $U$ avoiding zero is a continuous function $L$ with $e^(L(z))=z$. The principal branch is defined on the slit plane $CC without (-infinity,0]$ by
$ "Log" z=ln abs(z)+i "Arg" z, quad -pi<"Arg" z<pi. $

#plate[
  #image("../art/complex-analysis-log.svg", width: 96%, alt: "The logarithm takes the plane slit along the nonpositive real axis to a strip between imaginary parts minus pi and pi. Grid lines keep their right angles.")
][Circles centered at zero become vertical lines in the strip, while rays become horizontal lines. The two sides of the cut approach different strip edges.]

On the slit plane the angle is continuous. Locally it equals $arctan(y/x)$ plus a suitable constant when $x!=0$. Near the imaginary axis use a suitable constant minus $arctan(x/y)$. These formulas give
$ ("Arg" z)_x=frac(-y,x^2+y^2), quad ("Arg" z)_y=frac(x,x^2+y^2). $
The real part $(1/2)ln(x^2+y^2)$ has partials $x/(x^2+y^2), y/(x^2+y^2)$. The Cauchy–Riemann equations yield
$ ("Log" z)'=frac(x-i y,x^2+y^2)=1/z. $
On any small disk avoiding zero we can rotate the cut away from the disk and add back a constant imaginary angle. Two continuous branches differ by $2 pi i$ times an integer, constant on any connected overlap by continuity. Thus every branch is holomorphic with derivative $1/z$.

#worked[Why no continuous logarithm exists on the punctured plane][
  Suppose $L$ were continuous there. For $0<=t<=2 pi$ the function $L(e^(i t))-i t$ takes values in $2 pi i ZZ$. A continuous function from an interval into this discrete set is constant. Thus $L(1)$ at the end of the circuit would equal its starting value plus $2 pi i$, impossible.
]

On a chosen branch define $z^alpha=exp(alpha L(z))$ for complex $alpha$. The derivative is $alpha exp((alpha-1)L(z))$ by the chain rule. Changing branches can change the value. Adding $2 pi i$ to the logarithm reverses the sign of a square root.

#worked[Follow a square root along a loop][
  Start at $z=1$ with the square root one. Follow $z=e^(i t)$ continuously as $t$ increases from zero to $2 pi$. The value $e^(i t/2)$ is a continuous square root along this parameter interval. At $t=pi$ it reaches $i$, and at $t=2 pi$ it reaches $-1$. A second full circuit restores the starting value.

  In contrast, on the slit plane the principal square root $exp(("Log" z)/2)$ uses the principal argument. As the input approaches $-1$ from above its limit is $i$. From below its limit is $-i$. The missing ray allows those two limits to coexist without breaking continuity on the chosen domain.
]

#practice[
+ Solve $e^z=1-i$ and specify the solution with imaginary part between $-pi$ and $pi$.
+ Determine all zeros of the complex sine function from its exponential formula.
+ Let $z=w=e^(3 pi i/4)$. Compare $"Log"(z w)$ with $"Log" z+"Log" w$.
+ Evaluate the principal value of $i^i$ and describe the values obtained from all logarithms of $i$.
+ Prove there is no continuous square root on $CC without {0}$. Work along the unit circle and compare with $e^(i t/2)$.
][
+ The modulus is $sqrt(2)$ and one argument is $-pi/4$. The solutions are $(ln 2)/2+i(-pi/4+2 pi k)$ for $k in ZZ$. The stated range selects $k=0$.
+ The equation is $e^(i z)=e^(-i z)$, equivalently $e^(2i z)=1$. Thus $2i z=2 pi i k$, giving precisely $z=k pi$ with integer $k$.
+ The product is $e^(3 pi i/2)=-i$, so its principal logarithm is $-pi i/2$. The sum of the two principal logarithms is $3 pi i/2$. Their difference is a full period $2 pi i$.
+ The logarithms are $i(pi/2+2 pi k)$. Multiplication by $i$ and exponentiation give $e^(-pi/2-2 pi k)$. The principal value is $e^(-pi/2)$ with $k=0$.
+ If $s(z)^2=z$, then $s(e^(i t))e^(-i t/2)$ is continuous and its square equals one. Hence it is constant on $[0,2 pi]$. At the endpoints the values are $s(1)$ and $-s(1)$, impossible since $s(1)^2=1$.
]

= Harmonic functions and conjugates

Suppose we know only the real part $u(x,y)$ of a holomorphic function. How much freedom remains for its imaginary part? The Cauchy–Riemann equations prescribe both partial derivatives of the missing part. To fit together, those two prescriptions must agree on a mixed derivative.

== A second-order condition

Assume for now that $f=u+i v$ is holomorphic with twice continuously differentiable real and imaginary parts. Differentiate $u_x=v_y$ in $x$ and $u_y=-v_x$ in $y$. Equality of mixed derivatives gives
$ Delta u=u_(x x)+u_(y y)=v_(y x)-v_(x y)=0. $
Exchanging roles gives $Delta v=0$ as well. A real $C^2$ function satisfying this Laplace equation is called harmonic. If $u+i v$ is holomorphic, $v$ is a harmonic conjugate of $u$. We will later derive the smoothness assumption from holomorphicity itself.

#plate[
  #image("../art/complex-analysis-harmonic.svg", width: 95%, alt: "Two families of hyperbolas meet at (1, one half). Their tangent slopes there are 2 for x squared minus y squared and minus one half for 2xy.")
][Selected level curves of $u$ and $v$ for $f(z)=z^2$. At the marked point they cross at a right angle.]

The gradients $(u_x,u_y)$ and $(v_x,v_y)=(-u_y,u_x)$ differ by a quarter turn. Where they are nonzero the corresponding level curves have perpendicular tangents. This recovers a geometric feature of the complex derivative from the separate real functions.

#worked[Recover a polynomial from its real part][
  Let $u(x,y)=x^3-3x y^2+2x$. We find $u_(x x)=6x$ and $u_(y y)=-6x$. To find $v$, integrate $v_y=u_x=3x^2-3y^2+2$ in $y$ to get
  $ v=3x^2 y-y^3+2y+H(x). $
  The other equation $v_x=-u_y=6x y$ forces $H'(x)=0$. Thus $u+i v=z^3+2z+i C$ for an arbitrary real constant $C$. Forgetting $H(x)$ would skip the consistency check.
]

== Construct a conjugate on a rectangle

#worked[Two straight segments give a formula][
  Suppose $u$ is harmonic on an open rectangle containing $(a,b)$. Move first horizontally to $(x,b)$ and then vertically to $(x,y)$. The desired derivatives suggest
  $ v(x,y)=-integral_a^x u_y (s,b) dif s+integral_b^y u_x (x,t) dif t. $
  Direct differentiation gives $v_y=u_x$. For the other derivative,
  $ v_x=-u_y (x,b)+integral_b^y u_(x x)(x,t) dif t $
  $ =-u_y (x,b)-integral_b^y u_(y y)(x,t) dif t=-u_y (x,y). $
  Thus $u+i v$ is holomorphic. The rectangle ensures both segments stay inside. Any two choices of $v$ differ by a function with zero gradient, hence by a constant on the rectangle.
]

This construction works locally on any open set by choosing a small rectangle around the point. A global conjugate can fail when the domain has a hole.

#idea[A local answer with no global choice][
  The function $u(z)=ln abs(z)$ is harmonic on the punctured plane because locally it is the real part of a logarithm. A conjugate $v$ would have gradient $(-y,x)/(x^2+y^2)$. Along $(cos t,sin t)$ its rate of change would be one, by the chain rule. One full turn would change the value at the same point by $2 pi$. Thus no single-valued conjugate exists on the whole punctured plane.
]

== Change the shape of the domain

#worked[Transport a harmonic function][
  Let $H$ be harmonic on an open set and $T$ a holomorphic map into it with twice continuously differentiable components. Near any image point there is a rectangle on which $H$ is the real part of a holomorphic function $F$. By continuity a neighborhood of the original point maps inside that rectangle. On that neighborhood $H∘T$ is the real part of $F∘T$. The conjugate construction gives $F$ twice continuously differentiable, so the Laplacian calculation applies. Thus $H∘T$ is harmonic.

  For example $H(w)="Re" w$ is harmonic. Taking $T(z)=1/z$ gives the harmonic function $x/(x^2+y^2)$ away from zero. A nonlinear change of variables has produced a new solution of a second-order equation.
]

#practice[
+ Determine all real constants $A$ for which $u=x^2+A y^2+3x y$ is harmonic.
+ For that value of $A$, find a conjugate $v$ satisfying $v(0,0)=2$.
+ Show $e^x cos y$ is harmonic and find a conjugate by integrating one of the Cauchy–Riemann equations.
+ Suppose both $u$ and $u^2$ are harmonic on a domain. Prove $u$ is constant.
+ On the half-plane $x>0$, use the rectangular formula with $(a,b)=(1,0)$ to construct a conjugate of $ln abs(z)$. Explain why the angle agrees with the principal one throughout this half-plane.
][
+ The Laplacian is $2+2A$, since $3x y$ contributes zero to both pure second derivatives. Thus exactly $A=-1$ works.
+ Now $v_y=2x+3y$, so $v=2x y+(3/2)y^2+H(x)$. From $v_x=2y-3x$ we get $H'(x)=-3x$. The prescribed value gives $v=2x y+(3/2)(y^2-x^2)+2$.
+ The two second partials are $e^x cos y$ and $-e^x cos y$. Integrating $v_y=e^x cos y$ gives $v=e^x sin y+H(x)$. The equation $v_x=e^x sin y$ forces $H$ constant, so $e^x sin y$ works.
+ Differentiating the square gives $Delta(u^2)=2u Delta u+2(u_x^2+u_y^2)$. Both Laplacians vanish, so the real derivatives vanish. Integrating along polygonal paths gives constancy on the domain.
+ Since $u_y (s,0)=0$ along the first segment, $v(x,y)=integral_0^y x/(x^2+t^2) dif t=arctan(y/x)$. With $x>0$ the angle lies in $(-pi/2,pi/2)$, the principal range for this half-plane.
]

= Integrals along paths

Connect 1 to $i$ by the chord and by the counterclockwise quarter circle. A moving point traverses different distances on the two routes. How can the integral of a function of position remember the route, and when does it depend only on the endpoints?

#plate[
  #image("../art/complex-analysis-paths.svg", width: 96%, alt: "Arrows run from 1 to i along a straight chord and counterclockwise along the first quadrant of the unit circle. The arc stays outside the chord.")
][The chord and arc share endpoints and orientation. Closing one route with the reverse of the other creates a loop.]

== Define the integral

A path $gamma:[a,b]->CC$ is a continuous map. We integrate over paths that are piecewise $C^1$, meaning continuously differentiable on finitely many pieces with one-sided derivatives extending to their ends. For continuous $f$ on the path, define
$ integral_gamma f(z) dif z=integral_a^b f(gamma(t))gamma'(t) dif t, $
integrating the real and imaginary parts separately. The factor $gamma'(t)$ contains both speed and direction. An increasing smooth reparametrization with the same endpoints leaves the integral unchanged by substitution. Reversal changes the sign. Integrating over a concatenation adds the integrals.

#idea[Length estimate][
  The length is $ell(gamma)=integral_a^b abs(gamma'(t)) dif t$. If $abs(f)<=M$ on the path, then
  $ abs(integral_gamma f(z) dif z)<=M ell(gamma). $
  The triangle inequality for integral sums gives the bound by the integral of the modulus. This is often called the ML estimate.
]

== Primitives remove path dependence

A primitive of $f$ on a domain is a holomorphic $F$ there with $F'=f$. For continuous $f$ the chain rule and real fundamental theorem applied piecewise give
$ integral_gamma f(z) dif z=F(gamma(b))-F(gamma(a)). $
In particular every integral of $f$ over a closed path is zero if such a primitive exists.

#worked[Compare the two routes][
  The function $f(z)=z$ has primitive $z^2/2$, so both routes give $(i^2-1)/2=-1$. For $f(z)=overline(z)$, parametrize the arc by $e^(i t)$ with $0<=t<=pi/2$. The product with the tangent is $e^(-i t)i e^(i t)=i$. Hence the arc integral is $i pi/2$.

  On the chord put $gamma(t)=1+(i-1)t$ for $0<=t<=1$. The integrand becomes $(1-t-i t)(i-1)=(2t-1)+i$. Its integral is $i$. The difference rules out a primitive of conjugation on any domain containing both routes.
]

== A path can wind around a missing point

For a closed path $gamma$ avoiding $a$, define its winding number about $a$ by
$ n(gamma,a)=1/(2 pi i) integral_gamma frac(1,z-a) dif z. $
The circle $gamma(t)=a+R e^(i t)$ for $0<=t<=2 pi$ has integral $2 pi i$ by cancellation, so the winding number is one. A clockwise circuit gives negative one. This proves that $1/(z-a)$ has no primitive on the entire punctured plane despite being holomorphic there.

#worked[Why the winding number is an integer][
  Let the path parameter run from $s$ to $t$, and put
  $ H(u)=integral_s^u frac(gamma'(v),gamma(v)-a) dif v. $
  Differentiation on each piece shows that $(gamma(u)-a)e^(-H(u))$ has derivative zero. It is continuous throughout, so it remains equal to $gamma(s)-a$. Closure and avoidance of $a$ give $e^(H(t))=1$. Thus $H(t)$ is $2 pi i$ times an integer. The imaginary part of $H$ records a continuous change of argument along the path.
]

As the reference point $a$ moves within a small disk disjoint from the path, the integrand varies uniformly continuously on the path if the closed disk is also disjoint. Thus $n(gamma,a)$ varies continuously there. A continuous integer-valued function is locally constant. In particular the winding number can change only when a moving reference point meets the path.

#practice[
+ Integrate $z^3$ from $-1$ to $1+i$ along any piecewise smooth path.
+ Integrate $1/z$ along the counterclockwise unit semicircle from 1 to $-1$. Compare with the clockwise semicircle joining the same points.
+ For the positively oriented circle $abs(z)=2$, bound $abs(integral_gamma e^z/(z-3) dif z)$ using only lengths and moduli.
+ Evaluate $integral_gamma (z-a)^m dif z$ for every integer $m$, where $gamma$ is the counterclockwise circle of radius $R$ centered at $a$.
+ Suppose a continuous function on a domain has zero integral over every closed piecewise smooth path. Prove that integrating it from a fixed base point defines a primitive.
][
+ Use $z^4/4$. Since $(1+i)^2=2i$ and $(1+i)^4=-4$, the answer is $(-4-1)/4=-5/4$.
+ Put $z=e^(i t)$. Then $(dif z)/z=i dif t$. From zero to $pi$ the answer is $i pi$. From zero to $-pi$ it is $-i pi$. The difference $2 pi i$ equals one positive full circuit.
+ The length is $4 pi$. On the circle $abs(e^z)=e^("Re" z)<=e^2$ and $abs(z-3)>=3-2=1$. The estimate gives $4 pi e^2$.
+ For $m!= -1$ the single-valued function $(z-a)^(m+1)/(m+1)$ is a primitive off $a$, so the answer is zero. For $m=-1$, the parametrization $a+R e^(i t)$ gives $2 pi i$.
+ Any two routes from the base point to $z$ give equal integrals by reversing one and closing the loop. Denote the common value by $F(z)$. For small $h$ append a segment inside the domain. Then $(F(z+h)-F(z))/h=integral_0^1 f(z+t h) dif t$ tends to $f(z)$ by continuity uniformly along that shrinking segment. Thus $F'=f$.
]

= Why triangle integrals vanish

The integral of a holomorphic function around a closed path can be nonzero when the path surrounds a missing point. But what if the entire triangle enclosed by three segments belongs to the domain? We will prove cancellation using only complex differentiability, without assuming the derivative is continuous.

== Subdivide and retain a triangle

#idea[Goursat's triangle theorem][
  If $f$ is holomorphic on an open set containing a closed triangle $T$, then $I(T)=integral_(partial T) f(z) dif z=0$, where the three sides are traversed counterclockwise.
]

Join the side midpoints to form four triangles. Orient every smaller boundary counterclockwise. Each internal segment is traversed twice in opposite directions, so the four integrals add to $I(T)$. At least one smaller triangle has integral of magnitude at least $abs(I(T))/4$, by the triangle inequality.

#plate[
  #image("../art/complex-analysis-triangles.svg", width: 96%, alt: "Joining the three side midpoints creates a central inverted triangle and three corner triangles. The nested central triangles point alternately down and up.")
][Opposite traversals cancel on each interior segment. Keep one triangle at each scale. The nested choice shown is one possible sequence.]

Repeat the selection. Write $T_0=T$ and $T_j$ for the retained triangle at step $j$. If $T$ has perimeter $L$ and diameter $D$, then $T_j$ has perimeter $L/2^j$ and diameter $D/2^j$. Also
$ abs(I(T))<=4^j abs(I(T_j)). $
The nested compact triangles have a common point $a$ by compactness. The shrinking diameters force uniqueness.

== Use the linear approximation once

#worked[Finish the proof][
  Given $epsilon>0$, differentiability at $a$ implies that for all $z$ in a sufficiently small disk around $a$,
  $ abs(f(z)-f(a)-f'(a)(z-a))<=epsilon abs(z-a). $
  Choose $j$ so large that the entire $T_j$ lies there. The affine function $f(a)+f'(a)(z-a)$ has a polynomial primitive. Subtracting it changes no closed integral. On $T_j$ the remaining magnitude is at most $epsilon D/2^j$. The length estimate gives
  $ abs(I(T_j))<=epsilon D L/4^j. $
  Combining with the retained lower bound yields $abs(I(T))<=epsilon D L$. The initial triangle is fixed and $epsilon$ is arbitrary, so the integral is zero.
]

The powers of two are essential. Perimeter alone would give a factor $2^(-j)$. The additional smallness from the linear approximation provides the second factor that cancels $4^j$.

== From triangles to smooth loops

#worked[A primitive on a convex domain][
  A set is convex if it contains every segment between its points. For $f$ holomorphic on a convex domain, choose a base point $a$ there and define $F(z)$ by integrating $f$ along the segment from $a$ to $z$. For small $h$, the triangle with vertices $a,z,z+h$ stays inside the domain. Its zero boundary integral gives
  $ F(z+h)-F(z)=integral_([z,z+h]) f(w) dif w. $
  For collinear points the same relation follows from adding oriented integrals along a line. Dividing by $h$, the right side becomes $integral_0^1 f(z+t h) dif t$, tending to $f(z)$ by continuity. Hence $F'=f$ and every closed path integral vanishes in this domain.
]

A small extension will be useful. Suppose $f$ is continuous in the domain and holomorphic except possibly at one point $b$. A triangle containing $b$ can be split into at most three triangles with $b$ as a vertex, omitting degenerate pieces. On each one cut off a similar triangle of scale $s$ at that vertex. The remaining quadrilateral splits into two triangles avoiding $b$, with zero integrals. The original integral equals the tiny triangle's integral, bounded by a fixed supremum times $s$ times the original perimeter. Let $s$ tend to zero. Thus every triangle still has zero integral, and the same primitive argument applies in a convex domain.

#practice[
+ In the proof, if $L=12$ and $D=5$, what are the perimeter, diameter and guaranteed lower bound for $abs(I(T_3))$ after three steps in terms of the original integral?
+ Evaluate the integral of $e^(z^2)$ around the boundary of a square. Explain the theorem used.
+ If a path lies in $abs(z-3)<2$, show its integral of $1/z$ is zero whenever it is closed. Why does the same reasoning fail for the punctured unit disk?
+ Prove that on a star-shaped domain with center $a$ the radial-segment primitive argument still works. Star-shaped means every segment from $a$ to a point of the domain stays in the domain.
+ Suppose the exceptional point in the extension lies on one side of a triangle. Describe the subdivision needed, and identify the step that fails for $f(z)=1/(z-b)$.
][
+ Divide lengths by eight to get $12/8=3/2$ and $5/8$. The retained integral has magnitude at least $abs(I(T))/4^3=abs(I(T))/64$.
+ The function is entire by composition. The plane is convex, so the triangle argument supplies a primitive and the closed integral is zero. Equivalently split the square along one diagonal.
+ The disk centered at three excludes zero and is convex. Thus $1/z$ has a primitive there. The punctured unit disk is not convex, and a small circle centered at zero has integral $2 pi i$.
+ Near $z$ choose a small disk inside the domain. For sufficiently small $h$ the base $[z,z+h]$ is in this disk. Every point of the filled triangle lies on a segment from $a$ to a point of that base. Star-shapedness keeps all those segments inside. Hence the triangle identity and difference quotient apply.
+ Join $b$ to the opposite vertex, obtaining two triangles with exceptional vertex $b$ when $b$ is interior to the side. If $b$ is already a vertex no subdivision is needed. The tiny-triangle estimate requires a bounded continuous integrand on the closed triangle. The reciprocal blows up at $b$ and its integral on a side reaching $b$ need not even exist.
]

= The circle formula

Suppose the values of a holomorphic function are known on a circle and we know the function is holomorphic throughout the enclosed disk. Can the boundary data recover the function at a point off center? A reciprocal factor with a pole at that point supplies exactly the needed weights.

== Separate the desired value

Let $C$ be the counterclockwise circle $abs(zeta-a)=R$. Suppose $f$ is holomorphic on a neighborhood of the closed disk. By compactness we can work in a slightly larger open disk on which $f$ is holomorphic. Fix $z$ with $abs(z-a)<R$.

#plate[
  #image("../art/complex-analysis-cauchy.svg", width: 96%, alt: "Segments connect the center a to z inside the disk and to zeta on its boundary. The dashed third side joins z to zeta.")
][The integration point $zeta$ moves on $C$, while $z$ is fixed inside. Their distances from $a$ give a geometric ratio strictly below one.]

#worked[Cauchy's integral formula][
  The function
  $ g(zeta)=frac(f(zeta)-f(z),zeta-z) $
  is holomorphic away from $z$. Defining $g(z)=f'(z)$ makes it continuous there by the derivative definition. The one-point extension of the triangle theorem gives $integral_C g(zeta) dif zeta=0$ on the convex disk.

  Also $integral_C 1/(zeta-z) dif zeta=2 pi i$. Indeed the winding number about $z$ is constant throughout the interior by connectedness, and equals one at the center. Separating the two terms in the integral of $g$ gives
  $ f(z)=1/(2 pi i) integral_C frac(f(zeta),zeta-z) dif zeta. $
]

At $z=a$, the parametrization $zeta=a+R e^(i t)$ cancels the reciprocal with the tangent. We obtain the mean value formula
$ f(a)=1/(2 pi) integral_0^(2 pi) f(a+R e^(i t)) dif t. $
A circle centered at the desired point needs only a simple average.

== A whole power series from one integral

Expanding the reciprocal in a geometric series gives
$ 1/(zeta-z)=sum_(n=0)^infinity frac((z-a)^n,(zeta-a)^(n+1)). $
For $abs(z-a)<=r<R$ the terms are bounded by $(r/R)^n/R$ uniformly on the circle. Since $f$ is bounded on $C$, we may integrate term by term. The formula becomes
$ f(z)=sum_(n=0)^infinity c_n (z-a)^n, $
$ c_n=1/(2 pi i) integral_C frac(f(zeta),(zeta-a)^(n+1)) dif zeta. $

#idea[Holomorphic functions are analytic][
  A function is analytic if near each point it equals a convergent power series centered there. The calculation supplies such a series on every disk whose closure lies in the holomorphic domain. Conversely a power series is holomorphic inside its radius by termwise differentiation.
]

To justify the last statement, work first with a series centered at zero. Choose $0<r<s$ inside its radius. For $abs(z),abs(z+h)<=r$ the difference quotient of $z^n$ has magnitude at most $n r^(n-1)$ by factoring a difference of powers. The quantities $abs(c_n)s^n$ are bounded, so $sum n abs(c_n)r^(n-1)$ converges by a weighted geometric bound. This controls all tails of difference quotients uniformly. We can pass the limit through the series by first truncating. Repeating on smaller disks justifies derivatives of every order.

#worked[Derivatives under a contour integral][
  Differentiating the series at its center gives $f^((n))(a)=n! c_n$. Thus
  $ f^((n))(a)=frac(n!,2 pi i) integral_C frac(f(zeta),(zeta-a)^(n+1)) dif zeta. $
  For $f(z)=e^z$ and $a=0$, every derivative at the center equals one. In particular the integral of $e^z/z^4$ around a positive circle centered at zero equals $2 pi i/3! = pi i/3$.
]

#practice[
+ Evaluate $integral_C (z^2+1)/(z-i) dif z$ around the counterclockwise circle $abs(z)=2$. What happens to the apparent pole?
+ Evaluate $integral_C cos(z)/z^3 dif z$ for the counterclockwise unit circle.
+ Expand $1/(3-z)$ about $a=1$ and determine the radius. Explain its relation to the domain of holomorphicity.
+ If $f$ is holomorphic on a neighborhood of the closed unit disk and $f(e^(i t))$ has real part $2+3 cos t$, determine the real part of $f(0)$. Can the imaginary part be found from these data?
+ Prove Morera's theorem in this form. A continuous function on an open set with zero integral around every triangle contained in it is holomorphic.
][
+ Cauchy's formula gives $2 pi i(i^2+1)=0$. The factor $z-i$ cancels in $(z-i)(z+i)$, so the quotient agrees with $z+i$ off $i$ and the singularity can be filled.
+ Apply the derivative formula at zero with $n=2$. Since $cos''(0)=-1$, the integral is $2 pi i(-1)/2! = -pi i$.
+ Write $1/(3-z)=1/(2-(z-1))$. The geometric series is $sum_(n=0)^infinity (z-1)^n/2^(n+1)$ with radius two. The point $z=3$ at distance two is a pole. Every smaller closed disk lies in the holomorphic domain.
+ Take real parts in the mean value formula. The cosine has average zero, giving real part two. Adding an arbitrary imaginary constant does not affect any given real part, so the imaginary part at the center is undetermined.
+ Work on any disk whose closure lies in the open set. Zero triangle integrals and continuity give a primitive $F$ there by the segment construction. Since $F$ is holomorphic it equals a power series locally. Its derivative $f$ is holomorphic by termwise differentiation. Disks of this kind cover the open set.
]

= Estimates that force rigidity

Real functions can stay bounded on the whole real line while oscillating indefinitely. An entire function bounded throughout the complex plane must be constant. The proof takes a derivative at a fixed point and estimates it using larger and larger circles.

== Bound the Taylor coefficients

Suppose $f$ is holomorphic around the closed disk of radius $R$ centered at $a$. Let $M_R=max_(abs(z-a)=R) abs(f(z))$. With $c_n$ the Taylor coefficients at $a$, the circle formula and length estimate give
$ abs(c_n)<=1/(2 pi) dot (2 pi R) dot M_R/R^(n+1)=M_R/R^n. $
Equivalently,
$ abs(f^((n))(a))<=frac(n! M_R,R^n). $
These are Cauchy's estimates. Each derivative gains one power of the reciprocal radius at the cost of the boundary maximum.

#plate[
  #image("../art/complex-analysis-bounds.svg", width: 94%, alt: "The graphs of 1 over R and 1 over R squared cross at (1, 1). For radii beyond 1 the second graph drops more rapidly toward zero.")
][If the same unit bound holds on each circle, the first two nonconstant Taylor coefficients obey increasingly small upper bounds.]

#worked[Liouville's theorem][
  Let $f$ be entire and satisfy $abs(f(z))<=M$ for all $z$. For every $a$ and every $R>0$, $abs(f'(a))<=M/R$. The derivative on the left is independent of the chosen radius. Sending $R$ to infinity gives $f'(a)=0$. The real and imaginary parts of $f$ have zero directional derivatives along any segment, so the function is constant.
]

The boundedness must hold throughout the plane. For instance $e^(i z)$ has modulus one along the real axis but grows exponentially down the negative imaginary axis. The function $1/(1-z)$ stays bounded for $abs(z)<1/2$, yet the pole at one prevents taking arbitrarily large disks.

== An algebraic consequence

#worked[The fundamental theorem of algebra][
  Let $p(z)=a_d z^d+dots.c+a_0$ with $d>=1$ and $a_d!=0$. Divide by $z^d$. The terms of lower degree tend to zero as $abs(z)->infinity$, so outside a sufficiently large disk
  $ abs(p(z))>=abs(a_d)abs(z)^d/2. $
  If $p$ had no zero, $1/p$ would be entire. The lower bound forces this reciprocal to tend to zero at infinity. On the remaining closed disk it is continuous and bounded by compactness. Liouville's theorem would make it constant, necessarily zero by its limit. A reciprocal never vanishes. Thus $p$ has at least one complex root.

  Divide by the corresponding linear factor and apply the same argument until only a nonzero constant remains. The factorization has $d$ linear factors, counted with multiplicity.
]

== Read degree from growth

Suppose an entire $f$ satisfies $abs(f(z))<=A+B abs(z)^m$ for nonnegative constants $A,B$ and integer $m>=0$. At zero,
$ abs(c_n)<=A/R^n+B R^(m-n). $
For each $n>m$ both terms tend to zero. All coefficients beyond degree $m$ vanish. The Taylor expansion at zero holds on every disk since $f$ is entire, so $f$ is a polynomial of degree at most $m$ or the zero function.

#worked[An explicit approximation guarantee][
  Suppose $abs(f(z))<=5$ on $abs(z)=3$ and $f$ is holomorphic on a neighborhood of the closed disk. The coefficient estimates give $abs(c_n)<=5/3^n$. On $abs(z)<=1$ the error after degree $N$ is at most
  $ 5 sum_(n=N+1)^infinity 3^(-n)=frac(5,2 dot 3^N). $
  A single bound on the larger circle controls the entire smaller disk. At degree eight the error is below $0.0004$.
]

A larger available circle does not always give a better estimate for a fixed coefficient. For $e^z$ the maximum on radius $R$ is $e^R$, which eventually grows faster than any power $R^n$. To estimate one coefficient choose the radius by balancing these two factors. This is a different use of the same inequality from sending the radius to infinity in Liouville's theorem.

#practice[
+ Suppose $f$ is holomorphic around $abs(z)<=2$ with $abs(f)<=7$ on the boundary. Bound $abs(f^((3))(0))$ and give a polynomial attaining the bound.
+ An entire $f$ has $abs(f(z))<=10+abs(z)^(3/2)$. Show it must be affine, allowing a constant.
+ An entire $f$ has real part bounded above. Prove $f$ is constant by considering $e^f$.
+ For $f(z)=e^z$, optimize the Cauchy bound on $abs(c_n)$ at zero over the choice of $R$ for $n>=1$. Deduce an inequality for $n!$.
+ If $p$ is a nonconstant complex polynomial, show $p(CC)=CC$. Then show an entire function omitting an open disk of values must be constant.
][
+ The estimate is $3! dot 7/2^3=21/4$. The polynomial $7(z/2)^3$ has modulus seven on the circle and third derivative $7 dot 6/8=21/4$.
+ For $n>=2$, $abs(c_n)<=10/R^n+R^(3/2-n)$ tends to zero with $R->infinity$. Only the coefficients at zero and one may survive, giving $f(z)=a+b z$.
+ If $"Re" f<=M$, then $abs(e^f)<=e^M$. Liouville makes $e^f$ constant. Its derivative $e^f f'$ vanishes, and since $e^f$ never vanishes we get $f'=0$. Connectedness gives constancy.
+ The maximum on radius $R$ is $e^R$, so the bound is $e^R/R^n$. Its logarithm $R-n ln R$ decreases up to $R=n$ and increases afterward. Thus $1/n!<=e^n/n^n$ and $n! >=(n/e)^n$.
+ For each $w$ the polynomial $p-w$ is nonconstant and has a zero, giving $p(z)=w$. If an entire $f$ misses $D(a,r)$ with $r>0$, then $1/(f-a)$ is entire and bounded by $1/r$. Liouville makes the reciprocal constant, so $f$ is constant too.
]

= Isolated zeros and a maximum principle

How much agreement between two holomorphic functions forces them to be identical? Knowing all values on a real interval of positive length inside a domain is enough, even though that interval has no interior in the plane. Power series explain this rigidity.

== The first nonzero coefficient

Let $f$ be holomorphic on a domain and $f(a)=0$ there. If the Taylor series about $a$ has a first nonzero coefficient $c_m$, factor it locally as
$ f(z)=(z-a)^m g(z), quad g(a)=c_m!=0. $
Here $g$ is given by the remaining convergent power series. By continuity it is nonzero on a sufficiently small disk around $a$. Thus $a$ is an isolated zero of order or multiplicity $m$. If no such coefficient exists, $f$ vanishes in a whole neighborhood of $a$.

#worked[The identity theorem][
  Suppose distinct zeros of a holomorphic function $f$ on a domain converge to a point $a$ in the domain. By continuity $f(a)=0$. This zero is not isolated, so $f$ vanishes near $a$. Let $E$ consist of all points near which $f$ vanishes identically. It is nonempty and open. It is also relatively closed. Indeed a limit point of $E$ inside the domain is an accumulation point of zeros, and the same Taylor argument puts it in $E$.

  Connectedness gives $E$ equal to the whole domain. Applying the result to $f-g$ shows that holomorphic functions agreeing on any set with an accumulation point in their common domain agree throughout that domain.
]

For example $sin^2 z+cos^2 z=1$ follows from the real identity since both sides are entire. Agreement only at integers does not suffice. The function $sin(pi z)$ vanishes there but takes value one at $1/2$. The integers have no finite accumulation point.

== A local maximum forces constancy

#worked[Maximum modulus principle][
  Suppose $f$ is holomorphic on a domain and $abs(f)$ has a local maximum at $a$ in it. If $f(a)=0$ then $f$ vanishes nearby and hence everywhere on its domain. Otherwise multiply $f$ by a unit complex number so that $f(a)=M>0$ is real. On a small closed disk around $a$ we have $"Re" f<=abs(f)<=M$.

  On each sufficiently small centered circle the average of the real part equals $M$ by the mean value formula. A continuous function bounded above by $M$ with this average must equal $M$ everywhere on the circle. Together with $abs(f)<=M$ this forces $f=M$. The identity theorem extends constancy across the domain.
]

Thus if $f$ is holomorphic in a bounded domain and continuous on its closure, its maximum modulus occurs on the boundary. The closure is compact, and an interior maximizer is possible only in the constant case. Applying the result to $1/f$ also controls the minimum when $f$ has no zeros on the closure.

#plate[
  #image("../art/complex-analysis-schwarz.svg", width: 94%, alt: "Two unit circles frame smaller disks. The marked radius shrinks under squaring while its angle with the positive real axis doubles.")
][The map $z^2$ sends the unit disk into itself and fixes zero. A smaller disk of radius $r$ is mapped to one of radius $r^2$.]

#idea[Schwarz's lemma][
  A holomorphic map $f$ from the open unit disk to itself with $f(0)=0$ satisfies $abs(f(z))<=abs(z)$ and $abs(f'(0))<=1$. Equality at any nonzero point in the first bound, or equality in the second, forces $f(z)=lambda z$ with $abs(lambda)=1$.
]

Indeed the Taylor expansion makes $g(z)=f(z)/z$ holomorphic across zero with value $f'(0)$. On $abs(z)=r<1$, $abs(g(z))<=1/r$. The maximum principle gives this bound on the entire smaller disk. Fix $z$ and take $r$ up to one to obtain $abs(g(z))<=1$. Equality anywhere makes $g$ constant by the same principle. This argument avoids assuming boundary values on the unit circle.

#worked[Classify disk symmetries fixing zero][
  Suppose $f$ is a bijective holomorphic map of the unit disk onto itself with holomorphic inverse and $f(0)=0$. Applying the lemma to both maps gives
  $ abs(z)=abs(f^(-1)(f(z)))<=abs(f(z))<=abs(z). $
  Thus equality holds and $f$ is a rotation. If instead $f(a)=0$, use $T_a (z)=(z-a)/(1-overline(a)z)$, which maps the disk bijectively onto itself. The map $f∘T_a^(-1)$ fixes zero and has holomorphic inverse. Hence $f=lambda T_a$ for a unit complex number $lambda$. Every such formula works by direct substitution.
]

#practice[
+ Find the order of the zero at zero of $e^z-1-z-z^2/2$. Give the first coefficient after factoring the zero.
+ If an entire $f$ satisfies $f(1/n)=1/n^2$ for every positive integer $n$, determine $f$. What if the data were $f(n)=n^2$ instead?
+ Find the maximum and minimum of $abs(2+z)$ on the closed unit disk and identify points attaining them.
+ Prove that no nonconstant holomorphic function on a domain can have constant modulus. Explain how the zero case is included.
+ Suppose $f$ maps the unit disk holomorphically into itself and has a zero of order at least $m$ at zero. Show $abs(f(z))<=abs(z)^m$. Characterize equality at a nonzero point.
][
+ The exponential expansion leaves $z^3/6+z^4/24+dots.c$ The order is three, and after factoring $z^3$ the remaining function has value $1/6$ at zero.
+ The function $f(z)-z^2$ vanishes at distinct points accumulating at zero, so $f(z)=z^2$. For the second data, both $z^2$ and $z^2+sin(pi z)$ work since $sin(pi n)=0$. The integers have no finite accumulation point.
+ The triangle and reverse triangle inequalities give $1<=abs(2+z)<=3$ for $abs(z)<=1$. The values one and three occur at $-1$ and one. The maximum principle and its reciprocal version place the extrema on the boundary as expected.
+ Every point is a local maximum of the modulus, so the maximum modulus principle forces constancy. If the constant modulus is zero the function is identically zero directly.
+ Divide by $z^m$ and fill the center by the Taylor series. On radius $r$ the quotient is bounded by $r^(-m)$, hence also inside. Let $r$ tend to one. Equality at a nonzero point forces a constant quotient of unit modulus by the maximum principle. Exactly the functions $lambda z^m$ with $abs(lambda)=1$ attain it.
]

= Deforming a contour

A line integral of a holomorphic function depends on how a path passes around holes. We need precise rules for changing a path without changing the integral, and for splitting a large loop into small ones around exceptional points.

== Move a loop continuously

Inside a domain $U$, a homotopy of closed loops is a continuous map $H:[0,1]^2->U$ with $H(0,t)=H(1,t)$ for each $t$. At height zero and one the horizontal traces give the original and final loops. Suppose these two loops are piecewise $C^1$ and $f$ is holomorphic on $U$.

#worked[Homotopy invariance by a grid][
  The image of the square is compact inside $U$, so there is a radius $r>0$ such that a disk of radius $r$ around any image point lies in $U$. Uniform continuity of $H$ allows a fine square grid whose every small cell has image of diameter below $r$. Each cell image lies in a disk on which $f$ has a primitive.

  Join images of adjacent grid vertices by straight chords. On the top and bottom edges use the original path pieces instead. The boundary pieces of each cell lie in its disk by convexity, so its integral is zero. Add these identities. Internal chords cancel, and paired chords at the two vertical sides agree with opposite orientations. The two original loop integrals must coincide.
]

This proof requires no differentiability of the intermediate loops. It also works for paths with fixed endpoints, since the vertical sides then collapse to points. A domain is simply connected if every closed loop in it can be continuously deformed to a constant loop inside the domain. On such a domain all closed integrals of a holomorphic function vanish, so integrating from a base point defines a primitive.

== The boundary of a region with holes

#plate[
  #image("../art/complex-analysis-region.svg", width: 95%, alt: "An oval region has two circular holes. Arrows run counterclockwise on the outer oval and clockwise around each hole.")
][Positive orientation keeps the region on the left. To compare only counterclockwise integrals, move the inner terms to the other side of the equality.]

We will use regions bounded by finitely many disjoint simple piecewise smooth closed curves, an outer curve and possibly inner ones. Assume the region can be split into finitely many pieces between graphs in either coordinate direction, as for the circular and polygonal regions below. Suppose $f=u+i v$ is holomorphic on a neighborhood of the entire closed region. Its partial derivatives are continuous by the power series theorem.

#worked[A boundary identity from real calculus][
  For real $C^1$ functions $P,Q$, Green's formula with the indicated orientation reads
  $ integral_(partial D) P dif x+Q dif y=integral.double_D (Q_x-P_y) dif A. $
  For the $P$ term, split into pieces between lower and upper graphs $y=l(x)$ and $y=h(x)$. The lower graph runs to the right and the upper one to the left. Their contribution is the integral in $x$ of
  $ P(x,l(x))-P(x,h(x))=-integral_(l(x))^(h(x)) P_y (x,y) dif y. $
  Vertical sides contribute zero. The $Q$ term follows by using left and right graphs, with the right edge going upward. Internal boundaries cancel when pieces are reassembled.

  Now expand $f(z) dif z=(u dif x-v dif y)+i(v dif x+u dif y)$. The two area integrands are $-v_x-u_y$ and $u_x-v_y$, both zero by the Cauchy–Riemann equations. Hence $integral_(partial D) f(z) dif z=0$.
]

For example, if $f$ is holomorphic on an annulus centered at zero containing both circles $abs(z)=r$ and $abs(z)=R$ with $0<r<R$, their counterclockwise integrals agree. The values inside the smaller disk play no role. With several holes the integral over the outer curve is the sum of the counterclockwise integrals around the holes.

#practice[
+ Prove directly that every star-shaped domain is simply connected by writing a homotopy.
+ Compare the counterclockwise integrals of $e^(1/z)$ around $abs(z)=1$ and $abs(z)=3$. Can the same boundary argument shrink either curve to zero?
+ Show that a nonvanishing holomorphic $g$ on a simply connected domain admits a holomorphic logarithm by integrating $g'/g$.
+ Apply Green's formula to compute $integral_(partial D) overline(z) dif z$ for a positively oriented rectangle of area $A$.
+ Two disjoint holes are removed from a disk. A holomorphic function on a neighborhood of the remaining closed region has counterclockwise inner integrals $3i$ and $-2i$. Find the outer integral and the total integral along the induced oriented boundary.
][
+ If $a$ is the star center and $gamma$ a loop, take $H(s,t)=(1-t)gamma(s)+t a$. Every segment used lies inside by hypothesis. The traces start at the loop and end at the constant $a$, with matching vertical sides.
+ The intervening closed annulus avoids zero, so the two integrals agree. Shrinking to zero would require holomorphicity on the filled disk or an allowed contraction inside the punctured domain. The center is excluded and the winding number about it remains one under permitted deformations.
+ Choose a primitive $F$ of $g'/g$, which exists by simply connectedness. Differentiating $g e^(-F)$ gives zero, so it equals a nonzero constant $c$. Choose a number $b$ with $e^b=c$. Then $L=F+b$ is holomorphic and $e^L=g$.
+ Multiplication gives $overline(z) dif z=x dif x+y dif y+i(x dif y-y dif x)$. The real integrand is the differential of $(x^2+y^2)/2$. The imaginary part has Green integrand $1-(-1)=2$. The total is $2i A$.
+ Moving the inner terms to the other side gives outer integral $3i-2i=i$. The induced orientation reverses both inner circles, so the total is $i-3i+2i=0$.
]

= Two power series in an annulus

A circle can surround a hole. A function such as $1/z$ has no Taylor series centered at zero, yet its behavior on a ring around zero is elementary. Which terms must be added to Taylor's list to handle a general holomorphic function in a ring?

== Separate the two boundaries

Let $f$ be holomorphic on $r_0<abs(z-a)<R_0$, with $0<=r_0<R_0<=infinity$. Choose $r,R$ satisfying
$ r_0<r<abs(z-a)<R<R_0. $
Write $C_s$ for the positive circle of radius $s$ about $a$. Remove a small closed disk centered at $z$ between $C_r$ and $C_R$. The boundary identity for $f(zeta)/(zeta-z)$ and the circle formula on the little disk give
$ 2 pi i f(z)=integral_(C_R) frac(f(zeta),zeta-z) dif zeta $
$ -integral_(C_r) frac(f(zeta),zeta-z) dif zeta. $

#plate[
  #image("../art/complex-analysis-annulus.svg", width: 95%, alt: "Two circles centered at a bracket the point z. Its distance from a is greater than the inner radius r and smaller than the outer radius R.")
][Both integration circles are traversed counterclockwise. The inner contribution is subtracted. The evaluation point lies strictly between them.]

#worked[Expand in opposite directions][
  On the outer circle $abs(z-a)<abs(zeta-a)$. The usual expansion gives
  $ 1/(zeta-z)=sum_(n=0)^infinity frac((z-a)^n,(zeta-a)^(n+1)). $
  On the inner circle the opposite ratio has magnitude below one. Including the minus sign in the boundary expression gives
  $ -1/(zeta-z)=sum_(j=0)^infinity frac((zeta-a)^j,(z-a)^(j+1)). $
  Both geometric series converge uniformly on their respective contours. The second contributes precisely the negative powers of $z-a$.
]

#idea[Laurent expansion][
  On the annulus,
  $ f(z)=sum_(n in ZZ) c_n (z-a)^n, $
  $ c_n=1/(2 pi i) integral_(C_s) frac(f(zeta),(zeta-a)^(n+1)) dif zeta $
  for any $s$ strictly between $r_0$ and $R_0$. The sum means the two separately convergent series of nonnegative and negative powers. The negative-power part is called the principal part.
]

The formula for $c_n$ is independent of $s$ since its integrand is holomorphic between any two admissible circles. Every compact subannulus fits strictly between two such circles. The geometric estimates therefore give absolute and uniform convergence on each compact subannulus. Any other Laurent series converging throughout the annulus also converges uniformly on each such circle, by treating its two parts as power series in $z-a$ and $1/(z-a)$. Uniqueness follows by dividing a Laurent series by $(z-a)^(n+1)$ and integrating termwise around a circle. All monomials integrate to zero except the reciprocal first power.

== A change of annulus changes the coefficients

#worked[One function, three expansions][
  Let $f(z)=1/((z-1)(z-3))$. Then
  $ f(z)=1/2 (1/(z-3)-1/(z-1)). $
  When $abs(z)<1$, both denominators use nonnegative powers of $z$ and give
  $ f(z)=1/2 sum_(n=0)^infinity (1-3^(-n-1))z^n. $
  When $1<abs(z)<3$, the factor with pole at one now uses negative powers, giving
  $ f(z)=-1/2 sum_(n=0)^infinity (z^n/3^(n+1)+1/z^(n+1)). $
  When $abs(z)>3$, both use negative powers and
  $ f(z)=1/2 sum_(n=0)^infinity (3^n-1)/z^(n+1). $
  The coefficient of $1/z$ is zero in the first and last regions and $-1/2$ in the middle one. The singularities on the separating circles prevent moving a contour freely from one region to another.
]

#practice[
+ Expand $1/(z-2)$ in each of the regions $abs(z)<2$ and $abs(z)>2$.
+ Find the Laurent expansion of $e^z/z^3$ about zero and list its entire principal part.
+ For $1<abs(z)<2$ expand $1/((z-1)(z-2))$. Determine the coefficient of $z^(-3)$.
+ If $abs(f)<=M_s$ on $C_s$, prove $abs(c_n)<=M_s s^(-n)$ for all integer $n$. What happens for negative $n$ if $f$ stays bounded near an isolated puncture?
+ A holomorphic function on $1<abs(z)<4$ has a Laurent series with $c_(-1)=0$. Prove it has a single-valued primitive on the annulus by integrating the series.
][
+ For $abs(z)<2$ factor out $-2$ and sum the ratio $z/2$, obtaining $-sum_(n=0)^infinity z^n/2^(n+1)$. For $abs(z)>2$ factor out $z$ and use ratio $2/z$, giving $sum_(n=0)^infinity 2^n/z^(n+1)$.
+ Divide the entire exponential series by $z^3$ to get $sum_(n=0)^infinity z^(n-3)/n!$ for $z!=0$. The three negative terms give $1/z^3+1/z^2+1/(2z)$.
+ The partial fractions are $1/(z-2)-1/(z-1)$. Use nonnegative powers for the first and negative powers for the second, giving $-sum_(n=0)^infinity (z^n/2^(n+1)+1/z^(n+1))$. The coefficient at degree $-3$ is $-1$.
+ The contour length is $2 pi s$ and the integrand magnitude at most $M_s/s^(n+1)$. Including $1/(2 pi)$ gives $M_s s^(-n)$. If $n<0$ and $M_s$ stays bounded as $s$ shrinks to zero, the bound tends to zero, hence $c_n=0$.
+ For all $n!= -1$ take the primitive term $c_n z^(n+1)/(n+1)$. Its magnitude on any compact subannulus is at most four times that of the corresponding series term. The integrated series and its derivative converge locally uniformly, justifying differentiation termwise, for example by integrating the uniformly convergent derivative on small line segments. The omitted reciprocal term has zero coefficient, so the derivative is $f$ everywhere.
]

= Three kinds of isolated singularity

The expressions $(sin z)/z$, $1/z$ and $e^(1/z)$ all fail to give a value at zero as written. The first has a natural finite value, the second grows in magnitude along every approach, and the third can behave quite differently along neighboring paths. The Laurent expansion detects which case occurs.

== Read the principal part

An isolated singularity at $a$ means that $f$ is holomorphic on $0<abs(z-a)<R$ for some $R>0$, with the center omitted. Write the Laurent expansion there. Exactly one of three possibilities holds.

#idea[Classification][
  *Removable.* Every negative-power coefficient vanishes. The Taylor series extends $f$ holomorphically to $a$ by setting $f(a)=c_0$.

  *Pole of order $m$.* The principal part has finitely many nonzero terms, with lowest exponent $-m<0$. Equivalently $f(z)=g(z)/(z-a)^m$ where $g$ is holomorphic near $a$ and $g(a)!=0$.

  *Essential.* Infinitely many negative-power coefficients are nonzero.
]

#worked[Three series at zero][
  The sine series shows $(sin z)/z=1-z^2/3!+dots.c$, so setting the value to one removes the singularity. The quotient $(1-cos z)/z^5$ begins $1/(2z^3)-1/(24z)+dots.c$, giving a pole of order three. Finally
  $ e^(1/z)=sum_(n=0)^infinity frac(1,n! z^n) $
  has infinitely many negative powers, so zero is essential.
]

#plate[
  #image("../art/complex-analysis-essential.svg", width: 96%, alt: "Arrows approach zero from left, right and above. Their images point left between 1 and 0, right beyond 1 and clockwise around the unit circle, respectively.")
][For $e^(1/z)$, the positive real approach gives unbounded values, the negative real approach gives positive values tending to zero, and the positive imaginary approach winds around the unit circle.]

== Test without finding the full series

If $abs(f)<=M$ near an isolated puncture, the Laurent estimate on a small circle gives $abs(c_(-k))<=M s^k$ for $k>=1$. Letting $s$ decrease to zero kills the whole principal part. This proves the removable singularity theorem. Conversely a holomorphic extension is bounded near the center by continuity.

At a pole $abs(f(z))$ tends to infinity since $g(a)!=0$ in the factored form. Conversely, if $abs(f(z))->infinity$, then $1/f$ exists on a smaller punctured disk and tends to zero. It extends holomorphically with a zero of finite order, since it is nonzero off the center. Inverting that factorization gives a pole of $f$.

#worked[Essential singularities have dense nearby values][
  Suppose that on some punctured neighborhood of an essential singularity the values of $f$ miss an open disk $D(w,r)$. Then
  $ h(z)=1/(f(z)-w) $
  is bounded there by $1/r$. It extends holomorphically across the center. If $h(a)!=0$, then $f=w+1/h$ extends too. If $h(a)=0$, the zero has finite order since $h$ is nonzero on the punctured neighborhood. This makes $f$ have a pole. Both alternatives contradict the classification. Hence the image of every punctured neighborhood meets every open disk in $CC$.
]

This is the Casorati–Weierstrass theorem. Density permits a value to be missed. For instance $e^(1/z)$ never equals zero. We can describe the nonzero values in this example explicitly. Given $w!=0$, choose a logarithm $b$ of $w$. For all integers $k$ with $b+2 pi i k!=0$, put $z_k=1/(b+2 pi i k)$. Then $e^(1/z_k)=w$ and $z_k->0$ as $k->infinity$. Thus every nonzero value occurs infinitely often near the essential singularity.

A point where other singularities accumulate needs separate treatment because an isolated punctured disk may not exist.

#practice[
+ Classify the singularity of $(e^z-1-z)/z^2$ at zero and find the extended value if possible.
+ Determine the orders of the poles of $(z^2-1)/((z-1)^3(z+2))$. Find the leading Laurent coefficient at each pole.
+ If $f$ is holomorphic on a punctured disk about $a$ and $abs(f(z))<=5/abs(z-a)^3$ there, prove the singularity is removable or a pole of order at most three.
+ Explain why zero is not an isolated singularity of $1/sin(1/z)$ and describe a sequence of poles approaching it.
+ Classify the behavior of a polynomial of degree $d>=1$ and of $e^z$ at infinity, defining the type there to be the type of $f(1/w)$ at $w=0$.
][
+ The exponential series starts $1+z+z^2/2+dots.c$ Subtracting and dividing yields $1/2+z/6+dots.c$ The singularity is removable with value $1/2$.
+ Cancel one factor $z-1$. At one the pole has order two, with leading coefficient $(1+1)/(1+2)=2/3$. At $-2$ the pole is simple, with coefficient $(-2+1)/(-2-1)^2=-1/9$.
+ The function $(z-a)^3 f(z)$ is bounded by five near the puncture and hence extends holomorphically. Its Taylor series divided by $(z-a)^3$ has no powers below $-3$, proving the assertion.
+ The points $z_n=1/(n pi)$ for positive integers $n$ give zeros of $sin(1/z)$. The derivative there is $-cos(n pi)/z_n^2!=0$, so the reciprocal function has simple poles there. Since $z_n->0$, every punctured disk about zero contains poles.
+ A polynomial gives finitely many powers of $1/w$ with most negative exponent $-d$ and a nonzero coefficient, hence a pole of order $d$ at infinity. The function $e^(1/w)$ has infinitely many negative powers, making infinity essential for $e^z$.
]

= A single coefficient controls the loop

If a Laurent expansion contains infinitely many terms, which of them change a contour integral? On a small circle every integer power has a primitive except the reciprocal first power. Its coefficient alone survives. This local calculation can be added across a much larger region.

== The residue theorem

The residue of $f$ at an isolated singularity $a$, written $"Res"(f,a)$, is the Laurent coefficient $c_(-1)$ about $a$. A sufficiently small counterclockwise circle $C_a$ therefore satisfies
$ integral_(C_a) f(z) dif z=2 pi i "Res"(f,a). $
The equality is immediate from the Laurent coefficient formula.

#plate[
  #image("../art/complex-analysis-poles.svg", width: 96%, alt: "A large counterclockwise contour surrounds three circles centered on a, b and c. A fourth marked point d lies beyond the upper right edge.")
][The three interior singularities contribute. The point outside the large curve makes no contribution. All small circles shown here run counterclockwise.]

#worked[Add the local integrals][
  Let $C$ be a positively oriented simple closed contour enclosing a region of the kind used for the boundary identity. Assume $f$ is holomorphic on a neighborhood of the closed region except at finitely many isolated singularities $a_1,dots.c,a_m$ strictly inside. Choose disjoint small disks around them, contained inside $C$.

  Apply the boundary identity to the remaining region. Inner circles run clockwise in its oriented boundary. Moving their integrals to the right and using the local formula gives
  $ integral_C f(z) dif z=2 pi i sum_(j=1)^m "Res"(f,a_j). $
  Essential singularities as well as poles are allowed. A singularity on the contour itself is outside these hypotheses.
]

== Compute without expanding every term

#idea[Two useful formulas][
  If $f=p/q$ with $p,q$ holomorphic near $a$, $q(a)=0$ and $q'(a)!=0$, then
  $ "Res"(f,a)=frac(p(a),q'(a)). $
  Indeed $q(z)=(z-a)h(z)$ with $h(a)=q'(a)$, so the residue is the constant coefficient of $p/h$. It can vanish if cancellation removes the singularity.

  If $f=g(z)/(z-a)^m$ with $g$ holomorphic near $a$ and $m>=1$, then
  $ "Res"(f,a)=frac(g^((m-1))(a),(m-1)!). $
  Divide the Taylor series of $g$ by $(z-a)^m$. Only degree $m-1$ produces exponent $-1$.
]

#worked[Account for a double pole and a simple pole][
  Integrate $f(z)=e^z/(z^2(z-1))$ counterclockwise on $abs(z)=2$. At one the residue is $e$. At zero differentiate $g(z)=e^z/(z-1)$. We find
  $ g'(z)=e^z/(z-1)-e^z/(z-1)^2, quad g'(0)=-2. $
  Thus the integral equals $2 pi i(e-2)$. Replacing the radius by $1/2$ leaves just the double pole and gives $-4 pi i$.
]

A vanishing residue says nothing by itself about removability. The function $1/z^2$ has a double pole but a single-valued primitive $-1/z$ off zero. For an essential singularity inspect the relevant series. At zero, $e^(1/z)$ has residue one, while $e^(1/z^2)$ has none of the odd negative powers and has residue zero.

== A calculation at infinity

#worked[Sum finite residues in one step][
  For a rational function $f$ expand $f(z)$ in powers of $1/z$ on an exterior region beyond all finite poles, allowing finitely many positive powers of $z$. Its coefficient of $1/z$ equals the sum of all finite residues. Indeed the same large positive circle integral computes both quantities after division by $2 pi i$.

  Take $f(z)=(3z^4+2)/(z^5-z+7)$. Factoring out the leading powers gives
  $ f(z)=1/z frac(3+2/z^4,1-1/z^4+7/z^5). $
  The second factor has constant term three as a power series in $1/z$, giving total finite residue three without locating a single pole. The residue at infinity is defined as the negative of this exterior $1/z$ coefficient.
]

#practice[
+ Compute the residue at zero of $(sin z)/z^4$. What is its pole order?
+ Evaluate $integral_C z/(z^2+1) dif z$ counterclockwise on $abs(z)=3$. Verify by a Laurent expansion valid outside the unit disk.
+ Evaluate $integral_C e^(1/z) z^2 dif z$ around a counterclockwise circle centered at zero.
+ Find the residue of $1/(z^2(z-2)^2)$ at each pole and explain why a simple closed contour enclosing both has integral zero.
+ Suppose $p,q$ are polynomials with $q$ nonzero and $deg q>=deg p+2$. Prove that the sum of the residues of $p/q$ at all its finite poles is zero. Assume $p$ is nonzero.
][
+ The terms are $1/z^3-1/(6z)+dots.c$, so the residue is $-1/6$ and the pole order is three.
+ The simple poles are $i,-i$, each with residue $a/(2a)=1/2$. Their sum gives integral $2 pi i$. For $abs(z)>1$ expand $z^(-1)/(1+z^(-2))=z^(-1)-z^(-3)+dots.c$ The reciprocal coefficient is one, agreeing with the contour calculation.
+ The exponential term $1/(3! z^3)$ becomes $1/(6z)$ after multiplication by $z^2$. No other term contributes, so the integral is $2 pi i/6=pi i/3$.
+ At zero the derivative of $(z-2)^(-2)$ is $-2(z-2)^(-3)$, giving $1/4$. At two the derivative of $z^(-2)$ is $-2z^(-3)$, giving $-1/4$. The residues cancel, so a positive simple contour enclosing both gives zero.
+ On a large circle the numerator is at most a constant times $R^(deg p)$, while the denominator is at least a positive constant times $R^(deg q)$ by dominance of its leading term. Thus the integrand is bounded by $C/R^2$. The integral is at most $2 pi C/R$ in magnitude, tending to zero. Beyond all poles the integral is the same constant $2 pi i$ times their residue sum, so that sum is zero.
]

= Real integrals from complex paths

To evaluate an integral on a real interval, attach a path that returns to the starting point. The residue theorem determines the sum over the resulting loop. We must then evaluate or bound every additional piece. The choice of path can be as important as the choice of function.

== An upper semicircle

#worked[A cosine integral][
  For $a>0$ integrate $f(z)=e^(i a z)/(1+z^2)$ along $[-R,R]$, then on the upper semicircle back to $-R$, with $R>1$. The only enclosed pole is $i$, of residue $e^(-a)/(2i)$. The whole integral is $pi e^(-a)$.

  For $z=x+i y$ in the closed upper half-plane, $abs(e^(i a z))=e^(-a y)<=1$. On the large arc $abs(1+z^2)>=R^2-1$. Its integral has magnitude at most $pi R/(R^2-1)$, tending to zero. The real-axis integral converges absolutely by comparison with $1/(1+x^2)$. Letting $R$ grow and taking real parts yields
  $ integral_(-infinity)^infinity frac(cos(a x),1+x^2) dif x=pi e^(-a). $
  Using the complex exponential gave decay on the upper arc. A complex cosine contains a second exponential that grows there.
]

== A pole on the real axis

Consider $e^(i z)/z$. The integrand has a pole at zero, so we cannot integrate straight through zero and appeal to the residue theorem. Replace the missing interval $[-epsilon,epsilon]$ with the small upper semicircle traversed clockwise. Close the path by a large upper semicircle. No singularities remain inside.

#plate[
  #image("../art/complex-analysis-semicircle.svg", width: 96%, alt: "Two rightward real segments flank a clockwise upper arc of radius epsilon. A large upper arc returns from R to minus R counterclockwise.")
][The detour excludes zero from the shaded region. On the small arc the argument decreases from $pi$ to zero, giving a negative sign.]

#worked[The sine integral][
  On the small arc $e^(i z)/z=1/z+h(z)$ where $h$ extends holomorphically to zero. The integral of $1/z$ is $-i pi$, and the integral of $h$ tends to zero by boundedness and shrinking length.

  On the large arc $z=R e^(i theta)$, bounding the exponential by one alone would leave a constant bound. Keep its angular dependence. The magnitude of the integral is at most
  $ integral_0^pi e^(-R sin theta) dif theta $
  $ <=2 integral_0^(pi/2) e^(-2R theta/pi) dif theta<=pi/R, $
  using symmetry and the chord bound $sin theta>=2theta/pi$ on $[0,pi/2]$.

  The whole contour integral is zero. The two real segments sum to $2i integral_epsilon^R (sin x)/x dif x$, because the cosine quotient is odd and the sine quotient is even. First let $epsilon$ decrease to zero, where the sine quotient tends to one. Then let $R$ grow. We find
  $ integral_0^infinity (sin x)/x dif x=pi/2. $
]

This reasoning only paired the symmetric real segments before taking the limit. The real part $(cos x)/x$ has a divergent one-sided integral near zero. Its symmetric cancellation is an example of a Cauchy principal value, which must be distinguished from an ordinary improper integral.

== A contour already hidden in the variable

#worked[A trigonometric integral][
  For $a>1$ let $z=e^(i theta)$ as $theta$ increases from zero to $2 pi$. Then $cos theta=(z+1/z)/2$ and $dif theta=(dif z)/(i z)$. Hence
  $ integral_0^(2 pi) frac(1,a+cos theta) dif theta $
  $ =2/i integral_(abs(z)=1) frac(1,z^2+2a z+1) dif z. $
  The roots are $-a plus.minus sqrt(a^2-1)$, with product one. Only $r=-a+sqrt(a^2-1)$ lies inside the circle since its absolute value is $1/(a+sqrt(a^2-1))<1$. The reciprocal quadratic has residue $1/(2r+2a)=1/(2sqrt(a^2-1))$ there. Multiplying by $2/i$ and $2 pi i$ gives $2 pi/sqrt(a^2-1)$.
]

#practice[
+ For $b>0$, evaluate $integral_RR 1/(x^2+b^2) dif x$ using an upper semicircle. Supply the bound on its arc.
+ Extend the cosine integral in the lesson to all real $a$, including zero. Evaluate the corresponding sine integral.
+ Use the sine integral to determine $integral_0^infinity (sin(b x))/x dif x$ for positive, negative and zero $b$.
+ Evaluate $integral_0^(2 pi) 1/(5+3 cos theta) dif theta$ by scaling the trigonometric example.
+ Compute $integral_RR 1/(1+x^4) dif x$ using the two upper half-plane roots of $z^4=-1$. Justify the disappearance of the large arc.
][
+ The pole at $i b$ has residue $1/(2i b)$. The arc integral for $R>b$ is bounded by $pi R/(R^2-b^2)$, tending to zero. Multiplying the residue by $2 pi i$ gives $pi/b$.
+ At zero use the first answer with $b=1$. Even dependence on $a$ in cosine gives $pi e^(-abs(a))$ for all real $a$. The sine integral over the full line is zero by oddness in $x$ and absolute convergence.
+ For $b>0$ substitute $u=b x$. The factors of $b$ cancel, giving $pi/2$. For $b<0$, oddness of sine in $b$ gives $-pi/2$. For $b=0$ the integrand vanishes.
+ Factor out three and use $a=5/3>1$. This gives $2 pi/(3sqrt(25/9-1))=pi/2$.
+ The upper roots are $r=e^(i pi/4)$ and $s=e^(3i pi/4)$. Each residue is $1/(4z^3)=-z/4$ at the corresponding root because $z^4=-1$. Their sum is $-(r+s)/4=-i sqrt(2)/4$. The arc bound $pi R/(R^4-1)$ tends to zero, so the integral is $2 pi i$ times the sum, namely $pi/sqrt(2)$.
]

= Count roots by following a curve

A high-degree polynomial may resist explicit solution. Yet the path traced by its values around a circle can count all its zeros inside. The key is to integrate the derivative of a local logarithm.

== The argument principle

A meromorphic function on a domain is holomorphic except at isolated poles, with no accumulation of poles inside the domain. Let $f$ be meromorphic on a neighborhood of a closed region with positive simple boundary $C$ of the type used for residues. Suppose $f$ has no zeros or poles on $C$ and is not identically zero in the region. Only finitely many zeros and poles occur inside by compactness, isolation and the absence of zeros near a pole.

#worked[The logarithmic derivative counts multiplicities][
  Near a zero of order $m$, write $f(z)=(z-a)^m g(z)$ with $g$ holomorphic and nonvanishing nearby. Then
  $ frac(f'(z),f(z))=m/(z-a)+frac(g'(z),g(z)). $
  At a pole of order $m$ the same calculation gives $-m$ in place of $m$. Therefore the residues of $f'/f$ are the signed orders. If $Z$ and $P$ are the numbers of zeros and poles counted with multiplicity,
  $ 1/(2 pi i) integral_C frac(f'(z),f(z)) dif z=Z-P. $
  Parametrizing $C$ shows that the left side is exactly the winding number of the image loop $f∘C$ about zero.
]

This explains how the argument can change by a multiple of $2 pi$ even though the initial and final function values agree. A continuous angle along the loop records all the turns. Taking a principal argument only at the two endpoints loses them.

== Perturb a known count

#idea[Rouché's theorem][
  Let $p,q$ be holomorphic on a neighborhood of the closed region and suppose $abs(q(z))<abs(p(z))$ on the boundary. Then $p$ and $p+q$ have the same number of zeros inside, counted with multiplicity.
]

Indeed $p+t q$ cannot vanish on the boundary for $0<=t<=1$ since $abs(p+t q)>=abs(p)-abs(q)>0$. The image loops form a homotopy in the punctured plane. Their winding numbers agree by homotopy invariance applied to $1/w$. The argument principle now gives the same zero count, as there are no poles.

#plate[
  #image("../art/complex-analysis-rouche.svg", width: 96%, alt: "The circle traced by 3z squared deforms to two overlapping turns enclosing zero. The deformed path has three inward bends.")
][Images of the unit circle. The first loop goes around zero twice. Adding $z^5+1/2$ changes the shape, but the deformation cannot cross zero.]

#worked[Separate a cluster of roots][
  Take $F(z)=z^5+3z^2+1/2$. On $abs(z)=1$,
  $ abs(z^5+1/2)<=3/2<3=abs(3z^2). $
  Exactly two zeros lie in the unit disk. On $abs(z)=2$, $abs(3z^2+1/2)<=12.5<32=abs(z^5)$, so all five zeros lie inside radius two. The intervening annulus contains three zeros counted with multiplicity. Strict inequalities rule out zeros on either circle.
]

== A geometric consequence

A nonconstant holomorphic function on a domain maps open subsets to open subsets. Fix $a$ in such a subset. Pick a small closed disk about $a$ inside the subset on which $f(z)-f(a)$ has no other zeros. Its modulus on the boundary has positive minimum $m$. For $abs(w-f(a))<m$ the function $f(z)-w$ differs from $f(z)-f(a)$ by a smaller constant on the boundary. Rouché gives at least one zero inside. Thus the image contains the disk $D(f(a),m)$. This proves the open mapping theorem.

#worked[Local inversion at a simple point][
  Suppose $f'(a)!=0$. The factorization of $f(z)-f(a)$ at $a$ now has order one. On a sufficiently small disk as above, every $w$ close to $f(a)$ therefore has exactly one preimage in the disk, counted with multiplicity. Select that preimage $z=g(w)$. The open mapping theorem makes this inverse continuous since images of open neighborhoods of the selected preimages are open.

  At $w_0=f(a)$,
  $ frac(g(w)-g(w_0),w-w_0)=frac(z-a,f(z)-f(a))->frac(1,f'(a)). $
  The same argument applies to each nearby $w$, since its unique preimage has multiplicity one. Hence the inverse is holomorphic on a neighborhood of $f(a)$.
]

#practice[
+ Count the zeros of $z^4-5z+1$ in the unit disk, with multiplicity.
+ Find the winding number about zero of the image of $abs(z)=2$ traversed counterclockwise under $(z-1)^3/(z+i)^2$.
+ Show that $z^7+2z^3+10$ has no zero in $abs(z)<=1$ and all seven inside $abs(z)<2$.
+ Why does comparing $z$ and $-1$ on the unit circle require care? Give a family showing the count can change if the inequality is weakened to allow equality.
+ Let $p$ be a polynomial with a zero $a$ of multiplicity $m$ and no other zero in a closed disk centered at $a$. Prove that all sufficiently small changes in its coefficients, at fixed degree, leave exactly $m$ roots inside that disk.
][
+ On the circle $abs(z^4+1)<=2<5=abs(-5z)$. The dominant term has one simple zero at zero. Rouché gives one zero in the disk.
+ There is a triple zero at one and a double pole at $-i$, both strictly inside. The argument principle gives winding number $3-2=1$.
+ For $abs(z)<=1$ the variable terms have combined magnitude at most three, below ten. On radius two the term $z^7$ has magnitude 128 while the other two have combined magnitude at most $16+10=26$. Rouché gives seven inside.
+ On $abs(z)=1$ the magnitudes of $z$ and $-1$ are equal. In $z-t$ the single zero moves from inside to the boundary at $t=1$ and outside for $t>1$. Even at $t=1$ the strict interior count differs from that of $z$.
+ Let $delta$ be the positive minimum of $abs(p)$ on the circle and $B$ the largest $abs(z)$ there. If the degree is $d$ and each coefficient changes by at most $eta$, the boundary perturbation is at most $eta sum_(j=0)^d B^j$. Choose $eta$ so this is strictly below $delta$. Rouché preserves the zero count $m$.
]

= Continuing a local formula

Start with the power series $1+z+z^2+dots.c$ near zero. Its terms do not even tend to zero at $z=-2$. Yet the function it defines locally extends to a neighborhood of $-2$ with the perfectly ordinary value $1/3$. How can a formula travel farther than its own series?

== Extensions and overlaps

If $U$ is a domain contained in a larger domain $V$, an analytic extension of a holomorphic $f$ on $U$ is a holomorphic $F$ on $V$ that agrees with $f$ on $U$. The identity theorem gives uniqueness when such an extension exists. For the geometric series the function $1/(1-z)$ extends the sum to $CC without {1}$.

A local formula can also be continued through a chain of overlapping disks. Choose a holomorphic function on each disk that agrees with the preceding one on their overlap. When two disks meet, their intersection is convex, so equality near one point of the overlap implies equality throughout it. The next function is unique if it exists.

#worked[Use a new center][
  Near $z=-1/2$ the geometric sum equals
  $ 1/(1-z)=2/3 sum_(n=0)^infinity ((z+1/2)/(3/2))^n. $
  The new radius is $3/2$, reaching leftward as far as $-2$ on the boundary. Recenter again at $-1$. The expansion
  $ 1/(1-z)=1/2 sum_(n=0)^infinity ((z+1)/2)^n $
  now converges at $-2$ and sums to $1/3$. Each step used a point strictly inside the preceding disk. No summation at a divergent input was needed.
]

The word analytic in this construction means locally given by a convergent power series. One power series need not cover the whole region on which the continued function exists.

== Two routes to the same point

#plate[
  #image("../art/complex-analysis-continuation.svg", width: 95%, alt: "Overlapping disks follow the upper and lower semicircles from 1 to minus 1, accumulating opposite changes of argument, pi and minus pi.")
][Start with a logarithm near one. The two chains of disks avoid zero and end at the same point. Their final logarithm values differ.]

#worked[Continue a logarithm along a path][
  Near one select the branch with $L(1)=0$. Every small disk avoiding zero admits a logarithm. Adjust each by a multiple of $2 pi i$ to agree with the previous choice at one point of overlap. The difference is then constant zero throughout the overlap.

  Along the upper semicircle $z=e^(i t)$, $0<=t<=pi$, the continuous logarithm is $i t$ and the endpoint value is $i pi$. Along the lower semicircle parameterized by $e^(-i t)$ it is $-i t$, ending at $-i pi$. Both final functions are analytic logarithms near $-1$. They disagree there because the route has changed.
]

There is no conflict with the identity theorem. The two continuations do not define single-valued holomorphic functions agreeing near one on a common connected region that also contains both routes. Along any one route, matching on overlaps fixes each next local function.

== Build a function by taking limits

A sequence of holomorphic functions converging uniformly on each compact subset of a domain has a holomorphic limit. Indeed the limit is continuous by local uniform convergence. On the boundary of any triangle whose closure lies in the domain, the length estimate permits passing the limit through the integral. Every such integral is zero, so Morera's theorem gives holomorphicity. On each smaller closed disk, Cauchy's derivative formula also bounds derivative errors by a constant times the uniform error on a surrounding circle.

#worked[An analytic sum with infinitely many poles][
  Consider $sum_(k=1)^infinity 1/(z+k)^2$ away from the negative integers. On any compact subset of that domain let $abs(z)<=R$. For $k>2R$ we have $abs(z+k)>=k/2$, so the tail is bounded by a convergent sum of $4/k^2$. Local uniform convergence proves holomorphicity. Near any excluded point $-m$, removing its single summand leaves a series holomorphic on a disk of radius $1/2$ by the same argument. Thus the original sum has a double pole there.
]

#practice[
+ Find the Taylor expansion of $1/(1-z)$ about $a=-3$ and give its exact radius.
+ Continue the logarithm with $L(1)=0$ along $gamma(t)=e^(5i t)$ for $0<=t<=pi$. Find its final value and that of the continued square root starting at one.
+ A branch of $z^(1/3)$ starts with value one at one. How many positive circuits around zero are required to return to its starting value?
+ If $f_j->f$ uniformly on compact subsets and each $f_j$ is holomorphic, prove $f'_j->f'$ uniformly on the disk $abs(z-a)<=r$ when $abs(z-a)<=R$ lies in the domain and $0<r<R$.
+ Suppose a holomorphic function near zero agrees with $sum_(n=0)^infinity z^(2n)$. Can it extend holomorphically to a connected open set containing zero and one? Prove your conclusion.
][
+ Write $1-z=4-(z+3)$. The expansion is $sum_(n=0)^infinity (z+3)^n/4^(n+1)$ with radius four, the distance to the pole at one.
+ Along the path the logarithm is $5i t$, ending at $5 pi i$. The continued square root is its half-exponential, with endpoint $e^(5 pi i/2)=i$.
+ Each positive circuit adds $2 pi i$ to a continued logarithm. Dividing by three and exponentiating multiplies the value by $e^(2 pi i/3)$. Its first positive power equal to one is the third.
+ For each $z$ in the smaller disk the circle centered at $z$ of radius $R-r$ lies in the larger closed disk. Cauchy's estimate applied to $f_j-f$ gives $abs(f'_j (z)-f'(z))<=max_(abs(w-a)<=R) abs(f_j (w)-f(w))/(R-r)$. The right side tends to zero independently of $z$.
+ Near zero the sum equals $1/(1-z^2)$. An extension $F$ would satisfy $(1-z^2)F(z)=1$ on the entire connected set by the identity theorem. Substitution of one would give $0=1$, impossible.
]

= A boundary held at two temperatures

The upper half-plane $y>0$ has a boundary segment $-1<x<1$ held at temperature one. The rest of the real axis has temperature zero. In a steady model, seek a bounded harmonic function with these limiting values at every boundary point except the two switches. How much of the hot segment can a point high above it feel?

== Make the interval into a ray

Use $T(z)=(z-1)/(z+1)$. A direct calculation gives
$ "Im" T(z)=frac(2y,abs(z+1)^2)>0 $
for $y>0$. The real segment $(-1,1)$ maps to the negative real ray and both outer pieces map to the positive ray. In the upper half-plane an angle between zero and $pi$ distinguishes these two limiting directions.

#plate[
  #image("../art/complex-analysis-interval.svg", width: 96%, alt: "Segments from z to minus 1 and 1 bound angle theta. Their image angle lies between the positive real axis and the ray from zero through T of z.")
][The angle subtended by the segment at $z$ becomes the argument of $T(z)$. Approaching the segment makes this angle tend to $pi$.]

#worked[Construct a bounded solution][
  The function $"Log"(T(z))$ is holomorphic in the upper half-plane since $T(z)$ stays there. Its imaginary part is harmonic, so set
  $ u(z)=1/pi "Arg"((z-1)/(z+1)). $
  This lies strictly between zero and one. When $z$ approaches an interior point of the hot interval from above, $T(z)$ approaches a negative real number from above. Its argument tends to $pi$. At a point of either cold piece the argument tends to zero. This proves the required limiting values.
]

Since $T$ is a quotient of the two vectors from the endpoints to $z$, its argument is the angle between them, with the order chosen to put the result in $(0,pi)$. Reversing both vectors preserves that angle. Thus $u$ is the angle under which the hot segment is seen, divided by $pi$.

#worked[Read heights along the symmetry axis][
  At $z=i y$ the segment subtends twice the angle made by a ray to one endpoint with the vertical. Hence
  $ u(i y)=2/pi arctan(1/y). $
  The value at $i$ is $1/2$. As $y->infinity$, $frac(arctan(1/y),1/y)->1$, so the product $y u(i y)$ tends to $2/pi$. The temperature decreases like the reciprocal of height.
]

== Why boundedness fixes the answer

Map the upper half-plane to the unit disk by $w=(z-i)/(z+i)$. The difference of any two bounded solutions becomes a bounded harmonic function $h$ on the disk by the change-of-variable result. It has boundary limits zero except at the finite set $E$ of images of $-1,1$ and the point one corresponding to infinity. No particular limit is assumed at these exceptions.

Define
$ B(w)=sum_(a in E) ln(2/abs(w-a)). $
Each summand is positive and harmonic in the disk, and $B$ tends to infinity near each exceptional point. For $epsilon>0$ consider $h-epsilon B$. It is nonpositive near the exceptions by boundedness of $h$. On the rest of the boundary its limiting value is nonpositive.

Remove sufficiently small disks around each exceptional point. On the resulting closed region the function extends continuously with nonpositive boundary values. A real harmonic function has its maximum on the boundary. Indeed adding $delta abs(w)^2$ for $delta>0$ makes the Laplacian strictly positive, impossible at an interior maximum, and one can then let $delta$ decrease to zero. Thus $h<=epsilon B$ throughout the truncated region and near each removed point as well. Sending $epsilon$ to zero and repeating for $-h$ gives $h=0$.

This use of the barrier depends on the order of the limits. For each fixed $epsilon$ we first remove small neighborhoods where $epsilon B$ already exceeds the bound on $abs(h)$. Their radii may depend on $epsilon$. Only after obtaining the inequality at every interior point do we fix one such point $w$ and send $epsilon$ to zero, using the finite number $B(w)$.

#worked[Superpose two heated strips][
  Suppose the boundary is hot on $(-3,-1)$ and $(1,3)$, and zero elsewhere except at the four endpoints. Translate the single-strip solution to get $u(z+2)+u(z-2)$. It is bounded and harmonic, with precisely the requested limits. The uniqueness proof applies with four finite switches and infinity.

  At $z=i$ each strip subtends the angle $arctan 3-arctan 1$ by symmetry. The total temperature is
  $ 2/pi (arctan 3-pi/4)=2/pi arctan(1/2). $
  The difference formula for tangent gives the last equality since both angles in that comparison lie between zero and $pi/2$.
]

#practice[
+ Evaluate $u(i sqrt(3))$ and $u(i/sqrt(3))$ exactly.
+ Prove that the level curve $u=1/2$ in the upper half-plane is the unit semicircle.
+ Replace the hot interval by $(a,b)$ with $a<b$ and give a formula for the bounded solution. Verify the sign of the relevant imaginary part.
+ What values does the solution approach as $z=1+r e^(i phi)$ tends to one with fixed $0<phi<pi$? Explain why the endpoint had to be excluded.
+ Remove the boundedness condition. Construct infinitely many harmonic functions satisfying the same prescribed boundary limits and explain which uniqueness step fails.
][
+ The symmetry formula gives $(2/pi)arctan(1/sqrt(3))=1/3$ and $(2/pi)arctan(sqrt(3))=2/3$.
+ The argument equals $pi/2$ exactly when the real part of $T$ vanishes, since its imaginary part is positive. Multiplication by $overline(z)+1$ in numerator and denominator gives $"Re" T=(abs(z)^2-1)/abs(z+1)^2$. Thus $abs(z)=1$ with $y>0$.
+ Use $u(z)=(1/pi)"Arg"((z-b)/(z-a))$. The imaginary part of the quotient is $(b-a)y/abs(z-a)^2>0$. Its limiting real value is negative inside the interval and positive outside, giving the required boundary values.
+ Here $T(z)=r e^(i phi)/(2+r e^(i phi))$. The denominator approaches the positive number two, so the limiting argument is $phi$, and $u$ tends to $phi/pi$. Different rays give different limits at the endpoint.
+ Add $C y$ for any real constant $C$ to the bounded solution. This linear term is harmonic and has zero limit at each finite boundary point. For $C!=0$ the difference is unbounded near infinity, so the logarithmic barrier in the disk need not dominate it near the corresponding exceptional point.
]

= Count a row of tiles from its poles

A row of length $n$ is tiled by pieces of lengths one and three, with no gaps or overlaps. Pieces of the same length are indistinguishable. How many layouts are there for length 50? We will encode every count in one analytic function and recover the exact integer by rounding a contribution from one pole.

== Convert the first choice into an equation

Let $A_n$ count the layouts. The empty row has one layout, and $A_1=A_2=1$. For $n>=3$ the first piece leaves a row of length $n-1$ or $n-3$, with the alternatives disjoint. Thus
$ A_n=A_(n-1)+A_(n-3). $
For example $A_3=2$, $A_4=3$, $A_5=4$.

#plate[
  #image("../art/complex-analysis-tilings.svg", width: 95%, alt: "A row fits five singles or a triple among two singles in three orders. Two nonreal poles sit outside the unit circle, one above and one below the real axis.")
][The four layouts of length five and the three poles of the generating function. Only the positive real pole lies inside the unit circle.]

Define $F(z)=sum_(n=0)^infinity A_n z^n$. Induction in the recurrence gives $A_n<=2^n$, so the series converges for $abs(z)<1/2$. Multiplying by $1-z-z^3$ there cancels every nonconstant coefficient, giving
$ F(z)=1/(1-z-z^3). $
The quotient supplies a meromorphic continuation. Write $q(z)=1-z-z^3$.

== Locate the three poles

On the real line $q'(x)=-1-3x^2<0$. The values at $2/3$ and $7/10$ have opposite signs. There is exactly one real root $r$, with $2/3<r<7/10$. The remaining roots form a nonreal conjugate pair $beta,overline(beta)$ since the coefficients are real. These roots are all distinct. The real root is simple and the other two are different from one another.

The product of the three roots of the monic polynomial $z^3+z-1$ is one. Hence
$ abs(beta)^2=1/r>10/7. $
In particular $abs(beta)>1$. The nonreal poles will yield decaying contributions as the row grows.

#worked[Recover the coefficient by a large circle][
  For $n>=0$ consider $H_n (z)=1/(z^(n+1)q(z))$. Its residue at zero is $A_n$ by the original power series. Its residue at any root $s$ of $q$ is
  $ frac(1,s^(n+1) q'(s))=-frac(1,s^(n+1)(1+3s^2)). $
  On a sufficiently large circle the magnitude of $H_n$ is bounded by a constant times $R^(-n-4)$. The length estimate makes its integral tend to zero. Thus the sum of all finite residues is zero and
  $ A_n=sum_(s in {r,beta,overline(beta)}) frac(1,s^(n+1)(1+3s^2)). $
]

== Bound the smaller terms

Write $B_n=1/(r^(n+1)(1+3r^2))$, the contribution of the real root. Since $abs(1+3beta^2)>=3abs(beta)^2-1$, we have
$ abs(A_n-B_n)<=frac(2,abs(beta)^(n+1)(3abs(beta)^2-1)). $
For $n>=1$ this is strictly below
$ frac(2,(10/7)(30/7-1))=49/115<1/2. $
The unknown $A_n$ is an integer. Hence the nearest integer to $B_n$ equals $A_n$ for every $n>=1$. This bound gives an exact counting rule with a real input defined by a cubic.

#worked[Guard the last rounding decision][
  Small errors in $r$ are magnified by its large negative power. Use the two rational decimals
  $ l=0.682327803828, quad u=0.682327803829. $
  Direct substitution gives $q(l)>0$ and $q(u)<0$. These comparisons use integer arithmetic after clearing $10^36$. For positive $x$ the expression $b(x)=1/(x^51(1+3x^2))$ decreases. Since $l<r<u$, we have
  $ 122106096.99<b(u)<B_50<b(l)<122106097.01. $
  Both outer comparisons can be checked by multiplying the decimals by the positive rational denominators of $b(u)$ and $b(l)$. This entire interval rounds to the same integer, so $A_50=122106097$.
]

#plate[
  #table(columns: 3,
    table.header([Length], [Interval containing $B_n$], [Layouts]),
    [10], [$(27.95,27.96)$], [28],
    [20], [$(1277.99,1278.00)$], [1278],
    [30], [$(58424.99,58425.00)$], [58425],
    [50], [$(122106096.99,122106097.01)$], [122106097],
  )
][The same root bracket works in each row. A contribution can approach an integer from either side.]

The recurrence computes counts using additions alone. The contour method also explains their growth. The ratio of the next count to the present one approaches $1/r$ because the dominant pole lies closer to zero than its two companions.

#practice[
+ Extend the recurrence through $A_10$ by hand. Check the first numerical row of the table independently.
+ Verify both inequalities $2/3<r<7/10$ by exact fractions. Explain why the derivative argument guarantees the bracket contains just one root.
+ Derive an expression for $A_n$ using only a sum of binomial coefficients by fixing the number $k$ of length-three tiles. Evaluate it at $n=7$.
+ Prove rigorously that $A_(n+1)/A_n->1/r$ using the stated error bound.
+ For lengths one and two, let $C_n$ be the number of layouts of length $n$. Find its generating function and use the residue method to obtain an exact expression in the two roots of the denominator.
+ At length 50 suppose we use only $0.6823278038<r<0.6823278039$. Test whether that shorter bracket certifies the same rounding by evaluating the endpoint expressions. Explain how to improve an inconclusive bracket without changing the analytic proof.
+ Choose uniformly among the layouts of a row of length $n$. As $n$ increases, what is the limiting probability that the first tile is long? Find the limiting probability that the first two tiles are both long.
][
+ Starting with $A_3=2,A_4=3,A_5=4$, the next values are $4+2=6$, $6+3=9$, $9+4=13$, $13+6=19$, $19+9=28$. Thus $A_10=28$ as in the table.
+ We have $q(2/3)=1-2/3-8/27=1/27>0$ and $q(7/10)=1-7/10-343/1000=-43/1000<0$. Continuity gives a zero in the interval and $q'<0$ there and everywhere on the real axis gives uniqueness.
+ With $k$ long tiles the number of short tiles is $n-3k$. Among the $n-2k$ tile positions choose $k$ for the long ones. Thus $A_n=sum_(k=0)^floor(n/3) binom(n-2k,k)$. For seven this is $1+5+3=9$.
+ We have $B_n->infinity$ since $0<r<1$. The error $abs(A_n-B_n)<1/2$ gives $A_n/B_n->1$. Then $A_(n+1)/A_n=(A_(n+1)/B_(n+1))(B_(n+1)/B_n)(B_n/A_n)$ tends to $1 dot (1/r) dot 1$.
+ The recurrence $C_n=C_(n-1)+C_(n-2)$ with $C_0=C_1=1$ gives $1/(1-z-z^2)$. The two roots are $s_1=(-1+sqrt(5))/2$, $s_2=(-1-sqrt(5))/2$, both simple. Divide by $z^(n+1)$ as before. The large-circle integral vanishes, while the two nonzero residues are $-1/(s_j^(n+1)(1+2s_j))$. Hence $C_n=sum_(j=1)^2 1/(s_j^(n+1)(1+2s_j))$.
+ The decreasing expression at the upper input lies between $122106096.32$ and $122106096.34$. At the lower input it lies between $122106097.25$ and $122106097.27$. This interval crosses the half-integer $122106096.5$, so the endpoints round differently. Bisect the input interval, retaining the bracket with opposite signs of $q$, until both output bounds lie strictly within the same rounding interval.
+ For $n>=3$ exactly $A_(n-3)$ layouts begin with a long tile, by deleting that first tile. Thus the probability is $A_(n-3)/A_n$. Write it as the product of three successive backward ratios. Each tends to $r$ by the ratio result, so the limit is $r^3=1-r$. For $n>=6$ the corresponding count with two long tiles is $A_(n-6)$, and six backward ratios give limit $r^6$. These limits follow directly from the counts without assuming the successive tile choices independent.
]
