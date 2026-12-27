#import "../press.typ": *
#show: course.with("differential-geometry", 18, 22, [Can two different bowls turn a freely carried arrow through the same angle?])
#start[You can differentiate vector functions, use the chain rule and Taylor expansion, integrate in two variables and work with inner products, cross products and matrices.][You will read curvature from measurements on a surface, predict geodesics, prove Gauss–Bonnet for triangulated surfaces and design a test to distinguish two bowls.]

= How fast does a tangent turn?

A strip of tape runs along a bowl’s rim. Its direction changes all the way around. A tiny arrow can also travel along the rim while turning as little as possible *within the surface*. Does it come back pointing as it did when it left? We will have to separate the bending of a path in space from the turning a traveler can detect on the bowl.

Start with a simpler separation. You film the same path twice, changing the speed on the second trip. Which part of the recorded acceleration describes the path?

#plate[
  #image("../art/differential-geometry-clocks.svg", width: 99%, alt: "Dots a quarter of a time unit apart follow the upper semicircle from right to left. At half time one traveler is at the top and the accelerating traveler is still to its right.")
][Each trip lasts one time unit. The five marks show equal time steps. Only the first set divides the arc into equal lengths.]

Try a calculation on the unit circle. For $gamma(t)=(cos theta(t),sin theta(t))$ with $theta'>0$, find the velocity, its length and the unit tangent $T$. Use radians throughout.

The chain rule gives $gamma'=theta'(-sin theta,cos theta)$. The pair in parentheses has length 1, so the speed is $theta'$ and this pair is $T$. The two clocks in the drawing agree about $T$ at any given *position*. Their speeds there may differ.

== A clock made from length

We work with smooth functions unless a weaker assumption is specified. Smooth means that derivatives of all orders exist and are continuous. A parametrized curve $gamma:I arrow.r RR^n$ on an interval is *regular* if its velocity never vanishes. Write
$ v(t)=norm(gamma'(t)), quad s(t)=integral_(t_0)^t v(u) d u. $
Here $s$ measures signed arc length from a chosen starting point. Over $[a,b]$ the length is $s(b)-s(a)$. To see why the integral measures length, approximate the curve by successive chords. On a short interval, the chord vector is the integral of the velocity. Replacing that velocity throughout by its initial value changes the chord length by at most the interval width times the greatest change in velocity there. Summing these errors gives a bound tending to zero by uniform continuity on $[a,b]$.

Since $s'=v>0$, the function $s(t)$ increases strictly. Its inverse is smooth in the interior by the inverse function theorem. Write the same path using $s$ and apply the chain rule.

#idea[Differentiate per unit of travel][
  $ d/(d s) = 1/v d/(d t), quad T=(d gamma)/(d s)=gamma'/v. $
  The new velocity has length 1. Differentiating $T dot T=1$ gives $T dot (d T)/(d s)=0$. The change of direction is perpendicular to the direction itself.
]

An increasing smooth change $t=f(u)$ with $f'>0$ multiplies both velocity and speed by $f'$. Their quotient is unchanged. For $f'<0$ the speed acquires the factor $abs(f')$ and the unit tangent reverses.

== Read the signed turn

In the oriented plane write $J(x,y)=(-y,x)$ for the positive quarter turn. There is a unique signed number $k$ with
$ (d T)/(d s)=k J T. $
Positive $k$ means turning left. Locally write $T=(cos alpha,sin alpha)$. Differentiation gives $k=(d alpha)/(d s)$. Angles can be followed continuously along an interval by choosing a nearby representative whenever a calculator jumps by $2pi$. The accumulated turn is $integral k d s$ with its sign.

#worked[Separate two accelerations][
  Differentiate $gamma'=v T$ with respect to $t$ and use $(d s)/(d t)=v$. Then
  $ gamma''=v' T+v^2 k J T. $
  Take the two-dimensional determinant with $gamma'$ first. The parallel term disappears. Since $det(T,J T)=1$,
  $ k=(det(gamma',gamma''))/v^3=(x'y''-y'x'')/((x')^2+(y')^2)^(3/2). $
]

An increasing change of clock preserves $k$ at corresponding parameter values. Reversing travel changes its sign. For $gamma(t)=(t,f(t))$, the numerator is $f''$. The denominator $(1+(f')^2)^(3/2)$ accounts for both the slope of the graph and the conversion from horizontal displacement to length. A second derivative alone gives the signed curvature at a horizontal tangent.

== The circle that agrees to second order

A counterclockwise circle of radius $R$ turns its tangent by one radian every $R$ units of length. Its signed curvature is $1/R$. Reverse the travel for $-1/R$. At a point $P$ of a unit-speed curve, Taylor expansion in the length increment $h$ gives
$ gamma(s+h)=P+h T+1/2 h^2 k J T+O(h^3). $
The remainder has norm bounded by a constant times $abs(h)^3$ for small $h$. A circle with the same position, tangent and signed curvature has the same expansion through the quadratic term. For $k!=0$ this fixes the *osculating circle* uniquely. Its radius is $1/abs(k)$ and its center is $P+(1/k) J T$.

#plate[
  #image("../art/differential-geometry-contact.svg", width: 97%, alt: "The upward parabola y equals x squared over two meets a unit circle at its bottom P. The circle center C lies one unit above P. At the origin Q the cubic crosses its horizontal tangent.")
][At $P$ the parabola and circle agree in position, velocity and acceleration when followed to the right at unit speed. The cubic at $Q$ agrees to that order with a line.]

#block(breakable: false)[
#worked[The amount of contact][
  For $y=x^2/2$ the curvature at zero is 1. The lower branch of the circle centered at $(0,1)$ is
  $ y=1-sqrt(1-x^2)=x^2/2+x^4/8+O(x^6). $
  Symmetry makes the cubic terms vanish as well. For $y=x^3$ the curvature at zero is zero. Every finite circle there would have a nonzero quadratic term in arc length.
]
]

#block(breakable: false)[
#worked[Estimate a bend from three marks][
  A scale drawing shows a smooth plane curve and its unit tangent $T$ at $P$. Mark $Q$ and $R$ on opposite sides of $P$, each at arc distance $h$. How could a ruler estimate the curvature?

  Set $P=gamma(s)$ in the length clock. Expand $gamma(s+h)$ and $gamma(s-h)$ through cubic order. The odd powers cancel on addition, so
  $ Q+R-2P=h^2 k J T+O(h^4). $
  Measure the signed distance from the tangent line to the midpoint of $Q R$, positive to the left of $T$. Call this distance $d$. Taking a dot product with $J T$ gives $2d=h^2 k+O(h^4)$. Hence $k=(2d)/h^2+O(h^2)$.

  Try a counterclockwise unit circle with $h=pi/6$. The midpoint lies $cos h$ from the center, so $d=1-cos h$. The estimate is $(36(2-sqrt(3)))/pi^2 approx 0.977$, close to 1. Equal time steps on the accelerating clock would spoil the symmetry of the two arc lengths.
]
]

#practice[
+ On the unit circle use the second clock, $theta(t)=pi/2 (t+t^2)$ for $0<=t<=1$. Find the speed and both acceleration components at $t=1/2$. How far has the point traveled by then?
+ The same line is traced by $(t^3,0)$ and $(t,0)$. Which parametrization is regular on $RR$? Explain what happens to the length clock at the origin.
+ For $gamma(t)=(3 cos t,2 sin t)$, find the largest and smallest curvatures and the osculating center at $(3,0)$.
+ Find the signed turn along $y=x^2/2$ from $x=-1$ to $x=1$ by integrating $k d s$. Check with the endpoint tangents.
+ A unit-speed plane curve has $k=2$ everywhere. Prove that it lies on one fixed circle. Adapt the argument to $k=0$.
][
+ The angular speed is $theta'=pi/2 (1+2t)$. At half time $v=theta'=pi$ and $v'=pi$. Since $k=1$, the acceleration is $pi T+pi^2 J T$. Integrating the speed from 0 gives the angle swept, $theta(1/2)=(3pi)/8$, also the distance on the unit circle.
+ The second velocity is $(1,0)$ everywhere. The first is $(3t^2,0)$, zero at $t=0$. From zero its signed length is $s=t^3$. Its inverse is the cube root, which has no finite derivative at zero. The underlying line still has a regular description.
+ The determinant is $6(sin^2 t+cos^2 t)=6$, while $v^2=4+5 sin^2 t$. Thus $k$ ranges from $6/27=2/9$ at the ends of the short axis to $6/8=3/4$ at the ends of the long axis. At $(3,0)$ the tangent points up, so the center is $(3-4/3,0)=(5/3,0)$.
+ Here $d s=sqrt(1+x^2) d x$ for increasing $x$. The integral becomes $integral_(-1)^1 1/(1+x^2) d x=pi/2$. The tangent angle increases continuously from $-pi/4$ to $pi/4$.
+ Differentiate $C=gamma+(1/2)J T$ in arc length. Its derivative is $T+J^2 T=0$. The center is constant and the distance to it stays $1/2$. When $k=0$ the unit tangent itself is constant, so integration gives a straight line segment, ray or line according to the parameter interval.
]

= A frame riding a space curve

A climbing track wraps around a cylinder. A side view suggests that it bends alternately one way and the other. Sit on the track and face forward. At every instant the center of the bend points toward the axis. What distinguishes this winding track from a circle?

== Three unit vectors

For a unit-speed curve in $RR^3$ write a subscript $s$ for differentiation by arc length. Put $T=gamma_s$ and $kappa=norm(T_s)$. This *curvature* is nonnegative. On a plane curve it equals the magnitude of the signed curvature from Lesson 1.

Where $kappa>0$ define the *principal normal* $n=T_s/kappa$ and *binormal* $B=T times n$. The three vectors form a positively oriented orthonormal frame. The plane through the point spanned by $T,n$ is the *osculating plane*. Taylor expansion puts both the linear and quadratic parts of the displacement in it.

#plate[
  #image("../art/differential-geometry-frenet.svg", width: 98%, alt: "A helix winds around a vertical axis. At P a radius leads inward. A close view places tangent T and normal n in a shaded plane, with binormal B pointing out of that plane.")
][On the helix, $n$ points horizontally inward. The three arrows are perpendicular in space. Projection to the page changes their apparent angles.]

Each unit vector has derivative perpendicular to itself. We know $T_s=kappa n$. Differentiate $B dot T=0$ to see that $B_s dot T=-B dot kappa n=0$. Thus $B_s$ is along $n$. Define the signed *torsion* by $tau=-B_s dot n$.

Differentiating $n dot T=0$ gives $n_s dot T=-kappa$. Differentiating $n dot B=0$ gives $n_s dot B=tau$. These are all the components required.

#idea[The Frenet–Serret equations][
  On any interval of positive curvature,
  $ T_s=kappa n, quad n_s=-kappa T+tau B, quad B_s=-tau n. $
  Curvature measures turning of the tangent. Torsion records the rotation of the osculating plane about that tangent.
]

#worked[A test for planarity][
  Suppose $tau=0$ on an interval where $kappa>0$. Then $B$ is a fixed vector. The derivative of $gamma dot B$ is $T dot B=0$, so the whole curve lies in a fixed plane perpendicular to $B$.

  Conversely, in a fixed plane both $T$ and $n$ are parallel to the plane, so $B$ is one of two constant unit normals. Continuity prevents switching between them. Hence $tau=0$.
]

At a zero of curvature we cannot divide by $kappa$. The tangent can still exist and vary smoothly there. A plane cubic at its inflection gives an example where the principal normal reverses abruptly.

== Compute without inverting the clock

Use primes for an arbitrary regular parameter $t$, with $v=norm(gamma')$. Since $gamma'=v T$,
$ gamma''=v'T+v^2 kappa n, quad gamma' times gamma''=v^3 kappa B. $
The component of $gamma'''$ along $B$ comes only from differentiating $n$ in the first formula. It is $v^3 kappa tau$. Dotting with the cross product gives $v^6 kappa^2 tau$. Divide by the squared length of that same cross product.

#idea[Two formulas for a recorded trajectory][
  $ kappa=norm(gamma' times gamma'')/norm(gamma')^3, $
  $ tau=((gamma' times gamma'') dot gamma''')/norm(gamma' times gamma'')^2. $
  The first identity extends to zero curvature by the acceleration decomposition. The second requires a nonzero cross product.
]

#block(breakable: false)[
#worked[Pitch and radius][
  Let $gamma(t)=(a cos t,a sin t,b t)$ for $a>0$. The climb in one turn is $2pi b$. With $L=sqrt(a^2+b^2)$, the speed is $L$ and
  $ T=1/L (-a sin t,a cos t,b), quad n=(-cos t,-sin t,0). $
  Indeed $T_s=T'/L=(a/L^2)n$. The cross product gives
  $ B=1/L (b sin t,-b cos t,a). $
  Thus $B_s=-(b/L^2)n$ and
  $ kappa=a/(a^2+b^2), quad tau=b/(a^2+b^2). $
  For $b=0$ these give curvature $1/a$ and zero torsion. Large climbs per turn make the path nearly straight over a short distance.
]
]

#plate[
  #image("../art/differential-geometry-mirror.svg", width: 90%, alt: "Two rising helices are reflected across a vertical plane. The point P lies on opposite sides in the two views. Their arrows mark the same increasing parameter.")
][A reflection preserves all lengths. The scalar triple product in the torsion formula changes sign because the reflection has determinant $-1$.]

Reversing the trip is different from reflecting the track. Replace $t$ by $-t$. The first and third derivatives change sign, the second keeps its sign, and the two minus signs in the triple product cancel. The torsion at a given point is unchanged.

== Can the two functions rebuild the track?

Choose smooth functions $kappa(s)>0$ and $tau(s)$ on an interval and a positively oriented orthonormal starting frame. Place the vectors as columns of a matrix $F$. The three frame equations combine into
$ F_s=F A, quad A=mat(0,-kappa,0; kappa,0,-tau;0,tau,0). $
We use a standard differential equation theorem. A linear system with continuous coefficients on an interval has a unique solution there for each initial value. This applies to the nine entries of $F$.

Does the solution stay a frame? Since $A^T=-A$, differentiating $F F^T$ gives $F(A+A^T)F^T=0$. Thus $F F^T$ stays equal to the identity. The determinant remains $+1$ by continuity, as an orthogonal determinant is always $+1$ or $-1$.

Integrate the first column $T$ from the given initial position. The resulting curve has unit speed and has exactly the prescribed normal, curvature and torsion by the differential equations. Changing the starting frame applies one fixed rotation to the entire solution by uniqueness. Changing the starting point adds a translation. This proves existence and uniqueness up to a rotation and translation for these data.

#practice[
+ A helix in the worked example has $kappa=3/25$ and $tau=-4/25$. Find its radius and signed rise per turn.
+ For $gamma(t)=(t,t^2/2,t^3/6)$ compute curvature and torsion. Do they stay equal?
+ Prove that scaling an entire space curve by $c>0$ divides both curvature and torsion by $c$. What units do the two functions carry?
+ Suppose $tau/kappa=m$ is constant. Differentiate $m T+B$. Deduce that the tangent makes a constant angle with a fixed direction.
+ Where $kappa>0$ let $C=gamma+n/kappa$ be the center of the osculating circle. Find $C_s$ and characterize when the center stays fixed on an interval.
][
+ Adding squares gives $kappa^2+tau^2=1/(a^2+b^2)=1/25$. Hence $a=25 kappa=3$ and $b=25 tau=-4$. The signed rise is $-8pi$ per turn.
+ The velocity is $(1,t,t^2/2)$, with speed $v=1+t^2/2$. Its cross product with $(0,1,t)$ is $(t^2/2,-t,1)$ of length $v$. Dotting with $(0,0,1)$ gives 1. Thus $kappa=v/v^3=1/v^2$ and $tau=1/v^2$ at every $t$.
+ Each derivative at the same $t$ acquires the factor $c$. The cross product scales by $c^2$, the triple product by $c^3$. Curvature acquires $c^2/c^3$ and torsion $c^3/c^4$. Both are measured in inverse length.
+ The derivative is $(m kappa-tau)n=0$. The fixed vector has length $sqrt(1+m^2)$, and its dot product with $T$ is $m$. The cosine of the angle is therefore $m/sqrt(1+m^2)$ throughout.
+ The $T$ terms cancel, leaving $C_s=-(kappa_s/kappa^2)n+(tau/kappa)B$. Since $n$ and $B$ are independent, this vanishes exactly when curvature is constant and torsion zero. The curve then lies in a plane at constant distance from the center, hence on a circle.
]

= A tangent plane from two controls

Two sliders set the position of a cutting tip. A small increase of the first moves the tip in one direction. A small increase of the second moves it in another. What would you test before treating the slider readings as coordinates on the workpiece?

Let $U$ be an open region of the plane and $X:U arrow.r RR^3$ a smooth map. Take $q=(u,v)$ and $p=X(q)$. Partial derivatives $X_u,X_v$ give the two instantaneous motions. For a coordinate path $q(t)$ the chain rule gives
$ (X compose q)'=X_u u'+X_v v'. $
The linear map $d X_q$ sending $(a,b)$ to $a X_u+b X_v$ is the *differential*. It pushes a velocity forward from the parameter plane.

#plate[
  #image("../art/differential-geometry-patch.svg", width: 99%, alt: "A square grid with center q maps to a saddle with center p. The coordinate arrows at q map to the directions of the two straight grid lines through p.")
][The map $X(u,v)=(u,v,(u v)/2)$ bends the grid. Through the origin both coordinate curves are straight, yet the diagonal curves upward.]

== Independent motions and unique addresses

At $q$ ask whether $X_u times X_v!=0$. Equivalently the differential has rank two. A map with this property everywhere is an *immersion*. Near each such point, at least two of the three output coordinates have an invertible two-by-two derivative with respect to $u,v$. The inverse function theorem says these two outputs can be used locally to solve smoothly for $u,v$. The third output then becomes a graph over the other two.

#idea[Regular surface patch][
  We use a *patch* $X$ that is an immersion, one-to-one and has a continuous inverse on its image. Such a parametrization is a smooth *embedding*. The inverse assigns coordinates and is called a *chart*.

  A regular surface $M$ in space is covered by patches whose images are open in the surface. At each point the patch must include every surface point in some small ball about that point.
]

The last condition excludes pretending that a single sheet near a crossing of two sheets describes both. An immersion can still be useful when we agree to follow one sheet at a time. For instance $X(u,v)=(cos u,sin u,v)$ on the whole plane has independent derivatives everywhere but repeats whenever $u$ increases by $2pi$. Restricting $u$ to an open interval of length $2pi$ produces a patch of the cylinder with one vertical line omitted.

== Which velocities can you have?

Every curve on a patch can be read in its smooth local coordinates. Its velocity lies in the span of the partial derivatives. Conversely any combination $a X_u+b X_v$ occurs by following $X(u+a t,v+b t)$ near $t=0$. This proves that the set of possible velocities is exactly the *tangent space*
$ T_p M="span"{X_u,X_v}. $
As vectors these velocities begin at zero. Translating the whole vector space to $p$ gives the tangent plane through the point. Two charts must give the same space since they describe the same local curves.

#worked[A plane that cuts through the surface][
  On $X(u,v)=(u,v,(u v)/2)$ the derivatives are $(1,0,v/2)$ and $(0,1,u/2)$. At the origin the tangent plane is $z=0$. The line $v=u$ in the parameter domain gives height $u^2/2$, while $v=-u$ gives $-u^2/2$. The surface lies on both sides of its tangent plane arbitrarily near the contact.

  At $q=(2,1)$ the cross product is $(-1/2,-1,1)$. The tangent plane through $(2,1,1)$ has equation
  $ z-1=(x-2)/2+(y-1). $
]

== Is the pole singular?

#block(breakable: false)[For a smooth equation $F(x,y,z)=0$, differentiate along any surface curve. The result is $nabla F dot gamma'=0$. If $nabla F!=0$, the implicit function theorem locally solves for a coordinate with nonzero partial derivative. This gives a patch, so its two-dimensional tangent space is the entire plane perpendicular to $nabla F$.]

#plate[
  #image("../art/differential-geometry-pole.svg", width: 97%, alt: "Many meridians meet at a sphere’s north pole P. In another description the same pole sits inside a smooth graph over a square, with a vertical normal.")
][At the pole all longitudes agree. Projecting a neighborhood onto the horizontal plane gives independent coordinates.]

On the unit sphere, longitude $u$ and latitude $v$ give
$ X=(cos v cos u,cos v sin u,sin v). $
At $v=pi/2$ we have $X_u=0$. The level equation $F=x^2+y^2+z^2-1$ has gradient $(0,0,2)$ there. Thus $z=sqrt(1-x^2-y^2)$ supplies a regular patch around the same point. A failed coordinate test is a reason to look for a second description.

For contrast consider $x^2+y^2=z^2$ at the tip. Its gradient vanishes, leaving the test inconclusive. But the lines through the tip in directions $(1,0,1),(-1,0,1),(0,1,1)$ lie on the cone. The three velocities are independent. No two-dimensional tangent space can contain them, so this double cone has a genuine singularity.

== Can we keep the same side?

A patch carries the unit normal
$ N=(X_u times X_v)/norm(X_u times X_v). $
Exchanging the two coordinates reverses it. A consistent continuous choice of one unit normal at every point is an *orientation*. The sphere admits the outward choice. Local choices need not join up globally.

#plate[
  #image("../art/differential-geometry-mobius.svg", width: 83%, alt: "The center line of a band with one half twist closes up. The normal arrow at its starting point points down, and the arrow returned after one circuit points up.")
][The two normals meet at the same point on the Möbius band.]

#worked[One circuit with a half twist][
  Put $e(t)=(cos t,sin t,0)$ and $Z=(0,0,1)$. Use
  $ X(t,w)=2e(t)+w(cos(t/2)e(t)+sin(t/2) Z), $
  with $abs(w)<1$. The matching rule is $X(t+2pi,w)=X(t,-w)$. At the center $w=0$ the two derivatives are $2e'(t)$ and the unit vector in parentheses. They are perpendicular.

  After one circuit the first derivative returns and the second reverses. Their normalized cross product therefore reverses. Any continuous unit normal keeps one sign relative to this choice. Either sign returns reversed, ruling out a global orientation.
]

#practice[
+ Find the tangent plane of $z=x^2+2y^2$ at $(1,-1,3)$ using both a parametrization and a gradient.
+ On $X(u,v)=(u,v,(u v)/2)$ at $(2,1)$ find a parameter velocity giving the spatial velocity $(4,-1,1)$. Could it give $(4,-1,2)$?
+ The map $X(u,v)=(u^3,v,0)$ describes the whole plane $z=0$ uniquely. Where is it irregular? Find a regular replacement.
+ At $p=(1,2,2)$ on the sphere of radius 3 centered at zero, write a curve on the sphere with velocity $(2,-1,0)$ at $p$. Try normalizing a straight path.
+ Prove the Möbius map is an immersion for $abs(w)<1$. Why must a continuous unit normal keep its sign relative to the cross product?
][
+ The graph derivatives are $(1,0,2)$ and $(0,1,-4)$ at this point. Their cross product is $(-2,4,1)$, also the gradient of $z-x^2-2y^2$. The plane is $z-3=2(x-1)-4(y+1)$.
+ The first two components force $(a,b)=(4,-1)$. The third must equal $a/2+b=1$, so the first velocity works and the second lies outside the tangent space.
+ The first derivative $(3u^2,0,0)$ vanishes on $u=0$. The inverse would require a cube root. Replace the map by $(u,v,0)$ whose derivative columns are independent everywhere.
+ Set $V=(2,-1,0)$. Then $p dot V=0$ and $norm(p+t V)^2=9+5t^2$. The curve $3(p+t V)/sqrt(9+5t^2)$ has length from the origin 3, starts at $p$ and has derivative $V$ there because the denominator has derivative zero at zero.
+ The component of $X_t$ along $e'(t)$ is $2+w cos(t/2)>1$, while $X_w$ is a unit vector perpendicular to $e'(t)$. The columns are independent. Dot any proposed continuous unit normal with the normalized cross product along the center. The result is continuous with values in $lr({-1,1})$, hence constant by the intermediate value theorem.
]

