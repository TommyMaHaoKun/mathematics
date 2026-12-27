#import "../press.typ": *
#show: course.with("rings", 17, 22, [When can you cancel a factor, divide with remainder, or invent a new number with a prescribed square?])
#start[You can factor simple polynomials, use integer remainders, work with sets and functions, and read proofs by induction or contradiction. For Lessons 19–23, familiarity with vectors and matrices helps.][You will analyze arithmetic through ideals and quotients, prove factorization theorems, study modules, and solve a circular puzzle over several number systems.]
#let Ann = math.op("Ann")
#let charac = math.op("char")
#let lcm = math.op("lcm")

= Arithmetic on a dial

A dial has positions zero through five. A movement of six steps leaves it unchanged. If you double a movement, which final displacements are possible? Is there a way to reverse the doubling operation from the recorded displacement alone?

#plate[
  #image("../art/rings-double.svg", width: 88%, alt: "Doubling modulo six sends 0 and 3 to 0, 1 and 4 to 2, and 2 and 5 to 4. No arrow ends at an odd residue.")
][The top row lists starting displacements. Each arrow sends a displacement to twice its value modulo six. Two different inputs arrive at each even output.]

Doubling one and doubling four both give two on the dial. Their difference is three, and doubling three gives zero. The familiar implication $2x=2y => x=y$ fails here. Yet addition, multiplication and expansion of brackets all make sense. A ring is a structure that keeps track of the rules shared by these different arithmetics.

== Make the dial precise

Fix an integer $n>=2$. Say $a equiv b$ modulo $n$ if $n$ divides $a-b$, written $n ∣ (a-b)$. The *residue class* $[a]$ consists of all integers congruent to $a$. This relation is reflexive, symmetric and transitive because multiples of $n$ contain zero and are closed under negation and addition. Each class has exactly one representative among $0,1,dots,n-1$ by integer division.

On the set $ZZ\/n ZZ$ of these classes define
$ [a]+[b]=[a+b], quad [a][b]=[a b]. $
#block(breakable: false)[
The answer must be independent of the chosen representatives. If $a'=a+k n$ and $b'=b+l n$, then
$ a'+b'-(a+b)=n(k+l), \
 a'b'-a b=n(k b+l a+k l n). $
Both differences are multiples of $n$. Thus the operations are *well defined*. When the modulus is understood we often omit the brackets.
]

#idea[Ring axioms and conventions][
  A *ring* $R$ has addition and multiplication, both binary operations on $R$. Addition is associative and commutative, has an identity $0$ and gives every $a$ an additive inverse $-a$. These properties say that addition is an abelian group.

  Multiplication is associative and has an identity $1$, so $a dot 1=1 dot a=a$. The distributive laws are
  $ a(b+c)=a b+a c, quad (b+c)a=b a+c a. $
  The ring is *commutative* if $a b=b a$ for all $a,b$. We work with rings having a multiplicative identity. Unless indicated otherwise our rings will be commutative.
]

The integers, rationals and reals with their ordinary operations are examples. The identities in the residue ring are $[0],[1]$, and the additive inverse of $[a]$ is $[-a]$. The laws follow from the corresponding integer laws because we can compute on representatives before taking classes. Polynomials with integer coefficients form the ring $ZZ[x]$ under ordinary sum and product. A polynomial is a finite expression $a_0+a_1 x+dots+a_d x^d$ with equality determined coefficient by coefficient.

== Which rules follow automatically?

For any $a$ the equation $a dot 0=a(0+0)=a dot 0+a dot 0$ gives $a dot 0=0$ after adding the additive inverse of $a dot 0$. The other distributive law gives $0 dot a=0$. Since $a(-b)+a b=a((-b)+b)=0$, uniqueness of additive inverses gives $a(-b)=-(a b)$. Similarly $(-a)b=-(a b)$, and applying the two laws together yields $(-a)(-b)=a b$.

These arguments work without commuting factors. They also show that a ring with $1=0$ contains only one element, since then $a=a dot 1=a dot 0=0$. We allow this *zero ring*. It will occur as a quotient. When a definition requires $1!=0$, we will say so.

#block(breakable: false)[
#worked[An example where multiplication order matters][
  A real two-by-two matrix is a square array. Add entries in matching positions and multiply by rows against columns,
  $ mat(a,b;c,d)mat(e,f;g,h)
    =mat(a e+b g,a f+b h;c e+d g,c f+d h). $
  This is the composition rule for the linear maps sending $(x,y)$ to $(a x+b y,c x+d y)$ and similarly for the second matrix, with the right factor applied first. Composition is associative. Distributivity follows from the formula and the identity matrix has diagonal ones and off-diagonal zeros.

  For $P=mat(1,0;0,0)$ and $T=mat(0,1;0,0)$ we get $P T=T$ but $T P=0$. In a noncommutative ring the expansion of $(a+b)^2$ must keep the terms $a b$ and $b a$ separate until their equality is known.
]
]

#practice[
+ In $ZZ\/6 ZZ$ solve $2x=4$ and $2x=3$. Explain each answer using the opening picture.
+ Compute $[17][-4]+[9]$ in $ZZ\/7 ZZ$ in two ways, reducing before and after the ordinary arithmetic.
+ Prove $a(b-c)=a b-a c$ from the axioms. Which additive rule permits cancellation?
+ Among the positive integers, the even integers, and the integer polynomials with constant term zero, which form rings under the inherited operations and our identity convention?
+ For the matrices in the example compute $(P+T)^2$ by expansion and by direct multiplication. Does the commutative binomial formula work?
+ Let $X$ be a nonempty set and use pointwise addition and multiplication on all real-valued functions on $X$. Show that these functions form a ring and identify both identities. If $X$ has two points, give two nonzero functions whose product is zero.
][
+ The arrows from two and five land at four, so $x=[2],[5]$ work. All doubled residues are even, so no solution lands at three.
+ Direct evaluation gives $17(-4)+9=-59$, congruent to four since $-59+63=4$. Reducing first gives $3 dot 3+2=11$, again congruent to four.
+ Write $b-c=b+(-c)$ and distribute to get $a b+a(-c)=a b-a c$. Addition permits cancellation because adding the inverse of a common summand to both sides removes it by associativity and the identity law.
+ None do. Positive integers omit additive zero. An even multiplicative identity $e$ would need $2e=2$, forcing $e=1$. The polynomial subset is closed under addition and multiplication but an identity $f$ would require $x f=x$, forcing $f=1$ by comparing coefficients. Both required multiplicative identities are missing.
+ The products are $P^2=P$, $P T=T$, $T P=0$, $T^2=0$, giving $P+T$. Squaring $mat(1,1;0,0)$ directly gives the same matrix. Replacing the middle terms by $2P T$ would give $P+2T$, a different answer.
+ Every law can be checked at each $x in X$ using real arithmetic. The identities are the constant functions zero and one, and negation is pointwise. On two points take values $(1,0)$ and $(0,1)$ respectively. At each point one factor vanishes, so the product is identically zero.
]

= Units and zero divisors

Consider one equation $a x=b$ in a commutative ring. Choosing $b=1$ asks whether we can divide by $a$. Choosing $b=0$ asks whether multiplying by $a$ can erase a nonzero input. These questions describe different properties.

== Which multiplications can be undone?

A *unit* is an element $u$ having a multiplicative inverse, an element $v$ with $u v=v u=1$. It is unique since if $w$ also inverts $u$, then $v=v(u w)=(v u)w=w$. Write $u^(-1)$ for the inverse. Units form a group under multiplication, denoted $R^times$, since the identity is a unit and $(u v)^(-1)=v^(-1)u^(-1)$ for any two units. For a unit $u$ the equation $u x=b$ has exactly one solution $x=u^(-1)b$ for every $b$.

In a commutative ring a *zero divisor* is a nonzero element $a$ such that $a c=0$ for some nonzero $c$. A unit cannot be a zero divisor, since multiplying by its inverse recovers $c$. The condition for cancellation by a nonzero $a$ is exactly that $a$ is not a zero divisor. Indeed
$ a x=a y quad <=> quad a(x-y)=0. $
If $a$ is a zero divisor, some $c!=0$ and zero have equal products with $a$. Otherwise the equality forces $x-y=0$.

#worked[The middle possibility][
  In $ZZ$, the number two permits cancellation because $2c=0$ forces $c=0$. Yet $2x=1$ has no integer solution. Thus a nonzero element may be neither a unit nor a zero divisor. In a finite commutative ring with $1!=0$ this middle possibility disappears. If $x mapsto a x$ is injective, it is also onto because its domain and target have the same finite size. In particular it hits one.
]

== Detect units by a greatest common divisor

For integers $a,n$ with $n>0$, consider all integer combinations $a u+n v$. Choose the least positive one $d$, which exists since $n$ is among them. Divide $a$ by $d$. The remainder is still a combination and is smaller than $d$, so it must be zero. The same reasoning shows $d ∣ n$. Every common divisor divides $d$ because $d$ is a combination. Thus
$ d=gcd(a,n)=a u+n v $
for suitable integers $u,v$. This is Bézout's identity.


#block(breakable: false)[
It follows that $[a]$ is a unit of $ZZ\/n ZZ$ exactly when $gcd(a,n)=1$. For sufficiency, reduce $a u+n v=1$ to get $[a][u]=[1]$. For necessity, any inverse $[u]$ gives $a u-1$ divisible by $n$, so one is an integer combination and no larger common divisor is possible. If $[a]!=[0]$ and $d=gcd(a,n)>1$, then $[n/d]$ is nonzero but $[a][n/d]=[0]$. This gives an explicit witness to failed cancellation.
]

#plate[
  #image("../art/rings-units.svg", width: 82%, alt: "Residues arranged on a twelve-place dial. The four units are 1, 5, 7, 11. The seven nonzero zero divisors are 2, 3, 4, 6, 8, 9, 10.")
][Modulo twelve the four units are one, five, seven and eleven. Each of these happens to be its own inverse.]

#worked[Find an inverse by repeated division][
  To invert $[17]$ modulo 43, divide $43=2 dot 17+9$, $17=9+8$ and $9=8+1$. Work backward,
  $ 1=9-8=2 dot 9-17=2 dot 43-5 dot 17. $
  The inverse is $[-5]=[38]$. Thus $17x=4$ modulo 43 gives $x=[-20]=[23]$. The check $17 dot 23=391=9 dot 43+4$ confirms the answer.
]

== When the whole ring supports cancellation

An *integral domain* is a commutative ring with $1!=0$ and no zero divisors. A *field* is a commutative ring with $1!=0$ in which every nonzero element is a unit. A field is a domain. Every finite domain is a field by the injectivity argument above. Among residue rings with $n>=2$, these properties hold precisely when $n$ is prime. For prime $n$ every nonzero class has gcd one with $n$. A composite $n=a b$ with $1<a,b<n$ gives two nonzero classes whose product is zero.

The integers are an infinite domain without being a field, while the rationals form a field. The distinction will determine which steps of the familiar polynomial division algorithm remain available.

#block(breakable: false)[
#worked[Count solutions of a linear congruence][
  Put $d=gcd(a,n)$ and consider $a x equiv b$ modulo $n$. Necessarily $d ∣ b$, since $a x-b$ is a multiple of $n$. If $d ∣ b$, divide the integer relation by $d$ to get
  $ (a/d)x equiv b/d quad ("mod " n/d). $
  For $d<n$, the new coefficient is a unit modulo $n/d$. We obtain one residue class there, represented by $x_0$. Lifting back gives the $d$ distinct residues $x_0+j(n/d)$ modulo $n$ for $0<=j<d$. For $d=n$, both $a$ and $b$ are zero modulo $n$ and every class works, again $d$ choices.
]
]

#practice[
+ Classify the nonzero elements of $ZZ\/15 ZZ$ as units or zero divisors. Give a zero product witnessing each of the latter cases.
+ Use repeated division to find the inverse of $[11]$ modulo 37. Solve $11x=8$ in this ring.
+ Solve $8x=4$ and $8x=6$ in $ZZ\/12 ZZ$. Explain the number of solutions through the kernel of multiplication by eight, meaning the set mapped to zero.
+ An element is *nilpotent* if some positive power is zero. Show that a nonzero nilpotent in a commutative ring is a zero divisor. Give an example modulo 12.
+ Prove that $a$ is a unit if and only if $a^k$ is a unit for some positive integer $k$ in a commutative ring.
+ Let $R$ be a domain. Prove that a nonzero polynomial in $R[x]$ can be a unit only when it is a constant unit of $R$. Then check that $1+2x$ is a nonconstant unit in $(ZZ\/4 ZZ)[x]$.
][
+ The classes coprime to 15 are $1,2,4,7,8,11,13,14$, so they are units. Multiplying $3,6,9,12$ by five gives zero. Multiplying $5,10$ by three gives zero. All displayed factors are nonzero classes.
+ Use $37=3 dot 11+4$, $11=2 dot 4+3$, $4=3+1$. Hence $1=3 dot 4-11=3 dot 37-10 dot 11$. The inverse is $[-10]=[27]$. The solution is $[-80]=[31]$, and $11 dot 31=341=9 dot 37+8$.
+ The kernel consists of $0,3,6,9$, since $12 ∣ 8x$ exactly when $3 ∣ x$. A solution of $8x=4$ is two. All solutions differ from it by a kernel member, giving $2,5,8,11$. Every product $8x$ is a multiple of four modulo twelve, excluding six.
+ For $a!=0$ let $k$ be least positive with $a^k=0$. Then $k>=2$ and $a^(k-1)!=0$, providing a nonzero factor annihilated by $a$. The class of six has square $36$ congruent to zero modulo twelve.
+ A unit has powers inverted by the corresponding powers of its inverse. Conversely, if $a^k b=1$ then $a(a^(k-1)b)=1$, exhibiting an inverse by commutativity.
+ The leading coefficient of a product is the product of the two leading coefficients, nonzero in a domain, so degrees of nonzero products add. A product equal to one forces both degrees zero and the constants must invert each other. Modulo four, however, $(1+2x)^2=1+4x+4x^2=1$, giving a nonconstant unit.
]

= Subrings and arithmetic maps

Start with the integers and allow one extra real number, $sqrt(2)$. Repeatedly add, subtract and multiply anything you have already obtained. Can this process produce $1/2$? Can it produce $1/(1+sqrt(2))$?

== The smallest closed collection

A *subring* $S$ of $R$ contains $1_R$ and is closed under subtraction and multiplication. It then contains zero by subtraction, contains additive inverses by subtracting from zero, and is closed under addition. The ring laws are inherited. We use the convention that the subring has the same multiplicative identity as its containing ring.

In the opening problem consider
$ ZZ[sqrt(2)]=lr({a+b sqrt(2) ∣ a,b in ZZ}). $
Subtraction preserves this form and multiplication gives
$ (a+b sqrt(2))(c+d sqrt(2))
   =(a c+2b d)+(a d+b c)sqrt(2). $
Thus all results stay inside the displayed set. Conversely each element of the set can be built by the allowed operations, making it the smallest subring of $RR$ containing $sqrt(2)$.

The expression is unique. If two such expressions with different second coefficients agreed, rearranging would express $sqrt(2)$ as a rational number. To recall why this is impossible, suppose $sqrt(2)=u/v$ in lowest terms. Then $u^2=2v^2$ makes $u$ even, since odd squares are odd. Substituting $u=2w$ gives $v^2=2w^2$, so $v$ is also even, a contradiction.

It follows that $1/2$ cannot be of the required form. A nonzero coefficient of $sqrt(2)$ would again make it rational, and a zero coefficient gives only an integer. Yet $1/(1+sqrt(2))=sqrt(2)-1$ is available because the two factors multiply to $2-1=1$.

== Functions that respect both operations

A *ring homomorphism* $f:R -> S$ satisfies
$ f(a+b)=f(a)+f(b), quad f(a b)=f(a)f(b), quad
  f(1_R)=1_S. $
All our homomorphisms preserve one. Additive cancellation in $f(0)=f(0)+f(0)$ gives $f(0)=0$. Applying the sum law to $a+(-a)$ gives $f(-a)=-f(a)$. If $u$ is a unit then $f(u)$ is a unit since $f(u)f(u^(-1))=1$ and similarly in the opposite order.

The *image* $im f$ consists of the values attained and is a subring of $S$. A bijective homomorphism is an *isomorphism*, written $R ≅ S$ when one exists. Its inverse preserves both operations by taking preimages of the input elements and applying the original laws.

#plate[
  #image("../art/rings-evaluate.svg", width: 86%, alt: "Subtracting x² − 2 takes x² + x to x + 2. Both polynomials evaluate to 2 + √2 at √2.")
][Evaluation at $sqrt(2)$ takes different polynomials to the same result. Subtracting a multiple of $x^2-2$ has no effect after evaluation.]

Given any $u in S$ and homomorphism $f:R -> S$ of commutative rings, evaluating $sum a_i x^i$ as $sum f(a_i)u^i$ defines a homomorphism from $R[x]$ to $S$. Multiplication is preserved because each term $a_i b_j x^(i+j)$ of a product becomes $f(a_i)f(b_j)u^i u^j$. Every such map is forced by its values on coefficients and the chosen image of $x$. Evaluation at $sqrt(2)$ with integer coefficients has image exactly $ZZ[sqrt(2)]$.

== How many copies of one make zero?

There is a unique homomorphism from $ZZ$ into any ring $R$. It must send each integer $k$ to $k dot 1_R$, the sum of $k$ copies of one for positive $k$, with zero and negatives defined by addition. The distributive laws verify multiplication.

Define the *characteristic* $charac(R)$ as the least positive integer $m$ with $m dot 1_R=0$, or zero if there is none. In positive characteristic $m$ the integers mapping to zero are exactly the multiples of $m$, by division with remainder. In characteristic zero only zero maps to zero. The integers have characteristic zero and $ZZ\/n ZZ$ has characteristic $n$.

#worked[Positive characteristic in a domain is prime][
  A nonzero ring has characteristic different from one. Suppose a domain has composite characteristic $m=a b$ with $1<a,b<m$. Both $a dot 1_R$ and $b dot 1_R$ are nonzero by minimality, but their product is $m dot 1_R=0$. This contradicts the absence of zero divisors.
]

In a commutative ring of prime characteristic $p$, the map $x mapsto x^p$ is a homomorphism, called the *Frobenius map*. The product rule follows from commutativity. Every intermediate binomial coefficient $binom(p,k)$ with $0<k<p$ is divisible by $p$ since $k binom(p,k)=p binom(p-1,k-1)$ and $k$ is a unit modulo $p$. Its contribution vanishes, leaving $(x+y)^p=x^p+y^p$. Finally $1^p=1$.

#practice[
+ Show $ZZ[sqrt(3)]$ is a subring of the reals. Find an inverse there of $2+sqrt(3)$.
+ Prove the rule $a+b sqrt(2) mapsto a-b sqrt(2)$ is an automorphism, an isomorphism of $ZZ[sqrt(2)]$ to itself. Which elements does it fix?
+ A homomorphism $ZZ\/12 ZZ -> ZZ\/m ZZ$ must carry one to one. For which $m>=2$ does such a map exist? How many choices are there?
+ Find the characteristic of the ring of all polynomials over $ZZ\/5 ZZ$. Apply Frobenius to $1+x$ to compute $(1+x)^5$ there.
+ Show that evaluation at two and evaluation at three give different homomorphisms $ZZ[x] -> ZZ$ even though they agree on every constant.
+ Prove that a unital homomorphism from a field to a nonzero ring is injective. Use the image of a nonzero difference.
][
+ A difference stays in the set and a product has constant coefficient $a c+3b d$ and $sqrt(3)$ coefficient $a d+b c$. One belongs to the set. The element $2-sqrt(3)$ is an inverse since $4-3=1$.
+ Uniqueness of the representation makes the rule well defined. It preserves sums by addition of coefficients and products by the displayed multiplication formula. It fixes one and applying it twice restores every element. A fixed element must have $2b sqrt(2)=0$, hence $b=0$. The fixed elements are precisely the integers.
+ The map must send $[k]_12$ to $[k]_m$ by additivity and preservation of one. This is well defined exactly when $m ∣ 12$. Thus $m=2,3,4,6,12$ work. For each there is one map, and reduction preserves both operations.
+ The constant one has additive order five, giving characteristic five. Frobenius yields $(1+x)^5=1+x^5$ because all intermediate coefficients vanish modulo five.
+ Both evaluations leave constants unchanged and preserve sums and products. Applied to $x$ they give two and three respectively, proving they differ.
+ If $a!=b$ but $f(a)=f(b)$, then $f(a-b)=0$. In a field $a-b$ is a unit, so its image must be a unit. Zero has no inverse in a ring with $1!=0$, a contradiction. Thus distinct inputs have distinct images.
]

= Ideals and the arithmetic of multiples

An integer expression built from addition, subtraction and multiplication is known only up to multiples of seven. If one input is changed by a multiple of seven, the final result changes by a multiple of seven too. Which collections of errors have this stability inside a general ring?

== Closure under multiplication by outsiders

Let $R$ be a commutative ring. An *ideal* $I$ is a nonempty subset of $R$ satisfying two conditions,
$ a,b in I => a-b in I, quad
  r in R, a in I => r a in I. $
The difference condition makes $I$ an additive subgroup. Indeed it gives $0=a-a$, then $-b=0-b$ and finally $a+b=a-(-b)$. The second condition makes every multiple of an ideal member belong to the ideal, even when the multiplier is outside $I$.

The whole ring and $lr({0})$ are always ideals. An ideal is *proper* if $I!=R$. It is proper exactly when $1$ is outside it, since every $r$ is a multiple of one. An ideal containing any unit contains one by multiplication with the inverse. Thus a proper ideal cannot be a subring under our identity convention.

#worked[Kernels are ideals][
  For a ring homomorphism $f:R -> S$ define $ker f=lr({a in R ∣ f(a)=0})$. It contains zero. For $a,b$ in the kernel, $f(a-b)=f(a)-f(b)=0$. Also $f(r a)=f(r)f(a)=0$ for every $r$. Hence $ker f$ is an ideal. The kernel of evaluation at zero on $ZZ[x]$ consists of polynomials with zero constant term, exactly the multiples of $x$.
]

== Generate an ideal

