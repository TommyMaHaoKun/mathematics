#import "../press.typ": *
#show: course.with("algebraic-geometry", 19, 24, [Can two curves meet twice at a single point?])
#start[You can factor polynomials over the complex numbers, use bases of vector spaces and work with ideals and quotient rings. We recall the ring facts as we use them.][Pass between equations and geometric objects, compute tangent spaces, prove the plane Bézout theorem and follow four intersections as they merge.]
#let Aff=math.bb("A")
#let Proj=math.bb("P")
#let Spec=math.op("Spec")
#let regular=math.cal("O")
#let read-more(url,name)=link(url,text(fill:accent,name))

= Count the meetings

Draw the parabola $y=x^2$. Put a ruler across it horizontally and lower the ruler. Keep a record of the intersections. Something happens at the instant the ruler touches the bottom of the curve. The two points coincide and then disappear.

#plate[
  #image("../art/algebraic-geometry-pencil.svg",width:99%,alt:"The line y equals one crosses the parabola twice, y equals zero touches the vertex, and y equals negative one lies below the real graph.")
][The plots show real coordinates. The equation of the moving line is $y=t$.]

Eliminate $y$. A meeting is determined by a root of $x^2-t=0$. For $t=1$ the roots are $1$ and $-1$. At $t=0$ the factor $x$ occurs twice. At $t=-1$ the roots are $i$ and $-i$. These last two points $(i,-1)$ and $(-i,-1)$ have no place on the real sketch, yet each satisfies both equations.

== Choose the space before counting

Throughout this book the ground field is $CC$ unless we specify otherwise. Two properties matter immediately. Every nonconstant one-variable polynomial splits into linear factors, by the fundamental theorem of algebra. Also $CC$ is infinite, so a polynomial that vanishes at every input in $CC$ is the zero polynomial in one variable. We will extend that last test to several variables.

A point in *affine space* $Aff^n$ is an ordered list of $n$ complex coordinates. A polynomial $f$ in the ring $CC[x_1,…,x_n]$ can be evaluated at any such point. For a collection $S$ of polynomials write

$ V(S)={p in Aff^n mid(|) f(p)=0 " for every " f in S}. $

Each $V(S)$ is an *affine algebraic set*. We abbreviate $V({f,g})$ to $V(f,g)$. The ambient space matters. The equation $x=0$ specifies one point on the affine line, a whole line in $Aff^2$ and a plane in $Aff^3$.

#pagebreak(weak: true)
== A count that survives the collision

For the two equations $y=x^2$ and $y=t$, try simplifying all polynomial expressions using the equations. Replace $y$ by $t$, then replace $x^2$ by $t$ as often as possible. The result has the form $a+b x$, with $a,b in CC$.

#worked[What happens to a product?][
  In the quotient $A_t=CC[x]\/(x^2-t)$ every element has a unique representative of degree less than two. Existence follows by division by $x^2-t$. Two different such remainders could not differ by a nonzero multiple of a quadratic.
  $ (a+b x)(c+d x)=(a c+t b d)+(a d+b c)x. $
  For $t=0$, the class of $x$ is nonzero while its square is zero. The space still has basis $1,x$ even though there is just one distinct intersection.
]

By *multiplicity* of a root $r$ of a nonzero polynomial we mean the largest $m$ for which $(x-r)^m$ divides the polynomial. At $t=0$ the origin has multiplicity two in the eliminated equation. The dimension of $A_t$ as a complex vector space counts both roots with these multiplicities in every case.

#plate[
 #table(columns:4,
   [Parameter],[Distinct real points],[Distinct complex points],[$dim_(CC) A_t$],
   [$1$],[2],[2],[2],
   [$0$],[1],[1],[2],
   [$-1$],[0],[2],[2])
][Which column is unchanged when the two roots come together?]

#idea[Two questions about the same equations][
  To find the points, evaluate the equations. To retain information about a collision, keep track of which polynomial expressions have been set equal to zero. The second task will lead us to ideals, local rings and schemes.
]

#pagebreak(weak: true)
== Tilt the ruler

Let the line have equation $y=m x+b$. Its intersections with the parabola satisfy

$ x^2-m x-b=0, quad (x-m/2)^2=b+m^2/4. $

If $b=-m^2/4$ we obtain a double root. Set $a=m/2$. Then the line is $y=2a x-a^2$, and the difference between the height of the parabola and the height of the line is precisely $(x-a)^2$.

#worked[Find the line from a point of contact][
  At $(3,9)$ take $a=3$. The line $y=6x-9$ passes through the point. Upon substitution $x^2-6x+9=(x-3)^2$, so both roots have been used up there. This gives an algebraic test for tangency without taking a limit.
]

A vertical line $x=c$ has only one affine meeting, $(c,c^2)$. Where is the other one? Keep this exception in mind. Later we will enlarge the plane in a way that puts the missing intersection at an ordinary point of a different coordinate chart.

#practice[
+ Find all intersections over $CC$ of $y=x^2$ with each of $y=4$, $y=-4$ and $y=4x-4$. Record the multiplicities.
+ In $A_t$ reduce $x^5+2x^4-3x+7$. Evaluate your answer at $t=0$ and $t=1$.
+ Through $(0,-4)$ draw every nonvertical line with a double meeting with the parabola. At which points do they touch?
+ For $t=1$ construct a polynomial of degree at most one with value $u$ at 1 and $v$ at $-1$. Why is this interpolation impossible with two different prescribed values at the double root when $t=0$?
+ Let a nonzero monic polynomial $p$ have degree $d>=1$. Give a basis for $CC[x]\/(p)$ and relate its size to the roots counted with multiplicity.
][
+ The first two lines give $(2,4),(-2,4)$ and $(2i,-4),(-2i,-4)$, respectively, all simple. The third gives $(x-2)^2=0$, hence $(2,4)$ twice.
+ Since $x^4=t^2$ and $x^5=t^2 x$, the answer is $(t^2-3)x+2t^2+7$. It becomes $-3x+7$ and $-2x+9$, respectively. The term in $x$ survives even at $t=0$.
+ The intercept condition is $-4=-m^2/4$, so $m=4$ or $m=-4$. The two lines are $y=4x-4$ and $y=-4x-4$, with contact at $(2,4)$ and $(-2,4)$.
+ Solve $a+b=u$ and $a-b=v$ to get $(u+v)/2+((u-v)/2)x$. At a single input the evaluation of a polynomial has just one value. For $t=0$ evaluation at zero forgets the coefficient of $x$.
+ Division gives representatives of degree below $d$. A linear combination of $1,x,…,x^(d-1)$ in the ideal $(p)$ must be zero by degree. Thus these classes are a basis, of size $d$. The linear factors over $CC$ have total degree $d$ when repeated factors are included.
]

= What an equation forces

Take two polynomials $f,g$ and a point where both vanish. Any sum $a f+b g$ with polynomial coefficients vanishes there too. Thus we can add the equation $a f+b g=0$ to the original two without changing their common zeros. Which combinations should we keep?

== The ideal of equations

Write $R=CC[x_1,…,x_n]$. An *ideal* $J$ is an additive subgroup of $R$ closed under multiplication by every element of $R$. The ideal $(f_1,…,f_r)$ consists of the sums $sum_(j=1)^r a_j f_j$ with $a_j in R$. Its displayed polynomials are generators. An infinite list is allowed as well, with only finite sums used.

The common zeros of the generating list are exactly $V(J)$. Every generator belongs to $J$, which proves one inclusion. At a common zero every term in each combination vanishes, which proves the other.

#worked[Eliminate an equation without dividing][
  In $CC[x,y]$ take $f=y-x^2$ and $g=y-x$. Then $g-f=x^2-x$. Conversely $f=g-(x^2-x)$. Thus
  $ (f,g)=(y-x,x^2-x). $
  A common zero must have $y=x$ and $x(x-1)=0$. The points are $(0,0)$ and $(1,1)$. Dividing by $x$ at the outset would have lost one of them.
]

== Simultaneous tests and alternative tests

A point satisfies all the equations in $J$ and in $K$ exactly when it satisfies every equation in $J+K={f+g mid(|) f in J,g in K}$. Thus $V(J+K)=V(J)∩V(K)$.

#plate[
  #image("../art/algebraic-geometry-axes.svg",width:86%,alt:"The product xy vanishes on either axis. Imposing x and y separately leaves just their crossing.")
][A product tests whether at least one factor is zero. Two separate equations require both factors to vanish.]

#pagebreak(weak: true)
The product ideal $J K$ consists of finite sums of products $f g$ with $f in J$ and $g in K$. Every point in $V(J)∪V(K)$ makes all such products zero. If a point lies outside the union, choose a member of each ideal that is nonzero there. Their product remains nonzero since the field has no zero divisors. Thus
$ V(J K)=V(J)∪V(K). $

Because $J K subset.eq J∩K$ and $J∩K$ is contained in each ideal, the same union is $V(J∩K)$. Here we have used a reversal. Adding more equations can only decrease the set of solutions.

== Start with a set of points

Given any subset $X$ of $Aff^n$, define its *vanishing ideal*
$ I(X)={f in R mid(|) f(p)=0 " for every " p in X}. $
The ideal laws follow by evaluating sums and multiples point by point. The two operations are related by
$ X subset.eq V(J) quad ⇔ quad J subset.eq I(X). $
Both sides assert that every element of $J$ vanishes on every point of $X$.

#worked[Recover a point][
  Let $p=(a,b)$. Each polynomial $f(x,y)-f(a,b)$ can be split into
  $ (f(x,y)-f(a,y))+(f(a,y)-f(a,b)). $
  The two differences are divisible by $x-a$ and $y-b$ respectively, by the factor theorem. Thus if $f(p)=0$, then $f in (x-a,y-b)$. The generators both vanish there, so $I({p})=(x-a,y-b)$. In any dimension we can change one coordinate at a time in exactly this way.
]

#pagebreak(weak: true)
== When powers disappear

The ideals $(x)$ and $(x^2)$ in $CC[x]$ differ. Every nonzero element of $(x^2)$ has degree at least two. Yet $V(x)=V(x^2)={0}$. Passing from equations to points has lost some information.

The *radical* of $J$, written $sqrt(J)$, collects elements $f$ for which $f^m in J$ for some positive integer $m$. It is an ideal. A multiple of $f$ passes the same power test. If $f^m,g^n in J$, every term of $(f+g)^(m+n-1)$ contains at least $m$ copies of $f$ or $n$ of $g$. The entire sum belongs to $J$. This proves closure under addition too.

#idea[A test over a field][
  A number whose positive power vanishes must itself vanish. It follows that $V(J)=V(sqrt(J))$ and that $I(X)$ is radical, meaning $sqrt(I(X))=I(X)$. In particular,
  $ J subset.eq sqrt(J) subset.eq I(V(J)). $
  We will prove equality of the last two ideals in Lesson 5. That step will use a special property of the complex numbers.
]

== Keep track of the question

If we are listing *where* the two curves of Lesson 1 meet for $t=0$, the radical suffices. To ask *how* they meet, we keep the ideal $(y,x^2)$ itself. The quotient by that ideal will distinguish a contact of order two from a simple crossing.

#practice[
+ Find the common zeros of $y-x^2$ and $y-2x$. Exhibit a second generating pair for their ideal.
+ Write $x^2 y-12$ as a sum of multiples of $x-2$ and $y-3$.
+ Give a single equation for the union of the parabola $y=x^2$ with the line $x=3$. What is their intersection?
+ Compute $sqrt((x^2,y^3))$ without using a theorem about zeros.
+ For $J=K=(x)$ in $CC[x]$, compare $J K$ and $J∩K$. Can their zero sets distinguish these ideals?
][
+ Subtract the equations to obtain $x^2-2x$. Together with $y-2x$ it generates the ideal because their difference recovers $y-x^2$. Now $x(x-2)=0$ gives $(0,0)$ and $(2,4)$.
+ Change $x$ first to get $x^2 y-4y+4y-12$. This factors in parts as $(x-2)(x+2)y+4(y-3)$.
+ The product $(y-x^2)(x-3)=0$ imposes either condition. For both we need $x=3$ and $y=3^2=9$, hence $(3,9)$.
+ Both $x$ and $y$ lie in the radical by their displayed powers, so $(x,y)$ is contained in it. Conversely any member of the radical has a power with zero constant term. Its own constant term must be zero and each remaining monomial is divisible by $x$ or by $y$.
+ The product $(x^2)$ lacks $x$, while $J∩K=(x)$ contains it. Their zero sets are identical, so there is no distinguishing point.
]

= Functions on a curve

On the parabola, $x^2+y$ and $2y$ agree everywhere. The expressions differ, yet a measurement on the curve could never tell them apart. How can a ring record that agreement?

== Identify equal measurements

For an algebraic set $X subset.eq Aff^n$, a *polynomial function* on $X$ is the restriction of an ambient polynomial. Use pointwise addition and multiplication. The map from $R=CC[x_1,…,x_n]$ to this ring of functions is onto by definition. Its kernel is precisely $I(X)$. Thus the *coordinate ring* is
$ CC[X]=R\/I(X). $
Indeed, $f$ and $g$ agree on $X$ exactly when $f-g in I(X)$, the condition that they represent the same class in the quotient.

#worked[Find every relation on the parabola][
  Write $P=V(y-x^2)$. The restriction map is substitution $h(x,y)↦h(t,t^2)$ into $CC[t]$. Its image contains $t$ and the constants, hence every polynomial in $t$.

  Divide $h$ as a polynomial in $y$ by $y-x^2$. At each step subtract a multiple that cancels the leading term. The divisor is monic, so the coefficients stay in $CC[x]$. We get
  $ h(x,y)=q(x,y)(y-x^2)+r(x). $
  If $h$ vanishes on $P$, then $r(t)=0$ for every $t$. Hence $r=0$. The kernel is $(y-x^2)$ and $CC[P]≅CC[t]$.
]

The symbol $≅$ means there are structure-preserving maps in both directions that undo each other. Here the inverse sends $t$ to the class of $x$. Its square becomes the class of $y$, as required.

#pagebreak(weak: true)
== A ring with two branches

Put $D=V(x y)$. A function on $D$ restricts to $a(x)$ on the horizontal axis and to $b(y)$ on the vertical one. These polynomial functions agree at their shared point, so $a(0)=b(0)$. Is this the only condition?

#plate[
 #table(columns: 3,
 [Expression on the plane],[On $y=0$],[On $x=0$],
 [$3+x-y^2+x y^3$],[$3+x$],[$3-y^2$],
 [$a(x)+b(y)-a(0)$],[$a(x)$ if $b(0)=a(0)$],[$b(y)$])
][Subtract the common value once because the sum counts it twice.]

The second row supplies an extension for every compatible pair. A polynomial in the kernel of restriction has no constant term and no pure power of either variable. Every remaining term contains $x y$. This proves $I(D)=(x y)$ and gives two descriptions of $CC[D]$, as a quotient and as a ring of compatible pairs. In the latter, addition and multiplication act component by component.

The classes of $x$ and $y$ are each nonzero, yet their product is zero. Such an element that kills another nonzero element by multiplication is a *zero divisor*. Its existence here reflects the two components. In contrast, on the parabola the coordinate ring is an integral domain, a nonzero commutative ring with no nonzero zero divisors.

== A test for polynomial identities

We used the one-variable root bound above. If $f$ vanishes everywhere in $Aff^n$, regard it as a polynomial in $x_n$. Fix the first $n-1$ coordinates. All coefficients vanish at that choice by the one-variable bound. Each coefficient is therefore zero as a polynomial by induction on $n$. In particular $I(Aff^n)=(0)$.

#pagebreak(weak: true)
== What substitution misses

Call $u$ *nilpotent* if $u^m=0$ for some positive $m$. A ring whose only nilpotent is zero is *reduced*. Every coordinate ring of an algebraic set is reduced. If $u$ is a nilpotent function then $u(p)$ is a nilpotent complex number at each point, so $u(p)=0$ everywhere.

#idea[Which quotient?][
  In the quotient $R\/J$, the nilpotent classes are exactly $sqrt(J)\/J$, by the definition of the radical. Quotienting out these classes gives $R\/sqrt(J)$. Once we prove the promised radical equality, this last ring will be $CC[V(J)]$.
]

#worked[How a double root stores a derivative][
  Write $ε$ for the class of $x-2$ in $CC[x]\/((x-2)^2)$. Here $x=2+ε$ and $ε^2=0$. The binomial theorem gives
  $ (2+ε)^k=2^k+k 2^(k-1) ε quad (k≥1). $
  By taking linear combinations, $h(2+ε)=h(2)+h'(2) ε$. For $h=x^3-5x$ the result is $-2+7ε$. On the single point $2$ only $-2$ survives.
]

#practice[
+ Give two representatives of the function $t^5$ on the parametrized parabola $(t,t^2)$ and exhibit their difference in $(y-x^2)$.
+ Can the functions $x^2+1$ and $2y+3$ on the two axes be restrictions of one polynomial? What if the second constant is $1$?
+ Show that $x+y$ is not a zero divisor in $CC[D]$.
+ Compute the inverse of $2+3ε$ when $ε^2=0$. Which elements $a+b ε$ are invertible over $CC$?
+ Prove $CC[x,y]\/(x y-1)≅CC[t,t^(-1)]$, the ring of finite sums of integer powers of $t$. Check that this quotient gives the coordinate ring.
][
+ Take $x y^2$ and $x^5$. They differ by $x(y^2-x^4)=x(y+x^2)(y-x^2)$, which belongs to the ideal.
+ Evaluating at the origin would require $1=3$, so the first pair fails. After the change, $x^2+2y+1$ works on both axes.
+ Its pair is $(x,y)$. If multiplication by this pair gives $(0,0)$ then $x a(x)=y b(y)=0$. Both one-variable rings are domains, so the pair $(a,b)$ was zero.
+ Solving $2c=1$ and $2d+3c=0$ gives $1/2-3/4 ε$ as inverse. In general $a≠0$ gives inverse $a^(-1)-b a^(-2) ε$. For $a=0$ no product can have constant term $1$.
+ Substitute $x=t,y=t^(-1)$ to obtain a surjection. Modulo $x y-1$ every mixed monomial reduces to a pure power or a constant. Distinct terms in that reduced expression give distinct integer powers, so only the zero remainder maps to zero. The kernel is $(x y-1)$. A Laurent polynomial vanishing on all nonzero complex inputs vanishes identically because multiplication by a high enough power of $t$ gives an ordinary polynomial with infinitely many roots. Hence evaluation on the points does give this ring.
]

= How curves break into pieces

What is the smallest algebraic subset of the complex line containing all the positive integers? A polynomial in one variable has just finitely many roots unless it is identically zero. Any equation holding at all those integers must hold throughout the line. This gives a topology with an unexpected property. On the affine line, every infinite subset is dense.

== The Zariski topology

Declare the closed sets of $Aff^n$ to be the algebraic sets. The empty set is $V(1)$, the whole space is $V(0)$, finite unions correspond to products of ideals, and arbitrary intersections are cut out by pooling the equations. These are precisely the closed-set rules for a topology. The complements are *open*. On an algebraic set $X$ take the induced topology by intersecting with ambient closed or open sets.