= The ruler in a coordinate grid

A paper map gives two roads as diagonals of one square. The roads look equally long. What extra data would let us compare the lengths on the ground?

Begin with a map of one plane onto another,
$ X(u,v)=(u+v,v,0). $
The unit steps in the map become $X_u=(1,0,0)$ and $X_v=(1,1,0)$. They have different lengths. They also meet at $45 degree$, so two changes can partly cancel.

#plate[
  #image("../art/differential-geometry-shear.svg", width: 96%, alt: "The unit square becomes a parallelogram with vertices at zero zero, one zero, two one and one one. One diagonal lengthens and the other becomes vertical.")
][The dashed roads in the square have length $sqrt(2)$. On the right their lengths are $sqrt(5)$ and 1. The base and height of the region both remain 1.]

== Three numbers per point

Given a regular patch, record at every point
$ E=X_u dot X_u, quad F=X_u dot X_v, quad G=X_v dot X_v. $
A velocity with coordinate column $w=(a,b)^T$ gives spatial velocity $a X_u+b X_v$. Taking its squared length gives the *first fundamental form*
$ g(w,w)=E a^2+2F a b+G b^2. $
For two velocities $w,z$ the corresponding dot product is
$ g(w,z)=w^T g z, quad g=mat(E,F; F,G). $
We use $g$ for the inner product and for its matrix in the current coordinates. Its entries form a *metric tensor*. It takes two tangent vectors and returns a real number, depending linearly on each vector separately. Smoothness here means smooth dependence of the entries on position.

The matrix is symmetric and positive definite. Indeed any nonzero velocity column pushes forward to a nonzero vector. In particular $E>0$ and
$ D=det g=E G-F^2=norm(X_u times X_v)^2>0. $
The last equality follows from the dot and cross product formulas for cosine and sine of the included angle. Conversely $E>0,D>0$ suffice because
$ g(w,w)=E(a+(F/E)b)^2+(D/E)b^2. $

#worked[Check both roads using one matrix][
  For the sheared grid $E=1,F=1,G=2$. The velocities $(1,1)$ and $(1,-1)$ have squared lengths $1+2+2=5$ and $1-2+2=1$. Each road uses one time unit at constant speed. Dropping $F$ would predict that both squared lengths were 3.
]

== Measure a curve and an angle

The *line element*
$ d s^2=E d u^2+2F d u d v+G d v^2 $
gives squared speed when we substitute $u',v'$ for $d u,d v$. For a piecewise smooth path add the lengths of its smooth pieces.

#idea[Measurements within the surface][
  $ L=integral_a^b sqrt(E (u')^2+2F u'v'+G (v')^2) d t. $
  Evaluate the coefficients along the path. For two nonzero tangent directions, the angle $alpha$ in $[0,pi]$ satisfies
  $ cos alpha=g(w,z)/sqrt(g(w,w) g(z,z)). $
  In particular the angle of the grid lines has cosine $F/sqrt(E G)$.
]

#worked[Inside a graph][
  For the graph $X=(u,v,f(u,v))$ the vertical velocity is $f_u u'+f_v v'$. Thus
  $ d s^2=d u^2+d v^2+(f_u d u+f_v d v)^2. $
  At $(2,1)$ on $f=(u v)/2$ we find $E=5/4,F=1/2,G=2$. A velocity $(2,-1)$ produces no height change, so its squared length is $4+1=5$. A velocity $(2,1)$ produces a rise of 2 per unit time and squared length 9.
]

== The area of a small cell

A small parameter rectangle with sides $Delta u,Delta v$ maps, to first order, to the parallelogram spanned by $X_u Delta u$ and $X_v Delta v$. Its area is $sqrt(D) Delta u Delta v$. This suggests the surface area element
$ d A=sqrt(E G-F^2) d u d v. $

One precise way to justify this on a compact rectangle is to divide each grid cell along a diagonal and use the two flat triangles through the mapped corners. For each triangle the two edges coming from coordinate steps are integrals of the corresponding derivative columns. Dividing by the step lengths gives average columns that approach the columns at the cell corner uniformly as the mesh shrinks. For the opposite corner both step signs reverse.

The cross product is continuous. Thus each triangle area divided by half its parameter cell area approaches the same local density $sqrt(D)$, uniformly over the cells. The sums converge to the double integral. This argument uses triangles adapted to the coordinate grid.

== A spiral ramp

#plate[
  #image("../art/differential-geometry-ramp.svg", width: 98%, alt: "A straight line rotates as it climbs to form a helicoid. The right edge u equals two of the parameter rectangle becomes a helix, while v equals zero stays straight.")
][The outer helix is traced through the full turn, including the part behind the ramp. The black segment is the image of $v=0$.]

Take the *helicoid* $X(u,v)=(u cos v,u sin v,v)$. Every fixed $v$ gives a straight line, making this a *ruled surface*. Differentiating gives
$ X_u=(cos v,sin v,0), quad X_v=(-u sin v,u cos v,1). $
We obtain $E=1,F=0,G=1+u^2$. The metric stays positive even at $u=0$, where the last coordinate records the turn.

#worked[How much material covers one turn?][
  For $-2<=u<=2$ and $-pi<=v<=pi$ the area is
  $ 2pi integral_(-2)^2 sqrt(1+u^2) d u. $
  Substitute $u=sinh t$ and use $cosh^2 t=(1+cosh(2t))/2$. An antiderivative is
  $ 1/2 (u sqrt(1+u^2)+ln(u+sqrt(1+u^2))). $
  The area is $2pi(2 sqrt(5)+ln(2+sqrt(5)))$. As a check the region covers a width of 4 and climbs through $2pi$, so the integral must be at least $8pi$.
]

#practice[
+ A proposed grid has $E=4,F=5,G=6$. Can it describe a regular surface metric? Produce a velocity that settles the question.
+ At a point with metric $mat(2,1;1,2)$ find the angle between $(1,0)$ and $(0,1)$. Find the angle between $(1,1)$ and $(1,-1)$.
+ In polar coordinates $X(r,theta)=(r cos theta,r sin theta,0)$ derive the line and area elements. Compare the loss of rank at $r=0$ with the helicoid axis.
+ On the helicoid find the length of one full turn at $u=2$. Compare it with the path that goes along a ruling to the axis, up the axis, then out on another ruling.
+ Prove that the area of a graph over a rectangle is at least the area of the rectangle. When does equality hold?
][
+ The determinant is $24-25=-1$. Taking $a=-5/4,b=1$ in the completed square leaves $D/E=-1/4$. A squared length cannot be negative.
+ For the coordinate directions $cos alpha=1/sqrt(2 dot 2)=1/2$, giving $pi/3$. Multiplying the matrix by $(1,-1)^T$ gives $(1,-1)^T$, whose ordinary dot product with $(1,1)^T$ is zero. These directions meet at $pi/2$.
+ The derivatives are $(cos theta,sin theta,0)$ and $(-r sin theta,r cos theta,0)$. Their squared lengths are 1 and $r^2$ with zero dot product. Thus $d s^2=d r^2+r^2 d theta^2$ and $d A=r d r d theta$ for $r>0$. At zero the second derivative column vanishes. The helicoid retains its vertical component 1 there.
+ Along the helix $d u=0$ and the speed per radian is $sqrt(5)$. The length is $2pi sqrt(5)$, about $14.05$. The other route has length $2+2pi+2$, about $10.28$, so the helix gives the longer trip.
+ For a graph $D=(1+f_u^2)(1+f_v^2)-(f_u f_v)^2=1+f_u^2+f_v^2$. Its square root is at least 1. If a derivative were nonzero anywhere, continuity would give a subregion of positive area with density above 1. Equality therefore forces both derivatives to vanish everywhere. On a rectangle this gives exactly the constant graphs.
]

= What survives a change of map?

A label peels off a can and lies flat. A grid on a globe behaves quite differently when we try to flatten it. How do we test a proposed map for stretching? A comparison of areas would miss the shear of Lesson 4.

== Carry two velocities across

Suppose a new pair of coordinates $r,s$ determines the old pair by $(u,v)=Phi(r,s)$. Assume $Phi$ is locally a *diffeomorphism*, a smooth map with a smooth local inverse. Its derivative matrix $A$ has columns $Phi_r,Phi_s$. For $Y=X compose Phi$ a velocity column $w$ first becomes $A w$ and is then pushed forward by $d X$.

Write $g$ for the matrix in the old chart. For any two columns the new inner product is
$ (A w)^T g (A z)=w^T (A^T g A)z. $
Thus the new matrix is $A^T g A$ with $g$ evaluated at $Phi(r,s)$. Taking determinants and positive square roots gives
$ sqrt(det(A^T g A))=abs(det A) sqrt(det g). $
The factor is exactly the Jacobian in the change of variables formula for integration. The area calculated on any region covered once is the same in both charts.

#worked[A grid tilted twice][
  On the sheared plane of Lesson 4 set $u=r-s,v=s$. Then
  $ g=mat(1,1;1,2), quad A=mat(1,-1;0,1). $
  Multiplication gives $g A=mat(1,0;1,1)$ and $A^T g A=I$. Direct substitution confirms $Y(r,s)=(r,s,0)$. The same geometry had two different metric matrices.
]

== Compare two surfaces

Now let $Phi$ map one surface to another, with source metric $g$ and target metric $h$. Work in their respective charts. Pushing a tangent vector forward means differentiating the map. Bringing the target measurement back means using both pushed vectors in $h$.

#idea[Pull a metric back][
  The *pullback* $Phi^* h$ has matrix $A^T h(Phi) A$. A local diffeomorphism is a *local isometry* exactly when $Phi^* h=g$. Then lengths of paths, angles and local areas are preserved. A bijective isometry with smooth inverse also lets us carry every competing path back.
]

In fact preserving the length of every tangent vector suffices. For any inner product,
$ 2g(w,z)=g(w+z,w+z)-g(w,w)-g(z,z). $
This identity recovers every mixed measurement. If instead $Phi^* h=lambda^2 g$ for a positive function $lambda$, the map is *conformal*. Lengths at that point scale by $lambda$ and the factors cancel in the angle formula.

== Straight routes on a rolled sheet

Roll a plane into a cylinder of radius $R>0$ by
$ X(u,v)=(R cos(u/R),R sin(u/R),v). $
The derivative columns are $(-sin(u/R),cos(u/R),0)$ and $(0,0,1)$. They are orthonormal. Thus $d s^2=d u^2+d v^2$ and rolling is a local isometry. It identifies points differing by $(2pi R,0)$.

#plate[
  #image("../art/differential-geometry-lift.svg", width: 100%, alt: "On a unit cylinder two half turns from A at the bottom to B at the top pass on opposite sides. In a plane the two endpoints above A have horizontal coordinates minus pi and pi. A third copy lies at three pi.")
][Start at $(0,0)$ in the plane. Each copy of $B$ projects to the same point on the cylinder. The broken blue line on the left is behind the cylinder.]

#block(breakable: false)[
#worked[Two fastest routes at equal speed][
  Set $R=1$. Join $A=(1,0,0)$ to $B=(-1,0,2)$ along the cylinder. Every piecewise smooth route starting at $A$ can be followed in the plane starting at $(0,0)$ by keeping a continuous angle, adding full turns as needed. This plane path is called a *lift*.

  To justify the lift, split the time interval into short pieces on each of which the circular position stays within an open semicircle. Such a common step size exists by uniform continuity on a closed bounded time interval. On each semicircle use one smooth angle function and adjust by $2pi$ multiples to agree at the join. Length is unchanged on every piece.

  The lifted endpoint must be $((2m+1)pi,2)$ for some integer $m$. The path length is at least the straight distance $sqrt((2m+1)^2 pi^2+4)$. The smallest value is $sqrt(pi^2+4)$ at $m=0,-1$. Both straight segments roll to valid routes. A longer straight lift still looks straight over short stretches.
]
]

== A cone develops into a sector

Let $0<alpha<1$. Write $s>0$ for length along a generator from the missing tip and $theta$ for the angle around the axis. Parametrize the cone by
$ X=(alpha s cos theta,alpha s sin theta,s sqrt(1-alpha^2)). $
Its partial derivatives are orthogonal with lengths 1 and $alpha s$. Hence the metric is
$ d s^2+alpha^2 s^2 d theta^2. $
Here $s$ is a coordinate. The whole expression measures squared travel in any direction.

#plate[
  #image("../art/differential-geometry-cone.svg", width: 95%, alt: "A cone with rim radius half its slant length is cut along one generator. It unfolds to a semicircle with the two bounding radii representing the two sides of the cut.")
][Each circle at slant length $s$ has circumference $2pi alpha s$. A plane sector of radius $s$ needs angle $2pi alpha$ to have that arc length.]

#block(breakable: false)[Cut along one generator. Set the plane polar radius to $s$ and the plane angle to $phi=alpha theta$. Substitution into the polar metric $d s^2+s^2 d phi^2$ gives exactly the cone metric. Such an unfolding is a *development*. Both the cylinder and the cone away from its tip are *developable*, locally isometric to a plane. Gluing the two cut edges back together matters when a path goes right around.]

== A scale that varies with position

For longitude $u$ and latitude $v$ on a sphere of radius $R$, multiplying the map of Lesson 3 by $R$ gives metric
$ R^2 (cos^2 v d u^2+d v^2). $
A rectangle of longitude and latitude displayed at constant scale stretches east-west distances near a pole. This particular failure leaves a larger question open. Might another map preserve all lengths on even a small spherical patch? We will obtain a test that rules out *every* such map.

#practice[
+ Starting with $d u^2+d v^2$, put $u=2r+s$ and $v=r-s$. Find the new metric and the area of the image of the unit square.
+ For a plane map with derivative matrix $mat(2,-1;1,2)$, find its local length and area factors. Does it preserve angles?
+ On a cylinder of radius 2 join two points whose heights differ by 3 and whose angles differ by $(3pi)/2$. Find the shortest distance and the length of the straight lift that uses the given angular change.
+ On the cone with $alpha=1/2$, two points have $s=4$ and their angles around the axis differ by $pi$. Draw a cut that keeps both points inside the sector and find the length of the straight route there.
+ On a spherical patch with $abs(v)<pi/2$, set $t=ln((1+sin v)/(cos v))$. Show that using $(u,t)$ in place of $(u,v)$ gives a conformal map to the plane. Find the map’s length factor.
][
+ Substitution gives $(2d r+d s)^2+(d r-d s)^2=5d r^2+2d r d s+2d s^2$. The determinant of the metric is $10-1=9$, so the area factor and the requested area are both 3.
+ The columns are perpendicular and each has squared length 5. Hence $A^T A=5 I$. Lengths scale by $sqrt(5)$ and areas by 5. This is conformal, so angles are preserved.
+ The stated change lifts to horizontal distance $3pi$, giving length $sqrt(9pi^2+9)$. Subtract a full turn to obtain angle $-pi/2$ and horizontal displacement $-pi$. Every other lift has larger absolute displacement. The shortest distance is $sqrt(pi^2+9)$.
+ Choose the angle origin so the points have $theta=pi/2,(3pi)/2$ and cut at zero. Their plane angles are $pi/4,(3pi)/4$, separated by $pi/2$. The chord lies strictly inside the open angular sector and misses its tip. Its length is $sqrt(4^2+4^2)=4 sqrt(2)$.
+ Differentiating gives $(d t)/(d v)=(cos v)/(1+sin v)+(sin v)/(cos v)=1/(cos v)$. Thus $d v=cos v d t$. The spherical metric becomes $R^2 cos^2 v (d u^2+d t^2)$. Measuring the same step in the plane multiplies its length by $1/(R cos v)$.
]

= Read curvature from the normal

Stand on a cylinder and walk parallel to its axis. The tangent planes you meet all have the same normal. Now walk around a circular cross section. Each step makes the normal turn. We want one measuring device at a point that records what happens in *every* direction.

== A derivative with a sign

Choose a smooth unit normal $N$ on a patch. Travel on the surface from $p$ with velocity $V$. By the chain rule the instantaneous change of $N$ is $d N_p (V)$. It depends linearly on $V$. Differentiating $N dot N=1$ shows that the change is perpendicular to $N$, hence tangent at $p$. We can therefore form a linear operator from the tangent plane of vectors to itself.

#plate[
  #image("../art/differential-geometry-normals.svg", width: 98%, alt: "Three upward normals to a parabola point right, straight up and left in sequence. Translated to one origin, their tips trace a circular arc whose tangent at the top points left.")
][Look at the cross section $z=x^2/2$ of a trough. As you walk to the right through its bottom, the upward normal changes toward the left.]

#idea[The shape operator][
  Set $S_p (V)=-d N_p (V)$. The minus sign makes a trough bending *toward* its chosen normal have positive curvature across the bottom. The *second fundamental form* is the bilinear measurement
  $ b(V,W)=g(S V,W)=(S V) dot W. $
  Reversing the choice of $N$ reverses $S$ and $b$.
]

For the pictured section $N(x)=1/sqrt(1+x^2) (-x,0,1)$. At zero $V=(1,0,0)$ and $N'=(-1,0,0)$. Hence $S V=V$. Along the trough the normal stays fixed and $S(0,1,0)=0$ there.

== Compute without differentiating a quotient

Write $x^1=u,x^2=v$ for coordinates. Throughout, a raised index on a coordinate names it. A subscript $i$ on $X$ denotes partial differentiation in $x^i$. Set $g_(i j)=X_i dot X_j$ and $b_(i j)=b(X_i,X_j)$. Differentiate the identity $N dot X_j=0$ in $x^i$ to obtain
$ 0=N_i dot X_j+N dot X_(i j), quad b_(i j)=N dot X_(i j). $
Mixed derivatives commute, so $b$ is symmetric. Equivalently $g(S V,W)=g(V,S W)$ for all tangent vectors. We say $S$ is *self-adjoint* for the metric.

Let the columns of the matrix $A$ record $S X_j$ in the basis $X_1,X_2$. The entry $(g A)_(i j)$ equals $X_i dot S X_j=b_(i j)$. Consequently
$ A=g^(-1)b. $
We use $g,b$ also for their matrices. In a general basis $A$ need not look symmetric. To find directions where $S V=k V$, solve $b w=k g w$ for a nonzero coordinate column $w$.

#worked[The graph test][
  For $X=(u,v,f(u,v))$ take the upward normal. Put $L=sqrt(1+f_u^2+f_v^2)$. Then $N=1/L (-f_u,-f_v,1)$. The second derivatives of $X$ are vertical, giving
  $ b=1/L mat(f_(u u), f_(u v); f_(u v), f_(v v)). $
  At a horizontal tangent $L=1$ and $g=I$. The matrix of second derivatives, called the Hessian, then represents $S$ itself.

  At the origin on $z=(u v)/2$ the Hessian has zeros on the diagonal and $1/2$ in the other two entries. Applying it to $(1,1)^T$ gives half that vector. On $(1,-1)^T$ it gives negative one-half times the vector. The coordinate directions miss both of these special directions.
]

== Choose two measuring directions

In an orthonormal tangent basis $g=I$ and $A$ is real symmetric. The spectral theorem gives perpendicular unit eigenvectors $e_1,e_2$ and real eigenvalues $k_1,k_2$. In two dimensions we can see this directly. For diagonal entries $a,c$ and off-diagonal entry $h$, the discriminant of the characteristic quadratic is $(a-c)^2+4h^2$. A repeated root forces $a=c,h=0$. For distinct roots,
$ k_1 g(e_1,e_2)=g(S e_1,e_2)=k_2 g(e_1,e_2), $
so the inner product vanishes.

The eigenvalues are the *principal curvatures*. Each eigenvector gives a *principal direction*. At an *umbilic* the two eigenvalues coincide and every tangent direction is principal.

#plate[
  #image("../art/differential-geometry-operator.svg", width: 94%, alt: "At corresponding points on a cylinder and sphere, a red vector follows the circular direction, blue points up along a meridian and a black arrow marks the outward normal.")
][The two red circles have the same radius. Follow blue instead to tell the two surfaces apart. Arrow lengths are chosen for visibility.]

#worked[Two negative signs on a sphere][
  For the outward normal to a sphere of radius $R$ centered at zero, $N(p)=p/R$. Its derivative sends $V$ to $V/R$. Thus $S=-(1/R)I$ and every point is umbilic. A circular path on the sphere bends inward, away from the chosen normal.

  On the cylinder $x^2+y^2=R^2$, the outward normal is $1/R (x,y,0)$. Its derivative divides horizontal velocities by $R$ and kills vertical velocities. The principal curvatures are $-1/R$ around the cylinder and 0 along it.
]

== What a curve feels

For any unit-speed surface curve $gamma(s)$, differentiate $N dot T=0$ along it. The *normal curvature* of the surface in direction $T$ is
$ k_n=T_s dot N=-d N(T) dot T=b(T,T). $
The component of acceleration toward $N$ is fixed once position and unit tangent are known. Turning within the tangent plane remains free. In particular $abs(k_n)<=kappa$, with equality exactly when the acceleration has no tangential part.

Intersect the surface with the plane spanned by $T,N$ through the point. Its normal is tangent to the surface, hence independent of $N$. The implicit function theorem gives a regular intersection curve locally. This *normal section* has acceleration in that plane and perpendicular to $T$ at unit speed. Its curvature there is exactly $abs(k_n)$.

For a general nonzero coordinate velocity column $w$, divide by its speed to obtain a unit vector before applying $b$ twice. The resulting quotient is
$ k_n=(w^T b w)/(w^T g w). $
It keeps the same value on reversing the direction of travel.

#practice[
+ On the graph $z=u^2+u v+2v^2$ at the origin, take the upward normal. Find $b$, both principal curvatures and $k_n$ along $(1,2)^T$.
+ On the trough $z=u^2/2$ find both principal curvatures at arbitrary $u$. Explain why one of them tends to zero as $abs(u)$ increases without bound.
+ At one point let $g=mat(1,1;1,2)$ and $b=mat(2,2;2,5)$. Find the matrix of $S$ and verify that its two eigendirections are perpendicular in the metric.
+ A unit-speed helix on a cylinder of radius 3 makes angle $pi/3$ with the vertical. Find $k_n$ for the outward normal. Does the space curvature equal $abs(k_n)$?
+ On a connected patch suppose $S=c I$ for a smooth function $c$. Use $(N_u)_v=(N_v)_u$ to show that $c$ is constant. Show that the patch lies in a plane or on a sphere.
][
+ The slope is zero, so $g=I$ and $b=mat(2,1;1,4)$. The characteristic equation $k^2-6k+7=0$ gives $3 plus.minus sqrt(2)$. The column $(1,2)^T$ is sent to $(4,9)^T$, so the quotient is $(4+18)/(1+4)=22/5$.
+ Here $L=sqrt(1+u^2)$. The two diagonal entries of $g$ are $L^2,1$ and those of $b$ are $1/L,0$, with no mixed entries. Thus $k_1=1/L^3,k_2=0$. Along the parabola the slope makes a given horizontal step longer and the normal turns ever more slowly per step, giving the decay as $L$ grows.
+ Multiply by $g^(-1)=mat(2,-1;-1,1)$ to get $A=mat(2,-1;0,3)$. Columns $(1,0)^T$ and $(-1,1)^T$ have eigenvalues 2 and 3. Applying $g$ to the second gives $(0,1)^T$, whose ordinary dot product with the first vanishes.
+ The circular component has magnitude $sin(pi/3)=sqrt(3)/2$. Thus $k_n=-(1/3)(3/4)=-1/4$. Constant vertical velocity leaves constant circular speed. The acceleration is radial inward with magnitude speed squared in the circle divided by radius, giving $kappa=1/4$.
+ From $N_u=-c X_u$ and $N_v=-c X_v$, mixed differentiation and cancellation give $c_v X_u=c_u X_v$. Independence forces both partials zero. Connectedness makes $c$ constant. For $c=0$, $N$ and then $X dot N$ are constant, giving a plane. Otherwise $X+N/c$ has both derivatives zero, giving a fixed center at distance $1/abs(c)$. The patch lies on a sphere.
]