The *principal ideal* generated by $a$ is $(a)=lr({r a ∣ r in R})$. More generally
$ (a_1,dots,a_k)=lr({r_1 a_1+dots+r_k a_k ∣ r_i in R}). $
The right side is closed under differences and arbitrary multiples. Any ideal containing the generators must contain all such combinations, so this is the smallest one. For infinitely many generators, take combinations involving finitely many of them at a time.

For principal ideals the direction of inclusion can be surprising,
$ (a) subset.eq (b) quad <=> quad b ∣ a. $
Indeed the inclusion forces $a$ itself to be a multiple of $b$. Conversely if $a=b c$, every multiple of $a$ is also a multiple of $b$. Thus $(12)$ lies inside $(3)$ in $ZZ$.

#worked[A nonprincipal ideal in a polynomial ring][
  In $ZZ[x]$ consider $I=(2,x)$. A polynomial belongs precisely when its constant term is even. Every expression $2f+x g$ satisfies that test, and any polynomial with even constant term splits into that constant and a multiple of $x$.

  If $I=(h)$, then $h$ divides the constant two. Degrees of nonzero products add in $ZZ[x]$, so $h$ is constant and equals $plus.minus 1$ or $plus.minus 2$. A unit would put one in $I$, while $plus.minus 2$ cannot divide $x$ because its leading coefficient is odd. Thus no single generator works.
]

== See an ideal in a grid of exponents

In the ring $QQ[x,y]$ a polynomial is a finite sum of terms $c x^i y^j$ with nonnegative integer exponents and rational coefficients. Multiplication by $x$ moves a term one column to the right. Multiplication by $y$ moves one row up.

#plate[
  #image("../art/rings-monomials.svg", width: 82%, alt: "In an exponent grid, membership starts at x² in the bottom row, at xy and xy² in the next two rows, and includes the full rows starting at y³.")
][The shaded green cells are the monomials of $(x^2,x y,y^3)$ in the displayed part of the grid. The four red cells are $1,x,y,y^2$.]

Every multiple of a generating monomial uses only terms at or above and to the right of its cell, allowing equality in either coordinate. Conversely each term there is such a multiple. A polynomial belongs to the ideal exactly when its collected coefficients on the four excluded monomials vanish. Cancellation may remove included terms, but cannot create an excluded one.

== Add, intersect and multiply ideals

The intersection $I inter J$ is an ideal since each condition holds in both sets. The sum $I+J=lr({a+b ∣ a in I,b in J})$ is the smallest ideal containing both. The product $I J$ consists of finite sums of terms $a b$ with $a in I,b in J$. Each such term belongs to both ideals by absorption, so $I J subset.eq I inter J$. Allowing sums ensures closure under addition. When both ideals have finite generating lists, the pairwise products of generators generate $I J$ by expansion.

In $ZZ$, the sum $(m)+(n)$ is $(gcd(m,n))$ by Bézout. For positive $m,n$ the intersection consists of common multiples and equals $(lcm(m,n))$. The product is $(m n)$. For example $(4)+(6)=(2)$, $(4) inter (6)=(12)$ and $(4)(6)=(24)$. The last inclusion in the intersection is strict.

#practice[
+ Decide which of the following are ideals in $ZZ[x]$, the constant polynomials, the polynomials vanishing at one, and the polynomials with even leading coefficient together with zero.
+ Show that a commutative ring with $1!=0$ is a field exactly when its only ideals are $(0)$ and $R$.
+ Describe $(6,15)$ in $ZZ$. Find a combination giving its least positive element. Find $(6) inter (15)$ and $(6)(15)$.
+ In $QQ[x,y]$ list all monomials outside $(x^3,x y,y^2)$. Determine whether $x^2+3x y-y^3$ belongs.
+ Prove that $(x,y)^2=(x^2,x y,y^2)$ in $QQ[x,y]$. Give an element of $(x,y)$ outside its square.
+ Let $I$ be any ideal and $a in R$. Prove that $lr({r in R ∣ r a in I})$ is an ideal. Compute it for $I=(12)$ and $a=8$ in $ZZ$.
][
+ Constants fail absorption since multiplying one by $x$ leaves the set. Polynomials vanishing at one give an evaluation kernel, hence an ideal. The last set fails subtraction since $(2x+1)-2x=1$ has odd leading coefficient.
+ In a field any nonzero member is a unit, so a nonzero ideal is the entire ring. Conversely for any nonzero $a$ the ideal $(a)$ must be the whole ring. Hence $1=r a$ for some $r$, giving an inverse for $a$.
+ The gcd is three and $15-2 dot 6=3$, so the generated ideal is $(3)$. Common multiples form $(30)$ since 30 is the least common multiple. The product is $(90)$.
+ A surviving term has $x$ exponent below three and $y$ exponent below two, with at least one exponent zero. Thus the list is $1,x,x^2,y$. The test polynomial has nonzero coefficient on $x^2$ and lies outside the ideal.
+ The pairwise products of $x,y$ give $x^2,x y,y x,y^2$ with the middle two equal. Expanding products shows every element of the square belongs to the displayed ideal. Each generator is itself a product, giving the reverse inclusion. The element $x$ is outside because all terms in the square have total degree at least two.
+ Zero qualifies. If $r a,s a in I$ then $(r-s)a=r a-s a in I$. For any $t in R$ we have $(t r)a=t(r a) in I$. This proves the two conditions. For the example $12 ∣ 8r$ exactly when $3 ∣ r$, so the ideal is $(3)$.
]

= Make a relation part of arithmetic

Suppose we want to multiply polynomials while keeping only their constant and linear terms. May we discard all higher terms before each multiplication, or must we wait until the very end? The answer depends on what happens to a discarded term when it is multiplied by something else.

#plate[
  #image("../art/rings-trim.svg", width: 88%, alt: "The terms 3 and −2x survive reduction modulo x². The terms 5x², 7x³ and −x⁴ each reduce to zero.")
][In $QQ[x]$ discard all multiples of $x^2$. Multiplication by a polynomial can never lower a discarded monomial's exponent.]

== Congruence modulo an ideal

Given an ideal $I$ of $R$, define $a equiv b$ modulo $I$ when $a-b in I$. The equivalence class of $a$ is the *coset*
$ a+I=lr({a+i ∣ i in I}). $
Indeed $b-a in I$ is the same condition because $I$ is closed under negation. These classes partition $R$ by the additive subgroup properties. Write $[a]$ for $a+I$ when the ideal is fixed.

Define $[a]+[b]=[a+b]$ and $[a][b]=[a b]$. If $a'=a+i$ and $b'=b+j$ with $i,j in I$, the sums differ by $i+j$, while
$ a'b'-a b=a j+b i+i j in I. $
The absorbing property of the ideal is precisely what makes the product independent of representatives. Conversely if a collection of differences forms an additive subgroup and this product rule works, then $[i]=[0]$ forces $[r i]=[r][0]=[0]$ for every $r$. Hence the subgroup must be an ideal.

The classes form the *quotient ring* $R\/I$. All arithmetic laws follow by using representatives. The identity is $[1]$, the zero element is $[0]=I$, and $[a]=[0]$ exactly when $a in I$. If $I=R$, there is just one class and $R\/I$ is the zero ring. The natural projection $pi:R -> R\/I$ with $a mapsto [a]$ is a surjective ring homomorphism with kernel $I$.

== Work with a new element of square zero

Return to $QQ[x]\/(x^2)$. Write $epsilon=[x]$. Every element is uniquely $a+b epsilon$ for rationals $a,b$. Higher powers vanish, and two such expressions agree only if their difference as a polynomial of degree at most one is a multiple of $x^2$, forcing both coefficients to agree.

#worked[Multiply and solve in the quotient][
  We have $epsilon^2=0$ and $epsilon!=0$. Thus
  $ (a+b epsilon)(c+d epsilon)=a c+(a d+b c)epsilon. $
  To find the inverse of $2+3epsilon$, require $2c=1$ and $2d+3c=0$. The solution is $c=1/2,d=-3/4$. A nonzero multiple of $epsilon$ alone has square zero, so it cannot be a unit.
]

The example answers the opening question. Projection preserves products, so discarding the higher terms at each stage is valid. Discarding only the coefficient of $x$ while keeping the coefficient of $x^2$ would fail, because a discarded $x$ could be multiplied by $x$ to produce a retained term.

== Explain a quotient by mapping elsewhere

For a homomorphism $f:R -> S$ put $K=ker f$. Then
$ f(a)=f(b) quad <=> quad f(a-b)=0 quad <=> quad a-b in K. $
Thus the cosets of $K$ are exactly the nonempty sets of inputs that share an output.

#idea[First isomorphism theorem for rings][
  The map $overline(f):R\/K -> im f$ sending $[a]$ to $f(a)$ is an isomorphism. The equivalence above proves it is well defined and injective. It hits every element of the image by definition. The formulas for quotient addition and multiplication show it preserves both operations, and it sends $[1]$ to $1_S$.
]

#block(breakable: false)[
#worked[Set a variable equal to an integer][
  Evaluate $f:ZZ[x] -> ZZ$ at three. Every integer occurs as the value of a constant polynomial. For each $k>=1$ the difference $x^k-3^k$ is a multiple of $x-3$, by factoring the difference of powers. Thus $p(x)-p(3)$ is a multiple of $x-3$ for every polynomial. This shows that every polynomial in the kernel is a multiple of $x-3$. Conversely every such multiple vanishes at three. Therefore
  $ ZZ[x]\/(x-3) ≅ ZZ. $
]
]

More generally, a homomorphism $f:R -> S$ descends to the rule $[a] mapsto f(a)$ on $R\/I$ exactly when $I subset.eq ker f$. Necessity follows from $[i]=[0]$ for $i in I$. Sufficiency follows by applying $f$ to a difference in $I$. This induced homomorphism is unique with the given values since every class has a representative. We can therefore define maps out of a quotient by checking that its proposed images satisfy the imposed relations.

#practice[
+ Compute $(3+2epsilon)(4-epsilon)$ and $(1+epsilon)^7$ in $QQ[x]\/(x^2)$.
+ Characterize all units of $QQ[x]\/(x^2)$ and give their inverses. Which elements are nilpotent?
+ Describe the elements of $QQ[x,y]\/(x^2,x y,y^3)$ by unique representatives. Find the cube of $x+y$ in that quotient.
+ Show that evaluation at two followed by reduction modulo five induces an isomorphism $ZZ[x]\/(5,x-2) ≅ ZZ\/5 ZZ$.
+ Decide whether the rule $[p] mapsto p(1)$ is well defined from $QQ[x]\/(x^2)$ to $QQ$. Give a pair of representatives witnessing any failure.
+ For a rational polynomial $p(x)=sum_(j=0)^m a_j x^j$ define $p'(x)=sum_(j=1)^m j a_j x^(j-1)$. Prove $p(c+epsilon)=p(c)+p'(c)epsilon$ in the square-zero quotient. Deduce the product rule for the coefficient of $epsilon$.
][
+ Multiplying gives $12+(8-3)epsilon=12+5epsilon$. In the binomial expansion of the power, terms containing two or more copies of $epsilon$ vanish, leaving $1+7epsilon$.
+ A nonzero constant part $a$ gives inverse $1/a-(b/a^2)epsilon$ by direct multiplication. If $a=0$ the element has square zero and cannot be a unit. Conversely powers of an element with $a!=0$ have nonzero constant parts $a^k$. Thus exactly the multiples of $epsilon$ are nilpotent.
+ By the exponent grid in Lesson 4, the surviving terms give $a+b x+c y+d y^2$ with rational coefficients. No nonzero combination of these four monomials belongs to the ideal, proving uniqueness. In the cube $x^3+3x^2 y+3x y^2+y^3$ each term contains a forbidden factor, so the result is zero.
+ The map hits every residue by constants. Its kernel consists of $p$ with $p(2)=5k$. Since $p(x)-p(2)$ is divisible by $x-2$, these polynomials belong to $(5,x-2)$. Both generators map to zero so every ideal member lies in the kernel. The first isomorphism theorem applies.
+ The representatives $0$ and $x^2$ define the same class but have values zero and one at one. Equivalently $x^2$ fails to map to zero, so the evaluation kernel omits an element of the ideal.
+ The binomial expansion of $(c+epsilon)^j$ for $j>=1$ leaves $c^j+j c^(j-1)epsilon$. Multiply by $a_j$, add the terms and include the constant separately. For a product $p q$, multiplication of the two resulting expressions gives coefficient $p'(c)q(c)+p(c)q'(c)$, hence $(p q)'(c)=p'(c)q(c)+p(c)q'(c)$.
]

= Prime and maximal ideals

Reduce integers modulo twelve. The multiples of three become four classes, represented by $0,3,6,9$. They are still closed under subtraction and multiplication by any residue. Which ideals can arise inside a quotient ring, and when does the quotient have no nontrivial ideals at all?

#plate[
  #image("../art/rings-correspond.svg", width: 89%, alt: "Multiples of 12, 6, 3 and 1 map to the nested sets of residues {0}, {0, 6}, {0, 3, 6, 9} and all residues modulo twelve.")
][A chain of ideals containing $(12)$ and the corresponding chain after reduction. Arrows upward indicate inclusion. Other ideals, such as $(4)$, also contain $(12)$.]

== The ideal correspondence

Let $pi:R -> R\/I$ be the quotient projection. Any ideal $B$ of $R\/I$ has an ideal as its preimage,
$ pi^(-1)(B)=lr({a in R ∣ [a] in B}). $
Closure under differences and absorption follow by applying $pi$ and using those properties of $B$. Moreover $I subset.eq pi^(-1)(B)$ since zero belongs to $B$.

Conversely, if $J$ is an ideal of $R$ containing $I$, its image $pi(J)$ is an ideal of $R\/I$. Every multiplier in the quotient has a representative $r in R$, so multiplying $[a]$ for $a in J$ gives $[r a]$ with $r a in J$. This step uses surjectivity. An arbitrary homomorphism need not take ideals to ideals of its whole target.

#block(breakable: false)[
#worked[The two operations undo each other][
  By surjectivity $pi(pi^(-1)(B))=B$. If $[a]=[j]$ for some $j in J$, then $a-j in I subset.eq J$ and $a in J$. Hence $pi^(-1)(pi(J))=J$. This gives a bijection preserving inclusion between ideals of $R$ containing $I$ and all ideals of $R\/I$. The image of $J$ is denoted $J\/I$.
]
]

In $ZZ$ every ideal is $(d)$ for a unique $d>=0$. For a nonzero ideal take the least positive member $d$. Division by $d$ leaves for any ideal member a remainder in the ideal smaller than $d$, forcing zero. Thus all members are multiples of $d$ and all multiples belong. The zero ideal is $(0)$. An ideal $(d)$ contains $(12)$ exactly when $d ∣ 12$. The six positive divisors therefore give precisely six ideals of $ZZ\/12 ZZ$.

== A test for field quotients

A *maximal ideal* $M$ is a proper ideal contained in no larger proper ideal. There are then no ideals strictly between $M$ and $R$. By correspondence the nonzero quotient $R\/M$ has only its zero and whole ideals. A commutative nonzero ring with only these ideals is a field. For any nonzero $a$, its principal ideal must be the whole ring, so $1=r a$ for some $r$. Conversely every nonzero ideal of a field contains a unit. We have proved
$ M " is maximal" quad <=> quad R\/M " is a field". $

== A test for domain quotients

A *prime ideal* $P$ is a proper ideal such that $a b in P$ implies $a in P$ or $b in P$. In quotient language $[a][b]=[0]$ must force $[a]=[0]$ or $[b]=[0]$. Thus
$ P " is prime" quad <=> quad R\/P " is a domain". $
Every maximal ideal is prime because every field is a domain. The converse fails. Evaluation at zero identifies $ZZ[x]\/(x)$ with $ZZ$, a domain without inverses for all nonzero elements. Thus $(x)$ is prime and lies strictly inside the proper ideal $(2,x)$.

#worked[Two tests at a point][
  Evaluate $QQ[x,y]$ by setting $x=1$ while leaving $y$ free. The map onto $QQ[y]$ has kernel $(x-1)$, by the difference-of-powers identity with coefficients in $QQ[y]$. Its quotient is a domain, so $(x-1)$ is prime.

  Setting $y=2$ as well gives a map onto $QQ$ with kernel $(x-1,y-2)$. Indeed
  $ f(x,y)-f(1,2)=(f(x,y)-f(1,y))+(f(1,y)-f(1,2)). $
  The first difference is divisible by $x-1$ and the second by $y-2$. Thus this larger ideal is maximal.
]

If the quotient by a prime ideal is finite, it is a finite domain and therefore a field. In a finite commutative ring all prime ideals are consequently maximal. This explains why finite residue rings alone cannot illustrate the distinction seen in $ZZ[x]$.

#practice[
+ List all ideals of $ZZ\/12 ZZ$ by giving a generator and the number of elements in each. Identify the prime and maximal ideals.
+ Prove $(0)$ is prime in $ZZ$ and give a larger proper ideal. Classify all nonzero prime ideals of $ZZ$.
+ Show $(2)$ is prime in $ZZ[x]$ by reducing coefficients. Exhibit a larger maximal ideal.
+ In $QQ[x,y]$ determine whether $(x y)$ is prime. Compare with $(x)$ and $(x,y)$.
+ Let $I subset.eq J$ be ideals in $R$. Prove $(R\/I)\/(J\/I) ≅ R\/J$ by constructing a surjection and finding its kernel.
+ Explain why the image of the ideal $(2)$ under the inclusion $ZZ -> QQ$ fails to be an ideal of $QQ$. Prove that the preimage of a prime ideal under a unital ring homomorphism is always prime.
][
+ The generators represented by $1,2,3,4,6,12$ give sizes $12,6,4,3,2,1$ since the multiples of $d$ give $12/d$ residues. The maximal proper ideals are those generated by two and three. They are prime. Every other proper ideal is strictly contained in one of these and cannot be prime since the ring is finite.
+ The zero ideal is prime since $ZZ$ has no zero divisors, and it is strictly contained in $(2)$. For $d>0$ the ideal $(d)$ is proper and prime exactly when the quotient is a domain. This occurs precisely for prime $d$.
+ Map each integer coefficient to its residue modulo two. This gives a surjection onto $(ZZ\/2 ZZ)[x]$ whose kernel is the polynomials with all coefficients even, namely $(2)$. The target is a domain because leading coefficients of nonzero polynomials multiply to a nonzero element. The larger ideal $(2,x)$ is maximal since evaluation at zero modulo two gives quotient $ZZ\/2 ZZ$.
+ Neither $x$ nor $y$ belongs to $(x y)$ but their product does, so the ideal is not prime. Modulo $(x)$ the quotient is $QQ[y]$, a domain but not a field. Thus $(x)$ is prime and not maximal. The quotient by $(x,y)$ is $QQ$, so that ideal is maximal.
+ Send $a+I$ to $a+J$. Changing the representative by an element of $I$ changes it by an element of $J$, proving the rule is well defined. It preserves the operations and is onto. Its kernel consists of the classes represented by $J$, namely $J\/I$. The first isomorphism theorem gives the claim.
+ The image contains two but omits $(1/2) dot 2=1$, so absorption fails. For any unital $f:R -> S$ and prime ideal $P$ in $S$, the preimage is an ideal omitting one. If $f(a b)=f(a)f(b) in P$, then one factor lies in $P$. Hence one of $a,b$ belongs to the preimage, proving primality.
]

= Split a ring into independent parts

The numbers nine and four have curious behavior modulo twelve. Each squares to itself, their sum is one, and their product is zero. Multiplying by nine keeps the information modulo four while erasing the information modulo three. Multiplying by four does the reverse.

#plate[
  #image("../art/rings-crt.svg", width: 86%, alt: "The residues 9, 4 and 1 modulo twelve give the respective pairs (1, 0), (0, 1) and (1, 1) modulo four and three.")
][The map records remainders modulo four and three, in that order. The first two rows give individual coordinate selectors.]

An element $e$ satisfying $e^2=e$ is called *idempotent*. The elements zero and one always qualify. Others can reveal how to separate a ring into pieces.

== A pair of quotient maps

For commutative rings $S,T$ the *product ring* $S times T$ has pairs as elements with coordinatewise sum and multiplication. Its zero is $(0,0)$ and its identity is $(1,1)$. A pair is a unit exactly when both coordinates are units, since the two inverse equations can be solved independently.

For ideals $I,J$ of $R$, consider the simultaneous projection
$ F:R -> R\/I times R\/J, quad a mapsto (a+I,a+J). $
This is a homomorphism with kernel $I inter J$. Which pairs of residues can we prescribe independently? If $F$ is onto, it must hit $(1+I,0+J)$. A preimage $e$ lies in $J$ with $1-e in I$. Thus $1 in I+J$, so $I+J=R$.

Conversely assume $I+J=R$. Such ideals are called *comaximal*. Choose $e in J$ and $f in I$ with $e+f=1$. To prescribe $a+I$ and $b+J$, form
$ x=a e+b f. $
Then $x-a=(b-a)f in I$ and $x-b=(a-b)e in J$. This proves surjectivity. Any two lifts differ by an element of $I inter J$, precisely the kernel.

#idea[Chinese remainder theorem][
  For comaximal ideals $I,J$,
  $ I inter J=I J, quad R\/(I J) ≅ R\/I times R\/J. $
  The first inclusion $I J subset.eq I inter J$ always holds. For $x in I inter J$, write $x=x e+x f$. Each summand is a product of one member of each ideal. This proves equality. The isomorphism now follows from the first isomorphism theorem applied to $F$.
]

#worked[Recombine the two records][
  Take $I=(4)$ and $J=(3)$ in $ZZ$. We can use $e=9$ and $f=-8$, since $9-8=1$. Modulo twelve these become nine and four, the opening idempotents. A number leaving two modulo four and one modulo three is
  $ 2 dot 9+1 dot (-8)=10. $
  Its class modulo twelve is unique. For example squaring this class gives four, consistent with squaring the two output coordinates $(2,1)$ to get $(0,1)$.
]

== More than two pieces