The *closure* $overline(S)$ of a set $S$ is the smallest closed set containing it. By the reversal in Lesson 2, it is $V(I(S))$ in affine space. A set with closure the whole space is called dense. On $Aff^1$ every proper closed set is finite, which proves the opening claim.

#plate[
 #image("../art/algebraic-geometry-components.svg",width:92%,alt:"A parabola and a horizontal line form two overlapping pieces. Their shared subset consists of the two intersection points.")
][The parabola $A$ and the line $B$ are closed. Their union splits even though the pieces share two points.]

A nonempty space $X$ is *irreducible* if it cannot be written as a union of two proper closed subsets. For a subset, take closed sets in its induced topology. Equivalently, any two nonempty opens in $X$ meet. Take complements to pass between these statements. Thus in an irreducible space every nonempty open is dense. Such an open is itself irreducible because its open subsets are open in $X$.

#pagebreak(weak: true)
== Detect a split by multiplication

Suppose $X$ is nonempty. If $f g=0$ in $CC[X]$, each point of $X$ belongs to $V(f)$ or $V(g)$, where we use polynomial representatives. If $X$ is irreducible, one of these two closed sets must contain all of $X$. Thus $f=0$ or $g=0$ as a function on $X$.

Conversely, suppose $X=A∪B$ with both closed subsets proper. Among equations defining $A$ choose $f$ nonzero at some point of $X$ outside $A$. Similarly choose $g$ vanishing on $B$ yet nonzero somewhere on $X$. Their product is zero on $X$, so its coordinate ring has zero divisors.

#idea[Three equivalent tests][
  $X$ is irreducible exactly when $CC[X]$ is a domain, or equivalently $I(X)$ is *prime*. A prime ideal is a proper ideal $P$ such that $f g in P$ implies $f in P$ or $g in P$. We call an irreducible affine algebraic set an affine variety.
]

The line and parabola in the figure both have coordinate ring isomorphic to $CC[t]$. Both are irreducible. Any irreducible subset of their union must lie entirely inside one of them, by intersecting the two pieces with that subset. More generally, an irreducible set covered by finitely many closed subsets lies in one member of the cover, by induction.

== Why splitting terminates

Could a closed set require an endless process of splitting? Each strict decrease in closed sets gives a strict increase of their vanishing ideals since $V(I(X))=X$ for closed $X$. So it will suffice to show that increasing chains of polynomial ideals stabilize.

#pagebreak(weak: true)
== Hilbert’s basis theorem

A ring is *Noetherian* if all its ideals are finitely generated. Equivalently, every increasing sequence of ideals stabilizes. Indeed, a union of an increasing sequence is an ideal. Its finite list of generators already lies in one stage, so that stage is the union. Conversely, an ideal lacking a finite generating list would allow us to keep selecting a new element outside the ideal generated so far, producing a strictly increasing sequence.

Every field is Noetherian because its only ideals are $(0)$ and $(1)$. We prove that if $A$ is Noetherian then $A[t]$ is too.

#worked[Organize leading coefficients by degree][
  For an ideal $J subset.eq A[t]$, let $L_d$ be the set of coefficients of $t^d$ in members of $J$ of degree at most $d$, including zero. Each $L_d$ is an ideal of $A$ by adding polynomials and scaling by constants. Multiplying by $t$ shows $L_d subset.eq L_(d+1)$.

  Choose $N$ after which all these ideals agree with $L_N$. For each $d=0,…,N$ choose finitely many polynomials in $J$ of degree at most $d$ whose degree-$d$ coefficients generate $L_d$.

  Given nonzero $h in J$ of degree $k$, set $d=min(k,N)$. Express its leading coefficient using the generators of $L_d=L_k$. Subtract the same combination of the chosen polynomials, each shifted by $t^(k-d)$. This cancels the top term and leaves an element of $J$ of smaller degree.
]

Repetition reaches zero. Reading the subtractions backwards expresses $h$ in the ideal generated by our finite family. This proves the claim. By adjoining variables one at a time, all our polynomial rings in finitely many variables over $CC$ are Noetherian. In particular even an infinite list of polynomial equations can be replaced by a finite list.

#pagebreak(weak: true)
== Find the components

Every closed set is a finite union of irreducible closed sets. Otherwise take a counterexample minimal by inclusion, possible since strictly decreasing chains terminate. The empty set is the empty union and an irreducible set is already a single piece. Our counterexample must split into two proper closed subsets. Both have finite decompositions by minimality. Combining them is a contradiction.

Discard duplicate pieces and any piece contained in another. Every irreducible closed subset is contained in one of the remaining pieces by the finite-cover property. Thus the pieces are just the maximal irreducible closed subsets of $X$. These are its *irreducible components*. The intrinsic description proves uniqueness up to order.

#worked[Find the redundant factors][
  The equation $x^3 y(y-x^2)^2=0$ describes two lines and a parabola. Each is irreducible, and each has points outside the other two. For example $(0,1)$, $(1,0)$ and $(1,1)$ serve as witnesses. These three curves are the components. Exponents have no effect on this list.
]

#practice[
+ Find the Zariski closure in $Aff^1$ of the positive integers. How does this compare with their usual closure in $CC$?
+ Show that $Aff^2$ is irreducible. Can two disjoint nonempty Zariski opens exist there?
+ Decompose $V(x y,x z)$ in $Aff^3$ and justify that both pieces are components.
+ For $J=(2,t^2)$ in $ZZ[t]$, find $L_0,L_1,L_2$ from the proof. Which polynomials give their generators?
+ Show that for any family of polynomials in finitely many variables, a finite subfamily has the same common zeros. Explain where you use the word “finite” twice.
][
+ A polynomial vanishing on these infinitely many points must vanish identically. Their Zariski closure is the line. In the usual topology, a sufficiently small disk about each other point avoids all positive integers, so the integers in question form a closed set themselves.
+ Its coordinate ring $CC[x,y]$ is a domain, so the plane is irreducible. Two disjoint nonempty opens would have proper closed complements covering the plane, contradicting irreducibility.
+ If $x=0$ we get the entire plane $V(x)$. Otherwise $y=z=0$, giving points of the line $V(y,z)$. The full line also satisfies the equations. Both pieces are irreducible by their polynomial coordinate rings, and $(0,1,0)$ and $(1,0,0)$ show neither contains the other.
+ The constant and linear coefficients are even. The polynomials $2,2t$ realize the generators of $L_0=L_1=2ZZ$. The polynomial $t^2$ realizes $1$, so $L_2=ZZ$.
+ The ideal generated by the family has a finite generating list by the basis theorem. Each member of that list is a combination of finitely many original polynomials. Collect all originals used in the list. This finite subfamily generates the same ideal and therefore has the same common zeros.
]

= Which ideals have points?

Suppose a family of equations has no common complex solution. How could you convince a skeptic without testing infinitely many candidate points? A polynomial identity
$ 1=a_1 f_1+…+a_r f_r $
would be decisive. At any proposed solution the right side would be zero. We will show that such an identity always exists.

#worked[A certificate of impossibility][
  Consider $x=0$ and $x y-1=0$. Multiply the first left side by $y$ and subtract the second. The result is $y x-(x y-1)=1$. Thus the equations generate the whole ring.
]

== A key fact about fields

We need the following lemma. If a field $K$ containing $CC$ is generated by finitely many elements as a $CC$-algebra, then $K=CC$. Algebra generation means every element is a polynomial in the generators with complex coefficients. Allowing arbitrary divisions here would change the claim.

First, $K$ is spanned as a vector space by countably many monomials. List them in order of degree. An independent set meets the span of the first $n$ monomials in at most $n$ elements. Taking the countable union shows every independent set is at most countable.

An element $t$ is *transcendental* over $CC$ if no nonzero polynomial over $CC$ vanishes at it. Suppose $K$ contained such a $t$. Then it would contain all the elements
$ 1/(t-a) quad (a in CC). $
These are linearly independent over $CC$. To see why, suppose we had a finite relation for distinct $a_1,…,a_m$. After multiplying by the product of the denominators we get
$ sum_(j=1)^m c_j product_(k≠j) (t-a_k)=0. $

#pagebreak(weak: true)
Since $t$ is transcendental this is the zero polynomial. Substituting $a_j$ into that polynomial leaves $c_j$ times a product of nonzero differences, so $c_j=0$ for each $j$. The independent family is indexed by the uncountable set $CC$, a contradiction.

To see uncountability, try listing all real decimals $0.d_1 d_2…$ with each digit either $1$ or $2$. Changing the $n$th digit of entry $n$ to the other choice gives the $n$th digit of a new decimal. It differs from every entry. These decimals alone form an uncountable subset of $CC$.

Every element of $K$ thus satisfies a nonzero polynomial over $CC$. Factoring that polynomial into linear factors, one factor must vanish in the field $K$. This places the element in $CC$ and proves the lemma. This proof uses uncountability. The lemma itself holds over every algebraically closed field.

== From a proper ideal to a point

Take a proper ideal $J$ of $R=CC[x_1,…,x_n]$. It lies in some maximal proper ideal $M$. Otherwise we could keep enlarging a proper ideal strictly without reaching the whole ring, contrary to the ascending chain condition.

The quotient $R\/M$ is a field. For $h$ outside $M$ the ideal $M+(h)$ is the whole ring by maximality, so $1=m+a h$ for some $m in M$. Modulo $M$, the class of $a$ is an inverse to that of $h$.

Now $R\/M$ contains $CC$ because no nonzero constant can lie in a proper ideal. It is generated as an algebra by the coordinate classes. The lemma identifies this field with $CC$. Write $p_i$ for the image of $x_i$. The quotient map evaluates each polynomial at $p=(p_1,…,p_n)$.

#idea[Weak Nullstellensatz][
  Every maximal ideal of $R$ has the form $(x_1-p_1,…,x_n-p_n)$, the kernel of evaluation at a point. Conversely these kernels are maximal because the image is a field. Every proper ideal $J$ therefore has a common zero. If there are no common zeros we must have $1 in J$, just the certificate we wanted.
]

#pagebreak(weak: true)
== Turn a nonzero test into an equation

Suppose $f$ vanishes on $V(J)$. We want a power of $f$ inside $J$. If $f$ is the zero polynomial we are done. Otherwise introduce a new variable $z$ and add one equation $1-z f=0$. This equation can hold over $p$ precisely when $f(p)≠0$, with $z=1/f(p)$.

#plate[
 #image("../art/algebraic-geometry-reciprocal.svg",width:93%,alt:"On the real sketch of z times f equals one, vertical segments reach the curve for positive or negative f. The line f equals zero never meets it.")
][The new coordinate is forced wherever it exists. This device is called the Rabinowitsch trick.]

The new equation and $J$ have no common zero. Write $J=(g_1,…,g_r)$. The weak theorem in $n+1$ variables gives polynomials $a_j,b$ in $x_1,…,x_n,z$ such that
$ 1=sum_(j=1)^r a_j (x,z) g_j (x)+b(x,z)(1-z f(x)). $
In the field of fractions of $R$ substitute $z=1/f$. The last term vanishes. Choose $N≥1$ at least as large as the degree in $z$ of each nonzero $a_j$. Then
$ f^N=sum_(j=1)^r (f^N a_j (x,1/f)) g_j (x). $
Every parenthesized coefficient is a polynomial, so $f^N in J$.

#idea[Strong Nullstellensatz][
  We have proved $I(V(J))=sqrt(J)$, since the opposite inclusion was the power test of Lesson 2. Consequently closed subsets and radical ideals determine each other, with inclusion reversed. Irreducible closed subsets correspond to prime ideals.
]

#pagebreak(weak: true)
== Read the powers left behind

Take $J=(x^2,x y)$ in $CC[x,y]$. Its zeros form the line $x=0$. Every polynomial vanishing on that line is divisible by $x$, by setting $x=0$ and looking at the remainder. The strong theorem gives $sqrt(J)=(x)$. In this example we can find a single power that works for every element of that radical. Indeed $(x h)^2=x^2 h^2 in J$.

#worked[Why might a first power fail?][
  Each generator of $J$ has a factor $x$. If $x$ belonged to $J$, cancelling $x$ would give $1=a x+b y$ with polynomial $a,b$. Evaluating at the origin is a contradiction. The surviving class of $x$ is nilpotent and multiplication by either coordinate kills it. Lesson 16 will explain in what sense this extra information sits at a single point.
]

For another proof of the field result and a statement over more general fields, see #read-more("https://stacks.math.columbia.edu/tag/00FV",[The Stacks Project on Hilbert’s Nullstellensatz]).

#practice[
+ Find $a,b$ with $1=a(x-1)+b(x^2-2)$. What does this say about the common zeros?
+ Find the maximal ideals of $CC[x,y]$ containing $(y-x^2,y-4)$.
+ For $J=(x^2,y^2)$ find the least positive $N$ with $(x+y)^N in J$. Compute $sqrt(J)$.
+ Give a proper ideal of $RR[x]$ with empty real zero set. Which part of the field argument breaks?
+ Prove that for every ideal $J$ of $R$ there is a single positive integer $N$ with $(sqrt(J))^N subset.eq J$. The power here denotes the product of ideals.
][
+ The identity $(x+1)(x-1)-(x^2-2)=1$ gives $a=x+1,b=-1$. No common zero can satisfy this identity.
+ The coordinates must satisfy $y=4$ and $x^2=4$, giving $(x-2,y-4)$ and $(x+2,y-4)$. The description of all maximal ideals shows that the list is complete.
+ Neither $x+y$ nor $x^2+2x y+y^2$ lies in $J$, since respectively a linear term or the term $2x y$ survives. Every term of the cube is divisible by $x^2$ or $y^2$. Thus $N=3$. The only point is the origin, so the radical is $(x,y)$.
+ The ideal $(x^2+1)$ is proper by degree and has no real zero. In the field $RR[x]\/(x^2+1)$ the class of $x$ has square $-1$. The final factorization into real linear terms in the field argument fails for this polynomial.
+ Choose a finite generating list $h_1,…,h_s$ of $sqrt(J)$ and positive $e_i$ with $h_i^(e_i) in J$. Take $N=1+sum_i (e_i-1)$. In any product of $N$ chosen generators some $h_i$ occurs at least $e_i$ times. Every such product is in $J$, and they generate the required ideal power. For the zero ideal one may use just the generator zero.
]

= Pull a function backwards

One way to study a map is to follow the points. Another is to stand at the destination, choose a measurement, and ask what formula at the source would give the same answer.

Let $X subset.eq Aff^n$ and $Y subset.eq Aff^m$ be affine algebraic sets. A *polynomial map* $F:X→Y$ is a tuple of polynomial functions $(f_1,…,f_m)$ on $X$ whose values lie in $Y$. This last requirement amounts to checking $g(f_1,…,f_m)=0$ in $CC[X]$ for every generator $g$ of $I(Y)$.

#plate[
 #image("../art/algebraic-geometry-pullback.svg",width:95%,alt:"F maps X to Y. The reverse arrow carries functions on Y to functions on X. The function at the source evaluates h at F of p.")
][The two evaluations agree. The direction of the arrow reverses when we pass to functions.]

For $h in CC[Y]$, its *pullback* is $F^* h=h∘F$. This is a polynomial function on $X$ by substitution. Pullback preserves sums, products and constants, so $F^*:CC[Y]→CC[X]$ is a $CC$-algebra homomorphism.

#worked[Square a coordinate][
  For $F:Aff^1→Aff^1$ given by $s=t^2$, take $h(s)=s^2-3s+1$. The pullback is $t^4-3t^2+1$. Since any nonzero polynomial stays nonzero after this substitution, $F^*$ is injective. It misses $t$, since its image uses only even powers.
]

#pagebreak(weak: true)
== Recover a map from a homomorphism

Start with a $CC$-algebra homomorphism $φ:CC[Y]→CC[X]$. Let $s_j$ be the coordinate functions on $Y$. Put $f_j=φ(s_j)$. Every polynomial relation among the $s_j$ still holds after applying $φ$, since sums, products and constants are preserved. Thus the tuple of $f_j$ really takes values in $Y$. Its pullback agrees with $φ$ on the coordinates, hence on every polynomial in them. These coordinates generate $CC[Y]$, so the map is unique.

For $F:X→Y$ and $G:Y→Z$ we have
$ (G∘F)^* h=h∘G∘F=F^* (G^* h). $
This reversal of order is called *contravariance*. In particular two polynomial maps undo each other exactly when their pullbacks do. A map with polynomial inverse is an *isomorphism* of affine algebraic sets.

#worked[The parabola is an affine line][
  The map $t↦(t,t^2)$ has inverse $(x,y)↦x$ on $P=V(y-x^2)$. The composites are $t↦t$ and $(x,y)↦(x,x^2)=(x,y)$ on $P$. The ring isomorphism of Lesson 3 is precisely its pullback.
]

== What is the kernel?

A function belongs to $ker F^*$ exactly when it vanishes on $F(X)$. Its zero set is closed, so it also vanishes on the closure of the image. Conversely a function vanishing on that closure vanishes on the image. Therefore
$ overline(F(X))=V_Y (ker F^*), $
where $V_Y$ takes common zeros inside $Y$. The image is dense exactly when $F^*$ is injective. A map with dense image is called *dominant*.

#pagebreak(weak: true)
== A missing point can be invisible

Project the hyperbola $H=V(x y-1)$ to its $x$-coordinate. For each $x≠0$ there is exactly one preimage $(x,1/x)$. The origin of the target line has none. Nevertheless the nonzero numbers are dense in the affine line. This projection is dominant but misses one point. The reciprocal graph from Lesson 5 pictures exactly this projection.

The pullback includes $CC[x]$ in $CC[x,x^(-1)]$. It has zero kernel, so eliminating $y$ by looking only for polynomial equations in $x$ leaves no equation. We need the condition $x≠0$ to describe the actual image.

#idea[Recognize a closed embedding][
  If $F^*$ is surjective, then $CC[Y]\/ker F^*≅CC[X]$. The kernel is radical because the target ring is reduced. By Lesson 5 the quotient is the coordinate ring of the closed subset $W=V_Y (ker F^*)$. Viewing $F$ as a map to $W$, its pullback is the displayed isomorphism. Thus $F$ identifies $X$ with $W$. Conversely the inclusion of a closed subset induces a surjection by restriction of ambient polynomials.
]

#practice[
+ For $F(t)=(t,t^2)$ and $G(x,y)=x y+1$, compute $(G∘F)^* s$ in two ways, where $s$ is the target coordinate.
+ Which maps $t↦(t^2,c t^3)$ take values in $V(y^2-x^3)$ for every $t$? Give the pullback of $x y$.
+ Find the image and its closure for $(x,y)↦(x,x y)$ in $Aff^2$.
+ Prove every polynomial map is continuous in the Zariski topology. Use this to show the closure of the image of an irreducible set is irreducible.
+ Determine the kernel for the map of rings $CC[u,v]→CC[t]$ sending $u↦t^2$ and $v↦t^3$. Is it onto?
][
+ The composite is $t↦t^3+1$, giving $t^3+1$. Pull back first along $G$ to get $x y+1$, then along $F$ to obtain $t dot t^2+1$, the same polynomial.
+ Substitution gives $(c^2-1)t^6$. It must vanish identically, so $c=1$ or $c=-1$. The pullback of $x y$ is $c t^5$.
+ Every $(u,v)$ with $u≠0$ is reached by $(u,v/u)$. On $u=0$ only $(0,0)$ is reached. The image contains the nonempty open $u≠0$, dense in the irreducible plane. The closure is the whole plane.
+ The inverse image of a closed set is cut out by the pullbacks of its equations. This proves continuity. If two closed sets cover the image closure, their inverse images cover the source. One must contain the whole irreducible source, so the corresponding closed set contains the entire image and hence the closure. This precludes a proper split.
+ Divide by $v^2-u^3$ in $v$. Any remainder $a(u)+v b(u)$ becomes $a(t^2)+t^3 b(t^2)$. The even and odd powers cannot cancel one another. A zero image forces both polynomials to vanish. The kernel is $(v^2-u^3)$ and the map misses $t$, since every nonconstant monomial maps to degree at least two.
]