= A saddle and its directions

A carpenter presses the edge of a straight ruler against a surface. In which directions can the ruler lie along a line on the surface? Start with the saddle
$ z=(x^2-y^2)/2. $
At its center the slices by the vertical planes $y=x$ and $y=-x$ give straight lines at height zero. What makes them special? And if we recognize such a direction at one point, how much can we infer about a whole line?

#plate[
  #image("../art/differential-geometry-asymptotes.svg", width: 100%, alt: "Two straight black diagonals cross the saddle. A red section opens upward, a blue one downward. The unit circle of tangent directions is split by the diagonals into alternating positive and negative arcs.")
][At the center the principal curvatures with upward normal are $1,-1$. The red and blue arcs show which of these dominates in a given direction.]

== Rotate a unit vector

Take an orthonormal principal basis and write $T=(cos theta)e_1+(sin theta)e_2$. By linearity $S T=k_1 (cos theta)e_1+k_2 (sin theta)e_2$. Taking the inner product with $T$ gives *Euler’s normal curvature formula*
$ k_n (theta)=k_1 cos^2 theta + k_2 sin^2 theta. $
This weighted average ranges from the smaller principal curvature to the larger. Both extremes are attained. The corresponding lines of directions are unique if the values are distinct.

#worked[A direction of zero normal curvature][
  For the saddle, $k_n=cos^2 theta-sin^2 theta=cos(2theta)$. The zeros occur at $pi/4$ and $(3pi)/4$ modulo $pi$, just the two black lines.
]

Any direction with $k_n=0$ is called *asymptotic*. A line segment on a surface follows asymptotic directions because its acceleration at unit speed vanishes.

At a single point the converse fails. Add $x^3$ to the height of the saddle. The Hessian at the origin stays the same. Along $y=x$ the height now equals $x^3$. The straight line in that tangent direction leaves the surface.

== Package two pieces of information

Two combinations of the principal curvatures tell us a great deal about the local shape.

#idea[Product and average][
  The *Gaussian curvature* and *mean curvature* are
  $ K=det S=k_1 k_2, quad H=1/2 op("tr") S=(k_1+k_2)/2. $
  Reversing $N$ leaves $K$ fixed and changes the sign of $H$. The vector $H N$ stays fixed. From $H,K$ recover the two principal values as $H plus.minus sqrt(H^2-K)$.
]

At a point choose the tangent plane as the horizontal plane, its principal axes as coordinate axes, and $N$ as the upward direction. The inverse function theorem gives a local graph. The constant and linear terms in its height vanish with the point as origin. By the graph test of Lesson 6,
$ z=1/2 (k_1 x^2+k_2 y^2)+O(r^3), quad r=sqrt(x^2+y^2). $
If $K>0$ the quadratic part has constant sign away from zero and magnitude at least $1/2 min(abs(k_1),abs(k_2))r^2$. It dominates the error near zero, so the surface lies locally to one side of its tangent plane. Such a point is *elliptic*.

If $K<0$ the height has opposite signs along the two axes near the point. This is a *hyperbolic* point, with two distinct asymptotic lines. For $K=0$ there is a zero eigenvalue. Higher derivatives may decide which side the surface occupies. A point with just one zero principal curvature is *parabolic*. If both vanish it is *planar* to second order.

#plate[
  #image("../art/differential-geometry-indicatrix.svg", width: 95%, alt: "Three tangent plane plots show an ellipse for positive product, two parallel lines for one zero curvature, and two pairs of hyperbola branches for negative product. Their common asymptotes are dashed.")
][Plot $abs(k_1 x^2+k_2 y^2)=1$ to obtain the *Dupin indicatrix*. Red marks level $+1$ and blue marks $-1$. Here the middle example has $k_1>0,k_2=0$.]

For a unit direction $T$, the point $r T$ lies on this plot exactly when $r^2 abs(k_n (T))=1$. Thus stronger bending draws the contour closer. In an asymptotic direction the required radius would be infinite.

== Derive a graph formula

For a graph with upward normal use $L=sqrt(1+f_u^2+f_v^2)$ again. By Lesson 4 the metric determinant is $L^2$. By Lesson 6 the determinant of $b$ is the Hessian determinant divided by $L^2$. Multiplying determinants in $S=g^(-1)b$ and taking the matrix trace also gives
$ K=(f_(u u) f_(v v)-f_(u v)^2)/L^4, $
$ H=((1+f_v^2)f_(u u)-2 f_u f_v f_(u v)+(1+f_u^2)f_(v v))/(2L^3). $
For the second formula the two off-diagonal entries of the inverse metric each contribute $-(f_u f_v f_(u v))/L^3$ to the trace.

#worked[The same saddle away from the middle][
  For $f=(u^2-v^2)/2$ the slopes are $u,-v$. The Hessian has diagonal $1,-1$ and zero mixed term. Hence
  $ K=-1/(1+u^2+v^2)^2, quad H=(v^2-u^2)/(2(1+u^2+v^2)^(3/2)). $
  The saddle is hyperbolic everywhere. At $(1,0)$ the Gaussian curvature is $-1/4$ and the mean is $-1/(4 sqrt(2))$. Their units differ. $K$ measures inverse area and $H$ inverse length.
]

== A map to the unit sphere

The chosen unit normal defines the *Gauss map* $p arrow.r N(p)$. The tangent plane of vectors at the image on the unit sphere is the plane perpendicular to $N(p)$. This is the same vector plane as at $p$, with the same orientation when the sphere faces outward. On it the derivative of the map is $-S$.

#plate[
  #image("../art/differential-geometry-gaussmap.svg", width: 93%, alt: "A small patch with red and blue coordinate edges adjacent to p goes to the sphere of normal directions. The blue edge remains upward on the page and the red edge reverses from right to left.")
][On the saddle the Gauss map reverses orientation. The black arrow gives the normal at $p$. Each other point of the patch contributes its own unit normal.]

The signed area multiplier is $det(-S)=K$. For $K!=0$ the inverse function theorem gives an invertible map on a small neighborhood. Ordinary change of variables there gives the spherical area of the image as $integral abs(K) d A$. When several pieces send normals into the same region this integral counts overlaps. At $K=0$ the derivative collapses at least one direction. A cylinder sends its entire surface onto a circle of directions.

#practice[
+ Two perpendicular normal sections have signed curvatures $5,-1$. Find $H$. Must $K$ equal $-5$? Give reasoning and an example.
+ At a point $k_1=4,k_2=-1$. Find the two asymptotic lines and their acute angle. What would make them perpendicular?
+ Classify the origin on $z=x^2+y^4$ and $z=x^2-y^4$. How can the same classification allow different contact with the tangent plane?
+ Compute $K,H$ for $z=(x^2+y^2)/2$ with upward normal. Check that $H^2-K>=0$ and locate all umbilics.
+ On this paraboloid take the part with $x^2+y^2<=3$. Describe its Gauss image and find its area twice, first on the unit sphere, then by integrating $K$ on the graph.
][
+ By Euler’s formula the sum at $theta$ and $theta+pi/2$ is $k_1+k_2$, so $H=2$. In the given orthonormal directions a matrix $mat(5,h;h,-1)$ gives those measurements for any $h$, with $K=-5-h^2$. For $h=1$ the graph $z=(5x^2+2x y-y^2)/2$ realizes $K=-6$ at the origin.
+ The equation $4x^2-y^2=0$ gives $y=plus.minus 2x$. Take vectors $(1,2),(-1,2)$ for an acute angle. Its cosine is $3/5$, giving $arccos(3/5)$. Perpendicular asymptotic lines require and, for $K<0$, follow from $k_1=-k_2$, since the two slopes have product $k_1/k_2$.
+ Both Hessians have diagonal $2,0$ and zero mixed term. Both points are parabolic. The first height is positive off the origin. The second is negative along the $y$-axis and positive along the $x$-axis. The omitted terms of degree four control contact in the zero-curvature direction.
+ With $r^2=x^2+y^2$ we have $L^2=1+r^2$ and Hessian $I$. Thus $K=1/L^4$ and $H=(2+r^2)/(2L^3)$. Subtraction over a common denominator gives $H^2-K=r^4/(4L^6)$. Only at zero do the two principal curvatures coincide.
+ The upward normal $1/L (-x,-y,1)$ has vertical component at least $1/2$. Every such unit vector occurs once, since dividing by its vertical component recovers $(-x,-y,1)$. Latitude $v$ runs from $pi/6$ to $pi/2$. The spherical area is $2pi integral_(pi/6)^(pi/2) cos v d v=pi$. On the graph $d A=L r d r d theta$, so the integral is $2pi integral_0^(sqrt(3)) r (1+r^2)^(-3/2) d r=2pi(1-1/2)=pi$.
]

= Spin a profile into a surface

A lathe turns a plane outline into a surface. Could we read the Gaussian curvature straight from a plot of the radius against distance traveled along the outline? A single second derivative will suffice.

== Choose distance along the profile

In a vertical plane take a regular profile $(rho(s),z(s))$, with $rho>0$ its distance from the axis. Use arc length $s$, so $(rho')^2+(z')^2=1$. Write the angle of its tangent from the positive horizontal direction as $phi$. Thus $rho'=cos phi$ and $z'=sin phi$.

#plate[
  #image("../art/differential-geometry-profile.svg", width: 100%, alt: "A parabola in the radius-height plane has a red tangent making angle phi above horizontal and a blue perpendicular pointing up and inward. Its revolution gives a bowl with a red meridian and a blue circle.")
][At the black point one can move up a *meridian* by changing $s$, or around a *parallel* by changing the rotation angle $theta$.]

Let $e_r=(cos theta,sin theta,0)$, $e_theta=(-sin theta,cos theta,0)$ and $Z=(0,0,1)$. The first two rotate with $theta$, with derivatives $e_theta$ and $-e_r$. The patch and the two coordinate derivatives are
$ X=rho e_r+z Z, quad X_s=rho' e_r+z' Z, quad X_theta=rho e_theta. $
The last two vectors are perpendicular with lengths $1,rho$. Their cross product divided by $rho$ gives the unit normal. In this order of parameters we have
$ g=mat(1,0;0,rho^2), quad d A=rho d s d theta, quad N=-z' e_r+rho' Z. $

A profile can meet the axis at a regular pole of the surface, as on a sphere. These coordinates fail there, just as longitude fails at the north pole. Do the calculation for $rho>0$ and check any extension separately.

== Differentiate twice

Take second partial derivatives. Holding $theta$ fixed gives $X_(s s)=rho''e_r+z''Z$. Holding $s$ fixed gives $X_(theta theta)=-rho e_r$. The mixed derivative is $rho' e_theta$, perpendicular to $N$. Therefore $b$ is diagonal with entries
$ b_(s s)=-z' rho''+rho'z'', quad b_(theta theta)=rho z'. $
The first entry is the signed curvature of the unit-speed profile. Inserting $rho''=-phi' sin phi$ and $z''=phi' cos phi$ gives $b_(s s)=phi'$.

#idea[Two principal curvatures of a surface of revolution][
  The meridians and parallels are principal curves, meaning their tangents are principal directions. Multiply by $g^(-1)$ to find
  $ k_s=phi', quad k_theta=(z')/rho, quad K=(phi' sin phi)/rho=-(rho'')/rho. $
  The second derivative is with respect to *profile distance*. Using a vertical or horizontal coordinate in its place generally changes the answer.
]

A plot of $rho(s)$ curving downward gives $K>0$. Where $rho(s)$ curves upward we find $K<0$. For the cone of Lesson 5, $rho=alpha s$ gives $K=0$ away from the tip, even though $k_theta=sqrt(1-alpha^2)/(alpha s)$ is nonzero. The metric determines $rho$ from the length of a parallel once the angle makes exactly one turn.

#worked[From a pole to a latitude][
  Start at the bottom of a sphere of radius $R$. Take $rho=R sin(s/R)$ and $z=-R cos(s/R)$ for $0<s<pi R$. Then $phi=s/R$. We obtain $k_s=k_theta=1/R$ because $N$ points inward here. The product $1/R^2$ agrees with Lesson 6 for either orientation.

  The endpoint values $rho=0$ make the quotient formula singular. The regular sphere patches of Lesson 3 and continuity give $K=1/R^2$ at both poles.
]

== Integrate an entire belt

Include each parallel once between distances $s_0$ and $s_1$. Multiply by the area element before integrating. A factor cancels.
$ integral_"belt" K d A=2pi integral_(s_0)^(s_1) (-rho'') d s
=2pi(rho'(s_0)-rho'(s_1)). $
This is a *signed* integral. Its value depends on the slopes at the ends. Taking limits in the sphere example gives $2pi(1-(-1))=4pi$ over the whole sphere, independent of radius. The result is dimensionless.

#plate[
  #image("../art/differential-geometry-torus.svg", width: 98%, alt: "A circular profile of radius a centered a distance R from the axis has a red right semicircle and a blue left semicircle. On the torus these become the positive outer band and negative inner band, meeting along two circles of zero Gaussian curvature.")
][The ring torus has $R>a>0$. A profile going around the circle counterclockwise gives an inward normal to the solid tube. Only the upper circle of zero curvature is visible in this view.]

#worked[How much positive curvature is on a torus?][
  Set $t=s/a$, $rho=R+a cos t$, $z=a sin t$. The profile speed in $s$ is 1, with $rho'=-sin t$ and $z'=cos t$. Its tangent angle is $t+pi/2$. Consequently
  $ k_s=1/a, quad k_theta=(cos t)/(R+a cos t), quad K=(cos t)/(a(R+a cos t)). $
  Outside, from $t=-pi/2$ to $pi/2$, the radius derivative goes from 1 to $-1$. The integral is $4pi$. Inside, from $pi/2$ to $(3pi)/2$, the change is reversed, giving $-4pi$. Hence the total is zero while $integral abs(K) d A=8pi$.
]

The cancellation can be checked another way. With $d s=a d t$ the product $K d A$ reduces to $cos t d t d theta$. The large circumference of an outer parallel compensates for its smaller circular bending. A very thin tube and a thick one have the same two signed integrals.

== Start from a different clock

Often the profile comes as $(r(t),h(t))$ with speed $v=sqrt((r')^2+(h')^2)>0$, where primes now denote $t$ derivatives. Use Lesson 1 in the profile plane and divide the vertical velocity by the speed. The two principal curvatures are
$ k_s=(r'h''-h'r'')/v^3, quad k_theta=(h')/(r v). $
For $h=f(r)$ with increasing radius, $k_s=f''/(1+(f')^2)^(3/2)$ and $k_theta=f'/(r sqrt(1+(f')^2))$. These formulas are useful for a bowl whose height is measured with a vertical gauge.

#block(breakable: false)[
#worked[Is a horizontal tangent enough at a pole?][
  Rotate the graph $h=f(r)=r^3$ for $r>=0$. In the profile plane the tangent at the origin is horizontal. Both principal curvatures tend to zero as $r$ decreases to zero, since $f''=6r$ and $f'/r=3r$.

  Now write the surface as $z=(x^2+y^2)^(3/2)$. A slice at $y=0$ gives $z=abs(x)^3$. Its third derivative is 6 for $x>0$ and $-6$ for $x<0$. The height function fails to be smooth at the origin.

  Could a different patch fix this? Any tangent plane there would contain the horizontal tangent lines of both coordinate slices. By the inverse function theorem in Lesson 3, a smooth surface with that tangent plane would be a smooth graph over the $x y$-plane, contradicting the slice calculation. Rotating $h=r^4$ gives the polynomial graph $z=(x^2+y^2)^2$.
]
]

#practice[
+ Rotate the ray $r=2$, $h=t$ for $t>=0$ with increasing $t$. Find $N$, both principal curvatures and the mean curvature. Reconcile the sign with the outward cylinder in Lesson 6.
+ For $h=r^2/(2a)$ with $a>0$, compute $K$ at radius $r>0$. Check its value at the bottom by a Cartesian graph. Find the integral of $K$ out to $r=a$.
+ On the torus above take $R=3a$. Compare $K$ at the outermost and innermost parallels. Compute the surface area of the entire torus.
+ On a torus with $R>a$, for which ratios $R/a$ is $H$ everywhere strictly positive for the stated normal? Locate its zeros when they exist.
+ Suppose a positive radius function of arc length is prescribed as $rho(s)=a cosh(s/a)$ for $a>0$. Find $K$. On which largest open interval about zero can this be a profile of a surface of revolution in space? Explain both necessity and construction.
][
+ Here the profile points straight up, so $phi=pi/2$ and $N=-e_r$. We get $k_s=0,k_theta=1/2$ and $H=1/4$. This normal points inward, reversing both principal signs from the outward convention.
+ With $f'=r/a$ and $f''=1/a$ the product is $1/(a^2 (1+r^2/a^2)^2)$. The graph $(x^2+y^2)/(2a)$ has horizontal tangent and Hessian $I/a$ at zero, giving $K=1/a^2$. The derivative of radius with respect to arc length is $1/sqrt(1+r^2/a^2)$. Its drop from 1 to $1/sqrt(2)$ gives integral $2pi(1-1/sqrt(2))$.
+ At $t=0$ the product is $1/(4a^2)$ and at $pi$ it is $-1/(2a^2)$. The inner magnitude is twice as large. Integrate $2pi a(3a+a cos t)$ over a full turn. The cosine term integrates to zero, leaving $12pi^2 a^2$.
+ The mean is $(R+2a cos t)/(2a(R+a cos t))$. The denominator is positive and the numerator has minimum $R-2a$. Thus $R/a>2$ gives strict positivity. Equality gives one zero parallel at $t=pi$. For $1<R/a<2$ there are two at $cos t=-R/(2a)$.
+ Differentiation gives $rho''=rho/a^2$, so $K=-1/a^2$. The unit-speed condition requires $abs(sinh(s/a))<=1$. Strict inequality holds on $abs(s)<a ln(1+sqrt(2))$, where integrating $z'=sqrt(1-sinh^2 (s/a))$ gives a smooth profile. No larger open interval about zero is possible since some radius speeds would exceed 1.
]

= A film between two rings

Two horizontal wire circles share an axis. A thin film spanning them narrows in the middle. In an ideal model with constant tension, equal pressure on both sides and negligible weight, the energy is proportional to the area. What equation must an equilibrium film satisfy? Can there be two different necks for the very same rings?

== Nudge the surface

Work first on a regular patch over a compact region with piecewise smooth boundary. Choose a smooth function $f$ vanishing along the boundary. A *variation* through surfaces with fixed boundary is
$ X(t,u,v)=X(u,v)+t f(u,v) N(u,v). $
The original patch is at $t=0$. For sufficiently small $abs(t)$ the cross product stays nonzero by continuity and compactness. Write a dot above a quantity for its derivative at zero. Differentiate first in the coordinates and then in $t$ to get
$ dot(X)_i=f_i N+f N_i. $

#plate[
  #image("../art/differential-geometry-variation.svg", width: 99%, alt: "An upward push along the normal is strongest near the center of a trough and vanishes at the ends. A second sketch compares an original tangent with a shorter one after displacement.")
][A change of tangent has a part from the varying push $f$ and a part from the turning normal. Only its tangential component contributes to first-order length change.]

Since $N$ is perpendicular to both coordinate derivatives, the terms in $f_i$ disappear from the derivative of $g_(i j)$. By Lesson 6,
$ dot(g)_(i j) = f(N_i dot X_j+X_i dot N_j)=-2 f b_(i j). $
Let $D=E G-F^2$ be the metric determinant. Direct differentiation gives
$ dot(D)=G dot(E)+E dot(G)-2F dot(F). $
Use $g^(-1)=1/D mat(G,-F;-F,E)$ to recognize the right side as $D op("tr")(g^(-1) dot(g))$.

== A pointwise equation from every push

The derivative of $sqrt(D)$ is $dot(D)/(2 sqrt(D))$. Insert $dot(g)=-2 f b$ and use $op("tr")(g^(-1)b)=2H$. The area density changes at rate $-2 f H sqrt(D)$. The integrand and its derivative are continuous on a compact set, so we can differentiate the area integral.

#idea[First variation of area][
  For a normal displacement with velocity $f N$, the area $A(t)$ satisfies
  $ A'(0)=-2 integral f H d A. $
  Thus $H=0$ makes every such derivative zero. A surface with $H=0$ everywhere is called *minimal*. This describes stationarity. Comparing actual areas takes more work.
]

Conversely, suppose every fixed-boundary push gives zero derivative. If $H>0$ at some interior point it stays positive on a small disk. Choose a smooth nonnegative $f$ supported in this disk and positive at its center. For instance use $exp(-1/(1-r^2))$ for normalized coordinate radius $r<1$ and zero outside. The exponential decays faster than any power of $1-r^2$ at the rim, giving a smooth join. The area derivative is strictly negative, a contradiction. The case $H<0$ works with reversed sign. Hence $H=0$ throughout the interior.

What about a tangential variation velocity? Write it as $d X(W)$ for a coordinate vector field $W$ zero at the boundary. The reparametrization obtained by following $W$ for time $t$ has exactly this initial velocity on the surface. Its area is unchanged by Lesson 5. Here we use the ordinary differential equation theorem that a smooth vector field has a unique smooth local flow, with inverse given by negative time. Compactness gives a common short time and the boundary points stay fixed. Since the first derivative is linear in the variation velocity and its first partials, decomposing any velocity into tangential and normal parts gives the same formula with $f$ its normal component.

#worked[An expanding sphere checks the sign][
  For the whole sphere there is no boundary. The same calculation integrates over patches with fixed parameter regions, using a finite subdivision and adding the areas. With the outward normal, $H=-1/R$. Taking $f=1$ predicts $A'(0)=(2/R)4pi R^2=8pi R$. Differentiating $4pi(R+t)^2$ confirms this.
]

== Solve the neck equation