Suppose $I_1,dots,I_k$ are pairwise comaximal. The last ideal is comaximal with the product of the earlier ones. For each $j<k$ choose $a_j in I_j$ with $1-a_j in I_k$. The product of these $a_j$ belongs to $I_1 dots I_(k-1)$ and is congruent to one modulo $I_k$. Apply the two-ideal theorem and induct on $k$ to obtain
$ R\/(I_1 dots I_k) ≅ R\/I_1 times dots times R\/I_k. $
The product is also the intersection by the same induction.

#worked[Build a polynomial from two values][
  In $QQ[x]$ take $I=(x-1)$ and $J=(x-4)$. Subtracting the generators gives three, a unit, so the ideals are comaximal. The selector for the value at one is $e=(4-x)/3$, and the selector for four is $f=(x-1)/3$. Their sum is one. Values five and eleven are realized by
  $ 5e+11f=(20-5x+11x-11)/3=2x+3. $
  All other solutions differ by a multiple of $(x-1)(x-4)$. Thus the interpolating line is unique among polynomials of degree at most one.
]

== Start from the idempotent instead

If $e^2=e$, then $f=1-e$ satisfies $f^2=f$, and $e f=0$. The ideals $(e),(f)$ are comaximal with zero product. Consequently
$ R ≅ R\/(f) times R\/(e). $
If $e$ differs from both zero and one, neither factor is the zero ring. Indeed a unit idempotent would equal one by cancellation. In a domain only the trivial idempotents are possible, since $e(e-1)=0$ forces one factor to vanish.

#practice[
+ Find the unique class modulo 35 with residues four modulo five and two modulo seven. Give the two idempotent selectors and check their product.
+ Use $ZZ\/12 ZZ ≅ ZZ\/4 ZZ times ZZ\/3 ZZ$ to find all idempotents modulo twelve.
+ Show that simultaneous reduction modulo four and six misses the pair $(1,0)$. Characterize exactly which pairs it hits.
+ Find a polynomial in $QQ[x]$ of degree at most two taking values $2,0,8$ at $0,1,2$ respectively. Construct selectors or factor the difference between two solutions to justify uniqueness.
+ Let $R$ be a commutative ring. Prove that two distinct maximal ideals are comaximal.
+ Show that a prime ideal $P$ of $S times T$ has the form $Q times T$ or $S times Q'$ with $Q,Q'$ prime ideals in the indicated factors.
][
+ The selectors are $21$ and $15$ since their pairs are $(1,0)$ and $(0,1)$. Their product $315=9 dot 35$ vanishes modulo 35. The desired class is $4 dot 21+2 dot 15=114$, congruent to nine.
+ Modulo three, a field, only zero and one are idempotent. Modulo four, squaring zero through three gives $0,1,0,1$, leaving only zero and one fixed. The four coordinate choices are represented by $0,9,4,1$ modulo twelve.
+ Both residues must have the same parity as the original integer, excluding $(1,0)$. Conversely if $a,b$ have equal parity, solve $a+4k equiv b$ modulo six. This is $4k equiv b-a$ and $gcd(4,6)=2$ divides the right side. Lesson 2 therefore supplies a solution.
+ Use $(x-1)(x-2)+4x(x-1)=5x^2-7x+2$. Two answers differ by a multiple of $x(x-1)(x-2)$ by comaximality, hence agree by degree.
+ For distinct maximal ideals $M,N$, the ideal $N$ cannot lie inside $M$ by maximality of $N$. Thus $M+N$ strictly contains $M$. Maximality of $M$ forces $M+N=R$.
+ Since $(1,0)(0,1)=(0,0)$, primality puts one idempotent in $P$. They cannot both belong since their sum is one. If $(0,1) in P$, then every $(0,t)$ belongs and membership depends only on the first entry. Hence $P=Q times T$ where $Q=lr({s ∣ (s,0) in P})$. This is a proper ideal and products in $Q$ obey the prime condition by applying it to pairs with zero second coordinate. The other case is symmetric.
]

= Polynomial division and its limits

Over the rational numbers we can divide $x$ by $2x+1$ and get quotient $1/2$ and remainder $-1/2$. Can the same division be carried out with integer coefficients? The highest term already answers the question. The necessary coefficient $1/2$ is unavailable. We will identify exactly which property of a divisor guarantees the usual division method.

== Coefficients come first

In $R[x]$ the coefficient of $x^k$ in a product of $sum_i a_i x^i$ and $sum_j b_j x^j$ is
$ sum_(i+j=k) a_i b_j. $
Coefficients outside the written lists are zero. The *degree* of a nonzero polynomial is the greatest exponent with nonzero coefficient. That coefficient is called its *leading coefficient*. A polynomial with leading coefficient one is *monic*. Leave the degree of zero undefined and treat zero remainders separately.

For nonzero polynomials over a domain, the product of the leading coefficients is nonzero. It gives the unique contribution at the sum of the two degrees. Thus degrees add and $R[x]$ is itself a domain. With zero divisors that contribution can disappear. Over $ZZ\/4 ZZ$, the degree-one polynomial $2x+1$ has square one.

A polynomial and its evaluation function are different kinds of objects. Over $ZZ\/2 ZZ$, $x^2-x$ gives zero at both possible inputs. It is a nonzero polynomial since its leading coefficient is one. Equality in the polynomial ring always means equality of coefficients.

== Remove the highest term

Suppose $g$ has degree $d$ and leading coefficient $u$ a unit in $R$. For any $f$ there are unique polynomials $q,r$ with
$ f=q g+r, quad r=0 " or " deg r<d. $
To construct them start with current remainder $f$ and quotient zero. If the current remainder has degree $m>=d$ and leading coefficient $c$, add $c u^(-1)x^(m-d)$ to the quotient and subtract this term times $g$ from the remainder. The degree strictly drops or the remainder vanishes. This terminates because nonnegative degrees cannot drop forever.

For uniqueness suppose $q g+r=q' g+r'$. Then $(q-q')g=r'-r$. If $q-q'$ is nonzero, multiplication by the unit $u$ keeps its leading coefficient nonzero. Thus the left side has degree at least $d$ while the right side vanishes or has lower degree. This forces $q=q'$ and $r=r'$. The proof works over any commutative ring for a monic divisor.

#worked[Read a division from its coefficients][
  Let $f=x^4-3x^2+2x-1$ and $g=x^2-x+1$. Subtract $x^2 g$, then $x g$, then $-3g$. Each row below lists coefficients of the remainder.
]

#plate[
  #image("../art/rings-divide.svg", width: 95%, alt: "The coefficients start at 1, 0, −3, 2, −1 in descending degree. Subtracting multiples for x², x and −3 leaves the final remainder −2x + 2.")
][Read the quotient terms from the row labels and the remainder from the final two columns. The leading nonzero column moves right after each subtraction.]

The result is $f=(x^2+x-3)g-2x+2$. Expanding recovers $f$. The entire calculation works in $ZZ[x]$ because the divisor is monic.

== Roots and factors

Dividing by $x-a$ leaves a constant remainder. Substituting $x=a$ shows this remainder is $f(a)$. Thus $f(a)=0$ exactly when $(x-a) ∣ f$. Over a domain this gives a bound of $n$ distinct roots for a nonzero polynomial of degree $n$. A constant has none. If $a$ is a root, factor out $x-a$. Every other root $b$ must be a root of the remaining polynomial because $b-a$ is nonzero and cancels. Induction on the degree proves the bound.

== A greatest common divisor over a field

Let $F$ be a field. All nonzero leading coefficients are units, so we can repeatedly divide two polynomials, replacing $(f,g)$ by $(g,r)$ at each step. For $f,g$ not both zero, stop as soon as the second entry is zero. Each division preserves the ideal because $r=f-q g$ and $f=q g+r$. Scale the final first entry to a monic generator $d$. Then $d$ divides both $f,g$ and is itself a combination $u f+v g$. Every common divisor therefore divides $d$. This is the monic greatest common divisor.

#worked[One step reveals a common factor][
  In $QQ[x]$ start with $f=x^3-1$ and $g=x^2-1$. Subtract $x g$ from $f$ to obtain $x-1$. Dividing $g$ by $x-1$ leaves zero. Thus $gcd(f,g)=x-1$, and $x-1=f-x g$ exhibits a Bézout combination.
]

#practice[
+ Divide $2x^3+3x^2-4$ by $x^2+1$ in $ZZ[x]$. Verify your quotient and remainder.
+ Explain why $x^2$ cannot be divided by $2x+1$ with remainder of degree below one in $ZZ[x]$. Perform the division over $QQ$.
+ In $(ZZ\/4 ZZ)[x]$ divide $x^2+1$ by $3x+1$. Which ring property makes the calculation work?
+ Find every root of $x^2-1$ modulo eight. Which step of the root-bound proof fails?
+ Compute $gcd(x^3-2x+1,x^2-1)$ over $QQ$ and exhibit a Bézout relation.
+ Prove that every ideal of $F[x]$ is principal when $F$ is a field. Choose a nonzero member of least degree if the ideal is nonzero.
][
+ Subtract $2x(x^2+1)$ to leave $3x^2-2x-4$. Subtract $3(x^2+1)$ to leave $-2x-7$. The quotient is $2x+3$. Expansion of $(2x+3)(x^2+1)-2x-7$ recovers the dividend.
+ Any quotient would need leading term $x/2$, impossible with integer coefficients. Over $QQ$ subtract $(x/2)(2x+1)$ to leave $-x/2$. Subtract $(-1/4)(2x+1)$ to leave $1/4$. Thus the quotient is $x/2-1/4$ and the remainder is $1/4$.
+ The coefficient three is a unit with inverse three. Subtract $3x(3x+1)$ to leave $x+1$ modulo four, then subtract $3(3x+1)$ to leave two. The quotient is $3x+3$. The ring has zero divisors, but the unit leading coefficient guarantees division.
+ The four odd classes $1,3,5,7$ square to one, while even squares are even. Factoring $x^2-1=(x-1)(x+1)$ at three gives $2 dot 4=0$ modulo eight. Cancellation by a nonzero element can fail in this ring.
+ Subtraction gives $(x^3-2x+1)-x(x^2-1)=1-x$. Scale by negative one to obtain the monic polynomial $x-1$, which divides $x^2-1$. Thus the gcd is $x-1=x(x^2-1)-(x^3-2x+1)$.
+ The zero ideal is principal. Otherwise choose $g$ of least degree among nonzero members and scale it to be monic. For any $f$ in the ideal divide $f=q g+r$. The remainder $r=f-q g$ belongs to the ideal and must vanish by minimality. Hence every member is a multiple of $g$, and all multiples belong.
]

= Adjoin a root by taking a quotient

The equation $x^2=-1$ has no real solution. If we create a symbol $i$ whose square is $-1$, which other arithmetic rules are forced? Polynomial quotients let us give a consistent answer and decide whether the new arithmetic allows division.

== A normal form for every class

Let $F$ be a field and $f in F[x]$ a monic polynomial of degree $d>=1$. Set
$ A=F[x]\/(f), quad alpha=[x]. $
Every polynomial has a unique remainder of degree below $d$ or zero upon division by $f$. Therefore every class has exactly one expression
$ c_0+c_1 alpha+dots+c_(d-1) alpha^(d-1). $
The constant classes give a copy of $F$ because a nonzero constant cannot be a multiple of $f$. In this ring $f(alpha)=[f(x)]=0$. We have *adjoined a root*. Multiplication uses ordinary polynomial multiplication followed by replacement of $alpha^d$ using the relation $f(alpha)=0$.

#worked[Build the complex numbers][
  Take $F=RR$ and $f=x^2+1$. The element $i=[x]$ satisfies $i^2=-1$. Every class is a unique pair of real coefficients $a+b i$. The product rule is
  $ (a+b i)(c+d i)=(a c-b d)+(a d+b c)i. $
  For a nonzero class $a+b i$, the number $a^2+b^2$ is positive. Multiplying by $a-b i$ gives precisely this real number. Hence the inverse is $(a-b i)/(a^2+b^2)$. This quotient construction produces the field $CC$.
]

== Which defining polynomials give fields?

A polynomial of positive degree over a field is *irreducible* if it cannot be written as a product of two polynomials of smaller positive degrees. For degrees two and three this is equivalent to having no root in the coefficient field. Any nontrivial factorization must include a linear factor, and a root gives such a factor by division. For higher degrees we must also rule out factorizations into larger pieces.

#block(breakable: false)[
#idea[Field criterion][
  For $f$ monic of positive degree, the quotient $F[x]\/(f)$ is a field exactly when $f$ is irreducible in $F[x]$.

  If $f=g h$ with both factors of smaller positive degree, their nonzero classes multiply to zero. Conversely let $f$ be irreducible and take a nonzero class represented by $g$ of smaller degree. Its monic gcd with $f$ must be one, since any nonconstant divisor of $f$ differs from $f$ by a unit factor. Choose $u,v$ with $u g+v f=1$. Reducing gives $[u][g]=[1]$, an inverse for every nonzero class.
]
]

#worked[Nine elements from three][
  Let $F=ZZ\/3 ZZ$, denoted $FF_3$. Squares of the three classes are zero or one. Therefore $x^2+1$ has no root since $-1=[2]$. It is irreducible and the quotient is a field with exactly nine elements $a+b alpha$, allowing three choices for each coefficient.

  Here $alpha^2=-1$ too. The inverse of $1+alpha$ is $(1-alpha)/2=2+alpha$ because $[2]$ inverts itself and $-2=1$ in $FF_3$. Check $(1+alpha)(2+alpha)=2+3alpha+alpha^2=1$.
]

#plate[
  #image("../art/rings-nine.svg", width: 78%, alt: "A three by three array of coefficients. Multiplication by alpha cycles the four edge centers, separately cycles the four corners, and fixes the center.")
][Multiplication by $alpha$ takes $(a,b)$ to $(-b,a)$ using representatives $-1,0,1$. It fixes zero and cycles the other eight elements in two groups of four.]

#block(breakable: false)[
== Three possible outcomes for a quadratic

Consider the same polynomial $x^2+1$ modulo five. It factors as $(x-2)(x+2)$ since $-4=1$ in $FF_5=ZZ\/5 ZZ$. The two linear factors generate comaximal ideals because their difference is a nonzero constant. By the Chinese remainder theorem the quotient is isomorphic to $FF_5 times FF_5$, via evaluation at two and negative two. It has nonzero zero divisors.

Modulo two the polynomial is $(x+1)^2$. The nonzero class $[x+1]$ has square zero. No product of two fields has such an element, since squaring to zero in a field forces zero in each coordinate. A repeated factor creates a third kind of quotient. In each case the two-coefficient normal form still works. The factorization decides what happens under multiplication.
]

#practice[
+ In $QQ[x]\/(x^2-2)$ find $(1+alpha)^3$ and the inverse of $3+2alpha$. Prove this quotient is a field.
+ Find the inverse of $alpha$ in $F[x]\/(x^3+x+1)$ over any field $F$, without assuming the polynomial irreducible.
+ In the nine-element field from the text calculate $(1+alpha)^2$, $(1+alpha)^4$ and $(1+alpha)^8$. Check the first positive return to one.
+ Show $x^3+x+1$ is irreducible over $FF_2$. How many elements does its quotient have? Reduce $alpha^5$ to degree below three.
+ Over $QQ$ give a degree-four polynomial with no rational roots that still factors. Explain why it yields zero divisors in its quotient.
+ Let $f$ be monic of degree $d$ over a field $F$, and let $u$ satisfy $f(u)=0$ in a commutative ring containing $F$. Prove there is exactly one homomorphism $F[x]\/(f) -> S$ fixing $F$ and sending $[x]$ to $u$, where $S$ denotes that ring.
][
+ Since $alpha^2=2$ we have $(1+alpha)^3=1+3alpha+6+2alpha=7+5alpha$. The product $(3+2alpha)(3-2alpha)=9-8=1$ gives the inverse. The irrationality proof in Lesson 3 excludes roots of $x^2-2$ in $QQ$, so the quadratic is irreducible.
+ The relation $alpha^3+alpha+1=0$ gives $alpha(-alpha^2-1)=1$. Hence the inverse is $-alpha^2-1$ whether or not every other nonzero class is invertible.
+ The square is $1+2alpha-1=2alpha$, the fourth power is $4alpha^2=-1$, and the eighth is one. The least positive return divides eight by the division-with-remainder argument on exponents. Since the fourth power is not one, none of one, two or four can be the return time. It is eight.
+ At zero and one the polynomial takes value one in $FF_2$, so it has no linear factor and is irreducible. Three binary coefficients give eight elements. With $alpha^3=alpha+1$, $alpha^5=alpha^2(alpha+1)=alpha^2+alpha+1$.
+ Take $(x^2+1)(x^2+2)$. Each quadratic is strictly positive for rational inputs and their product has no rational root. The classes of the two quadratics are nonzero by degree and multiply to zero modulo their product.
+ Evaluation $F[x] -> S$ at $u$ is a homomorphism with kernel containing $(f)$ since $f(u)=0$. Thus it descends to a map on classes by Lesson 5. Every class is a polynomial in $[x]$ with coefficients in $F$, so prescribing the coefficients and $[x]$ forces the value on every class.
]

= Euclidean domains and Gaussian integers

A division algorithm reduced integer combinations to one gcd. Polynomial division over a field did the same. Can a ring of points in the plane support this kind of arithmetic? To find out, isolate what actually forces the algorithm to finish.

#idea[Euclidean domain][
  A domain $R$ is *Euclidean* if there is a size function $delta$ from its nonzero elements to the nonnegative integers such that whenever $b!=0$ we can write
  $ a=q b+r, quad r=0 " or " delta(r)<delta(b) $
  with $q,r in R$. We need the existence of a sufficiently small remainder. Uniqueness is unnecessary for this definition.
]

In $ZZ$ take $delta(a)=abs(a)$, and in $F[x]$ for a field $F$ take $delta(f)=deg f$. In both cases repeated division eventually reaches a zero remainder. Each step preserves the ideal generated by the current pair, since $(a,b)=(b,a-q b)$. For inputs not both zero, when the second entry reaches zero the first generates their ideal.

== Every ideal from one element

A *principal ideal domain*, or PID, is a domain in which every ideal has one generator. Every Euclidean domain is a PID. To see this take a nonzero ideal $I$ and choose $b in I$ nonzero with smallest size $delta(b)$. For any $a in I$ divide by $b$. The remainder $a-q b$ belongs to $I$ and minimality forces zero. Thus $I=(b)$. The zero ideal is generated by zero.

In a PID, if $(a,b)=(d)$ then $d$ divides both $a,b$, and $d=u a+v b$ for some $u,v$. A common divisor divides that combination and thus divides $d$. This gcd description uses the divisibility relation. It still works when there is no natural ordering of the ring.

Generators of the same nonzero principal ideal need not be equal. If $(a)=(b)$ then $a=r b$ and $b=s a$ give $a=r s a$, hence $r s=1$ by cancellation. Such elements differing by multiplication by a unit are called *associates*. Conversely associates generate the same ideal.

== Put integer coordinates in the complex plane

The *Gaussian integers* are $ZZ[i]=lr({a+b i ∣ a,b in ZZ})$, a subring of $CC$ with $i^2=-1$. For $z=a+b i$ let $overline(z)=a-b i$ be its conjugate and define the norm
$ N(z)=z overline(z)=a^2+b^2. $
Conjugation respects sums and products by direct expansion. Hence $N(z w)=N(z)N(w)$, a formula that also holds for arbitrary complex numbers. For a Gaussian integer the norm is a nonnegative integer, vanishing only at zero. If $z$ is a unit its norm must be one because the norm of its inverse is also a positive integer. Conversely $N(z)=1$ gives inverse $overline(z)$. The four units are $1,-1,i,-i$.

#plate[
  #image("../art/rings-lattice.svg", width: 88%, alt: "The complex point with real part 38/13 and imaginary part 5/13 is closest to the grid point with real part 3 and imaginary part 0.")
][A small region of the complex plane. The exact quotient $(8+7i)/(3+2i)$ lies in the unit square centered at the Gaussian integer three. Rounding both coordinates selects this center.]

== Round the quotient in two coordinates

Given Gaussian integers $a,b$ with $b!=0$, first divide in $CC$. Let $q$ have nearest integer real and imaginary coordinates to $a/b$. In a tie either choice works. The two coordinate errors have magnitude at most $1/2$, so
$ N(a/b-q)<=1/4+1/4=1/2. $
Set $r=a-b q$. By multiplicativity,
$ N(r)=N(b) N(a/b-q)<=N(b)/2<N(b). $
This proves $ZZ[i]$ is Euclidean with size $N$. In particular every Gaussian integer ideal has one generator.

#worked[Find a Gaussian gcd][
  Rationalize the quotient from the diagram,
  $ (8+7i)/(3+2i)=((8+7i)(3-2i))/13=(38+5i)/13. $
  The nearest Gaussian integer is three. Subtracting $3(3+2i)$ leaves $-1+i$ of norm two. Next
  $ (3+2i)/(-1+i)=(-1-5i)/2. $
  Choose $-1-2i$ by rounding the two ties. Its product with $-1+i$ is $3+i$, leaving $i$. This is a unit, so the gcd is a unit and the original pair generates the entire ring.
]

#practice[
+ Find the norm of $4-3i$ and list all its associates.
+ Divide $7+4i$ by $2+i$ with a smaller-norm Gaussian remainder. Give the norm comparison.
+ In $ZZ[i]$ find a gcd of $5$ and $2+i$. Explain why five cannot be irreducible here.
+ Show how to express one as a Gaussian integer combination of $8+7i$ and $3+2i$ using the worked divisions.
+ Prove that the ideal $(6,10,15)$ of $ZZ$ is the whole ring although no two listed integers are coprime. Give a concrete combination.
+ Prove that $ZZ[x]$ is not a Euclidean domain using an earlier ideal. Explain why division by every monic polynomial does not contradict your proof.
][
+ The norm is $16+9=25$. Multiplication by $1,-1,i,-i$ gives $4-3i,-4+3i,3+4i,-3-4i$ respectively.
+ The quotient in $CC$ is $(18+i)/5$, so take $q=4$. The remainder is $7+4i-4(2+i)=-1$. Its norm one is less than $N(2+i)=5$.
+ The identity $5=(2+i)(2-i)$ shows $2+i$ divides both inputs and is itself one input, so it is a gcd. Both factors have norm five and are nonunits, so five factors nontrivially.
+ Write $a=8+7i,b=3+2i$. The first remainder is $r=a-3b$. The second gives $i=b-(-1-2i)r=b+(1+2i)(a-3b)$. Multiply by $-i$ to get $1=(2-i)a+(-6+2i)b$, which can also be checked by expansion.
+ The pairwise gcds are two, three and five. Yet $6+10-15=1$. Any ideal containing the three generators contains one, and hence the whole ring.
+ The ideal $(2,x)$ has no single generator by Lesson 4. Every Euclidean domain is a PID, ruling out any Euclidean size function for $ZZ[x]$. Division by monic polynomials covers only some divisors, while the Euclidean condition applies to every nonzero divisor used in division.
]