= Fractions near a point

Consider $h=(x^2-1)\/(x-1)$ on the line. At $x=1$ this display asks us to divide by zero. Cancel $x-1$ and the same function on the remaining points becomes $x+1$, which extends to give $2$ there. A denominator tests one expression. Regularity asks about all expressions for the same function.

== The function field

Let $X$ be an affine variety and set $A=CC[X]$. Since $A$ is a domain, its field of fractions $CC(X)$ is defined. Its members are *rational functions*. Two fractions $a/b$ and $c/d$ with nonzero denominators agree if $a d=b c$ in $A$. This is equivalent to agreement wherever both can be evaluated. Indeed the common domain is a nonempty open, hence dense in $X$. A polynomial vanishing there vanishes on $X$.

For $b in A$ write $D(b)={p in X mid(|) b(p)≠0}$. Such *principal opens* form a basis. If an open $U$ contains $p$, choose a defining equation $b$ of the closed complement that does not vanish at $p$. Then $p in D(b) subset.eq U$. Also $D(b)∩D(d)=D(b d)$.

We use the standard unique factorization theorem for polynomial rings over a field, obtained by adjoining one variable at a time with Gauss’s lemma. In these rings every irreducible element is prime. Thus an irreducible equation generates a prime ideal and its zero set is irreducible by Lessons 4 and 5.

#worked[Try a second denominator][
  On the curve $y^2=x(x+1)$ use the fraction $h=x/y$. At $(0,0)$ both parts vanish. The equation gives
  $ x/y=y/(x+1) $
  as rational functions. The second expression is defined at $(0,0)$ and gives the value zero. To check the curve is irreducible, a nontrivial factorization of the monic quadratic would have the form $(y-a(x))(y+a(x))$ since the linear term in $y$ vanishes. This would make $x(x+1)$ a square in $CC[x]$. Its two simple roots exclude this.
]

#pagebreak(weak: true)
== The local ring

A rational function is *regular at* $p$ if some expression $a/b$ has $b(p)≠0$. Its value there is independent of the expression by cross multiplication. All such fractions form the *local ring*
$ regular_(X,p)=A_(frak(m)_p)={a/b mid(|) a,b in A, b(p)≠0}, $
where $frak(m)_p$ is the maximal ideal of functions in $A$ vanishing at $p$. We have inverted precisely the elements of $A$ outside that ideal. This process is called localization.

Evaluation at $p$ gives a homomorphism to $CC$. Its kernel consists of fractions with $a(p)=0$. Every fraction outside this kernel has an inverse $b/a$ in the same ring. Since any ideal containing a unit contains $1$, the kernel is the unique maximal ideal. A ring with one maximal ideal is called local.

#worked[Prove that a pole is genuine][
  Go back to $y^2=x(x+1)$, now at $q=(-1,0)$. Suppose $x/y=a/b$ with $b(q)≠0$. Cross multiplication gives $x b=y a$ in the coordinate ring. Evaluating yields $-b(q)=0$, a contradiction. In fact $1/h=y/x$ is regular there with value zero. This is a pole of $h$.
]

== Glue expressions

On an open set $U$ a regular function can be given by fractions on an open cover that agree on every overlap. Such local formulas define a unique value at each point, so they glue to one function. On our irreducible $X$ every pair of nonempty open domains intersects, and agreement there makes all the fractions represent one member of $CC(X)$. Thus for nonempty $U$ we may also define
$ regular_X (U)=inter.big_(p in U) regular_(X,p) subset.eq CC(X). $

A map between open subsets of affine varieties is *regular* if each coordinate is regular. Such a map is continuous. Locally a polynomial in the output coordinates becomes a fraction with nonvanishing denominator, so its zero set is cut out by its numerator. Substituting into another regular fraction preserves regularity wherever the outer denominator is nonzero. Thus regular maps compose, and two mutually inverse regular maps give an isomorphism.

#pagebreak(weak: true)
== Can local formulas do more?

Fix $h in CC(X)$. Form its *denominator ideal*
$ B={b in A mid(|) b h in A}. $
It is an ideal since the condition is preserved by addition and multiplication by elements of $A$. The locus where $h$ is regular is the union of $D(b)$ for $b in B$. Indeed, if $b h=a$ and $b(p)≠0$, we have a usable expression. Conversely every usable denominator lies in $B$.

If $h$ is regular on $X$, the elements of $B$ have no common zero. Thus $B=A$ by the weak Nullstellensatz, applied to the preimage of $B$ in the ambient polynomial ring. Hence $1 in B$ and $h in A$. We have proved $regular_X (X)=A$.

#idea[Functions on a principal open][
  Suppose $f≠0$ and $h$ is regular on $D(f)$. Then $V_X (B) subset.eq V_X (f)$. The strong theorem, again applied upstairs, gives $f^N in B$ for some $N≥1$. Thus $h=a\/f^N$ with $a in A$. Conversely each such fraction is regular on $D(f)$. In symbols,
  $ regular_X (D(f))=A_f=A[1/f]. $
]

#worked[Recover a space from one nonvanishing test][
  The points of $D(f)$ correspond to the closed set in $X times Aff^1$ given by $z f=1$. Projection forgets $z$ and its inverse assigns $z=1/f(p)$. The coordinate ring of this graph is $A_f$. Substitution $z↦1/f$ gives a surjection onto that localization. Indeed a relation on the graph becomes zero on $D(f)$, hence zero as a rational function by density. In the other direction $a\/f^k$ goes to $a z^k$. Equality after cross multiplication guarantees this is well-defined because $f$ is invertible in the graph ring. The two maps are inverses.
]

#pagebreak(weak: true)
== Remove just the origin

Let $U=Aff^2∖{(0,0)}$. A regular function on $U$ can be expressed on $D(x)$ as $a\/x^m$ and on $D(y)$ as $b\/y^n$, with $a,b in CC[x,y]$. On the overlap the two expressions agree.

#plate[
 #image("../art/algebraic-geometry-puncture.svg",width:95%,alt:"In a real slice, D of x excludes the vertical axis, D of y excludes the horizontal axis, and their union omits only the origin.")
][The dashed axis is absent from each of the first two regions. The union needs two coordinate tests.]

Thus $y^n a=x^m b$ as polynomials. Since $x$ is prime and does not divide $y$, repeated cancellation shows $x^m$ divides $a$. The fraction is a polynomial. Every regular function on this punctured plane extends to the whole plane, uniquely by density. Contrast the punctured line, where $1/x$ has a pole at the missing point.

#practice[
+ In the local ring of $Aff^1$ at $3$, decide whether $(x^2-9)\/(x-3)$ and $(x-3)\/(x^2+1)$ are units.
+ Write a polynomial coordinate model for the open line where $t≠0$ and $t≠1$. Give its ring of regular functions.
+ Compute the denominator ideal of $y/x$ on $Aff^2$. Is this function regular at the origin?
+ On the curve $y^2=x(x+1)$ determine exactly where $x/y$ is regular.
+ Prove the punctured plane $U$ is not isomorphic to an affine algebraic set. Use the fact that regular functions on $U$ all extend and consider evaluation at the missing point.
][
+ The first expression equals $x+3$, with value $6$, so it is a unit. The second has denominator $10$ at the point and value zero, so it belongs to the maximal ideal.
+ Set $f=t(t-1)$. Use the graph $z t(t-1)=1$ in $Aff^2$. Its ring is $CC[t,1\/(t(t-1))]$. In particular the reciprocals of both $t$ and $t-1$ belong to this ring.
+ We require $x$ to divide $b y$ for a denominator $b$. Since $x$ is prime and does not divide $y$, this means $b in (x)$. No member of that ideal is nonzero at the origin, so the function is not regular there.
+ The original expression works for $y≠0$. The omitted points are $(0,0)$ and $(-1,0)$. The first accepts $y\/(x+1)$, while the cross multiplication argument excludes the second. The domain is the curve minus $(-1,0)$.
+ An isomorphism would identify the rings of regular functions by substitution. Since $U$ is a nonempty open in the irreducible plane, its affine image would also be irreducible. For an affine variety each maximal ideal of its ring is evaluation at a point. In $regular (U)=CC[x,y]$ the maximal ideal $(x,y)$ would therefore come from some point of $U$. Both coordinates would vanish there, impossible by definition of $U$.
]

= How many free coordinates?

The parabola lives in a plane, but knowing $x$ determines $y$. A circle $x^2+y^2=1$ allows two choices of $y$ for most $x$. Neither curve needs two independently adjustable coordinates. We will give a meaning to dimension that ignores such finite choices.

== Algebraic independence

In the coordinate ring $A=CC[X]$ of an affine variety, elements $u_1,…,u_d$ are *algebraically independent* if no nonzero polynomial $P$ in $d$ indeterminates has $P(u_1,…,u_d)=0$. In other words they generate a polynomial ring $B=CC[u_1,…,u_d]$ inside $A$. The dimension of $X$ is the maximum number of algebraically independent functions in $A$. We will prove the maximum exists and show how to find it.

A ring $A$ containing $B$ is *finite over* $B$ if there are finitely many $v_1,…,v_r$ in $A$ with $A=B v_1+…+B v_r$. Here we allow coefficients from $B$ but only linear combinations of the $v_i$. This makes $A$ a finitely generated *module* over $B$. If every expression in these generators is unique, they are a basis and the module is called *free*. Finiteness alone does not require uniqueness.

#worked[Project a circle][
  On $x^2+y^2=1$ every polynomial reduces to $a(x)+b(x)y$ by replacing $y^2$ with $1-x^2$. The functions $1,y$ generate the coordinate ring over $CC[x]$. The inclusion of $CC[x]$ is injective since every value of $x$ occurs. In particular $x$ is transcendental over $CC$. The polynomial $1-x^2$ has two distinct roots and so is not a square, proving irreducibility as in Lesson 7.
]

Finite extensions compose. If the $v_i$ generate $A$ over $B$ and the $w_j$ generate $B$ over $C$, then the products $w_j v_i$ generate $A$ over $C$. Expand each coefficient in the first expression using the second list.

#pagebreak(weak: true)
== Noether normalization

For any domain $A$ finitely generated as a $CC$-algebra we will find independent $u_1,…,u_d$ such that $A$ is finite over $B=CC[u_1,…,u_d]$. Induct on the number $n$ of algebra generators $x_1,…,x_n$ of $A$. If they are independent, take them all. This includes $n=0$.

Otherwise choose a nonzero relation $F(x_1,…,x_n)=0$ of total degree $m$ and let $F_m$ be its terms of degree $m$. Pick a vector $v$ with $F_m (v)≠0$, possible by the polynomial identity test. Complete $v$ to a basis as its last vector. Write the old coordinates in this basis in terms of new coordinates $z_1,…,z_n$.

The coefficient of $z_n^m$ in the new relation is precisely $F_m (v)$, since setting the other coordinates to zero gives $F(z_n v)$. Divide by this constant to get a monic relation in $z_n$. All powers of $z_n$ reduce to combinations of $1,z_n,…,z_n^(m-1)$ over the subalgebra generated by the other $n-1$ variables. Apply induction to that algebra and compose the two finite extensions.

#plate[
 #image("../art/algebraic-geometry-projection.svg",width:100%,alt:"On the real hyperbola, the vertical fiber x equals one cuts once. The diagonal fiber x plus y equals five halves cuts twice. The dashed fibers have no real intersections.")
][For $x y=1$, projection to $x$ misses zero. For $u=x+y$ the relation becomes $x^2-u x+1=0$. Even at $u=0$ the complex fiber exists, with $x=±i$.]

#pagebreak(weak: true)
== Why the projection covers the base

The functions $u_i$ give a map $X→Aff^d$. A map of affine algebraic sets is called *finite* if the source coordinate ring is generated as a module by finitely many elements over the target ring, acting by pullback. Our projection is finite. We show every $c in Aff^d$ has a finite, nonempty set of preimages, called its fiber.

Write $m=(u_1-c_1,…,u_d-c_d)$ in $B$ and take the quotient $A\/m A$. The images of $v_1,…,v_r$ span it over $CC$, since the coefficients from $B$ reduce to constants at $c$. This *fiber ring* keeps the equations we imposed. Its quotient by all nilpotents gives the coordinate ring of the set of points in the fiber, by Lesson 5.

#worked[Show the quotient is nonzero][
  Suppose $A=m A$. Each $v_i$ would be a combination of the $v_j$ with coefficients in $m$. Collecting rows into a matrix $M$, we would have $(I-M)v=0$ for the column $v$ of generators.

  Multiply by the adjugate matrix, the transpose of the cofactor matrix. The cofactor expansion of a determinant gives $det(I-M) v=0$. The determinant kills every generator, so it kills $1 in A$. It must be zero in $B$ since $B$ embeds in $A$. But at $c$ the matrix $M$ is zero, and the determinant is $1$. This is impossible.
]

The weak Nullstellensatz now gives a point of the fiber since $m A$ is proper. To bound the number of points, choose any $k$ distinct points of the fiber. For each point build a polynomial taking value one there and zero at all the others. For every other point choose a coordinate distinguishing the pair, subtract its value at that other point, and divide by its value difference. Multiply these linear factors. The $k$ polynomials are independent modulo $m A$ by evaluation. Hence $k≤r$.

#pagebreak(weak: true)
== Prove that the count is maximal

There are $d$ independent functions $u_i$. Suppose $s$ functions $a_1,…,a_s$ in $A$ are independent, too. We compare how many independent products they can produce with the room available over $B$.

Include $1$ among the $r$ module generators $v_j$. Express each of the finitely many products $a_i v_j$ as a combination of the $v_k$ over $B$. Choose a positive integer $L$ bounding the total degrees in the $u_i$ of all coefficients. Each multiplication by one $a_i$ can increase the degree bound by at most $L$. Starting at $1$, products of length at most $s N$ therefore have coefficients of degree at most $L s N$.

#idea[Two counts for the same products][
  Allow each $a_i$ an exponent between $0$ and $N$. The $(N+1)^s$ resulting monomials are independent, by the definition of algebraic independence. Each lies in the span of $v_j$ times a monomial in the $u_i$ with each exponent at most $L s N$. There are at most $r(L s N+1)^d$ such spanning vectors. Hence for every positive $N$,
  $ (N+1)^s ≤ r(L s N+1)^d. $
]

If $s>d$ the left grows faster. Indeed dividing by $N^d$ makes the right bounded and the left unbounded. Thus $s≤d$, as desired. This proves both that dimension is finite and that any polynomial subring giving a finite extension has the right number of variables.

For an algebraic set with multiple components we take the maximum of their dimensions. A *curve* has dimension one and a *surface* has dimension two when irreducible. To discuss behavior at a point of a reducible set, we will count only the components containing that point.

#pagebreak(weak: true)
== Dimension from one equation

Let $F$ be nonconstant and irreducible in $CC[x_1,…,x_n]$. By unique factorization as in Lesson 7, $F$ is prime. Thus $(F)$ is prime and radical, and $V(F)$ is irreducible with coordinate ring $CC[x_1,…,x_n]\/(F)$.

Use the linear change of coordinates from normalization to make $F$ monic in $z_n$, of positive degree. The first $n-1$ coordinates are independent in this quotient. A nonzero polynomial in those variables alone cannot be a multiple of $F$ by degree in $z_n$. The quotient is finite over their polynomial ring. Its dimension is therefore $n-1$. This set is called a *hypersurface*. Factoring a general nonconstant polynomial shows each irreducible component of its zero set also has dimension $n-1$.

For the construction over general fields, see #read-more("https://stacks.math.columbia.edu/tag/00OY",[The Stacks Project on Noether normalization]).

#practice[
+ Exhibit the circle ring as a free module over $CC[x]$ with basis $1,y$. Explain why a single geometric point over $x=1$ is consistent with this rank.
+ On $x y=1$ take $u=x+y$. How many distinct points are over $u=2,0,5/2$?
+ Show that $CC[x,x^(-1)]$ is not finite over $CC[x]$. Use a bound on negative exponents.
+ Find the dimensions of the components of $V(x y,x z)$ in $Aff^3$. Which points lie only on a component of smaller dimension?
+ On $V(z^3+x z-y)$ in $Aff^3$, prove directly that $x,z$ are independent. Show that projection to $x,y$ is also finite and find the fiber over $(0,0)$, including its quotient ring.
][
+ Division by $y^2+x^2-1$ gives a unique remainder $a(x)+b(x)y$, proving freeness. Over $x=1$ the equation reduces to $y^2=0$. There is one point, but $CC[y]\/(y^2)$ has dimension two over $CC$.
+ Solve $x^2-u x+1=0$, then use $y=1/x$. At $2$ the double root $1$ gives one point. At $0$ the roots $±i$ give two. At $5/2$ the roots $2,1/2$ give two.
+ A finite list of Laurent polynomials has a common lower bound for all exponents appearing. Multiplication by ordinary polynomials and addition preserve this bound. The list cannot produce an arbitrarily negative power.
+ The plane $x=0$ has dimension two and the line $y=z=0$ dimension one. The points $(a,0,0)$ for $a≠0$ lie only on the smaller component. The origin lies on both.
+ Given any $x,z$ set $y=z^3+x z$. Every pair occurs, so the polynomial identity test proves independence. In the other projection the equation is monic of degree three in $z$, giving generators $1,z,z^2$ over $CC[x,y]$. Over $(0,0)$ there is just $(0,0,0)$ with fiber ring $CC[z]\/(z^3)$ of dimension three as a vector space.
]

= A first-order point

The tangent line to $y=x^2$ at $(1,1)$ has slope two. At the sharp tip of $y^2=x^3$ we might expect another line. Linearizing its equation gives no restriction at all. What exactly does this computation measure?

#plate[
 #image("../art/algebraic-geometry-tangents.svg",width:99%,alt:"At a smooth point of the parabola a single line describes first-order motion. At the cusp origin the entire shaded plane passes the first-order test.")
][The line on the left and shaded region on the right show real slices of the tangent spaces translated to the chosen points.]

== Freeze the second-order terms

Use the ring $D=CC[ε]\/(ε^2)$ of *dual numbers*. Every element has the form $a+b ε$ with $a,b in CC$. For a point $p in X subset.eq Aff^n$ and a vector $v in CC^n$, try the perturbed coordinates $p_i+ε v_i$. Expanding a polynomial and using $ε^2=0$ gives
$ f(p+ε v)=f(p)+ε sum_(i=1)^n frac(∂ f,∂ x_i)(p) v_i. $
For a monomial the coefficient of $ε$ comes from choosing the perturbation in exactly one factor and the constant term in all others. This proves the identity term by term.