Assume a rotational film with positive radius $r(z)$ between the rings at $z=-h,h$, both of radius $R$. Write $v=sqrt(1+(r')^2)$. Lesson 8 with height as parameter gives
$ k_s=-r''/v^3, quad k_theta=1/(r v). $
Their sum vanishes precisely when
$ r r''=1+(r')^2. $
We could solve this by guessing a hyperbolic cosine. Instead, differentiate the quotient $r/v$ to obtain
$ (r/v)'=r'/v-(r r'r'')/v^3=0. $
Call this positive constant $a$. The equation becomes $r''=r/a^2$. Equal endpoint radii force $r'=0$ somewhere by Rolle’s theorem. At such a height $z_0$ the relation $r/v=a$ gives $r=a$. Solving the linear equation with these initial data yields
$ r(z)=a cosh((z-z_0)/a). $
Indeed the exponentials with rates $plus.minus 1/a$ give a basis of solutions and the two coefficients in the shifted variable must each be $a/2$. Equal endpoint values now force $z_0=0$ since the hyperbolic cosine increases strictly with absolute argument. The resulting surface is the *catenoid*.

#plate[
  #image("../art/differential-geometry-films.svg", width: 100%, alt: "A catenoid between rings has a red waist circle and a blue meridian. A helicoid has a red straight axis and a blue horizontal ruling. Matching coordinate patches can have the same lengths on both.")
][The red curves correspond locally, as do the blue ones. The catenoid identifies angles a full turn apart. The helicoid rises between them.]

#worked[Matching the helicoid to the catenoid][
  Take $a=1$ and use height $u$ and angle $v$ on the catenoid. With $e_r,e_theta$ from Lesson 8 evaluated at $v$, set
  $ C=(cosh u)e_r+u Z, quad Y=(sinh u)e_r+v Z. $
  The second map is the helicoid of Lesson 4 with radial coordinate $sinh u$. Differentiate to obtain
  $ C_u=(sinh u)e_r+Z, quad C_v=(cosh u)e_theta, $
  $ Y_u=(cosh u)e_r, quad Y_v=(sinh u)e_theta+Z. $
  Each pair is orthogonal with lengths $cosh u$. Identifying points by $(u,v)$ gives a local isometry. A circular arc at $u=0$ corresponds to a straight segment in space.
]

== When can the neck fit?

The remaining condition $R=a cosh(h/a)$ is implicit in the unknown neck radius $a$. Introduce $u=h/a>0$ and divide the prescribed half-spacing by the radius. We need
$ h/R=q(u), quad q(u)=u/(cosh u). $
The function tends to zero as $u$ tends to zero or infinity. To locate its peak, compute
$ q'(u)=(1-u tanh u)/(cosh u). $
The function $u tanh u$ increases from 0 without bound because its derivative $tanh u+u/(cosh^2 u)$ is positive for $u>0$ and $tanh u$ tends to 1. Thus the equation $u tanh u=1$ has exactly one positive solution $u^*$.

#plate[
  #image("../art/differential-geometry-necks.svg", width: 83%, alt: "The graph of u divided by hyperbolic cosine u rises to a peak near 0.663 then approaches zero. A horizontal level at one-half intersects both branches. The profiles on the right show a broad neck and a narrow neck for those roots.")
][At $h/R=1/2$ a small $u$ gives a broad neck since $a=h/u$. The larger root gives a thin neck between the same four points of a vertical section.]

For a numerical check, substitution puts $u^*$ between $1.1996$ and $1.1997$. At the maximum $tanh u^*=1/u^*$, hence $q(u^*)=sqrt((u^*)^2-1) approx 0.663$. For positive $h/R$ below this value we get two stationary rotational graphs, at it one, above it none. The ratio uses *half* the distance between rings.

== Test an actual competitor

At $u=1$ set $h=a$ and $R=a cosh 1$. The catenoid has $v=cosh(z/a)$. Its area is
$ 2pi integral_(-a)^a r v d z=2pi a^2 integral_(-1)^1 cosh^2 t d t
=2pi a^2 (1+sinh 1 cosh 1). $
Two flat disks filling the rings separately have area $2pi a^2 cosh^2 1$. Divide the first area by the second to get $1/(cosh^2 1)+tanh 1 approx 1.182$. Allowing disconnected films, the disks beat this stationary film. Even among connected piecewise smooth competitors one can join two punctured disks with a sufficiently narrow tube.

#practice[
+ On a horizontal plane over a disk, vary the height to $t f(x,y)$ with $f$ smooth and zero on the rim. Compute the first and second area derivatives at zero. What does the second say for nonzero $f$?
+ For the catenoid $r=a cosh(z/a)$, compute the principal curvatures with the normal of Lesson 8 and find $K$ at the waist.
+ For the helicoid $Y$ above find $b,H,K$ with $N=(Y_u times Y_v)/norm(Y_u times Y_v)$. Compare $K$ with that of $C$.
+ Let $R=2$ and $h=1$. Bracket the two positive roots of $q(u)=1/2$ to within $0.01$ by substitution. Give a corresponding interval for each neck radius.
+ Derive the catenoid to two-disk area ratio for general $u=h/a$. Prove that it first equals 1 at the unique positive root of $2u=1+exp(-2u)$. Explain how a thin tube gives a connected competitor when the ratio exceeds 1.
][
+ The slopes are $t f_x$ and $t f_y$. By the graph formula the density is $sqrt(1+t^2 norm(nabla f)^2)$. Its first derivative vanishes at zero and its second derivative there is $norm(nabla f)^2$. Integrating gives $A'(0)=0$ and $A''(0)=integral norm(nabla f)^2 d x d y$. This is positive for any nonzero $f$, since a zero integral forces a zero gradient everywhere and then a constant equal to its boundary value. The plane is a strict local minimum along each such variation.
+ Here $r'=sinh(z/a)$, $v=cosh(z/a)$ and $r''=v/a$. Thus $k_s=-1/(a v^2)$ and $k_theta=1/(a v^2)$. Their product is $-1/(a^2 v^4)$ and equals $-1/a^2$ at the waist.
+ The cross product gives $N=((sinh u) Z-e_theta)/(cosh u)$. The pure second derivatives point along $e_r$ and the mixed derivative is $(cosh u)e_theta$. Thus $b=mat(0,-1;-1,0)$. Since $g=(cosh^2 u)I$, the trace of $g^(-1)b$ is zero and its determinant is $-1/(cosh^4 u)$. Hence $H=0$ and $K$ matches the catenoid for $a=1,z=u$.
+ At $0.58,0.59$ the values of $q$ are about $0.4945,0.5004$. At $2.12,2.13$ they are about $0.5017,0.4992$. Monotonicity gives one root in each open interval. Since $a=1/u$, the broad neck has radius between $1/0.59$ and $1/0.58$, the thin one between $1/2.13$ and $1/2.12$.
+ Integrate $cosh^2 t$ from $-u$ to $u$ to get $u+sinh u cosh u$. Divide by $cosh^2 u$. Equality to 1 requires $u=cosh u (cosh u-sinh u)=(1+exp(-2u))/2$. The left side increases from zero and the right side decreases from 1 toward $1/2$, so there is just one crossing. Remove a radius $epsilon$ disk from each center and connect the holes by a cylinder of height $2h$. Its addition gives total area $2pi R^2-2pi epsilon^2+4pi h epsilon$, tending to the two-disk area as $epsilon$ tends to zero.
]

= Differentiate a moving tangent vector

A unit tangent to the equator of a sphere changes constantly in space. To someone walking around that equator, has the arrow turned left or right? We need a derivative that counts only the change within the surface.

== Project back to the tangent plane

A tangent vector field $V$ along $gamma(t)$ assigns a tangent vector at $gamma(t)$ for each $t$. It may have different values on two visits to the same point. Treat it first as an ordinary vector in space and differentiate. Its *covariant derivative* along the curve is the tangential component
$ D_t V=V'-(V' dot N)N. $
Differentiating $V dot N=0$ gives $V' dot N=V dot S(gamma')=b(gamma',V)$. This recovers a formula for the entire derivative.

#plate[
  #image("../art/differential-geometry-project.svg", width: 99%, alt: "A tangent arrow moving along a circular arc has a derivative toward the center. On the right a general derivative is resolved into its tangent projection and the component in the normal direction.")
][$V'=D_t V+b(gamma',V)N$. For an equator traversed at unit speed, $V=T$ gives $D_t T=0$, since its change is radial.]

Projection is linear. For a scalar function $f$, the ordinary product rule therefore gives $D_t (f V)=f' V+f D_t V$. For two tangent fields $V,W$, normal components drop out when taking an inner product with either field. Consequently
$ d/(d t) g(V,W)=g(D_t V,W)+g(V,D_t W). $
This is *metric compatibility*. It will let us track angles without looking at the surrounding space.

#worked[Roll a constant vector around a cylinder][
  In the cylinder coordinates of Lesson 5 move around a circle with $u=t$ and $v=0$. Take $V=X_u$. The derivative $V'=-N/R$ for the outward normal is nonzero, yet $D_t V=0$. This agrees with unrolling the cylinder. In the plane the same arrow is constant.
]

== Let the basis move

In coordinates $x^1,x^2$, write $partial_i$ for the coordinate vector $X_i$. Its action on a function is the corresponding partial derivative. Use a repeated upper and lower index to indicate a sum from 1 to 2, for example
$ V=V^j partial_j=V^1 partial_1+V^2 partial_2. $
The functions $V^j (t)$ give components in this moving basis. Define the *Christoffel symbols* $Gamma^k_(i j)$ by splitting
$ X_(i j)=Gamma^k_(i j) X_k+b_(i j)N. $
The two lower indices can be interchanged because mixed derivatives agree. Differentiate $V^j X_j$ along the curve with coordinates $x^i (t)$ and project away the normal term.

#idea[The coordinate rule][
  $ (D_t V)^k=(V^k)'+Gamma^k_(i j) (x^i)' V^j. $
  First differentiate the components. Then include the motion of their basis. For a field defined in a neighborhood, $nabla_U V$ denotes this derivative in the direction of a vector $U$, using any curve with that velocity. The chain rule ensures the same result.
]

Such a derivative rule is called a *connection*. It is linear in the direction, with $nabla_(partial_i) partial_j=Gamma^k_(i j) partial_k$.

== Recover every coefficient from the metric

Set $C_(i j l)=X_(i j) dot X_l=g_(l k) Gamma^k_(i j)$. Write out three derivatives using the product rule.
$ partial_i g_(j l) &= C_(i j l)+C_(i l j), \
  partial_j g_(i l) &= C_(i j l)+C_(j l i), \
  partial_l g_(i j) &= C_(i l j)+C_(j l i). $
Add the first two equations and subtract the last. Only $2C_(i j l)$ remains. Multiply by the inverse metric entries $g^(k l)$ to solve.
#idea[Christoffel symbols from a metric][
  $ Gamma^k_(i j)=1/2 g^(k l) (partial_i g_(j l)+partial_j g_(i l)-partial_l g_(i j)). $
  The index $l$ is summed. Each of $i,j,k$ is fixed while computing one symbol. The inverse entries belong to the inverse *matrix*. Taking reciprocals of individual entries would generally give different numbers.
]

== Why the rule belongs to the surface

The preceding cancellation used two properties. First, the inner product has the derivative rule of metric compatibility. Second, in a coordinate frame $nabla_(partial_i) partial_j=nabla_(partial_j) partial_i$. This symmetry is called *zero torsion* of the connection. It concerns interchanging coordinate directions and is separate from the torsion of a space curve in Lesson 2.

These two requirements determine the connection uniquely, because the cancellation determines all coefficients and the product rule gives everything else. Conversely, the formula for $Gamma$ is symmetric in $i,j$. Substituting it back into the first equation for $partial_i g_(j l)$ verifies compatibility for the basis and hence for all fields.

This works on an abstract *Riemannian surface*, a smooth two-dimensional space with a smooth positive definite metric in each chart, related on overlaps by Lesson 5. Indeed compatibility concerns inner products and is independent of coordinates. To check symmetry after a coordinate change $x=x(y)$, write $A^i_a=(partial x^i)/(partial y^a)$. The derivative of the new $b$th basis vector in the new $a$th direction has old components
$ (partial^2 x^k)/(partial y^a partial y^b)+Gamma^k_(i j) A^i_a A^j_b. $
They are symmetric in $a,b$. Thus the connection constructed in one chart also meets both requirements in another. Uniqueness makes the constructions agree. This *Levi-Civita connection* is intrinsic, so every local isometry preserves it.

#plate[
  #image("../art/differential-geometry-polar.svg", width: 97%, alt: "Two identical rightward red arrows sit at different points of a polar grid. One is split into a radial component cosine theta and a component minus sine theta in the angular unit direction.")
][Components can change even when the vector is constant. In polar coordinates $partial_theta$ has length $r$, so the coefficient of this basis vector includes an extra division by $r$.]

#worked[A fixed arrow in polar coordinates][
  On the plane $g$ has diagonal $1,r^2$. Only $partial_r g_(theta theta)=2r$ contributes to the Christoffel formula. The nonzero symbols are
  $ Gamma^r_(theta theta)=-r, quad Gamma^theta_(r theta)=Gamma^theta_(theta r)=1/r. $
  Along $r=2,theta=t$, express the constant Cartesian vector $(1,0)$ in this basis. Its components are $V^r=cos t$ and $V^theta=-(sin t)/2$.

  The radial derivative component is $-sin t-2 V^theta=0$. The angular component is $-(cos t)/2+V^r/2=0$. The basis motion cancels the changing components exactly.
]

== A useful diagonal metric

For $g$ with diagonal $1,rho(s)^2$ in coordinates $s,theta$ the same computation uses $partial_s g_(theta theta)=2rho rho'$. The only possibly nonzero symbols are
$ Gamma^s_(theta theta)=-rho rho', quad Gamma^theta_(s theta)=Gamma^theta_(theta s)=rho'/rho. $
They apply to every regular surface of revolution in the coordinates of Lesson 8. The normal or height function never enters.

For example, split the motion of $partial_s$ along a parallel at unit angular speed. Its components stay $1,0$, yet $D_t partial_s=(rho'/rho)partial_theta$. Its rate of change within the tangent plane has magnitude $abs(rho')$. On a sphere this falls to zero at the equator and approaches 1 near either pole.

#block(breakable: false)[
#worked[Why the word “coordinate” matters][
  In the Euclidean half-plane $x > -1$ take $U=partial_x$ and $V=(1+x)partial_y$. They form a basis at every point. In Cartesian coordinates all Christoffel symbols vanish. The product rule then gives
  $ nabla_U V=partial_y, quad nabla_V U=0. $
  How can this happen with zero torsion? The symmetry applies to coordinate fields. These two fields cannot come from a single coordinate chart.

  Start at $(0,0)$ and use each field as velocity for a short time $h>0$. Traveling first with $U$ and then with $V$ ends at $(h,(1+h)h)$. The reverse order ends at $(h,h)$. The difference is a vertical displacement $h^2$. Two coordinate steps in a chart would reach the same point in either order. Rescaling a basis vector by a function can destroy this property.
]
]

#practice[
+ Use plane polar coordinates. For $t>0$, let $r=t$, $theta=t$ and $V=partial_theta$. Find $D_t V$. Check by converting the vector to Cartesian coordinates before differentiating.
+ Show that if $D_t V=D_t W=0$ and both start as unit vectors, the angle between them is constant.
+ For the metric with diagonal $1,rho(s)^2$, set $e_1=partial_s,e_2=partial_theta/rho$. Compute all four derivatives $nabla_(e_i) e_j$.
+ On a surface with $g_(i j)=exp(2 f) delta_(i j)$ in coordinates $u,v$, find the two components of $nabla_(partial_u) partial_u$ and $nabla_(partial_u) partial_v$. Here $delta_(i j)$ is 1 when $i=j$ and zero otherwise.
+ Let $X(t,q)$ describe a smooth two-parameter family of points on a surface. Express the fields $V=partial_t X$, $W=partial_q X$ in local coordinates and prove $D_t W=D_q V$. Why is zero torsion important?
][
+ The components of $V$ are $0,1$. The correction terms give $D_t V=-t partial_r+(1/t)partial_theta$. In Cartesian coordinates $V=t(-sin t,cos t)$. Differentiating gives $(-sin t,cos t)-t(cos t,sin t)$, exactly the same vector.
+ Apply compatibility to $g(V,V)$ and $g(W,W)$. Each derivative is zero and both lengths remain 1. Applying it to $g(V,W)$ gives zero again. This inner product is the cosine of the angle in $[0,pi]$, so the angle stays fixed.
+ In the $e_1$ direction $nabla_(e_1) e_1=0$, and differentiating $1/rho$ cancels the term $(rho'/rho^2)partial_theta$ to give $nabla_(e_1) e_2=0$. In the $e_2$ direction the scale is constant. The mixed symbol gives $nabla_(e_2) e_1=(rho'/rho)e_2$. The radial symbol divided by $rho^2$ gives $nabla_(e_2) e_2=-(rho'/rho)e_1$.
+ Since $g^(-1)=exp(-2 f) I$, the scale factors cancel and each metric derivative contributes twice a derivative of $f$. For two $u$ directions, the $u$ component is $f_u+f_u-f_u=f_u$ and the $v$ component is $-f_v$. For $u,v$ the components are $f_v,f_u$, respectively, since the mixed metric entry is zero.
+ Write $x^i (t,q)$ for the coordinates. Then $V^i=partial_t x^i$ and $W^i=partial_q x^i$. The $k$ component of $D_t W$ is $partial_t partial_q x^k+Gamma^k_(i j) V^i W^j$. Interchanging $t,q$ preserves the first term by smoothness. It preserves the second because the lower indices of $Gamma$ are symmetric. With an antisymmetric part that cancellation could fail.
]

= Which paths go straight?

A straight line in a plane combines three properties. A traveler can keep a constant velocity along it. A small perturbation of a segment with fixed endpoints changes its length only to second order. And the segment is shortest between its ends. On a surface we must distinguish local straightness from the outcome of a global race.

== The equation of free motion

Call a smoothly parametrized curve a *geodesic* if
$ D_t gamma'=0. $
Metric compatibility gives $d/(d t) g(gamma',gamma')=2g(D_t gamma',gamma')=0$. Thus it has constant speed. For a surface in space the acceleration is entirely normal. On a plane in Cartesian coordinates the equation says simply $gamma''=0$.

#idea[Geodesic equations][
  In a chart, take $V=gamma'$ in the coordinate rule. With dots for time derivatives we get a second-order system
  $ dot.double(x)^k + Gamma^k_(i j) dot(x)^i dot(x)^j=0, quad k=1,2. $
  Here $dot(x)^i$ means the time derivative of coordinate $x^i$. The right way to start a geodesic is to specify its position and initial velocity.
]

Indeed, putting $y^k=dot(x)^k$ turns this into a first-order system for position and velocity. The right sides are smooth. We use the ordinary differential equation theorem that such a system has a unique local solution through any initial state, depending smoothly on that state and time. Existence for all times is a separate matter. In the open unit disk with the Euclidean metric, a unit-speed ray from the center has only one unit of forward time before leaving the disk.

#worked[The same track with a different clock][
  For $eta(t)=gamma(f(t))$ the product and chain rules give
  $ D_t eta'=f''gamma'+(f')^2 D_s gamma' $
  with quantities on the right evaluated at $s=f(t)$. If $gamma$ is a nonconstant geodesic, $eta$ is a geodesic precisely when $f''=0$. Affine clocks preserve the equation, including clocks that reverse the motion.
]

== Minimize energy at fixed travel time

Let curves joining $P$ to $Q$ take time $T>0$. Write $v=norm(gamma')$ using the given metric. Define length and energy by
$ L=integral_0^T v d t, quad E=1/2 integral_0^T v^2 d t. $
Integrate the nonnegative square $(v-L/T)^2$. Expansion gives $2E-L^2/T>=0$, with equality exactly for constant speed on a smooth curve. Thus a shortest regular curve run at constant speed minimizes energy. We can now vary the path using an integrand that is smooth even at zero velocity.

#plate[
  #image("../art/differential-geometry-routes.svg", width: 98%, alt: "Several curves with common endpoints illustrate a variation field W. A second graph shows constant speed one and a varying positive speed with the same integral over one unit of time.")
][On the right, $1$ and $1-1/2 cos(2pi t)$ give the same length in one unit of time. The varying speed costs more energy. On the left, even the track changes.]

Take a smooth family $F(t,q)$ of curves with $F(t,0)=gamma(t)$ and fixed endpoints. Write $V=partial_t F$ and $W=partial_q F$. Then $W=0$ at the ends. At $q=0$ use compatibility and the interchange $D_q V=D_t W$ proved in Lesson 10. We get
$ E'(0)=integral_0^T g(D_q V,V) d t=integral_0^T g(D_t W,gamma') d t. $
Another application of compatibility is integration by parts. The endpoint term $g(W,gamma')$ vanishes at both ends, giving
$ E'(0)=-integral_0^T g(W,D_t gamma') d t. $

A geodesic therefore has stationary energy. Conversely, suppose $D_t gamma'$ is nonzero at some interior point. On a short interval in one chart choose $W=f D_t gamma'$ with $f$ smooth, nonnegative, supported there and positive at the point. Realize the field by adding $q W^i$ to each coordinate and keeping the rest of the curve fixed. This yields $E'(0)<0$. Thus stationarity for all variations forces the geodesic equation.

At a unit-speed curve the first variation of length is the same integral. Differentiating the square root of $g(V,V)$ divides the energy integrand’s derivative by speed, which here is 1. Hence the equation also characterizes stationary length at unit speed.

== Solve the equation on a sphere

On the sphere of radius $R$ centered at the origin, let $gamma$ be a unit-speed geodesic. Its acceleration is parallel to $gamma$. Differentiating $gamma dot gamma=R^2$ twice gives $gamma dot gamma''=-1$, so
$ gamma''=-gamma/R^2. $
For $gamma(0)=P$ and $gamma'(0)=U$, its unique solution is
$ gamma(s)=P cos(s/R)+R U sin(s/R). $
The orthogonal vectors $P,R U$ both have length $R$. The path is a *great circle*, cut by the plane through the center that they span. Conversely, this formula has normal acceleration and gives a geodesic.

#plate[
  #image("../art/differential-geometry-great.svg", width: 97%, alt: "Two points at the same northern latitude are joined on a sphere by a red latitude arc and a blue great-circle arc that bows northward. The central plane shows their angle alpha and the blue arc length R times alpha.")
][A map that straightens the latitude line can make the great circle look like a detour. Which route actually wins?]

== Prove a global lower bound

Let $p=P/R$ and $q=Q/R$. The angle $alpha=arccos(p dot q)$ lies in $[0,pi]$. A shorter great-circle arc has length $R alpha$. To compare it to every piecewise smooth route, write the route as $R n(t)$ with $norm(n)=1$. The angle to $p$ cannot change faster than $n$ moves on the unit sphere.

To make that last claim precise even at the poles, take $0<c<1$ and $a(t)=arccos(c p dot n(t))$. Since $n'$ is perpendicular to $n$, the component of $p$ along $n$ contributes nothing to $p dot n'$. The perpendicular part has length $sqrt(1-(p dot n)^2)$. Thus
$ abs(a')<= (c sqrt(1-(p dot n)^2))/sqrt(1-c^2 (p dot n)^2) norm(n')<=norm(n'). $
The last inequality follows on squaring because $c^2<=1$. Integrate on each smooth portion and add. The endpoint angle change is at most $L/R$. Letting $c$ increase to 1 gives $alpha<=L/R$ by continuity of the inverse cosine.

#worked[Where shortest ends][
  Two antipodes have $alpha=pi$ and every joining great semicircle reaches the bound $pi R$. Continue along one great circle another distance $epsilon$, with $0<epsilon<pi R$. The other way around it now costs $pi R-epsilon$ instead of $pi R+epsilon$. Our original traveler has followed the geodesic equation the whole time.
]