= Why factorization can be unique

The number six can be written $2 dot 3$. In a different ring it also factors as $(1+w)(1-w)$ where $w^2=-5$. Does this give two genuinely different factorizations, or will splitting the factors further make them agree?

== Two notions of an indivisible element

Work in an integral domain $R$. A nonzero nonunit $p$ is *irreducible* if $p=a b$ implies $a$ or $b$ is a unit. It is *prime* if $p ∣ a b$ implies $p ∣ a$ or $p ∣ b$. Thus primality is exactly the assertion that $(p)$ is a prime ideal for this nonzero nonunit. Irreducibility tests factorizations of $p$ itself, while primality tests factorizations of all its multiples.

Every prime element is irreducible. If $p=a b$, primality gives, say, $p ∣ a$. Write $a=p c$. Now $p=p c b$ implies $1=c b$ by cancellation, so $b$ is a unit. The other case is symmetric.

#worked[Irreducibles are prime in a PID][
  Suppose $R$ is a PID and $p$ is irreducible. Any ideal containing $(p)$ has the form $(a)$ where $a ∣ p$. Write $p=a b$. If $a$ is a unit the ideal is all of $R$. If $b$ is a unit, $a$ and $p$ are associates, so the ideal is $(p)$. Thus $(p)$ is maximal and therefore prime by Lesson 6. Hence $p$ is prime.
]

== Ensure the factoring process ends

A *unique factorization domain*, or UFD, is a domain in which every nonzero nonunit is a finite product of irreducibles and any two such expressions agree up to order and multiplication of individual factors by units. For example $6=2 dot 3=(-3)(-2)$ are equivalent integer factorizations.

In a PID an ascending chain of ideals $I_1 subset.eq I_2 subset.eq dots$ must eventually stop changing. Its union is an ideal. Given two members, a single sufficiently late ideal contains both, so their difference belongs to the union. Absorption follows in the same way. The union is therefore $(d)$ for some $d$. That generator belongs to some $I_k$, forcing $I_k$ to equal the entire union. Every later ideal is then the same.

Suppose a nonzero nonunit $a_1$ has no finite irreducible factorization. It is reducible, and at least one of its nonunit factors, say $a_2$, also lacks such a factorization. Otherwise joining the two factorizations would solve the problem. The inclusion $(a_1) subset.eq (a_2)$ is strict because the other factor is a nonunit. Repeating this argument produces a strictly ascending chain of ideals, contradicting the preceding paragraph. Existence follows.

#idea[Every PID is a UFD][
  To prove uniqueness write $p_1 dots p_s=q_1 dots q_t$ with all factors irreducible. Since $p_1$ is prime, repeated application of its defining property gives $p_1 ∣ q_j$ for some $j$. Irreducibility of $q_j$ makes the two factors associates. Reorder and cancel, keeping the resulting unit in front of one side. Continue until no factors remain. One side cannot run out of factors earlier, since a nonempty product of nonunits cannot be a unit. Thus $s=t$ and the factors match up to associates.
]

Conversely in any UFD, an irreducible dividing a nonzero product must occur up to associates in the factorization of one factor by uniqueness. If the product is zero, one factor is zero and the divisibility holds there. Hence in a UFD the prime and irreducible elements coincide.

== Two factorizations that cannot be reconciled

Let $w=i sqrt(5)$ in $CC$ and consider the subring $R=ZZ[w]$. The norm of $a+b w$ is
$ N(a+b w)=(a+b w)(a-b w)=a^2+5b^2. $
It is multiplicative by complex conjugation. Only $1,-1$ have norm one, so these are exactly the units.

#plate[
  #image("../art/rings-twofactors.svg", width: 90%, alt: "Two branches from 6 lead to 2 times 3 and to (1 + w) times (1 − w). The pairs of norms are 4, 9 and 6, 6.")
][The norm multiplies down either branch. A nontrivial factorization of an element of norm four, nine or six would need a factor of norm two or three.]

#block(breakable: false)[
No element has norm two or three. A nonzero $b$ makes $a^2+5b^2>=5$ and a square alone cannot be two or three. Therefore the elements $2,3,1+w,1-w$, with norms $4,9,6,6$, are all irreducible. The equality
$ 6=2 dot 3=(1+w)(1-w) $
gives distinct irreducible factorizations because associates have the same norm. This domain is not a UFD. In particular two divides the product on the right yet divides neither factor, whose coefficients are odd.
]

#practice[
+ In $ZZ[i]$ prove that $1+i$ is irreducible and factor two into irreducibles up to a unit.
+ In $ZZ[i]$ show that three is irreducible and give a nontrivial factorization of five. Explain why irreducibility of three implies primality in this ring.
+ In a domain show that a product of two elements is a unit exactly when both factors are units.
+ In $ZZ[w]$ from the text prove that $1+w$ and $1-w$ are not associates even though their norms agree.
+ Prove that an irreducible in an arbitrary domain generates an ideal maximal among proper principal ideals. Why might that fail to make the ideal maximal among all proper ideals?
+ Let $R$ be a UFD. Prove that if $a,b$ are nonzero with no common irreducible factor up to associates, and $a ∣ b c$, then $a ∣ c$.
][
+ The norm of $1+i$ is two, a prime integer. In a factorization one norm must be one, so one factor is a unit. Since $(1+i)^2=2i$, we have $2=(-i)(1+i)^2$ with $-i$ a unit.
+ The norm of three is nine. A nontrivial factorization would require both norms to be three, impossible since two integer squares cannot sum to three. Five factors as $(2+i)(2-i)$ with both norms five. Gaussian integers form a Euclidean domain, hence a PID, where irreducibles are prime.
+ If $a b$ has inverse $c$, then $a(b c)=1$ and $b(a c)=1$ in a commutative ring. Thus both factors are units. Conversely multiplying inverses in reverse order inverts the product.
+ The only units are $1,-1$. The two elements have equal constant terms and opposite nonzero $w$ coefficients. They are neither equal nor negatives of each other, so no unit relates them.
+ A containment $(p) subset.eq (a)$ gives $p=a b$. Irreducibility forces $a$ a unit or $b$ a unit, giving the whole ring or the original ideal. A nonprincipal containing ideal may still be proper. In $ZZ[x]$, the constant two is irreducible by degree and integer factorization, yet $(2)$ lies strictly inside the proper ideal $(2,x)$.
+ If $c=0$ the divisibility is immediate. Otherwise take irreducible factorizations of $a,b,c$, allowing units to contribute no factors. Every irreducible of $a$ must appear with at least its multiplicity in $b c$. By the hypothesis all such occurrences come from $c$. Therefore $c$ contains the full factorization of $a$ up to a unit, proving $a ∣ c$.
]

= Choosing denominators

Allow a ruler marked in halves to be subdivided repeatedly in half. Which rational lengths can you measure exactly? Denominators that are powers of two arise naturally. In another problem we might wish to divide by every odd number, preserving the possibility of testing parity. Fraction arithmetic lets us make either choice.

#plate[
  #image("../art/rings-fractions.svg", width: 91%, alt: "Two overlapping subsets of the rationals contain 1/8 on the left, 1/9 on the right and all integers in their intersection. The fraction 1/6 belongs to neither.")
][The left circle permits denominators that are powers of two and the right circle permits odd denominators. In lowest terms a number belonging to both must be an integer.]

== Construct fractions in a domain

Let $R$ be a domain. Choose a subset $S$ containing one, excluding zero and closed under multiplication. Consider pairs $(a,s)$ with $a in R$ and $s in S$. We want $(a,s)$ and $(b,t)$ to represent the same fraction exactly when $a t=b s$. This relation is reflexive and symmetric. For transitivity suppose $a t=b s$ and $b u=c t$. Then $a t u=b s u=c t s$. Cancel the nonzero $t$ to get $a u=c s$. This use of cancellation explains the domain assumption.

Write $a/s$ for the equivalence class and define
$ a/s + b/t=(a t+b s)/(s t), quad (a/s)(b/t)=(a b)/(s t). $
The denominators remain in $S$. If $a/s=a'/s'$ and $b/t=b'/t'$, then $a s'=a's$ and $b t'=b't$. Multiplying these equalities shows that the two product formulas agree.

#block(breakable: false)[
For sums use
$ (a t+b s)s't'=a' s t t'+b' t s s'=(a't'+b's')s t. $
Thus the operations are well defined.
]

The ring laws follow by bringing finite sums to common denominators and using the laws of $R$. For example both groupings of three summands have numerator $a t u+b s u+c s t$ over $s t u$. The identities are $0/1$ and $1/1$ and negation changes the numerator's sign. This ring is the *localization* $S^(-1)R$. The map $a mapsto a/1$ embeds $R$ since equality with denominator one is ordinary equality.

#idea[The field of fractions][
  If $S$ consists of all nonzero elements of $R$, every nonzero $a/s$ has inverse $s/a$. We obtain the *field of fractions* $op("Frac")(R)$. Examples are $op("Frac")(ZZ)=QQ$ and $op("Frac")(F[x])=F(x)$, the rational functions in $x$ over a field $F$. Arbitrary allowed-denominator rings above embed in this field by the same fraction rule.
]

== Why this is the right extension

For each $s in S$, the image $s/1$ becomes a unit with inverse $1/s$. Suppose $f:R -> T$ is any homomorphism into a commutative ring where all $f(s)$ are units. It extends uniquely to
$ F:S^(-1)R -> T, quad a/s mapsto f(a) f(s)^(-1). $
Indeed $a t=b s$ implies $f(a)f(t)=f(b)f(s)$, and multiplying by both inverses gives well-definedness. The fraction formulas verify the sum and product rules. Since every fraction is a product of $a/1$ and the inverse of $s/1$, the formula is forced. This property specifies what it means to allow those divisions.

#worked[Two choices inside the rationals][
  For $S=lr({1,2,4,8,dots})$ the localization is $ZZ[1/2]$. Reduction modulo three extends to it since the class of two is a unit modulo three. For example $5/8$ maps to $[5][8]^(-1)=[1]$. Reduction modulo two cannot extend because the unit two would have to map to zero.

  For $S$ the odd integers, write the localization as $ZZ_((2))$. Reduction modulo two now extends, sending $a/s$ to the parity of $a$. A fraction with odd numerator is a unit, since we can interchange numerator and denominator. The nonunits are precisely the fractions with even numerator.
]

#block(breakable: false)[
== Focus arithmetic at one prime

For a prime ideal $P$ in a domain put $S=R without P$. This means all ring elements outside $P$. The set is closed under multiplication by primality, contains one and excludes zero. Write $R_P$ for the localization. The fractions whose numerator lies in $P$ form an ideal $P R_P$. Membership is independent of the representation. If $a/s=b/t$ and $a in P$, then $b s=a t in P$ and $s$ lies outside $P$, so $b in P$.

Every fraction outside this ideal is a unit by reversal. The ideal is proper since it omits one. Hence every proper ideal is contained in it, making it the unique maximal ideal. A ring with exactly one maximal ideal is called *local*. Localizing the integers at $(2)$ gives the odd-denominator ring above. Localizing polynomials in $F[x]$ at $(x)$ permits exactly the fractions with some denominator nonzero at zero.
]

#practice[
+ Show $ZZ[1/2]$ is a proper subring of $QQ$. Which rational numbers in lowest terms occur?
+ Determine all units of $ZZ[1/2]$. Compare them with the units of $ZZ_((2))$.
+ Why does evaluation at zero extend from $QQ[x]$ to the localization at $(x)$ but fail to extend to $QQ(x)$?
+ In $ZZ_((3))$ simplify the fraction $14/25$ modulo the maximal ideal. Find its inverse in the localization.
+ Let $f:R -> F$ be an injective ring homomorphism into a field. Prove that its extension to $op("Frac")(R)$ is injective. Show its image is the smallest subfield of $F$ containing $f(R)$.
+ For a prime $P$ disjoint from an allowed denominator set $S$, prove that the fractions with numerator in $P$ form a prime ideal of $S^(-1)R$. Show that every prime ideal of the localization arises this way.
][
+ The ring consists of $a/2^k$ with integer $a$ and $k>=0$. Reduction of a fraction leaves a denominator dividing $2^k$, hence another power of two. Conversely all such fractions are allowed. The rational $1/3$ is excluded, proving properness.
+ A unit $a/2^k$ needs a partner $b/2^j$ with $a b=2^(k+j)$. Thus $a$ is a signed power of two. All $plus.minus 2^m$ with integer $m$ are indeed invertible. In the odd-denominator ring the units are exactly fractions with odd numerator and odd denominator.
+ Denominators outside $(x)$ have nonzero constant term, hence evaluate to units of $QQ$. The extension formula therefore works. In the full fraction field $x$ is invertible, but evaluation would send it to zero, impossible for a unital homomorphism into $QQ$.
+ Since $25$ is not divisible by three, reduce numerator and denominator separately. We get $[2]/[1]=[2]$ in $FF_3$. The inverse $25/14$ is allowed because 14 is also outside $(3)$.
+ Nonzero elements of $R$ have nonzero images, hence invertible in $F$. The extension exists and can send $a/s$ to zero only if $f(a)=0$, forcing $a=0$. Its image is a subfield as it preserves the operations and inverses. Every subfield containing $f(R)$ contains each $f(a)f(s)^(-1)$, proving minimality.
+ The same cross-multiplication argument as for $R_P$ proves membership is well defined. Differences and arbitrary multiples preserve numerator membership. A product in the ideal has numerator $a b in P$, forcing $a$ or $b$ into $P$. The ideal omits one. Conversely pull a prime ideal $Q$ of the localization back to $R$ along $a mapsto a/1$. The preimage $P$ is prime and misses $S$ because each denominator becomes a unit. Then $a/s in Q$ exactly when $a/1 in Q$ by multiplication by units, so $Q$ is the stated ideal.
]

= Common factors of coefficients

Factor $12x+6$ and $30x-20$ by extracting the greatest common divisor of the coefficients. Their product has coefficients $360,-60,-120$. The common factors six and ten account for a factor of sixty in all three coefficients. Could the additions in polynomial multiplication introduce another common factor?

#plate[
  #image("../art/rings-content.svg", width: 76%, alt: "The product of the contents 6 and 10 is 60. The product of the primitive parts 2x + 1 and 3x − 2 is 6x² − x − 2.")
][The last polynomial still has coefficients with gcd one.]

== Extract the content

Let $R$ be a UFD with fraction field $K$. Every finite list of elements of $R$, at least one nonzero, has a gcd up to associates. In the factorizations of the nonzero entries, take each prime to its smallest exponent among those entries. A zero entry places no restriction on a common divisor.

The *content* $c(f)$ of a nonzero polynomial $f in R[x]$ is a gcd of its coefficients. Call $f$ *primitive* if the content is a unit. Thus $f=c(f)f_0$ with $f_0$ primitive. For example $2x+3$ is primitive over $ZZ$, even though neither coefficient is a unit. A monic polynomial is always primitive.

#idea[Gauss's lemma][
  The product of primitive polynomials is primitive. Suppose instead that a prime $p$ divides all coefficients of $f_0 g_0$. Reduce every coefficient modulo $(p)$. This is a homomorphism $R[x] -> (R\/(p))[x]$ since the product coefficients are sums of products. Both reductions are nonzero, yet their product vanishes. This is impossible since primality makes $R\/(p)$ a domain, and its polynomial ring is a domain as well. Hence the product is primitive.
]

It follows that $c(f g)$ and $c(f)c(g)$ are associates. Indeed the latter scalar times $f_0 g_0$ gives the product, and the primitive part contributes no common prime. This proves the pattern in the opening calculation for every UFD.

== Return from the fraction field

Every nonzero $h in K[x]$ can be written $a h_0$ with $a in K$ and $h_0 in R[x]$ primitive. Clear the finitely many denominators by a nonzero $d in R$, then extract the content of $d h$. The scalar is $c(d h)/d$.

#worked[How much freedom is in the scalar?][
  Suppose $a h_0 in R[x]$ and $h_0$ is primitive. Write $a=u/v$ in lowest terms by cancelling common primes. If a prime $p$ divides $v$, it divides every coefficient of $u h_0$ since $u h_0=v(a h_0)$. As $p$ does not divide $u$, it must divide every coefficient of $h_0$. This contradicts primitivity. Hence $v$ is a unit and $a in R$.

  If $a h_0$ is itself primitive, $a$ must be a unit of $R$. Thus two primitive polynomials differing by a nonzero scalar in $K$ already differ by a unit of $R$.
]

Let $f in R[x]$ be primitive of positive degree. A factorization over $K$ into two positive-degree factors gives
$ f=(a g_0)(b h_0)=(a b)(g_0 h_0), $
with $g_0,h_0$ primitive. By Gauss's lemma their product is primitive, so $a b$ is a unit of $R$. Absorb this unit into one polynomial. We now have a factorization over $R$. Conversely any nontrivial factorization of $f$ over $R$ has two positive-degree factors, since a nonunit constant would divide all its coefficients. Thus $f$ is irreducible over $R$ exactly when it is irreducible over $K$.

#worked[A rational factorization without fractions][
  In $QQ[x]$ one finds
  $ 6x^2-x-2=6(x+1/2)(x-2/3). $
  Write the linear factors as $(2x+1)/2$ and $(3x-2)/3$. The scalar $6/(2 dot 3)$ is one, leaving the two primitive factors in the diagram. If we began with $12x^2-2x-4$, a constant two would remain, its content.
]

#block(breakable: false)[
== Adjoining another variable

We can now prove that $R[x]$ is a UFD. Its units are exactly the units of $R$ by the degree law. Constant irreducibles of $R$ remain irreducible by that same law. Every irreducible of positive degree is primitive, since otherwise its content gives a nontrivial factorization.

For existence, factor the content in $R$. Factor the primitive part of positive degree in $K[x]$, a Euclidean domain. Express all the resulting factors as scalars times primitive polynomials. Their primitive parts are irreducible over $R$ by the preceding criterion. The product of the scalars, including any leading unit in $K[x]$, is a unit of $R$ by the scalar argument and Gauss's lemma. This gives the desired factorization.
]

For uniqueness, the constant irreducibles account for the content up to associates. They therefore match by uniqueness in $R$. The remaining factors match up to order and scalars over $K$ by uniqueness in $K[x]$. The scalar argument makes each such scalar a unit in $R$. This proves uniqueness over $R$.

Starting with a field or with $ZZ$, we may repeat the argument once per variable. For instance $ZZ[x,y]$ is a UFD. Already $ZZ[x]$ fails to be a PID, as the ideal $(2,x)$ shows. The two properties separate here.

#practice[
+ Find the positive content and primitive part of $18x^3-30x+12$ over $ZZ$. Determine the content of its fifth power without expanding.
+ Write $x^2/6+x/4-1/3$ as a rational scalar times a primitive integer polynomial. Why can you make the scalar positive in exactly one way?
+ Is $6x+9$ irreducible over $ZZ$? Over $QQ$? Explain which hypothesis in the comparison theorem matters.
+ Prove that a monic integer polynomial factored into two monic rational polynomials has both factors in $ZZ[x]$.
+ Prove $y^2 x+y+1$ is irreducible in $QQ[x,y]$ by treating it as a polynomial in $x$. State the UFD and fraction field you use.
+ If a primitive $f in ZZ[x]$ divides $g in ZZ[x]$ over $QQ[x]$, prove that it divides $g$ already over $ZZ[x]$. Give a counterexample when $f$ is not primitive.
][
+ The positive gcd of $18,30,12$ is six. Dividing gives $3x^3-5x+2$. Multiplicativity of positive content gives $6^5=7776$ for the fifth power.
+ Multiplying by twelve gives $2x^2+3x-4$ with coefficient gcd one. The scalar is $1/12$. Two primitive representatives differ only by an integer unit, and positivity rules out the negative sign.
+ Over $ZZ$ we have $3(2x+3)$ with both factors nonunits. Over $QQ$ a degree-one polynomial is irreducible since every nonzero constant is a unit. The integer polynomial has content three and is not primitive.
+ Express the two rational factors as $a g_0,b h_0$ with primitive parts of positive leading coefficients $s,t$. Monicity gives $a=1/s,b=1/t$. The original polynomial is primitive by monicity, so $1/(s t)$ must be an integer unit. Thus $s=t=1$ and both rational factors have integer coefficients.
+ Use $R=QQ[y]$, a Euclidean domain with fraction field $QQ(y)$. The coefficients $y^2$ and $y+1$ are coprime because the only possible prime divisor of the first up to associates is $y$, which misses the second. Thus the polynomial is primitive. It is linear in $x$ over the field $QQ(y)$ and hence irreducible there. The comparison theorem proves the claim.
+ If $g=0$ take quotient zero. Otherwise write $g=f a h_0$ with $a in QQ$ and $h_0$ primitive. Then $f h_0$ is primitive, so integrality of $g$ forces $a in ZZ$. The quotient $a h_0$ lies in $ZZ[x]$. The constant two divides $x$ over $QQ$ with quotient $x/2$, but it fails to divide $x$ over $ZZ$.
]

= Tests for irreducibility

A polynomial of degree four may have no rational root and still split into two quadratics. The example $(x^2+1)(x^2+2)$ has no real root at all. We need tests that can see more than linear factors. Gauss's lemma lets us turn restrictions on integer coefficients into statements over $QQ$.

== The first degree to check