The *Zariski tangent space* $T_p X$ consists of the $v$ for which $f(p+ε v)=0$ for every $f in I(X)$. Each test is linear in $v$, so the result is a vector space. A translated picture draws $p+T_p X$ in the ambient affine space.

#pagebreak(weak: true)
== Compute with the Jacobian

For generators $f_1,…,f_r$ of $I(X)$ assemble the *Jacobian matrix* $J(p)$ with entry $frac(∂ f_j,∂ x_i)$ at row $j$, column $i$, evaluated at $p$. If each generator vanishes at the perturbed point, then so does every polynomial combination in the ideal. Therefore
$ T_p X=ker J(p), quad dim T_p X=n-"rank" J(p). $

We call $p$ *smooth* on a complex affine variety of dimension $d$ if $dim T_p X=d$, and *singular* otherwise. On a reducible set use the largest dimension of a component through $p$. At a hypersurface cut out by an irreducible polynomial, the tangent dimension is $n-1$ exactly when its gradient is nonzero.

#worked[Read the two pictures][
  For $f=y-x^2$ the row at $(1,1)$ is $(-2,1)$. A vector $(u,v)$ is tangent exactly when $v=2u$, giving the translated line $y-1=2(x-1)$.

  For $g=y^2-x^3$ the row $(-3x^2,2y)$ is zero at the origin. By Lesson 6, the parametrization $(t^2,t^3)$ has kernel $(g)$ on polynomials. This kernel is prime since the image is a domain. Hence $g$ generates the full vanishing ideal. The curve has dimension one, while $T_0 X=CC^2$. The point is singular.
]

The requirement that our equations generate $I(X)$ is essential. The equation $y^2=0$ cuts out the same set of ordinary points as $y=0$. Linearizing just $y^2$ at those points gives no condition. For the reduced line we use the radical ideal $(y)$ and get a one-dimensional tangent space. Later we will give the thicker equation its own interpretation.

#pagebreak(weak: true)
== Recover the tangent space from the ring

Why should this test depend only on $X$, regardless of how we embed it? Write $A=CC[X]$ and $m$ for functions vanishing at $p$. A tangent vector gives a homomorphism $A→D$ by evaluation at $p+ε v$. Write it as
$ a ↦ a(p)+ε δ(a). $
The coefficient $δ$ is linear over $CC$ and satisfies $δ(a b)=a(p) δ(b)+b(p) δ(a)$ by multiplication in $D$. This product rule forces it to vanish on $m^2$, the sums of products of two functions vanishing at $p$. It also vanishes on constants. It is thus determined by a linear functional on $m\/m^2$.

#worked[Reverse the construction][
  Take any linear functional $ℓ:m\/m^2→CC$ and set $δ(a)=ℓ([a-a(p)])$. To verify the product rule expand
  $ a b-a(p)b(p)=a(p)(b-b(p))+b(p)(a-a(p)) $
  $ quad +(a-a(p))(b-b(p)). $
  The last term lies in $m^2$, so applying $ℓ$ gives the required rule. Thus the displayed map to $D$ is a homomorphism. The images of the coordinates are $p_i+ε δ(x_i)$ and satisfy the equations of $X$. Taking $v_i=δ(x_i)$ recovers a tangent vector.
]

The two constructions undo each other because a $CC$-algebra homomorphism out of $A$ is determined by its values on the coordinates. We have proved a canonical identification
$ T_p X ≅ (m\/m^2)^*. $
The star here denotes the linear dual. The quotient $m\/m^2$ is the *cotangent space*. An isomorphism of varieties carries the corresponding point ideals and their squares to each other. The tangent dimension is therefore an invariant of the pointed variety.

#pagebreak(weak: true)
== Differentiate a map

If $F:X→Y$ is polynomial, evaluate it at a first-order point of $X$. The result satisfies all equations of $Y$ by the pullback property. Its $ε$-coefficient is $J_F (p) v$. This defines the linear map
$ d F_p:T_p X→T_(F(p)) Y, quad v↦J_F (p) v. $
Doing the same substitution through two successive maps gives the chain rule $d(G∘F)_p=d G_(F(p)) ∘ d F_p$. An isomorphism therefore gives an isomorphism of tangent spaces, with inverse coming from the inverse map.

#idea[What goes wrong at the cusp?][
  For $F(t)=(t^2,t^3)$ the derivative at zero is the zero map. The parameter line has one direction there. Its image under the derivative misses every nonzero vector in the two-dimensional tangent space at the cusp. Next we will see why even this bijective parametrization lacks a regular inverse.
]

For the intrinsic description in local language see #read-more("https://stacks.math.columbia.edu/tag/0B28",[The Stacks Project on tangent spaces]).

#practice[
+ Write the translated tangent line to $x y=1$ at $(2,1/2)$.
+ Locate every singular point of $y^2=x^2(x+1)$. Check that the equation generates a radical ideal.
+ Find the tangent space to $x y=0$ at $(2,0)$ and at $(0,0)$. Give a basis of $m\/m^2$ at the origin.
+ For $X$ parametrized by $(t,t^2,t^3)$, exhibit generators for $I(X)$ and compute the tangent space at $(1,1,1)$.
+ Find all points where the derivative of the projection $(x,y)↦x$ on $x^2+y^2=1$ is zero. Compare with the cardinality of each corresponding fiber.
][
+ The row $(1/2,2)$ gives $1/2 (x-2)+2(y-1/2)=0$, or $x+4y=4$.
+ The monic quadratic in $y$ would factor only if $x^2(x+1)$ were a square in $CC[x]$. The simple root at $-1$ prevents this, so the principal ideal is prime. Both partial derivatives vanish when $y=0$ and $x(3x+2)=0$. Only $x=0$ among these possibilities also satisfies the curve equation. The origin is the sole singular point.
+ The ideal $(x y)$ is radical by Lesson 3. Its row $(y,x)$ at $(2,0)$ forces the second component to vanish. At $(0,0)$ all vectors qualify. In the coordinate ring $m=(x,y)$ and products have no linear terms, so the classes of $x,y$ form a basis modulo $m^2$.
+ The relations $y-x^2,z-x^3$ suffice. Reduction by them leaves a polynomial in $x$ that must be identically zero if it vanishes along the parametrization. At the point the two rows give $v=2u,w=3u$. The tangent space is spanned by $(1,2,3)$.
+ Tangents satisfy $x u+y v=0$ and projection sends $(u,v)$ to $u$. For $y≠0$ choose $(u,v)=(1,-x/y)$. For $y=0$ the equation forces $x=±1$ and $u=0$. These two points are exactly the points where the derivative vanishes. Each corresponding fiber has just one point since $y^2=0$.
]

= Separate two branches

A *cusp* and a *node* both fail the first-order test. The cusp $C$ is defined by $y^2=x^3$. Our node lies on $N$ given by $y^2=x^2(x+1)$. Both have their only singular point at the origin. Draw the curves, then draw a new copy of the parameter line beneath each picture. How many parameter values should be marked below the singular point?

#plate[
 #image("../art/algebraic-geometry-normalization.svg",width:97%,alt:"The cusp at left has the single marked parameter zero. The self-crossing curve at right marks two parameter values, minus one and one.")
][The lower lines record the inputs sent to the red points above. We will derive both parametrizations from the slopes of lines through the origin.]

== Follow a line of slope t

Away from $x=0$ set $t=y/x$. On $C$ this gives $t^2=x$. On $N$ we obtain $t^2=x+1$. In each case $y=t x$, so the maps from the parameter line are
$ C: quad t↦(t^2,t^3), $
$ N: quad t↦(t^2-1,t(t^2-1)). $
Each formula works for every $t$ by direct substitution. At $x=0$ the equation on either curve forces $y=0$. The cusp receives $t=0$. The node receives both $-1$ and $1$. The maps cover their curves and each is an isomorphism on the open sets corresponding to $x≠0$.

#pagebreak(weak: true)
== Which parameter functions descend?

By pullback, view the two coordinate rings as subrings of $CC[t]$. Injectivity follows from surjectivity of the point maps. For the cusp we get
$ A_C=CC[t^2,t^3]={h in CC[t] mid(|) h'(0)=0}. $
The generators produce no linear term. Conversely every even degree and every odd degree from three onwards is a sum of twos and threes, so every polynomial lacking the linear term occurs.

For the nodal curve we get
$ A_N=CC[t^2-1,t(t^2-1)] $
$ = {h in CC[t] mid(|) h(-1)=h(1)}. $
Every polynomial in the generators has the same value at these two inputs. For the converse, subtract the common value $c$. The result is divisible by $t^2-1$ by the factor theorem. Group the quotient into even and odd terms to obtain
$ h=c+(t^2-1)a(t^2)+t(t^2-1)b(t^2). $
Since $t^2=(t^2-1)+1$, this lies in $A_N$.

#idea[Two ways to lose a parameter][
  In both cases $t=y/x$ belongs to the function field yet is absent from the coordinate ring. For the node this is because $t$ would have to agree at two inputs. On the cusp the obstruction is its nonzero derivative at zero.
]

Neither obstruction disappears by choosing a better denominator near the origin. If $t=a/b$ with $a,b$ in the relevant ring and $b$ nonzero at the origin, then $a=t b$ on the parameter line. At the cusp this gives $a'(0)=b(0)≠0$. At the node the two values of $t b$ are opposite and nonzero. Both conclusions contradict membership of $a$ in its ring.

#pagebreak(weak: true)
== Add the missing functions

For a domain $A$ an element $z$ of its fraction field is *integral over* $A$ if it satisfies a monic polynomial with coefficients in $A$. The set of such elements is its *integral closure* in this field. Passing to this ring is called *normalization*. Here is a direct calculation for both curves.

In our two cases $CC(C)=CC(N)=CC(t)$ under the indicated identifications. Indeed the generators lie in $CC[t]$ and their quotient gives $t$. Also $t^2$ belongs to either ring $A$. Every $h in CC[t]$ has the form $a+b t$ with $a,b in A$ by splitting into even and odd terms. It satisfies the monic relation
$ (h-a)^2-b^2 t^2=0. $
Thus every polynomial in $t$ is integral over $A$.

#worked[Exclude fractions with true denominators][
  Suppose a fraction $p/q$ in lowest terms in $CC(t)$ is integral over $A$. Its monic equation also has coefficients in $CC[t]$. Clearing $q^m$ from an equation of degree $m$ gives
  $ p^m+c_(m-1) p^(m-1) q+…+c_0 q^m=0. $
  Consequently $q$ divides $p^m$. Since $p$ and $q$ are coprime, $q$ is constant. Hence the integral closure is exactly $CC[t]$.
]

The inclusions $A_C,A_N subset.eq CC[t]$ thus give the normalization maps we drew. Both are finite by the generators $1,t$. They are *birational*, meaning here that there is an isomorphism on dense opens. This differs from the normalization theorem of Lesson 8, which projects a variety onto an affine space of its dimension. The arrows in today’s examples run from the smoother space to the original curve.

#pagebreak(weak: true)
== Read directions from the parameter

At $t=±1$ the derivative of the nodal map is $(2t,3t^2-1)=(±2,2)$. The two slopes are $±1$. At the cusp the derivative at zero vanishes, but $y/x=t$ for nearby nonzero inputs, so the limiting slope is zero.

For a plane curve through the origin, choose a polynomial generating its vanishing ideal. Its lowest nonzero homogeneous part gives the *tangent cone* equation. A homogeneous polynomial of degree $m$ has all terms of total degree $m$. If a parametrized arc begins with $(a s^k,b s^k)$ and higher terms, with $(a,b)≠(0,0)$ and $k≥1$, the coefficient at order $k m$ is the degree-$m$ part evaluated at $(a,b)$. This must vanish.

The cusp has cone $y^2=0$, one doubled line. For the node it is $y^2-x^2=0$, two distinct lines. Both agree with the parametrizations and distinguish the two examples where the Zariski tangent space alone could not.

#practice[
+ Which of $t^3,t^4,t^3-t$ are polynomial functions pulled back from the cusp? Which come from the node?
+ Verify the ring of the node has fraction field $CC(t)$ by exhibiting the rational inverse on the appropriate open and specifying the two omitted inputs.
+ Show any line $y=m x$ cuts the cusp in order two at the origin when $m≠0$ and order three when $m=0$. Use substitution into the equation.
+ Compute the tangent cone of $y^2=x^4+x^5$ at the origin. Can the cone alone distinguish this singularity from our cusp?
+ Show the integral closure really is a ring. If $u,v$ are integral over $A$, first prove $A[u,v]$ is finite over $A$. Adapt the adjugate argument in Lesson 8 to multiplication by $w in A[u,v]$.
][
+ For the cusp $t^3$ and $t^4$ work, while $t^3-t$ has a linear term. For the node $t^4$ and $t^3-t$ agree at $±1$, while $t^3$ has opposite values there. Explicitly the two that work on the node are $(x+1)^2$ and $y$.
+ Drop $t=±1$ from the parameter line and the origin from the curve. There $t=y/x$ gives $t^2=x+1$ and $t(t^2-1)=y$, so the two maps undo one another. Since $x,y$ are polynomials in $t$ and $t$ is their quotient $y/x$, the fraction fields agree.
+ Substitution gives $m^2 x^2-x^3=x^2(m^2-x)$. For nonzero $m$ the second factor has nonzero constant term, giving order two. For $m=0$ we have $-x^3$, of order three.
+ The lowest part is $y^2$, identical to the cusp cone. It cannot distinguish the two. Intersecting with $y=0$ gives order four for this equation and three for the cusp.
+ Use the two monic relations to reduce powers of $u$ and $v$ separately. Products of powers below those degrees give a finite generating column $s$ including $1$. Express $w s=M s$ with entries of $M$ in $A$. Multiplying $(w I-M)s=0$ by its adjugate shows $det(w I-M)$ kills $1$, so it is zero. The polynomial $det(T I-M)$ is monic in $T$, proving integrality. In particular this applies to $u-v$ and $u v$.
]

= A second chart for infinity

The vertical line $x=1$ meets $y=x^2$ only at $(1,1)$ in the affine plane. A direction common to the line and the distant part of the parabola suggests where to look for a second meeting. To treat directions as points we change the way we write coordinates.

== Projective space

A point of $Proj^n$ is a one-dimensional linear subspace of $CC^(n+1)$. Choose any nonzero vector on that line and write its *homogeneous coordinates* $[X_0:…:X_n]$. Two lists represent the same point if one is a nonzero scalar multiple of the other. Thus $[2:4:2]=[1:2:1]$, while the all-zero list represents nothing.

In $Proj^2$ write the coordinates $[X:Y:Z]$. The part $U_Z$ where $Z≠0$ can be described by dividing all coordinates by $Z$.
$ [X:Y:Z]=[x:y:1], quad x=X/Z, quad y=Y/Z. $
This is a copy of the affine plane, called an affine chart. Its complement $Z=0$ is the *line at infinity*, a copy of $Proj^1$ in coordinates $[X:Y]$.

#worked[Change charts][
  Where $Y≠0$ normalize to $[u:1:v]$ with $u=X/Y$ and $v=Z/Y$. On the overlap with $U_Z$ the transition formulas are
  $ u=x/y, quad v=1/y, quad x=u/v, quad y=1/v. $
  The point $[0:1:0]$ has no coordinates in $U_Z$ yet is just $(u,v)=(0,0)$ in $U_Y$.
]

In any dimension the charts $U_i$ defined by $X_i≠0$ cover $Proj^n$. Each has $n$ free coordinates. Each change of chart uses fractions whose denominators are nonzero on the overlap.

#pagebreak(weak: true)
== Equations that survive rescaling

A form $F$ of degree $d$ is a homogeneous polynomial of degree $d$. It obeys $F(λ X,λ Y,λ Z)=λ^d F(X,Y,Z)$. Its numerical value may change when we rescale, but its vanishing is well-defined. Common zeros of forms are *projective algebraic sets*. These are the closed sets of the projective Zariski topology. Pool the defining forms for an intersection. For a union of two sets, take all products of one form from each list. Each product is again homogeneous.

To *homogenize* $f(x,y)$ of degree $d$, insert powers of $Z$ to make every term have degree $d$.
$ F(X,Y,Z)=Z^d f(X/Z,Y/Z). $
The right side is expanded as a polynomial before setting $Z=0$. Setting $Z=1$ instead is *dehomogenization*. On each chart the induced topology is the affine one, since forms dehomogenize and polynomial equations homogenize.

#plate[
 #image("../art/algebraic-geometry-charts.svg",width:98%,alt:"In the Z chart x equals one meets the parabola at one point. In the Y chart the transformed line u equals v meets v equals u squared at zero and one.")
][Two views of the same projective curves. The right chart includes the point of the conic absent from the left.]

Our parabola becomes $Q=V(X^2-Y Z)$ and the line becomes $X=Z$. At infinity $X=0$, hence the only possibility is $[0:1:0]$, and it satisfies both equations. In $U_Y$ the equations are $v=u^2$ and $u=v$. So $u(u-1)=0$. Both meetings are simple. The root $1$ is the old point $[1:1:1]$, while $0$ is the new one.

#pagebreak(weak: true)
== Close a set without creating extra points

The *projective closure* of an affine algebraic set $S$ is its closure after inserting $Z=1$. It is cut out by homogenizing all members of $I(S)$. Indeed each resulting form vanishes on $S$ and hence on its closure. Conversely, any homogeneous form vanishing on $S$ dehomogenizes into $I(S)$. Rehomogenizing recovers the form up to an extra factor $Z^k$ in the original, accounting for any drop in degree. Thus vanishing of all our homogenized forms forces every homogeneous equation of the closure.

For a single equation $f$ with $(f)$ radical, every polynomial in the ideal is a multiple of $f$. Homogenizing a product is the product of the homogenizations because total degrees add. In particular $Q$ really is the closure of the parabola.

#worked[Why a list of generators can mislead][
  In the plane $x=0$ and $x y-1=0$ have no common point. Homogenizing these two equations alone gives $X=0$ and $X Y-Z^2=0$. Both hold at $[0:1:0]$. But the original ideal contains $1$ by Lesson 5. Its homogenization excludes every point, as the closure of the empty set requires.
]

== Directions of parallel lines

Consider $y=m x+b$ and $y=m x+c$ with $b≠c$. Subtract their homogeneous equations to get $(b-c)Z=0$. Their intersection is forced onto $Z=0$, where $Y=m X$. This gives exactly $[1:m:0]$. Every vertical line instead has direction $[0:1:0]$.

A point is “at infinity” only relative to a chart. Once we know which homogeneous coordinate is nonzero we can compute in its chart using ordinary affine equations. This is how we will define local intersection counts throughout the projective plane.

#pagebreak(weak: true)
== Count all roots on the projective line

Let $H(U,V)$ be a nonzero binary form of degree $d$. Write $h(t)=H(1,t)$ and let $e$ be its degree, which can be smaller than $d$. Over $CC$ factor $h(t)=c product_(j=1)^e (t-r_j)$. Homogeneity gives
$ H(U,V)=c U^(d-e) product_(j=1)^e (V-r_j U). $
The formula first holds when $U≠0$, hence as a polynomial identity. The ordinary roots give $[1:r_j]$. The remaining $d-e$ factors count $[0:1]$, with local variable $s=U/V$ there. In this way a nonzero binary form always has $d$ zeros counted with multiplicity on $Proj^1$.