Therefore the sphere’s intrinsic distance, the infimum of lengths of joining paths, is $R arccos((P dot Q)/R^2)$. In Lesson 16 we will prove that every sufficiently short piece of a geodesic minimizes length on a general Riemannian surface.

#practice[
+ Compute both energies on the speed plot over $0<=t<=1$. Check the difference directly from the square involving the average speed.
+ On the cylinder of radius $R$, show that in a locally unrolled sheet the geodesics are exactly the paths of constant velocity, including velocity zero. Which nonconstant ones close up?
+ Verify in polar coordinates that $r=sqrt(a^2+t^2)$ and $theta=arctan(t/a)$ for $a>0$ solve both geodesic equations. What is the Cartesian track?
+ On a sphere of radius 2, points $P,Q$ have latitude $pi/4$ and longitude difference $pi$. Compare a half-parallel with the shortest route. Give a point halfway along that shortest route.
+ On the unit sphere at a point $P$, launch two geodesics with perpendicular unit velocities $U,V$. Find their intrinsic separation after each travels length $s$ for $0<=s<=pi$. Where is that separation greatest? Compare it to the separation in space.
][
+ Unit speed gives $E=1/2$. For the varying speed, the cosine averages to zero and its square averages to $1/2$. Thus the mean squared speed is $1+1/8=9/8$, so $E=9/16$. The squared deviation integrates to $1/8$. Half of this gives the energy difference $1/16$.
+ The metric in unrolled coordinates is $I$, so all symbols vanish. Thus $u=u_0+a t,v=v_0+b t$. Lifting from chart to chart keeps these rates, since chart copies differ by a constant horizontal shift. A return requires $b=0$ and $a t$ a multiple of $2pi R$. For $a!=0$ the first positive period is $(2pi R)/abs(a)$. These curves are circles.
+ The equations are $r''-r(theta')^2=0$ and $theta''+(2r'theta')/r=0$. We have $r'=t/r$, $r''=a^2/r^3$, $theta'=a/r^2$ and $theta''=-(2a t)/r^4$. Inserting them gives zero twice. Multiplying the cosine and sine by $r$ recovers $(a,t)$, a vertical line.
+ The parallel has radius $2 cos(pi/4)=sqrt(2)$, so its half-length is $pi sqrt(2)$. The two radius vectors have opposite horizontal components of length $sqrt(2)$ and equal vertical components $sqrt(2)$. Their dot product is zero. The central angle is $pi/2$, giving shortest length $pi$. The north pole lies in their plane with the origin and is an equal angular distance $pi/4$ from each.
+ Take the dot product of $P cos s+U sin s$ and $P cos s+V sin s$. Orthogonality leaves $cos^2 s$. The distance is $arccos(cos^2 s)$, maximal at $s=pi/2$ with value $pi/2$. In space the difference vector is $(U-V)sin s$, of length $sqrt(2) sin s$. For intrinsic distance $d>0$ this chord equals $2 sin(d/2)<d$. Its maximum is $sqrt(2)$, and both distances return to zero at $pi$.
]

= Where will the route turn?

Launch a geodesic at an angle to a meridian on a surface of revolution. As it approaches a narrower parallel, its heading changes. A single conserved quantity predicts where it can go, where it must turn and whether it might spend forever approaching one circle.

== A constant hidden in the angular equation

Use $s$ for profile distance, $theta$ for longitude and $t$ for time. A prime on $rho$ means a derivative in $s$. A dot denotes a derivative in $t$. For the metric $d s^2+rho(s)^2 d theta^2$ the symbols at the end of Lesson 10 give
$ dot.double(s)-rho rho' dot(theta)^2=0, quad
dot.double(theta)+2 (rho'/rho) dot(s) dot(theta)=0. $
Multiply the second equation by $rho^2$. The left side becomes the derivative of $rho^2 dot(theta)$. Thus
$ rho^2 dot(theta)=c $
for a constant $c$. For unit speed the metric gives $dot(s)^2+rho^2 dot(theta)^2=1$.

#plate[
  #image("../art/differential-geometry-clairaut.svg", width: 99%, alt: "A great circle leaves an equatorial point P at an angle to a meridian and reaches its northernmost point Q. A unit tangent at P is decomposed along a meridian and a parallel.")
][Measure $beta$ from the direction $e_1$ of increasing $s$ toward the direction $e_2$ of increasing $theta$. On this sphere take $s$ increasing northward.]

In that orthonormal basis the velocity has components $dot(s)$ and $rho dot(theta)$. Thus $cos beta=dot(s)$ and $sin beta=rho dot(theta)$. The extra factor $rho$ turns the rate of change of longitude into actual speed along a parallel.

#idea[Clairaut’s relation][
  For a unit-speed geodesic,
  $ rho sin beta=c, quad dot(s)^2=1-c^2/rho^2. $
  No part of this route can enter a region where $rho<abs(c)$. The larger the circular component at launch, the wider the narrowest permitted parallel.
]

== When equality is reached

For $c=0$ and $rho>0$, longitude is constant and the speed along a meridian is 1 in magnitude. Every meridian parametrized this way is a geodesic. A unit-speed parallel has $dot(s)=0$ throughout and $dot(theta)=plus.minus 1/rho$. It solves the first geodesic equation precisely when $rho'=0$ there.

If $c!=0$ and $rho=abs(c)$ at a particular time, the velocity is tangent to a parallel. To know what happens next we need the original equation, since squaring has lost the sign of $dot(s)$.
$ dot.double(s)=rho rho' dot(theta)^2=(c^2 rho')/rho^3=rho'/rho $
at that instant. If $rho'!=0$, then $s$ has a strict extremum. Travel resumes toward larger radius. If $rho'=0$, the parallel is itself a geodesic with those initial data. Uniqueness then keeps the traveler on it. A different geodesic can approach that state only as a limit in time.

#worked[Maximum latitude on a sphere][
  From the equator of a sphere of radius $R$, start $35 degree$ east of north. Then $c=R sin(35 degree)$. At latitude $v$ the radius of the parallel is $R cos v$. The northern turning point solves $cos v=sin(35 degree)$, so $v=55 degree$.

  Why must the path get there? Start at $(R,0,0)$ with velocity $(0,sin beta,cos beta)$. Lesson 11 gives height $R cos beta sin(t/R)$. Its first maximum occurs at $t=(pi R)/2$. The corresponding sine of latitude is $cos beta$, as predicted.
]

== A torus has two limiting circles

On the torus $R=3,a=1$ of Lesson 8, profile distance $s$ can be measured from the outermost equator. Then $rho=3+cos s$. The outer and inner equators are both geodesics. The possible radial motion depends on the initial heading.

#plate[
  #image("../art/differential-geometry-torusrange.svg", width: 98%, alt: "The radius curve three plus cosine s ranges from two to four. A horizontal line at three cuts out the accessible band from minus pi over two to pi over two, while the line at two just touches the inner equator.")
][The two ends of the horizontal axis correspond to the same inner equator. The shaded band belongs to $abs(c)=3$.]

#worked[A trapped route][
  Start at $s=0$ with $sin beta=3/4$ and $dot(s)>0$, giving $c=3$. The allowed region around the start is $-pi/2<=s<=pi/2$. At $s=pi/2$ the acceleration is $-1/3$, so the path turns back.

  To see that this takes finite time, put $F(s)=1-9/rho^2$. At the end $F=0$ and $F'=2 dot.double(s)=-2/3$ by the formula for acceleration. Near that end $F$ is bounded below by a positive multiple of $pi/2-s$. The time integral $integral (d s)/sqrt(F(s))$ converges, since $integral_0^1 x^(-1/2) d x=2$. The velocity stays bounded and the equations are smooth there, so the solution extends through the turn.
]

By the same reasoning it next reaches $s=-pi/2$, turns again and repeats its motion in $s$. The longitude increases throughout. Repetition of the profile distance alone does not guarantee a closed path. We must check the longitude gain too.

== A neck reached only in the limit

Consider the catenoid with neck radius 1, parametrized by height $z$. Its profile speed is $cosh z$, so signed distance from the waist is $s=sinh z$. Consequently $rho=cosh z=sqrt(1+s^2)$. Let $s_0>0$ and head toward the waist with $c=1$. Then
$ dot(s)=-s/sqrt(1+s^2), quad dot(theta)=1/(1+s^2). $

#plate[
  #image("../art/differential-geometry-neckroute.svg", width: 95%, alt: "A red path starts above the waist of a catenoid and winds down toward the blue waist circle. A graph of distance s to the waist against angle theta decreases rapidly at first and then approaches zero.")
][For an initial longitude of zero the graph remains above the horizontal axis for every finite angle. The broken portion of the path passes behind the surface.]

Reaching zero would require time $integral_0^(s_0) sqrt(1+s^2)/s d s$, which diverges by comparison with $1/s$. The decreasing distance must tend to zero, since at any positive limit its rate would stay bounded away from zero. The angular speed tends to 1, so the path winds around infinitely often.

We can even draw it without a numerical solver. Divide the two differential equations and verify
$ (d theta)/(d s)=-1/(s sqrt(1+s^2))=d/(d s) op("arsinh")(1/s). $
Here $op("arsinh")$ is the inverse hyperbolic sine, with derivative $1/sqrt(1+x^2)$. Starting at longitude zero, this gives
$ s=1/sinh(theta+op("arsinh")(1/s_0)). $
The same conserved quantity distinguishes a genuine turn from approach to a geodesic circle, provided we also examine the profile derivative.

== Closure takes an extra test

Suppose an oscillation goes from a simple turn $s_-$ to another $s_+$ and back, with $rho>abs(c)$ between. Divide angular speed by the positive profile speed on the outward leg. The return takes the same time at each radius and adds the same angular change. Over the full cycle we obtain
$ Delta theta=2 integral_(s_-)^(s_+) c/(rho sqrt(rho^2-c^2)) d s. $
Assume each $s$ in this interval gives a distinct parallel. On returning to the starting turn, the state repeats except for longitude. Rotational symmetry means every cycle adds the same $Delta theta$. Thus the geodesic returns with the same position and velocity precisely when $(Delta theta)/(2pi)$ is rational. This is a test for exact closure. A near return on a drawing can also arise from a close rational approximation.

#practice[
+ On a cone $rho=alpha s$, a unit-speed geodesic at $s=10$ heads inward with circular speed $3/5$. Find the least slant distance to the tip. Check by developing the cone into the plane.
+ Launch a unit-speed geodesic at latitude $pi/3$ on a sphere of radius 4, heading $pi/6$ east of north. Compute $c$ and the greatest latitude. Can it cross the equator?
+ On the torus $rho=3+cos s$, show that for $abs(c)<2$ a unit-speed geodesic starting with $dot(s)>0$ crosses the inner equator in finite time. What changes at $c=2$?
+ On the catenoid $rho=sqrt(1+s^2)$ start a unit-speed geodesic at $s=2$ toward the waist. Compare $c=1/2$ and $c=sqrt(2)$. For a turn, find its location and acceleration.
+ The closure integral on a torus gives $Delta theta=(8pi)/5$. Starting at one of the simple turns, after how many cycles does the state first repeat? Does an observed longitude gain of about $5.027$ radians prove this conclusion?
][
+ The constant has magnitude $10alpha(3/5)=6alpha$. At equality $alpha s=6alpha$ gives $s=6$. The radius derivative is positive, giving a genuine turn. Develop the route as a straight line in the plane, continuing into copies of the sector across any cut. Its perpendicular distance from the origin is the original length 10 times the magnitude of the sine of its angle with the radius, hence 6.
+ The starting parallel has radius $4 cos(pi/3)=2$, giving $c=2 sin(pi/6)=1$. At the northern limit $4 cos v=1$, so $v=arccos(1/4)$. The whole great circle crosses the equator twice per revolution, since its plane is distinct from the equatorial one and both contain the center.
+ The profile speed is at least $sqrt(1-c^2/4)>0$, so a profile distance of at most $2pi$ takes finite time. For $c=2$ a route off the inner equator has positive speed until the limiting radius. Near $pi$, put $x=pi-s$. Then $rho=2+x^2/2+O(x^4)$ and $1-4/rho^2=x^2/2+O(x^4)$. The time integral diverges like a positive constant times $integral_0^1 1/x d x$. The path approaches without crossing.
+ For $c=1/2$ the inward speed is at least $sqrt(3)/2$, so it reaches and crosses the waist. For $c=sqrt(2)$ equality $1+s^2=2$ first occurs at $s=1$. There $rho'=1/sqrt(2)$, so $dot.double(s)=rho'/rho=1/2$. This is a simple turn reached in finite time.
+ The gain in turns is $4/5$. Five cycles give four whole turns, and no smaller positive number of cycles gives an integer. A measurement to three decimals fits both rational and irrational multiples of $2pi$. For instance $(8pi)/5$ and $(8pi)/5+(pi sqrt(2))/10^5$ both round to $5.027$ but the second ratio to $2pi$ is irrational.
]

= Carry an arrow without steering

Paint an arrow on the floor of a moving platform. As the platform follows a curved path, the arrow will generally turn. Instead imagine a freely pivoting arrow that follows the changing tangent plane with no extra rotation in that plane. We now have the mathematics to specify the experiment.

== A rule along a path

A field $V$ along $gamma$ is *parallel* when $D_t V=0$. In a chart this means
$ (V^k)'=-Gamma^k_(i j) (x^i)' V^j. $
For a given smooth path this is a linear system of ordinary differential equations in the two components. Continuous coefficients on a compact parameter interval give a unique solution throughout for any initial vector. On a path crossing several charts, solve successively and use the same vector in the new basis at each join.

Mapping the starting vector to the final one is *parallel transport*. The map is linear because the equation is linear. Compatibility preserves all inner products, so it preserves lengths and angles. Changing the speed of traversal by an increasing smooth clock leaves the final vector unchanged, by the chain rule. Reversing the route gives the inverse map by uniqueness.

== Measure rotation against a frame

On an oriented patch choose a positively oriented orthonormal frame $e_1,e_2$. To construct one, normalize $partial_1$, remove that component from $partial_2$ and normalize the remainder, using positively oriented coordinates. Let $J$ be the positive quarter-turn $J e_1=e_2,J e_2=-e_1$. In space $J V=N times V$.

Differentiate the three inner products defining an orthonormal frame. Neither derivative has a component along its own unit vector, and the mixed components are opposites. Thus for every direction $U$,
$ nabla_U e_1=omega(U)e_2, quad nabla_U e_2=-omega(U)e_1. $
The *connection form* $omega$ is the signed rate at which the first arrow of the frame turns toward the second. It is linear in $U$. Such a quantity is a *one-form*. In coordinates we write
$ omega=P d u+Q d v, quad omega(gamma')=P u'+Q v'. $
Here $P=omega(partial_u)$ and $Q=omega(partial_v)$ are functions of position.

Write a unit arrow making an angle $alpha$ with $e_1$ as $V=(cos alpha)e_1+(sin alpha)e_2$. The derivative of the two coefficients contributes $alpha' J V$. The derivative of the frame contributes $omega(gamma') J V$.

#idea[Cancel the rotation of the frame][
  $ D_t V=(alpha'+omega(gamma')) J V. $
  For parallel transport the change of angle in this frame is
  $ alpha(b)-alpha(a)=-integral_a^b omega(gamma') d t=-integral_gamma omega. $
  In particular a nonconstant geodesic carries its own unit tangent parallel.
]

#plate[
  #image("../art/differential-geometry-rotate.svg", width: 95%, alt: "The same red unit arrow is measured against a blue basis and a green basis. The green basis is rotated by psi and the new angle of the arrow is alpha minus psi.")
][Rotating the frame changes the numerical angle. It leaves the arrow itself fixed.]

== What changes with the frame?

Rotate $e_1,e_2$ through a smooth angle $psi$ to obtain $f_1,f_2$. The preceding derivative formula applied to $f_1$ gives
$ omega_"new" (U)=omega(U)+d psi(U). $
Here $d psi(U)$ is the directional derivative of $psi$. The angle of the transported vector becomes $alpha-psi$. Its derivative loses exactly what the frame rotation gains.

Transport around a loop on an oriented surface preserves inner products and the orientation of an orthonormal pair by continuity. The resulting rotation in the starting plane is called *holonomy*. In any frame that returns to its initial position the signed angle is
$ -integral_gamma omega quad ("mod " 2pi). $
Two returning frames may differ by an extra whole number of turns.

#worked[One circuit of a cone][
  For the frame $e_1=partial_s,e_2=partial_theta/rho$ on a surface of revolution, Lesson 10 gives $nabla_(partial_s) e_1=0$ and $nabla_(partial_theta) e_1=rho' e_2$. Hence $omega=rho' d theta$. A parallel circle traversed once with increasing $theta$ gives transport angle $-2pi rho'$ in this frame.

  On the cone $rho=(3s)/4$ this angle is $-(3pi)/2$, equivalent to $pi/2$. The cone is locally flat away from its tip. Cutting it open explains how the turn arises.
]

#plate[
  #image("../art/differential-geometry-coneslide.svg", width: 99%, alt: "A three-quarter disk contains identical parallel arrows along an arc between two copies of A. Gluing the terminal radius to the initial one rotates the last arrow a quarter turn counterclockwise from the first.")
][On the plane development the arrow keeps a fixed direction. Carrying the edge at $A'$ back to $A$ rotates its vector through $pi/2$.]

A full turn on the punctured plane has $rho=s$, so the same polar frame gives $-2pi$ and the arrow returns unchanged. One may also calculate this using a fixed Cartesian frame for which $omega=0$. This is a case where the two return angles differ by an entire turn.

== A latitude on a sphere

Choose $s$ to increase *southward* from the north pole, and put $chi=s/R$. This angle is the colatitude. Then $rho=R sin chi$ and $z=R cos chi$. With increasing longitude as the second direction, $e_1 times e_2$ points outward. We find $rho'=cos chi$. Transport once around the latitude with increasing longitude gives
$ -2pi cos chi equiv 2pi(1-cos chi) quad ("mod " 2pi). $

#plate[
  #image("../art/differential-geometry-spherearrow.svg", width: 85%, alt: "Looking down at a circle centered at the north pole, the projected red arrows follow a circuit counterclockwise. At the rightmost starting point the final blue arrow points inward, opposite the first.")
][At colatitude $pi/3$ start pointing south. All arrows have unit length despite the varying projected lengths.]

#worked[Half a turn with no steering][
  Here $cos chi=1/2$, so an initial angle zero becomes $alpha=-theta/2$. At $theta=pi$ the arrow points opposite $e_2$. At $2pi$ it points opposite $e_1$. The free arrow has reversed.

  Integrate the area of the northern cap, using $d s=R d chi$. The result is $2pi R^2 (1-cos chi)$. Multiplying by $K=1/R^2$ gives exactly the second representative of the return angle above. Is this agreement a special feature of spheres?
]

#practice[
+ On a positively oriented plane, rotate the Cartesian frame counterclockwise by $psi=x y$. Transport an arrow from $(1,1)$ to $(2,3)$. Find its angle change in the moving frame and in Cartesian coordinates.
+ On the cone of Lesson 5 with $alpha=2/5$, start with a nonzero arrow and go around three times with increasing $theta$. What is the return angle in $[0,2pi)$? How many positive circuits first restore the arrow?
+ On the sphere at latitude $pi/6$ north, transport a unit arrow east around the parallel. What if the starting arrow points north? What happens after two circuits?
+ On the catenoid of Lesson 12 find the holonomy angle around $s=1$ with increasing $theta$ and the frame orientation of Lesson 8. Compare with the loop $s=-1$. What is the return map for the waist?
+ On the outward-oriented unit sphere follow shorter great-circle arcs from $(0,0,1)$ to $(1,0,0)$ to $(0,1,0)$ and back. Carry an arrow initially $(1,0,0)$ parallel on each arc, unchanged at corners. Find its final direction.
][
+ The moving frame has $omega=d psi$. Its integral is $psi(2,3)-psi(1,1)=6-1=5$, independent of path. The angle changes by $-5$ radians in that frame and by zero in the Cartesian frame.
+ One circuit gives $-(4pi)/5$. Three give $-(12pi)/5$, equivalent to $(8pi)/5$. A return after $m$ positive circuits needs $(2m)/5$ an integer. The first is $m=5$.
+ The colatitude is $pi/3$. The angle is $-pi$ for any initial arrow. In particular north goes to south. Two circuits give $-2pi$ and restore the arrow.
+ Here $rho'=s/sqrt(1+s^2)$. The signed answers in the chosen frame are $-sqrt(2) pi$ at 1 and $sqrt(2) pi$ at $-1$, inverse rotations. At zero the derivative vanishes, so transport is the identity.
+ On the first arc the arrow is the initial unit tangent. Geodesic transport brings it to $(0,0,-1)$. That same constant vector is tangent all along the equator, so its derivative there is zero. On the final arc it is the negative initial tangent. The arriving tangent at the north pole is $(0,-1,0)$, so the arrow ends at $(0,1,0)$, a positive quarter-turn.
]

= A quantity bending cannot change

Bend a sheet into a cylinder. The normal begins to turn, so the shape operator changes. Its determinant stays zero. Is there a reason the product should survive *every* bending that preserves the metric?

#plate[
  #image("../art/differential-geometry-bend.svg", width: 99%, alt: "A square grid in a plane, on a unit cylinder and on a unit sphere has two central coordinate curves picked out in blue and red. Gaussian curvature is zero on the first two and one on the last.")
][The two central curves on each patch meet at right angles and have matching lengths. A test of every possible map will use the surrounding neighborhoods.]

== An oriented unit of area

Work on a positively oriented patch with coordinates $u,v$ and an oriented orthonormal frame $e_1,e_2$. We need a way to record the small signed area swept out by an ordered pair of tangent vectors $U,V$. For two one-forms $a,h$ define their *wedge product* by a determinant
$ (a and h)(U,V)=a(U)h(V)-a(V)h(U). $
This is a two-form, a measurement linear in each argument that changes sign when they are interchanged. Taking the pair $d u,d v$ gives the determinant of the two coordinate columns.

Multiply by the area scale of Lesson 4. The resulting *area form* is
$ d A=sqrt(det g) d u and d v. $
It has value 1 on $e_1,e_2$, and on any ordered pair it gives the determinant of their components in this frame. When integrated using positive coordinates it gives ordinary area.

For a one-form $omega=P d u+Q d v$ define its *exterior derivative* by
$ d omega=(Q_u-P_v) d u and d v. $
It measures circulation per coordinate area. For a function $psi$ the one-form $d psi$ has coefficients $psi_u,psi_v$, so $d(d psi)=0$ by equality of mixed partials.

#plate[
  #image("../art/differential-geometry-wedge.svg", width: 96%, alt: "A counterclockwise coordinate rectangle with bottom and right sides red and return sides blue is mapped by the patch derivative to an oriented parallelogram of area dA.")
][The same signed determinant that scales circulation also scales area. A reversal of the order of the two directions changes their signs together.]

For a check under a coordinate change $u=u(r,s),v=v(r,s)$, the new coefficients are $P u_r+Q v_r$ and $P u_s+Q v_s$. Differentiate the second in $r$ and subtract the $s$ derivative of the first. Mixed second derivatives of $u,v$ cancel. The result is $(Q_u-P_v)(u_r v_s-u_s v_r)$, exactly the new coefficient of the same two-form.

== Compare two orders of differentiation