Let $f=a_n x^n+dots+a_1 x+a_0$ have integer coefficients and $a_n!=0$. Suppose $u/v$ in lowest terms, with $v>0$, is a nonzero rational root. Multiplying by $v^n$ gives
$ a_n u^n+a_(n-1)u^(n-1)v+dots+a_0 v^n=0. $
All terms except the first contain $v$. Hence $v ∣ a_n u^n$ and coprimality gives $v ∣ a_n$. Looking from the other end gives $u ∣ a_0$. This is the rational root test. If $a_0=0$, extract $x$ first.

#worked[A cubic with very few candidates][
  A rational root of $x^3-x-1$ would be $1$ or $-1$. Both evaluations give $-1$. Any factorization of a cubic into positive-degree factors must include one of degree one. Thus this cubic is irreducible over $QQ$ and, by primitivity, over $ZZ$.
]

== Preserve the degree while reducing

Let $p$ be a prime integer that does not divide $a_n$. Reduce coefficients modulo $p$ to obtain $overline(f) in FF_p [x]$. If $overline(f)$ is irreducible, then $f$ is irreducible over $QQ$. Indeed a positive-degree factorization over $QQ$ can be brought into $ZZ[x]$ by first removing the content and using Gauss's lemma, then restoring the content to one factor. The leading coefficients multiply to $a_n$, so both degrees survive reduction. That contradicts irreducibility modulo $p$.

#worked[Check both possible splits of a quartic][
  Reduce $f=x^4+x+1$ modulo two. At zero and one we get one, excluding linear factors. A remaining split would use two irreducible monic quadratics. Such a quadratic over $FF_2$ must have constant one to avoid zero as a root. Its middle coefficient must be one to avoid one as a root. This leaves $q=x^2+x+1$.

  Modulo $q$ we have $x^3=1$ from $x^3-1=(x-1)q$. Thus $x^4=x$ and $f$ leaves remainder one. No quadratic split is possible. The polynomial is irreducible modulo two and hence over the rationals.
]

A reduction that factors can be inconclusive. The polynomial $x^2+1$ is irreducible over $QQ$ and becomes $(x+1)^2$ modulo two. Also reducing $(2x+1)(x+1)$ modulo two gives the irreducible linear polynomial $x+1$. The degree drop here breaks the proof.

== A prime that nearly divides everything

Suppose $p$ misses the leading coefficient of $f$ but divides every other coefficient. Then $overline(f)$ is a single monomial. This seems an unhelpful reduction, since a monomial of degree at least two clearly factors. Yet the possible factors are so restricted that a second divisibility check can rule them all out.

#idea[Eisenstein's criterion][
  Let $n>=1$. If a prime $p$ divides $a_0,dots,a_(n-1)$, does not divide $a_n$, and $p^2$ does not divide $a_0$, then $f$ is irreducible over $QQ$.

  A split into positive degrees over $QQ$ would give one over $ZZ$ by Gauss's lemma, restoring any content to one factor. Both degrees survive reduction at $p$. Their reductions multiply to $overline(a_n)x^n$. By unique factorization in $FF_p [x]$ both must be nonzero constants times positive powers of $x$. Hence both original constant terms are multiples of $p$. Their product $a_0$ would be divisible by $p^2$, a contradiction.
]

#plate[
  #image("../art/rings-eisenstein.svg", width: 94%, alt: "Coefficients 1, 5, 10, 10, 5 from highest degree to constant term. The last four are multiples of five and the last is not divisible by twenty-five.")
][For $x^4+5x^3+10x^2+10x+5$ the leading coefficient survives reduction. The constant term has just one factor of five, too few for a split.]

#block(breakable: false)[
== Move a convenient point to zero

Consider $f=x^4+x^3+x^2+x+1$. Its constant term is one. To use Eisenstein, notice that $(x-1)f=x^5-1$ has a special point at $x=1$. Replace $x$ by $x+1$ and expand,
$ x f(x+1)&=(x+1)^5-1 \
 &=x^5+5x^4+10x^3+10x^2+5x. $
Cancelling $x$ yields the polynomial in the diagram. Eisenstein at five proves $f(x+1)$ irreducible. Substitution $x mapsto x+1$ preserves a product and preserves the degree of every nonzero factor. Its inverse is substitution $x mapsto x-1$. Thus the original polynomial is irreducible as well.
]

The shift suggests a method for finding a useful prime. A monic polynomial that becomes $(x-c)^n$ modulo $p$ becomes $x^n$ there after replacing $x$ by $x+c$. We then need only check whether $p^2$ divides the new constant $f(c)$.

#practice[
+ Factor $2x^3-x^2-8x+4$ completely over $QQ$. Use the rational root test to justify a first candidate.
+ Show $x^3+2x+2$ is irreducible over $QQ$ in two ways.
+ Prove $x^4+1$ is irreducible over $QQ$ after a translation. Explain the reduction at two before translating.
+ Determine whether $x^4+2x^2+4$ is irreducible over $QQ$. Compare with a difference of squares over $RR$, then test the possible rational quadratic factors.
+ Show $3x^4+6x^2+9x+6$ is irreducible over $QQ$ by first extracting content and then choosing a prime. Is it irreducible in $ZZ[x]$?
+ Prove $1+x+dots+x^(p-1)$ is irreducible over $QQ$ for every prime $p$. Explain why the same statement for a composite exponent $n=a b$ with $a,b>1$ fails.
][
+ A numerator dividing four and denominator dividing two permit $1/2$. Its evaluation is $1/4-1/4-4+4=0$. Group the first two and last two terms to obtain $(2x-1)(x^2-4)=(2x-1)(x-2)(x+2)$. All factors are linear.
+ Eisenstein at two applies since two divides every nonleading coefficient and four misses the constant. Alternatively the only rational root candidates are $1,-1,2,-2$, giving $5,-1,14,-10$. With no linear factor the cubic is irreducible.
+ Substitute $x+1$ to get $x^4+4x^3+6x^2+4x+2$. Eisenstein at two applies because four misses two. Undoing the shift proves irreducibility. Before the shift the reduction is $(x+1)^4$ in characteristic two, explaining the choice of translation.
+ The constant four is divisible by $2^2$. Indeed $x^4+2x^2+4=(x^2+2)^2-(sqrt(2)x)^2$ gives a split over $RR$ only. To decide the rational question, suppose there are two monic quadratic factors in $ZZ[x]$, necessarily of the form $(x^2+a x+b)(x^2-a x+c)$. Then $b c=4$, $a(c-b)=0$ and $b+c-a^2=2$. If $a=0$ the integers would have sum two and product four, impossible. If $b=c$, then $b=plus.minus 2$ and $a^2=2b-2$ is two or $-6$, impossible. There is no real root either. Monic rational factors would have integer coefficients by Lesson 13, so the polynomial is irreducible over $QQ$.
+ After removing three the primitive part is $x^4+2x^2+3x+2$. Modulo three this becomes $x^4-x^2-1$. At $0,1,-1$ the value is $-1$, so no linear factor occurs. A monic quadratic split would be $(x^2+a x+b)(x^2-a x+c)$ with $b c=-1$ and $a(c-b)=0$. Here $b,c$ are one and minus one in some order, forcing $a=0$. Then $b+c=0$ gives the wrong quadratic coefficient. The reduction proves irreducibility over $QQ$. Over $ZZ$ the content three already gives a nontrivial factorization.
+ Let $f$ be the indicated polynomial. Then $x f(x+1)=(x+1)^p-1$. Every intermediate binomial coefficient is divisible by $p$ because the numerator contains $p$ and the denominator factorials contain none. After cancelling $x$ the constant term is $p$ and the leading term is monic, so Eisenstein applies. For composite $n$, grouping into $b$ blocks of length $a$ yields $(1+x+dots+x^(a-1))(1+x^a+dots+x^((b-1)a))$, two positive-degree factors.
]

= How many generators are enough?

Suppose an ideal of $QQ[x,y]$ contains $x^3 y$. It then contains every monomial $x^i y^j$ with $i>=3$ and $j>=1$. On an exponent grid, marking one point forces us to shade an entire upper-right corner. How many independent corners could a single ideal require?

#plate[
  #image("../art/rings-staircase.svg", width: 85%, alt: "Columns give the exponent of x and rows the exponent of y. Shading starts at x exponent 5 in row 0, 3 in rows 1 and 2, 2 in row 3, and 0 from row 4 onward.")
][The exponents of $x$ run right and those of $y$ run upward. The four corners mark the generators $x^5,x^3 y,x^2 y^3,y^4$. Shading continues beyond the window.]

For an ideal generated by monomials, a monomial belongs exactly when one of the generators divides it. Indeed every monomial in an expanded sum of multiples comes from such a multiple. Cancellation can remove terms, but it cannot introduce a new exponent. In two variables, after the first nonempty row, the smallest shaded column can only decrease or stay fixed as we go upward. It is a nonnegative integer, so it decreases just finitely many times. Those changes and the first shaded cell describe finitely many generators.

What if the generators have many terms? Cancelling leading terms can expose lower terms. We need a method that keeps track of exactly which coefficients we can cancel at each degree.

#block(breakable: false)[
== Three versions of finiteness

Call $R$ *Noetherian* if every ideal has a finite generating set. A PID is Noetherian, as is any finite ring. The following conditions are equivalent to this definition.

+ Every ascending chain of ideals eventually stabilizes.
+ Every nonempty collection of ideals has a member maximal under inclusion within that collection.
]

To see the first condition, take the union of a chain as in Lesson 11. The union is an ideal. Its finite list of generators lies in one sufficiently late ideal, so the chain stabilizes there. The first condition implies the second, since otherwise starting at any member and repeatedly choosing a strictly larger member builds a chain that never stabilizes. Finally apply the second condition to the finitely generated ideals contained in a given ideal $I$, including $(0)$. If a maximal member $J$ misses $a in I$, adjoining $a$ produces a larger finitely generated member. Therefore $J=I$.

Here maximal within a collection does not require being largest. There can be incomparable maximal members. Also a descending chain need not end. In $ZZ$ the ideals $(2),(4),(8),dots$ decrease strictly forever.

== A chain of coefficient ideals

#idea[Hilbert's basis theorem][
  If $R$ is Noetherian, so is $R[x]$. Consequently, over a field or over the integers, every ideal in finitely many polynomial variables has a finite generating set.
]

Fix an ideal $I$ in $R[x]$. For each $n>=0$, let $C_n$ be the set of coefficients of $x^n$ occurring in members of $I$ with no terms of degree greater than $n$. Include zero, supplied by the zero polynomial. These coefficients form an ideal in $R$. Subtracting two such polynomials and multiplying one by an element of $R$ preserve the degree bound and produce the corresponding coefficient operations.

Multiplication by $x$ moves the coefficient one step to the right, proving $C_n subset.eq C_(n+1)$. Hence for some $N$ we have
$ C_0 subset.eq C_1 subset.eq dots subset.eq C_N = C_(N+1)=dots. $
For each $n=0,dots,N$ choose finitely many nonzero generators of $C_n$, choosing none for the zero ideal. For each chosen generator take one polynomial of $I$ realizing it at degree $n$ with no higher terms. We have a finite list of polynomials in $I$.

#block(breakable: false)[
== Cancel from the top

Take nonzero $f in I$ of degree $d$ and put $n=min(d,N)$. Its leading coefficient belongs to $C_d=C_n$. Express this coefficient as an $R$-linear combination of the chosen generators at level $n$. Take the same combination of the corresponding polynomials and multiply it by $x^(d-n)$. Subtract from $f$. The difference belongs to $I$ and either vanishes or has smaller degree.
]

Repeat on the difference. The nonnegative degrees decrease, so after finitely many steps the remainder is zero. Adding the subtracted expressions proves that our list generates $I$. This proves the theorem. Iterating one variable at a time proves its consequence.

#worked[Read a chain from the grid][
  Regard the opening ideal as an ideal of $QQ[x][y]$ and use degree in $y$. The coefficient ideals in $QQ[x]$ are
  $ (x^5), quad (x^3), quad (x^3), quad (x^2), quad (1), quad (1), dots. $
  The chain stabilizes at row four. At row two we can reuse $y$ times the row-one generator instead of taking a fresh polynomial. The theorem supplies a finite generating set, which may contain redundant members.
]

#practice[
+ Count the unshaded monomials in the opening diagram, including any that could occur outside the window. If the coefficient field is changed to $FF_2$, how many elements does the quotient have?
+ Find the coefficient ideals $C_n$ in $ZZ$ for $I=(12,6x,4x^2,x^4)$ in $ZZ[x]$. Give one member of $I$ with leading coefficient two in degree two.
+ Suppose $I$ is a finitely generated ideal and $I=(S)$ for some possibly infinite set $S$. Prove that a finite subset of $S$ already generates $I$.
+ Prove that every quotient of a Noetherian ring is Noetherian. Give an example of an infinite Noetherian ring with zero divisors.
+ Let $R=F[x_1,x_2,dots]$ consist of polynomials each involving just finitely many of the displayed variables. Prove that $R$ is not Noetherian.
+ In a Noetherian domain prove that every nonzero nonunit factors into irreducibles. Find a Noetherian domain where such factorization fails to be unique.
][
+ There are $5+3+3+2=13$ unshaded monomials. Every later row is fully shaded and every column from five on is fully shaded. The unshaded terms can be chosen independently and give unique representatives because a nonzero combination of them cannot belong to the monomial ideal. Over $FF_2$ this gives $2^13=8192$ classes.
+ At each degree the possible coefficients are generated by the coefficients of all listed monomials of no higher degree, by multiplying them by powers of $x$. Thus the ideals are $(12),(6),(2),(2),(1),dots$. In particular $6x dot x-4x^2=2x^2$ is in $I$.
+ Express each of a finite generating list for $I$ as a finite sum of multiples of elements of $S$. The union of the finitely many finite sets used is finite. Its ideal contains every generator of $I$ and is contained in $I$, so equality holds.
+ Any ascending chain in $R\/I$ pulls back to an ascending chain of ideals of $R$ containing $I$. The latter chain stabilizes, and surjectivity gives stabilization in the quotient. For example $ZZ[x]\/(x^2)$ is infinite since the integer constants remain distinct. The nonzero class of $x$ has square zero.
+ The chain $(x_1) subset.eq (x_1,x_2) subset.eq dots$ increases strictly. Sending the first $n$ variables to zero and leaving all others unchanged kills the first $n$ generators but preserves the nonzero $x_(n+1)$. Hence $x_(n+1)$ is outside the earlier ideal. The chain condition fails.
+ The existence argument of Lesson 11 needs only stabilization of ascending chains of principal ideals, which follows here. For failure of uniqueness use $ZZ[w]$ with $w=i sqrt(5)$. It is the image of $ZZ[x]$ under evaluation at $w$, hence a quotient of a Noetherian ring. Lesson 11 gives two distinct irreducible factorizations of six there.
]

= Radicals and repeated factors

When two elements have the same square, can we always recover them up to sign? In the ring $QQ[x]\/(x^2)$ the classes of zero and $x$ have the same square, although neither is the negative of the other. Passing to the ordinary value at zero loses the whole linear term. We can measure exactly which elements disappear under some power.

== Elements that vanish after a power

An element $a$ is *nilpotent* if $a^n=0$ for some positive integer $n$. A ring is *reduced* if zero is its only nilpotent element. Every domain is reduced by cancellation. The ring $QQ times QQ$ is reduced as well since a power vanishes only if it vanishes in both coordinates, although this product has zero divisors.

For an ideal $I$ define its *radical*
$ sqrt(I)=lr({a in R ∣ a^n in I " for some integer " n>=1}). $
The radical of $(0)$ is the *nilradical* of $R$. The nilpotents in $R\/I$ are exactly the classes of $sqrt(I)$ because $[a]^n=[a^n]$.

#worked[Why a radical is an ideal][
  Suppose $a^m,b^n in I$. In the expansion of $(a-b)^(m+n-1)$ each term contains either at least $m$ copies of $a$ or at least $n$ copies of $b$. Otherwise it would use at most $m+n-2$ factors. Hence every term belongs to $I$ and $a-b in sqrt(I)$. For $r in R$, $(r a)^m=r^m a^m in I$. Together with $0 in sqrt(I)$ this proves the ideal conditions. The binomial argument uses commutativity.
]

We have $I subset.eq sqrt(I)$ and $sqrt(sqrt(I))=sqrt(I)$, the latter because $(a^m)^n=a^(m n)$. An ideal equal to its radical is called *radical*. Thus $R\/I$ is reduced exactly when $I$ is radical. In particular $R\/sqrt(I)$ is always reduced.

== Remove multiplicities

In a UFD let $f$ be a nonzero nonunit, with distinct nonassociate primes $p_1,dots,p_r$ occurring to positive exponents $e_1,dots,e_r$. A power of $a$ is divisible by $f$ precisely when every $p_i$ divides $a$. Indeed necessity follows by primality, and for sufficiency take a power at least as large as all the exponents. Thus
$ sqrt((f))=(p_1 dots p_r). $
In the integers $sqrt((72))=(6)$ since $72=2^3 dot 3^2$. The nonzero class of six modulo 72 has square 36 and cube zero.

#plate[
  #image("../art/rings-radical.svg", width: 94%, alt: "A class splits into a + bx modulo x² and c + dt + et² modulo (x − 1)³. Removing the higher terms leaves the values a and c.")
][For the class of $g$, put $t=x-1$. Keeping the two constant coefficients gives $g(0)$ and $g(1)$. The discarded pair $(b x,d t+e t^2)$ has cube zero.]

#worked[The arithmetic behind the two evaluations][
  Take $f=x^2(x-1)^3$ in $QQ[x]$. Its two prime powers are coprime. The Chinese remainder theorem gives one component with $x^2=0$ and one with $t^3=0$ for $t=x-1$. In these components write a class as $(a+b x,c+d t+e t^2)$.

  A nilpotent must have $a=c=0$ by evaluation in the field $QQ$. Conversely any class with those two constants zero has cube zero. Thus reducing the quotient by its nilradical leaves $QQ times QQ$, with the map $[g] mapsto (g(0),g(1))$. Every pair occurs because $a+(c-a)x$ has those values.
]

== Detect the radical with prime ideals

Every prime ideal containing $I$ also contains $sqrt(I)$. Indeed if $a^n$ belongs to a prime, repeated use of primality puts $a$ there. For a converse we give a proof in a Noetherian ring.

Suppose $a$ lies outside $sqrt(I)$. Seek a prime ideal containing $I$ but omitting $a$. To be prime it must also omit all powers of $a$. The set $S=lr({1,a,a^2,dots})$ is disjoint from $I$. Among all ideals containing $I$ and disjoint from $S$, choose one maximal by inclusion, $P$, using Lesson 15. Since it omits one, it is proper.

#block(breakable: false)[
If $u,v$ both lie outside $P$, the strictly larger ideals $P+(u)$ and $P+(v)$ each meet $S$. Thus for some $s,t in P$ and $r,w in R$,
$ a^m=s+r u, quad a^n=t+w v. $
Multiplying gives $a^(m+n)=s t+s w v+t r u+r w u v$. The first three terms lie in $P$. If $u v$ also lay there, a member of $S$ would belong to $P$. Hence $u v$ lies outside $P$, proving primality.
]

We have separated each element outside $sqrt(I)$ from $I$ by a prime. Consequently the radical is the intersection of all prime ideals containing $I$. For $I=R$ the intersection of the empty collection of subsets of $R$ is understood to be $R$.

#idea[Reading a power condition as a family of tests][
  In a Noetherian ring $a^n in I$ for some $n>=1$ exactly when $a$ maps to zero in every quotient domain $R\/P$ with $P$ prime and $I subset.eq P$. For $I=(0)$ this identifies the nilradical as the intersection of all prime ideals.
]

#practice[
+ Determine all nilpotents of $ZZ\/60 ZZ$. Give a common exponent that kills them.
+ Prove $sqrt(I J)=sqrt(I ∩ J)=sqrt(I) ∩ sqrt(J)$ for any two ideals.
+ In $QQ[x,y]$, show $sqrt((x^2,y^3))=(x,y)$. Give one exponent working for every member of $(x,y)$ and show that three does not work.
+ Prove that if $u$ is nilpotent then $1-u$ is a unit. Deduce that a sum of a unit and a nilpotent is a unit.
+ Find all prime ideals in $QQ[x]$ containing $(x^2(x-1)^3)$ and identify their intersection without using the general intersection theorem.
+ In a Noetherian commutative ring show that some power of the nilradical ideal is the zero ideal. Explain why knowing an exponent separately for each element needs a further argument here.
][
+ The distinct primes dividing sixty are two, three and five, so the radical of $(60)$ is $(30)$. Modulo sixty the nilpotents are zero and thirty. Both squares are zero since $30^2=15 dot 60$.
+ The inclusions $I J subset.eq I ∩ J$ and $I ∩ J subset.eq I,J$ yield one direction by monotonicity of the radical. If $a^m in I$ and $a^n in J$, then $a^(m+n)=a^m a^n in I J$, proving the opposite containment.
+ Both $x$ and $y$ lie in the radical, giving one inclusion. The ideal $(x,y)$ is prime since its quotient is $QQ$, so it contains the radical. Every fourth power of an element $x f+y g$ contains only terms divisible by $x^2$ or $y^3$. The cube of $x+y$ includes $3x y^2$, outside the monomial ideal, so three fails.
+ If $u^n=0$, then $(1-u)(1+u+dots+u^(n-1))=1-u^n=1$. For a unit $v$ write $v+u=v(1-(-v^(-1)u))$. The new element $-v^(-1)u$ is nilpotent by commutativity, so both factors are units.
+ A prime containing the product contains $x$ or $x-1$. Both generated ideals are maximal since evaluation gives a field quotient, leaving precisely $(x)$ and $(x-1)$. They are comaximal by subtraction, so their intersection is their product $(x(x-1))$.
+ Choose finitely many generators $a_1,dots,a_r$ of the nilradical with $a_i^(n_i)=0$. Any product of $1+sum_i (n_i-1)$ generators uses some $a_i$ at least $n_i$ times and vanishes. Expanding arbitrary products of that many ideal elements shows the ideal power vanishes. Individual nilpotence alone initially controls repeated products of one element, whereas the ideal power includes mixed products.
]

= Primary decomposition