#worked[Account for every factor][
  For $H(U,V)=U V^2-U^2 V$ the polynomial $h(t)=t(t-1)$ has degree two. In the other chart $H(s,1)=s(1-s)$. Together the charts give $[1:0],[1:1],[0:1]$, each once. The shared root at $1$ is counted just once.
]

#practice[
+ Write $[2:-4:6]$ in each of the three charts by setting the chart coordinate to one.
+ Find the points at infinity of $x^2+y^2=1$. Which are real?
+ For any $c in CC$ show that $X=c Z$ meets $Q$ simply at $[0:1:0]$. Use the $Y$ chart to include $c=0$.
+ Factor $H(U,V)=U^2 V^2-U^3 V$ and list the multiplicities on $Proj^1$. Verify the order at $[0:1]$ in local coordinates.
+ Prove any two distinct projective lines in $Proj^2$ meet in exactly one point. Translate the problem to a matrix rank.
][
+ Division by $2,-4,6$ gives $[1:-2:3]$, $[-1/2:1:-3/2]$ and $[1/3:-2/3:1]$, respectively.
+ At $Z=0$ the equation becomes $X^2+Y^2=0$. If $X=0$ then $Y=0$ too, which is excluded. Divide by $X^2$ to obtain $[1:i:0]$ and $[1:-i:0]$. Neither admits real coordinates.
+ In the $Y$ chart $u=c v$ and $v=u^2$ give $u(1-c u)=0$. The factor in parentheses is one at $u=0$, so this root is simple for every $c$. At $c=0$ the other intersection $[0:0:1]$ lies outside this chart.
+ We get $U^2 V(V-U)$. Thus $[0:1]$ counts twice and $[1:0],[1:1]$ each once. In the second chart $H(s,1)=s^2(1-s)$ has order two at zero.
+ Each equation gives a nonzero row of length three. Distinct lines mean the rows are not proportional. Their matrix has rank two, so its kernel in $CC^3$ has dimension one. The nonzero vectors in this kernel represent a single projective point.
]

= A whole conic from one line

In the affine chart the map $t↦(t,t^2)$ misses one point of $Q$. We can make it cover the whole conic by using a projective parameter. The key is to ensure that changing a representative of a point never changes the image.

== Maps in charts

Between varieties covered by affine charts, call a map *regular* or a *morphism* if near each point it lands in a target chart and its coordinates there are regular functions on an open neighborhood in a source chart. The transition formulas preserve regularity because their denominators are nonzero where we use them. On affine varieties this agrees with polynomial maps by Lesson 7.

For a map into $Proj^m$ try a tuple $[F_0:…:F_m]$ of forms of the same degree on the source projective space. Scaling the input by $λ$ scales all outputs by the same power of $λ$. Wherever some $F_j≠0$, the coordinates in the corresponding target chart are quotients $F_i\/F_j$, regular there. A common zero of all entries is called a *base point* of that tuple.

#worked[Cancel before declaring a map undefined][
  On $Proj^1$ the tuple $[U^2:U V]$ has a common zero at $[0:1]$. On $U≠0$ it gives the identity $[U:V]$. The identity extends across the missing point. The original tuple itself still gives $[0:0]$ there, so we use the second expression for the extension.
]

A *rational map* from an irreducible variety is a regular map on some nonempty open, where two such descriptions are identified if they agree on a common dense open. For projective targets these descriptions agree everywhere on their overlap. Indeed, in local coordinates write the two outputs as $[a_0:…:a_m]$ and $[b_0:…:b_m]$. They agree exactly where every $a_i b_j-a_j b_i$ vanishes. These regular functions vanish on a dense open and hence on the whole patch. The descriptions therefore glue on the union of their domains, which can be larger than the domain of the original tuple.

#pagebreak(weak: true)
== The conic and its inverse

Homogenize both the parameter and the output of $t↦(t,t^2)$. With $t=V/U$ this gives
$ ν:Proj^1→Q, quad [U:V]↦[U V:V^2:U^2]. $
The three quadratics have no simultaneous projective zero. Their values satisfy $X^2=Y Z$ identically.

#plate[
 #table(columns: 3,
 [Parameter],[Image on $Q$],[Recover the parameter],
 [$[1:t]$],[$[t:t^2:1]$],[$[Z:X]$],
 [$[s:1]$],[$[s:1:s^2]$],[$[X:Y]$])
][The two rows describe overlapping charts. At the point with $Z=0$ only the second row is available.]

On the overlap, $[Z:X]=[X:Y]$ because $Z Y=X^2$ and the lists are nonzero. Every point has $Z$ or $Y$ nonzero, since otherwise $X=0$ also. The two formulas therefore glue to a regular map $Q→Proj^1$. Composing with $ν$ in the first chart gives $[1:t]$ back. In the second it gives $[s:1]$ back. In the other direction the equation of $Q$ forces exactly the displayed forms of the images. Thus $ν$ is an isomorphism.

#idea[An embedding can change the degree][
  A line and a smooth conic can represent the same abstract projective curve. The difference is how they sit in the plane. Restrict $a X+b Y+c Z$ to $Q$. In the parameter it becomes $a U V+b V^2+c U^2$. For a genuine line the coefficients are not all zero, so this binary quadratic gives exactly two roots counted with multiplicity.
]

#pagebreak(weak: true)
== Tangents, including the point at infinity

At the parameter $[1:t_0]$, consider the line
$ Y-2t_0 X+t_0^2 Z=0. $
The restricted quadratic is $(V-t_0 U)^2$, a double zero at this parameter. On $Z=1$ this is the tangent computed in Lesson 1. At $[0:1]$, the line $Z=0$ restricts to $U^2$. In the $Y=1$ chart the conic is $v=u^2$ and the line is $v=0$, verifying tangency by the derivative as well.

Conversely every nonzero quadratic with a double root is a scalar times the square of a linear form. The coefficients of the quadratic recover the line uniquely up to scale. Thus these are all the tangent lines of $Q$.

#worked[Why the projection from a point may fail][
  Try the map $[X:Y:Z]↦[X:Y]$ from $Proj^2$ to $Proj^1$. It works off $p=[0:0:1]$. Along the line $Y=m X$ its value off $p$ is constantly $[1:m]$.

  If a regular extension at $p$ existed, continuity on each such line would force the value at $p$ to be $[1:m]$. Indeed the inverse image of that closed point contains a dense open of the line. Different slopes give different required values. So there is no extension.
]

Regular maps are continuous because they are continuous in charts. There the inverse image of the zero set of a function is locally given by setting the numerator of a regular fraction equal to zero. A subset closed on each member of an open cover is closed, by taking complements.

Lesson 18 will resolve the projection problem by changing its source. The added points will keep the different slope values apart.

#pagebreak(weak: true)
== Regular functions on the projective line

Suppose $h:Proj^1→Aff^1$ is regular everywhere. On $U≠0$ it is a polynomial $p(t)$, and on $V≠0$ it is a polynomial $q(s)$, by Lesson 7 on the affine line. On the overlap,
$ p(t)=q(1/t). $
The left uses only nonnegative powers of $t$ and the right only nonpositive powers. Laurent polynomial coefficients are unique, since we can multiply by a common power and compare ordinary polynomials. Hence both sides are constant.

This explains a limitation of our affine dictionary. The ring of global regular functions on $Proj^1$ is just $CC$, the same as that of a point. But $Proj^1$ has more than one point. It is not affine, since isomorphic coordinate rings of affine varieties would give isomorphic varieties.

#practice[
+ Show $[U:V]↦[U:V^2]$ fails to define a map of projective points. Test two representatives.
+ Compute the parameter and tangent line at $[6:9:4]$ of $Q$. Check your answer by substitution.
+ Find the full preimage of $Y+Z=0$ under $ν$. Which affine points of $Q$ does it give?
+ Prove a regular map $Proj^1→Aff^n$ must be constant. Why is this compatible with the nonconstant map $ν$?
+ For a matrix with rows $(a,b)$ and $(c,d)$, show that $[U:V]↦[a U+b V:c U+d V]$ is an automorphism when $a d-b c≠0$. Describe the map off the base point when the matrix has rank one.
][
+ The same input point $[1:1]=[2:2]$ would give $[1:1]$ and $[2:4]=[1:2]$, which are distinct. Doubling the representative doubles $U$ and quadruples $V^2$.
+ The parameter is $[4:6]=[2:3]$. Substituting $t_0=3/2$ gives $4Y-12X+9Z=0$. The point satisfies it since $36-72+36=0$. Restriction gives $(2V-3U)^2$, so contact is double.
+ Solve $V^2+U^2=0$. The two parameters are $[1:i]$ and $[1:-i]$. In $Z=1$ these give $(i,-1)$ and $(-i,-1)$, the missing real-sketch intersections of Lesson 1.
+ Each output coordinate is a global regular function on the projective line, hence constant. The conic lies in a projective plane and the coordinates in any one chart do not describe its entire image. The ratios used for $ν$ need only be regular on the corresponding chart preimages.
+ For nonzero determinant, a nonzero column has nonzero image and the inverse matrix defines an inverse morphism. In rank one the kernel is a line, giving a single projective base point. Every other vector maps into the same one-dimensional image space and hence to the same projective point.
]

= A surface ruled in two ways

Pick two points $[s:t]$ and $[u:v]$ independently on projective lines. Each has two charts. Choosing a chart in each factor gives four affine planes in the product $Proj^1 times Proj^1$. Can we treat the entire product as one closed set in projective space?

== A rank-one matrix

The *Segre map* sends a pair to
$ ([s:t],[u:v])↦[s u:s v:t u:t v]=[A:B:C:D]. $
Scaling the two inputs by $λ$ and $μ$ scales all four entries by $λ μ$. At least one product is nonzero. Arrange them in a matrix.
$ mat(A,B;C,D)=mat(s;t) mat(u,v). $
It has rank one, so $A D-B C=0$. Conversely a nonzero matrix with zero determinant has rank one. It factors as a column times a row. Its column space and row space recover both projective inputs uniquely.

On $s u≠0$ write $x=t/s$, $y=v/u$. The image $[1:y:x:x y]$ is polynomial in these coordinates. Normalizing a nonzero coordinate in each factor gives the same check in all four charts, so the map is regular.

#plate[
 #image("../art/algebraic-geometry-rulings.svg",width:94%,alt:"An oblique view of the saddle z equals xy. Two highlighted straight lines on the saddle meet, one holding x fixed and the other holding y fixed.")
][On $A≠0$ take $x=C/A$, $y=B/A$ and $z=D/A$. The determinant equation is $z=x y$. Fixing either input traces a straight line.]

#pagebreak(weak: true)
== A regular inverse

On $A≠0$ recover $[s:t]=[A:C]$ and $[u:v]=[A:B]$. These pairs are both nonzero. Their image is
$ [A^2:A B:A C:B C]=[A:B:C:D] $
because $B C=A D$. On every other chart pick the column and row containing the chosen nonzero entry. Proportionality of all nonzero columns and of all nonzero rows gives agreement on overlaps. The inverse is regular by these formulas.

A regular map identifying its source with a closed subset through a regular inverse there is called a *closed embedding*. The Segre map gives one, realizing the product as the quadric surface $A D=B C$ in $Proj^3$.

#worked[Two families of lines][
  Fix $[s:t]$ and vary $[u:v]$. The resulting coordinates are linear combinations of the independent vectors
  $ (s,0,t,0), quad (0,s,0,t), $
  so the images form a projective line. Switching the factors gives a second family. Two lines in one family with different fixed inputs are disjoint by injectivity of the map. A line of the first family and one of the second meet exactly at the image of the pair of their fixed inputs.
]

== Place a line in higher dimension

A different construction takes all monomials of degree $d≥1$ in $U,V$ as coordinates,
$ ν_d [U:V]=[U^d:U^(d-1)V:…:V^d]. $
This is the degree-$d$ *Veronese map* of the projective line. The powers at the two ends ensure it is defined everywhere. The case $d=2$ is the conic of Lesson 12 after reordering coordinates. Let us prove the embedding property in degree three by finding its equations.

#pagebreak(weak: true)
== The twisted cubic

Write the degree-three map as
$ [U:V] ↦ [U^3:U^2 V:U V^2:V^3]=[A:B:C:D]. $
Direct substitution shows the following three forms vanish on its image.
$ A C-B^2, quad A D-B C, quad B D-C^2. $
They are the two-by-two minors of the matrix
$ mat(A,B,C;B,C,D). $

#worked[Prove these equations suffice][
  Suppose all three minors vanish. If $A≠0$, set $A=1$ by scaling. The first two equations give $C=B^2$ and $D=B C=B^3$. Thus the point is $[1:t:t^2:t^3]$ with $t=B$ in these normalized coordinates.

  If $D≠0$, set $D=1$ instead. The last two equations give $B=C^2$ and $A=C^3$. The point is $[s^3:s^2:s:1]$ with $s=C$. If both $A,D$ were zero then $B^2=C^2=0$, impossible for projective coordinates.
]

The charts give the inverse formulas $[A:B]$ and $[C:D]$. They agree on the overlap by $A D=B C$. Hence these quadrics cut out the image as a set and the map is a closed embedding. We have not needed a claim that the equations generate every relation as an ideal.

A hyperplane is given by one nonzero linear equation. On the twisted cubic such an equation restricts to
$ a U^3+b U^2 V+c U V^2+d V^3. $
It cannot vanish identically since the monomials are independent. Thus each hyperplane meets the curve in three parameter roots with multiplicity. This explains the word “cubic” even though the equations we used all have degree two.

#pagebreak(weak: true)
== Compare two views of the same curve

The twisted cubic also lies on the quadric of the Segre map. Its matrix factors as follows.
$ mat(U^3,U^2 V;U V^2,V^3)=mat(U^2;V^2) mat(U,V). $
In the product, the pairs $([U^2:V^2],[U:V])$ form the graph of the squaring map with the output listed first. A line fixing the second input meets this graph once. Fixing the first input instead can give two meetings.

#idea[Choose the right equations for the question][
  The three minors test membership in the twisted cubic. The single determinant locates a surface that holds the curve. The graph description tells which points of that surface to keep. We can move between these descriptions by matrix factorization.
]

#practice[
+ Recover both factors of the Segre point $[6:9:4:6]$ and check by multiplication.
+ Which points of the twisted cubic lie on the line of the quadric whose fixed first factor is $[1:4]$? Give the parameters. What changes at $[1:0]$?
+ The first and last minors for the twisted cubic vanish at $[1:0:0:1]$. Is this point on the curve? Explain the danger of dropping the middle minor.
+ Find a hyperplane that has a triple parameter root at $[1:2]$ on the twisted cubic.
+ Generalize the chart proof to $ν_d$ with $d≥2$. Show that the two-row matrix with rows $(X_0,…,X_(d-1))$ and $(X_1,…,X_d)$ has all its two-by-two minors zero exactly on the image.
][
+ Take $[6:4]=[3:2]$ from the first column and $[6:9]=[2:3]$ from the first row. Their ordered products are $6,9,4,6$.
+ The equation $V^2=4U^2$ gives $[1:2]$ and $[1:-2]$, mapping to $[1:2:4:8]$ and $[1:-2:4:-8]$. For the new factor $V^2=0$ gives only $[1:0]$, with a double root.
+ The middle expression $A D-B C$ evaluates to $1$, so the point is outside. In fact all $[A:0:0:D]$ satisfy the first and last conditions, but only the two endpoints with $A D=0$ are on the curve.
+ Expand $(V-2U)^3=V^3-6U V^2+12U^2 V-8U^3$. Take $D-6C+12B-8A=0$.
+ #block(breakable: false)[On the image the rows are multiples of the same vector of degree $d-1$ monomials. Conversely, when $X_0≠0$, normalize it to one. The minors using the first column give $X_(i+1)=X_1 X_i$, hence $X_i=X_1^i$. When $X_d≠0$ reverse the argument. If both endpoints vanish, the first nonzero entry $X_j$ would be interior and $X_(j-1) X_(j+1)-X_j^2$ would be nonzero. Thus the two charts suffice, with inverses from the first and last columns.]
]

= Give each point its share

Intersect the parabola $y=x^2$ with $y^2=x y$. Eliminating $y$ gives $x^4-x^3=x^3(x-1)$. The quotient has dimension four, with three powers assigned to the root zero and one to the root one. How can we distribute the count when elimination is less convenient?

#plate[
 #table(columns: 3,
 [Location],[Local equation on the parabola],[Dimension],
 [$p=(0,0)$],[$x^3=0$],[$3$],
 [$q=(1,1)$],[$x-1=0$],[$1$],
 [Together],[$x^3(x-1)=0$],[$4$])
][Near $p$ the factor $x-1$ is invertible. Near $q$ the factor $x^3$ is invertible. Localization makes both simplifications exact.]

== Local intersection algebras

Let $f,g in R=CC[x,y]$ have a finite set of common zeros. At such a point $p$ let $m_p$ be its maximal ideal in the ambient plane. Define
$ B_p=R_(m_p)\/(f,g), quad i_p (f,g)=dim_(CC) B_p. $
Here $R_(m_p)$ consists of polynomial fractions with denominator nonzero at $p$. We take the quotient by the ideal generated by the images of the two equations in that ring. The integer $i_p$ is their local *intersection multiplicity*. Evaluation at $p$ induces a surjection $B_p→CC$, so each point contributes at least one. We will prove it is finite and that the sum of these integers equals the dimension of $R\/(f,g)$.

We keep the equations with all their powers. For instance, $f=y$ paired with $g=x$ gives dimension one at the origin, while $f=y$ paired with $g=x^2$ gives dimension two at the same point.

#pagebreak(weak: true)
== Separate the point ideals

We prove a more general fact. Suppose $J subset.eq R$ has zero set $V(J)={p_1,…,p_r}$. If the set is empty, Lesson 5 gives $J=R$ and the quotient has dimension zero. Otherwise put $m_i=m_(p_i)$. By the strong Nullstellensatz,
$ sqrt(J)=inter.big_(i=1)^r m_i. $
By the last exercise in Lesson 5 there is a common exponent $N≥1$ with $(sqrt(J))^N subset.eq J$.

Distinct point ideals are *comaximal*, meaning $m_i+m_j=R$. Choose a coordinate where the points differ. Subtract its two translated coordinate functions to obtain a nonzero constant in the sum. The powers $m_i^N,m_j^N$ are comaximal too. Write $1=u+v$ with $u in m_i$, $v in m_j$ and expand $(u+v)^(2N-1)$. Every term lies in one of the two powers.

#worked[The Chinese remainder theorem][
  For ideals $I,K$ with $1=a+b$, $a in I$, $b in K$, the reduction map to $R\/I times R\/K$ is onto. Indeed $s b+t a$ maps to the classes of $s,t$. Its kernel is $I∩K=I K$ since for $h in I∩K$ we have $h=h a+h b in I K$.

  For a pairwise comaximal list, the product of the first ideals is comaximal with the last. Multiply identities $1=a_i+b_i$, one for each pair with the last, where every $b_i$ belongs to the last ideal. Only the term containing all the $a_i$ needs to go into the product. Applying the two-ideal result inductively gives the theorem for any finite list.
]

In particular the intersection of the $m_i^N$ equals their product, which is $(sqrt(J))^N$.