Use the connection form $omega$ of Lesson 13. Record also the normal components of the two frame derivatives in one-forms
$ a(U)=b(U,e_1), quad h(U)=b(U,e_2). $
Let $a_i=a(X_i)$, $h_i=h(X_i)$ and $omega_i=omega(X_i)$ with $X_1=X_u,X_2=X_v$. Thus $omega_1=P,omega_2=Q$. With ordinary derivatives in space,
$ partial_i e_1 &= omega_i e_2+a_i N, \
  partial_i e_2 &= -omega_i e_1+h_i N, \
  partial_i N &= -a_i e_1-h_i e_2. $
The last row follows from $d N=-S$. Take the component along $e_2$ after differentiating the first row again. In $partial_u partial_v e_1$, differentiating $Q e_2$ contributes $Q_u$. Differentiating $a_2 N$ contributes $-a_2 h_1$. The other order gives $P_v-a_1 h_2$. Equate them.
$ Q_u-P_v=-(a_1 h_2-a_2 h_1), quad d omega=-a and h. $

Evaluate $a and h$ on the orthonormal pair $e_1,e_2$. The two columns in its determinant are precisely the components of $S e_1,S e_2$. The determinant is $K$. Two alternating bilinear forms on a plane agree everywhere if they agree on one basis, by expansion. Hence $a and h=K d A$.

#idea[Gauss’s remarkable theorem][
  $ d omega=-K d A, quad K=-(Q_u-P_v)/sqrt(det g). $
  Both the orthonormal frame built from the coordinates and its covariant derivatives can be computed from the metric. Thus $K$ is determined by the metric and is preserved by every local isometry.
]

Rotating the frame adds $d psi$ to $omega$ and contributes zero to $d omega$. Reversing the orientation changes the signs of both the connection form for the reflected frame and the area form. Their quotient is unchanged. Even on a surface given only by a metric, the boxed equation now *defines* its Gaussian curvature.

For the plane $K=0$. For the sphere $K=1/R^2$. No open spherical patch can be made flat by a local isometry. For the cylinder, $H$ is nonzero while the plane has $H=0$. So the same argument would fail for the mean curvature.

== What happens to an arrow around a small loop?

#plate[
  #image("../art/differential-geometry-commute.svg", width: 91%, alt: "Two paths cross a coordinate rectangle from A to B. The red one moves first in u and then in v. The blue one moves in the opposite order. At B the transported vectors differ by an angle delta.")
][Transport one arrow to $B$ by both routes. Following red out and blue back traces the positive boundary. The angle $delta$ from $V_2$ to $V_1$ is clockwise here.]

For a coordinate rectangle, integrate $Q_u$ across it and $-P_v$ up it. By the one-variable fundamental theorem, the four edge integrals sum to $integral d omega$. The angle from blue to red is therefore, modulo $2pi$,
$ -integral_"boundary" omega=-integral_"rectangle" d omega=integral_"rectangle" K d A. $
#worked[A local curvature survey][
  Divide a small signed turn by the area. This gives the average of $K$, tending to its point value as the rectangle shrinks.

  For example, area $0.04$ and angle $-0.012$ radians give average $-0.3$, assuming $abs(K)<1$ to rule out whole turns. If $K$ varies by at most $0.02$, then $-0.32<=K<=-0.28$ throughout.
]

== When two covariant derivatives disagree

We will need a version of the same identity for a two-parameter family $F(t,q)$. Let $U=partial_t F$, $V=partial_q F$ and let $W$ be a tangent field along the family. Write $W=w^1 e_1+w^2 e_2$. If $w$ is the component column, $J$ acts on it by $J(x,y)=(-y,x)$. In the frame $D_t W$ has components
$ partial_t w+omega(U)J w. $
The rule for $D_q$ uses $omega(V)$ instead. Form the difference $D_t D_q W-D_q D_t W$. The mixed partials of $w$ cancel, the terms with one derivative of $w$ cancel in pairs, and the two products $omega(U)omega(V)J^2 w$ cancel. Only
$ (partial_t (omega(V))-partial_q (omega(U))) J W $
remains. Expanding as in the coordinate change above, the coefficient is $d omega(U,V)$. No independence of $U,V$ was needed.

#idea[The curvature operator][
  With the sign convention used here,
  $ D_t D_q W-D_q D_t W=cal(R)(U,V)W=-K d A(U,V) J W. $
  In particular $cal(R)(e_1,e_2)e_2=K e_1$. This is the Riemann curvature operator on a surface. Its value depends only on the three vectors at the point.
]

== An especially short formula

Suppose $g=exp(2 f)(d u^2+d v^2)$. Use $e_1=exp(-f)partial_u$ and $e_2=exp(-f)partial_v$. From Lesson 10,
$ nabla_(partial_u) partial_u=f_u partial_u-f_v partial_v, $
$ nabla_(partial_v) partial_u=f_v partial_u+f_u partial_v. $
Differentiating the factor $exp(-f)$ in $e_1$ cancels the first component in each case. Thus $omega=-f_v d u+f_u d v$. Since the area factor is $exp(2 f)$, we obtain
$ K=-exp(-2 f)(f_(u u)+f_(v v)). $

#worked[The metric of a round sphere in plane coordinates][
  Set $B=1+u^2+v^2$. Map the plane to the unit sphere by
  $ X=1/B (2u,2v,B-2). $
  Its squared norm is $(4(B-1)+(B-2)^2)/B^2=1$. It misses the north pole and has inverse $u=x/(1-z)$, $v=y/(1-z)$ on its image.

  Write $X=Z+(2/B)(u,v,-1)$ with $Z=(0,0,1)$. For a plane displacement $(a,b)$ put $m=u a+v b$. Then
  $ d X=2/B (a,b,0)-(4m)/B^2 (u,v,-1). $
  Squaring gives $(4(a^2+b^2))/B^2$ because the mixed term $-(16m^2)/B^3$ cancels the last square. Thus $f=ln 2-ln B$.

  Finally $f_u=-(2u)/B$, so $f_(u u)=-2/B+(4u^2)/B^2$. Adding the analogous $v$ derivative gives $-4/B^2$. The curvature formula gives $K=1$, as required.
]

#practice[
+ Starting with $omega=rho' d theta$, recover Lesson 8’s curvature formula from the metric.
+ Suppose the conformal metric has $f=u^2-v^2$. Find $K$. How does the answer change for $f=u^2+v^2$?
+ For $g=d u^2+exp(2u)d v^2$, orient by the coordinates. Find the signed holonomy around the positive rectangle $0<=u<=ln 2$, $0<=v<=1$, using both connection and curvature.
+ Verify the alternate expression $cal(R)(U,V)W=K(g(V,W)U-g(U,W)V)$ using an oriented orthonormal basis. Deduce that $cal(R)(U,V)W$ is perpendicular to $W$.
+ Take the normal components in the two mixed derivative comparisons for $e_1$ and $e_2$. Derive the *Codazzi equations* $d a=omega and h$ and $d h=-omega and a$.
][
+ The coefficients in $s,theta$ are $0,rho'$, giving $d omega=rho'' d s and d theta$. Since $d A=rho d s and d theta$, division gives $K=-rho''/rho$.
+ The sum of second derivatives in the first case is $2-2=0$, so $K=0$. In the second it is $2+2=4$, so $K=-4exp(-2(u^2+v^2))$. Two scale functions agreeing along a line can have very different second derivatives nearby.
+ Put $rho=exp u$ to get $omega=exp u d v$ and $K=-1$. The right edge contributes 2 and the left $-1$ to the line integral, with zero from the horizontal edges. The return angle is $-1$ radian. The area is $integral_0^(ln 2) exp u d u=1$, so the curvature integral is also $-1$.
+ Both expressions are alternating and bilinear in $U,V$, so take $U=e_1,V=e_2$. For $W=x e_1+y e_2$ the second expression gives $K(y e_1-x e_2)=-K J W$, as desired. A quarter-turn is perpendicular to the original vector and any scalar multiple remains orthogonal.
+ For $e_1$ the normal terms give $Q h_1+partial_u a_2=P h_2+partial_v a_1$. Thus the coefficient of $d a$ is $P h_2-Q h_1$. For $e_2$ they give $-Q a_1+partial_u h_2=-P a_2+partial_v h_1$, giving $-P a_2+Q a_1$ for $d h$. These are the stated wedge products.
]

= A plane where the rulers change

Use the ordinary upper half-plane $y>0$, but measure a small displacement by its Euclidean length divided by its height. A horizontal trip of coordinate length 3 costs just one unit at height 3. Should a traveler climb before heading east? The best route will combine both movements continuously.

#plate[
  #image("../art/differential-geometry-rulers.svg", width: 100%, alt: "At heights one, two and three, horizontal segments one, two and three coordinate units long all measure one. At right two routes with the same initial and final heights are compared.")
][The red horizontal segments on the left have equal lengths in the new metric. On the right the vertical path wins for points directly above one another.]

== Read the new metric

This model of the *hyperbolic plane* has
$ g=(d x^2+d y^2)/y^2, quad d A=(d x d y)/y^2. $
It is conformal to the Euclidean metric, so the ordinary angles on a drawing are correct. Take $f=-ln y$ in Lesson 14. We get $f_(x x)=0,f_(y y)=1/y^2$, hence
$ K=-y^2 dot 1/y^2=-1. $
No neighborhood on this surface is isometric to a flat sheet.

The area formula gives a useful check. The strip $0<=x<=1$, $1<=y<=b$ has area $integral_1^b 1/y^2 d y=1-1/b$. Let $b$ increase without bound. The entire infinite strip above height one has finite area 1. Its slices between heights $m$ and $m+1$ have areas $1/(m(m+1))$, a telescoping series. Yet a traveler climbing straight up its center never runs out of distance, as the next calculation shows.

#block(breakable: false)[
#worked[Vertical distance][
  Let $(x(t),y(t))$ run between heights $a,b>0$. Its hyperbolic length satisfies
  $ L=integral sqrt((x')^2+(y')^2)/y d t
    >=integral abs(y')/y d t >= abs(ln b-ln a). $
  The last inequality comes from integrating $y'/y$ before taking absolute values. A monotone vertical path attains the bound when the horizontal coordinates agree. Equality requires $x'=0$ on each smooth piece and one direction of vertical travel across all pieces, allowing stops.
]
]

Setting $y=a exp t$ on a vertical line gives unit speed for all real $t$. Each interval minimizes length, so this is a geodesic. Going down to the missing axis $y=0$ would cost infinite length because $ln y$ tends to negative infinity.

== Straighten a semicircle

Horizontal translations and positive dilations $(x,y) arrow.r (lambda x,lambda y)$ preserve the metric. A dilation multiplies both the Euclidean length and the height by $lambda$. For a less obvious isometry, write $p=(x,y)$ and use inversion about the unit circle,
$ I(p)=p/norm(p)^2. $
It preserves the upper half-plane and is its own inverse. For a displacement $w$ write $n=p/norm(p)$ and differentiate.
$ d I_p (w)=1/norm(p)^2 (w-2(n dot w)n). $
The parentheses reflect $w$ across the line perpendicular to $p$, preserving its norm. Both the length and the height acquire the factor $1/norm(p)^2$. Their ratio is unchanged, proving that $I$ is a global isometry.

A circle centered on the axis and passing through zero has equation $x^2+y^2=2c x$ with $c!=0$. On its upper semicircle inversion gives $X=x/(x^2+y^2)=1/(2c)$. Conversely the entire vertical line with that first coordinate maps back to the semicircle. For any other circle centered on the axis, first translate one endpoint to zero.

#plate[
  #image("../art/differential-geometry-inversion.svg", width: 100%, alt: "On a semicircle with center two and radius two, points P and Q have equal height. Inversion sends their arc to a vertical segment at one-quarter, where the image of P is three times as high as the image of Q.")
][The coordinate scales differ between the two panels. Inversion makes a curved distance calculation vertical.]

#worked[The shortest route between two points at equal height][
  For $P=(1,sqrt(3))$ and $Q=(3,sqrt(3))$ the squared norms are 4 and 12. They lie on $x^2+y^2=4x$. The inverted heights are $sqrt(3)/4$ and $sqrt(3)/12$ on $X=1/4$. Hence the arc is shortest with length $ln 3 approx 1.099$. Staying horizontal costs $2/sqrt(3) approx 1.155$.
]

== Classify all geodesics

Since isometries preserve the connection, vertical geodesics correspond to semicircles traversed at constant hyperbolic speed. For a complete classification, fix a position and a nonzero initial velocity. A vertical velocity determines a vertical line. For any other velocity the Euclidean normal line there meets the horizontal axis at a unique point. This is the center of the unique circle through the position with the prescribed tangent. Orient and parametrize its arc to match the given velocity. By uniqueness of the geodesic equation, these possibilities exhaust all nonconstant geodesics.

Two distinct points at unequal horizontal coordinates determine just one such semicircle. Its center lies where the Euclidean perpendicular bisector meets the axis. At equal horizontal coordinates use the vertical line. By reducing to the vertical case, the joining segment is uniquely shortest as a track.

#idea[Hyperbolic distance in coordinates][
  For $p=(x,y)$ and $q=(u,v)$ let $d(p,q)$ denote their distance. Then
  $ cosh d(p,q)=1+((x-u)^2+(y-v)^2)/(2y v). $
  Use the unique nonnegative solution since $cosh$ increases there.
]

To prove the formula, start on a vertical line. The left side is $cosh(ln(v/y))=1/2(v/y+y/v)$, exactly the right side. The right side is unchanged by translations along the axis. Under inversion the Euclidean squared distance becomes
$ norm(I(p)-I(q))^2=norm(p-q)^2/(norm(p)^2 norm(q)^2). $
Expand the square to verify this identity. The height product $y v$ is divided by the same factor. Translating and inverting a general semicircle therefore reduces both sides to the vertical case.

== How many parallels?

#plate[
  #image("../art/differential-geometry-parallels.svg", width: 93%, alt: "A vertical geodesic L on the left is crossed by the red semicircle through P. The black dashed semicircle approaches the same boundary endpoint as L. Green and blue geodesics through P avoid L entirely.")
][Here $L$ is the vertical line $x=0$. The blue semicircle has center $(3,0)$. Open circles mark endpoints on the excluded boundary.]

Say two complete geodesics are parallel if they have no common point in this plane. Through $P=(2,3/2)$ draw semicircles centered at $(c,0)$ with radius $r=sqrt((2-c)^2+9/4)$. For $c>0$ the circle stays away from $L$ if $r<c$, that is, if $c>25/16$. At equality its only common point with the Euclidean line is on the missing boundary. Thus infinitely many geodesics through $P$ are parallel to $L$. The two limiting examples sharing an end with $L$ are the dashed circle and the vertical through $P$.

== Draw a circle of given distance

For center $(0,1)$ set the distance formula equal to $cosh r$, where $r>0$ is the desired hyperbolic radius. Completing the square gives the Euclidean equation
$ x^2+(y-cosh r)^2=sinh^2 r. $
The Euclidean center of this circle is higher than the hyperbolic center. Its highest and lowest points have heights $exp r$ and $exp(-r)$, both a hyperbolic distance $r$ from $(0,1)$.

#worked[How long is the circumference?][
  Write $A=sinh r$ and $B=cosh r$. Parametrize the circle by $x=A sin t$, $y=B+A cos t$, for $-pi<=t<=pi$. The Euclidean speed is $A$. Hence the hyperbolic circumference is
  $ C=integral_(-pi)^pi A/(B+A cos t) d t. $
  Put $w=tan(t/2)$, so $cos t=(1-w^2)/(1+w^2)$ and $d t=2/(1+w^2) d w$. The integral becomes
  $ C=integral_(-infinity)^infinity (2A)/(B+A+(B-A)w^2) d w. $
  Rescale by $z=w sqrt((B-A)/(B+A))$. The factor outside is $(2A)/sqrt(B^2-A^2)=2A$, while the remaining integral of $1/(1+z^2)$ is $pi$. Thus $C=2pi sinh r$, larger than $2pi r$ for every positive radius.
]

#practice[
+ Find a unit-speed path from $(2,3)$ straight up to $(2,12)$. Give its travel time. Find a horizontal translation and dilation taking its starting point to $(0,1)$.
+ Through $(1,2)$ and $(5,4)$ find the shortest track. Compute its length using the distance formula.
+ For points $(-a,1),(a,1)$ with $a>0$, find the greatest height on their geodesic. Show their distance is $2 op("arsinh") a$ and grows more slowly than the horizontal cost $2a$.
+ Find the Euclidean center and radius of the hyperbolic circle centered at $(3,2)$ with hyperbolic radius $ln 2$. Find its hyperbolic circumference.
+ For the upper half-plane use $e_1=y partial_x,e_2=y partial_y$. Compute the connection form. Verify directly that the holonomy angle around the positively oriented rectangle $0<=x<=2$, $1<=y<=2$ equals the signed curvature integral, taking angles modulo $2pi$.
][
+ Set $x=2,y=3 exp t$. Its hyperbolic speed is $y'/y=1$. The final time satisfies $exp t=4$, so $t=ln 4$. Translate by $-2$ horizontally and divide both coordinates by 3 to take the start to $(0,1)$.
+ The center $(c,0)$ satisfies $(1-c)^2+4=(5-c)^2+16$, so $8c=36$ and $c=9/2$. The squared radius is $49/4+4=65/4$. Take the arc of this upper semicircle between the two points. Its length $d$ satisfies $cosh d=1+(16+4)/16=9/4$. Since $exp d=cosh d+sqrt(cosh^2 d-1)$, we have $d=ln((9+sqrt(65))/4)$.
+ Symmetry gives center zero and radius $sqrt(1+a^2)$, the maximum height. The formula gives $cosh d=1+2a^2=cosh(2 op("arsinh") a)$ by the double-angle identity. Thus $d=2 op("arsinh") a$. Its derivative $2/sqrt(1+a^2)$ is strictly below 2 for $a>0$ and tends to zero.
+ At $r=ln 2$ the values are $cosh r=5/4,sinh r=3/4$. Start with the circle centered hyperbolically at $(0,1)$, double both coordinates, then translate right by 3. Its Euclidean center becomes $(3,5/2)$ and its Euclidean radius $3/2$. The maps preserve hyperbolic lengths, so the circumference is $2pi(3/4)=(3pi)/2$.
+ With $f=-ln y$ we get $omega=-f_y d x+f_x d y=1/y d x$. The bottom contributes 2 and the top $-1$, the vertical edges zero. The holonomy is $-1$ radian, or $2pi-1$ as a positive angle. The area is $2 integral_1^2 y^(-2) d y=1$, so the integral of $K=-1$ gives $-1$.
]

= How neighboring geodesics separate

Send two travelers from the same point at unit speed, with launch directions separated by a very small angle. In the plane their separation grows essentially like distance times angle. On a sphere they meet again at the antipode. Can a local measurement of their separation reveal curvature before either gets that far?

== Turn initial vectors into endpoints

Write $gamma_v$ for the geodesic starting at a fixed point $p$ with initial velocity $v$. For $v$ small, define the *exponential map*
$ exp_p (v)=gamma_v (1). $
Why is one unit of time available? At $v=0$ the solution is stationary for all time. Smooth dependence in the differential equation theorem gives existence through time 1 for nearby initial data. Equivalently one can first solve for a common short time and then rescale the clock.

By uniqueness and the affine clock rule, $gamma_(t v) (1)=gamma_v (t)$ when both are defined. Therefore
$ d/(d t) exp_p (t v) bar.v_(t=0) =v. $
The derivative of $exp_p$ at the zero vector is the identity. The inverse function theorem makes $exp_p$ a smooth bijection with smooth inverse on some open disk around zero onto its image. Such an image is a *normal neighborhood* of $p$.

#worked[An explicit exponential map][
  Take a point $p$ on the unit sphere and a nonzero tangent vector $v$ of length $r$. Its initial direction is $v/r$. In one unit of time the ray travels length $r$. By the great-circle formula,
  $ exp_p (v)=(cos r)p+((sin r)/r)v. $
  Since $(sin r)/r$ tends to 1, the expression extends to $v=0$ with value $p$. Taylor expansion gives $p+v+O(r^2)$ there, showing the identity derivative directly. At $r=pi$ the direction term vanishes altogether.
]

#plate[
  #image("../art/differential-geometry-fan.svg", width: 100%, alt: "Radial launch directions in a tangent plane correspond to meridians beginning at the north pole of a sphere. The velocity T along a meridian is perpendicular to the angular variation W. The meridians meet again at the south pole.")
][The full meridians show what happens further along the rays. Initial vectors of length $pi$ on a unit sphere all reach the same antipode, well beyond a small normal neighborhood.]

== Change the launch angle

Choose a positive orthonormal basis at $p$. Put $u(theta)=(cos theta,sin theta)$ in that basis and
$ F(s,theta)=exp_p (s u(theta)), quad T=partial_s F, quad W=partial_theta F. $
Each ray is a unit-speed geodesic. The field $W$ measures the derivative of the endpoint as we vary the starting angle with $s$ fixed. To first order, a small angle change $delta$ gives a displacement $delta W$.

Metric compatibility, the geodesic equation and the interchange in Lesson 10 give
$ partial_s g(T,W)=g(T,D_s W)=g(T,D_theta T)=1/2 partial_theta g(T,T)=0. $
At $s=0$ all the points coincide, so $W=0$. Hence $g(T,W)=0$ all along the ray. This orthogonality of radial and angular motion is the *Gauss lemma* in two dimensions.

Since $T$ is parallel, the positively rotated unit vector $J T$ is parallel too. One can transport the pair and use preservation of angles and orientation. Write $W=j J T$ for a signed scalar $j=j(s,theta)$. Initially $j(0,theta)=0$. To find the derivative, use $D_s W=D_theta T$ at zero. The base point is fixed there, so this last derivative just differentiates the initial vector $u(theta)$ in the one plane. It equals $J u(theta)$, giving $j_s (0,theta)=1$.

== Differentiate once more

Use the curvature operator of Lesson 14 along $F$. It is here that the order of differentiation matters.
$ D_s D_s W &= D_s D_theta T \
 &= D_theta D_s T+cal(R)(T,W)T \
 &= K(g(W,T)T-g(T,T)W)=-K W. $
The term with $D_s T$ vanishes on every ray. Substituting $W=j J T$ now gives a scalar equation.

#idea[The Jacobi equation for angular separation][
  Along a ray from $p$,
  $ j_(s s)+K(F(s,theta)) j=0, quad j(0)=0, quad j_s (0)=1. $
  A variation field from a family of geodesics is called a *Jacobi field*. Here its length $abs(j)$ measures the spreading per radian of launch angle.
]

#plate[
  #image("../art/differential-geometry-jacobi.svg", width: 97%, alt: "At positive unit curvature the angular separation factor sine s starts tangent to the line j equals s, bends below it and returns to zero at pi. At negative unit curvature hyperbolic sine s curves above the same line.")
][Equal initial values and slopes let us compare the three geometries. At a positive value of $j$, the sign of $j_(s s)$ is opposite the sign of $K$.]

#worked[Three constant curvatures][
  For $K=0$ the solution is $j=s$. For $K=1/R^2$, solving the harmonic oscillator gives $j=R sin(s/R)$. For $K=-1/R^2$ the two exponential solutions combine to give $j=R sinh(s/R)$. In each case check the derivative at zero before choosing the coefficient $R$.

  The spherical solution first vanishes again at $s=pi R$. Here varying the initial direction produces zero first-order displacement at the endpoint. Such an endpoint is called *conjugate* to $p$ along the ray. The cylinder has $j=s$ on every ray, even though two different paths can reach the same point there.
]