A square-free polynomial in one variable gives an intersection of distinct prime ideals. With repeated factors one can keep their powers and take the intersection again. For example $(72)=(8) ∩ (9)$ in the integers. How can we make such a decomposition in a ring where some ideals need several generators?

== Keep the effect of a repeated factor

A proper ideal $Q$ is *primary* if
$ a b in Q, quad a in.not Q quad => quad b^n in Q " for some " n>=1. $
Equivalently, every zero divisor in $R\/Q$ is nilpotent. A prime is primary with $n=1$. In $ZZ$ the ideal $(8)$ is primary. If $8 ∣ a b$ but $8$ does not divide $a$, then $b$ must be even, so $8 ∣ b^3$. This ideal is not prime since $2 dot 4 in (8)$.

If $Q$ is primary, $P=sqrt(Q)$ is prime. Indeed if $a b in P$ and $a in.not P$, then $a^m b^m in Q$ for some $m$ while $a^m in.not Q$. Some power of $b^m$ lies in $Q$, giving $b in P$. We call $Q$ *$P$-primary*.

#plate[
  #image("../art/rings-primary.svg", width: 96%, alt: "Three exponent grids. The first shades all columns except zero. The second omits only 1 and x. Their intersection shades columns from one onward except x.")
][Intersecting the monomial ideals $(x)$ and $(x^2,y)$ leaves $(x^2,x y)$. Each grid starts at the constant monomial in its lower left. The arrows show increasing exponents.]

#worked[One prime lies inside another][
  In $F[x,y]$ over a field, $(x)$ is prime by the quotient $F[y]$. The quotient by $(x^2,y)$ consists of $a+b x$ with $x^2=0$. If $a!=0$ the inverse is $1/a-(b/a^2)x$. If $a=0$ the element is nilpotent. Thus the ideal is primary with radical $(x,y)$.

  The intersection in the diagram is a primary decomposition of $I=(x^2,x y)$. A polynomial in both ideals can contain only monomials in both shaded regions. The full intersection has radical $(x)$ because $x^2 in I subset.eq (x)$. Yet $I$ itself is not primary. We have $x y in I$, $x in.not I$, and no power of $y$ lies in $I$.
]

== Split ideals that admit a split

Call a proper ideal *irreducible as an ideal* if it cannot be expressed as the intersection of two strictly larger ideals. This definition concerns intersections, independently of factorization of elements.

In a Noetherian ring every proper ideal is a finite intersection of irreducible ideals. Otherwise take a maximal counterexample using the ascending chain condition. It cannot itself be irreducible. In a split into two strictly larger ideals neither can be the whole ring, since that would leave the other ideal equal to the original one. Each has a finite decomposition by maximality of the counterexample. Joining them contradicts the choice of the counterexample.

#idea[An irreducible ideal is primary in a Noetherian ring][
  Pass to $A=R\/Q$ for an irreducible ideal $Q$. This quotient is Noetherian. The zero ideal of $A$ is irreducible since ideals correspond to those above $Q$, preserving intersections.

  Suppose $u v=0$ in $A$ with $u!=0$. The ideals $Ann(v^k)=lr({r in A ∣ r v^k=0})$ increase with $k$, so choose $n>=1$ with $Ann(v^n)=Ann(v^(n+1))$. If $z in (u) ∩ (v^n)$, write $z=s u=t v^n$. Then $0=v z=t v^(n+1)$. Stabilization gives $t v^n=0$, so $z=0$.

  Thus $(0)=(u) ∩ (v^n)$. Since $(u)!=(0)$, irreducibility forces $(v^n)=(0)$. Hence $v$ is nilpotent, proving that $Q$ is primary.
]

Together these arguments prove that every proper ideal of a Noetherian ring is a finite intersection of primary ideals. This is the primary decomposition theorem.

== What survives a different decomposition?

The intersection of a nonempty finite family of $P$-primary ideals is $P$-primary. Its radical is $P$ by Lesson 16. If $a b$ belongs to all components but $a$ misses one, the primary property in that component puts $b$ in $P$, as required. Thus we may combine components with the same radical and remove any redundant components.

For an element $a$, write $(I:a)=lr({r in R ∣ r a in I})$, an ideal called an *ideal quotient*. For $Q$ primary, $(Q:a)=R$ if $a in Q$. Otherwise
$ Q subset.eq (Q:a) subset.eq sqrt(Q), $
where the second inclusion follows by applying the primary property to $r a$. Consequently $sqrt((Q:a))=sqrt(Q)$ in this case.

#block(breakable: false)[
Suppose $I=Q_1 ∩ dots ∩ Q_r$ with pairwise distinct radicals $P_i$ and no redundant component. Taking ideal quotients distributes over intersections by definition. Thus $sqrt((I:a))$ is the intersection of those $P_i$ for which $a in.not Q_i$. For every $i$, irredundancy gives a witness $a$ belonging to every other component and missing $Q_i$. Then $sqrt((I:a))=P_i$.
]

#block(breakable: false)[
Conversely if an intersection of finitely many primes is itself prime, it equals one of them. Otherwise choose from each prime an element outside the intersection. Their product lies in the intersection, contradicting primality. Therefore the prime ideals of the form $sqrt((I:a))$ are exactly the radicals in any such decomposition. This list is determined by $I$ even when the primary components can vary.
]

#practice[
+ Give a primary decomposition of $(180)$ in $ZZ$ with distinct radicals. Prove the components are primary.
+ For $I=(x^2,x y)$ compute $(I:x)$ and $(I:y)$ and identify their radicals.
+ Show $(x^2,x y,y^2)$ in $F[x,y]$ is primary and gives a second decomposition of $I$ when intersected with $(x)$. Check that neither component is redundant.
+ If $Q$ is primary and $a in.not Q$, prove that $(Q:a)$ is primary.
+ Prove that a proper ideal having a maximal radical is primary. Use the fact that an element outside every maximal ideal is a unit in a Noetherian ring, and assume the ring is Noetherian.
+ In $A=F[x,y]\/(x^2,x y,y^2)$ prove that zero is primary but reducible as an ideal. Identify two ideals exhibiting the split.
][
+ Factor $180=4 dot 9 dot 5$. Pairwise coprimality gives $(180)=(4) ∩ (9) ∩ (5)$ with radicals $(2),(3),(5)$. For a prime power $p^k$ dividing $a b$ but not $a$, primality forces $p ∣ b$ by counting factors, so $p^k ∣ b^k$. This proves each primary condition.
+ A polynomial times $x$ lies in $I$ exactly when it has zero constant term before multiplication. Thus $(I:x)=(x,y)$. Multiplying by $y$ lands in $I$ exactly for polynomials divisible by $x$, so $(I:y)=(x)$. Both are prime and equal to their radicals.
+ In the quotient each class is $a+b x+c y$ with $(b x+c y)^2=0$. It is invertible for $a!=0$ by the geometric sum and nilpotent otherwise. This proves the primary property. Intersecting with $(x)$ keeps all terms divisible by $x$ of total degree at least two, giving $I$. The component $(x)$ contains $x$ outside $I$ and the other contains $y^2$ outside $I$. The second component differs from $(x^2,y)$ since it misses $y$.
+ It is proper since $1$ would imply $a in Q$. If $u v in (Q:a)$ but $u in.not (Q:a)$, then $(u a)v in Q$ and $u a in.not Q$. Thus some $v^n in Q subset.eq (Q:a)$. This is the required implication.
+ In $R\/I$ every maximal ideal contains the nilradical $sqrt(I)\/I$, which is itself maximal by hypothesis. It is therefore the unique maximal ideal. Every nonunit lies in a maximal ideal since its proper principal ideal lies in a maximal proper one by the chain condition. Thus all nonunits in the quotient are nilpotent, in particular all zero divisors.
+ As in the third solution, each element with nonzero constant is a unit and each remaining element has square zero. Thus zero is primary. The ideals generated by the classes of $x$ and $y$ consist of the separate scalar multiples of these two nonzero classes. Their intersection is zero by uniqueness of the linear representative, exhibiting a split.
]

= Arithmetic to every finite precision

To invert $1-x$ modulo $x^4$, multiply it by $1+x+x^2+x^3$. The product is $1-x^4$, which is one at this precision. If we want the same calculation modulo $x^5$, add $x^4$ to the inverse. The earlier coefficients still work. Can a single object store all these compatible answers?

== Define a ring of sequences

A *formal power series* over a commutative ring $R$ is a sequence $a_0,a_1,dots$ of elements of $R$, written $f=sum_(n>=0) a_n x^n$. Equality means equality at every coefficient. The symbol $x$ is an indeterminate. We never need to evaluate it at a real number or decide whether a numerical series converges.

In the ring $R[[x]]$ add coefficient by coefficient. Multiply by the polynomial rule
$ (f g)_n=sum_(i=0)^n a_i b_(n-i) $
for $g=sum_(j>=0) b_j x^j$, where the subscript denotes the coefficient of that degree. Each coefficient uses only a finite sum. Associativity follows because either grouping of three factors has coefficient $sum_(i+j+k=n) a_i b_j c_k$, summed over nonnegative indices. Distributivity and commutativity follow from the corresponding finite sums. The identity has constant one and every higher coefficient zero. Polynomials are the series with only finitely many nonzero terms.

#idea[The first coefficient decides invertibility][
  If $f g=1$, then $a_0 b_0=1$ so $a_0$ must be a unit. Conversely set $b_0=a_0^(-1)$. In degree $n>=1$ the product must have coefficient zero. The new unknown occurs only in the term $a_0 b_n$. Therefore define
  $ b_n=-a_0^(-1)sum_(i=1)^n a_i b_(n-i). $
  Each step uses only earlier coefficients of $g$. This constructs every coefficient of a unique inverse. For example $1-x$ now has inverse $1+x+x^2+dots$.
]

== A recurrence stored in a fraction

#worked[Count strings of short and long tiles][
  Tile a row of $n$ unit cells using pieces of lengths one and two. Let $b_n$ count the arrangements. There is one empty arrangement and one arrangement for a single cell. For $n>=2$ separate the rows by their last piece. Removing it leaves an arrangement of length $n-1$ or $n-2$, so $b_n=b_(n-1)+b_(n-2)$.

  Multiply $g=sum_(n>=0)b_n x^n$ by $1-x-x^2$. The constant is one, the linear coefficient $b_1-b_0$ is zero, and every later coefficient vanishes by the recurrence. Hence $g=(1-x-x^2)^(-1)$ in $ZZ[[x]]$. The numbers $1,1,2,3,5,8,dots$ appear successively by the inverse rule.
]

#plate[
  #image("../art/rings-truncation.svg", width: 89%, alt: "Four successive remainders of the reciprocal of 1 − x − x². Starting with terms 1 and x, each lower row adds one further term, 2x², then 3x³, then 5x⁴.")
][Add the entries of a row to read its polynomial. Each upward arrow drops the final term, preserving the answer at lower precision.]

== Recover the series from its remainders

For $n>=1$ let $A_n=R[x]\/(x^n)$. Truncating a series after degree $n-1$ gives a surjective homomorphism to $A_n$. Higher coefficients cannot influence the first $n$ coefficients of a sum or product. Its kernel consists of series divisible by $x^n$, since a series with its first $n$ coefficients zero can be shifted down by $n$ places. Thus $R[[x]]\/(x^n) ≅ A_n$.

A family $f_n in A_n$ is *compatible* if reducing $f_(n+1)$ modulo $x^n$ gives $f_n$ for every $n$. Each series gives a compatible family. Conversely a compatible family determines a series. To find the coefficient at degree $j$, read it in the unique polynomial representative of degree below $j+1$ for $f_(j+1)$, allowing the zero representative. All later remainders agree. This recovers the whole family and proves uniqueness.

With componentwise operations the ring of compatible families is called the *inverse limit* of these quotient rings. This description of $R[[x]]$ is the completion of $R[x]$ with respect to powers of $(x)$.

== Every ideal when the coefficients form a field

Let $F$ be a field. For nonzero $f in F[[x]]$ write $v(f)$ for the smallest index with nonzero coefficient. Then $f=x^(v(f))u$ with $u$ a unit by the first-coefficient test. For nonzero $f,g$ the first nonzero product coefficient occurs in degree $v(f)+v(g)$, since the product of the two first nonzero coefficients is nonzero. Thus $F[[x]]$ is a domain and $v(f g)=v(f)+v(g)$.

#block(breakable: false)[
Take a nonzero ideal $I$. Choose $f in I$ with smallest possible $v(f)=d$. Since its unit factor can be removed, $x^d in I$. Every member of $I$ is divisible by $x^d$ by minimality, so $I=(x^d)$. The nonunits form the unique maximal ideal $(x)$. This is an example of a *discrete valuation ring*, a local PID that is not a field. Here the valuation $v$ simply counts initial zero coefficients.
]

#practice[
+ In $QQ[[x]]$ compute the inverse of $2+x$ through degree three. Check your answer by multiplication modulo $x^4$.
+ Decide whether $2+x$ is invertible over $ZZ[[x]]$ and over $(ZZ\/5 ZZ)[[x]]$. In the latter ring find the first three coefficients.
+ Count tilings of a six-cell row with pieces of lengths one and two. Find the series for tilings with pieces of lengths two and three, including the empty row.
+ In $F[[x]]$ let $f=x^3+x^5$ and $g=x^5-x^6$. Determine $(f)+(g)$, $(f) ∩ (g)$ and $(f g)$.
+ Prove that $v(f+g)>=min(v(f),v(g))$ for nonzero series over a field with nonzero sum. When must equality hold? Give a strict example.
+ Explain why substituting a series $h$ with zero constant term into an arbitrary formal series $sum_(n>=0)a_n x^n$ is well defined. Give an example where substituting one would require an undefined operation in $ZZ$.
][
+ Use $b_0=1/2$ and $b_n=-b_(n-1)/2$. This gives $1/2-x/4+x^2/8-x^3/16$. Multiplication by $2+x$ yields $1-x^4/16$, congruent to one modulo $x^4$.
+ Two is a nonunit in $ZZ$, so the integer series has no inverse. Modulo five the inverse of two is three. Start with $b_0=3$ and multiply each coefficient by $-3$ to obtain $b_1=1,b_2=2$ modulo five.
+ The counts from length zero to six are $1,1,2,3,5,8,13$, giving thirteen tilings. For lengths two and three, use counts zero at negative lengths, one at zero and $c_n=c_(n-2)+c_(n-3)$ for $n>=1$ by the last piece. Thus multiplication by $1-x^2-x^3$ leaves one, so the series is $(1-x^2-x^3)^(-1)$.
+ The unit factors $1+x^2$ and $1-x$ leave $(f)=(x^3)$ and $(g)=(x^5)$. The larger ideal is their sum, $(x^3)$, and the smaller is their intersection, $(x^5)$. The product is $(x^8)$ since orders add.
+ Below the smaller index all coefficients vanish. Equality holds if the indices differ or if they agree and the initial coefficients do not cancel. For $f=x$ and $g=-x+x^3$, both orders are one but $f+g=x^3$ has order three.
+ Since $h$ is divisible by $x$, its $n$th power is divisible by $x^n$. The coefficient of degree $j$ in the substituted expression uses only $n<=j$, hence is a finite sum. Substituting one into $1+x+x^2+dots$ would require adding infinitely many ones in the integers, an operation the ring does not provide.
]

= Modules and the effect of scalars

Take the integer grid and identify points differing by a horizontal move of three or any multiple of that move. Vector addition still works. Multiplication by an integer still works. Yet a nonzero horizontal step now becomes zero when multiplied by three. What part of coordinate arithmetic survives?

#plate[
  #image("../art/rings-module.svg", width: 95%, alt: "Four rows of integer points with horizontal coordinate from −3 to 3. Each row maps to three points labeled by residue modulo three while the vertical coordinate stays unchanged.")
][In each row equal colors mark equal classes. The new first coordinate records a remainder and the second remains an unrestricted integer.]

== Scalars from a ring

For a commutative ring $R$, an *$R$-module* is an abelian group $M$ under addition, equipped with a scalar multiplication $R times M -> M$, written $(r,m) mapsto r m$. The rules for $r,s in R$ and $m,n in M$ are
$ r(m+n)&=r m+r n, & (r+s)m&=r m+s m, \
 (r s)m&=r(s m), & 1m&=m. $
Here an abelian group means addition is associative and commutative with a zero and additive inverses. The same subtraction proofs as for a ring give $0m=0$, $r 0=0$, and $(-1)m=-m$.

Examples include $R^n$ with componentwise operations, every ideal of $R$, and $R\/I$ with $r[a]=[r a]$. The last rule is well defined by absorption in $I$. A module over a field is called a vector space. A $ZZ$-module is precisely an abelian group. Indeed positive integers must act by repeated addition by distributivity and $1m=m$, and zero and negatives are then forced. These rules work in every abelian group.

== Linear maps and quotients

A *submodule* is an additive subgroup closed under scalars. A map $f:M -> N$ is *linear* over $R$ if it preserves sums and $f(r m)=r f(m)$. The kernel $ker f=lr({m ∣ f(m)=0})$ and the image $f(M)$ are submodules by these identities.

Given a submodule $L$ of $M$, put $m$ and $n$ in the same class when $m-n in L$. The quotient $M\/L$ has operations $[m]+[n]=[m+n]$ and $r[m]=[r m]$. Differences of representatives stay in $L$ under both operations. The module identities follow by applying the class map to the corresponding identities in $M$.

#idea[The module isomorphism theorem][
  For a linear map $f:M -> N$ the map
  $ M\/ker f -> f(M), quad [m] mapsto f(m) $
  is a linear bijection, called an isomorphism. Indeed $f(m)=f(n)$ exactly when $m-n in ker f$, proving independence of representatives and injectivity. Surjectivity holds by the definition of image, and the operation rules give linearity.
]

The *direct sum* $M ⊕ N$ of two modules consists of ordered pairs with componentwise operations. In the opening picture $f:ZZ^2 -> (ZZ\/3 ZZ) ⊕ ZZ$ sends $(u,v)$ to $([u],v)$. It is linear and onto, with kernel the multiples of $(3,0)$. This proves the claimed description of the quotient.

== Generators, bases and torsion

The span of a set of module elements is the set of finite sums of scalar multiples. It is a submodule by distributivity. A family generates $M$ if its span is $M$. It is a *basis* if in addition the expression of each element as a finite linear combination is unique, counting any omitted coefficients as zero. A module with a basis is *free*. For instance $R^n$ is free with its usual coordinate vectors, each having a single one.

A module generated by one element $m$ is *cyclic*. The map $R -> M$ sending $r$ to $r m$ has kernel the *annihilator* $Ann(m)=lr({r ∣ r m=0})$, an ideal of $R$. Thus $R m ≅ R\/Ann(m)$. Over a domain an element killed by some nonzero scalar is a *torsion element*. A free module over a domain has no nonzero torsion. Expand the element in a basis. Multiplying all its coefficients by a nonzero scalar can make them all zero only if they were zero already.

#block(breakable: false)[
#worked[One generator, two coordinates][
  On the vector space $F^2$ over a field, let $T(a,b)=(b,a)$. Give $F^2$ the structure of an $F[x]$-module by letting $x$ act as $T$ and $sum_i c_i x^i$ act as $sum_i c_i T^i$, with $T^0$ the identity. Composition satisfies $T^i T^j=T^(i+j)$, so the polynomial multiplication rule gives the scalar law.

  The element $e=(1,0)$ generates this module since $x e=(0,1)$. The polynomial $x^2-1$ kills $e$. Divide any polynomial by $x^2-1$. Its remainder $a+b x$ sends $e$ to $(a,b)$, which vanishes only for the zero remainder. Hence $Ann(e)=(x^2-1)$ and the module is isomorphic to $F[x]\/(x^2-1)$. As a vector space over $F$ it is free of dimension two. As a module over $F[x]$ it has nonzero torsion.
]
]

#practice[
+ Determine all torsion elements of the opening quotient as a $ZZ$-module. Which integer scalars annihilate the entire module?
+ Prove that torsion elements of a module over a domain form a submodule. Why does the proof use the domain assumption?
+ Classify all $ZZ$-linear maps $ZZ\/6 ZZ -> ZZ\/9 ZZ$ by the possible images of $[1]$. How many are injective?
+ Over $ZZ$ show that $2ZZ$ is free on the element two. Why is the quotient $ZZ\/2 ZZ$ not free?
+ Let $T(a,b)=(b,0)$ on $F^2$. Use the polynomial action from the worked example. Find a cyclic generator and its annihilator.
+ Let $M$ be an $R$-module killed by every element of an ideal $I$. Prove that $[r]m=r m$ makes it an $R\/I$-module. Apply this to an abelian group where $p m=0$ for every $m$ and a fixed prime $p$.
][
+ A nonzero integer cannot kill a nonzero second coordinate. Every element $([u],0)$ is killed by three, so these form the torsion part. A scalar annihilating the whole module must kill $([0],1)$, forcing it to be zero.
+ If $r m=0$ and $s n=0$ with $r,s!=0$, then $r s(m-n)=0$ and $r s!=0$ in a domain. Also $r(t m)=0$ for every scalar $t$. Zero is killed by one. Over a ring with zero divisors the candidate $r s$ could be zero, which would prove no torsion claim.
+ A linear map sends $[k]$ to $k y$ where $y$ is the image of $[1]$. This is well defined exactly when $6y=0$ modulo nine. Thus $y$ is $[0],[3]$ or $[6]$. All three maps kill the nonzero class $[3]$ in the source, so none is injective.
+ Every even integer is $k dot 2$ for a unique integer $k$, giving a basis. In the quotient the nonzero class of one is killed by two. This nonzero torsion contradicts freeness over a domain.
+ Choose $e=(0,1)$ so $x e=(1,0)$ and $x^2 e=0$. The first two vectors span $F^2$. The remainder $a+b x$ modulo $x^2$ sends $e$ to $(b,a)$, zero only when $a=b=0$. Thus the annihilator is $(x^2)$.
+ If $r-s in I$ then $(r-s)m=0$, so the action is independent of representatives. The module identities descend from $R$ by using any representatives. An abelian group is a $ZZ$-module and every multiple of $p$ kills this one, giving a vector space over $ZZ\/p ZZ=FF_p$.
]

= Generators and relations