#pagebreak(weak: true)
== Identify the factors

Apply the Chinese remainder theorem to the ideals $K_i=J+m_i^N$. They are pairwise comaximal. Their product lies in $J$, because every expanded term either uses a factor $J$ or lies in the product of all $m_i^N$. Conversely $J$ is contained in their intersection. Since product and intersection coincide,
$ R\/J ≅ product_(i=1)^r R\/K_i. $
Each factor is finite-dimensional. In coordinates translated to $p_i$ all monomials of total degree at least $N$ vanish there. Only finitely many smaller monomials remain.

Fix one factor, say the one for $p=p_i$. In $R\/K_i$ every polynomial nonzero at $p$ becomes a unit. Indeed write it as $c+h$ where $c≠0$ and $h in m_i$. Since $h^N=0$ in this quotient, the inverse of $c+h$ is the finite geometric sum
$ (c+h)^(-1)=c^(-1) sum_(j=0)^(N-1) (-h/c)^j. $
Thus the natural reduction extends to a map $R_(m_i)\/J R_(m_i)→R\/K_i$ by sending fractions to products with these inverses.

In the other direction each $m_j$ for $j≠i$ contains an element nonzero at $p_i$. It becomes a unit after localization there. As the product of all powers lies in $J$, it follows that $m_i^N$ vanishes modulo the localized $J$. Hence the map from $R$ to that local quotient factors through $R\/K_i$. The two induced maps undo one another on polynomial classes and on inverses.

#idea[Add the local dimensions][
  For $J=(f,g)$ we have proved
  $ dim_(CC) R\/J = sum_(p in V(J)) i_p (f,g). $
  If $f=y-h(x)$ and $p=(a,h(a))$, substitution preserves every denominator nonzero at $p$. It reduces the quotient to one variable at $a$. Write $g(x,h(x))=(x-a)^k u(x)$ with $u(a)≠0$. The factor $u$ is a unit there. Modulo $(x-a)^k$ all allowed denominators already have inverses by the geometric sum above. The basis $1,x-a,…,(x-a)^(k-1)$ gives $i_p=k$.
]

#pagebreak(weak: true)
== Move into a projective chart

For homogeneous equations $F=G=0$ in $Proj^2$ with finitely many intersections, pick a chart containing $p$. Dehomogenize there and use the affine definition of $i_p$. On overlapping charts substitution gives inverse isomorphisms of local rings. A form of degree $d$ changes by the $d$th power of the rescaling factor, a unit on that overlap. Consequently the two ideals correspond and their quotient dimensions agree. The number is independent of the chart.

#worked[Two curves with a shared tangent][
  The conic $X^2=Y Z$ and the line $Y=0$ meet at $[0:0:1]$. In $Z=1$, killing $y$ leaves $x^2=0$. The local ring quotient has basis $1,x$. Replacing the line by the double line $Y^2=0$ instead makes $x^4=0$ after substituting $y=x^2$. The basis becomes $1,x,x^2,x^3$ and the count doubles.
]

#practice[
+ For $y=x^2$ and $y=x^3$, find the affine intersections and compute each local dimension.
+ Find a basis of the local algebra at the origin for $x^2=0$ and $y^3=0$. What happens to the answer if both defining ideals are replaced by their radicals?
+ At the origin compare the multiplicity of the cusp $y^2=x^3$ against $x=0$ and against $y=0$.
+ Exhibit an element of $CC[x]\/(x^3(x-1))$ that is $1$ modulo $x^3$ and $0$ modulo $x-1$. Verify that it is idempotent, meaning its square equals itself.
+ Compute all projective meetings of $X^2=Y Z$ and $X Z=0$, with their local dimensions. Explain why counting just the distinct points misses part of the intersection.
][
+ Eliminate $y$ to get $x^2(1-x)=0$. At $(0,0)$ the last factor is a unit, leaving basis $1,x$. At $(1,1)$ the square is a unit, leaving just the constant basis vector. The counts are two and one.
+ The surviving monomials are $1,x,y,x y,y^2,x y^2$. A combination cannot lie in $(x^2,y^3)$ unless every coefficient vanishes, and every other monomial is in the ideal. The dimension is six. The radicals $(x)$ and $(y)$ leave only the constants, giving one.
+ Setting $x=0$ gives $y^2=0$ of dimension two. Setting $y=0$ gives $x^3=0$ of dimension three. The latter is the tangent direction of the cusp.
+ Let $e=1-x^3$. The two reductions are as claimed. Since $e^2-e=x^3(x^3-1)=x^3(x-1)(x^2+x+1)$, the class is idempotent.
+ If $Z≠0$ set $Z=1$. Then $x=0,y=x^2$ gives $[0:0:1]$ with dimension one. On $Z=0$ only $[0:1:0]$ is possible. Use $Y=1$ to get $v=u^2$ and $u v=0$, hence $u^3=0$. The second point contributes three, for a total of four at two distinct points.
]

= Bézout’s theorem in the plane

Let $F,G$ be nonzero forms in $S=CC[X,Y,Z]$ of positive degrees $d,e$, with no common nonconstant factor. We will prove that their projective intersection is finite and that
$ sum_(p in V(F,G)) i_p (F,G)=d e. $
No smoothness is required. The assumption rules out a shared curve, which would already supply infinitely many points.

The proof makes three moves. Count independent forms of a fixed high degree after imposing the equations. Use that count to bound the number of points. Then choose a chart containing them all and identify the count with the dimension from Lesson 14.

== Count a triangular array

Let $S_n$ be the vector space of degree-$n$ forms, including zero. Set $S_n=0$ when $n<0$. A monomial is $X^a Y^b Z^c$ with $a+b+c=n$. For fixed $c=0,…,n$ we have $n-c+1$ choices for $a,b$. Thus for $n≥0$,
$ h(n)=dim S_n=frac((n+1)(n+2),2). $

#plate[
 #image("../art/algebraic-geometry-monomials.svg",width:90%,alt:"Fifteen degree-four monomials lie in five rows of sizes one to five. Each row shares one power of Z.")
][For $n=4$ each row fixes the exponent of $Z$. The last row is the part that remains after setting $Z=0$.]

For each $n$ consider $H_n=S_n\/(F S_(n-d)+G S_(n-e))$. Its dimension is the Hilbert function of the quotient ring $S\/(F,G)$ in degree $n$.

#pagebreak(weak: true)
== Remove the overlap exactly once

There are two facts about degrees behind this count. First, the degree-$n$ part of any expression $A F+B G$ uses only the degree-$(n-d)$ part of $A$ and the degree-$(n-e)$ part of $B$. Thus taking homogeneous coefficients loses no degree-$n$ relation.

Second, every factor of a nonzero homogeneous polynomial is homogeneous. In a product, the least degrees add because the product of the lowest parts is nonzero. The highest degrees add too. If these two sums agree, each factor must have equal least and highest degree.

Consider the linear map
$ S_(n-d) ⊕ S_(n-e) → S_n, quad (A,B)↦ A F+B G. $
Its image is precisely the space we quotient by. If $A F=-B G$, coprimality and unique factorization force $G$ to divide $A$. Write $A=C G$. Cancellation then gives $B=-C F$. The pair is uniquely determined by $C in S_(n-d-e)$. Conversely every such $C$ supplies a kernel element. Thus rank and nullity give
$ dim H_n=h(n)-h(n-d)-h(n-e)+h(n-d-e), $
with $h(k)=0$ in negative degrees.

For $n≥d+e$ all four terms use the quadratic formula for $h$. The difference $h(n)-h(n-d)$ equals $d n+(3d-d^2)/2$. Subtracting this same expression at $n-e$ leaves exactly $d e$.

#worked[Two conics][
  Put $d=e=2$. The dimensions in increasing degree are
  #table(columns: 7,
    [$n$],[$0$],[$1$],[$2$],[$3$],[$4$],[$5$],
    [$h(n)$],[$1$],[$3$],[$6$],[$10$],[$15$],[$21$],
    [$2h(n-2)$],[$0$],[$0$],[$2$],[$6$],[$12$],[$20$],
    [$h(n-4)$],[$0$],[$0$],[$0$],[$0$],[$1$],[$3$],
    [$dim H_n$],[$1$],[$3$],[$4$],[$4$],[$4$],[$4$])
  At degree four the overlap comes from the pair $(G,-F)$, so subtracting only the dimensions of the two families of multiples would have undercounted by one.
]

#pagebreak(weak: true)
== First bound the number of distinct points

Suppose we have $r$ distinct points in the intersection. Choose a nonzero vector representing each point. Evaluation at these representatives gives a linear map from $H_n$ to $CC^r$ since multiples of either equation vanish at each point. The representatives affect the values, but the rank will be all that matters.

For a chosen $p_i$ and each $p_j$ with $j≠i$, pick a linear form vanishing at $p_j$ and nonzero at $p_i$. This is possible because their representing vectors are independent. The product of these $r-1$ forms vanishes at all chosen points except $p_i$. Multiply by powers of a linear form nonzero at $p_i$ to obtain any degree $n≥r-1$. Rescale to take value one there.

These products map to the coordinate basis. Taking $n≥max(r-1,d+e)$ now gives $r≤dim H_n=d e$. An infinite intersection would let us choose $d e+1$ distinct points. Thus the intersection is finite.

== Choose a favorable line at infinity

There is a line avoiding all the intersection points. Indeed, a line with coefficient vector $(a,b,c)$ avoids a point $p$ if $a X_p+b Y_p+c Z_p≠0$. The product of the finitely many corresponding linear forms in $a,b,c$ is a nonzero polynomial. The identity test yields a vector on which the product is nonzero. If there are no points, take any nonzero coefficient vector.

Complete the chosen linear form to a basis of forms, so the chosen line is now $Z=0$. The invertible linear substitution preserves degrees, coprimality, and all the dimensions computed above. Local counts are unchanged because the projective change of coordinates and its inverse identify the local rings and the two equation ideals.

#pagebreak(weak: true)
== Why division by Z is safe

Our next goal is to pass from homogeneous classes to the chart $Z=1$ without losing any class in a high degree. The possible obstruction is that a nonzero class could vanish after multiplication by some power of $Z$. We exclude that possibility.

Write $F_0=F(X,Y,0)$ and $G_0=G(X,Y,0)$. These are nonzero coprime binary forms. If one vanished identically, the other, of positive degree or identically zero, would have a projective zero on that line. Likewise a common factor would supply a common point because binary forms split into linear factors. Both contradict our choice of line.

#worked[Cancel a factor of Z inside the ideal][
  Suppose a degree-$n$ form $P$ satisfies $Z P=A F+B G$, taking homogeneous coefficients of the appropriate degrees. Set $Z=0$ to get
  $ 0=A_0 F_0+B_0 G_0. $
  The earlier kernel argument in two variables gives $A_0=C G_0$ and $B_0=-C F_0$ for a binary form $C$, possibly zero. Regard $C$ as a form in three variables independent of $Z$.

  Replace $A,B$ by $A-C G,B+C F$. This leaves $A F+B G$ unchanged, and both new coefficients vanish on setting $Z=0$. Hence both are divisible by $Z$. Write them as $Z A',Z B'$. We now have
  $ Z P=Z(A' F+B' G). $
  Cancelling in the polynomial ring shows $P in (F,G)$.
]

This proves multiplication by $Z$ is injective from $H_n$ to $H_(n+1)$. For $n≥d+e$ both spaces have the same finite dimension $d e$. Hence the map in those degrees is an isomorphism.

#pagebreak(weak: true)
== Pass to the affine quotient

Set $f=F(x,y,1)$, $g=G(x,y,1)$ and $B=CC[x,y]\/(f,g)$. For every $n$ dehomogenization gives a linear map
$ ρ_n:H_n→B, quad [P]↦[P(x,y,1)]. $
Since $Z$ becomes $1$, multiplying by $Z$ before dehomogenizing gives the same result.

*Injectivity.* Suppose $P(x,y,1)=a f+b g$. Choose $m≥n$ so large that $a,b$ can be homogenized to degrees $m-d,m-e$ by inserting powers of $Z$. Call the resulting forms $A,B'$ and use zero if a coefficient is zero. Homogenizing the identity to degree $m$ yields
$ Z^(m-n) P=A F+B' G. $
Indeed a homogeneous form of a given degree is determined by its dehomogenization, since each monomial in $x,y$ has just one lift to that degree. Repeated cancellation of $Z$ proves $[P]=0$ in $H_n$.

*Surjectivity in high degree.* Fix $n≥d+e$ and take any polynomial representative of a class in $B$. Homogenize it to some degree $m≥n$ at least as large as its own degree. Its class in $H_m$ comes from one in $H_n$ by the successive isomorphisms given by $Z$. The original class is therefore in the image of $ρ_n$.

#idea[Finish the proof][
  All intersections lie in the chosen chart. The local dimension formula of Lesson 14 and the isomorphism just proved give
  $ sum_p i_p (F,G)=dim_(CC) B=dim H_n=d e. $
  The proof shows where all counts come from, including those at singular points and those outside the original affine chart.
]

#pagebreak(weak: true)
== Where did the circles meet?

The real circles $x^2+y^2=1$ and $x^2+y^2=4$ are disjoint. Even allowing affine complex coordinates gives no solution. After homogenization their difference is a nonzero multiple of $Z^2$. The common points must be $[1:i:0]$ and $[1:-i:0]$.

At $[1:i:0]$ take coordinates $y=Y/X,z=Z/X$. The two equations generate $(z^2,1+y^2)$. Since $y+i$ is nonzero there, it is a unit in the local ring. This leaves $z^2=0$ and $y-i=0$, with basis $1,z$. At the other point $y-i$ is a unit instead. The dimensions add to $2+2=4$, as required.

#practice[
+ For degrees two and three compute $dim H_n$ for $n=0$ through $5$ from the four-term formula.
+ Which step in the proof breaks for $F=X Y$, $G=X Z$? Find a kernel relation of smaller degree than the one from $(G,-F)$.
+ Find the projective intersections of $Y Z=X^2$ with $Y Z=2X^2$, including the local dimensions. Work in a different chart at each point.
+ Prove any two projective plane curves of positive degree over $CC$ meet. Use the theorem in the coprime case and give a separate argument for a shared factor.
+ Five distinct points lie on an irreducible conic. Prove any nonzero quadratic form vanishing at the same five points is proportional to its defining equation.
][
+ Use $h(n)-h(n-2)-h(n-3)+h(n-5)$. This gives $1,3,5,6,6,6$. For instance at degree five we have $21-10-6+1=6$. The stable value here starts at three.
+ The common factor $X$ defeats the inference that $G$ divides $A$ in a relation. We have $Z F-Y G=0$ with linear coefficients, whereas $(G,-F)$ has quadratic entries. Every point of $X=0$ is common.
+ Subtract to get $X^2=0$ and then $Y Z=0$. At $[0:0:1]$ in the $Z$ chart the ideal is $(x^2,y)$, giving dimension two. At $[0:1:0]$ in the $Y$ chart the ideal is $(u^2,v)$, again of dimension two. The total is four.
+ For coprime forms the sum of multiplicities is positive, so at least one point occurs. Otherwise take a nonconstant common homogeneous factor. Restrict it to a projective line. If the restriction vanishes identically the entire line works. Otherwise the restricted binary form has a root by Lesson 11.
+ Without a shared factor the two conics could have at most four distinct common points, since each contributes at least one. Thus there is a common factor. The original quadratic is irreducible, so it divides the second quadratic. Their degrees agree, leaving a nonzero scalar multiple.
]

= Keep the ring on the space

The ideals $(x)$ and $(x^2)$ in $CC[x]$ have the same zeros. If we record functions only by their numerical values at points, the class of $x$ in the second quotient disappears. To see this class locally we must carry rings along with open sets. This is the step from algebraic sets to schemes.

== A point for each prime

Let $A$ be a commutative ring with identity. Its *spectrum* $Spec A$ is the set of prime ideals $p$ of $A$. Give it closed subsets
$ V(J)={p in Spec A mid(|) J subset.eq p}. $
As before $V(J+K)=V(J)∩V(K)$, and primality gives $V(J K)=V(J)∪V(K)$. Arbitrary intersections use the sum of all the ideals involved. The complement of $V((f))$ is written $D(f)$. These opens form a basis, with $D(f)∩D(g)=D(f g)$.

The closure of the single point $p$ is $V(p)$ since this is the smallest closed set containing it. A point is closed precisely when the corresponding prime ideal is maximal. Indeed, any larger proper ideal is contained in a maximal ideal, which is prime. We recall the maximal ideal theorem below.

#worked[One new point on the line][
  The primes of $CC[t]$ are the ideals $(t-c)$ for $c in CC$ and the zero ideal. Indeed a nonzero prime in this principal ideal domain is generated by an irreducible polynomial, which must be linear.

  The maximal ideals give the familiar closed points. A *generic point* of a closed subset is a point whose closure is that subset. Here $(0)$ is generic for the entire spectrum, so it belongs to every nonempty open. Any proper closed set misses it and consists of at most finitely many closed points.
]

The generic point records the behavior of the line as a whole. We will see that its local ring is $CC(t)$, so its functions really are the rational functions.

#pagebreak(weak: true)
== Rings on open sets

To invert a multiplicatively closed subset $S$ containing $1$ form the localization $S^(-1) A$. Its fractions have the form $a/s$ with $s in S$. Use ordinary fraction arithmetic, but define equality by
$ a/s=b/t quad ⇔ quad u(t a-s b)=0 " for some " u in S. $
The extra $u$ allows an element annihilated by a future unit to become zero, which matters in rings with zero divisors. For instance, after inverting $x$ in $CC[x,y]\/(x y)$, $y/1=0/1$ because $x$ kills $y$.

For transitivity suppose $a/s=b/t$ and $b/t=c/r$ with witnesses $u,v in S$. Then $u v$ kills $r(t a-s b)+s(r b-t c)=t(r a-s c)$. Thus $u v t$ witnesses $a/s=c/r$. For a ring map sending elements of $S$ to units, the only possible extension sends $a/s$ to the image of $a$ times the inverse of the image of $s$. This is well-defined by the equality test.

For $S={1,f,f^2,…}$ write $A_f$. Associate to $D(f)$ this ring $A_f$. For a prime $p$ take $S=A∖p$ and write $A_p$. A numerator outside $p$ gives a unit by flipping the fraction. Numerators inside $p$ give a proper ideal since reduction to the fraction field of $A\/p$ sends precisely these fractions to zero. This is the unique maximal ideal of $A_p$.

#plate[
 #image("../art/algebraic-geometry-specialization.svg",width:95%,alt:"The generic points labeled by the ideals generated by y and by x have their own closed points on the two axes. Arrows from both lead to the origin.")
][In $Spec(CC[x,y]\/(x y))$ arrows lead from a prime to sample closed points of its closure. The origin lies on both axes.]

On $D(x)$ of this example, $x$ becomes invertible. Since $x y=0$ we get $y=0$, leaving $CC[x,1/x]$. On $D(y)$ we get $CC[y,1/y]$. These two opens have empty intersection because $D(x y)=D(0)$ is empty. The associated ring inverts zero and is therefore the zero ring.

#pagebreak(weak: true)
== How a ring restricts to a smaller open