== Why short geodesics really minimize

Choose $R_0>0$ so that $exp_p$ is a diffeomorphism on a neighborhood of the closed disk of radius $R_0$. Work in the image of this disk. For $0<s<=R_0$ the polar map has independent derivatives, since it is ordinary polar coordinates followed by an invertible smooth map. Thus $j$ stays positive there, starting with slope 1. By the Gauss lemma the metric is
$ d s^2+j(s,theta)^2 d theta^2. $
On any smooth path missing the center, the speed is therefore at least $abs(dot(s))$. We may use local angles even when the path winds. Only its single-valued radius matters in this bound.

#plate[
  #image("../art/differential-geometry-radial.svg", width: 96%, alt: "Inside a polar disk a red winding path and a blue radius join the center to q. In a second disk the red path hits the boundary first at B, already farther in radial distance than q.")
][The pictures are in the initial vector plane. There the radius is exactly the length traveled along the corresponding surface geodesic.]

Let $q$ have radius $0<r<R_0$. On a piecewise smooth path from $p$ to $q$ in this disk, take the last time it is at the center. From just after that time to arrival, integrate the speed bound and pass to the limit. The length is at least $r$. This argument avoids using the angle coordinate at the center itself. The radial geodesic has length exactly $r$.

What if the path leaves the disk or even the chart? It must first meet the image of the circle $s=R_0$. Indeed the closed disk has compact image, hence a closed one, and the interior maps to an open set. Stop at the first boundary point. By the same argument that portion already costs at least $R_0>r$. Thus the radial geodesic is shortest among all competing piecewise smooth paths. Equality inside requires angular speed zero away from the center and no backward radial motion, so the minimizing track is unique.

#block(breakable: false)[The short radius can be chosen uniformly for nearby starting points. In a local chart apply the inverse function theorem to $(x,v) arrow.r (x,exp_x (v))$ at $(p,0)$. Its derivative sends $(a,b)$ to $(a,a+b)$, hence is invertible. Restrict to a smaller product neighborhood. Continuity and positive definiteness of the metric there give a common small radius for the initial vector disks.]

== Curvature from a tape measure

Draw a circle of small intrinsic radius $r$ around $p$. The preceding argument identifies it with $F(r,theta)$ for one turn in $theta$. Its length is $C(r)=integral_0^(2pi) j(r,theta) d theta$. We need only the first few terms of $j$.

At zero the Jacobi equation gives $j_(s s)=0$. Differentiate that equation once. The term involving the derivative of $K$ is multiplied by $j=0$, leaving $j_(s s s)=-K(p)$ since $j_s=1$. Taylor expansion now gives
$ j(r,theta)=r-1/6 K(p) r^3+O(r^4). $
The error bound is uniform in $theta$ because all derivatives involved are continuous for small $r$ and a full compact set of directions. Integrate.
$ C(r)=2pi r-(pi/3) K(p) r^3+O(r^4). $
A positive curvature shortens the circumference to this order. A negative one lengthens it. On the unit sphere the exact $2pi sin r$ gives the same correction. On the hyperbolic plane the exact $2pi sinh r$ of Lesson 15 confirms the other sign.

#practice[
+ For radial geodesics on a sphere of radius $R$ find the circumference and area of the geodesic disk of radius $r<pi R$ with $r>0$.
+ Use the same expansion of $j$ to find the first correction to the area $pi r^2$ for a small disk on an arbitrary smooth surface.
+ On a cylinder of radius $a$, find the largest open disk about zero in the initial vector plane on which $exp_p$ is one-to-one. Explain why its boundary behavior differs from that on a sphere.
+ Along one ray suppose $K<=0$. Prove $j(s)>=s$ for every positive $s$ on which the ray is defined.
+ Suppose $K$ along a ray has $K(0)=k$ and derivative $K'(0)=m$. Find the coefficient of $s^4$ in $j$. Why does this term cancel when integrating over the launch angles?
][
+ For $0<s<pi R$ the great-circle formula gives a unique radial direction modulo $2pi$. Integrating $j=R sin(s/R)$ in angle gives $2pi R sin(r/R)$ on the circle. The area element is $j d s d theta$, so integrating in radius from zero gives $2pi R^2 (1-cos(r/R))$.
+ Integrate $2pi s-(pi/3)K(p)s^3+O(s^4)$ from 0 to $r$. The result is $pi r^2-(pi/12)K(p)r^4+O(r^5)$. The leading relative correction is $-(K(p)r^2)/12$.
+ In sheet coordinates $exp_p$ sends an initial vector to its translated endpoint rolled onto the cylinder. Distinct endpoints agree if their horizontal difference is a nonzero multiple of $2pi a$ and their heights match. The open disk of radius $pi a$ cannot contain such a pair. Any larger one contains $(pi a,0)$ and $(-pi a,0)$. At these boundary vectors the derivative is still invertible because rolling is locally isometric. At the spherical antipode an angular derivative vanishes.
+ Initially $j>0$ since its starting slope is 1. Until any first positive zero, $j''=-K j>=0$ so $j'>=1$ and $j(s)>=s$. Continuity makes a first positive zero impossible. The bound therefore holds throughout.
+ Differentiate $j''=-K j$ twice. At zero $j=0,j'=1,j''=0$, leaving $j^((4)) (0)=-2m$. Dividing by $4! =24$ gives coefficient $-m/12$. Opposite launch directions give opposite directional derivatives $m$ of the same scalar function $K$. Pairing angles $theta$ and $theta+pi$ cancels these coefficients.
]

= How much does the traveler steer?

A runner moving at constant speed around a latitude circle accelerates toward Earth’s axis. Part of that acceleration points straight into the ground. Only the rest is felt as a change of heading within the surface. Which part should we count when adding up the turns made around a boundary?

== A frame adapted to the surface

Along a unit-speed curve on an oriented surface in space, put $T=gamma'$, $L=J T=N times T$. The ordered triple $T,L,N$ is an orthonormal frame called the *Darboux frame*. Facing in direction $T$ with your head toward $N$, the vector $L$ points left. Since $T'$ is perpendicular to $T$, it has the form
$ T'=k_g L+k_n N, quad k_g=T' dot L, quad k_n=b(T,T). $
The coefficient $k_g$ is the signed *geodesic curvature*. Its positive sign means steering to the left.

#plate[
  #image("../art/differential-geometry-darboux.svg", width: 100%, alt: "A curve touches a plane at a point carrying the frame T, JT and N. In the plane perpendicular to T the curvature vector splits into a horizontal component along JT and a vertical one along N.")
][The principal normal $n$ of the curve exists when $kappa>0$. The frame $T,J T,N$ still works when the curve is straight in space.]

#idea[Two ways to bend][
  $ kappa^2=k_g^2+k_n^2, quad D_s T=k_g J T. $
  The second equation makes sense on any oriented Riemannian surface. A unit-speed path is geodesic precisely when $k_g=0$. Reversing travel changes the sign of $k_g$ and preserves $k_n$.
]

To check reversal, the velocity changes sign but the acceleration at corresponding positions is unchanged. The vector $L$ therefore reverses while the chosen normal stays put.

== Finish the frame equations

Define the *geodesic torsion* $tau_g=b(T,L)$. Resolve $N'=-S T$ into the two tangent directions. Differentiate the remaining orthogonality relations to get
$ T' &= k_g L+k_n N, \
  L' &= -k_g T+tau_g N, \
  N' &= -k_n T-tau_g L. $
In particular $tau_g=0$ exactly when $S T$ is parallel to $T$, including the zero case. These are principal directions. The frame equations use only the surface normal and the curve tangent, so they can be used through a zero of the space curvature.

#worked[A helix compares two kinds of torsion][
  On the cylinder of radius $R$ take the oriented basis $e_1$ around the cylinder, $e_2$ up the axis, so $N$ points outward. A constant heading $T=(cos beta)e_1+(sin beta)e_2$ gives a straight line on the unrolled sheet, so $k_g=0$.

  The principal values in this order are $-1/R,0$. Thus $S T=-((cos beta)/R)e_1$ and $L=-(sin beta)e_1+(cos beta)e_2$. Taking inner products yields
  $ k_n=-(cos^2 beta)/R, quad tau_g=(cos beta sin beta)/R. $
  For $-pi/2<beta<pi/2$ the helix can be written $(R cos t,R sin t,R t tan beta)$. Lesson 2 gives space torsion $(R tan beta)/(R^2+R^2 tan^2 beta)$, equal to $tau_g$ in this case.
]

Why do these two torsions agree here? Where $kappa>0$ write the principal normal as $n=(cos lambda)L+(sin lambda)N$. Then the binormal is $B=-(sin lambda)L+(cos lambda)N$. The frame equations give $n' dot B=lambda'+tau_g$, so
$ tau=tau_g+lambda'. $
For the nonvertical cylinder helix $n=-N$ and $lambda$ is constant. Along other curves that angle can change.

== The turn seen by a carried arrow

On a patch use the oriented frame of Lesson 13. Let $alpha(s)$ be a continuous heading angle of $T$ relative to $e_1$. The connection formula gives
$ k_g=alpha'+omega(T). $
If a parallel arrow has angle $beta$, then $beta'=-omega(T)$. Thus $k_g=(alpha-beta)'$. Integrating $k_g$ measures the heading gained relative to a freely carried arrow. This separates actual steering from rotation of the coordinate frame.

For a traveling clock $t$ with speed $v>0$, write $gamma'=v T$. The derivative is $D_t gamma'=v'T+v^2 D_s T$. Taking an inner product with $J gamma'=v J T$ gives the computation rule
$ k_g=g(D_t gamma',J gamma')/v^3. $
In the oriented plane this reduces to the determinant formula of Lesson 1.

#worked[A parallel around a bowl][
  Take the oriented meridian and parallel basis of Lesson 13 and follow a circle at fixed $s$ with increasing $theta$. Here $T=e_2$, so its frame angle $pi/2$ stays fixed. The connection form is $rho' d theta$. Each unit of arc length $ell$ advances $theta$ by $1/rho$, giving
  $ k_g=rho'/rho, quad integral_"circle" k_g d ell=2pi rho'. $
  On the sphere with colatitude $chi$ this is a signed total of $2pi cos chi$. It falls to zero at the equator and is negative in the southern hemisphere.

  The space curvature of this circle is $1/(R sin chi)$ and its outward normal curvature on the sphere is $-1/R$. Squaring and subtracting gives $(cos^2 chi)/(R^2 sin^2 chi)$, consistent with the value of $k_g$.
]

== Which side is inside?

Travel around a region so that the region stays to your left, the direction $J T$. This is the *positive boundary orientation*. It reverses when the surface orientation reverses. If the region has a hole, the boundary of the hole is traversed in the opposite sense to an outer boundary in a plane chart.

#idea[Changing the surface orientation][
  If $N$ changes sign while the path stays fixed, the convention for left reverses. Thus $k_g$ changes sign. If the path is a positive boundary, reversing the surface orientation also requires reversing travel to keep the region on the new left. The two sign changes cancel. The integral of $k_g$ along a positively oriented boundary is independent of the chosen surface orientation.
]

#plate[
  #image("../art/differential-geometry-annulus.svg", width: 94%, alt: "An annulus has a counterclockwise green outer boundary and a clockwise red inner boundary. Blue left-pointing normals both point into the annulus. On a tangent diagram green bends left and red bends right.")
][For a flat annulus, the outer circle contributes $2pi$ of signed steering, the inner circle $-2pi$, independent of their radii.]

== Include the turns at corners

At a corner the unit tangent jumps from an incoming direction to an outgoing one in the same tangent plane. Assume they are not opposite. Define the exterior angle $delta$ as the signed smaller turn from incoming to outgoing, in $(-pi,pi)$. A straight continuation contributes zero. For an interior angle $I$ with $0<I<2pi$ in positive boundary orientation,
$ delta=pi-I. $
Indeed the ray going back down the incoming edge points opposite the incoming tangent. Starting at the outgoing tangent, the positive sweep to that reversed ray through the interior is $I$.

#plate[
  #image("../art/differential-geometry-corners.svg", width: 90%, alt: "At a convex corner the dashed forward continuation turns left to the outgoing tangent. At a reentrant corner it turns right. The blue interior angle of the second corner exceeds pi.")
][The exterior turn shown in red is signed. At a reentrant corner $I>pi$, so $delta<0$. A parallel arrow remains unchanged at the instant of the turn.]

The total turn relative to a parallel arrow around a piecewise smooth boundary is the integral of geodesic curvature on the smooth arcs plus the sum of exterior angles. Next we will relate this number to the curvature of the entire region.

#worked[Why a horizontal line needs steering][
  On the hyperbolic upper half-plane $omega=1/y d x$. The horizontal path $(t,a)$, $a>0$, has constant frame angle zero and speed $1/a$. During travel through a coordinate interval of width $w$ the connection integral is $w/a$. The path has the same length $w/a$, so $k_g=1$ at every point. The leftward steering is toward increasing height. A geodesic with the same initial direction would start along a semicircle that drops below the horizontal line.
]

#practice[
+ For a spherical circle at colatitude $(2pi)/3$ on a sphere of radius 3, take the outward normal and travel eastward. Compute $k_n,k_g,kappa$ and the total signed steering. Check the sign geometrically.
+ A unit-speed surface curve has space curvature 5 and normal curvature 3. Determine its possible geodesic curvatures. If its principal normal has positive component along $J T$, what is the angle from $J T$ to $n$ in the $J T,N$ plane?
+ A unit-speed curve lies in a fixed plane that also contains the whole normal line to the surface at each point of the curve. Show that the curve is a geodesic. Does the argument require nonzero space curvature?
+ A flat L-shaped region has five right-angle convex corners and one reentrant angle $(3pi)/2$. Find each signed turn in positive traversal and their sum. What changes if a circular hole is cut in its interior?
+ For the conformal metric $exp(2 f)(d x^2+d y^2)$ let $T_0,k_0$ denote the Euclidean unit tangent and signed curvature of a regular plane curve. Derive $k_g=exp(-f)(k_0-nabla f dot J T_0)$ with the Euclidean gradient. Check it on a vertical line in the hyperbolic plane.
][
+ We have $sin chi=sqrt(3)/2$, $cos chi=-1/2$. Thus $k_n=-1/3$, $k_g=(cos chi)/(3sin chi)=-1/(3 sqrt(3))$ and $kappa=1/(3 sin chi)=2/(3 sqrt(3))$. The total is $2pi cos chi=-pi$. Facing east, left points north. The circle bends within the surface toward the nearer pole, here south.
+ Subtraction gives $k_g^2=25-9=16$, so $k_g=plus.minus 4$. The positive condition picks 4. In the indicated basis $n=(4/5,3/5)$, giving angle $arctan(3/4)$.
+ Assume one fixed affine plane contains the curve and is parallel to each normal vector $N$ along it. It is then spanned by the perpendicular vectors $T,N$ at each point. The acceleration lies in the plane and is perpendicular to $T$, so it is parallel to $N$. Its $J T$ component is zero, yielding the geodesic equation at unit speed. The argument allows zero acceleration as well.
+ Each convex corner gives $pi/2$ and the reentrant one gives $-pi/2$. The sum is $2pi$. The straight sides contribute zero. Removing the disk leaves the six turns unchanged and adds a clockwise boundary with total geodesic curvature $-2pi$. The new combined total is zero.
+ The conformal orthonormal frame gives the usual Euclidean heading angle. If $t$ is Euclidean arc length then $d s=exp(f)d t$. Thus the angle derivative in $s$ is $exp(-f) k_0$. Lesson 14 gives $omega(T_0)=-f_y x'+f_x y'=-nabla f dot J T_0$, which must also be scaled by $exp(-f)$ for the intrinsic unit tangent. Adding gives the formula. On a vertical line $k_0=0$ and the gradient of $-ln y$ is vertical, perpendicular to $J T_0$. Hence $k_g=0$.
]

= Turn once around a disk

Walk counterclockwise around a small circular table. Your total change of heading is $2pi$. Walk around a triangle made of three geodesic arcs on a sphere. Between corners you make no steering corrections. If the corners are all right angles, the turns add to just $(3pi)/2$. Where did the missing quarter-turn go?

== The kind of disk we will use

Let $D$ be the image of a closed round disk or a closed convex polygon in the plane under a smooth regular map $X$ that is a positive coordinate patch on a neighborhood of that region. This permits curved edges and many shapes. We will later add such pieces along shared edges. Assume every boundary arc is regular up to its endpoints. The positive boundary, written $partial D$, keeps $D$ on its left.

Write $s$ for arc length on each piece, $I_i$ for interior corner angles and $delta_i=pi-I_i$ for exterior turns. The sum over corners is zero for a smooth boundary. The claim we will prove is
$ integral_D K d A + integral_(partial D) k_g d s + sum_i delta_i=2pi. $
It combines measurements of the whole surface region, the smooth parts of its edge and the corners. This is the *Gauss–Bonnet formula* for our disk.

== Count a full turn in the plane

Parametrize the plane boundary positively. Include each corner by rotating the tangent from the incoming to the outgoing direction through the smaller signed angle while staying at the vertex. The resulting continuous direction makes one positive turn. For a round disk the tangent is a quarter-turn ahead of the radius. For a convex polygon with $n$ sides the $n-2$ triangles drawn from one vertex show that interior angles sum to $(n-2)pi$. Thus the exterior turns add to $n pi-(n-2)pi=2pi$.

The surface angle of a corner can differ from its coordinate angle. We must show the *total* heading change relative to a suitably chosen frame is still $2pi$. The tangent may turn even along the image of a straight edge.

== Keep track of a distorted corner

Use the orthonormal frame obtained by normalizing $X_u$ and then the component of $X_v$ perpendicular to $X_u$. In this frame $d X$ sends coordinate columns to frame components by a matrix
$ A=mat(a,h;0,d), quad a>0, quad d>0. $
The first column records the length of $X_u$. The second records the component of $X_v$ along $e_1$ and the length of the remaining component. The entries vary smoothly.

#plate[
  #image("../art/differential-geometry-triangular.svg", width: 99%, alt: "Two directions v and w on the unit circle bound a positive turn. Their images Av and Aw end on an ellipse. The angle changes, but the shorter turn from Av to Aw remains positive.")
][The matrix can shear and stretch the circle of unit vectors. Its triangular form keeps any direction from being sent to its exact opposite.]

For any nonzero column $v$, the direction of $A v$ differs from that of $v$ by a unique angle in $(-pi,pi)$. Indeed if the second component is nonzero it keeps its sign. Otherwise the first component keeps its sign. This angle correction varies continuously as the point and tangent change. At the end of a circuit it returns to its initial value, so it adds zero to the total heading change.

At a corner hold $A$ fixed while rotating the coordinate tangent. The image follows the intended smaller turn. To see this, take $v(t)=(cos t,sin t)$. The angle derivative of $A v(t)$ is
$ (det(A v,A v'))/norm(A v)^2=(det A)/norm(A v)^2>0. $
The angle rate formula follows by writing a plane vector in polar coordinates and taking its determinant with its derivative. An input turn smaller than $pi$ cannot send the image through a half-turn, since that would require two distinct directions on the short arc to have collinear images under an invertible matrix.

Thus the continuous heading $alpha$ measured in this frame, including its corner rotations, gains exactly $2pi$. On a smooth arc $k_g=(d alpha)/(d s)+omega(T)$. Summing arcs and corners gives
$ integral_(partial D) k_g d s+sum_i delta_i=2pi+integral_(partial D) omega. $

== Turn a boundary integral into an area integral

Write $omega=P d u+Q d v$ in the chart. Green’s theorem on the parameter region $B$ gives
$ integral_(partial D) omega=integral_B (Q_u-P_v) d u d v. $
Here is a direct verification for our regions. On each vertical slice integrate $-P_v$ from bottom to top. The result is the bottom value of $P$ minus its top value. Integrating in $u$ therefore gives the contributions of $P d u$ along the lower edge from left to right and the upper edge from right to left. Vertical edges contribute zero. For $Q_u$, horizontal slices give the right edge going up and left edge going down. Convexity ensures each slice is a single interval, and the finitely many corner levels do not affect the integrals.

By the Gauss equation of Lesson 14, $d omega=-K d A$. Substitute in the total heading formula and bring the area term to the left.

#idea[Gauss–Bonnet on a disk][
  $ integral_D K d A+integral_(partial D) k_g d s+sum_i (pi-I_i)=2pi. $
  In particular the holonomy angle around this positive boundary is $integral_D K d A$ modulo $2pi$. This follows from the same integral calculation applied to $-integral_(partial D) omega$.
]

A hole in a region affects the turning count. On an annulus in the flat plane the outer boundary contributes $2pi$ and the inner contributes $-2pi$. The surface integral vanishes. The right side for a disk would be incorrect there. We will determine the replacement by cutting and adding.

== Measure angle excess

For a geodesic triangle the edge integral vanishes. The formula reduces to
$ I_1+I_2+I_3=pi+integral_D K d A. $
On a sphere of radius $R$ this gives *angle excess* equal to area divided by $R^2$. On the hyperbolic plane of Lesson 15 the *angle defect* $pi-sum_i I_i$ equals the area. These statements apply to triangles meeting our chart hypothesis.

#plate[
  #image("../art/differential-geometry-octant.svg", width: 98%, alt: "A right triangle with coordinates u and v maps to the spherical region in the positive octant. Its three sides are quarter great circles with positive traversal from A to B to C.")
][The planar triangle has just one right angle. The spherical triangle has three. A positive radial projection gives the chart required for our proof.]

#worked[Three right angles][
  In the plane take $u,v>=0$, $u+v<=1$. Put $Y=(1-u-v,u,v)$ and $X=Y/norm(Y)$. This maps the triangle onto the first octant of the unit sphere. For the inverse divide a sphere point by the sum of its three coordinates and read off the second and third entries. The sum stays positive on a neighborhood of the octant. This gives a smooth chart with smooth inverse. At $(0,0)$ the derivatives of $X$ are $(0,1,0)$ and $(0,0,1)$, which give the outward orientation.

  Each edge lies in a plane through the center, so it is geodesic when traveled at constant speed. Each interior angle is $pi/2$. The excess $pi/2$ agrees with one eighth of the sphere’s area $4pi$. The last exercise of Lesson 13 found the return angle $pi/2$ independently.
]

== Put hyperbolic triangles in a chart

To check the hypothesis for the upper half-plane, set $B=1+x^2+y^2$ and change coordinates by
$ U=(2x)/B, quad V=1-2/B. $
Since $1-U^2-V^2=(4y^2)/B^2>0$, this maps into the open unit disk. The inverse is
$ x=U/(1-V), quad y=sqrt(1-U^2-V^2)/(1-V). $
This inverse is smooth on the whole open disk. Differentiation gives the forward Jacobian determinant $(8y)/B^3>0$.

#plate[
  #image("../art/differential-geometry-klein.svg", width: 96%, alt: "In the upper half-plane a vertical segment and two circular arcs bound a geodesic triangle. In a detail of disk coordinates the three sides become straight segments.")
][The new coordinates straighten the geodesics. Read the angles from the conformal upper half-plane picture, since the second map can change angles.]

Vertical lines $x=c$ go to $U=c(1-V)$. For a semicircle $(x-c)^2+y^2=r^2$, divide the expanded equation by $B/2$ and substitute to get
$ 1+V-2c U+(c^2-r^2)(1-V)=0. $
Thus any nondegenerate hyperbolic triangle with three finite vertices is the image of a plane triangle by the inverse chart. This justifies the defect formula for these triangles.