A list of generators gives coordinates for every element of a module. When the coordinates are not unique, recording all ways to represent zero tells us when two coordinate lists represent the same element. How many such relations do we need?

== A presentation is a map of free modules

Let $m_1,dots,m_n$ generate $M$ over $R$. Send the standard basis vectors of $R^n$ to this list, obtaining the surjection
$ B:R^n -> M, quad (r_1,dots,r_n) mapsto sum_i r_i m_i. $
The kernel consists of the relations among the generators. If vectors $v_1,dots,v_s$ generate this kernel, place them as columns in an $n times s$ matrix $A$. Its map $R^s -> R^n$ sends $c$ to $sum_j c_j v_j$, so its image is the kernel of $B$.

#idea[A finite presentation][
  The data above give a sequence
  $ R^s arrow.r.long^A R^n arrow.r.long^B M -> 0. $
  It is *exact* at $R^n$ and $M$, meaning the image entering each of these modules equals the kernel leaving it. At $M$ this says $B$ is surjective. Thus $M ≅ R^n\/A R^s$. This quotient, also called the cokernel of $A$, describes the module using $n$ generators and $s$ relations.
]

#worked[Two signed moves on an integer grid][
  Identify points differing by any integer combination of $(2,0)$ and $(1,3)$. The two columns of $A=mat(2,1;0,3)$ give the relations $2u=0$ and $u+3v=0$ on the images $u,v$ of the standard basis vectors. Substitute $u=-3v$ to obtain $6v=0$. Therefore there are at most six classes.

  The formula $(a,b) mapsto [b-3a]$ modulo six kills both columns and takes $v$ to $[1]$. It induces a surjection onto $ZZ\/6 ZZ$, proving that there are exactly six classes and that no further relation reduces the order of $v$.
]

#block(breakable: false)[
== When finite generation is enough

Suppose $R$ is Noetherian. We prove every submodule $L$ of $R^n$ is finitely generated by induction on $n$. The case $n=1$ is the ideal condition and the zero module is immediate. For larger $n$, project $L$ onto the last coordinate. Its image is an ideal. Choose finitely many generators and lift each to one vector in $L$.
]

For any $v in L$, subtract a combination of the lifts to kill its last coordinate. The remaining vectors in $L$ with last coordinate zero form a submodule of $R^(n-1)$ after omitting that coordinate. By induction finitely many generators suffice there. Together with the lifts these generate $L$. Applied to $ker B$, this proves that every finitely generated module over $R$ has a finite presentation.

The same argument controls all submodules of a finitely generated module $M$. Pull a submodule back along $B$, generate its preimage by finitely many vectors and push those vectors forward. Thus $M$ is a *Noetherian module*, meaning all its submodules are finitely generated.

== Count generators by passing to a field

Let $R$ be Noetherian and local with maximal ideal $frak(m)$. Each element outside $frak(m)$ is a unit. To see this, take any nonunit. Its principal ideal is proper and so lies in some maximal proper ideal by the ascending chain condition. The only possibility is $frak(m)$.

Write $frak(m) M$ for finite sums of products $r m$ with $r in frak(m)$ and $m in M$. The quotient $M\/frak(m) M$ is killed by $frak(m)$ and so is a vector space over the field $k=R\/frak(m)$. Any generators of $M$ span this vector space after reduction.

#idea[Nakayama's lemma, local form][
  Suppose $M$ is finitely generated and $frak(m) M=M$. If $M!=0$, choose a shortest generating list $u_1,dots,u_n$. Express $u_n=sum_i a_i u_i$ with all $a_i in frak(m)$ by expanding the module elements in the given products. Then
  $ (1-a_n)u_n=sum_(i=1)^(n-1) a_i u_i. $
  Since $1-a_n$ lies outside $frak(m)$, it is a unit. The last generator is redundant, a contradiction. Thus $M=0$.
]

Suppose $M$ is finitely generated. Let $N$ be the span of elements whose images span after reduction. Then $M=N+frak(m) M$, so $M\/N=frak(m)(M\/N)$. Applying the lemma to this finitely generated quotient gives $M=N$. We can test a generating list by ordinary linear algebra over a field.

#plate[
  #image("../art/rings-nakayama.svg", width: 92%, alt: "Five basis monomials of the ideal m map to their classes in m modulo m². Only x and y survive, while x², xy, and y² map to zero.")
][Over $F[x,y]\/(x,y)^3$, the maximal ideal $frak(m)$ has five independent coordinates over $F$. It needs only two generators as a module over the full ring.]

In the diagram every class has a unique representative of degree at most two. Every element with nonzero constant is a unit by Lesson 16 because the remaining part cubes to zero. Thus the ring is local, with maximal ideal the classes having zero constant. The images of $x,y$ span $frak(m)\/frak(m)^2$ and no single image spans it. Consequently two generators are necessary and sufficient for $frak(m)$.

#practice[
+ Give a presentation of $(ZZ\/4 ZZ) ⊕ ZZ$ with two generators and one relation. Explain why no additional relation is needed.
+ For columns $(4,0),(2,3)$ over $ZZ$, prove that the presented module has exactly twelve classes by choosing unique representatives.
+ Show that over a field the only module $M$ satisfying $frak(m) M=M$ for its maximal ideal $frak(m)$ is zero. Compare with Nakayama's proof.
+ In $R=F[[x]]$ decide whether $1+x$ and $x^2$ together generate $R$ as a module. Do $x+x^2$ and $x^3$ generate the ideal $(x)$?
+ In the ring of the diagram, decide whether $x+y^2,y+x^2$ generate $frak(m)$ and whether $x+x y,x-y^2$ do. Give reasons using reduction.
+ Show why finite generation matters in Nakayama's lemma. Take $R=F[[x]]$ and the nonzero $R$-module $K=op("Frac")(R)$. Compute $(x)K$.
][
+ Use the single column $(4,0)$ and send $(a,b)$ to $([a],b)$. The kernel consists exactly of pairs with $b=0$ and $4 ∣ a$, so the column generates every relation.
+ Subtract multiples of $(2,3)$ to put the second coordinate in $0,1,2$, then multiples of $(4,0)$ to put the first in $0,1,2,3$. Equivalent representatives here agree in the second coordinate since their difference there is divisible by three. Only a multiple of $(4,0)$ can remain, forcing equal first coordinates too. This gives $3 dot 4=12$ classes.
+ A field has only the zero proper ideal, so $frak(m) M=0$ for every module. Equality with $M$ forces $M=0$ without any finiteness condition. In the general proof a shortest generating list is needed to reach a contradiction.
+ The element $1+x$ is a unit and alone generates $R$. Also $x+x^2=x(1+x)$ generates $(x)$ by multiplication with $(1+x)^(-1)$. The second listed generator in each case is redundant.
+ The first pair reduces modulo $frak(m)^2$ to the basis $x,y$, so the lifting form of the lemma gives generation. Both members of the second pair reduce to $x$. Their span after reduction misses $y$, so they cannot generate the original module.
+ For every $z in K$, the element $z/x$ belongs to $K$ and $z=x(z/x)$. Thus $(x)K=K$ although $K!=0$. Since $(x)$ is the maximal ideal of the local ring $R$, the lemma implies that $K$ cannot be finitely generated over $R$.
]

= Smith form and the structure theorem

Two counters run independently, one modulo six and one modulo ten. There are sixty states. Can one repeating step visit all sixty? After thirty repeats any step has changed both counters by multiples of their periods, so every orbit closes too early. We will find coordinates in which the two periods are two and thirty.

#plate[
  #image("../art/rings-smith.svg", width: 91%, alt: "One rectangular array has six rows of ten cells. The right array has two rows of thirty cells. Both represent sixty states.")
][Counting states gives the product of the periods. The divisibility $2 ∣ 30$ in the second description also reveals the largest possible order of a single step.]

== Change the presentation reversibly

Let $R$ be a PID and $A$ an $n times s$ presentation matrix. The module is $R^n\/A R^s$. Replacing $A$ by $U A V$ for invertible square matrices $U,V$ over $R$ preserves its isomorphism type. Right multiplication changes the generating list of relations without changing their span, since $V R^s=R^s$. Left multiplication carries each representative $z$ to $U z$ and carries the relation submodule onto $U A R^s$.

We may swap rows, add a multiple of one row to another, or scale a row by a unit. We may do the same for columns. Each operation has an inverse of the same sort. Multiplication by other explicitly invertible matrices is just as legitimate.

#worked[Put the periods in divisibility order][
  The two relations are initially the columns of $mat(6,0;0,10)$. Add the second row to the first, then multiply on the right as follows,
  $ mat(6,10;0,10) mat(2,-5;-1,3)=mat(2,0;-10,30). $
  The multiplier has inverse $mat(3,5;1,2)$ by multiplication. Adding five times the first row to the second produces $mat(2,0;0,30)$. The quotient is therefore $(ZZ\/2 ZZ) ⊕ (ZZ\/30 ZZ)$. The element $([0],[1])$ has order thirty.
]

== Replace two entries by a gcd

Suppose two entries $a,b$ in the first column have $a!=0$. In a PID a generator $d$ of $(a,b)$ is a gcd with $u a+v b=d$ for some $u,v$. Write $a=d a'$, $b=d b'$. Cancellation gives $u a'+v b'=1$. Then
$ mat(u,v;-b',a') vec(a,b)=vec(d,0), quad
  mat(u,v;-b',a') mat(a',-v;b',u)=mat(1,0;0,1). $
The displayed inverse also works on the left by multiplication. Thus replacing those two rows by the indicated pair of linear combinations is reversible. For a pair in the same row use the corresponding column combinations.

If $a$ already divides $b$, clear $b$ by subtracting a multiple and leave the pivot $a$ alone. Otherwise $(a)$ is strictly contained in $(d)$, since $b in (d)$ and $b in.not (a)$. This strict growth will make the process terminate even in rings without a Euclidean size function.

== Diagonalize over any PID

Choose a nonzero entry and move it to the upper left. If there is no such entry the matrix is already zero. Try to clear the remaining entries in the first column and row. Each time an entry fails to be divisible by the pivot, apply the gcd move and restart with the new pivot. There can be only finitely many restarts by the ascending chain condition. When everything in the first column and row is divisible, ordinary subtractions clear them without changing the pivot.

Now the matrix has one pivot $d$ and a remaining rectangular block $B$. If an entry $b$ of $B$ is not divisible by $d$, add its row to the first row. The pivot stays fixed because the added row begins with zero. The first row now contains $b$, so a gcd move strictly enlarges the pivot ideal. This too can happen only finitely often.

#idea[Smith normal form][
  Eventually the first pivot divides every remaining entry. Apply the same procedure within the smaller block. Its entries stay multiples of the first pivot under all row and column combinations. Induction on the smaller matrix dimension yields a diagonal rectangular matrix whose nonzero diagonal entries satisfy
  $ d_1 ∣ d_2 ∣ dots ∣ d_r. $
  All other entries are zero. Over the integers signs may be chosen positive. Over $F[x]$ the nonzero entries may be chosen monic.
]

== Read off a module

Every finitely generated module over a PID has a finite presentation by Lesson 20. Applying Smith form gives
$ M ≅ R^(n-r) ⊕ R\/(d_1) ⊕ dots ⊕ R\/(d_r). $
Indeed each nonzero diagonal entry imposes one independent relation on its own coordinate. A unit contributes the zero module and can be omitted. A row without a pivot leaves a free coordinate. This is the existence part of the structure theorem for finitely generated modules over a PID. The nonunit entries in divisibility order are the *invariant factors*.

#worked[Relations that share a generator][
  Take columns $(6,2),(10,6)$ over $ZZ$. Swapping the rows, subtracting three times the first row from the second, and then subtracting three times the first column from the second gives
  $ mat(2,6;6,10) -> mat(2,6;0,-8) -> mat(2,0;0,-8). $
  Change the final sign by a unit. The quotient has invariant factors two and eight. It has sixteen elements, each killed by eight. In particular it is not cyclic of order sixteen.
]

== Why the factors are determined by the module

Recall a finite-dimensional vector space has the same number of members in any two bases. One proof replaces vectors of a spanning list one by one with members of an independent list. At each step the next independent vector uses some still-unreplaced vector with nonzero coefficient. Solve for that vector and replace it without losing the span. Thus an independent list is no longer than a spanning list. Applying this both ways to two bases gives equality. We use this count, called dimension, in the following argument.

If $R$ is a field, only free coordinates occur, and their number is this dimension. Otherwise choose any prime element $p$. There is at least one, by factoring a nonzero nonunit. For $j>=1$ consider the vector space
$ V_(p,j)=p^(j-1)M \/ p^j M quad "over" quad R\/(p). $
It is killed by $p$, and the scalar quotient is a field because $(p)$ is maximal in a PID. The construction respects isomorphisms and direct sums.

#block(breakable: false)[
Each free coordinate contributes one to the dimension for every $j$, by cancelling $p^(j-1)$. A cyclic summand $R\/(d)$ contributes one exactly when $p^j ∣ d$, and zero otherwise. Indeed its layer is generated by the class of $p^(j-1)$, which vanishes precisely when
$ p^(j-1) in (p^j,d). $
The ideal on the right is generated by the gcd, a power of $p$ up to a unit. If $p$ occurs in $d$ with exponent $e$, the gcd exponent is $min(j,e)$. Thus the class survives exactly for $j<=e$.
]

Consequently the eventual dimension for large $j$ is the number of free coordinates. Subtract it. The remaining counts tell us, for each $j$, how many invariant factors contain at least $j$ copies of $p$. If nonunit factors exist, a prime dividing the first divides all, so the largest count at $j=1$ over all primes is the total number of such factors. In divisibility order, the factors counted for each $p,j$ must be the last ones. This reconstructs all exponents in all positions and proves uniqueness up to associates.

#practice[
+ Find Smith form over $ZZ$ for $mat(4,2;0,3)$. Relate the result to the twelve classes of Lesson 20.
+ Classify the module presented by columns $(2,4,6)$ and $(0,6,12)$ over $ZZ$. Identify its torsion submodule.
+ Find the invariant factors for $(ZZ\/4 ZZ) ⊕ (ZZ\/6 ZZ) ⊕ (ZZ\/9 ZZ)$. Check the number of elements.
+ Two finite abelian groups have orders 16 and every element in each is killed by eight. Are the groups necessarily isomorphic? Exhibit a layer that distinguishes two possibilities.
+ Over $F[x]$ find the invariant factors of $F[x]\/(x^2) ⊕ F[x]\/(x-1)$. Give a single generator in this direct sum.
+ Let $R$ be a PID and $M$ a finitely generated torsion-free module. Prove that $M$ is free. Deduce that any submodule of $R^n$ is free.
][
+ Swap the columns to get rows $(2,4)$ and $(3,0)$. Subtract the first row from the second and swap the rows, giving $(1,-4)$ and $(2,4)$. Subtract twice the first from the second to obtain $(0,12)$ there. Add four times the first column to the second. The diagonal is $1,12$, giving a cyclic group of order twelve.
+ Subtract twice the first row from the second and three times it from the third. The columns become $(2,0,0)$ and $(0,6,12)$. Subtract twice the new second row from the third. The diagonal pivots two and six leave one free coordinate. The module is $ZZ ⊕ ZZ\/2 ZZ ⊕ ZZ\/6 ZZ$ with the last two summands forming its torsion part.
+ The exponents at two are $2,1,0$ and at three are $0,1,2$. Sort each list increasingly to give $0,1,2$ in both cases. Combining by position gives $1,6,36$, so the nonunit invariant factors are six and 36. The product $216$ agrees with $4 dot 6 dot 9$.
+ Take $M=ZZ\/2 ZZ ⊕ ZZ\/8 ZZ$ and $N=ZZ\/4 ZZ ⊕ ZZ\/4 ZZ$. Both have sixteen elements and are killed by eight. The layer $4M\/8M$ has dimension one over $FF_2$ while $4N\/8N$ has dimension zero. Therefore no isomorphism exists.
+ The two polynomials are coprime since $x-1$ does not divide $x^2$. The Chinese remainder theorem makes their direct sum cyclic with generator $([1],[1])$ and single invariant factor $x^2(x-1)$.
+ A nonunit invariant factor $d$ would supply a nonzero class of one killed by $d$. Torsion-freeness excludes every such summand, leaving a free module. A submodule of $R^n$ is torsion-free since the ambient module is, and is finitely generated by Lesson 20 because a PID is Noetherian. Apply the first part.
]

= A linear map as a polynomial action

Suppose a vector $v$ moves to $T v$, then $T^2 v$, under repeated application of a linear map. If $T^3 v=2T v+v$, all later positions follow by repeatedly applying $T$ to the relation. One polynomial, $x^3-2x-1$, records the rule on this orbit. We can classify a linear map by a collection of such rules.

== Change the scalar ring

Let $V$ be a vector space of finite dimension $n$ over a field $F$. Fix a linear map $T:V -> V$. As in Lesson 19, use $f(x)v=f(T)v$ to regard $V$ as a module over the PID $F[x]$. An $F$-basis also generates it over $F[x]$, since constant polynomials already suffice for the span.

Every vector has torsion for this action. The $n+1$ vectors $v,T v,dots,T^n v$ are dependent, so some nonzero polynomial kills $v$. Thus no free coordinate over $F[x]$ can occur in the structure theorem. For nonzero $V$ it gives
$ V ≅ F[x]\/(d_1) ⊕ dots ⊕ F[x]\/(d_r), $
with monic nonconstant $d_1 ∣ dots ∣ d_r$. Multiplication by $x$ on these summands corresponds to $T$ on $V$.

An isomorphism $S$ between the modules for maps $T$ and $U$ is exactly a linear bijection over $F$ such that $S T=U S$. Indeed commuting with the action of $x$ gives this equation. Conversely the equation implies $S T^j=U^j S$ by induction, and linear combinations give the polynomial action. In matrix coordinates this is $U=S T S^(-1)$, the condition called *similarity*. The invariant factors therefore classify matrices up to similarity.

#idea[Find the first polynomial killing every vector][
  The *minimal polynomial* of $T$ is the monic polynomial of least degree satisfying $m(T)=0$. In the above description a polynomial kills the $i$th summand exactly when it is divisible by $d_i$, as we see by applying it to the class of one. Hence the polynomials killing all of $V$ form $(d_r)$. The minimal polynomial is $d_r$.
]

#block(breakable: false)[
== Write the matrix of a cyclic summand

For $d=x^s+c_(s-1)x^(s-1)+dots+c_0$, the classes of $1,x,dots,x^(s-1)$ form a basis over $F$ by uniqueness of division remainders. So this summand contributes dimension $s$. Multiplication by $x$ sends each basis vector except the last to the next. The final vector goes to $-c_0-c_1 x-dots-c_(s-1)x^(s-1)$. Placing these coordinates in columns produces the *companion matrix* of $d$.
]

#worked[A three-step recurrence][
  For $d=x^3-2x-1$ the basis $1,x,x^2$ gives the matrix
  $ C=mat(0,0,1;1,0,2;0,1,0). $
  The first coordinate vector $e$ has $e,C e,C^2 e$ equal to the three basis vectors. The next vector is $e+2C e$. Since $x^3=2x+1$ in the quotient, the identity $C^3=2C+I$ holds on every vector, where $I$ denotes the identity matrix. No nonzero polynomial of degree below three kills $e$, so the minimal polynomial is exactly $d$.
]

Concatenating the bases of the cyclic summands puts these companion matrices on the diagonal with zero entries between different blocks. This is *rational canonical form*. In particular $sum_i deg d_i=n$. The word rational here refers to a construction over the original field, which can be any field.

== When the polynomial splits

Factor each $d_i$ into powers of distinct monic irreducibles. These powers generate pairwise comaximal ideals, so the Chinese remainder theorem splits the corresponding module into summands $F[x]\/(p^s)$. If the minimal polynomial splits into linear factors over $F$, all these primes have the form $p=x-lambda$ with $lambda in F$.

In one such summand choose the basis
$ u_j=(x-lambda)^(s-j) quad (1<=j<=s). $
These polynomials have all distinct degrees from zero to $s-1$ and leading coefficient one. Successive subtraction of leading terms gives a unique expansion. The map $N=T-lambda I$ acts by multiplication by $x-lambda$, giving $N u_1=0$ and $N u_j=u_(j-1)$ for $j>=2$.

#plate[
  #image("../art/rings-jordan.svg", width: 86%, alt: "Under T minus lambda times the identity, u3 goes to u2 to u1 to zero. A second chain v2 goes to v1 to zero, and w1 goes to zero in one step.")
][The chain lengths are three, two and one. The kernel of $N$ contains the last nonzero vector from each chain. The kernel of $N^2$ also contains the preceding ones.]

Adding $lambda I$ back produces a *Jordan block* for $T$, with $lambda$ on the diagonal, ones immediately above and zeros elsewhere. For example the chain of length three gives
$ mat(lambda,1,0;0,lambda,1;0,0,lambda). $
The direct sum of these blocks is the Jordan form. This proves existence over a field where the minimal polynomial splits. The prime-power exponents from the invariant factors determine the block sizes up to ordering.

#worked[Read block sizes without finding a basis][
  Suppose $N=T-lambda I$ satisfies $N^3=0$ and the successive kernel dimensions of $I,N,N^2,N^3$ are $0,3,5,6$. A chain of length $s$ contributes $min(s,j)$ to the kernel dimension of $N^j$ because exactly its first $min(s,j)$ vectors are killed. The dimension increase at step $j$ is therefore the number of chains of length at least $j$.

  The increases are three, two and one. Subtract adjacent counts, appending zero, to find one chain of each length one, two and three. This recovers the diagram from dimensions alone.
]

== Compute invariant factors from a matrix

If $A$ is the matrix of $T$ in an $F$-basis $e_1,dots,e_n$, the module has a presentation by the polynomial matrix $x I-A$. Indeed its $j$th column records the relation
$ x e_j=sum_i a_(i j)e_i. $
#block(breakable: false)[
Modulo the span of these relations, repeatedly replace $x e_j$ in higher powers by the right side. This lowers the degree and reduces every polynomial vector to a constant vector. No nonzero constant vector can represent zero because mapping the generators to the original basis of $V$ kills all the relations and sends distinct constant vectors to distinct elements. This proves the presentation. Smith reduction over $F[x]$ now finds the invariant factors.
]