The points of $D(f)$ correspond to primes of $A_f$. A prime avoiding $f$ gives the ideal of fractions with numerator in that prime. Conversely contraction of a prime along $A→A_f$ gives a prime avoiding $f$. These operations are inverse since powers of $f$ are units after localization. For $D(f)∩D(g)$ the corresponding open is given by the image of $g$ in $A_f$, so the correspondence identifies the topologies as well.

If $D(g) subset.eq D(f)$, the image of $f$ in $A_g$ lies in no prime and so is a unit. A nonunit would generate a proper ideal contained in a maximal ideal. To see this, order the proper ideals containing the given one by inclusion. A nonempty chain has its union as an upper bound, still proper since it omits $1$. Zorn’s lemma says that a nonempty partially ordered set in which each chain has an upper bound has a maximal element. This gives the maximal ideal theorem. Every maximal ideal is prime by the field quotient test.

Thus there is a unique restriction $A_f→A_g$ extending $A→A_g$. Restricting in two steps agrees with direct restriction by uniqueness.

#idea[The gluing requirement][
  A *sheaf of rings* assigns rings to opens, with compatible restrictions, such that agreeing sections on an open cover come from a unique section on the union. To get a sheaf from our basis we must show functions on principal opens glue and that the glued function is unique. Then sections on an arbitrary open can be defined by compatible families on all principal opens inside it.
]

It suffices to check the claim on a cover of $Spec A$ by opens $D(f_i)$, since we can always start with the localized ring of a principal open. A cover means no prime contains all $f_i$, so together they generate the unit ideal. An expression for $1$ uses only finitely many of them, giving a finite subcover. Any positive powers of these finitely many elements still give a cover and hence still generate the unit ideal.

#pagebreak(weak: true)
== Glue on a finite cover

For the zero ring there is just one section on the empty spectrum, so even the empty cover gives unique gluing. Otherwise let $D(f_1),…,D(f_r)$ cover the spectrum, with $r≥1$. If $h in A$ vanishes in every $A_(f_i)$, then some power of each $f_i$ kills $h$ by the fraction equality test. These powers generate the unit ideal. Multiplying their expression for $1$ by $h$ shows $h=0$. This proves uniqueness of gluing by taking differences.

For existence, choose sections $s_i=a_i\/f_i^n$ on these opens, increasing $n$ to use the same positive exponent for all. Assume the sections agree on overlaps. Thus for each pair we have
$ (f_i f_j)^k (f_j^n a_i-f_i^n a_j)=0 $
for some $k≥0$. Take the maximum of these finitely many exponents. Put $b_i=f_i^k a_i$ and $N=n+k$. Then $s_i=b_i\/f_i^N$ and in the original ring we have exact identities
$ f_j^N b_i=f_i^N b_j. $

#worked[Build the common section][
  Choose $c_i$ with $sum_i c_i f_i^N=1$. Set $h=sum_i c_i b_i$. For each $j$,
  $ f_j^N h=sum_i c_i f_j^N b_i=sum_i c_i f_i^N b_j=b_j. $
  Thus $h$ has image $s_j$ after inverting $f_j$, as desired. Any extra opens of the original cover also receive the prescribed sections by uniqueness on their intersections with this finite subcover.
]

This proves the sheaf property on the basis. On arbitrary opens, compatible families give the same gluing rule by first restricting to each principal open and using uniqueness on smaller ones. The resulting sheaf is called the *structure sheaf*, denoted $regular$. In particular its sections on the whole spectrum give back $A$, including every nilpotent.

#pagebreak(weak: true)
== Affine schemes and stalks

The spectrum together with this sheaf is an *affine scheme*. A scheme is a space with a sheaf of rings that locally looks like affine schemes, with identifications respecting the rings of sections and their restrictions. For example, gluing the schemes $Spec CC[t]$ and $Spec CC[s]$ along $D(t)$ and $D(s)$ by $s=1/t$ gives the projective line as a scheme.

The *stalk* at $p$ is the ring of germs of sections, where sections defined near $p$ represent the same germ when they agree on a smaller neighborhood. Here it is $A_p$. Every fraction with denominator $s$ outside $p$ is defined on $D(s)$. If two fractions agree in $A_p$, some $u$ outside $p$ kills their cross difference. They agree on the principal open inverting $u$ and both denominators. This proves the identification. For $A=CC[t]$ the stalk at $(0)$ inverts every nonzero polynomial, giving $CC(t)$ as promised.

For the general construction see #read-more("https://stacks.math.columbia.edu/tag/01HR",[The Stacks Project on affine schemes]).

#practice[
+ List all points of $Spec(CC[ε]\/(ε^2))$. Give its global ring and its stalk at its closed point.
+ In $A=CC[x,y]\/(x^2,x y)$ show the nonzero class of $x$ vanishes in the stalk at every point except the origin. Show it survives there.
+ Verify $D(t)$ and $D(1-t)$ cover $Spec CC[t]$. Glue $t^2\/t$ on the first open and $(t-t^2)\/(1-t)$ on the second.
+ Show $D(f)$ is empty exactly when $f$ is nilpotent. Use the ring $A_f$ and the maximal ideal theorem.
+ Prove that the closure of a point $p$ is irreducible. Deduce why the plane axes in the picture have distinct generic points.
][
+ Every prime contains $ε$ since its square is zero. The quotient by $(ε)$ is a field, so the only point is $(ε)$. The global ring is $CC[ε]\/(ε^2)$ itself. Every element outside $(ε)$ is already invertible, so the stalk is the same ring.
+ The class of $x$ is nonzero by Lesson 5. All primes contain $x$ since $x^2=0$. Only $(x,y)$ contains both coordinates. Elsewhere $y$ becomes invertible and $x y=0$ forces $x=0$. At the origin, any annihilator $b$ of $x$ satisfies $b x in (x^2,x y)$ in the polynomial ring, so $b in (x,y)$ by cancellation there. No allowed denominator kills $x$.
+ The two generators add to one, so no prime contains both. On the indicated opens each fraction simplifies to $t$. The polynomial $t$ is the unique common section by gluing.
+ A nonzero ring has a maximal ideal, so the spectrum of $A_f$ is empty exactly if $1=0$ in $A_f$. By the fraction equality rule this means $f^k (1-0)=0$ in $A$ for some $k$, equivalent to nilpotence.
+ If two closed sets cover the closure, one contains $p$ and therefore its whole closure. This proves irreducibility. The primes $(y)$ and $(x)$ in the axes ring have closures the horizontal and vertical axes respectively. A single point cannot have both as its closure.
]

= A family of moving roots

Return to the family $x^2=t$. This time keep $t$ as a coordinate. The total space has ring $A=CC[t,x]\/(x^2-t)$ and the base line has ring $B=CC[t]$. Projection to $t$ corresponds to the inclusion $B→A$. We want the fiber over zero to retain both units of the count.

== A map of affine schemes

A ring homomorphism $φ:B→A$ preserving $1$ gives a map
$ Spec A→Spec B, quad p↦φ^(-1)(p). $
The inverse image ideal is prime since a product maps to a product and $φ(1)=1$. The inverse image of $D(b)$ is $D(φ(b))$. The map is continuous, and the pullback on rings of sections is
$ B_b→A_(φ(b)), quad a\/b^n ↦ φ(a)\/φ(b)^n. $
These compatible maps also induce local homomorphisms on the stalks. Here local means that the preimage of the target maximal ideal is the source maximal ideal. One checks this directly on numerators.

A *morphism of schemes* is a continuous map with ring homomorphisms pulling sections on each open back to its preimage. They must respect restrictions and induce local homomorphisms on stalks. Above, the maps on principal opens give all the pullbacks by gluing.

Conversely, a morphism $Spec A→Spec B$ induces $φ:B→A$ on global sections. If $p$ maps to $q$, locality gives $b in q$ exactly when $φ(b) in p$. Thus $q=φ^(-1)(p)$. The pullbacks on principal opens are forced by localization, and on all opens by gluing.

#worked[A geometric point and a tangent vector][
  A morphism over $CC$ from $Spec CC$ to $Spec A$ corresponds to a $CC$-algebra map $A→CC$. Such a map can only send nilpotents to zero. But a map from $Spec D$, where $D=CC[ε]\/(ε^2)$, can record their first-order values. For example sending $x↦ε$ respects $x^2=0$ and differs from sending $x↦0$. Both reduce to the same ordinary point modulo $ε$.
]

#pagebreak(weak: true)
== Set the parameter to a value

Let $B→A$ describe a family, and let a point on the base correspond to evaluation $B→CC$ with kernel $m$. All rings and maps here are over $CC$. For any test algebra $T$, a map $A→T$ lies above that fixed point when it sends each element of $B$ to the prescribed complex scalar. Equivalently the map kills $m A$, so it factors uniquely through $A\/m A$. This is the ring of the *scheme-theoretic fiber* at that point.

For $x^2=t$ and $m=(t-c)$ the answer is
$ A\/(t-c)A≅CC[x]\/(x^2-c). $
When $c≠0$ choose $r$ with $r^2=c$. The two ideals $(x-r)$ and $(x+r)$ are comaximal since $2r≠0$. The Chinese remainder theorem splits the quotient into two copies of $CC$. When $c=0$ we get the dual numbers instead.

#plate[
 #table(columns:3,
 [Test],[Over $t=1$],[Over $t=0$],
 [Ring],[$CC times CC$],[$CC[ε]\/(ε^2)$],
 [Closed points],[Two],[One],
 [Vector dimension],[Two],[Two],
 [Nonzero nilpotents],[None],[$b ε$ for $b≠0$])
][As vector spaces the two fibers are isomorphic. Multiplication records the difference.]

Over the entire base, monic division gives $A=B⊕B x$ as a free module with basis $1,x$. After any substitution $t=c$ the same two elements remain a basis. More generally, if a family has a free coordinate module of rank $r$ over the base, then reducing its coefficient tuples modulo any such $m$ gives a fiber ring of vector dimension $r$.

#pagebreak(weak: true)
== Change the base ring

Besides setting $t$ to a scalar we might set $t=s^2$ with a new variable $s$. More generally, given $B→A$ and $B→C$, the *base change* has ring $A ⊗_B C$. We can describe it by the universal property. It receives homomorphisms from $A$ and $C$ agreeing on $B$. Any pair of such homomorphisms to a ring $T$ factors through a unique homomorphism $A ⊗_B C→T$.

For $A=B[x_1,…,x_n]\/J$, this ring can be constructed as $C[x_1,…,x_n]\/J_C$, where $J_C$ is generated by the equations of $J$ after applying $B→C$ to the coefficients. Indeed, compatible maps to $T$ specify images of the variables satisfying just those equations. That gives existence of the factorization, and uniqueness follows because the coefficients and variables generate the new ring. Taking $C=B\/m$ recovers the fiber formula.

#worked[After the substitution $t=s^2$][
  The new space has ring
  $ CC[s,x]\/((x-s)(x+s)). $
  There are two components, $x=s$ and $x=-s$. Away from $s=0$ the factors are comaximal since their difference is $2s$ up to sign and becomes invertible. There the algebra splits as a product.

  At $s=0$ both branches reach the same point. The total ring is reduced since the polynomial has distinct prime factors. Yet the fiber at zero has ring $CC[x]\/(x^2)$, which is nonreduced.
]

Geometrically a map from $Spec T$ to the changed space is a pair of maps to the original space and to the new base with agreeing maps to the old base. For arbitrary source schemes the same conclusion follows by gluing on affine opens. This is a *fiber product*. The tensor product on rings expresses the reversed direction of arrows.

#pagebreak(weak: true)
== A family whose size jumps

Consider instead $E=CC[t,x]\/(x^2,t x)$ over $B=CC[t]$. Every class has the form $a(t)+b x$ with $b in CC$ because $t x=0$ removes every positive power of $t$ in a coefficient of $x$. The expression is unique. Setting $x=0$ determines $a$, then setting $t=0$ and keeping $x^2=0$ determines $b$.

When $t=c≠0$, the fiber relation $c x=0$ kills $x$ and the dimension is one. When $t=0$, the dimension jumps to two. The module has a nonzero element killed by $t$. This is called *torsion* over the domain $B$. No free $B$-module has such an element since multiplication by $t$ is injective on every coordinate.

#idea[Return to the original question][
  In $x^2=t$ two ordinary points can merge while the dimension of the fiber algebra stays fixed. In $E$ each fiber has just one ordinary point while the dimension changes. By specifying the family of equations we distinguish two behaviors that a drawing of points alone can miss.
]

#practice[
+ Find the fiber rings of $x^3=t$ over zero and one. Give the number of closed points and the vector dimension of each.
+ List all $CC$-algebra maps $CC[x]\/(x^2)→D$ where $D=CC[ε]\/(ε^2)$.
+ Repeat the preceding problem with source $CC[x]\/(x^3)$. What extra test algebra detects the difference?
+ Change the base of $x^2=t$ by $t=s^2+1$. Does the new total equation factor over $CC[s]$? Over which values of $s$ is a fiber nonreduced?
+ For $CC[t,x]\/(x^3,t x^2)$ find a module decomposition over $CC[t]$ and all fiber dimensions. Explain the jump.
][
+ At zero the ring is $CC[x]\/(x^3)$, with one closed point. At one, $x^3-1$ has three distinct complex roots, so the quotient is a product of three copies of $CC$ with three closed points. Both rings have basis $1,x,x^2$ over $CC$.
+ Choose the image $a+b ε$ of $x$. Its square has constant term $a^2$, forcing $a=0$. Every $b ε$ works since $ε^2=0$. These choices give exactly all maps.
+ Vanishing of the cube also forces the constant term to vanish, giving the same possibilities. Now test with $CC[z]\/(z^3)$. Sending $x$ to the class of $z$ works for the cubic relation and fails for the quadratic since $z^2≠0$.
+ The equation is $x^2-(s^2+1)=0$. The right side $s^2+1$ of $x^2=s^2+1$ has simple roots $±i$, so is not a polynomial square. The monic quadratic is irreducible. At exactly $s=±i$ the two roots in $x$ merge, giving the nonreduced dual-number ring.
+ The module is $B⊕B x⊕(B\/(t))x^2$ by removing monomials divisible by $x^3$ or $t x^2$. The remaining monomials are independent since those in the ideal are all divisible by one of the two generators. For $c≠0$ we have $x^2=0$, giving dimension two. At zero the torsion term survives and the dimension is three.
]

= Replace a point by directions

The rational map $(x,y)↦[x:y]$ on the plane has no value at the origin. Each line through the origin wants its own answer. We can modify the plane so that every direction has a place to go.

== The blowup of the origin

In $Aff^2 times Proj^1$ take the closed set
$ W={((x,y),[U:V]) mid(|) x V=y U}. $
Let $π:W→Aff^2$ forget the projective coordinate. Away from the origin the equation forces $[U:V]=[x:y]$, so there $π$ has a regular inverse. Above the origin the equation becomes $0=0$ and the whole projective line is available. This fiber $E$ is called the *exceptional divisor*.

The second projection $W→Proj^1$ now records the direction everywhere, including at points of $E$. This construction is the *blowup* of the plane at the origin. We can calculate on it with two ordinary affine planes.

#plate[
 #table(columns:3,
 [Chart],[$U≠0$],[$V≠0$],
 [New ratio],[$t=V/U$],[$s=U/V$],
 [Equation],[$y=x t$],[$x=y s$],
 [Free coordinates],[$(x,t)$],[$(s,y)$],
 [Exceptional line],[$x=0$],[$y=0$])
][On the overlap $s=1/t$ and $y=x t$. The two exceptional lines glue by the reciprocal rule of the projective line.]

These charts show that $W$ itself is smooth. In either chart points above the punctured plane form a dense open by irreducibility of the affine plane. Thus $W$ is the closure of the graph of the original direction map.

For the projective map in Lesson 12, impose $X V=Y U$ in $Proj^2 times Proj^1$. On $Z=1$ this is exactly $W$. Away from $[0:0:1]$ the equation forces $[U:V]=[X:Y]$. Thus the second projection gives a regular direction map on the whole modified projective plane.

#pagebreak(weak: true)
== Follow only the original curve

The *total transform* of an equation $f=0$ is obtained by substitution. If the curve passed through the origin, every point of $E$ satisfies this substituted equation. To track the directions actually used by the curve, take the closure of the inverse image of its points away from the origin. This is the *strict transform*.

Suppose the lowest nonzero homogeneous part of $f$ has degree $m$. In the first chart
$ f(x,x t)=x^m (f_m (1,t)+x f_(m+1) (1,t)+…). $
The polynomial in parentheses is not divisible by $x$, since $f_m (1,t)$ is not identically zero. Its zero set is the strict transform here. Indeed, none of its irreducible components is the line $x=0$ or is contained in it, so each has a dense open where $x≠0$. This justifies removing the entire factor $x^m$. In the other chart remove $y^m$ in the same way.

#plate[
 #image("../art/algebraic-geometry-blowup.svg",width:97%,alt:"In the first blowup chart the strict transform of the cusp touches the vertical exceptional line at t zero. That of the node cuts the line at minus one and one.")
][The coordinate $t$ measures the original slope $y/x$ away from the exceptional line. The dashed line is $E$ in this chart.]

The intersection of the strict transform with $E$ is determined by $f_m (1,t)=0$ in this chart, or by $f_m (s,1)=0$ in the other. This recovers the projective directions of the tangent cone from Lesson 10. If we want their multiplicities for the reduced curve, we start with an equation without repeated factors.

#pagebreak(weak: true)
== Two different resolutions

For the cusp $y^2=x^3$ we have $x^2(t^2-x)=0$. The strict transform $x=t^2$ is a smooth graph. It meets $E$ at the one point $t=0$, with local multiplicity two since adding $x=0$ leaves $t^2=0$. Its tangent at that point is the exceptional line.

For the nodal curve $y^2=x^2(x+1)$ we obtain $x^2(t^2-x-1)=0$. The strict transform is $x=t^2-1$. It meets $E$ at two distinct points $t=±1$, simply since each root of $t^2-1$ is simple. Both transformed curves are smooth. Neither has a missing vertical direction, since at $[U:V]=[0:1]$ the initial forms $V^2$ and $V^2-U^2$ are nonzero.

#worked[Match the parameter line][
  On the transformed cusp the blowup map gives $(x,y)=(t^2,t^3)$. On the transformed nodal curve it gives $(x,y)=(t^2-1,t(t^2-1))$. These are the two normalization maps from Lesson 10.

  In these examples the first chart contains each entire strict transform. Every original point outside the origin has $x≠0$, and all exceptional directions were accounted for above. The free parameter $t$ identifies each strict transform with the affine line.
]

The smoothness of a strict transform and the way it meets $E$ are separate questions. For the cusp one blowup has given a smooth curve but its contact with the exceptional line is still double. Also one blowup need not even make the curve smooth. For $y^2=x^5$ the first chart gives $t^2=x^3$, another cusp. A second blowup at its tip gives the preceding smooth example.

#pagebreak(weak: true)
== Check the other chart

Consider the sideways cusp $x^2=y^3$. Using $y=x t$ gives $x^2(1-x t^3)=0$. The strict transform misses $x=0$ in this chart. Have we lost the point? In the second chart $x=y s$ produces $y^2(s^2-y)=0$. The strict transform $y=s^2$ does meet $E$ at $s=0$. This is exactly the vertical direction $[0:1]$.