#practice[
+ A geodesic pentagon on a sphere of radius 3 fits in one such chart and has all interior angles $(2pi)/3$. Find its area.
+ A geodesic triangle in the hyperbolic plane has angles $pi/3$, $pi/4$, $pi/6$. Find its area and the signed return angle for positive traversal modulo $2pi$.
+ Check the disk formula on a spherical cap of colatitude $chi$, $0<chi<pi$. Give one reason the coordinate failure of longitude at the pole causes no difficulty.
+ For the positive boundary of $0<=x<=2$, $1<=y<=2$ in the upper half-plane, find each of the three terms in Gauss–Bonnet.
+ In the pictured hyperbolic triangle let $A=(0,1)$, $B=(1,1)$ and $C=(0,sqrt(2))$. Find the angles and verify that the defect equals the area by direct integration.
][
+ For $n$ geodesic sides the exterior sum is $n pi-sum I_i$. Thus $integral K d A=sum I_i-(n-2)pi$. Here the difference is $(10pi)/3-3pi=pi/3$. Dividing by $K=1/9$ gives area $3pi$.
+ The angles sum to $((4+3+2)pi)/12=(3pi)/4$, giving defect and area $pi/4$. The signed curvature integral is $-pi/4$, so the return angle is $-pi/4$ or $(7pi)/4$.
+ The area term is $2pi(1-cos chi)$ by Lesson 13. Positive travel is eastward. Lesson 17 gives the boundary term $2pi cos chi$, with no corners. The sum is $2pi$. For the unit sphere, reflect the chart of Lesson 14 across the equator. Its height becomes $(1-u^2-v^2)/(1+u^2+v^2)$, so the cap is covered by the round disk $u^2+v^2<=tan^2 (chi/2)$. Scaling covers any radius.
+ The area term is $-1$ by Lesson 15. The bottom travels right with $k_g=1$ over length 2. The top travels left with $k_g=-1$ over length 1. The vertical sides are geodesics, so the edge total is 1. Conformality gives four right angles and exterior sum $2pi$. The three terms add to $2pi$.
+ The lower circle has center $(1/2,0)$ and radius $sqrt(5)/2$, and the upper one has center zero and radius $sqrt(2)$. Write $a=arctan(1/2)$. The tangent to $A B$ rises at angle $a$ at $A$ and falls at angle $-a$ at $B$. The interior angles are $pi/2-a$ at $A$, $pi/4-a$ at $B$ and $pi/2$ at $C$. The defect is $2a-pi/4$. Integrating $1/y^2$ vertically between the arcs leaves $integral_0^1 (1/sqrt(1+x-x^2)-1/sqrt(2-x^2))d x$. Complete the first square as $5/4-(x-1/2)^2$. The inverse sine integrals give $2 arcsin(1/sqrt(5))-pi/4=2a-pi/4$.
]

= Add triangles, lose the seams

A sphere and a torus have strikingly different total curvatures. We integrated the sphere and found $4pi$. On a round ring torus as much curvature was negative as positive. Could a dent or a long, narrow handle spoil the cancellation? We will add the disk formula over a whole surface and watch every interior edge disappear.

== State exactly what is being added

Let $M$ be a compact oriented smooth surface, possibly with piecewise smooth boundary. Assume a finite *triangulation* is given, with each face the smooth regular image of a closed plane triangle by a chart as in Lesson 18. For a boundary chart assume smooth extension of its metric just beyond the triangle. Edges may curve. Distinct faces are disjoint or share a vertex or one full edge. Each boundary corner is a vertex with $0<I_p<2pi$. At a vertex, the incident sectors fill the local surface once with no gap or overlap.

We use these hypotheses directly. The existence of suitable triangulations in greater generality is a separate topological theorem. For the examples below we can exhibit the pieces.

#plate[
  #image("../art/differential-geometry-seams.svg", width: 100%, alt: "Two curved triangles traverse their common seam in opposite directions. At right six triangular sectors meet around a vertex, and their angles together give a full turn.")
][An interior edge is seen twice. An interior point in a face is seen once. The corner angles around an interior vertex make $2pi$.]

Write $F$ for the number of faces, $E$ for edges and $V$ for vertices. Split $V=V_i+V_b$ into interior and boundary vertices. Let $E_b$ count boundary edges. The smooth portions of the boundary are oriented with the surface on the left.

== Add the geometric terms

Each face gives $2pi$ on the right of the disk formula. The area integrals sum to $integral_M K d A$, because the seams have zero area. On any interior edge the two faces give opposite directions of travel with the same surface orientation. Their signed geodesic curvatures are negatives by Lesson 17, and the two length elements agree. Only the original boundary integral survives.

Each triangular face gives three terms of the form $pi-I$. Summed over all corners of all faces, the $pi$ terms give $3pi F$. At interior vertices the subtracted angles sum to $2pi V_i$. At a boundary vertex $p$ they sum to the interior angle $I_p$ of $M$ there. A subdivision point on a smooth arc has $I_p=pi$. Thus
$ integral_M K d A+integral_(partial M) k_g d s
+3pi F-2pi V_i-sum_(p " on boundary") I_p=2pi F. $
Move the face and interior terms to the right. To recover actual exterior angles add $pi V_b$ to both sides. This gives
$ integral_M K d A+integral_(partial M) k_g d s+sum_p delta_p
=pi(2V_i+V_b-F). $

== Add the combinatorial terms

Count incidences between faces and edges. Each face uses three edges, an interior edge belongs to two faces, and a boundary edge belongs to one. Hence
$ 3F=2(E-E_b)+E_b=2E-E_b. $
The boundary is a union of closed circuits, with the same number of vertices as edges. Thus $E_b=V_b$. Substituting $V=V_i+V_b$ and $2E=3F+V_b$ gives
$ 2(V-E+F)=2V_i+V_b-F. $

#idea[Gauss–Bonnet for a triangulated surface][
  The *Euler characteristic* is $chi(M)=V-E+F$. We have proved
  $ integral_M K d A+integral_(partial M) k_g d s+sum_p delta_p=2pi chi(M). $
  Only the boundary corners enter the sum. On a closed surface, meaning compact with empty boundary, the entire left side is just $integral_M K d A$.
]

The left side makes the count independent of the chosen triangulation. Conversely, changing the metric keeps the count fixed. Thus even stretching a closed surface leaves its total Gaussian curvature unchanged.

== Two closed surfaces

#worked[Eight spherical octants][
  Cut a sphere by the three coordinate planes through its center. Each of the eight octants is a chart triangle by Lesson 18, after rotating and scaling. There are six axis endpoints and twelve quarter-circle edges, so $chi=6-12+8=2$. The formula gives $4pi$ for every smooth metric on this sphere. There must be a point of positive curvature, even on a severely dented example.
]

#plate[
  #image("../art/differential-geometry-torusglue.svg", width: 96%, alt: "A three by three grid of squares is split by nine diagonals. Matching arrows identify top with bottom and left with right. On a ring torus the two colored seam curves meet at one point.")
][Use one periodic coordinate around the tube and one around the axis. Opposite sides of the square represent the same curves. All four corners become one vertex.]

#worked[Count across the joins][
  Parametrize a ring torus by its two angles, each ranging over a full turn. The left picture shows the coordinate square. Each small triangle spans at most one third of a turn in either coordinate, so the angular patch is injective and regular on a neighborhood of that triangle, including across a cut.

  With periodic indexing, each coordinate has three distinct grid positions. Thus $V=9$. From each vertex count the edge forward in the horizontal, vertical and diagonal directions, giving $E=27$ with each edge counted once. The nine squares give $F=18$. Hence $chi=9-27+18=0$. The total Gaussian curvature of any smooth torus with this triangulation is zero, agreeing with Lesson 8.
]

== Assemble more complicated surfaces

When two triangulated surfaces are glued along matching boundary circles, count shared vertices and edges only once. A circle with $m$ edges has $m$ vertices. The corrections cancel in $V-E+F$, and no faces are shared. Euler characteristics therefore add in this gluing. Take compatible subdivisions for all counts.

An $n$-gon triangulated by diagonals has $n$ vertices, $n+(n-3)$ edges and $n-2$ faces, giving $chi=1$. For a smooth round disk, compare the integrated formula above with Lesson 18 on the disk itself to get the same count. Capping a boundary circle by such a disk adds 1. Removing an open disk from a closed surface subtracts 1.

To form a *connected sum* of two closed oriented surfaces, remove an open disk from each and identify the boundary circles in opposite boundary orientations. The count becomes $chi_1+chi_2-2$. Starting with a sphere and taking a connected sum with a torus $g$ times constructs a surface with $g$ handles and characteristic $2-2g$. For a smooth metric on this closed surface,
$ integral_M K d A=4pi(1-g). $
We need no classification of surfaces to apply the construction. The counting argument gives the result for exactly the surfaces built this way.

== What is hiding at a cone tip?

The cone $rho=alpha s$ with $0<alpha<1$ has $K=0$ off the tip. Its full development has sector angle $2pi alpha$. On an annular portion $s_0<=s<=s_1$ with $s_0>0$, the two boundary integrals are $2pi alpha$ and $-2pi alpha$ by Lesson 17. Their sum agrees with $chi=0$ for an annulus, obtained by removing one disk from a disk.

#plate[
  #image("../art/differential-geometry-deficit.svg", width: 99%, alt: "An annular sector filling three quarters of a circle has oppositely traversed red and green circular edges. Identifying its two straight radii gives an annulus with the tip removed.")
][For $alpha=3/4$ the cut leaves a gap of angle $pi/2$. The annulus at right records the identifications and orientation, with the tip outside the region.]

The tip is singular. To use the disk formula replace its neighborhood by a smooth cap agreeing with the cone near the join.

#worked[Round the tip and account for every radian][
  On the rounded disk the positive outer boundary still has total steering $2pi alpha$. The disk formula forces
  $ integral_"cap" K d A=2pi(1-alpha) $
  since the conical portion contributes zero. This agrees with the missing sector angle and, modulo $2pi$, with the cone’s return rotation.

  To construct a cap, write $r$ for profile distance from its center. Choose a smooth tangent angle $phi(r)$ equal to zero near $r=0$ and increasing to the constant $arccos alpha$ near $r=L$. For instance integrate a positive smooth bump supported between $L/4$ and $(3L)/4$ and normalize its total to $arccos alpha$.

  Integrate $rho'=cos phi$, $z'=sin phi$ from $rho(0)=0$. Near the center this is a flat disk. Near $L$ it is a straight profile with precisely the cone’s slope. Translate vertically to match the cone at radius $rho(L)$. The belt formula of Lesson 8 gives $2pi(rho'(0)-rho'(L))=2pi(1-alpha)$ again. Shrinking $L$ concentrates this fixed integral in arbitrarily little area.
]

The cap integral is the *angle defect* at the ideal tip, where $K$ itself is undefined.

#practice[
+ A closed oriented triangulated surface has 14 vertices and 32 faces. Find its number of edges and its total Gaussian curvature. If built from a sphere by adding handles, how many were added?
+ A torus has two open disks removed. Its boundary circles are smooth geodesics. Calculate the total curvature. What area would it have at constant curvature $-1$?
+ Prove that a closed torus with $K>=0$ everywhere must have $K=0$ everywhere. What changes if it has at least one point with $K>0$ and no global sign assumption?
+ A smooth disk agrees with a cone near a rim of radius 6 at slant distance 10 from the ideal tip. Find the disk’s curvature integral and the return angle for two positive circuits of the rim.
+ On a closed triangulated polyhedral surface assign each vertex the defect $2pi$ minus the sum of incident face angles. Without rounding, prove that all defects sum to $2pi chi$. Verify this for a cube with its faces cut into triangles.
][
+ Every edge has two incident faces, so $2E=3 dot 32=96$ and $E=48$. Thus $chi=14-48+32=-2$ and the integral is $-4pi$. Solving $2-2g=-2$ gives two handles.
+ Removing two open disks gives $chi=0-2=-2$. Both boundary integrals vanish and there are no corners. Hence the curvature integral is $-4pi$. If $K=-1$ the integral is minus the area, so the area would be $4pi$.
+ The integral on a closed torus is zero. A positive value at one point makes the integral on a small neighborhood positive by continuity. Nonnegative values elsewhere would then contradict the total. With no sign restriction, positivity at one point therefore forces negativity somewhere else.
+ The ratio is $alpha=6/10=3/5$. The required integral is $2pi(1-3/5)=(4pi)/5$. Each circuit gives this angle modulo $2pi$, so two give $(8pi)/5$ or $-(2pi)/5$.
+ Summing over vertices gives $2pi V-pi F$ because each flat triangle contributes total angle $pi$. Since $3F=2E$, this is $2pi(V-E+F)$. At each cube vertex, splitting the squares along diagonals preserves the angle sum $(3pi)/2$. Each defect is $pi/2$ and the eight give $4pi$. With six new diagonals, $V-E+F=8-18+12=2$, as expected.
]

= Can a survey tell two bowls apart?

An instrument follows one of the parallels marked on a smooth bowl of revolution. It measures distance traveled and carries a tangent arrow parallel by the rule of Lesson 13. When it returns to its starting point, we compare the arrow with its original direction. The instrument has no way to measure vertical depth or inspect the outside of the bowl.

The bowl is one of two designs, both rotational graphs rising from a horizontal bottom. Can the return angle distinguish them? Start with one survey on the rim. Then design a second survey that settles the question.

#plate[
  #image("../art/differential-geometry-bowls.svg", width: 100%, alt: "A green paraboloid and a blue spherical cap have the same circular opening. Identical arrows at the front of each rim point up their meridians, and a black arrow indicates the direction around the rim.")
][Start with the arrow pointing up the meridian. Make a full circuit counterclockwise as viewed from above. Use the upward normal.]

== Stage 1. Make the comparison fair

Let $r$ be distance from the axis and fix a scale $a>0$. Both designs have outer radius $b=a sqrt(3)$. Their heights above their own bottoms are
$ z_P (r)=r^2/(2a), quad z_S (r)=2a-sqrt(4a^2-r^2), quad 0<=r<=b. $
The second equation gives the lower part of a sphere of radius $2a$. Both graphs are smooth even at the axis, as substitution of $r^2=x^2+y^2$ shows.

If $a$ is unknown, measure the rim circumference $C_b=2pi b$. It gives $a=C_b/(2pi sqrt(3))$. At the rim the heights are $(3a)/2$ and $a$, so a depth gauge could settle the matter. We will use only measurements within the surface.

#plate[
  #image("../art/differential-geometry-profiles.svg", width: 96%, alt: "With the profile bottoms aligned the parabola reaches a greater height than the circular arc. With the rims aligned the profiles have the same tangent there but separate toward the axis.")
][Both panels use equal horizontal and vertical scales. In the second panel the spherical profile is translated upward by $a/2$.]

The slopes $(z_P)'=r/a$ and $(z_S)'=r/sqrt(4a^2-r^2)$ are both $sqrt(3)$ at the rim. This equality will make several apparently different tests give the same answer.

== Stage 2. Predict the rim reading

Use $s$ for meridian distance from the bottom and write
$ w(r)=(d r)/(d s)=1/sqrt(1+z'(r)^2). $
In the notation of Lesson 8, $r=rho(s)$ and $w(r)=rho'(s)$. Here $0<w<=1$. At every positive radius the orthonormal basis consisting of the rising meridian and the increasing circular direction is positively oriented. Lesson 13 gives $omega=w d theta$.

Let $Phi(r)$ denote the signed return angle with the representative $0<=Phi(r)<2pi$. Since $w>0$, the angle $-2pi w$ is represented by
$ Phi(r)=2pi(1-w(r)). $
The boundary steering of Lesson 17 is $2pi w(r)$. By Gauss–Bonnet the integral of $K$ over the disk inside that circle is exactly $2pi(1-w(r))$, even before reduction modulo $2pi$. The disk here is a regular graph over a closed plane disk.

#worked[What the first test establishes][
  At the outer radius each slope is $sqrt(3)$, so both designs have $w=1/sqrt(1+3)=1/2$. The free arrow reverses in both cases. The total steering is $pi$ on both rims. Each bowl also has total curvature $pi$. Repeating the same loop any number of times gives identical results.
]

== Stage 3. See what the rim conceals

The metric in $r,theta$ coordinates is $(d r^2)/w^2+r^2 d theta^2$. Apply Lesson 8, remembering to differentiate the radius twice in *meridian distance*.
$ K=-(rho'')/rho=-(w w')/r, quad d A=(r/w) d r d theta. $
Here $w'$ denotes the derivative in $r$. This also shows why the curvature integral only depends on the end slopes. The product $K d A$ simplifies to $-w' d r d theta$.

For the two graphs let $x=r/a$. Substituting their slopes gives
$ w_P =1/sqrt(1+x^2), quad w_S =sqrt(1-x^2/4). $
Use $w w'=1/2 (w^2)'$ and $(d x)/(d r)=1/a$. Thus
$ K_P=1/(a^2 (1+x^2)^2), quad K_S=1/(4a^2). $
At the bottom the values follow by continuity. At the rim $K_P=1/(16a^2)$, a quarter of $K_S$. There is no local isometry of neighborhoods matching these rim points.

#plate[
  #image("../art/differential-geometry-integral.svg", width: 100%, alt: "Against radius divided by a, scaled pointwise curvature of P decreases from one to one sixteenth and crosses the constant one quarter for S at one. The cumulative turns for P and S differ at one but agree at the rim.")
][Read the dark dashed lines at $r=a$. The bowls have equal $K$ there and different return angles. At the rim the angles agree and $K$ differs by a factor of four.]

== Stage 4. Choose an inner circle

Using a tape, find the parallel with circumference $C_b/sqrt(3)$. Its radius is $a$, so $x=1$. The predicted turns in radians are
$ Phi_P=2pi(1-1/sqrt(2)) approx 1.840, quad Phi_S=2pi(1-sqrt(3)/2) approx 0.842. $

#plate[
  #image("../art/differential-geometry-turntest.svg", width: 91%, alt: "Starting from a horizontal black arrow, the paraboloid return arrow is rotated just past a right angle. The spherical cap arrow is rotated only about half a right angle.")
][Positive angles in radians. Even a test of whether the final arrow points past a right angle would distinguish the two exact readings.]

#worked[Allow for two sources of uncertainty][
  Suppose the chosen circumference is within 2 percent of its target and the arrow reading is within $0.10$ radians of the true angle. The dimensionless radius then lies between $0.98$ and $1.02$. Both $w$ functions decrease, so each predicted angle increases with radius.

  For a measured angle $M$, the worst cases give the bounds
  $ "On " P quad M>=2pi(1-1/sqrt(1+0.98^2))-0.10>1.69, $
  $ "On " S quad M<=2pi(1-sqrt(1-1.02^2/4))+0.10<0.98. $
  The right-angle test still separates them. A reading of $1.25$ would prompt a check of the design assumption and the error limits.
]

== Stage 5. Recover an unknown profile

Suppose we can survey all parallel circles of a smooth rotational graph with finite slope and rising height. From $C=2pi r$ we know $r$. From the return angle in $[0,2pi)$ we know $w=1-Phi/(2pi)$. The range $0<w<=1$ selects this representative uniquely. We can now reconstruct
$ s(r)=integral_0^r 1/w(t) d t, quad
z(r)-z(0)=integral_0^r sqrt(1/w(t)^2-1) d t. $
The first integral uses the definition of $w$. The second solves that definition for the nonnegative slope. Without a choice of rising or falling, reflecting the profile vertically would preserve every reading.

#idea[An independent check with a tape][
  Since $C(s)=2pi rho(s)$, differentiation gives $C'(s)=2pi w$. The return angle in the stated range is $2pi-C'(s)$. In a careful survey, estimate the derivative from the circumferences of nearby circles and their meridian separation. Compare it with the arrow result.
]

We have answered two different questions. One boundary survey measures the integral of the curvature inside it. A family of nested surveys carries enough information to recover an entire rising rotational profile up to an additive height constant.

#practice[
+ Take $a=4$. Give the outer and target circumferences. At the target, a reading is $0.91$ radians. Which design fits the stated uncertainty bounds? Exhibit a choice of radius and reading error.
+ Compute the two principal curvatures of both surfaces at the rim. Which one agrees, and why?
+ Find the meridian distances from the bottom to the target circle for $P$ and $S$. Use them to design a second test requiring just a tape.
+ For an unknown rising bowl let $Phi(r)=2pi(1-1/sqrt(1+9r^2))$ in a fixed unit of length. Reconstruct its height above the bottom and its Gaussian curvature, including the value at the center.
+ Among circles indexed by $x=r/a$, find where the separation $Phi_P-Phi_S$ is largest. Show that a unique interior maximum exists, bracket its location and compare with $x=1$.
+ A colleague estimates $K$ by dividing the return angle by the length of the boundary. Diagnose the units. Give an estimator of pointwise curvature from the difference of two nearby surveys and justify its limit as the gap shrinks.
][
+ The outer and target circumferences are $8pi sqrt(3)$ and $8pi$. At $r=4$, $S$ predicts $0.842$ to three decimals. An error of $+0.068$ gives $0.91$ to this precision. All readings on $P$ exceed $1.69$.
+ On $P$, $(z_P)''=1/a$ and $1+((z_P)')^2=4$ at the rim. Lesson 8 gives $k_s=1/(8a)$ and $k_theta=sqrt(3)/(2sqrt(3)a)=1/(2a)$. On $S$ the upward normal points toward the center, giving both values $1/(2a)$. Equal rim slopes and equal radii force equal circular normal curvature. The second profile derivatives can differ.
+ For $P$ the distance divided by $a$ is $integral_0^1 sqrt(1+x^2) d x=(sqrt(2)+ln(1+sqrt(2)))/2 approx 1.148$ by Lesson 4. For $S$ it is $integral_0^1 1/sqrt(1-x^2/4) d x=2 arcsin(1/2)=pi/3 approx 1.047$. Divide the measured meridian length by $a$ inferred from circumference. At the exact target, $1.10$ separates the ratios even with errors up to $0.04$.
+ Inversion gives $w=1/sqrt(1+9r^2)$. Thus $z'=sqrt(9r^2)=3r$ for $r>=0$, giving height $(3r^2)/2$. Also $w w'=-(9r)/(1+9r^2)^2$, so $K=9/(1+9r^2)^2$ off the axis. At zero the limit 9 agrees with the determinant of the bottom Hessian $3I$.
+ Divide the difference by $2pi$. Differentiation gives $x((1+x^2)^(-3/2)-1/(4sqrt(1-x^2/4)))$. The first term decreases and the second grows. Their difference goes from $3/4$ to $-3/8$, so there is one interior maximum. Put $y=x^2$. Equating the positive terms and squaring gives $(1+y)^3=16-4y$, or $y^3+3y^2+7y-15=0$. Substitution gives opposite signs at $1.22$ and $1.23$, putting $x$ between $sqrt(1.22)$ and $sqrt(1.23)$. Bisection gives $x approx 1.109$. The separation is then $1.021$ radians versus $0.999$ at 1.
+ The quotient has units of inverse length, while $K$ has units of inverse area. Divide $Phi(r+h)-Phi(r)$ by $2pi integral_r^(r+h) t/w(t) d t$, the annulus area. Using the same representatives as in Stage 2, we get average $K$ on this annulus. By continuity and rotational symmetry it tends to $K(r)$ as $h$ decreases to zero. At the center use $Phi(0)=0$.
]