#worked[One matrix, two choices of field][
  For $A=mat(0,-1;1,0)$ the presentation has rows $(x,1)$ and $(-1,x)$. Swap the columns to put the unit one at the upper left. Subtract $x$ times the first row from the second. This gives rows $(1,x)$ and $(0,-1-x^2)$. Clear the remaining $x$ in the first row by a column operation and adjust the sign. The sole nonunit invariant factor is $x^2+1$.

  An *eigenvector* is a nonzero $v$ with $A v=lambda v$. Here $A^2=-I$, so the *eigenvalue* $lambda$ would have to satisfy $lambda^2=-1$. Over $RR$ no such vector exists. Over $CC$ the factorization $(x-i)(x+i)$ gives two Jordan blocks of size one. In coordinates over $CC$, $(1,-i)$ and $(1,i)$ are eigenvectors for $i$ and $-i$ respectively.
]

#practice[
+ Find the companion matrix of $x^2+2x+3$ over $QQ$ and verify its polynomial relation by multiplication.
+ Suppose $T^2=T$. Prove $V$ splits as the direct sum of its kernel and the space of vectors fixed by $T$. Relate this to the factors of $x^2-x$.
+ For a nilpotent map on a nine-dimensional space, the kernel dimensions of $I,T,T^2,T^3,T^4$ are $0,4,7,8,9$. Determine all Jordan block sizes and the minimal polynomial.
+ A map has invariant factors $x-1$ and $(x-1)^2(x+2)$ over $QQ$. Give the dimension, minimal polynomial and Jordan blocks.
+ Two maps both have minimal polynomial $x^2$ in dimension four. Give two different lists of Jordan block sizes and a reason the maps cannot be similar.
+ Prove a map on a nonzero finite-dimensional space has a basis of eigenvectors over $F$ exactly when its minimal polynomial is a product of distinct linear factors over $F$.
][
+ The columns are $(0,1)$ and $(-3,-2)$, so $C=mat(0,-3;1,-2)$. Multiplication gives $C^2=mat(-3,6;-2,1)$. Adding $2C+3I$ leaves zero.
+ Write $v=(v-T v)+T v$. Applying $T$ kills the first term and fixes the second. A vector both killed and fixed is zero, so the expression is unique. The two parts correspond to the coprime factors $x$ and $x-1$ of the annihilating polynomial.
+ The successive increases $4,3,1,1$ count chains reaching lengths one through four. Their differences with the next counts, including a final zero, give one block of size one, two of size two, none of size three and one of size four. The total is $1+2+2+4=9$. The largest size gives minimal polynomial $x^4$.
+ The degrees one and three sum to four. The larger invariant factor $(x-1)^2(x+2)$ is minimal. The first factor gives a block of size one at one. The second splits into a block of size two at one and a block of size one at $-2$.
+ The partitions $2+2$ and $2+1+1$ both have largest size two and give nilpotent maps of the required kind. Their kernel dimensions are two and three, respectively. A similarity gives an isomorphism of the kernels, so these maps cannot be similar.
+ With a basis of eigenvectors, a polynomial kills $T$ exactly when it vanishes at every distinct eigenvalue. By the factor theorem and coprimality this is divisibility by the product of the corresponding distinct linear factors. Conversely if the minimal polynomial has this form, every prime-power summand has exponent one. Each Jordan block has size one and supplies a basis eigenvector.
]

= Matrix rings and their ideals

For a field $F$, the matrix $mat(1,0;0,0)$ in $M_2(F)$ is nonzero and has no inverse. It even kills another nonzero matrix, $mat(0,0;0,1)$. Nevertheless the smallest two-sided ideal containing it is the entire matrix ring. The ability to multiply on both sides changes what one element can generate.

== Distinguish left from right

In this lesson a ring $A$ may have noncommutative multiplication. A *left ideal* is an additive subgroup closed under multiplication by arbitrary elements on the left. A *right ideal* uses multiplication on the right. A *two-sided ideal* satisfies both conditions. This is the condition needed for quotient multiplication. In $(a+i)(b+j)-a b=a j+i b+i j$, the first and second extra terms use opposite sides.

A commutative ring $R$ gives the matrix ring $A=M_n (R)$, with $n>=1$. Matrix multiplication has entries $(B C)_(i j)=sum_k b_(i k)c_(k j)$. Scalar matrices $r I$ commute with every matrix, and multiplying by them scales each entry by $r$. This makes $A$ an associative *$R$-algebra*, a ring equipped with a unital homomorphism from $R$ into its center. The *center* consists of elements commuting with every element of the ring.

Write $E_(i j)$ for the matrix with a single one in row $i$, column $j$, and all other entries zero. These *matrix units* satisfy
$ E_(i j) E_(k l)=cases(E_(i l) & "if " j=k, 0 & "if " j!=k). $
The product rule follows since only position $j$ in row $i$ of the first matrix can contribute, and the second matrix must have its nonzero row there.

#worked[The shape of a left ideal][
  In $M_2(F)$ the left ideal $A E_(1 1)$ consists of matrices whose second column is zero. Indeed right multiplication by $E_(1 1)$ keeps the first column and clears the second. Left multiplication by any matrix preserves the zero column. But $E_(1 1) E_(1 2)=E_(1 2)$ has a nonzero second column. The left ideal is not two-sided.
]

== Move any entry to any position

#plate[
  #image("../art/rings-matrix-unit.svg", width: 84%, alt: "A three by three matrix has entry c in its first row and second column. Multiplication by E31 on the left and E21 on the right leaves only c in row three, column one.")
][The left multiplier selects a row and the right one selects a column. Their intersection gives the entry $c$.]

For $B=(b_(p q))$ in $A$, the identity is
$ E_(i p) B E_(q j)= b_(p q) E_(i j). $
It follows from the product rule after expanding $B=sum_(p,q)b_(p q)E_(p q)$, or by the row and column operations in the diagram. The identity works even if $B$ has no inverse.

#idea[All two-sided ideals of a matrix ring][
  Let $J$ be a two-sided ideal of $M_n (R)$ and put $I=lr({r in R ∣ r E_(1 1) in J})$. This is an ideal of $R$ by subtraction and multiplication by scalar matrices. For any $B in J$ the entry identity puts each $b_(p q)E_(1 1)$ in $J$. Thus every entry belongs to $I$.

  Conversely if $r in I$, multiply $r E_(1 1)$ by $E_(i 1)$ and $E_(1 j)$ to get $r E_(i j)$ in $J$. Sums give every matrix with entries in $I$. Hence $J=M_n (I)$. Every such set really is a two-sided ideal, by the product formula and absorption in $I$.
]

A nonzero ring with no two-sided ideals except zero and the whole ring is *simple*. Taking $R=F$ proves $M_n (F)$ is simple. For $n>=2$ it still has the zero divisors seen in the opening question. Thus a simple ring can fail to be a division ring, where every nonzero element would have a two-sided inverse.

== Which elements commute with everything?

Suppose $B$ commutes with every $E_(i i)$. Then $B E_(i i)$, supported in column $i$, equals $E_(i i)B$, supported in row $i$. All off-diagonal entries in that row and column vanish. Doing this for each $i$ leaves a diagonal matrix with entries $d_i$. Now
$ B E_(i j)=d_i E_(i j), quad E_(i j)B=d_j E_(i j). $
Equality for all $i,j$ forces all $d_i$ equal. Scalar matrices do commute with everything, proving they form the whole center.

== Recover an ordinary vector space

A left module over a noncommutative ring has the axioms of Lesson 19 in their displayed order. For $A=M_n (F)$ the column space $F^n$ is a left $A$-module. Any such module $M$ is also an $F$-vector space by the scalar matrices. Put $W=E_(1 1)M$, a subspace. We can recover $M$ as $W^n$ with matrices acting on columns of vectors from $W$.

Define
$ Phi(m)=(E_(1 1)m,E_(1 2)m,dots,E_(1 n)m), \
 Psi(w_1,dots,w_n)=sum_(i=1)^n E_(i 1)w_i. $
Each component of $Phi$ lies in $W$ since multiplying it by $E_(1 1)$ fixes it. The $j$th component of $Phi Psi$ is $E_(1 1)w_j=w_j$ by the matrix unit rule. Conversely $Psi Phi(m)=sum_i E_(i i)m=m$. Thus the maps are inverse.

#block(breakable: false)[
For $B in A$ the $j$th component of $Phi(B m)$ equals
$ E_(1 j) B m=sum_i b_(j i) E_(1 i)m. $
This is exactly the $j$th component of $B Phi(m)$. Hence the identification respects the full matrix action. The one subspace $W$ supplies all its coordinates.
]

#practice[
+ In $M_3(ZZ)$ write a product of matrix units with $B$ that isolates the entry $b_(3 2)$ at position $(1,3)$. What if we want it at $(3,2)$?
+ Find the two-sided ideal generated by $mat(6,10;14,22)$ in $M_2(ZZ)$. Describe the quotient.
+ Determine the right ideal generated by $E_(1 1)$ in $M_2(F)$ and its intersection with the left ideal generated by the same matrix.
+ Prove that every nonzero division ring is simple. Use a matrix ring to refute the converse.
+ Let $A=M_n (F)$. Show that $F^n$ is simple as a left $A$-module, meaning its only submodules are zero and itself.
+ For $A=M_n (F)$ and $e=E_(1 1)$, prove that $e A e$ is a ring with identity $e$ isomorphic to $F$. For $n>1$, does the inclusion of this ring into $A$ preserve identities?
][
+ Use $E_(1 3)B E_(2 3)=b_(3 2) E_(1 3)$. To keep the original position, multiply by the corresponding diagonal selectors, $E_(3 3)B E_(2 2)=b_(3 2) E_(3 2)$.
+ The coefficient ideal is generated by $6,10,14,22$ and equals $(2)$ since all are even and $2 dot 6-10=2$. The generated two-sided ideal is $M_2((2))$ by entry extraction and relocation. Reducing entries modulo two gives a surjective homomorphism onto $M_2(FF_2)$ with that kernel, so it describes the quotient.
+ Left multiplication by $E_(1 1)$ keeps the first row and kills the second, so $E_(1 1)A$ consists of matrices with second row zero. Intersecting with $A E_(1 1)$ leaves only the upper-left entry, precisely the scalar multiples of $E_(1 1)$.
+ A nonzero element in a two-sided ideal has an inverse in a division ring. Multiplying by it places one in the ideal and therefore gives the whole ring. The simple ring $M_2(F)$ has noninvertible $E_(1 1)$ because $E_(1 1) E_(2 2)=0$ with $E_(2 2)!=0$.
+ A submodule containing a nonzero column $v$ contains $E_(i j)v=v_j e_i$ for all $i$, where $j$ is chosen with $v_j!=0$ and $e_i$ is the standard coordinate vector. Multiplying by the inverse scalar gives every $e_i$, whose sums and scalar multiples span $F^n$.
+ The entry identity gives $e B e=b_(1 1)e$, so $e A e$ consists of all $c e$. Since $e^2=e$, products satisfy $(c e)(d e)=c d e$ and $e$ is the identity there. The map $c mapsto c e$ is bijective and preserves sums, products and identity. Inside $A$ the element $e$ differs from $I$ when $n>1$, so the inclusion is not unital.
]

= Switches on a circular board

Arrange $n>=3$ tiles around a circle, numbered from zero clockwise. Each starts at zero. A forward press at position $j$ adds one to that tile and to the next two clockwise. A backward press subtracts one from the same three tiles. Can you reach a prescribed pattern? How many different lists of press counts produce it? Investigate both integer readings and tiles that wrap around after a fixed number of steps.

#plate[
  #image("../art/rings-board.svg", width: 86%, alt: "Six numbered tiles around a circle. A press at 5 adds one at 5, 0 and 1. The target board reads 1, 3, 2, 2, 0, 1 clockwise. Opposite tiles share a color.")
][Small labels give positions. On the right, compare opposite-pair sums before calculating presses.]

== Make wraparound an equation

Take $R=ZZ$ or $R=ZZ\/m ZZ$ with $m>=2$. Count a backward press as negative. Presses commute because they add patterns, so record only the net counts $p_j$ in $R$. A full turn returns to position zero. Represent a shift by multiplying by $x$ in
$ A=R[x]\/(x^n-1). $
The class of $x^n$ is one, and monic division gives each class a unique representative of degree below $n$, including the zero polynomial. Hence coefficient lists really are board states.

Let $P=sum_(j=0)^(n-1)p_j x^j$, let $B$ encode the target readings in the same way and set $g=1+x+x^2$. A press at $j$ contributes $x^j g$. The entire problem becomes
$ g P=B quad "in" quad A. $
The possible targets form the ideal $(g)$ of $A$. If $P_0$ works, all solutions are $P_0+K$ with $K in Ann(g)$, since subtracting two solutions gives a press list with zero effect.

== Six tiles and a polynomial divisor

For six tiles,
$ x^6-1=(x^3-1)(x^3+1)=g h, quad h=(x-1)(x^3+1). $
Thus a target representative is reachable precisely when $g$ divides $B$ in $R[x]$. Indeed $B-g P$ must be a multiple of $x^6-1$, hence a multiple of $g$, proving necessity. A quotient $B/g$ immediately works in the other direction.

Modulo $g$ we have $x^3=1$. Let $s_i=b_i+b_(i+3)$ for $i=0,1,2$. The remainder of $B$ is the remainder of $s_0+s_1 x+s_2 x^2$. Replacing $x^2$ by $-1-x$ gives
$ (s_0-s_2)+(s_1-s_2)x. $
This vanishes exactly when all three opposite-pair sums agree. That is why the three colors in the diagram matter.

#worked[All press lists for the pictured target][
  The sums are $1+2=3+0=2+1=3$. Division gives
  $ 1+3x+2x^2+2x^3+x^5=(1+x+x^2)(1+2x-x^2+x^3). $
  Thus the list $(1,2,-1,1,0,0)$ works. For instance tile two receives the presses at zero, one and two, totaling $1+2-1=2$.

  A zero-effect list satisfies $g K=g h L$ in $R[x]$ for some $L$. Even with zero divisors in $R$, a monic polynomial cancels because its product with a nonzero polynomial retains the leading coefficient of the latter. Hence $K=h L$. For a representative of degree below six, $L$ has degree below two or is zero. All solutions are
  $ P=1+2x-x^2+x^3+(a+b x)(x^4-x^3+x-1), quad a,b in R. $
  The parameters give distinct lists by the same monic cancellation. Over $ZZ\/m ZZ$ this gives exactly $m^2$ lists for every reachable six-tile target.
]

== Five tiles and an inverse after scaling

The same move behaves differently on five tiles. Every forward press adds three to the total. Thus an integer target must have total divisible by three. Is that enough? In $ZZ[x]\/(x^5-1)$ take
$ H=2-x-x^2+2x^3-x^4. $
Multiplication gives $g H=2+x+x^5-x^6=3$ in the quotient. We can reach a target of three concentrated at one tile. We can also solve $g P=B$ by trying $P=(H B)/3$ when the division of coefficients is exact.

Every coefficient of $H$ is congruent to $-1$ modulo three. In a cyclic product each coefficient of $H B$ uses each coefficient of $B$ once, paired with one coefficient of $H$. Thus every resulting coefficient is congruent to the negative of the target total. Divisibility of the total by three makes the proposed $P$ integral. Multiplying by $g$ gives $B$ since we can cancel three in the integer coefficient lists.

#worked[Reach two units here and one there][
  For $B=2+x^2$ the total is three. Reduce the product $H B$ modulo $x^5-1$ to get
  $ 6-3x+3x^3-3x^4. $
  Divide by three. The press counts are $(2,-1,0,1,-1)$. Tile zero gets $2-1+1=2$ from positions zero, four and three. The remaining four readings are $0,1,0,0$ respectively. The integer solution is unique since $g K=0$ would imply $3 K=H g K=0$.
]

== A method for any number of tiles

Where did such a pattern as $H$ come from? Compare neighboring presses. Subtract the press at $j+1$ from the one at $j$. Their two overlapping effects cancel, leaving
$ x^j (1-x)g=x^j (1-x^3). $
This is a transfer of one unit from position $j+3$ to position $j$. Combining such transfers moves any integer amount along a chain of steps of size three.

#plate[
  #image("../art/rings-transfers.svg", width: 91%, alt: "Steps of three visit all five positions in the order 0, 3, 1, 4, 2, 0. On six positions they stay in one of the pairs 0 and 3, 1 and 4, 2 and 5.")
][Arrows advance by three. A transfer can be performed in either direction by reversing the signs of its two presses.]

If three does not divide $n$, the steps visit every position. Indeed $3j$ is a multiple of $n$ precisely when $j$ is, by coprimality. Thus the first return occurs after $n$ steps. Starting from a tile-zero press, transfer the units on tiles one and two to zero. On five tiles, routes $1 -> 3 -> 0$ and $2 -> 0$ use transfers of the form above. The first route moves backward by three on each step. It uses a press at three minus a press at four, then a press at zero minus a press at one. The route from two advances by three, so it uses the negative of the transfer from zero to two. Including the initial press at zero gives
$ H=1+(x^3-x^4)+(1-x)-(x^2-x^3). $
This is exactly the five-tile list found earlier.

#idea[Reachability for integer or modular readings][
  When $3$ does not divide $n$, a target is reachable exactly when its total is in $3R$. Choose $c in R$ with three times $c$ equal to that total. Press at zero with count $c$, then redistribute along the connected transfer routes. To justify this step, use zero as a common source and send to every other tile its required adjustment along a route. Internal changes cancel. The adjustment at zero is then automatic by the total.

  When $3 ∣ n$, steps of three make three separate cycles, one per residue modulo three. Each press adds one to each cycle total. The three target totals must agree. If they do, press at zero with their common value, then redistribute independently on each cycle. This proves sufficiency.
]

== Count the choices

For a zero-effect list the equation at position $i$ is $p_i+p_(i-1)+p_(i-2)=0$, with subscripts taken modulo $n$. Subtract the equation one tile earlier to obtain $p_i=p_(i-3)$. Thus all zero-effect lists are constant on each transfer cycle.

When there is one cycle, the constant $c$ must satisfy $3c=0$, which also suffices. Over $ZZ$ only zero works. Modulo $m$ only zero works if $3$ does not divide $m$. Otherwise the choices are the classes of $0,m/3,(2m)/3$. When there are three cycles their constants $a,b,c$ need only satisfy $a+b+c=0$, giving two free parameters. Adding these lists to one solution counts every possible answer once.

#block(breakable: false)[
== Recover a matrix classification from the game

Return to integer tiles. In coordinates, multiplication by $g$ is an $n times n$ integer matrix $D$ with a one in rows $j,j+1,j+2$ of each column $j$, taking row numbers modulo $n$. Its cokernel identifies two boards exactly when presses can transform one to the other.

If three does not divide $n$, map a board to its total modulo three. This map onto $ZZ\/3 ZZ$ has kernel exactly the reachable boards, by the transfer argument. Hence the cokernel is $ZZ\/3 ZZ$. Smith form has $n-1$ unit entries and one entry three.

If three divides $n$, let $s_0,s_1,s_2$ be the three cycle sums. Map a board to $(s_0-s_2,s_1-s_2)$ in $ZZ^2$. This map is onto by changing only positions zero and one. Its kernel is again precisely the reachable boards. The cokernel is now $ZZ^2$, so Smith form has $n-2$ unit entries and two zeros. We have obtained every diagonal entry for an entire family of matrices without performing elimination on a single one.
]

#practice[
+ On six integer tiles, is $(1,0,0,2,0,0)$ reachable? Explain why checking the total alone can mislead.
+ Find the unique five-tile binary press list giving one at tile zero and zero elsewhere. Show it works by direct addition modulo two.
+ Over $ZZ\/9 ZZ$, which five-tile targets are reachable and how many lists produce each reachable target? List the zero-effect patterns.
+ On eight integer tiles construct presses giving one unit at tile zero and minus one at tile one, with zero elsewhere. Use a route of three-step transfers.
+ On nine tiles modulo four, count the reachable targets in two ways. Use both the cycle sums and the size of the kernel.
+ Replace the move by adding one to $k$ consecutive tiles, $1<=k<=n$, over the integers. Let $d=gcd(k,n)$. Derive a necessary and sufficient condition using the $d$ sums of target readings by residue modulo $d$.
][
+ The total is three, but the opposite-pair sums are three, zero and zero. A press changes all three sums equally. They cannot become unequal starting from the zero board, so the target is impossible.
+ The identity $g H=3$ becomes $g H=1$ modulo two. Reducing $H$ gives $(0,1,1,0,1)$. Presses at one, two and four cover tile zero once and each other tile twice. Modulo two this gives the requested pattern. Invertibility of $g$ gives uniqueness.
+ The total must belong to $3R=lr({[0],[3],[6]})$, and this is sufficient by redistribution since five is coprime to three. The zero-effect lists are the three constant lists with entries zero, three or six. Adding them to one solution gives exactly three lists.
+ Use the route $1 -> 6 -> 3 -> 0$, each step subtracting three modulo eight. The press polynomial $(x^6-x^7)+(x^3-x^4)+(1-x)$ has effect $(x^6-x)+(x^3-x^6)+(1-x^3)=1-x$. Its counts are $(1,-1,0,1,-1,0,1,-1)$.
+ Each of the three cycles contains three positions. Choose a common total in four ways and two entries freely in each cycle, forcing the third. Thus there are $4 dot 4^6=4^7$ targets. Alternatively there are $4^9$ press lists and exactly $4^2$ zero-effect lists. Each reachable target has $4^2$ preimages by translation, so the count is $4^9/4^2=4^7$.
+ Adjacent presses differ by $x^j (1-x^k)$, allowing transfers by steps of $k$. The cycles are the residue classes modulo $d$ because $k/d$ is coprime to $n/d$, giving $n/d$ different positions per cycle. Each press hits exactly $k/d$ positions in each cycle. Therefore the $d$ cycle sums must all equal the same multiple of $k/d$. Conversely choose the press count at zero to be the common sum divided by $k/d$, and redistribute independently on each cycle by transfers. This also covers $k=n$, where the cycles are singletons.
]