#idea[Check the chart before counting][
  A finite list of roots of $f_m (1,t)$ misses the vertical direction when this polynomial has degree below $m$. The deficit is its root multiplicity at infinity in the binary form $f_m (U,V)$. The other chart records it at $s=0$.
]

The general construction can replace the plane and the origin by other spaces and closed subschemes. See #read-more("https://stacks.math.columbia.edu/tag/01OF",[The Stacks Project on blowing up]).

#practice[
+ Compute the strict transform of $y=m x$ and locate its intersection with $E$. Do the same for $x=0$.
+ Find the exceptional directions of $x y=0$ using both charts. Are the two transformed branches disjoint?
+ For $y=x^2$ and $y=-x^2$, compute the intersection multiplicity at the origin before blowing up. Find the new meeting of their strict transforms and its multiplicity.
+ Resolve $y^2=x^7$ by successively blowing up each singular point of the strict transform. Give the equations in the charts containing the singular points and check for missing directions.
+ For $f=y^3-x^2 y+x^4$, determine all directions over the origin. Show each is a smooth point of the strict transform and find the multiplicities against $E$.
][
+ Removing $x$ from $x(t-m)=0$ leaves $t=m$, meeting $E$ at $[1:m]$. The vertical line in the second chart gives $y s=0$, leaving $s=0$ and hence $[0:1]$.
+ In the first chart $x^2 t=0$ leaves $t=0$, giving $[1:0]$. In the second $y^2 s=0$ leaves $s=0$, giving $[0:1]$. The lines were disjoint off the origin and now have different points over it, so their strict transforms are disjoint.
+ The original ideal is $(y-x^2,2x^2)$, giving dimension two. In the first chart the strict equations are $t=x$ and $t=-x$. They meet at $(0,0)$ with ideal $(x,t)$. Its quotient is $CC$, so the new multiplicity is one. Both have horizontal direction, so no other exceptional meeting occurs.
+ Put $y=x t$, then $t=x u$, then $u=x v$, each time taking the strict transform. We obtain $t^2=x^5$, $u^2=x^3$ and finally $v^2=x$, smooth since the partial derivative with respect to $x$ of $v^2-x$ is $-1$. At each singular stage the lowest term is the square of the second coordinate and only the horizontal direction occurs. The original curve was smooth off the origin, and the modifications there are isomorphisms.
+ Divide $f(x,x t)$ by $x^3$ to get $t^3-t+x=0$. At $x=0$ the values $t=0,1,-1$ exhaust the three roots. The partial derivative in $x$ is one. Restricting to $E$ gives three simple zeros because $3t^2-1$ is nonzero there, so each contributes one.
]

= Budget the poles of a function

How many linearly independent rational functions on $Proj^1$ can have a pole of order at most two at zero, at most a simple pole at $1$ and no other poles? The constant function qualifies. So do $1/t$, $1\/t^2$ and $1\/(t-1)$. We will prove these four form a basis and derive the genus-zero Riemann–Roch formula.

== Orders on the projective line

Use the affine coordinate $t=V/U$ and let $∞=[0:1]$. For a nonzero rational function $h=p/q$, its *order* at a finite point $a$ is the exponent of $t-a$ in $p$ minus its exponent in $q$. At infinity use $s=1/t$ and take the order at $s=0$. Factoring powers of $s$ gives
$ "ord"_∞ (h)=deg q-deg p. $
A positive order counts a zero, a negative order records a pole and order zero means a regular nonzero value. The orders add under multiplication, so cancellation of common factors leaves them unchanged.

#worked[Account for infinity][
  For $h=(t-2)^3\/(t^2(t+1)^2)$ the orders are
  #table(columns: 5,
    [Point],[$0$],[$-1$],[$2$],[$∞$],
    [Order],[$-2$],[$-2$],[$3$],[$1$])
  In the second chart $h(1/s)=s(1-2s)^3\/(1+s)^2$, confirming a simple zero at infinity. The four orders sum to zero.
]

This balance holds for every nonzero $h$. The sum of all finite orders is $deg p-deg q$ by factorization over $CC$. The order at infinity contributes its negative.

#pagebreak(weak: true)
== Divisors

A *divisor* on $Proj^1$ is a finite formal sum $D=sum_p n_p [p]$ with integer coefficients, where unlisted points have coefficient zero. Define $deg D=sum_p n_p$. The divisor is *effective* if every coefficient is nonnegative. For a nonzero function $h$ its *principal divisor* is
$ "div"(h)=sum_p "ord"_p (h)[p]. $
We just proved every principal divisor has degree zero.

Conversely, for any $D$ form the nonzero rational function
$ g(t)=product_(a≠∞) (t-a)^(n_a), $
omitting the factors with zero exponents. This has all the specified finite orders. Its order at infinity is minus their sum, so
$ D="div"(g)+(deg D)[∞]. $
In particular every degree-zero divisor on $Proj^1$ is principal. Two divisors differing by a principal divisor are called *linearly equivalent*. On the projective line we have shown this is exactly equality of degree.

== Translate a bound into a vector space

Let $L(D)$ consist of zero and all nonzero rational functions $h$ such that $"div"(h)+D$ is effective. Thus a positive $n_p$ permits a pole of order at most $n_p$, and a negative coefficient requires a zero of order at least $-n_p$.

#worked[A positive and a negative coefficient][
  For $D=3[∞]-2[1]$, no finite poles are allowed, so a function in $L(D)$ is a polynomial. Its degree is at most three and it must have a double zero or higher at one. Thus
  $ L(D)={ (t-1)^2(a+b t) mid(|) a,b in CC }. $
  Its dimension is two, which is one more than the degree of this divisor.
]

#pagebreak(weak: true)
== Count the independent functions

Write $D="div"(g)+d[∞]$ as above. The condition on $h$ is exactly that $h g$ have no finite poles and have order at least $-d$ at infinity. A rational function with no finite poles is a polynomial, since a nonconstant denominator in a reduced expression would have a complex root. For $d≥0$ we therefore have
$ L(D)={p(t)\/g(t) mid(|) p in CC[t], deg p≤d} $
with the zero polynomial included. If $d<0$ a nonzero polynomial cannot have a zero at infinity, and the space consists of zero alone. Multiplication by $g$ makes the correspondence linear, so $L(D)$ is a vector space with
$ ℓ(D):=dim_(CC) L(D)=max(d+1,0). $

#worked[Finish the opening problem][
  For $D=2[0]+[1]$ the degree is three, giving dimension four. The four functions proposed at the start all meet the pole bounds. In a linear relation the double-pole term at zero must vanish first. Multiply by $t^2$ and evaluate at zero to see this. Then the simple-pole terms vanish separately by multiplying by the corresponding linear factor and evaluating there. Finally the constant vanishes. The four functions are independent, so they form a basis.
]

== Why a second divisor appears

On the projective line a *rational differential* is an expression $h(t) dif t$ with $h in CC(t)$. Under a change $t=r(s)$ we write it as $h(r(s)) r'(s) dif s$, using formal differentiation. For instance, differentiating $s dot s^(-1)=1$ gives $(s^(-1))'=-s^(-2)$.

For $h≠0$ the order at a point is the order of the coefficient in a local coordinate there. This is consistent on the overlap of our two charts. At any finite $t≠0$, the factor $-s^(-2)$ is a unit and $t-a=1/s-a$ has a simple zero at $s=1/a$ for $a≠0$.

The differential $dif t$ has order zero at every finite point because $dif t=dif (t-a)$. At infinity,
$ dif t=dif (s^(-1))=-s^(-2) dif s. $
Thus $dif t$ has divisor $K=-2[∞]$. It is called a *canonical divisor*. Any other nonzero rational differential $h(t) dif t$ has divisor $K+"div"(h)$, so the same degree and linear equivalence class. A differential is regular everywhere when its local coefficients have no poles. For $h(t) dif t$ this is exactly the condition $h in L(K)$.

#pagebreak(weak: true)
== Riemann–Roch on the projective line

Let $d=deg D$. Then $deg(K-D)=-2-d$. Applying our dimension formula twice,
$ ℓ(D)-ℓ(K-D)=max(d+1,0)-max(-1-d,0) $
$ =d+1. $
The second equality is the identity $max(a,0)-max(-a,0)=a$. This proves Riemann–Roch for $Proj^1$, including negative degrees.

For a smooth connected projective curve over $CC$ the genus $g$ can be defined as the dimension of its space of everywhere regular differentials. On $Proj^1$ this is $ℓ(K)=0$. The general theorem replaces $d+1$ by $d+1-g$. Our argument used the special fact that all degree-zero divisors on the projective line are principal. For a route to the general case, see #read-more("https://stacks.math.columbia.edu/tag/0B5B",[The Stacks Project on Riemann–Roch]).

#practice[
+ Find the divisor of $(t^2-1)\/(t-1)^3$, including infinity.
+ Give a basis for $L(2[0]+2[∞]-[1])$.
+ Find a nonzero rational function with divisor $[2]+[3]-2[∞]$. Describe all such functions.
+ Take $D=-4[∞]$. Compute $ℓ(D)$ and $ℓ(K-D)$ directly. Check the Riemann–Roch equality.
+ Let $a_1,…,a_r$ be distinct complex numbers. Prove that evaluation of polynomials of degree at most $d≥0$ at these points has rank $min(d+1,r)$. Interpret the kernel as a space $L(D)$.
][
+ Cancel one factor at $1$ to obtain $(t+1)\/(t-1)^2$. The finite orders are one at $-1$ and negative two at $1$. The degree difference gives one at infinity, so the divisor is $[-1]-2[1]+[∞]$.
+ Here $g=t^2\/(t-1)$ and $d=3$. Multiply the monomials $1,t,t^2,t^3$ by $(t-1)\/t^2$ to get a basis. The four functions have the required zero and pole bounds and are independent by cancellation of their common factor.
+ The polynomial $(t-2)(t-3)$ has both required simple roots and a double pole at infinity. Dividing any other solution by this one gives a function with no poles anywhere, hence a nonzero constant by Lesson 12.
+ A function with no finite poles and a zero of order at least four at infinity must vanish, so $ℓ(D)=0$. Since $K-D=2[∞]$, polynomials of degree at most two give $ℓ(K-D)=3$. Their difference $-3$ equals $-4+1$.
+ The kernel consists of polynomials vanishing at every $a_i$ with pole order at infinity bounded by $d$. It equals $L(d[∞]-sum_i [a_i])$, of dimension $max(d-r+1,0)$. Subtracting from $d+1$ gives $min(d+1,r)$.
]

= Four meetings, one moving family

Take the conic $Q$ defined by $X^2=Y Z$. Intersect it with the family of conics
$ C_([a:b]): quad a Y^2-b X Z=0, quad [a:b] in Proj^1. $
Such a projective one-parameter linear family of equations is called a *pencil*. Our task is to account for every meeting as the parameter changes, including the exceptional members where roots collide or pass through infinity.

#plate[
 #image("../art/algebraic-geometry-pencil-end.svg",width:100%,alt:"In three complex parameter planes the three green cube roots contract toward the fixed orange root zero. At the last stage all four coincide.")
][The plots use the complex parameter $t$ of the fixed conic. Horizontal and vertical positions give real and imaginary parts. The ratio $b/a$ decreases through positive real values to zero.]

== Predict the total

The form $X^2-Y Z$ is irreducible. For example, regard it as a linear polynomial in $Y$ over $CC[X,Z]$. Any nontrivial factorization would require a nonconstant common factor of $Z$ and $X^2$. Since the second quadratic is never a scalar multiple of this form, the two have no common factor. Bézout gives a total intersection count of four for every member.

Before reading further, try $[a:b]=[1:1]$, $[1:0]$ and $[0:1]$ in the affine chart $Z=1$. Record all roots in that chart with multiplicities. In which case is the count too small?

#pagebreak(weak: true)
== Restrict the family to the conic

Use the isomorphism of Lesson 12,
$ [U:V]↦[U V:V^2:U^2]. $
The second equation becomes
$ a V^4-b U^3 V=V(a V^3-b U^3)=0. $
These factors describe *all* the meetings. In $U=1$, the parameter $t=V/U$ gives $x=t,y=t^2$ and the quotient by the two equations reduces to the one-variable quotient by $a t^4-b t$. In $V=1$, set $s=U/V$. Then the chart $Y=1$ gives $X/Y=s,Z/Y=s^2$, and the equation reduces to $a-b s^3$. So the multiplicity at each point is exactly the order in the appropriate parameter.

#worked[The ordinary members][
  If $a b≠0$, the point $t=0$ is a simple root because the factor $a t^3-b$ is nonzero there. The other three roots obey $t^3=b/a$. They are distinct since the derivative $3a t^2$ of the cubic does not vanish at any of them. At infinity $s=0$ gives $a≠0$. We have four simple meetings.

  For $[1:1]$ the roots are $0,1,ω,ω^2$, where $ω=(-1+i sqrt(3))/2$. The corresponding affine points are $(0,0),(1,1),(ω,ω^2),(ω^2,ω)$. Only two lie in the real plane.
]

The complex plot on the preceding page is drawn in the $t$ plane. For a positive real value of $b/a$ the nonzero roots lie on a circle of radius $(b/a)^(1/3)$, separated by angles of $frac(2π,3)$. Their distance to the fixed root tends to zero as $b/a$ tends to zero.

#pagebreak(weak: true)
== Two special members

At $[1:0]$ the second equation is $Y^2=0$. Its restriction to the parameter line is $V^4=0$. The only intersection is $[0:0:1]$ and its local algebra is $CC[t]\/(t^4)$. This is the double tangent line of Lesson 14. The element $t^3$ still survives, although evaluation at the ordinary point would give zero.

At $[0:1]$ the equation is $X Z=0$. The restriction is $U^3 V=0$ up to sign. The origin $[0:0:1]$ remains simple, but $[0:1:0]$ now counts three times. In the second chart the local equation is $s^3=0$. The line $Z=0$ is tangent there and the line $X=0$ contributes one additional meeting.

#plate[
 #table(columns: 4,
  [Parameter],[At the origin],[At infinity],[Other points],
  [$a b≠0$],[$1$],[$0$],[Three simple],
  [$[1:0]$],[$4$],[$0$],[None],
  [$[0:1]$],[$1$],[$3$],[None])
][Every row sums to four. The locations and the multiplication in the local rings change with the parameter.]

== Why the moving part has degree three

The point $V=0$ is common to every member after restriction to $Q$. As a divisor we can subtract this fixed point once, leaving the cubic $a V^3-b U^3$. This step keeps the fixed contribution in our record. At $[1:0]$ the residual cubic still vanishes at the fixed point to order three, so the full multiplicity there is $1+3$.

For each input $[U:V]$ the residual equation now selects exactly one member,
$ [a:b]=[U^3:V^3]. $
The two cubes never vanish simultaneously. This is a regular map of the parameter line to the line indexing the pencil.

#pagebreak(weak: true)
== Read the moving family as a map

Over $a≠0$ let $c=b/a$. The map is $c=t^3$. Its algebra over $CC[c]$ is $CC[c,t]\/(t^3-c)$, free on $1,t,t^2$ by monic division. Hence the residual fiber algebra always has dimension three here. At $c=0$ it is $CC[t]\/(t^3)$. On the second chart the same argument with $a/b=s^3$ handles infinity.

The derivative of $c=t^3$ is $3t^2$, zero at the origin. In local coordinates at infinity the derivative of $s^3$ also vanishes there. These two points are *ramification points*. The *ramification index* is the order of the pullback of a local parameter at the image. At both points this pullback is the cube of a source parameter, so the index is three. At a finite input $t_0≠0$,
$ t^3-t_0^3=(t-t_0)(t^2+t t_0+t_0^2), $
and the second factor has value $3t_0^2≠0$. At those points the index is one.

#idea[Where the count lives][
  The parameter line lets us see intersections as roots. The chart at infinity makes the count complete. The local quotient records what remains at a collision. The family of rings explains why the count can stay fixed even when the drawing changes.
]

== A final investigation

Replace the moving conic by $a X Y-b Z^2=0$ and keep the fixed curve $Q$. Work through the five tasks on the next page in sequence. Treat the first four as a written proof. For the last one, draw the paths followed by the moving roots on a circle in the complex plane before trying to express them by a formula.

#pagebreak(weak: true)
== A new fixed point

Throughout this investigation use the pair of equations
$ X^2=Y Z, quad a X Y=b Z^2. $
Use $[a:b]=[1:c]$ when $a≠0$. Continue to write $ω=(-1+i sqrt(3))/2$. The circle below gives the three nonzero starting roots at $c=1$ for tracing the motion in the final question.

#plate[
 #image("../art/algebraic-geometry-turn.svg",width:94%,alt:"On the unit circle in the complex plane, the starting points one, omega and omega squared are spaced one third of a turn apart.")
][Make a copy of the circle and use a different pencil color for each starting value.]

#practice[
+ Show that every member has total intersection multiplicity four against $Q$. Find the restricted binary quartic and identify the fixed point.
+ For $a b≠0$ list all the intersections. Verify that each local algebra has dimension one.
+ At $[1:0]$ and $[0:1]$ find all points and their local rings modulo the two equations. Give a vector space basis at each point.
+ Remove the fixed contribution as a divisor. Find the resulting map to the parameter line, identify its ramification points, and explain why a triple residual fiber can accompany a fourth-order intersection.
+ Let $c$ travel anticlockwise once around the unit circle, starting from $1$. Follow the three moving roots continuously. Where does each finish? How many circuits of $c$ bring every labeled root back to its starting point? Explain why the unordered set returns sooner.
][
+ The new form is a nonzero quadratic not proportional to the irreducible $X^2-Y Z$. Bézout gives four. Substitution gives $a U V^3-b U^4=U(a V^3-b U^3)$. The fixed factor $U$ gives $[U:V]=[0:1]$, mapping to $[0:1:0]$. No other input is fixed since the two cubes cannot vanish together.
+ In the first chart solve $t^3=b/a$. Choose one root $r$ and take $t=r,ω r,ω^2 r$. The points $[t:t^2:1]$ have simple local factors because $3a t^2≠0$. At $[0:1:0]$ use $s=U/V$. The equation is $s(a-b s^3)=0$ and the second factor is a unit. Each quotient is therefore $CC$.
+ For $[1:0]$ the quartic $U V^3$ gives $[0:0:1]$ with ring $CC[t]\/(t^3)$ and basis $1,t,t^2$, plus $[0:1:0]$ with ring $CC$ and basis $1$. For $[0:1]$ the quartic is $-U^4$. The sole point $[0:1:0]$ has ring $CC[s]\/(s^4)$ with basis $1,s,s^2,s^3$.
+ The moving part is $a V^3=b U^3$, so the map is $[U^3:V^3]$. At zero and infinity the respective local maps are $t↦t^3$ and $s↦s^3$. Each has ramification index three, while its derivative vanishes to order two. Elsewhere the derivative is nonzero. At infinity over $[0:1]$ the three moving contributions coincide with the fixed point. Adding its contribution produces order four.
+ Write $c=e^(i θ)$ for $0≤θ≤2π$. The roots are $ω^k e^(i θ\/3)$ for $k=0,1,2$. Each travels one third of a turn, sending $1→ω→ω^2→1$. The three-cycle has order three. After a single circuit the same three positions are already occupied, but by different labeled roots.
]
