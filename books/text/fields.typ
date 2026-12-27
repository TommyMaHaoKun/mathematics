#import "../press.typ": *
#show: course.with("fields", 18, 23, [Which numbers can you build from a unit segment, and which symmetries decide what is possible?])
#start[You know polynomial arithmetic, prime factorization, complex numbers and induction. You can work with vectors and permutations. Familiarity with groups will help in the later lessons.][Build fields containing roots, count embeddings, recover subfields from symmetries, and use these methods to test equations and construct a regular polygon with seventeen sides.]
#let Aut = math.op("Aut")
#let Gal = math.op("Gal")
#let Tr = math.op("Tr")
#let lcm = math.op("lcm")

= What division lets you build

Start with one unit of length. You may add, subtract, multiply or divide lengths expressed in these units, allowing a negative sign to indicate direction. Never divide by zero. Which numbers can you obtain after finitely many steps? Would these operations suffice to calculate the length of the diagonal of a unit square?

#plate[
  #image("../art/fields-diagonal.svg", width: 84%, alt: "A unit square has diagonal d, giving d² = 2. Writing d as a reduced fraction a over b would force a² = 2b² and both integers even.")
][The diagonal can be drawn at once. Trying to express its length as a fraction leads to a divisibility problem.]

The available operations generate every rational number. Repeated addition gives positive integers, subtraction gives zero and negative integers, and division gives each fraction. Conversely adding, subtracting, multiplying and dividing rationals always gives rationals when defined. The diagonal has length $sqrt(2)$, outside this collection. Indeed if $a^2=2b^2$ with $a,b$ coprime integers, $b!=0$, then $a$ is even since an odd square is odd. Writing $a=2c$ gives $b^2=2c^2$, making $b$ even as well. This contradicts coprimality.

The square presents two different questions. Which numbers do the arithmetic operations already give us? Once we allow one new number such as $sqrt(2)$, which others must become available?

== A field and its subfields

A *field* $F$ has addition and multiplication with distinct identities zero and one. Both operations are associative and commutative. Every element has an additive inverse, every nonzero element has a multiplicative inverse, and multiplication distributes over addition. We write $a/b$ for $a b^(-1)$ when $b!=0$. The rational, real and complex numbers $QQ,RR,CC$ are examples.

For $a in F$, expanding $a(0+0)$ and subtracting $a dot 0$ gives $a dot 0=0$. If $a!=0$ and $a b=0$, multiply by $a^(-1)$ to get $b=0$. This proves cancellation of a nonzero factor, since $a b=a c$ implies $a(b-c)=0$.

A *subfield* $K$ of $F$ is a subset containing zero and one and closed under the four operations above, with nonzero divisors required for division. Then $F$ is an *extension* of $K$, written $F\/K$. This slash records which smaller field we have specified. For instance $CC\/RR$ and $CC\/QQ$ have the same larger field but will behave very differently.

#worked[The smallest field containing a diagonal][
  The set $K=lr({a+b sqrt(2) ∣ a,b in QQ})$ is closed under addition and subtraction. Multiplication works since $(sqrt(2))^2=2$. To invert a nonzero member, multiply numerator and denominator by the expression with the opposite sign,
  $ 1/(a+b sqrt(2))=(a-b sqrt(2))/(a^2-2b^2). $
  The denominator can vanish only for $a=b=0$, by irrationality of $sqrt(2)$. Thus $K$ is a field. Every field inside $RR$ containing $sqrt(2)$ contains all rationals and therefore all expressions of this form. We denote this smallest field by $QQ(sqrt(2))$.
]

In general write $K(S)$ for the smallest subfield of a specified larger field containing $K$ and the set $S$. It exists as the intersection of all subfields there containing both. The intersection still contains zero and one and is closed under the four operations. For a finite list $S$ we simply write $K(alpha_1,dots,alpha_r)$.

== What happens when we add one repeatedly?

In any field let $n dot 1$ mean the sum of $n$ copies of one for positive integers $n$, with the empty sum for zero and negation for negative integers. The map $ZZ -> F$ sending $n$ to $n dot 1$ respects sums and products by distributivity. If no positive multiple vanishes, the field has *characteristic zero*. Otherwise its *characteristic* is the smallest positive $p$ with $p dot 1=0$.

This $p$ must be prime. Since $1!=0$, we have $p>1$. If $p=a b$ with $1<a,b<p$, then $(a dot 1)(b dot 1)=0$ with both factors nonzero, impossible. Moreover $n dot 1=0$ exactly when $p ∣ n$, by division with remainder.

#block(breakable: false)[
#idea[The prime subfield][
  In characteristic zero the integers embed in $F$. Sending $a/b$ to $(a dot 1)/(b dot 1)$ embeds $QQ$ because equality of fractions is equality of cross products. In characteristic $p$, the map from the integers instead identifies residues modulo $p$ with a subfield $FF_p=ZZ\/p ZZ$. A nonzero residue has an inverse since $gcd(a,p)=1$ gives integers $u,v$ with $u a+v p=1$, by the Euclidean algorithm. In each case the displayed field is contained in every subfield and is called the prime subfield.
]
]

Every finite field has positive characteristic, since the successive multiples of one must eventually repeat and subtraction produces a positive multiple equal to zero.

#practice[
+ Write $(3+2 sqrt(2))^(-1)$ and $(1+sqrt(2))^3$ in the form $a+b sqrt(2)$. Why is this form unique?
+ Show $QQ(i)=lr({a+b i ∣ a,b in QQ})$ where $i^2=-1$. Does it contain the positive real number $sqrt(2)$?
+ In $FF_7$ solve $3x+5=2$. List all squares. Is $-1$ among them?
+ Explain why $ZZ\/8 ZZ$ fails to be a field even though its addition is a valid arithmetic of remainders.
+ Prove that the intersection of two subfields of a field is a subfield. When is their union a subfield?
+ If $F$ has characteristic $p$, prove $(a+b)^p=a^p+b^p$ for all $a,b in F$. Show that the map $a mapsto a^p$ is injective.
][
+ The product $(3+2 sqrt(2))(3-2 sqrt(2))=9-8=1$ gives the inverse $3-2 sqrt(2)$. Squaring $1+sqrt(2)$ gives $3+2 sqrt(2)$, so the cube is $7+5 sqrt(2)$. Equality of two expressions with different coefficients of $sqrt(2)$ would express $sqrt(2)$ as a rational quotient. Equal coefficients force equal constants too.
+ Sums, differences and products stay in the displayed set by $i^2=-1$. The inverse of a nonzero member is $(a-b i)/(a^2+b^2)$, with nonzero rational denominator. Every field containing $QQ$ and $i$ contains the displayed set, so equality holds. A real member has $b=0$, leaving only rational real numbers. Thus $sqrt(2)$ is absent.
+ Subtract five to get $3x=-3$, so $x=-1=[6]$ since three is invertible. Squaring $0,1,2,3$ gives $0,1,4,2$ modulo seven, and the remaining inputs are their negatives. Six is absent, so $-1$ has no square root.
+ The classes of two and four are both nonzero but have zero product. In a field a nonzero factor could be cancelled to force the other to be zero. In fact neither of these classes is invertible.
+ Zero and one belong to both fields and applying any of the four operations to common elements stays in both when defined. The union is a field if one contains the other. Otherwise choose $a$ only in the first and $b$ only in the second. Their sum cannot belong to either, since subtraction of the corresponding known term would place the other there.
+ For $0<j<p$ the binomial coefficient $binom(p,j)$ is divisible by $p$ because $p!$ contains $p$ and $j!(p-j)!$ contains none. These intermediate terms vanish, leaving the two end terms. If $a^p=b^p$, additivity gives $(a-b)^p=0$. A field has no nonzero element with zero power, so $a=b$.
]

= A field made from remainders

In $FF_2$ the polynomial $x^2+x+1$ takes the value one at both zero and one. Suppose we introduce a symbol $alpha$ with $alpha^2+alpha+1=0$. Since $-1=1$ in characteristic two, the rule is $alpha^2=alpha+1$. It reduces higher powers to linear expressions. Will this new arithmetic allow division by every nonzero expression?

== Divide polynomials over a field

Let $F[x]$ denote polynomials in an indeterminate $x$, with coefficients in $F$. Two polynomials are equal exactly when all corresponding coefficients are equal. The *degree* of a nonzero polynomial is the highest exponent with nonzero coefficient. A polynomial is *monic* when its leading coefficient is one. Nonzero leading coefficients multiply to a nonzero element, so $deg(f g)=deg f+deg g$ for nonzero polynomials. This proves cancellation of nonzero polynomial factors.

Given $f,g in F[x]$ with $g!=0$, write
$ f=q g+r, quad r=0 " or " deg r<deg g. $
To construct the division, if the current leading term is $a x^s$ and that of $g$ is $b x^t$ with $s>=t$, subtract $(a/b)x^(s-t)g$. This clears the leading term and lowers the degree or leaves zero. Repeat until the bound holds. Collect the multipliers to form $q$. Two such divisions give $(q-q')g=r'-r$. The left side, if nonzero, would have degree at least $deg g$, impossible on the right. Hence both quotient and remainder are unique.

In division by $x-c$ the remainder is a constant. Evaluating at $c$ identifies it as $f(c)$. Thus $f(c)=0$ exactly when $x-c$ divides $f$. A nonzero polynomial of degree $n$ has at most $n$ distinct roots in any extension field. Indeed factoring off one linear factor leaves all other roots in a polynomial of degree one lower. Induction begins with a nonzero constant, which has no root.

== A gcd certificate

A positive-degree polynomial is *irreducible over $F$* if it cannot be expressed as a product of two positive-degree polynomials in $F[x]$. A polynomial of degree two or three is irreducible exactly when it has no root in $F$, since a nontrivial split in these degrees must include a linear factor.

#idea[Bézout's identity for polynomials][
  For $f,g$ not both zero, choose a nonzero polynomial $d=u f+v g$ of smallest degree among all such combinations. Scale it to be monic. Division of $f$ by $d$ leaves a remainder $f-q d$ which is another combination. Minimality forces it to vanish, so $d ∣ f$. Similarly $d ∣ g$. Any common divisor divides the combination $d$, making $d$ the monic greatest common divisor, written $gcd(f,g)$. Repeated division followed by back substitution computes the multipliers $u,v$.
]

In particular, if $f$ is irreducible and does not divide $g$, then $gcd(f,g)=1$. Multiplying $u f+v g=1$ by $h$ shows that $f ∣ g h$ implies $f ∣ h$ in this case. Thus irreducible polynomials have the prime divisor property. Factoring reducible polynomials into smaller degrees terminates, and this prime property matches the resulting monic factors one by one in any two factorizations. This proves existence and uniqueness of factorization up to a nonzero constant and reordering.

== Turn a relation into arithmetic

Fix a monic polynomial $f$ of positive degree $n$. Regard two polynomials $g,h$ as equivalent when $f ∣ (g-h)$. This is an equivalence relation since multiples of $f$ include zero and are closed under subtraction. Equivalently, $g$ and $h$ have the same remainder on division by $f$.

Write $[g]$ for the class of $g$. In the quotient ring $F[x]\/(f)$ define addition and multiplication by $[g]+[h]=[g+h]$ and $[g][h]=[g h]$. These rules are independent of representatives. For example if $g-g'$ and $h-h'$ are multiples of $f$, then so is
$ g h-g'h'=(g-g')h+g'(h-h'). $
Sums are easier by subtraction. The arithmetic laws descend from polynomials. Each class has a unique representative involving only $1,x,dots,x^(n-1)$. In particular the constants form a copy of $F$. The class $alpha=[x]$ satisfies $f(alpha)=[f]=0$.

#idea[Exactly when the quotient is a field][
  For irreducible $f$, each nonzero class $[g]$ has $f$ not dividing $g$. Choose $u,v$ with $u f+v g=1$. Taking classes gives $[v][g]=[1]$, an inverse. Conversely if $f=g h$ with both factors of positive degree, both classes are nonzero by their degrees yet have product zero. This rules out a field. Thus the quotient is a field precisely for irreducible $f$.
]

#plate[
  #image("../art/fields-four.svg", width: 88%, alt: "Multiplication by alpha cycles 1 to alpha to alpha plus 1 and back to 1. Zero forms a separate fixed point.")
][All four remainders modulo $x^2+x+1$ over $FF_2$ appear. Multiplying by $alpha$ is reversible even though the figure shows no division signs.]

#worked[Check division in the four-element field][
  The opening polynomial has no root in $FF_2$, hence is irreducible. The four classes are $0,1,alpha,1+alpha$. Compute
  $ alpha(1+alpha)=alpha+alpha^2=alpha+(alpha+1)=1. $
  Thus $alpha$ and $1+alpha$ are inverses. In particular $alpha/(1+alpha)=alpha^2=1+alpha$. This field has characteristic two and four elements. By contrast the residues modulo four have a nonzero class of two whose square is zero.
]

#practice[
+ Divide $x^4+2x+1$ by $x^2-1$ over $QQ$. Check the two values at $1$ and $-1$ against the remainder.
+ Prove $x^3+x+1$ irreducible over $FF_2$. How many classes are in the quotient?
+ In the field of the preceding problem let $beta=[x]$. Find the inverse of $beta$ by using its cubic equation. Check the inverse of $beta+1$ as well.
+ Over $FF_3$ determine whether each of $x^2+1$ and $x^2-1$ gives a field quotient. Exhibit a pair of nonzero zero divisors where appropriate.
+ In $FF_2[x]$ the polynomial $x^2-x$ takes the value zero at every field element. Explain why this does not make it the zero polynomial, and why it does not contradict the root bound.
+ Show that if $L$ is a field of $q$ elements and $f in L[x]$ is irreducible of degree $n$, then $L[x]\/(f)$ has $q^n$ elements. Explain why its characteristic is the same as that of $L$.
][
+ Use $x^4-1=(x^2+1)(x^2-1)$ to get quotient $x^2+1$ and remainder $2x+2$. At one the original and remainder both give four. At minus one both give zero. Their difference is divisible by both linear factors, as required.
+ At zero the value is one, and at one it is $1+1+1=1$ in characteristic two. A reducible cubic would have a linear factor, so it is irreducible. Each remainder has three binary coefficients, giving eight classes.
+ The equation $beta^3+beta=1$ yields $beta(beta^2+1)=1$, so the inverse of $beta$ is $beta^2+1$. Also $(beta+1)(beta^2+beta)=beta^3+beta=1$, so $beta^2+beta$ inverts $beta+1$.
+ The squares in $FF_3$ are zero and one. Since $-1$ is two, the first quadratic has no root and gives a field. In the second quotient the nonzero classes $[x-1]$ and $[x+1]$ have product $[x^2-1]=0$.
+ The polynomial has coefficient one on $x^2$, so it is nonzero in the polynomial ring. As a function on the two-element field it agrees with the zero polynomial. It has exactly two distinct roots, which equals its degree and satisfies the bound.
+ The representative of degree below $n$ has $n$ coefficients chosen independently in $L$, giving exactly $q^n$ choices. Constants embed because no nonzero constant can be divisible by $f$. Successive sums of the identity therefore first vanish at exactly the same positive integer as in $L$.
]

= One new element

The field $QQ(sqrt(2))$ can be described as pairs of rational numbers. Suppose instead that $alpha$ is the positive real cube root of two. A power such as $alpha^8$ reduces to $4alpha^2$. Will every expression built using division also reduce to just three rational coefficients? Could a relation among those coefficients allow us to use fewer?

#plate[
  #image("../art/fields-cubic.svg", width: 86%, alt: "Imposing the relation alpha cubed equals 2 reduces an expression to a + b alpha + c alpha squared. Multiplication by alpha takes (a,b,c) to (2c,a,b).")
][The only term reaching degree three when we multiply by $alpha$ is $c alpha^3$. It returns to the constant position as $2c$.]

== Detect a relation of least degree

Let $E\/F$ be a field extension and $alpha in E$. The element is *algebraic over $F$* if some nonzero polynomial in $F[x]$ vanishes at it. Otherwise it is *transcendental over $F$*. These descriptions depend on $F$. Every $alpha in E$ is algebraic over $E$, by the polynomial $x-alpha$.

For an algebraic element choose a vanishing polynomial of least degree and divide by its leading coefficient. The resulting monic polynomial is the *minimal polynomial*, written $m_(alpha,F)$. Its degree is positive because a nonzero constant cannot vanish.

#idea[Why one relation suffices][
  Divide any $f in F[x]$ with $f(alpha)=0$ by the chosen polynomial $m$. The remainder $r=f-q m$ also vanishes at $alpha$. Its smaller degree forces $r=0$. Thus every vanishing polynomial is a multiple of $m$. In particular another monic choice of the same degree must equal $m$.
]

The polynomial $m$ is irreducible. A nontrivial product vanishing at $alpha$ in the field $E$ would have a factor of smaller degree vanishing there. Conversely any monic irreducible polynomial vanishing at $alpha$ must be $m$, since it is divisible by $m$.

== Compare two ways to adjoin a root

Write $F[alpha]=lr({f(alpha) ∣ f in F[x]})$. Sums, differences and products are again polynomial values. If $alpha$ is algebraic with minimal polynomial $m$, then
$ F[x]\/(m) -> F[alpha], quad [f] mapsto f(alpha) $
is a bijection that respects sums, products and the identities. Indeed $f(alpha)=g(alpha)$ exactly when $m ∣ (f-g)$ by the preceding result, and the definition gives surjectivity. Such a map is called an *isomorphism*. Since the source is a field, so is $F[alpha]$. It contains both $F$ and $alpha$ and lies in every field containing them, so $F[alpha]=F(alpha)$.

If $d=deg m$, every member of this field has the unique form
$ c_0+c_1 alpha+dots+c_(d-1)alpha^(d-1), quad c_i in F. $
Existence comes from division by $m$. Equality of two different displays would give a nonzero vanishing polynomial of smaller degree, proving uniqueness. We call $F(alpha)\/F$ a *simple extension* because a single element generates it as a field.

#worked[Return to the cube root][
  For $alpha=root(3,2)$ the polynomial $x^3-2$ has no rational root. A reduced fraction $a/b$ satisfying $a^3=2b^3$ has $a$ even. Substitution $a=2c$ gives $b^3=4c^3$, making $b$ even as well. The cubic is irreducible, hence minimal. The three-coefficient display in the diagram is therefore unique.

  To invert $1+alpha$, try to produce $1+alpha^3$ by the sum-of-cubes formula,
  $ (1+alpha)(1-alpha+alpha^2)=1+alpha^3=3. $
  The inverse is $(1-alpha+alpha^2)/3$. For any nonzero $f(alpha)$, the corresponding general method is to find $u f+v m=1$ and evaluate at $alpha$. This gives the inverse $u(alpha)$.
]

A generator is often far from unique. The field $QQ(alpha^2)$ contains $(alpha^2)^2/2=alpha$ and lies inside $QQ(alpha)$, proving equality. The minimal polynomial of $alpha^2$ is $x^3-4$. Indeed a relation of degree below three would express a dependence among $1,alpha^2,alpha^4=2alpha$, contradicting the unique display.

#block(breakable: false)[
== When no relation is available

Take an indeterminate $t$ over $F$. The *rational function field* $F(t)$ consists of fractions $f(t)/g(t)$ of polynomials with $g!=0$, identifying fractions with equal cross products. Polynomial cancellation makes this an equivalence relation. The ordinary common-denominator and product formulas respect it by multiplying out the equal cross products. Every nonzero fraction has inverse $g(t)/f(t)$. Here $t$ is transcendental, since $f(t)=0$ holds only for the zero polynomial.
]

If $beta$ in any extension is transcendental over $F$, substitution $t mapsto beta$ gives an isomorphism $F(t) -> F(beta)$. Every nonzero polynomial denominator stays nonzero. Equality of values of fractions forces the cross-product difference to vanish as a polynomial by transcendence. The image is a field containing $F$ and $beta$, and every displayed fraction belongs to $F(beta)$, proving surjectivity. In this case $F[beta]$ is strictly smaller, since a polynomial inverse to $beta$ would give a relation $beta f(beta)-1=0$.

#practice[
+ Over $QQ$ find the minimal polynomial of $1+sqrt(3)$. Prove your degree claim.
+ With $alpha=root(3,2)$, simplify $(1+alpha+alpha^2)^(-1)$ and $(1+alpha^2)(1+alpha)$ in the unique three-term form.
+ Explain why $QQ(sqrt(5))=QQ(2+3 sqrt(5))$. Find the minimal polynomial of the second generator.
+ Let $gamma^2=-1$ in $CC$. Compare the minimal polynomials of $gamma$ over $QQ$, $RR$ and $CC$.
+ In $F(t)$ show that $t$ is algebraic over $F(t^2)$ and has degree two there. Include the case of characteristic two.
+ If $alpha$ is algebraic over $F$, $f in F[x]$ and $f(alpha)!=0$, show that the inverse of $f(alpha)$ is represented by a unique polynomial of degree below $deg m_(alpha,F)$. Describe how to find it without solving any equations in the larger field.
][
+ Subtracting one and squaring gives $(x-1)^2-3=x^2-2x-2$. The number $sqrt(3)$ is irrational since in a reduced relation $a^2=3b^2$ both $a$ and then $b$ would be divisible by three. Thus $1+sqrt(3)$ cannot satisfy a rational linear equation. The monic quadratic is minimal.
+ Multiply $1+alpha+alpha^2$ by $alpha-1$ to obtain $alpha^3-1=1$. The inverse is $alpha-1$. The second expression expands to $1+alpha+alpha^2+alpha^3=3+alpha+alpha^2$.
+ Each generator can be recovered from the other since $sqrt(5)=((2+3 sqrt(5))-2)/3$. The second generator satisfies $(x-2)^2-45=x^2-4x-41$. Irrationality of $sqrt(5)$ follows by the same prime divisibility argument as for three, so no linear polynomial works.
+ The polynomial $x^2+1$ has no real root and hence no rational root. It is monic irreducible over both fields and vanishes at $gamma$. Over $CC$ the element is already present, so its minimal polynomial is $x-gamma$.
+ The polynomial $x^2-t^2$ has coefficients in $F(t^2)$ and root $t$. If $t=f(t^2)/g(t^2)$ then $t g(t^2)=f(t^2)$. The left polynomial has only odd exponents and is nonzero, while the right has only even exponents. Coefficient equality is impossible in every characteristic. Thus no degree-one relation works.
+ The polynomials $m=m_(alpha,F)$ and $f$ are coprime since $m$ is irreducible and does not divide $f$. Compute $u f+v m=1$ by polynomial division and back substitution over $F$. Reduce $u$ modulo $m$ and evaluate. The result inverts $f(alpha)$. The difference of two such representatives would vanish at $alpha$ with degree below $deg m$, forcing equality.
]

= Count coordinates in a tower

The expression
$ a+b sqrt(2)+c sqrt(3)+d sqrt(6), quad a,b,c,d in QQ, $
looks like a point with four rational coordinates. There are two ways it could disappoint us. A hidden relation could make distinct coordinate lists denote the same number. Or the list of expressions could be too small to allow all divisions. Both issues can be settled by adjoining one square root at a time.

#plate[
  #image("../art/fields-tower.svg", width: 86%, alt: "Starting with the rationals, first adjoin √2 and then √3, each a degree two step. Multiplying 1 and √2 first by 1, then by √3, gives the four basis elements 1, √2, √3, √6.")
][Multiplying choices of basis elements gives a basis for the full extension.]

== View a field as a vector space

If $E\/F$ is an extension, addition in $E$ and multiplication by elements of $F$ give $E$ the structure of an $F$-vector space. The scalar laws are the ordinary arithmetic laws in $E$. A finite list $v_1,dots,v_n$ *spans* $E$ over $F$ if every element is a sum $sum_i a_i v_i$ with $a_i in F$. It is *linearly independent* over $F$ if the only such sum equal to zero has all $a_i=0$. A list that both spans and is independent is a *basis*. By subtraction this means each coordinate list exists and is unique.

Remove redundant members of a finite spanning list. The result is independent since a nontrivial relation could be solved for one member. Moreover an independent list cannot be longer than a spanning list. To see this, replace entries of the spanning list successively by the independent vectors. Each new vector uses some still-unreplaced entry with a nonzero coefficient, since it is independent of its predecessors. Solve for that entry and replace it without losing the span. This gives the length bound. Applying it in both directions to two bases proves that their lengths agree.

The common length is the dimension over $F$, called the *degree* $[E:F]$. The extension is *finite* if it has a finite basis. Otherwise it has infinite degree. In particular $[E:F]=1$ exactly when $E=F$, since in dimension one the nonzero vector one is itself a basis. For $alpha$ algebraic over $F$, Lesson 3 gives
$ [F(alpha):F]=deg m_(alpha,F) $
with basis $1,alpha,dots,alpha^(d-1)$ for $d=deg m_(alpha,F)$.

== Multiply degrees in stages

#idea[The tower law][
  Suppose $F subset.eq K subset.eq E$ with both steps finite. Let $u_1,dots,u_r$ be a basis of $K$ over $F$ and $v_1,dots,v_s$ a basis of $E$ over $K$. Then the $r s$ products $u_i v_j$ form a basis of $E$ over $F$. In particular
  $ [E:F]=[E:K][K:F]. $
]

For spanning, expand any $z in E$ as $sum_j b_j v_j$ with $b_j in K$. Then expand #box[$b_j=sum_i a_(i j)u_i$] with $a_(i j) in F$. This gives the desired expansion of $z$ in the products. If this expansion equals zero, independence of the $v_j$ over $K$ forces every $b_j=0$. Independence of the $u_i$ over $F$ then forces every $a_(i j)=0$.

If the entire extension $E\/F$ is finite, each step through an intermediate field is finite too. Independent lists in $K$ over $F$ are bounded in length by $[E:F]$, so successively choosing new independent vectors in $K$ must give a basis after finitely many steps. A basis of $E$ over $F$ also spans it over $K$. Hence in a finite extension the degree of any intermediate field over $F$ divides the total degree.

#worked[Is the second square root really new?][
  Suppose $sqrt(3)=a+b sqrt(2)$ with rational $a,b$. Squaring gives
  $ 3=a^2+2b^2+2a b sqrt(2). $
  Uniqueness in the basis $1,sqrt(2)$ forces $a b=0$. If $b=0$ we need $a^2=3$. If $a=0$ we need $b^2=3/2$. Neither is a rational square, since the exponent of three in a rational square is even after factoring numerator and denominator.

  Thus $x^2-3$ has neither root in $QQ(sqrt(2))$. It remains irreducible there, making the second step degree two. The tower law proves degree four and the unique coordinate description at the beginning of this lesson.
]

#block(breakable: false)[
== Use divisibility before expanding

Let $alpha,beta$ have degrees $m,n$ over $F$ in a common extension. Write $E=F(alpha,beta)$. The polynomial $m_(beta,F)$ still vanishes at $beta$ over $F(alpha)$, so the second step has degree at most $n$. Hence $[E:F]<=m n$. This degree must also be divisible by both $m$ and $n$, using either simple extension as the first step. For coprime $m,n$ only $m n$ works. In particular
$ [QQ(sqrt(2),root(3,2)):QQ]=6. $
If the two degrees share a factor, the degree can drop. Adjoining $sqrt(8)$ after $sqrt(2)$ contributes nothing since $sqrt(8)=2 sqrt(2)$.
]

#practice[
+ Give a basis of $QQ(sqrt(2),root(3,2))$ over $QQ$ using powers of the indicated generators. Explain why your six products are independent.
+ Prove a finite extension of prime degree has no intermediate field strictly between its endpoints. What does this say about its generators?
+ Show $QQ(sqrt(2),sqrt(3))=QQ(sqrt(2)+sqrt(3))$. Find the minimal polynomial of that sum.
+ For $F subset.eq K subset.eq E$ with $[E:F]=18$ and $[K:F]=6$, determine $[E:K]$. Could $E$ contain an element of degree four over $F$?
+ For an indeterminate $t$ prove $[F(t):F(t^n)]=n$ for every $n>=1$. Group exponents according to their residues modulo $n$.
+ Let $K,L$ be finite extensions of $F$ in a common field. Prove $[K ∩ L:F]$ divides both $[K:F]$ and $[L:F]$. If this intersection is $F$, must the two degrees be coprime?
][
+ Write $a=sqrt(2),b=root(3,2)$. With $QQ(a)$ first, the full degree six forces the second step to have degree three. The power bases $1,a$ and $1,b,b^2$ give the six products $1,a,b,a b,b^2,a b^2$. The independence proof of the tower law applies.
+ Each intermediate degree divides the prime, so it is one or the full degree. The former gives the base field and the latter makes the top step degree one. Hence every element outside the base field generates the whole extension, by applying this to its simple subfield.
+ Let $z=sqrt(2)+sqrt(3)$. Since $1/z=sqrt(3)-sqrt(2)$, adding and subtracting these expressions recovers both roots. Now $z^2=5+2 sqrt(6)$ gives $(z^2-5)^2=24$, so $z^4-10z^2+1=0$. The degree is four by the worked example and field equality, proving minimality.
+ The tower law gives $18/6=3$. A degree-four element would generate a subfield whose degree four would have to divide eighteen. This is impossible.
+ The relation $x^n-t^n$ over $F(t^n)$ gives the upper bound $n$. A linear relation among $1,t,dots,t^(n-1)$ with coefficients in $F(t^n)$ can be multiplied by a common polynomial denominator. We obtain $sum_(j=0)^(n-1) f_j (t^n)t^j=0$. The powers in each summand have distinct residue class $j$ from all other summands, so every coefficient must vanish. Thus all $f_j$ vanish and the original list is independent.
+ The intersection is an intermediate field in each extension, so apply the tower law twice. For the converse take $QQ(sqrt(2))$ and $QQ(sqrt(3))$. Both degrees are two. An intersection of degree two would force equality of the fields, excluded by the worked example. Thus the intersection is $QQ$ despite equal degrees.
]

= Certify a degree over the rationals

The number $root(4,2)$ satisfies $x^4-2=0$. The absence of a rational fourth root of two rules out a single rational linear factor. But two rational quadratics could still multiply to a quartic without rational roots. To prove that four rational coordinates are genuinely needed, we need to exclude every possible factorization.

== Clear denominators without losing a factor

Call a nonzero integer polynomial *primitive* if the greatest common divisor of its coefficients is one, taking the positive gcd. For instance $6x^2+5x+1$ is primitive. Every nonzero rational polynomial can be written as a rational scalar times a primitive integer polynomial. Multiply by a common denominator, then divide the resulting coefficients by their gcd.

#idea[Gauss's lemma over the integers][
  A product of primitive integer polynomials is primitive. Otherwise some prime $p$ divides all the product coefficients. Reduce each coefficient modulo $p$. Both factors remain nonzero polynomials since each has at least one coefficient escaping $p$. Their product becomes the zero polynomial, contradicting the degree law over $FF_p$.
]

Suppose a primitive $f in ZZ[x]$ factors into positive-degree polynomials over $QQ$. Write the factors as rational scalars times primitive $g,h$. Thus $f=(a/b)g h$ for coprime integers $a,b$ with $b>0$. Since $b f=a g h$, any prime dividing $b$ divides all coefficients of $g h$, impossible by the lemma. Hence $b=1$. Now primitivity of $f$ forces $a=plus.minus 1$. Absorbing a sign gives an integer factorization. When $f$ is monic, both factors can be chosen monic since the integer leading coefficients have product one.

Thus a rational root of a monic integer polynomial must be an integer. Indeed if $a/b$ in lowest terms is a root, clearing denominators gives $b ∣ a^(deg f)$, so $abs(b)=1$.

== Reduce the coefficients modulo a prime

Let $f$ be monic in $ZZ[x]$. If its reduction modulo a prime $p$ is irreducible over $FF_p$, then $f$ is irreducible over $QQ$. A rational split gives a monic integer split. Both degrees survive reduction.

#plate[
  #image("../art/fields-modtwo.svg", width: 82%, alt: "For x⁴ + x³ + 1 modulo two, a linear times cubic split is excluded by testing roots. A quadratic times quadratic split is excluded by a nonzero remainder x.")
][A degree-four polynomial can split with smallest factor of degree one or two. Both tests take place in the same two-element field.]

#worked[The complete check for the quartic][
  At zero and one the reduction of $x^4+x^3+1$ gives one, so no linear factor occurs. Any quadratic factor would have to be irreducible. The only monic irreducible quadratic over $FF_2$ is $q=x^2+x+1$. Its constant must be one to avoid a root at zero and its middle coefficient must be one to avoid a root at one.

  Modulo $q$ the relation $x^3-1=(x-1)q$ gives $x^3=1$ and $x^4=x$. Hence the remainder of the quartic is $x+1+1=x$. No quadratic factor is possible either. Every root of this quartic has degree four over $QQ$.
]

A factorization after reduction need not come from a rational one. For instance $x^2+1$ becomes $(x+1)^2$ modulo two but has no rational root. The next test uses a different kind of information from a reduction that factors completely.

== Force both constants to vanish modulo a prime

#idea[Eisenstein's criterion][
  Let $f=x^n+a_(n-1)x^(n-1)+dots+a_0$ have integer coefficients and $n>=1$. Suppose some prime $p$ divides each $a_i$ and $p^2$ does not divide $a_0$. Then $f$ is irreducible over $QQ$.

  If it split over $QQ$, take monic positive-degree integer factors. Modulo $p$ their product is $x^n$. Unique factorization in $FF_p [x]$ forces both factors to reduce to positive powers of $x$. Hence each original constant term is a multiple of $p$, so their product $a_0$ is divisible by $p^2$, a contradiction.
]

Apply the criterion at two to $x^4-2$. This settles the opening problem, giving $[QQ(root(4,2)):QQ]=4$. The same proof gives $[QQ(root(n,p)):QQ]=n$ for every prime $p$ and positive integer $n$.

#worked[Translate before testing][
  For $f=x^4+1$ the reduction modulo two is $(x+1)^4$. To move the repeated root to zero, replace $x$ by $x+1$. The result is
  $ f(x+1)=x^4+4x^3+6x^2+4x+2. $
  Eisenstein at two applies. Substitution by $x+1$ preserves products and degrees of nonzero polynomials, with inverse substitution by $x-1$. Thus $f$ itself is irreducible. One root is $(1+i)/sqrt(2)$ because its square is $i$. This complex number has degree four over the rationals.
]

#practice[
+ Find the degree of $root(5,7)$ over $QQ$. Show that $QQ(root(5,7))$ contains no square root of seven.
+ Prove that $x^3+3x+1$ is irreducible over $QQ$ by using integer roots, then independently by reduction modulo two.
+ Prove that $x^4+4x^3+6x^2+4x+4$ is irreducible over $QQ$ by reversing a translation.
+ Why does Eisenstein at two fail for $x^4-4$? Find the minimal polynomial of its positive real root.
+ Show that if $p$ is prime, the polynomial $1+x+dots+x^(p-1)$ is irreducible over $QQ$ by translating the relation $(x-1)f(x)=x^p-1$.
+ Suppose a monic integer polynomial has monic rational factors $g,h$. Prove that those very factors have integer coefficients. Deduce that the minimal polynomial over $QQ$ of any root of a monic integer polynomial has integer coefficients.
][
+ The polynomial $x^5-7$ is Eisenstein at seven, so the degree is five. A square root of seven would generate a quadratic field because seven is not a rational square. Its degree two cannot divide five.
+ Any rational root must be an integer dividing one by the polynomial equation, so test one and minus one. They give five and minus three. A cubic with no root is irreducible. Modulo two the polynomial is $x^3+x+1$, taking one at both inputs. This gives a separate irreducibility proof.
+ The polynomial is $(x+1)^4+3$. Replace $x$ by $x-1$ to obtain $x^4+3$, Eisenstein at three. The reversible shift preserves irreducibility.
+ Four divides the constant term. Indeed $x^4-4=(x^2-2)(x^2+2)$ splits into two quadratics. Its positive real root is $sqrt(2)$ and the first factor is minimal since $sqrt(2)$ is irrational.
+ Substitute $x+1$ to get $x f(x+1)=(x+1)^p-1$. Divide by $x$. The new leading coefficient is one, each lower coefficient is divisible by $p$ by the binomial formula, and the constant term is $p$. Eisenstein applies. Undoing the shift proves the claim.
+ Express $g,h$ as primitive integer polynomials divided by their positive leading coefficients $a,b$, choosing the signs accordingly. Their product is a primitive integer polynomial divided by $a b$, by Gauss's lemma. The product has integer coefficients only if $a b=1$, so both denominators are one. The monic minimal polynomial of a root divides the given monic polynomial by Lesson 3. Its quotient is monic over $QQ$, so this conclusion applies.
]

= A field of all algebraic numbers

Suppose $a$ and $b$ are complex roots of two nonzero polynomials over $QQ$. Does $a+b$ satisfy a rational polynomial? Direct elimination can be awkward even for $a=root(3,2)$ and $b=root(5,3)$. Instead, try to put both numbers into one finite-dimensional space. Enough powers of their sum must then satisfy a linear relation.

== Finitely many algebraic generators

An extension $E\/F$ is *algebraic* if each member of $E$ is algebraic over $F$. Every finite extension is algebraic. Indeed if $[E:F]=n$, the $n+1$ vectors $1,z,dots,z^n$ for $z in E$ are dependent over $F$. A nontrivial dependence is a nonzero polynomial relation.

Conversely, adjoining finitely many algebraic elements produces a finite extension. Each generator remains algebraic when earlier generators have been adjoined because its original vanishing polynomial is still available. The simple steps are finite by Lesson 3 and their degrees multiply by Lesson 4. Therefore if $a,b$ in a common extension are algebraic over $F$, every member of $F(a,b)$ is algebraic over $F$. In particular sums, differences, products and quotients with nonzero denominator are algebraic. The algebraic elements over $F$ in any fixed extension form a field.

#worked[Give a degree bound without expanding][
  The elements $a=root(3,2)$ and $b=root(5,3)$ have degrees three and five by Eisenstein. The field $QQ(a,b)$ has degree fifteen by coprimality. Every element of this field satisfies a nonzero rational polynomial of degree at most fifteen. This applies to $a+b$ and also to $a/(1+b^2)$. Their individual degrees must divide fifteen, a stronger restriction than a numerical upper bound.
]

== Pass through an infinite middle field

Suppose $F subset.eq K subset.eq E$ with $K\/F$ algebraic and $alpha in E$ algebraic over $K$. Even if $K\/F$ has infinite degree, a polynomial witnessing the algebraicity of $alpha$ uses only finitely many coefficients.

#plate[
  #image("../art/fields-transitive.svg", width: 84%, alt: "The coefficients c0 through cs of a polynomial for alpha generate a finite extension K₀ of F. Adjoining alpha to K₀ is a second finite step.")
][Replace the middle field temporarily by the field generated by the coefficients actually used. The two finite steps are then enough.]

Choose $c_0,dots,c_s in K$ with $c_s!=0$ and $sum_(i=0)^s c_i alpha^i=0$. Put $K_0=F(c_0,dots,c_s)$. The extension $K_0\/F$ is finite as each coefficient is algebraic. Then $K_0 (alpha)\/K_0$ is finite by the chosen relation. Hence $alpha$ lies in a finite extension of $F$ and is algebraic over $F$. Applying this to every element proves *transitivity of algebraicity*.

Let $overline(QQ)$ be the subfield of $CC$ consisting of all numbers algebraic over $QQ$. This extension has infinite degree. For every positive integer $n$ the element $root(n,2)$ belongs to it and has degree $n$. No fixed finite dimension could contain elements of unbounded degree.

== A root for every nonconstant polynomial

A field is *algebraically closed* if every positive-degree polynomial over it has a root there. The factor theorem and induction imply that such a polynomial splits into linear factors there. An *algebraic closure* of $F$ is an algebraic extension of $F$ that is algebraically closed.

The fundamental theorem of algebra says $CC$ is algebraically closed. Before proving it, notice the consequence. For a nonconstant polynomial over $overline(QQ)$, each complex root is algebraic over $overline(QQ)$, hence over $QQ$ by transitivity. Thus all its complex roots lie back in $overline(QQ)$. It follows that $overline(QQ)$ is an algebraic closure of $QQ$.

== Find a complex root by minimizing

Let $f$ have positive degree $n$ with complex coefficients, scaled to be monic. We will minimize $abs(f(z))$. For $abs(z)>=1$ the sum of the absolute values of lower terms is at most $C abs(z)^(n-1)$, where $C$ is the sum of the absolute values of their coefficients. Thus
$ abs(f(z))>=abs(z)^(n-1)(abs(z)-C). $
Outside a sufficiently large closed disk centered at zero, this exceeds $abs(f(0))$. Inside the disk choose a sequence on which $abs(f)$ approaches its greatest lower bound. Each coordinate is bounded. To find a convergent subsequence, bisect an interval containing all real coordinates and keep a closed half containing infinitely many terms. Repeat and pick successively later terms from the nested intervals. Their lengths tend to zero, so the chosen real coordinates converge. Repeat for the imaginary coordinates along this subsequence. The limit $z_0$ lies in the closed disk. Continuity of $abs(f)$ gives a global minimum there.

Suppose $f(z_0)!=0$. Expand and divide by this value to get
$ f(z_0+w)/f(z_0)=1+a w^k+sum_(j=k+1)^n a_j w^j, $
where $a!=0$ and $k>=1$ is the first nonconstant exponent. We can choose a unit complex number $u$ with $a u^k=-abs(a)$. If $a$ has angle $theta$, take $u$ of angle $(pi-theta)/k$. Set $w=r u$ for a small positive $r$.

#plate[
  #image("../art/fields-minimum.svg", width: 86%, alt: "The leading change moves the normalized value from 1 to 1 minus A times r to the k. The disk accounting for all higher powers lies entirely inside the unit disk.")
][Choose the direction first. The first nonconstant term moves inward from one, and the higher terms can move the result by a much smaller distance.]

Write $A=abs(a)$ and $B=sum_(j=k+1)^n abs(a_j)$. For $0<r<=1$, the last sum in the expansion has magnitude at most $B r^(k+1)$. Choose $r$ so small that $A r^k<1$ and $B r<A$. Then
$ abs(f(z_0+r u)/f(z_0))<=1-A r^k+B r^(k+1)<1. $
This contradicts minimality. Therefore $f(z_0)=0$, proving the theorem.

#block(breakable: false)[
== Are any real numbers left over?

Every algebraic number is a root of a nonzero integer polynomial, by clearing denominators. For each positive bound $N$ there are only finitely many such polynomials of degree at most $N$ with coefficient magnitudes at most $N$, each with finitely many real roots. Listing these sets of real roots for $N=1,2,dots$ gives a sequence containing every real algebraic number, possibly with repetitions.

Take decimal expansions of the numbers in this sequence, choosing the expansion without an infinite tail of nines. Construct a number between zero and one whose $j$th decimal digit is one if the $j$th digit after the decimal point of the $j$th listed number is two, and two otherwise. Its expansion has no ambiguity and differs from every listed number. Hence real transcendental numbers exist. The same argument works against any proposed sequence containing all real numbers.
]

#practice[
+ Suppose $a,b$ have degrees four and six over $F$. Give an upper bound for $[F(a,b):F]$ and list all values allowed by the tower divisibility conditions.
+ If $t$ is transcendental over $F$ and $K\/F$ is algebraic in a common extension, prove $t$ remains transcendental over $K$.
+ Prove a field algebraic and finitely generated as a field over $F$ has finite degree over $F$. Use this to rule out a finite generating list for $overline(QQ)$ over $QQ$.
+ Show that any algebraic extension of an algebraically closed field is the field itself.
+ For the expansion $1+2i w^3+5w^4$ at zero, give an explicit direction $u$ and positive $r$ for which the magnitude drops below one. Verify a numerical upper bound.
+ Prove every irreducible real polynomial has degree one or two. Describe the quadratic factor supplied by a nonreal complex root.
][
+ The product bound is $4 dot 6=24$. The degree is divisible by both four and six, hence by twelve. Only twelve and twenty-four remain within the bound. These restrictions alone do not select a single value.
+ Algebraicity of $t$ over $K$ would imply algebraicity over $F$ by the finite-coefficient argument. This contradicts the hypothesis, so it remains transcendental.
+ All members of a finite generating list are algebraic by hypothesis. Adjoin them one at a time. Each step has finite degree, and the finite product of the degrees is finite. The elements $root(n,2)$ in $overline(QQ)$ have unbounded degrees by Eisenstein, so this field has no finite generating list over $QQ$.
+ The minimal polynomial of each element over the base is irreducible and has a root in the base. It must be linear by the factor theorem, putting that element in the base. Thus the extension introduces no new elements.
+ Choose $u=-i$ so $u^3=i$ and $2i u^3=-2$. With $r=1/5$ the magnitude is at most $1-2/125+5/625=124/125<1$. This bound also follows directly since $u^4=1$.
+ Let $z$ be a complex root, guaranteed by the theorem. A real root gives a real linear factor. Otherwise $overline(z)$ is a distinct root because conjugation fixes the coefficients. The product $(x-z)(x-overline(z))=x^2-2 op("Re")(z)x+abs(z)^2$ is real. Division over $RR$ has remainder of degree at most one vanishing at both roots, hence zero. Irreducibility forces the polynomial to be a scalar multiple of this quadratic.
]

= Where can a generator go?

A field map that leaves rational numbers fixed must send $sqrt(2)$ to a number whose square is two. Can we really send it to $-sqrt(2)$ without breaking arithmetic? The question becomes more delicate for the real cube root of two. Its other possible images are nonreal. They require a target field large enough to receive them.

== An embedding is forced to be injective

A field homomorphism $sigma:E -> L$ preserves sums and products and satisfies $sigma(1)=1$. It sends zero to zero by subtraction and sends negatives to negatives. For $z!=0$ the identity $sigma(z)sigma(z^(-1))=1$ shows that $sigma(z)$ is nonzero with the indicated inverse. Therefore $sigma(z)=sigma(w)$ forces $sigma(z-w)=0$ and #box[$z=w$]. We call such a map an *embedding*.

An embedding identifies $E$ with the subfield $sigma(E)$ of $L$. A surjective embedding is an isomorphism, and an isomorphism of a field with itself is an *automorphism*. If $E,L$ contain a specified common field $F$, an *$F$-embedding* fixes every element of $F$. An *$F$-automorphism* is defined similarly. Every embedding between fields of characteristic zero preserves rational numbers because it preserves one, sums, negatives and division.

#worked[Check a sign change][
  In $E=QQ(sqrt(2))$ define $sigma(a+b sqrt(2))=a-b sqrt(2)$ for rational $a,b$. The unique display ensures each input has one image. The sum rule is immediate. In a product, the rational coefficient $a c+2b d$ is unchanged by reversing both signs, while $a d+b c$ changes sign. Thus the product rule holds. Applying the map twice gives the identity, so it is an automorphism. It can take a positive number to a negative number because order was never one of the arithmetic operations to be preserved.
]

== Transfer the defining polynomial

For an embedding $sigma:F -> L$ and $f=sum_i a_i x^i$ over $F$, write $sigma f=sum_i sigma(a_i)x^i$ for the polynomial with transformed coefficients. Degrees are preserved because nonzero coefficients stay nonzero. The sum and product rules apply coefficientwise, so this gives an isomorphism $F[x] -> sigma(F)[x]$. In particular, an irreducible polynomial over $F$ becomes irreducible over $sigma(F)$, even if it factors further over $L$.

#idea[Extension across one generator][
  Let $alpha$ be algebraic over $F$ with minimal polynomial $m$. For each distinct root $beta in L$ of $sigma m$ there is exactly one embedding $tau:F(alpha) -> L$ extending $sigma$ with $tau(alpha)=beta$. Every extension arises this way.
]

For necessity apply $tau$ to the relation $m(alpha)=0$. The result is $(sigma m)(tau(alpha))=0$. Moreover every element of $F(alpha)$ has the form $f(alpha)$, so the only possible formula is
$ tau(f(alpha))=(sigma f)(beta). $
If $f(alpha)=g(alpha)$, then $m$ divides $f-g$ over $F$. After transferring coefficients, $sigma m$ divides $sigma f-sigma g$, so the two evaluations at $beta$ agree. This proves that the formula is well defined. It respects sums, products and one by the same rules for polynomials and evaluation. It is an embedding extending $sigma$, as required. Its image is the field $sigma(F)(beta)$.

When $sigma$ fixes $F$, the possible images of $alpha$ are called its *conjugates over $F$* in the chosen target. Each distinct root supplies one map, even if the polynomial has repeated roots. The number of embeddings of a simple extension into any fixed target over $F$ is therefore at most its degree.

#plate[
  #image("../art/fields-embeddings.svg", width: 86%, alt: "The real cube root of two can map to itself, to omega times that root, or to omega squared times that root. Only the first image is real.")
][The three arrows give all embeddings of $QQ(root(3,2))$ into $CC$ fixing $QQ$. Only the top arrow has image in the original real field.]

#block(breakable: false)[
#worked[Three embeddings and just one automorphism][
  Put $a=root(3,2)$ and $omega=(-1+i sqrt(3))/2$. Then $omega^2+omega+1=0$, so $omega^3=1$ and $1,omega,omega^2$ are distinct. The three roots of $x^3-2$ are $a,omega a,omega^2 a$. The theorem gives three embeddings into $CC$, since this cubic is the minimal polynomial of $a$.

  But $QQ(a)$ is contained in $RR$, so only the image $a$ can define an automorphism of $QQ(a)$. This image fixes the generator and therefore every member of the field. The three image fields are distinct. The ratio of any two distinct roots is $omega$ or $omega^2$. Both are nonreal roots of $x^2+x+1$ and have degree two over $QQ$. By the tower law, a cubic image field cannot contain either.
]
]

== Change the base map first

Suppose $K=QQ(sqrt(2))$, $alpha=root(4,2)$ and $sigma$ is the sign change on $K$. Over $K$ the minimal polynomial of $alpha$ is $x^2-sqrt(2)$, since $alpha^2=sqrt(2)$ and $[QQ(alpha):K]=2$. Transferring the coefficients gives $x^2+sqrt(2)$. The extensions of $sigma$ to $QQ(alpha)$ into $CC$ take $alpha$ to $i alpha$ or $-i alpha$. Looking only at roots of the untransformed quadratic would miss both maps.

#practice[
+ Prove that an embedding between fields forces their characteristics to agree. Explain why no embedding of $QQ$ into $FF_5$ exists.
+ List all $RR$-automorphisms of $CC$. Give their formulas on $a+b i$ for real $a,b$.
+ Let $z=1+sqrt(3)$. Find its conjugates over $QQ$ and over $QQ(sqrt(3))$ inside $CC$.
+ Count the $QQ$-embeddings of $QQ(root(4,2))$ into $CC$ and into $RR$. How many are automorphisms of the given real field?
+ For $a=root(3,2)$ and the $omega$ of the diagram, can an embedding $QQ(a) -> CC$ send $a$ to $omega a$ and $a^2$ to $omega a^2$? Explain.
+ Show any $F$-embedding $E -> E$ is surjective if $[E:F]$ is finite. Give an example of failure for $F(t)$ by substituting $t^2$ for $t$.
][
+ Since $sigma(n dot 1)=n dot 1$ in the target, vanishing of a multiple of one in the source implies vanishing in the target. Injectivity gives the reverse implication. Thus the first positive vanishing multiple, if any, is identical. The two named fields have characteristics zero and five, respectively.
+ We have $CC=RR(i)$ and $x^2+1$ is minimal over $RR$. Its two roots give exactly two maps, namely $a+b i mapsto a+b i$ and $a+b i mapsto a-b i$. Both square to the identity and so are surjective.
+ Over $QQ$ the polynomial $(x-1)^2-3$ is minimal and has roots $1+sqrt(3)$ and $1-sqrt(3)$. Over $QQ(sqrt(3))$ the minimal polynomial is $x-z$, leaving only $z$. Conjugacy depends on the fixed field.
+ The minimal polynomial $x^4-2$ has roots $alpha,-alpha,i alpha,-i alpha$ for $alpha=root(4,2)$. Four maps land in $CC$ and two in $RR$. Both real images generate the original field and hence give automorphisms. Nonreal images cannot lie in it.
+ An embedding preserves multiplication. The prescribed first image forces $a^2 mapsto (omega a)^2=omega^2 a^2$. This differs from $omega a^2$ since $a!=0$ and $omega!=omega^2$. Thus no such embedding exists.
+ An $F$-embedding is linear over $F$ by the addition and product rules. It sends a basis to an independent list of the same finite length, which must span since no longer independent list exists. In $F(t)$ substitution $t mapsto t^2$ is injective because a nonzero polynomial stays nonzero when all exponents double. Its image $F(t^2)$ is proper by the odd and even exponent argument of Lesson 3.
]

= A home for all the roots

Adjoining the real cube root of two gives a field containing exactly one root of $x^3-2$. If we want all three roots, we must also include their ratios. These ratios are cube roots of unity. Does adjoining roots in a different order change the final field or its degree?

== Existence by successive division

A positive-degree polynomial $f in F[x]$ *splits over* $L\/F$ if it is a product of linear polynomials times its leading coefficient in $L[x]$. Repetitions are allowed. An extension $L\/F$ is a *splitting field* of $f$ if $f$ splits there and $L$ is generated over $F$ by the roots. Thus there is no proper intermediate field over which the polynomial already splits.

A splitting field exists and is finite over $F$. Choose a monic irreducible factor $q$ of $f$. If $q$ is linear, take its root $alpha$ in $F$. Otherwise pass to $F[x]\/(q)$ where the class of $x$ provides a root $alpha$. In either case $f=(x-alpha)g$ over the field now reached. Repeat with the lower-degree $g$. After at most $deg f$ steps all roots have appeared and only roots have been adjoined.

#idea[A first degree bound][
  For $n=deg f$ the first step has degree at most $n$. The remaining factor has degree $n-1$ over the enlarged field. Further steps therefore have degrees at most $n-1,n-2,dots,1$. The tower law gives $[L:F]<=n!$. A repeated root or a factor already split at an earlier stage can lower this bound considerably.
]

A finite list of positive-degree polynomials has a common splitting field by taking their product. This is because a divisor of a split polynomial also splits, by unique factorization over the larger field. We can therefore place all roots needed for a finite calculation in a single finite extension.

#plate[
  #image("../art/fields-splitting.svg", width: 93%, alt: "Two towers from the rationals reach the same field generated by the real cube root of two and omega. Their step degrees are 3 then 2, or 2 then 3.")
][The left route adjoins a root first. The right route starts with the ratio of two distinct roots. Both routes have degree six.]

#worked[Find a splitting field of a cubic][
  For $a=root(3,2)$ and $omega=(-1+i sqrt(3))/2$, the roots of $x^3-2$ are $a,omega a,omega^2 a$. They lie in $L=QQ(a,omega)$ and generate $L$ since $(omega a)/a=omega$. We have $[QQ(a):QQ]=3$. The roots of $x^2+x+1$ are nonreal, so neither lies in $QQ(a) subset.eq RR$. Thus the polynomial remains irreducible there and adjoining $omega$ contributes degree two. Hence $[L:QQ]=6$.

  Along the other route, $[QQ(omega):QQ]=2$. The remaining degree for adjoining $a$ must be three. In particular $x^3-2$ is irreducible over $QQ(omega)$, a fact obtained without testing possible roots in that field.
]

== Extend a partially specified embedding

Suppose $f in F[x]$ splits in $L$, and $E$ is generated over $F$ by some roots $alpha_1,dots,alpha_s$ of $f$, possibly in another field. Let $K$ be an intermediate field of $E\/F$ and $sigma:K -> L$ an $F$-embedding. We claim $sigma$ extends to an $F$-embedding of $E$ into $L$.

The difficulty is that the minimal polynomial of a new root over $K$ may have coefficients moved by $sigma$. Take the first generator $alpha_1$ with minimal polynomial $m$ over $K$. We know $m ∣ f$ in $K[x]$. Transferring coefficients gives $sigma m ∣ f$ because $f$ has coefficients fixed by $sigma$. Since $f$ splits in $L$, so does $sigma m$. Choose any of its roots in $L$. Lesson 7 extends $sigma$ to $K(alpha_1)$. Repeat with each remaining generator until the domain is $E$.

The argument also works if the base map is an isomorphism $sigma_0:F -> F'$ and $L$ is a field over $F'$ where $sigma_0 f$ splits. At each step the image of the larger polynomial is then $sigma_0 f$. This version lets us compare constructions over different copies of the same coefficient field.

#idea[Uniqueness up to isomorphism][
  If $E\/F$ is a splitting field of $f$ and $L\/F'$ a splitting field of $sigma_0 f$, then $sigma_0$ extends to an isomorphism $E -> L$. First extend across the generators to get an embedding. Applying it to a full linear factorization of $f$ in $E[x]$ yields a full linear factorization of $sigma_0 f$ in $L[x]$. Every root in $L$ must occur in that list, because a product can vanish only when one factor vanishes. The image therefore contains all generators of $L$ and is the whole field.
]

Different choices of an image for a root may give different isomorphisms. If both splitting fields are already subfields of one common field with the same base field, they are actually equal as subsets. The two lists of roots in that common field coincide and generate both.

#practice[
+ Find the splitting field and degree over $QQ$ of $(x^2-2)(x^2-3)$. Compare with the general factorial bound.
+ Find the splitting field and degree of $x^4-2$ over $QQ$. Give an explicit basis over $QQ$.
+ For $f=(x^2+1)^3$ over $RR$ find the splitting field and degree. Why does a repeated factor add no further generators?
+ In the four-element field of Lesson 2, show $x^2+x+1$ already splits. List its two roots in terms of $alpha$ and verify their product.
+ How many $QQ$-embeddings $QQ(a,omega) -> CC$ take $a$ to $omega a$ for the cubic example? Explain why either choice for the image of $omega$ is possible.
+ Let $E\/F$ be finite. Show that there is a finite extension $L\/E$ obtained by adjoining roots such that every $F$-embedding of an intermediate field $K$ of $E\/F$ into $L$ extends to an embedding $E -> L$.
][
+ The four roots are $plus.minus sqrt(2),plus.minus sqrt(3)$, so the splitting field is $QQ(sqrt(2),sqrt(3))$ of degree four by Lesson 4. The factorial bound is $4! = 24$, much larger because the polynomial already factors into two quadratics.
+ Put $b=root(4,2)$. The roots $b,-b,i b,-i b$ generate $QQ(b,i)$ since $i=(i b)/b$. The real subfield $QQ(b)$ has degree four, and $x^2+1$ has no root there. Adjoining $i$ doubles the degree to eight. A basis is $1,b,b^2,b^3,i,i b,i b^2,i b^3$ by multiplying the step bases.
+ The distinct roots are $i$ and $-i$. Adjoining $i$ gives $CC$ of degree two over $RR$. A repeated linear factor supplies the same root again.
+ We have $alpha^2=alpha+1$ and $alpha^3=1$. Substitution gives #box[$(alpha+1)^2+(alpha+1)+1=alpha^2+alpha+1=0$] in characteristic two. The distinct roots $alpha,alpha+1$ have product $alpha^2+alpha=1$.
+ The image of $a$ uniquely determines the base embedding of $QQ(a)$. The minimal polynomial of $omega$ over that field is $x^2+x+1$, whose rational coefficients remain fixed. Its two distinct roots $omega,omega^2$ supply exactly two extensions by Lesson 7.
+ Take a finite $F$-basis of $E$. Its members are algebraic and generate $E$. Adjoin to $E$ the missing roots of the product of their minimal polynomials over $F$. This gives a finite extension. Apply the extension argument to this product.
]

= When roots coincide

A degree-three polynomial has three roots if we count multiplicities in a splitting field. An embedding must choose an actual image for a generator. Three copies of one root give it just one choice. Is this possible for an irreducible polynomial? The answer changes with the characteristic of the base field.

#plate[
  #image("../art/fields-repeated.svg", width: 91%, alt: "In characteristic three, x³ − x splits into three different roots 0, 1 and −1. The polynomial x³ − t has only beta with beta cubed equal to t, repeated three times.")
][The right-hand polynomial has coefficients in $FF_3 (t)$, with $t$ an indeterminate. It splits only after we allow a cube root of $t$.]

== Detect repetition before finding the roots

The *formal derivative* of $f=sum_(j=0)^n a_j x^j$ is
$ f'=sum_(j=1)^n j a_j x^(j-1). $
Here $j$ acts by repeated addition in the field. This is an algebraic rule. For example $x^3$ has derivative zero in characteristic three. Differentiation is additive and satisfies $(f g)'=f'g+f g'$. To verify the product rule, check $x^i x^j=x^(i+j)$ first, where the coefficient $i+j$ is the sum of the two contributions. Constants differentiate to zero, and distributivity extends the rule to arbitrary polynomial products.

A root $alpha$ has *multiplicity* $r$ if $f=(x-alpha)^r h$ with $h(alpha)!=0$. Then
$ f'=r(x-alpha)^(r-1)h+(x-alpha)^r h'. $
For $r=1$ this takes the nonzero value $h(alpha)$ at $alpha$. For $r>=2$ both terms vanish there. Thus a root repeats exactly when it is also a root of the formal derivative.

Call a positive-degree polynomial *separable* if all its roots in a splitting field are distinct. Our criterion becomes $gcd(f,f')=1$.

Indeed a Bézout combination equal to one prevents a common root in every extension. Conversely a nonconstant gcd divides $f$ and therefore has a root in the splitting field of $f$. This root is common to $f$ and $f'$.

#worked[Check the same integer polynomial in two fields][
  Take $f=x^3-2$. Over $QQ$ the derivative $3x^2$ can vanish only at zero, which is not a root of $f$. The polynomial is separable. Over $FF_3$ the reduction is #box[$x^3+1=(x+1)^3$] by the characteristic-three binomial rule. The derivative vanishes identically, agreeing with the triple root.
]

== Irreducible polynomials

If $f$ is irreducible, its gcd with $f'$ is one unless $f$ divides $f'$. A nonzero derivative has smaller degree, so the only way an irreducible polynomial can have a repeated root is for $f'=0$. In characteristic zero this never happens for a positive-degree polynomial. In characteristic $p$, the derivative vanishes exactly when every nonzero term has exponent divisible by $p$. Thus
$ f(x)=a_0+a_1 x^p+a_2 x^(2p)+dots+a_s x^(s p). $

If each $a_i$ has a $p$th root $b_i$ in $F$, the binomial identity of Lesson 1 turns this into $(b_0+b_1 x+dots+b_s x^s)^p$. Such a positive-degree polynomial cannot be irreducible. This proves the following criterion.

#idea[Perfect fields][
  A field is *perfect* if every irreducible polynomial over it is separable. All characteristic-zero fields are perfect. In characteristic $p$, surjectivity of the map $a mapsto a^p$ suffices for perfection. In particular all finite fields are perfect, since this map is injective by Lesson 1 and an injection of a finite set into itself is surjective.
]

The map $a mapsto a^p$ is called the *Frobenius* map. It is an embedding of a field of characteristic $p$ into itself since it preserves addition, products and one. Surjectivity can fail in an infinite field.

#block(breakable: false)[
== An inseparable extension of degree three

Let $u$ be an indeterminate over $FF_3$ and put $t=u^3$. The smaller field $F=FF_3 (t)$ inside $E=FF_3 (u)$ consists of rational functions in $u^3$. The variable $t$ is itself transcendental over $FF_3$, since a nonzero polynomial in it gives a nonzero polynomial in $u$ with exponents tripled.

We have $[E:F]=3$ by the distinct residue classes of exponents in Lesson 4. Thus $x^3-t$ is the minimal polynomial of $u$ over $F$. It is irreducible, yet in $E[x]$ it equals $(x-u)^3$. There is just one $F$-embedding of $E$ into its splitting field, the identity. Every image of $u$ must equal that one root.
]

#worked[Why the missing cube root matters][
  Were $t$ a cube in $F$, say $v^3=t$, then $(u-v)^3=u^3-v^3=0$ would force #box[$u=v$] in a field. But $u$ has degree three over $F$. Thus Frobenius on $F$ actually misses $t$. Passing to the larger field supplies the missing root without supplying any other conjugate.
]

#practice[
+ In $FF_5 [x]$ compute the formal derivative of $x^(10)+2x^6+3x^5+x+4$. Is the original polynomial separable? Find a common root if one exists.
+ Let $q=p^n$ with $p$ prime and $n>=1$. Prove that $x^q-x$ has exactly $q$ distinct roots in its splitting field over $FF_p$.
+ For the polynomial $x^4-1$, compare root multiplicities over $QQ$ and over $FF_2$.
+ Prove that over a field of characteristic $p$, an irreducible polynomial of degree not divisible by $p$ is separable.
+ Generalize the example to $E=FF_p (u)$ over $F=FF_p (u^p)$ and prove every element of $E$ has a $p$th power in $F$.
+ Show that for $a in F$ in characteristic $p$, $x^p-a$ is either irreducible or a $p$th power of a linear polynomial over $F$. Deduce that perfection in positive characteristic requires surjectivity of Frobenius.
][
+ The derivative is $2x^5+1$, since ten and five vanish and twelve reduces to two. Over $FF_5$, $2x^5+1=2(x-2)^5$ because $2^5=2$ and $-4=1$. Thus only two could be a common root. At two, the original gives #box[$4+2 dot 4+3 dot 2+2+4=24$], which is four modulo five. Hence there is no common root and the polynomial is separable.
+ The formal derivative is $q x^(q-1)-1=-1$, since $p ∣ q$. It has no root. The degree-$q$ polynomial therefore has no repeated factor in its splitting field, giving $q$ distinct roots.
+ Over $QQ$ the derivative $4x^3$ vanishes only at zero, which misses the original polynomial. Its four complex roots $1,-1,i,-i$ are simple. In characteristic two, $x^4-1=(x-1)^4$ by applying Frobenius twice. One is the only root with multiplicity four.
+ The derivative has nonzero leading term because the degree survives in the field. Its degree is lower than the original, so it is coprime to the irreducible polynomial. The criterion gives separability.
+ The degree is $p$ by the exponent argument of Lesson 4. The minimal polynomial $x^p-u^p$ factors as $(x-u)^p$ over $E$. For $z=f(u)/g(u)$ with coefficients in $FF_p$, Frobenius fixes the prime field because it fixes one. Thus $z^p=f(u^p)/g(u^p)$ lies in $F$.
+ In a splitting field choose a root $b$, so the polynomial is $(x-b)^p$. A monic proper factor of positive degree $k<p$ over $F$ would have to be $(x-b)^k$. Its next coefficient $-k b$ lies in $F$, and $k$ is invertible there. Hence $b in F$. Thus if $a$ has no $p$th root in $F$, the polynomial is irreducible and inseparable. A perfect field excludes this possibility for every $a$.
]

= How large can a finite field be?

We have seen fields with two, three, four and five elements. Six is harder. Arithmetic modulo six allows zero divisors, but perhaps a different rule on a set of six elements would work. To decide, look first at the additive coordinates forced by the field axioms, then at a polynomial forced by multiplication.

== A necessary size

A finite field $L$ has characteristic a prime $p$ and contains $FF_p$. Choose a basis over $FF_p$. This basis is finite because the entire finite set $L$ spans itself. If the basis has length $n$, every element has a unique list of $n$ coefficients with $p$ choices each, so $abs(L)=p^n$. This excludes six and every size with more than one prime divisor.

Put $q=abs(L)$. If $a!=0$, multiplying by $a$ permutes the $q-1$ nonzero elements of $L$. Let $P$ be their product. Then $a^(q-1)P=P$, since multiplication of all $q-1$ factors by $a$ merely reorders them. We can cancel $P!=0$. Thus every nonzero element satisfies $a^(q-1)=1$ and every element, including zero, satisfies $a^q=a$.

#idea[Construct a field of order $p^n$][
  Fix any prime $p$ and positive integer $n$. Take a splitting field $L$ of #box[$f=x^q-x$] over $FF_p$, where $q=p^n$. Its derivative is $-1$, so it has exactly $q$ distinct roots in $L$. Let $S$ be this root set.

  The map $a mapsto a^q$ is Frobenius applied $n$ times. Thus it preserves sums, products and one. Its fixed elements include zero and one and are closed under subtraction, multiplication and inversion of nonzero elements. The fixed elements are precisely $S$, so $S$ is a field. Since $L$ is generated by these roots over the prime field, $S=L$ and $L$ has exactly $q$ elements.
]

Conversely a field with $q=p^n$ elements has characteristic $p$ by uniqueness of integer prime factorization, and all its elements are roots of this same polynomial. They form the whole list since the degree is $q$. Thus it too is a splitting field. By Lesson 8 any two fields of order $q$ are isomorphic. We write $FF_q$ for a field of this size. An isomorphism may require a choice of a root, so coordinates in two displays need not coincide automatically.

== Compare two constructions of eight elements

#worked[Choose an image for a generator][
  Over $FF_2$ let $f=x^3+x+1$ and $g=x^3+x^2+1$. Neither cubic has a root at zero or one, so both quotient rings are fields of size eight. Write $alpha$ for the class of $x$ modulo $f$ and $beta$ for its class modulo $g$.

  To map the second field into the first, notice $g(x)=x^3 f(1/x)$ after simplifying. Therefore $g(alpha^(-1))=0$. The map $beta mapsto alpha^(-1)$ extends uniquely to an embedding. By equality of finite sizes it is onto. The inverse of $alpha$ is $alpha^2+1$ since #box[$alpha^3+alpha=1$].
]

A calculation using an indeterminate class such as $alpha$ depends on its defining equation. For instance $alpha^3=alpha+1$ and $beta^3=beta^2+1$, so merely matching the displayed letters would give the wrong map.

== Which smaller fields occur?

If $K$ is a subfield of $FF_(p^n)$, it contains the prime field. For $d=[K:FF_p]$ we have $abs(K)=p^d$ and $d ∣ n$ by the tower law. Moreover all its elements satisfy $x^(p^d)=x$. There is room for only $p^d$ roots of that polynomial, so a subfield of this size, if it exists, is unique inside the fixed larger field.

#plate[
  #image("../art/fields-subfields.svg", width: 88%, alt: "The subfields of the field of size 2 to the twelfth have sizes 2, 2², 2³, 2⁴, 2⁶ and 2¹². Their degrees are the divisors 1, 2, 3, 4, 6 and 12 ordered by divisibility.")
][Moving upward means passing to a larger subfield on the left and to a multiple of the degree on the right. Lines show inclusions with no intervening subfield.]

#block(breakable: false)[
For sufficiency let $d ∣ n$ and put $n=k d$. Take a splitting field of $x^(p^d)-x$ over $FF_(p^n)$. Each root $a$ satisfies $a^(p^d)=a$. Iterating this equation $k$ times gives $a^(p^n)=a$. But all $p^n$ roots of this second equation are already in the original field. Thus all $p^d$ distinct roots of the first equation lie there too. They form a subfield by the same fixed-element proof as before.
]

#idea[Subfield test][
  Inside $FF_(p^n)$ there is one subfield of size $p^d$ for each positive divisor $d$ of $n$ and no others. For divisors $d,e$ the first subfield is contained in the second exactly when $d ∣ e$, by applying the same result inside the second subfield.
]

In the diagram the fields of degrees four and six meet in degree two. The smallest field containing both has degree twelve. The intersection must correspond to the greatest common divisor and the field they generate to the least common multiple, since these two operations describe greatest common subfields and smallest common overfields.

#practice[
+ Which of the sizes $8,12,16,25,27,45,49,64$ can occur for fields? Give the characteristic in each possible case.
+ Let $L$ have 81 elements. List its subfields and give the degree of $L$ over each one.
+ In a field of 64 elements, how many elements solve $x^4=x$? How many solve $x^8=x$? How many solve both?
+ In the worked example, prove that no isomorphism between the two fields sends $beta$ to $alpha$. Where does the chosen map send $beta^2+beta$?
+ For divisors $d,e$ of $n$, prove that the fields of sizes $p^d$ and $p^e$ inside $FF_(p^n)$ have intersection of size $p^(gcd(d,e))$ and generate a field of size $p^(lcm(d,e))$.
+ Suppose $L$ has $q$ elements. Prove $x^q-x=product_(a in L)(x-a)$ and use its coefficient of $x$ to find the product of all nonzero elements of $L$.
][
+ The prime powers are $8=2^3$, $16=2^4$, $25=5^2$, $27=3^3$, $49=7^2$ and #box[$64=2^6$]. Their characteristics are respectively two, two, five, three, seven and two. Twelve and 45 each have two distinct prime divisors, so neither works.
+ Since $81=3^4$, the subfield degrees over $FF_3$ are $1,2,4$. The sizes are $3,9,81$ and the degrees of $L$ over them are $4,2,1$ by the tower law.
+ Both two and three divide six, so the solution fields have sizes $2^2=4$ and $2^3=8$. Their intersection has degree dividing both two and three, hence degree one over $FF_2$. Exactly two elements solve both equations.
+ #block(breakable: false)[Sending $beta$ to $alpha$ would require $g(alpha)=0$ along with $f(alpha)=0$. Subtraction gives $alpha^2+alpha=0$, which would force $alpha=0$ or one. Neither is a root. Under the specified map $beta mapsto alpha^2+1$, the image of $beta^2+beta$ is $alpha^4+alpha^2$. Since #box[$alpha^4=alpha^2+alpha$], this equals $alpha$.]
+ The intersection corresponds to a degree dividing $d$ and $e$. The subfield of degree $gcd(d,e)$ lies in both and contains all other such common subfields. The generated field corresponds to a degree divisible by both, and the subfield of degree $lcm(d,e)$ lies in the ambient field because $d,e ∣ n$. It contains both fields and lies in every common overfield inside the ambient field. The size formulas follow.
+ Both polynomials are monic of degree $q$ with the same $q$ distinct roots, so they agree. Remove the factor $x$ and compare constants to obtain #box[$-1=(-1)^(q-1) product_(a!=0)a$]. For odd $q$ the exponent is even. For even $q$ the characteristic is two and $-1=1$. Thus the product is always $-1$ in $L$.
]

= Two cycles in a finite field

In a finite field the nonzero elements can all be obtained by repeated multiplication by one suitably chosen element. There is another operation, raising to the characteristic power, that arranges these same elements into families of roots. We will use the first cycle to choose a field generator and the second to recover its minimal polynomial.

== Orders and coprime products

The nonzero elements of a field form a commutative group $F^times$ under multiplication. In a finite subgroup $G$, define the *order* of $a$ as the least $m>=1$ with $a^m=1$. Such an $m$ exists since powers repeat and are cancellable. Division by $m$ shows $a^k=1$ exactly when $m ∣ k$. The powers $1,a,dots,a^(m-1)$ are distinct, since equality of two would give a smaller positive power equal to one.

If $a$ has order $m$ and $d ∣ m$, then $a^(m/d)$ has order $d$. Indeed $m ∣ (m/d) k$ exactly when $d ∣ k$. If $a,b$ have coprime orders $m,n$, then $a b$ has order $m n$. The $m n$th power is one. Conversely if $(a b)^k=1$, then $a^k=b^(-k)$. The common value raised to $m$ or $n$ is one, so its order divides both and must be one. Thus $m ∣ k$ and $n ∣ k$, forcing $m n ∣ k$.

#idea[Every finite subgroup of a field's multiplicative group is cyclic][
  Let $D$ be the least common multiple of the orders of all members of $G$. For each prime power $p^e$ appearing to its full exponent in $D$, some element has order divisible by $p^e$. Raise it to a suitable power as above to get an element of order exactly $p^e$. Multiply these chosen elements. Their orders are pairwise coprime, so the product has order $D$. For $D=1$ use the identity.

  Hence $D<=abs(G)$ by distinctness of the powers. Every member of $G$ is a root of $x^D-1$, so $abs(G)<=D$ by the polynomial root bound. Equality follows. The chosen product generates $G$ by its powers, which is the definition of cyclic.
]

In particular $FF_q^times$ has a generator $gamma$ of order $q-1$. Any subfield containing it contains every nonzero element and also zero. Thus $FF_q=FF_p (gamma)$ for $q=p^n$, and the minimal polynomial of $gamma$ over $FF_p$ has degree $n$. This proves that monic irreducible polynomials of every positive degree exist over every prime field.

== The Frobenius orbit of an element

Let $L=FF_(p^n)$ and $sigma(z)=z^p$. This is an automorphism by Lesson 9. Its $n$th iterate is the identity because $z^(p^n)=z$. Its fixed field consists of exactly $FF_p$, since these $p$ elements already account for every root of $x^p-x$.

Given $a in L$, let $d$ be the first positive integer with $sigma^d (a)=a$. The orbit $a,sigma(a),dots,sigma^(d-1)(a)$ consists of $d$ distinct elements. We claim the monic polynomial
$ h(x)=product_(j=0)^(d-1) (x-sigma^j (a)) $
is exactly $m_(a,FF_p)$. Applying $sigma$ to its coefficients permutes the factors cyclically. Hence each coefficient is fixed by $sigma$ and lies in $FF_p$. Conversely any polynomial over $FF_p$ vanishing at $a$ vanishes at every member of this orbit, by repeatedly applying $sigma$. Its degree, if nonzero as a polynomial, is at least $d$. Therefore $h$ has the least possible degree and is minimal.

#plate[
  #image("../art/fields-orbits.svg", width: 91%, alt: "Squaring in the field of eight elements cycles alpha, alpha squared, alpha to the fourth, and separately cycles alpha cubed, alpha to the sixth, alpha to the fifth.")
][Here $alpha^3=alpha+1$. The two cycles give two irreducible cubics. The missing field elements zero and one each form a cycle of length one.]

#worked[Read the cubics from squaring][
  In $FF_8$ let $alpha$ be a root of $x^3+x+1$. Since its order divides seven and $alpha!=1$, it has order seven. Squaring doubles the exponent modulo seven, giving exactly the cycles in the picture. The first orbit yields the defining cubic. The second contains $alpha^6=alpha^(-1)$ and therefore gives the reciprocal cubic $x^3+x^2+1$ by Lesson 10.

  We can now factor the full fixed-point equation over the prime field,
  $ x^8-x=x(x+1)(x^3+x+1)(x^3+x^2+1). $
  Each factor accounts for one orbit, and all eight roots occur exactly once.
]

== All automorphisms of a finite field

The maps $1,sigma,dots,sigma^(n-1)$, where $1$ denotes the identity map, give $n$ distinct automorphisms of $L$. Indeed $sigma^k$ with $0<k<n$ cannot fix the whole field because $x^(p^k)-x$ has degree less than $p^n$. If two listed powers were equal, cancelling the smaller iterate would contradict this observation.

Every automorphism fixes the prime field. Since $L=FF_p (gamma)$ with $gamma$ of degree $n$, an embedding is determined by one of at most $n$ possible images of $gamma$. The listed automorphisms exhaust the possibilities. Under composition they form a cyclic group of order $n$ generated by Frobenius.

#practice[
+ If $a$ has order twelve, determine the orders of $a^3,a^4,a^8$. Prove the general formula for the order of $a^k$.
+ In $FF_9$, what is the order of the multiplicative group? What is the order of the automorphism group? Describe its nonidentity map.
+ Count the elements of degrees one, two and four over $FF_2$ inside $FF_16$. Hence count the monic irreducible quartics over $FF_2$.
+ Let $sigma(z)=z^2$ on $FF_64$. Determine the fixed elements of $sigma^2$ and $sigma^3$. How many elements are fixed by both?
+ Prove that $x^(p^n)-x$ over $FF_p$ is the product, each factor once, of all monic irreducible polynomials whose degrees divide $n$.
+ Use the preceding factorization to count the monic irreducible cubics over $FF_p$. Check your formula against the diagram.
][
+ In general if $a$ has order $m$, then $(a^k)^r=1$ exactly when $m ∣ k r$. Dividing by $gcd(m,k)$ shows the least positive $r$ is $m/gcd(m,k)$. With $m=12$ this gives four, three and three respectively.
+ The eight nonzero elements form a cyclic group under multiplication. Since $9=3^2$, the automorphism group has order two. Its nonidentity member is $z mapsto z^3$, which fixes exactly $FF_3$.
+ The possible degrees divide four. Two elements are in $FF_2$. The unique $FF_4$ contains two further elements, each of degree two. All $16-4=12$ remaining elements have degree four. Each degree-four orbit has four members, giving three monic irreducible quartics. Conversely any such quartic has a root in a field of order sixteen by its quotient construction and therefore in the given field by isomorphism.
+ The fixed equations are $z^4=z$ and $z^8=z$. They define the unique subfields of sizes four and eight, respectively, since both two and three divide six. Both equations hold exactly on the intersection of degree $gcd(2,3)=1$, giving two elements.
+ A root of any irreducible factor belongs to the field of size $p^n$, so its simple degree divides $n$. Conversely a degree-$d$ irreducible with $d ∣ n$ has a root in its quotient field of size $p^d$. Identify that field with the subfield of this size inside $FF_(p^n)$. The root then satisfies $x^(p^n)-x$, so the irreducible polynomial divides it. The derivative $-1$ rules out repeats.
+ At $n=3$ only degrees one and three occur. There are $p$ monic linear factors. If there are $N$ monic irreducible cubics, then $p^3=p+3N$ by degrees. Hence $N=(p^3-p)/3$, giving two for $p=2$, as drawn.
]

= One generator for a separable field

The field $QQ(sqrt(2),sqrt(3))$ has degree four. In Lesson 4 we recovered both square roots from their sum by also using its reciprocal. That trick depended on a difference of squares equal to one. There is a more general way to choose a single generator. Find an element whose images distinguish every possible embedding of the field.

== Count choices in a tower

An algebraic element is *separable over $F$* if its minimal polynomial over $F$ is separable. An algebraic extension is *separable* if every element is separable over the base field. In particular every algebraic extension of a perfect field is separable.

Suppose $E=F(a_1,dots,a_r)$ is finite over $F$. Choose a splitting field $L$ of the product of the minimal polynomials of these generators over $F$. We may start with $E$ and adjoin missing roots as in Lesson 8. Consider the tower with $K_0=F$ and $K_i=F(a_1,dots,a_i)$.

Given an $F$-embedding of $K_(i-1)$ into $L$, possible images of $a_i$ are the distinct roots of its transferred minimal polynomial over $K_(i-1)$. This polynomial splits in $L$ because it divides the original minimal polynomial over $F$ after transfer. Thus the number of continuations is at most $[K_i:K_(i-1)]$. If $a_i$ was separable over $F$, the original polynomial has no repeated roots, so its transferred divisor has none either. In that case this step contributes exactly its degree.

#idea[Count embeddings by multiplying the choices][
  There are at most $[E:F]$ distinct $F$-embeddings $E -> L$, by the tower law. The same upper bound holds in any target field since the number of roots can only decrease. If the generators are all separable over $F$, the splitting field $L$ chosen above receives exactly $[E:F]$ embeddings.
]

#block(breakable: false)[
== A test for every element at once

Suppose there are $[E:F]$ distinct $F$-embeddings of $E$ into one field. Fix #box[$z in E$]. Each restriction to $F(z)$ extends in at most $[E:F(z)]$ ways. This follows by the same counting argument starting with that restriction and adjoining generators of $E$ over $F(z)$. If $d$ is the number of distinct restrictions, we have
$ [E:F]<=d [E:F(z)], quad d<=[F(z):F]. $
The tower law forces $d=[F(z):F]$. Thus $z$ has as many distinct conjugates as its degree, and all its conjugates occur in the target. Since $z$ was arbitrary, $E\/F$ is separable.
]

We have proved that a finite extension is separable exactly when it has a full set of embeddings into some extension field. We have also proved that it suffices to check separability of any generating list. This last fact is useful when we can describe the generators much more easily than the general element.

#worked[A count that stops short][
  Over $F=FF_3 (t)$ adjoin a root $u$ of $x^3-t$, giving the degree-three extension from Lesson 9. Next adjoin a root $i$ of $x^2+1$. This step has degree two. If a fraction $f(u)/g(u)$ in $FF_3 (u)$ squared to $-1$, then $f^2=-g^2$. Comparing leading coefficients would give $1=-1$ because the only nonzero square in $FF_3$ is one.

  In $FF_3 (u,i)$ every $F$-embedding fixes $u$, since $x^3-t=(x-u)^3$. It can send $i$ to $i$ or $-i$. The two steps have degrees three and two but yield just $1 dot 2=2$ embeddings. Later steps contribute at most their degrees. Every finite extension of $F$ containing $u$ remains inseparable.
]

== Separate the possible images

A *primitive element* for $E\/F$ is an element $z$ such that $E=F(z)$. Here primitive refers to field generation. Generating the multiplicative group of a finite field is a stronger condition that also suffices.

#plate[
  #image("../art/fields-primitive.svg", width: 93%, alt: "Four lines give the values plus or minus √2 plus c times plus or minus √3. They meet at c = 0 or at c = ±√(2/3). At c = 1 the four points are distinct.")
][The lines plot all sign choices in $plus.minus sqrt(2) plus.minus c sqrt(3)$. For rational $c$ these are the four embedding values. At $c=1$ all four differ.]

Let $E=F(a,b)$ be a separable extension of finite degree $n$. Choose $n$ distinct embeddings $sigma_1,dots,sigma_n$ into a common splitting field. For $c in F$, two images of $z=a+c b$ agree exactly when
$ sigma_i (a)-sigma_j (a)=c(sigma_j (b)-sigma_i (b)). $
If the two values on $b$ differ, at most one $c$ can cause this collision. If they agree, the values on $a$ differ, since agreement on both generators would make the embeddings equal. Thus every pair excludes at most one value of $c$.

#block(breakable: false)[
When $F$ is infinite we can avoid the finitely many excluded values. The chosen $z$ then has $n$ distinct images and therefore degree at least $n$ over $F$. Since $z in E$, its degree is at most $n$. Thus $[F(z):F]=[E:F]$ and the tower law gives $F(z)=E$.
]

#idea[Primitive element theorem][
  Every finite separable extension $E\/F$ has a primitive element. For infinite $F$, take a finite generating list, for example a basis. Combine the first two generators as above. The subfield they generate is separable since all its elements lie in $E$. Repeat until only one generator remains. For finite $F$, the field $E$ is finite too by counting coordinates. A generator of its multiplicative group generates the field by Lesson 11.
]

#worked[Choose the coefficient in the diagram][
  The field of the two square roots is separable of degree four. There are four embeddings, and they must realize all four sign choices because the images of the generators determine each map. At $c=0$ the two images for a fixed sign on $sqrt(2)$ coincide. A collision involving a change of both signs needs $c=plus.minus sqrt(2/3)$, neither rational. Hence every nonzero rational $c$ gives a primitive element in this example.
]

#block(breakable: false)[
== A finite extension with no single generator

Take two independent indeterminates $u,v$ over $FF_p$. This means two-variable polynomials are equal only if all coefficients agree. Let $E=FF_p (u,v)$ be the field of fractions of these polynomials and let $F=FF_p (u^p,v^p)$. Adjoining $u$ and then $v$ takes at most degree $p$ per step because their $p$th powers lie in $F$.

The $p^2$ elements $u^i v^j$ for $0<=i,j<p$ are independent over $F$. Indeed, clear denominators in a proposed relation. Every monomial arising from the coefficient of $u^i v^j$ has exponent pair congruent to $(i,j)$ modulo $p$. No other pair in the list can contribute to those terms. Thus all coefficients vanish and $[E:F]=p^2$.

Every $z in E$ satisfies $z^p in F$ by Frobenius on its numerator and denominator. Hence $z$ has degree at most $p$ over $F$, and no single $z$ can generate $E$. Separability in the theorem is doing real work.
]

#practice[
+ A finite extension $E\/F$ has degree twelve and $z in E$ has degree four. How many $F$-embeddings of $E$ into one field can give $z$ the same image? Give a condition ensuring that each possible image occurs this many times.
+ Count the embeddings of $QQ(sqrt(2),root(3,3))$ into $CC$ over $QQ$. How many have real image?
+ In the extension of the diagram, find the minimal polynomial of $sqrt(2)+2 sqrt(3)$. Justify why the computed polynomial is minimal.
+ Explain why the argument that excludes finitely many coefficients $c$ cannot by itself prove the theorem over a finite base field. Does the conclusion still hold there?
+ In $FF_16$ count the elements generating the field over $FF_2$ and compare with the number generating its multiplicative group.
+ Suppose $F subset.eq K subset.eq E$ are finite steps. Prove that separability of $E\/F$ implies separability of both steps. Then prove the converse by counting embeddings.
][
+ The restriction to $F(z)$ is determined by that image. Each such restriction extends at most $[E:F(z)]=12/4=3$ times. If the target receives twelve embeddings, there must be four images of $z$ and each must give three extensions, since no image can supply more. This occurs for a separable extension in a splitting field for the generators.
+ The generators have coprime degrees two and three by Eisenstein, so the degree is six. Characteristic zero ensures separability, and $CC$ contains all roots. The six embeddings use all two choices for $sqrt(2)$ and three choices for $root(3,3)$. Exactly one cube root is real, so exactly two embeddings have real image.
+ Put $z=sqrt(2)+2 sqrt(3)$. Squaring gives $z^2=14+4 sqrt(6)$ and hence #box[$(z^2-14)^2=96$]. The polynomial is $x^4-28x^2+100$. The coefficient two is nonzero rational, so the worked example proves $z$ generates the degree-four field. Its degree forces minimality.
+ A finite list of excluded values may cover a finite field. The proof relying on an infinite supply of coefficients then gives no remaining choice. The conclusion holds by the separate finite case, since the finite extension has a cyclic multiplicative group.
+ A field generator must be outside every proper subfield. The proper subfields are contained in $FF_4$, leaving twelve elements. In the multiplicative group of order fifteen, the powers of one generator have order fifteen exactly for exponents coprime to fifteen. Among residues $0,dots,14$, the eight choices are $1,2,4,7,8,11,13,14$. Thus four field generators fail to generate the multiplicative group.
+ Elements of $K$ are already separable over $F$ in the forward direction. A minimal polynomial over $K$ divides the one over $F$, so it remains separable. Conversely take a target splitting the base-field minimal polynomials of generators for both steps. There are $[K:F]$ embeddings of $K$ into it. At each subsequent adjoining step the minimal polynomial over the current intermediate field divides a separable polynomial over $K$. Its transform under the current embedding is still separable, since a Bézout identity with the derivative transfers. It splits in the target as a divisor of the base-field polynomial. Hence each restriction extends in exactly $[E:K]$ ways. The full count $[E:F]$ proves separability.
]

= When embeddings become symmetries

The real cubic field $QQ(root(3,2))$ has three embeddings into $CC$ but only one automorphism fixing the rationals. Its splitting field has degree six. Are all six embeddings now symmetries of the field itself? We need a condition ensuring that a possible image never leaves the field.

== Keep whole families of conjugates

An algebraic extension $E\/F$ is *normal* if every irreducible polynomial over $F$ having a root in $E$ splits over $E$. Equivalently, with each element of $E$ we have all the roots of its minimal polynomial over $F$. This concerns the location of the roots. Separability concerns whether they are distinct.

#idea[Finite normal extensions are splitting fields][
  If $E\/F$ is finite and normal, take a finite generating list and form the product of its minimal polynomials over $F$. These polynomials split in $E$ by normality. Their roots include the given generators, so $E$ is the splitting field of that product.
]

Conversely let $E$ be a splitting field of $f$ over $F$, and let $a in E$ have minimal polynomial $m$. We must show $m$ splits over $E$, even when $a$ is a complicated expression in roots of $f$. Take an extension $L$ of $E$ in which $m$ splits. For any root $b$ of $m$ there, the embedding $F(a) -> L$ taking $a$ to $b$ extends to $E -> L$ by Lesson 8, since $f$ splits in $L$.

Every generator of $E$ taken from the roots of $f$ must map to another root of $f$. All these roots already belong to $E$, so the whole image of $E$ lies in $E$. In particular $b in E$. This proves normality.

For a finite normal extension, any $F$-embedding into a larger field containing $E$ has image exactly $E$. Its image is contained there by the preceding argument and equals it by the finite-dimensional basis argument of Lesson 7.

#worked[Separate the two conditions][
  The extension $QQ(root(3,2))\/QQ$ is separable in characteristic zero. It fails normality because the nonreal roots of $x^3-2$ are absent.

  In characteristic three, $FF_3 (u)\/FF_3 (u^3)$ is normal. It is the splitting field over $FF_3 (u^3)$ of $x^3-u^3$, since that polynomial equals $(x-u)^3$ after adjoining $u$. It fails separability because this is the minimal polynomial of $u$ over the base and its root repeats.
]

== Count the automorphisms

The $F$-automorphisms of $E$ form a group under composition, written $Aut_F (E)$. Composition is associative because composition of functions is associative. The identity map belongs to the group, and the inverse of a bijective arithmetic map also preserves the operations and fixes $F$. Our convention is that $sigma tau$ applies $tau$ first.

A finite extension that is both normal and separable is called *Galois*. For such an extension we also write $Gal(E\/F)$ for its automorphism group, the *Galois group*.

#idea[The full symmetry count][
  A finite extension $E\/F$ is Galois if and only if
  $ abs(Aut_F (E))=[E:F]. $

  If $E$ is Galois, separability supplies a full set of embeddings into a common splitting field containing $E$. Normality makes each an automorphism of $E$. Conversely a full set of automorphisms is a full set of embeddings into $E$ itself. By the restriction argument of Lesson 12, every $a in E$ has as many distinct images in $E$ as the degree of its minimal polynomial. Thus that polynomial splits there with no repeated roots, giving both conditions.
]

For example $FF_(p^n)\/FF_p$ is Galois. It is the splitting field of $x^(p^n)-x$ with distinct roots, and the $n$ powers of Frobenius calculated in Lesson 11 account for the entire degree.

== A Galois group acting on three roots

For a separable polynomial, each automorphism of its splitting field fixing the base permutes its roots because it preserves the polynomial equation. Two automorphisms acting alike on these roots agree on the field they generate and hence are identical. We can therefore view the Galois group as a group of permutations of the roots.

#plate[
  #image("../art/fields-symmetries.svg", width: 94%, alt: "The roots a, omega a and omega squared times a form a triangle. A cyclic permutation rotates the root labels. Complex conjugation fixes a and swaps the other two roots.")
][On the root set one symmetry acts as multiplication by $omega$. On the entire field the symmetry fixes one, so its formula on the roots must be extended using the field operations.]

#worked[The splitting field of $x^3-2$][
  Use $a=root(3,2)$, $omega=(-1+i sqrt(3))/2$ and $E=QQ(a,omega)$. This splitting field has degree six by Lesson 8 and is separable since the characteristic is zero. There are six automorphisms. Since the three roots admit only $3! = 6$ permutations, every permutation occurs.

  For an explicit rotation $r$ fix $omega$ and send $a$ to $omega a$. This works by irreducibility of $x^3-2$ over $QQ(omega)$ proved in Lesson 8. Complex conjugation $s$ fixes $a$ and interchanges $omega,omega^2$. On the three roots $r$ has order three, $s$ has order two and $s r s=r^(-1)$. The six maps $1,r,r^2,s,r s,r^2 s$ act differently on the roots and give the full symmetric group $S_3$.
]

#practice[
+ Prove that every degree-two extension is normal. In which characteristics is separability automatic from the degree alone?
+ For $E=QQ(root(4,2))$ determine $abs(Aut_QQ (E))$ and explain exactly which Galois condition fails.
+ Let $F subset.eq K subset.eq E$ with $E\/F$ finite Galois. Show that $E\/K$ is Galois. Must $K\/F$ be Galois?
+ In the cubic example compute $r s(a+omega)$ and $s r(a+omega)$. Which root is fixed by $r s$?
+ Show the normality of both $K\/F$ and $E\/K$ need not imply normality of $E\/F$. Use two quadratic steps.
+ Prove a finite extension is Galois exactly when it is a splitting field of some separable polynomial over the base field.
][
+ #block(breakable: false)[If an irreducible polynomial over $F$ has a root $a$ in a quadratic extension, the degree of $a$ divides two. For degree one there is nothing further to split. In degree two divide by $x-a$ to obtain the other linear factor over the extension. In characteristic zero and every odd characteristic an irreducible quadratic has nonzero derivative, so separability follows. In characteristic two the extension $FF_2 (u)\/FF_2 (u^2)$ is an inseparable quadratic example.]
+ The positive real fourth root $a$ can map to $a$ or $-a$ inside $E$, and both generate $E$. This gives two automorphisms. Characteristic zero gives separability, while the roots $i a,-i a$ are nonreal and missing, so normality fails.
+ Write $E$ as a splitting field over $F$ of a polynomial $f$. It remains generated by the same roots over $K$ and so is a splitting field there too. Minimal polynomials over $K$ divide the separable ones over $F$, giving separability. For a negative answer about $K\/F$, take $K=QQ(root(3,2))$ inside the cubic splitting field. It omits two conjugates.
+ Applying the right map first gives $r s(a+omega)=omega a+omega^2$ and #box[$s r(a+omega)=omega^2 a+omega^2$]. They differ. The action of $r s$ sends $a$ to $omega a$ and $omega a$ back to $a$, so it fixes $omega^2 a$.
+ The steps $QQ subset.eq QQ(sqrt(2)) subset.eq QQ(root(4,2))$ have degrees two by the tower law and Eisenstein. Each is normal by the first problem. The full extension omits the two nonreal roots of $x^4-2$, so it fails normality.
+ For a Galois extension take a finite generating list and multiply its distinct monic minimal polynomials, omitting duplicates. They are each separable, and different irreducibles have no common root by Bézout's identity. The product is separable and its splitting field is the given field by normality and generation. Conversely a splitting field is normal, and the roots of a separable polynomial have separable minimal polynomials since those divide the given polynomial. Lesson 12 proves the generated extension is separable.
]

= Recover a field from its symmetries

Inside the rational function field $QQ(t)$ replace $t$ by $1/t$. This substitution is its own inverse, so it is an automorphism. The function $t+1/t$ stays fixed. So do $t^2+1/t^2$ and $(t^3+1)/(t^2+t)$. Is every fixed function rational in $t+1/t$?

#plate[
  #image("../art/fields-involution.svg", width: 87%, alt: "The involution swaps t with 1 over t. Both give the same sum t plus 1 over t.")
][An involution is a nonidentity map whose square is the identity. Here it exchanges the roots of the same quadratic over the field of fixed functions.]

== The fixed field

For a group $H$ of automorphisms of a field $E$, define the *fixed field*
$ E^H=lr({a in E ∣ sigma(a)=a " for every " sigma in H}). $
All automorphisms preserve zero, one and the four field operations wherever defined. The common fixed elements therefore form a subfield. If $H$ is contained in $Aut_F (E)$, then $F subset.eq E^H$. Including more automorphisms in the test can only shrink this field.

How much smaller is the fixed field when $H$ consists of finitely many maps? Each $a in E$ has an *orbit* $O(a)=lr({sigma(a) ∣ sigma in H})$. Its size is at most $abs(H)$. The orbit gives a vanishing polynomial
$ f_a (x)=product_(b in O(a))(x-b). $
Each member $tau$ of $H$ permutes $O(a)$ since left composition by $tau$ permutes the maps of $H$. Applying $tau$ to the coefficients of $f_a$ therefore leaves the polynomial unchanged. Its coefficients belong to $K=E^H$.

#block(breakable: false)[
== Bound degrees using the orbit

The minimal polynomial of $a$ over $K$ divides $f_a$. Conversely it vanishes on every $sigma(a)$ because $sigma$ fixes $K$. These are exactly the distinct roots used in $f_a$, so the two monic polynomials agree. In particular every element of $E$ is separable over $K$ with degree at most $abs(H)$.
]

A uniform bound on individual degrees needs an argument before it can bound the dimension of a whole field. Take any finite list $a_1,dots,a_r in E$. The field $K(a_1,dots,a_r)$ is finite and separable over $K$. By the primitive element theorem it equals $K(z)$ for a single $z in E$, so its degree is at most $abs(H)$. Thus no $abs(H)+1$ members of $E$ can be independent over $K$ because that finite list would lie in such a simple field. By extending an independent list until it spans, we obtain $[E:K]<=abs(H)$.

#idea[Artin's fixed field theorem][
  If $H$ is a finite group of automorphisms of $E$, then
  $ [E:E^H]=abs(H), quad Gal(E\/E^H)=H. $
  Indeed each member of $H$ is an embedding fixing $K=E^H$, so the embedding bound gives $abs(H)<=[E:K]$. Combined with the preceding upper bound this proves equality. There are no additional automorphisms fixing $K$ since they would exceed the degree. The full symmetry count of Lesson 13 proves that $E\/K$ is Galois.
]

#worked[All rational functions fixed by inversion][
  Put $u=t+1/t$ and let $H$ consist of the identity and $t mapsto 1/t$. These are distinct since $t$ is transcendental. We have $QQ(u) subset.eq QQ(t)^H$ since $u$ is fixed. On the other hand
  $ t^2-u t+1=0 $
  shows that $[QQ(t):QQ(u)]<=2$. The fixed field has index exactly two by Artin's theorem. The tower law forces $QQ(t)^H=QQ(u)$. So every invariant function is rational in $u$.

  For the opening examples, $t^2+1/t^2=u^2-2$. Also $(t^3+1)/(t^2+t)=(t^2-t+1)/t=u-1$ by cancelling $t+1$. The field argument covers expressions for which finding such a simplification by inspection would be much harder.
]

== Recover the original base field

If $E\/F$ is a finite Galois extension and $G=Gal(E\/F)$, every element of $F$ is fixed by $G$. Since $[E:E^G]=abs(G)=[E:F]$, we have $E^G=F$. Thus the field we started with can be recovered from its full group of symmetries.

Normality matters. In $QQ(root(3,2))\/QQ$ the automorphism group is trivial, so its fixed field is the entire cubic field. There are too few symmetries inside this field to recover the rationals.

#worked[The fixed field of a three-cycle][
  In $E=QQ(a,omega)$ from Lesson 13, let $H=lr({1,r,r^2})$ with $r(a)=omega a$ and $r(omega)=omega$. It follows that $QQ(omega) subset.eq E^H$. Both fields have index three in $E$, one by the tower law and the other by Artin's theorem. Hence $E^H=QQ(omega)$. To find a fixed field it often suffices to find a fixed element of the right degree.
]

#practice[
+ In $QQ(sqrt(2),sqrt(3))$ let $sigma$ change both square root signs. Find the fixed field of $lr({1,sigma})$ first by coefficient comparison and then by Artin's theorem.
+ On $FF_64$ let $sigma(z)=z^2$. Determine the order of the subgroup generated by $sigma^2$ and the degree of its fixed field over $FF_2$.
+ In $QQ(t)$ find the fixed field under $t mapsto -t$. Why would this example change in characteristic two?
+ In characteristic $p$ consider the automorphisms $t mapsto t+c$ of $FF_p (t)$ for $c in FF_p$. Prove that their common fixed field is $FF_p (t^p-t)$.
+ In the cubic example find the orbit of $a$ under the entire Galois group and the orbit of $omega$. Recover the two minimal polynomials by the orbit formula.
+ Let $H$ be any finite group of automorphisms of $E$. Prove that some element of $E$ has orbit of size $abs(H)$. Why need not every element outside the fixed field have such an orbit?
][
+ Write a general member as $a+b sqrt(2)+c sqrt(3)+d sqrt(6)$ over $QQ$. Simultaneous sign change reverses the two middle terms, so uniqueness forces $b=c=0$ for a fixed element. The fixed field is $QQ(sqrt(6))$. Alternatively this subfield is fixed and has degree two over $QQ$, hence index two in the full field. Artin's theorem gives the same index for the fixed field, forcing equality.
+ Frobenius has order six, so its square has order three. The fixed field has index three in the degree-six field. Thus its degree over $FF_2$ is two and it has four elements.
+ The element $t^2$ is fixed and $[QQ(t):QQ(t^2)]=2$ by Lesson 4. The nontrivial sign change has order two, so the fixed field is $QQ(t^2)$. In characteristic two the sign change is the identity and fixes every rational function.
+ The translations form a group of order $p$ since composition adds the constants and they give distinct images of $t$. The element $u=t^p-t$ is fixed because $(t+c)^p-(t+c)=t^p+c^p-t-c=u$. The equation #box[$t^p-t-u=0$] gives degree at most $p$ over $FF_p (u)$. The fixed field has index $p$ by Artin's theorem. The tower law therefore gives equality.
+ The orbit of $a$ is $a,omega a,omega^2 a$. Their three linear factors multiply to $x^3-2$. The orbit of $omega$ is $omega,omega^2$ with sum $-1$ and product one, giving $x^2+x+1$. Both orbit polynomials are minimal over the fixed field $QQ$.
+ The extension $E\/E^H$ is finite separable of degree $abs(H)$. Choose a primitive element $z$. Its minimal polynomial has degree $abs(H)$, which equals its orbit size by the orbit formula. In the cubic splitting field the element $omega$ lies outside the base but has just two conjugates although the group has six elements.
]

= The Galois correspondence

There are infinitely many elements of $QQ(sqrt(2),sqrt(3))$. Looking through individual elements for subfields seems open-ended. Yet the extension has just four automorphisms fixing $QQ$. If each intermediate field is the fixed field of a subgroup, a finite list of subgroups will settle the whole question.

== Two operations in opposite directions

Fix a finite Galois extension $E\/F$ and put $G=Gal(E\/F)$. A *subgroup* $H$ of $G$ contains the identity and is closed under composition and inverses. We write $H<=G$ to denote inclusion as a subgroup.

To each intermediate field $K$ assign the subgroup
$ G_K=lr({sigma in G ∣ sigma(z)=z " for all " z in K}). $
Compositions and inverses of maps fixing $K$ pointwise still fix it pointwise. Conversely to a subgroup $H$ assign $E^H$, the field fixed by all its members. Enlarging $K$ imposes more restrictions on $G_K$. Enlarging $H$ imposes more restrictions on $E^H$. Thus both operations reverse inclusions.

#idea[Fundamental theorem of finite Galois theory][
  These operations are inverse bijections between the intermediate fields of $E\/F$ and the subgroups of $G$. For corresponding $K$ and $H$,
  $ [E:K]=abs(H), quad [K:F]=abs(G)/abs(H). $
]

Indeed $E\/K$ is Galois. It remains a splitting field over $K$ for a defining polynomial of $E\/F$, and its elements remain separable over $K$ because each new minimal polynomial divides the former one. Therefore the fixed field of #box[$G_K=Gal(E\/K)$] is exactly $K$ by Lesson 14. In the other direction, for every subgroup $H$ Artin's theorem gives $Gal(E\/E^H)=H$. These two identities prove the bijection. The degree formulas follow from the full symmetry count and the tower law.

== See the correspondence in a field of degree four

#plate[
  #image("../art/fields-correspondence.svg", width: 85%, alt: "In the upper diagram the three quadratic subfields lie between the rationals and the field generated by √2 and √3. In the lower diagram each corresponds to a subgroup generated by flipping the other root or both roots. The identity is at the top and the full group at the bottom.")
][The field at each position in the upper diagram corresponds to the subgroup at the same position in the lower one. Each lower middle label names the nonidentity member of a two-element subgroup.]

#worked[Prove the list of quadratic fields complete][
  Put $E=QQ(sqrt(2),sqrt(3))$. It is the splitting field of $(x^2-2)(x^2-3)$, a separable polynomial. The group has order four, and the four possible sign choices for the generators therefore all occur. Each nonidentity element squares to the identity. Any two distinct nonidentity elements multiply to the third. Thus a proper nontrivial subgroup contains exactly one sign change, together with the identity.

  Flipping only $sqrt(3)$ fixes $QQ(sqrt(2))$, flipping only $sqrt(2)$ fixes $QQ(sqrt(3))$, and flipping both fixes $QQ(sqrt(6))$. Each displayed field has the required degree two by irrationality, so each is the whole corresponding fixed field. We have now proved that there are no others.
]

#block(breakable: false)[
== A subgroup that respects every symmetry

The condition $sigma(z)=z$ for every $z in K$ is stronger than $sigma(K)=K$. To distinguish them, consider the image field $sigma(K)$ and observe
$ G_(sigma(K))=sigma G_K sigma^(-1). $
Indeed $tau$ fixes each $sigma(z)$ exactly when $sigma^(-1)tau sigma$ fixes each $z$. The subgroup on the right consists of all maps $sigma h sigma^(-1)$ for $h in G_K$ and is called a conjugate subgroup.
]

A subgroup $H$ is *normal* in $G$ if $sigma H sigma^(-1)=H$ for every $sigma in G$. By the identity and the bijection, $G_K$ is normal exactly when every $sigma in G$ sends $K$ onto itself.

#idea[Normal subgroups and Galois intermediate fields][
  For $H=G_K$, the extension $K\/F$ is Galois exactly when $H$ is normal in $G$.

  If $K\/F$ is Galois, each restriction of $sigma in G$ to $K$ has image $K$ by normality of the field extension. Conversely suppose all $sigma in G$ preserve $K$ as a set. For $z in K$ its full list of conjugates over $F$ is its $G$-orbit by Lesson 14. This orbit lies in $K$. Thus its minimal polynomial splits in $K$. Separability comes from $E\/F$, so $K\/F$ is Galois.
]

== Restrict the group to the smaller field

When $K\/F$ is Galois, restriction sends $sigma in G$ to an automorphism of $K$ fixing $F$. This map preserves composition and is therefore a *group homomorphism*. It is onto because every such embedding of $K$ into $E$ extends to $E$ by Lesson 8. The resulting embedding $E -> E$ is an automorphism by finite dimension. The maps restricting to the identity are precisely $H$.

Two elements $sigma,tau$ restrict to the same map exactly when $sigma^(-1)tau in H$, or equivalently $tau in sigma H$. These subsets $sigma H=lr({sigma h ∣ h in H})$ are the *left cosets* of $H$. They partition $G$ since they are fibers of the restriction map in this situation. For normal $H$ the multiplication $(sigma H)(tau H)=(sigma tau)H$ is well defined. Indeed
$ (sigma h)(tau k)=sigma tau (tau^(-1)h tau) k in (sigma tau)H $
for $h,k in H$. The cosets with this operation form the *quotient group* $G\/H$. Its map to the corresponding restrictions is a bijection preserving multiplication. We have proved
$ Gal(K\/F) ≅ G\/H. $

#block(breakable: false)[
#worked[Read a quotient in the diagram][
  For $K=QQ(sqrt(6))$ the subgroup $H$ consists of the identity and the simultaneous sign change. The other two automorphisms form the second coset. Both send $sqrt(6)$ to $-sqrt(6)$ and hence restrict to the same automorphism of $K$. The quotient has two elements, just like $Gal(K\/QQ)$.
]
]

#practice[
+ In the diagram find the fixed field of the subgroup generated by the two single sign changes together. Which elements of the Galois group fix every member of both $QQ(sqrt(2))$ and $QQ(sqrt(3))$?
+ In a finite Galois extension of degree six, a subgroup of order two has fixed field $K$. Determine the two step degrees. Do these orders decide whether $K\/F$ is Galois? Give two field examples.
+ In $FF_(2^12)\/FF_2$ let $sigma(z)=z^2$. Which subgroup fixes the subfield with sixteen elements pointwise? Which subgroup fixes it as a set?
+ Let $E\/F$ be finite Galois with commutative Galois group. Prove every intermediate field is Galois over $F$.
+ For subgroups $H,J$ of $G$, prove $E^H ∩ E^J=E^(⟨H,J⟩)$, where the angle brackets denote the smallest subgroup containing $H$ and $J$.
+ Put $K=E^H$ and $L=E^J$. Prove that the smallest subfield containing $K$ and $L$ corresponds to the subgroup $H ∩ J$. Use this to compute its degree over $F$ when $abs(G)=24$ and $abs(H ∩ J)=3$.
][
+ The two sign changes and their product generate all four elements. The fixed field is $QQ$. An automorphism fixing both indicated subfields fixes both generators and hence all of $E$, so only the identity does this.
+ The degrees are $[E:K]=2$ and $[K:F]=6/2=3$. In $FF_64\/FF_2$, the subfield $FF_8$ is Galois over $FF_2$ as a finite field extension of its prime field. In the degree-six splitting field of $x^3-2$ over $QQ$, complex conjugation fixes the real cubic field $QQ(root(3,2))$, whose degree shows it is the whole fixed field. This cubic field is not normal. Thus the orders alone do not decide.
+ The fourth power $sigma^4$ fixes precisely the elements satisfying $z^16=z$, namely the field of size sixteen. The subgroup it generates has order three, the index of that subfield, so it is the full pointwise stabilizer. Every automorphism sends the unique subfield of that size to itself, giving the full group as setwise stabilizer.
+ In a commutative group $sigma h sigma^(-1)=h$ for all $sigma,h$. Every subgroup is therefore normal. The normal subgroup criterion proves the claim.
+ A common fixed element is fixed by products and inverses of elements of $H$ and $J$. Such products generate the smallest subgroup containing both, proving one inclusion. The reverse holds since both original groups are subgroups of the generated one.
+ A map fixing both $K$ and $L$ pointwise fixes all field expressions formed from them and therefore fixes the generated field. Conversely it must fix each if it fixes the generated field. Its group is exactly $G_K ∩ G_L=H ∩ J$. The corresponding degree over $F$ is $24/3=8$.
]

= Every subfield of a quartic splitting field

The polynomial $x^4-2$ has roots at four equally spaced points on a circle. A square has eight symmetries, while four objects admit $4! = 24$ permutations. How many root permutations respect all rational arithmetic relations? Use the answer to find every intermediate field, including the ones whose generators are not individual roots.

== Realize the two basic symmetries

Put $a=root(4,2)>0$ and $L=QQ(a,i)$. The roots $a,i a,-a,-i a$ generate $L$. The polynomial is irreducible by Eisenstein at two, so $QQ(a)$ has degree four. Adjoining $i$ doubles the degree because $QQ(a)$ is real. Thus $L\/QQ$ is a Galois extension of degree eight, being a splitting field in characteristic zero.

#plate[
  #image("../art/fields-square.svg", width: 93%, alt: "The roots a, ia, −a, −ia go counterclockwise around a circle. The rotation r takes each to the next. Complex conjugation s fixes both real roots and swaps the imaginary ones.")
][The upper root $i a$ goes to $-a$ under $r$. Applying $s$ before and after $r$ changes the direction of the quarter turn.]

The field $QQ(i)$ has degree two, so $[L:QQ(i)]=4$. This proves that $x^4-2$ remains irreducible over $QQ(i)$ because $a$ generates the step. Therefore $a mapsto i a$ extends to an automorphism $r$ fixing $i$. Let $s$ be complex conjugation. Checking on $a$ and $i$ gives
$ r^4=s^2=1, quad s r s=r^(-1). $
The four maps $r^j$ fix $i$, and $r^j s$ send $i$ to $-i$, for $j=0,1,2,3$. Within each list the images of $a$ distinguish the maps. Thus these are all eight automorphisms. Their action on the roots identifies the group with the dihedral group of a square.

== List the subgroups without guessing

Write $G=Gal(L\/QQ)$ and $C=⟨r⟩$ for the cyclic rotation subgroup. Given #box[$H<=G$], its rotation part $D=H ∩ C$ is one of $lr({1}),⟨r^2⟩,C$, as is seen by inspecting the four rotations. If $H$ has no reflection, this is all of $H$.

If $h=r^j s$ belongs to $H$, every other reflection $k$ in $H$ has $k h^(-1) in D$ because the product of two reflections is a rotation. Thus the reflections in $H$ are exactly $D h$. For $D=lr({1})$ this gives the four two-element reflection subgroups. For $D=⟨r^2⟩$ the choices of $j$ with equal parity give the same subgroup. This leaves two groups, $⟨r^2,s⟩$ and $⟨r^2,r s⟩$. For $D=C$ every reflection occurs, giving $G$. These descriptions are closed under products and inverses by $s r s=r^(-1)$. Together with the three rotation subgroups this gives ten subgroups.

== Find the three quadratic fields

An order-four subgroup fixes a degree-two field. In each case it suffices to exhibit a nonrational element of degree two fixed by the generators.

#worked[Which square root survives?][
  The subgroup $⟨r⟩$ fixes $i$, so its fixed field is $QQ(i)$. The subgroup $⟨r^2,s⟩$ fixes $a^2=sqrt(2)$ since $r^2$ sends $a$ to $-a$ and $s$ fixes $a$. It gives $QQ(sqrt(2))$.

  The last subgroup $⟨r^2,r s⟩$ fixes $i a^2$. The rotation $r^2$ fixes both factors, and $r s$ reverses both signs. The square of $i a^2$ is $-2$, so this element has degree two and generates $QQ(i sqrt(2))$.
]

Each of the three quadratic subfields is Galois over $QQ$ by Lesson 13. Their corresponding subgroups are normal.

== Find all five quartic fields

The central rotation $r^2$ fixes both $i$ and $a^2$. The field $QQ(i,sqrt(2))$ has degree four, since $QQ(sqrt(2))$ is real and $i$ adds a quadratic step. This gives the full fixed field.

For the four reflections introduce
$ u=(1+i)a, quad v=(1-i)a. $
Each of $a,i a,u,v$ has four distinct images under $1,r,r^2,r^3$ because $r$ fixes $i$ and multiplies the given element by $i$. Each therefore has degree at least four. Once a reflection fixes such an element, the corresponding fixed field of degree four must be generated by it.

#plate[
  #table(
    columns: (1fr, 1.8fr, 1fr),
    table.header([Reflection], [A fixed expression], [Field]),
    $s$, $s(a)=a$, $QQ(a)$,
    $r^2 s$, $(-i)(-a)=i a$, $QQ(i a)$,
    $r s$, $(1-i)i a=u$, $QQ(u)$,
    $r^3 s$, $(1+i)(-i a)=v$, $QQ(v)$,
  )
][In the middle column the images of the two factors have already been substituted. For example $r s$ changes $1+i$ to $1-i$ and $a$ to $i a$.]

Each reflection subgroup is moved to a different one by conjugation by $r$, since $r(r^j s)r^(-1)=r^(j+2)s$. Thus none of these four quartic fields is normal over $QQ$. The subgroup $⟨r^2⟩$ is normal since both $r$ and $s$ commute with $r^2$. Its fixed field is the unique Galois quartic subfield of $L$.

#plate[
  #image("../art/fields-quartic.svg", width: 100%, alt: "The degree-eight field L sits above five quartic fields. The first pair contains √2, the last pair contains i√2, and the central quartic contains all three quadratic fields. The rationals are at the bottom.")
][Every line joins fields differing by degree two. A higher field contains a lower one exactly when there is an upward path between them.]

#block(breakable: false)[
== Check the inclusions by arithmetic

The fields $QQ(a)$ and $QQ(i a)$ contain $sqrt(2)$ from squaring their respective generators. The squares $u^2=2i sqrt(2)$ and $v^2=-2i sqrt(2)$ give the quadratic field $QQ(i sqrt(2))$ in each of the right pair. The central quartic contains all three quadratic fields. There can be no additional inclusions. Each noncentral quartic corresponds to a reflection contained in just one subgroup of order four, and the correspondence reverses inclusions.

This also rules out a common mistake. The elements $a$ and $i a$ are roots of the same irreducible polynomial and generate isomorphic fields, but these are distinct subfields of $L$. An automorphism of $L$ carries one to the other.
]

#practice[
+ Prove directly that the map fixing $a$ and sending $i$ to $-i$ has fixed field $QQ(a)$ by using coordinates over $QQ(a)$.
+ Find the minimal polynomials of $u$ and $v$ over $QQ$. What are the four roots of this polynomial in terms of $u,v$?
+ Determine $QQ(a) ∩ QQ(i a)$ and the smallest field containing both. Verify both answers without relying only on the diagram.
+ Does $QQ(u)$ contain $i$? Does it contain $sqrt(2)$? Give a proof using a reflection that fixes $u$.
+ Find $Gal(QQ(i,sqrt(2))\/QQ)$ as a quotient of $G$. Describe its action on both generators.
+ Find the subfield of $L$ fixed by $r s$ and $r^3 s$ together. Which field is fixed by $s$ and $r s$ together?
][
+ Every member has a unique form $b+c i$ with $b,c in QQ(a)$ because $i$ has degree two over this field. The map sends this to $b-c i$. Equality forces #box[$2c i=0$] and hence $c=0$, giving exactly $QQ(a)$.
+ The displayed squares give $u^4=v^4=-8$. Each has four distinct images under the rotations, so $x^4+8$ is minimal for both. The four distinct roots are $u,-u,v,-v$ since $i u=-v$ and $i v=u$.
+ Both fields contain $QQ(sqrt(2))$. They are distinct since $QQ(a)$ is real and $i a$ is nonreal. An intersection larger than their common quadratic would have degree four by the tower law and would force equality. Together the fields contain $i=(i a)/a$ and $a$, hence generate $L$.
+ The reflection $r s$ fixes $u$ and therefore every member of $QQ(u)$. It takes $i$ to $-i$ and $sqrt(2)=a^2$ to $-sqrt(2)$. Neither belongs to this fixed field, although their product does.
+ The subgroup fixing the central quartic is $⟨r^2⟩$. The quotient $G\/⟨r^2⟩$ has four cosets. The coset of $r$ changes the sign of $sqrt(2)$ and fixes $i$. The coset of $s$ changes the sign of $i$ and fixes $sqrt(2)$. Their product changes both signs. This is the group of two independent sign choices.
+ The product $(r s)(r^3 s)=r^(-2)=r^2$, so the first two reflections generate $⟨r^2,r s⟩$. The fixed field is $QQ(i sqrt(2))$. The product $(r s)s=r$ shows the second pair generates $G$, so their fixed field is $QQ$.
]

= Trace and norm

When we invert $3+sqrt(2)$, multiplying by $3-sqrt(2)$ produces the rational number seven. This product uses every image of the original element under the two embeddings. Can we multiply all the images in a larger extension and still land in the base field? What do we get if we add them?

== Sum and product of all images

Let $E\/F$ be finite and separable of degree $n$. Choose a field $L$ receiving all $n$ distinct $F$-embeddings $sigma_1,dots,sigma_n$ of $E$, as in Lesson 12. For $z in E$ define its *trace* and *norm* by
$ Tr_(E\/F)(z)=sum_(i=1)^n sigma_i (z), quad
 N_(E\/F)(z)=product_(i=1)^n sigma_i (z). $
If $E\/F$ is Galois, take $L=E$ and use the automorphisms. In every case we count embeddings, so the same image of $z$ may contribute more than once.

Suppose $m_(z,F)=x^d+c_(d-1)x^(d-1)+dots+c_0$ and $e=[E:F(z)]$. Each of the $d$ conjugates of $z$ occurs exactly $e$ times. Indeed each image can occur at most $e$ times by the extension bound, and $n=d e$ embeddings have to be accounted for. Comparing coefficients in the linear factorization of the minimal polynomial gives
$ Tr_(E\/F)(z)=-e c_(d-1), quad
 N_(E\/F)(z)=((-1)^d c_0)^e. $
For degree one take $c_(d-1)=c_0$. The formulas prove that trace and norm belong to $F$ and are independent of the chosen target and ordering of the embeddings.

#idea[Arithmetic rules][
  Since embeddings are additive and fix $F$, trace is linear over $F$. Since embeddings preserve products, $N_(E\/F)(z w)=N_(E\/F)(z)N_(E\/F)(w)$. The norm vanishes only at zero, by injectivity of each embedding. For a base element $c in F$, the formulas give $Tr_(E\/F)(c)=n c$ and $N_(E\/F)(c)=c^n$.
]

== Calculate in stages

In a tower $F subset.eq K subset.eq E$ of finite separable extensions we have
$ Tr_(E\/F)(z)&=Tr_(K\/F)(Tr_(E\/K)(z)), \
 N_(E\/F)(z)&=N_(K\/F)(N_(E\/K)(z)). $

To see why, group the embeddings of $E$ by their restrictions $tau$ to $K$. Each restriction occurs $[E:K]$ times by the counting argument. For a fixed $tau$, the possible images of $z$ are the roots of the polynomial obtained by applying $tau$ to $m_(z,K)$. Each root occurs $[E:K(z)]$ times in this group. Indeed there can be at most that many continuations after choosing the root, and all places have to be filled.

Consequently the sum of this group is $tau(Tr_(E\/K)(z))$ by the coefficient formula, and its product is $tau(N_(E\/K)(z))$. Summing or multiplying across the restrictions proves the two claims.

#plate[
  #image("../art/fields-norm.svg", width: 97%, alt: "Multiply 1 + a + b by 1 + a − b to obtain 2a. Multiply 1 − a + b by 1 − a − b to obtain −2a. The product of the results is −8.")
][Take $a=sqrt(2)$ and $b=sqrt(3)$. The first pair has the same image of $a$, as does the second. This is the grouping by restriction to $QQ(a)$.]

#worked[A norm that is negative][
  Put $E=QQ(a,b)$, $K=QQ(a)$ and $z=1+a+b$ with the choices in the diagram. The two $K$-automorphisms of $E$ differ by the sign of $b$. Thus
  $ N_(E\/K)(z)=(1+a)^2-b^2=2a, quad N_(K\/QQ)(2a)=-8. $
  The full norm is $-8$. The word norm here does not imply a positive length. For the trace, adding the first two conjugates gives $2+2a$. Applying the trace to $QQ$ gives $(2+2a)+(2-2a)=4$.
]

== Can every trace vanish?

In characteristic $p$ dividing $n$ we have $Tr_(E\/F)(1)=0$. It is tempting to conclude that the whole trace map might vanish. The key is that the distinct embeddings, regarded as functions, obey a strong form of independence.

#idea[Independence of distinct embeddings][
  Suppose $sigma_1,dots,sigma_r:E -> L$ are distinct embeddings. If $sum_i c_i sigma_i (x)=0$ for every $x in E$, with coefficients $c_i in L$, then all $c_i$ vanish.
]

#worked[Argue with a shortest relation][
  Suppose a nontrivial relation holds. Choose one with the fewest nonzero coefficients, discard zero terms and relabel. At least two terms occur by evaluation at one. Choose $y$ with $sigma_1 (y)!=sigma_r (y)$. Evaluate at $y x$ and subtract $sigma_r (y)$ times the relation at $x$. This gives
  $ sum_(i=1)^(r-1) c_i (sigma_i (y)-sigma_r (y)) sigma_i (x)=0 $
  for every $x$. The last term has disappeared and the first coefficient remains nonzero. This contradicts minimality.
]

Since all coefficients in the sum defining trace are one, the trace map is nonzero. It is onto $F$ by linearity, since any nonzero value can be scaled to any desired value. Moreover, for every $a!=0$ in $E$ there is a $b$ with $Tr_(E\/F)(a b)!=0$. Choose $z$ with nonzero trace and take $b=z/a$. This property is called *nondegeneracy* of the trace pairing $(a,b) mapsto Tr_(E\/F)(a b)$.

#worked[The smallest example in characteristic two][
  In $FF_4=FF_2 (alpha)$ with $alpha^2=alpha+1$, the two automorphisms over $FF_2$ are the identity and squaring. Thus $Tr(1)=1+1=0$ and $Tr(alpha)=alpha+alpha^2=1$. The norm of $alpha$ is $alpha dot alpha^2=alpha^3=1$. The base field has just one nonzero element, so every nonzero norm must equal one.
]

#practice[
+ Find the trace and norm of $z=5-2 sqrt(3)$ over $QQ$ in $QQ(sqrt(3))$. Recover its inverse from these data.
+ Let $a=root(3,2)$ and $E=QQ(a)$. Determine $Tr_(E\/QQ)(a)$, $N_(E\/QQ)(a)$ and $N_(E\/QQ)(1+a)$ using its three conjugates.
+ For $E=QQ(sqrt(2),sqrt(3))$ compute the norm of $sqrt(2)$ down to $QQ$. Why is it different from its norm in $QQ(sqrt(2))$?
+ In $FF_8=FF_2 (alpha)$ with $alpha^3+alpha+1=0$, compute the trace and norm of $alpha$ over $FF_2$. Find an element of trace one.
+ Let $E\/F$ be finite separable of degree $n$. Prove that the set of elements of trace zero is a vector subspace of dimension $n-1$ over $F$.
+ Given an $F$-basis $u_1,dots,u_n$ of a finite separable extension, prove there is a unique list $v_1,dots,v_n$ satisfying $Tr_(E\/F)(u_i v_j)=1$ if $i=j$ and zero otherwise. How do the $v_j$ recover coordinates?
][
+ The other image is $5+2 sqrt(3)$, so the trace is ten and the norm is $25-12=13$. The other image is also $10-z$. Thus $z^(-1)=(10-z)/13=(5+2 sqrt(3))/13$.
+ The images are $a,omega a,omega^2 a$ for a nontrivial cube root of unity $omega$. Their sum is $a(1+omega+omega^2)=0$ and product is $omega^3 a^3=2$. Multiplying the three images of $1+a$ gives $(1+a)(1-a+a^2)=1+a^3=3$.
+ In the quadratic field the norm is $(sqrt(2))(-sqrt(2))=-2$. In the larger field each image occurs twice because the other square root has two choices of sign. Thus the larger norm is $(-2)^2=4$.
+ The cubic is minimal, so its missing quadratic coefficient gives trace zero. Its constant one gives norm $(-1)^3=1$ in characteristic two. The element one has trace $3 dot 1=1$, since the degree is three.
+ Linearity gives a subspace. Take $z$ with trace one and write #box[$x=(x-Tr(x)z)+Tr(x)z$]. The two parts lie in the kernel and $F z$, whose intersection is zero since $Tr(c z)=c$. Adding $z$ to a kernel basis gives a basis of $E$, so the kernel has dimension $n-1$.
+ Send $v$ to the vector of values $Tr(u_i v)$ in $F^n$. This linear map is injective because a vector in its kernel pairs to zero with every basis vector and hence with every element of $E$, forcing $v=0$ by nondegeneracy. Equal finite dimensions make it bijective. The inverse images of the coordinate vectors give exactly the required list. For $x=sum_i x_i u_i$, linearity then yields $Tr(x v_j)=x_j$.
]

= Cyclic extensions and norm one

For the extension $CC\/RR$ the norm of $a$ is $a overline(a)=abs(a)^2$. Any quotient $x/overline(x)$ with $x!=0$ has norm one. Does every point on the unit circle arise this way? Try setting $x=1+a$. If $a overline(a)=1$, then
$ a overline(x)=a(1+overline(a))=a+1=x. $
This works unless $a=-1$, where we may take $x=i$. We will find the same phenomenon in every cyclic extension.

== The cancellation around a cycle

A finite Galois extension $E\/F$ is *cyclic* if its Galois group consists of the powers of a single automorphism $sigma$. Put $n=[E:F]$, so $sigma$ has order $n$ and its fixed elements are exactly $F$. We write $sigma^0$ for the identity. In this lesson $N$ and $Tr$ mean norm and trace from $E$ to $F$.

#plate[
  #image("../art/fields-telescoping.svg", width: 81%, alt: "Along a three-step orbit, the ratios are x over sigma x, sigma x over sigma squared x, and sigma squared x over x. Their product is 1.")
][In degree three each numerator cancels the preceding denominator.]

For nonzero $x in E$ the cancellation works in every degree,
$ N(x/sigma(x))=product_(j=0)^(n-1) (sigma^j (x))/(sigma^(j+1)(x))=1. $
The final denominator equals the first numerator because $sigma^n$ is the identity. We now reverse this reasoning to solve $a sigma(x)=x$ given only $N(a)=1$.

== Choose a weighted sum of images

Start with $c in E$. Repeated applications of $y mapsto a sigma(y)$ give
$ c, quad a sigma(c), quad a sigma(a)sigma^2 (c), quad dots. $
After $n$ applications we get $N(a)c=c$. Their sum over one cycle should therefore be fixed by the rule, which is additive. The subtle point is finding a sum different from zero.

#idea[Hilbert's theorem 90, multiplicative form][
  For a cyclic extension as above and $a in E^times$, the condition $N(a)=1$ holds exactly when $a=x/sigma(x)$ for some $x in E^times$.

  We proved necessity by cancellation. For sufficiency put $b_0=1$ and #box[$b_j=product_(k=0)^(j-1) sigma^k (a)$] for $j>=1$. Then $b_n=N(a)=1$ and $a sigma(b_j)=b_(j+1)$. Form
  $ x=sum_(j=0)^(n-1) b_j sigma^j (c). $
  Applying $a sigma$ shifts every summand to the next, with the last wrapping back to $c$. Thus $a sigma(x)=x$. Since $b_0=1$ and the $n$ embeddings are distinct, independence of embeddings from Lesson 17 ensures that this expression cannot vanish for every $c$. Choose one giving $x!=0$ and divide by $sigma(x)$.
]

#worked[A rational point on the unit circle][
  In $QQ(i)\/QQ$ take $a=(3+4i)/5$. Its norm is one. The formula for $n=2$ takes the form $x=c+a overline(c)$. Choosing $c=1$ gives $x=(8+4i)/5$. Scaling by a nonzero rational leaves $x/overline(x)$ unchanged. Use $x=2+i$ to obtain $(2+i)/(2-i)=(2+i)^2/5=(3+4i)/5$.
]

== The additive version

Every difference $sigma(x)-x$ has trace zero because the trace sums around an entire cycle. Consider the $F$-linear map $D:E -> E$ given by $D(x)=sigma(x)-x$. Its kernel consists of the fixed field $F$, so it has dimension one over $F$. Extend the basis vector one of the kernel to a basis of $E$. The images of the remaining $n-1$ vectors form a basis of the image of $D$. They span by linearity, and a dependence would give a combination of the remaining vectors lying in the kernel, violating independence of the full basis.

Thus the image of $D$ has dimension $n-1$. The trace-zero space has the same dimension by surjectivity of trace, proved in Lesson 17. The containment is therefore equality. We have proved that $Tr(a)=0$ exactly when $a=sigma(x)-x$ for some $x in E$.

#block(breakable: false)[
== Two equations for cyclic extensions

Suppose first that $F$ contains a *primitive $n$th root of unity*, meaning an element $zeta$ of multiplicative order $n$. Its norm is $zeta^n=1$. Apply the multiplicative theorem to $zeta^(-1)$ to get a nonzero $x$ with $sigma(x)=zeta x$. Then $x^n$ is fixed by $sigma$ and belongs to $F$. The $n$ images $x,zeta x,dots,zeta^(n-1)x$ are distinct, so $x$ has degree $n$ and $E=F(x)$. A single $n$th root generates the extension.
]

Now let $n=p$ be the characteristic of $F$. In this case the only $p$th root of unity is one, since $X^p-1=(X-1)^p$. But $Tr(1)=p dot 1=0$. The additive form gives $sigma(x)=x+1$ for some $x$. Then
$ sigma(x^p-x)=(x+1)^p-(x+1)=x^p-x. $
Thus $c=x^p-x in F$, the $p$ images $x+j$ for $j in FF_p$ are distinct, and $E=F(x)$. The minimal polynomial is $X^p-X-c$. Uppercase $X$ denotes the polynomial variable here to distinguish it from the field element $x$.

#practice[
+ In $QQ(sqrt(2))\/QQ$ let $sigma$ change the square root's sign. Verify $N(3+2 sqrt(2))=1$ and find $x$ with $x/sigma(x)=3+2 sqrt(2)$.
+ If two nonzero elements $x,y$ give the same quotient $x/sigma(x)=y/sigma(y)$, prove that $x/y in F$. Give the corresponding uniqueness statement for the additive equation.
+ In $FF_4=FF_2 (alpha)$ with $alpha^2=alpha+1$ take $sigma$ to be squaring. Solve $sigma(x)-x=1$ and list all solutions.
+ In the multiplicative proof, take $E=CC,F=RR$ and $a=-1$. Why does $c=1$ fail, and what does $c=i$ give?
+ Suppose $F$ contains a primitive $n$th root of unity and $X^n-b$ is irreducible over $F$ with $b!=0$. Prove adjoining any one root gives a cyclic Galois extension of degree $n$.
+ In characteristic $p$, suppose $X^p-X-c$ is irreducible over $F$. Prove adjoining any one root gives a cyclic Galois extension of degree $p$. Explain why the derivative matters.
][
+ The product $(3+2 sqrt(2))(3-2 sqrt(2))=1$ gives norm one. With $a=3+2 sqrt(2)$, taking $x=1+a$ gives $4+2 sqrt(2)$, and scaling by $1/2$ gives $2+sqrt(2)$. Direct division yields $(2+sqrt(2))/(2-sqrt(2))=(2+sqrt(2))^2/2=3+2 sqrt(2)$.
+ Cross multiplication gives $x/y=sigma(x)/sigma(y)=sigma(x/y)$, so the ratio is fixed and belongs to $F$. Conversely scaling any solution by a nonzero member of $F$ leaves the quotient unchanged. For equal additive differences the subtraction $x-y$ is fixed, so all solutions are obtained by adding a base element.
+ We have $alpha^2-alpha=1$ since $alpha^2=alpha+1$. Adding one gives the second solution $alpha+1$. All solutions differ by a member of $FF_2$, so these two suffice.
+ Here $x=c-overline(c)$. A real $c$ gives zero, which is unusable in a quotient. Taking $c=i$ gives $x=2i$ and $x/overline(x)=-1$. This illustrates why existence of a nonzero sum needs proof.
+ If $x$ is a root, all $n$ elements $zeta^j x$ for $0<=j<n$ lie in $F(x)$ and are distinct because $x!=0$ and $zeta$ has order $n$. These exhaust the roots, giving a separable splitting field. Irreducibility gives degree $n$. The map $x mapsto zeta x$ extends to an automorphism and its iterates have $n$ distinct images of $x$, so it generates the group.
+ If $x$ is a root, so is $x+j$ for every $j in FF_p$ because $j^p=j$. These $p$ distinct elements lie in $F(x)$ and account for the entire polynomial. The derivative is $-1$, independently confirming separability despite the leading exponent $p$. The extension is a splitting field of degree $p$ and the map $x mapsto x+1$ extends to an automorphism of order $p$, making the group cyclic.
]

= Roots of unity

An $n$th root of unity returns to one after $n$ multiplications of the same factor. Some return earlier. The ones whose first return takes exactly $n$ steps are called primitive. When one primitive root generates a field over the rationals, which of the other roots can replace it under an automorphism?

== Read orders on a circle

For $n>=1$ let $zeta_n=cos((2pi)/n)+i sin((2pi)/n)$. The angle addition formulas give
$ zeta_n^k=cos((2pi k)/n)+i sin((2pi k)/n). $
The $n$ powers for $0<=k<n$ are distinct roots of $x^n-1$. They account for all roots by degree. The order of $zeta_n^k$ is $n/gcd(k,n)$, since the least positive $j$ with $n ∣ k j$ is this quotient. In particular the primitive roots are exactly the powers with $gcd(k,n)=1$.

#plate[
  #image("../art/fields-unity.svg", width: 87%, alt: "Twelve points on a circle are labeled by exponent, increasing counterclockwise from zero on the right. The table groups all exponents by order, highlighting 1, 5, 7 and 11 as the four of order twelve.")
][A label $k$ stands for $zeta_12^k$. From any highlighted point, successive powers visit all twelve positions before repeating.]

Write $phi(n)$ for the number of residue classes coprime to $n$, with $phi(1)=1$. It counts the primitive roots. Define the *cyclotomic polynomial*
$ Phi_n (x)=product_(1<=k<=n, gcd(k,n)=1) (x-zeta_n^k). $
It is monic of degree $phi(n)$. Grouping all $n$th roots by their exact orders gives
$ x^n-1=product_(d ∣ n) Phi_d (x). $
Indeed each order divides $n$, and a primitive $d$th root for $d ∣ n$ is an $n$th root. It occurs exactly once in this grouping.

== Why the coefficients are integers

We have $Phi_1 (x)=x-1$. Suppose the assertion is known for all positive integers smaller than $n$. The product of $Phi_d$ over proper divisors $d$ of $n$ is monic with integer coefficients. Divide $x^n-1$ by that product. Long division uses only integer coefficients since the divisor is monic. The displayed factorization over $CC$ shows the remainder vanishes and the quotient equals $Phi_n$. This proves integrality by induction.

#worked[The twelfth roots][
  We know $Phi_2 (x)=x+1$ and $(x^4-1)/(x^2-1)=x^2+1=Phi_4 (x)$. Consider
  $ (x^12-1)/(x^6-1)=x^6+1. $
  Of the divisors of twelve, only four and twelve fail to divide six. Hence the last expression is $Phi_4 (x)Phi_12 (x)$. Division gives $Phi_12 (x)=x^4-x^2+1$, in agreement with the four highlighted roots.
]

== A prime step among primitive roots

Take a primitive $n$th root $z$ and write $f$ for its minimal polynomial over $QQ$. It divides $Phi_n$ and has integer coefficients because it is a monic factor of $x^n-1$, as proved in Lesson 5. For a prime $p$ not dividing $n$, the power $z^p$ is again primitive. We claim it must be a root of the very same $f$.

Suppose it has a different minimal polynomial $g$. Then $f$ and $g$ are distinct monic irreducibles, so $f g$ divides $x^n-1$. Also $g(z^p)=0$ means $f(x)$ divides $g(x^p)$. All these divisibilities hold over $ZZ$ by monic division.

#block(breakable: false)[
Reduce coefficients modulo $p$, indicating the result with an overline. By Frobenius on sums and the fact that Frobenius fixes the prime field,
$ overline(f)(x) ∣ overline(g)(x^p)=overline(g)(x)^p. $
Choose an irreducible factor $q$ of $overline(f)$ over $FF_p$. It exists since reduction preserves the positive degree. Then $q ∣ overline(g)$ by primality of irreducibles. Consequently $q^2$ divides $overline(f) overline(g)$ and therefore divides $x^n-1$ over $FF_p$.
]

Yet the derivative $n x^(n-1)$ has no common root with $x^n-1$, since $p$ does not divide $n$ and zero is not a root of $x^n-1$. The polynomial is separable, a contradiction. Hence $z^p$ is a root of $f$ after all.

#idea[Irreducibility of cyclotomic polynomials][
  Every positive integer $k$ coprime to $n$ factors into primes not dividing $n$, with one corresponding to an empty product. Repeatedly applying the prime step, starting at $z$, shows $z^k$ is a root of $f$. All primitive roots are powers of this form because $z$ generates the full group of $n$th roots. Thus $f$ contains all $phi(n)$ roots of $Phi_n$. Since $f$ is a monic divisor of $Phi_n$, they coincide. In particular $[QQ(zeta_n):QQ]=phi(n)$.
]

== Which substitutions preserve arithmetic?

The field $QQ(zeta_n)$ is the splitting field of $x^n-1$, so it is Galois. By irreducibility every substitution $zeta_n mapsto zeta_n^k$ with $gcd(k,n)=1$ gives an automorphism $sigma_k$. Conversely these exhaust all automorphisms. Their composition satisfies
$ sigma_j sigma_k (zeta_n)=sigma_j (zeta_n^k)=zeta_n^(j k). $
Thus the Galois group is isomorphic to the group of invertible residues $(ZZ\/n ZZ)^times$ under multiplication. It is commutative, so every intermediate field is Galois over $QQ$ by Lesson 15. For $n=1$ the field is just $QQ$ and its group is trivial.

#worked[Complex conjugation in the group][
  For $n>=3$ complex conjugation is $sigma_(-1)$, since the conjugate of a point on the unit circle is its inverse. It fixes $zeta_n+zeta_n^(-1)=2cos((2pi)/n)$. The element $zeta_n$ satisfies $x^2-(zeta_n+zeta_n^(-1))x+1=0$ over the field of this sum and is nonreal. Thus the step from the sum to the full cyclotomic field has degree two. The sum generates exactly the real subfield fixed by complex conjugation.
]

#practice[
+ Compute $Phi_3$, $Phi_6$ and $Phi_8$ by dividing products associated with earlier divisors.
+ Determine the Galois group of $QQ(zeta_8)\/QQ$. Give all element orders and decide whether it is cyclic.
+ Show $QQ(zeta_12)=QQ(i,sqrt(3))$ and identify its real subfield.
+ For a prime $p$ compute $N_(QQ(zeta_p)\/QQ)(1-zeta_p)$ by evaluating $Phi_p$ at one.
+ Explain precisely where the prime-step proof would fail if $p ∣ n$. Give a concrete example with $n=6$.
+ Prove that a finite field of $q$ elements contains a primitive $n$th root of unity exactly when $n ∣ (q-1)$. What happens to $x^n-1$ in characteristic $p$ if $p ∣ n$?
][
+ Division by $x-1$ gives $Phi_3=x^2+x+1$. The quotient $(x^6-1)/(x^3-1)=x^3+1$ equals $Phi_2 Phi_6$, so divide by $x+1$ to get $Phi_6=x^2-x+1$. The quotient #box[$(x^8-1)/(x^4-1)=x^4+1$] leaves only $Phi_8$.
+ The invertible residues are $1,3,5,7$. Each squares to one modulo eight. Thus there is one identity and three elements of order two. This group has no element of order four and so is not cyclic.
+ We have $zeta_12=(sqrt(3)+i)/2$, giving one containment. Conversely $zeta_12^3=i$ and #box[$zeta_12+zeta_12^(-1)=sqrt(3)$]. Thus the fields agree. The elements fixed by conjugation are exactly $QQ(sqrt(3))$, by the index-two calculation.
+ The conjugates of $zeta_p$ are $zeta_p^j$ for $1<=j<p$. Therefore the desired norm is $product_(j=1)^(p-1)(1-zeta_p^j)=Phi_p (1)$. Since $Phi_p=1+x+dots+x^(p-1)$, this equals $p$.
+ If $p ∣ n$, then $z^p$ has smaller order and the derivative of $x^n-1$ vanishes modulo $p$. A repeated factor gives no contradiction. For $n=6$ and $p=2$, $zeta_6^2$ has order three, so its minimal polynomial is $Phi_3$ instead of $Phi_6$. Modulo two these two quadratics coincide.
+ The multiplicative group is cyclic of order $q-1$. Every element order divides this integer by the formula for a power of a generator. Conversely if #box[$n ∣ (q-1)$], raising a generator to $(q-1)/n$ gives exact order $n$. If $n=p m$, then #box[$x^n-1=(x^m-1)^p$] in characteristic $p$, so roots repeat.
]

= Which equations admit radicals?

The formula for a quadratic uses arithmetic and a square root. A root of $x^5-2$ also has a short expression, this time with a fifth root. Is every polynomial equation solvable by arithmetic and a finite sequence of root extractions? The answer depends on how the permutations of its roots can be separated into simpler groups.

== Two kinds of tower

Work inside $CC$ over a subfield $F$. A *radical tower* is a chain
$ F=K_0 subset.eq K_1 subset.eq dots subset.eq K_s $
where $K_j=K_(j-1)(b_j)$ with $b_j^(m_j) in K_(j-1)$ for some integer $m_j>=2$. Each step allows a choice of one complex root, followed by arbitrary field operations. Zero roots add nothing, so we may omit those steps. A nonconstant polynomial over $F$ is *solvable by radicals* if all its roots are contained in some such tower.

A finite group $G$ is *solvable* if it has a descending chain of subgroups
$ G=G_0 supset.eq G_1 supset.eq dots supset.eq G_s=lr({1}) $
such that $G_j$ is normal in $G_(j-1)$ and each quotient $G_(j-1)\/G_j$ is commutative. Only consecutive terms are required to satisfy normality. For example $S_3$ has the normal subgroup of the three rotations in the triangle of Lesson 13. The quotient has two elements and the rotation subgroup is cyclic. This gives a solvable chain.

For a normal subgroup $B$ of $A$, the quotient is commutative precisely when every *commutator* $x y x^(-1)y^(-1)$ for $x,y in A$ lies in $B$. Indeed the cosets commute exactly when the commutator represents the identity coset. Conversely any subgroup containing all those commutators is automatically normal, since $x b x^(-1)=(x b x^(-1)b^(-1))b$ belongs to it for each member $b$, and using $x^(-1)$ gives the reverse containment.

#idea[Two ways to inherit solvability][
  Every subgroup $H$ of a solvable group is solvable. Intersect each term of the chain with $H$. A commutator of two members of $H ∩ G_(j-1)$ lies both in $H$ and in $G_j$, so each new step works. Every homomorphic image is also solvable. Take images of the chain. A commutator of two images is the image of the commutator, so the same test applies.
]

== How one radical affects a Galois group

Suppose a field $M$ already contains every $m$th root of unity. Adjoin a nonzero $b$ satisfying $b^m=a in M$. Then $M(b)$ contains all roots of $x^m-a$, since they are $zeta b$ for $zeta^m=1$. Thus it is a splitting field in characteristic zero and is Galois over $M$.

Each $M$-automorphism $sigma$ has $sigma(b)=zeta_sigma b$. Since it fixes the roots of unity, the map $sigma mapsto zeta_sigma$ preserves products of automorphisms. Its kernel is trivial since fixing $b$ fixes the generated field. Hence the group embeds in the commutative group of $m$th roots of unity. If we adjoin roots of several equations $x^m-a_i$ at once, recording one multiplier for each chosen root gives the same conclusion. The group now embeds in a product of commutative groups.

A radical tower need not itself be Galois over $F$. For example the field of the positive cube root of two misses its other conjugates. To obtain all the relevant symmetries we enlarge the tower while preserving commutativity at each step.

#plate[
  #image("../art/fields-radical-tower.svg", width: 89%, alt: "In the original tower K grows to K(b) with b to the m equal to a. A larger Galois field M contains K. Its extension M prime contains K(b) and all the corresponding conjugate roots.")
][At a typical step, $K$ lies inside a field $M$ Galois over the original base $F$. We must include the roots obtained when the symmetries of $M$ move $a$.]

== Enlarge the tower one step at a time

Let $N$ be a common multiple of all exponents in the radical tower. Start with $M_0=F(zeta_N)$. This is a splitting field of $x^N-1$ and contains all roots of unity required in the tower. Its group over $F$ is commutative. Indeed every automorphism sends $zeta_N$ to a power with exponent coprime to $N$ and composition multiplies these exponents modulo $N$, just as in Lesson 19. The base field may restrict which powers occur.

Suppose the current field $K$ in the radical tower lies in a finite Galois extension $M\/F$ containing $M_0$. Let $b^m=a in K$ be the next step. Form the polynomial
$ P(x)=product_(sigma in Gal(M\/F))(x^m-sigma(a)). $
Every automorphism of $M$ over $F$ permutes these factors. Its coefficients lie in the fixed field $F$. Let $M'$ be obtained from $M$ by adjoining all the roots of $P$. It contains $b$ since the identity automorphism occurs. The previous argument gives a commutative Galois group for $M'\/M$.

Moreover $M'\/F$ is Galois. Take a polynomial over $F$ with splitting field $M$ and multiply it by $P$. The combined splitting field is $M'$, and characteristic zero guarantees separability of the extension even if factors repeat. We may therefore iterate this construction until a finite Galois extension $T\/F$ contains the whole radical tower.

== Read the descending chain

Each step of the enlarged tower is Galois and has commutative group. Inside $Gal(T\/F)$ take the successive subgroups fixing each field in the tower. If #box[$M subset.eq M'$] are consecutive fields, the Galois correspondence applied over $M$ gives
$ Gal(T\/M) \/ Gal(T\/M') ≅ Gal(M'\/M). $
Thus the descending chain has the required normality and commutative quotients. The last subgroup fixes all of $T$, so it is trivial. Hence $Gal(T\/F)$ is solvable.

If a polynomial splits in the radical tower, its splitting field $E$ lies in $T$. Since $E\/F$ is Galois, restriction onto $Gal(E\/F)$ is surjective. Solvability passes to this image. This proves necessity. In fact if just one root of an irreducible polynomial lies in a radical tower, the larger normal field $T$ already contains every conjugate, giving the same conclusion.

#idea[The solvability criterion in characteristic zero][
  A nonconstant polynomial over a subfield $F$ of $CC$ is solvable by radicals if and only if its splitting field over $F$ has a solvable Galois group.
]

== Reverse the argument using cyclic steps

Suppose now that $E$ is the splitting field and $G=Gal(E\/F)$ is solvable. Let #box[$d=abs(G)$]. If $d=1$ there is nothing to adjoin. Otherwise first adjoin $zeta_d$, itself a radical since its $d$th power is one. Put $K=F(zeta_d)$ and $L=E(zeta_d)$. Then $L\/K$ is the splitting field of the original polynomial over $K$.

#block(breakable: false)[
Restriction maps its Galois group injectively into $G$, since each map permutes the original roots and is determined by its action on $E$ and $K$. Thus $Gal(L\/K)$ is solvable.
]

We may refine its solvable chain so each nontrivial quotient is cyclic of prime order. In a nontrivial finite commutative quotient choose a maximal proper subgroup by finiteness. The group modulo this subgroup has no nontrivial proper subgroup, since one would pull back to a larger proper subgroup. Any nonidentity element therefore generates it, and its order must be prime since a cyclic group of composite order has a proper nontrivial subgroup. Taking preimages inserts a new step. Repeating on smaller quotients gives the claimed refinement.

#block(breakable: false)[
By the Galois correspondence the refined chain yields a tower from $K$ to $L$ of cyclic Galois extensions of prime degrees $p$. Each such prime divides $d$ because a finite group partitions into cosets of any subgroup, all of size equal to the subgroup order by translation. Thus the base of every step contains the primitive $p$th root $zeta_d^(d/p)$. Lesson 18 now proves each step is generated by one $p$th root. Prepending the step from $F$ to $K$ gives a radical tower containing all the original roots. This completes the proof.
]

#practice[
+ Give a radical tower over $QQ$ containing all roots of $x^3-2$ in which each step is Galois. Determine the order of each step's Galois group.
+ In the dihedral group of Lesson 16, use the rotation subgroup and its subgroups to exhibit a solvable chain with prime-order quotients. Translate the chain to fields.
+ Suppose $M$ contains $zeta_6$ and $b^6=a$ for some $a in M^times$. Prove $Gal(M(b)\/M)$ has order dividing six. Give an example where its order is strictly smaller.
+ For the step $K=QQ(sqrt(2))$, $b^2=sqrt(2)$, take $M=K$ in the enlargement construction. Compute $P$ and find its splitting field over $QQ$.
+ Prove that if an irreducible polynomial over $QQ$ has one root expressible by radicals over $QQ$, then all its roots are contained in a common radical tower. Explain why the Galois extension $T$ used in the proof is itself obtainable by radicals.
+ Suppose $G$ has a normal solvable subgroup $H$ and the quotient $G\/H$ is solvable. Prove that $G$ is solvable by joining two chains.
][
+ Adjoin $omega=(-1+i sqrt(3))/2$ with $omega^3=1$, then $a=root(3,2)$ with $a^3=2$. The first step has degree two and is Galois since it contains both roots of $x^2+x+1$. The second has degree three by Lesson 8 and contains $a,omega a,omega^2 a$, hence is Galois too. The group orders are two and three.
+ Use $G supset.eq ⟨r⟩ supset.eq ⟨r^2⟩ supset.eq lr({1})$. The first subgroup is normal because conjugation by $s$ takes $r$ to $r^(-1)$, and the remaining steps are inside a cyclic group. Each quotient has order two. The fields are $QQ subset.eq QQ(i) subset.eq QQ(i,sqrt(2)) subset.eq QQ(i,a)$.
+ The multiplier map embeds the group in the cyclic group of sixth roots of unity. Partitioning that group into cosets of the image shows the image order divides six. Take $M=QQ(zeta_6)=QQ(i sqrt(3))$ and $b=sqrt(2)$. Then $a=8$ belongs to $M$. The real elements of $M$ are rational, so $x^2-2$ stays irreducible there. The step is quadratic and the group has order two.
+ The two conjugates of $sqrt(2)$ are $sqrt(2)$ and $-sqrt(2)$. Thus #box[$P=(x^2-sqrt(2))(x^2+sqrt(2))=x^4-2$]. Its splitting field is $QQ(root(4,2),i)$ by Lesson 16.
+ Enlarge a radical tower containing the given root as in the proof. The starting roots of unity are obtained by extracting a root of one. At each later step the finitely many conjugate roots can be adjoined individually, each having a specified power in the preceding field. This makes the larger $T$ itself the top of a radical tower. It is normal over $QQ$, so it contains all roots of the original irreducible polynomial.
+ #block(breakable: false)[Pull the chain in $G\/H$ back along the quotient map. It descends from $G$ to $H$. At each stage commutators map into the next quotient subgroup, hence belong to its preimage. Therefore the pulled-back steps have normality and commutative quotients by the commutator test. Append the given chain inside $H$ down to the identity.]
]

= A quintic beyond radicals

Consider
$ f(x)=x^5-4x+2. $
This equation has real roots that can be approximated as closely as we like by bisection. We will prove that none of its five roots can be expressed using rational numbers, arithmetic and finitely many extractions of roots, even if complex intermediate values are allowed. The proof needs only two particular permutations of the roots.

== Count real roots without solving for them

#plate[
  #image("../art/fields-quintic.svg", width: 93%, alt: "The graph of x to the fifth minus four x plus two crosses the horizontal axis once between −2 and −1, once between 0 and 1 and once between 1 and 2.")
][The three marked crossings suggest how complex conjugation will act. To prove its precise action we need to exclude further real zeros.]

The values $f(-2)=-22$, $f(-1)=5$, $f(0)=2$, $f(1)=-1$ and $f(2)=26$ give sign changes on $(-2,-1),(0,1),(1,2)$. Each interval contains a zero by continuity. One proof repeatedly bisects an interval and retains a half with opposite signs at the ends unless the midpoint is a zero. The nested endpoints approach a common limit, whose value must be zero by continuity.

To bound the number of zeros put $c=root(4,4/5)$. For $0<=x<y$ we have
$ (f(y)-f(x))/(y-x)=y^4+y^3 x+y^2 x^2+y x^3+x^4-4. $
If $y<=c$, the sum of the five fourth-degree terms is strictly less than $5c^4=4$. If $x>=c$, it is strictly greater. Thus $f$ decreases from zero to $c$ and increases from $c$ onward. Since $f(-x)=4-f(x)$, it increases up to $-c$, decreases from $-c$ to $c$ and increases afterward. These three strictly monotone intervals allow at most three distinct real roots.

The polynomial is irreducible over $QQ$ by Eisenstein at two. It is separable in characteristic zero, so its five roots are distinct. Exactly two are nonreal and they are complex conjugates because the coefficients are real.

== Two permutations forced by arithmetic

Let $E$ be the splitting field inside $CC$ and $G=Gal(E\/QQ)$. By its action on the roots $G$ is a subgroup of $S_5$, the group of all permutations of five objects. Complex conjugation restricts to an automorphism of $E$ since it permutes its generators. It fixes the three real roots and swaps the other two. Thus $G$ contains a *transposition*, a permutation exchanging two objects and fixing the rest.

A single root generates a degree-five subfield by irreducibility. The tower law gives $5 ∣ [E:QQ]=abs(G)$. We need to turn this divisibility into a permutation of order five.

#idea[A counting proof of the required case of Cauchy's theorem][
  Count ordered five-tuples $(g_1,dots,g_5)$ of members of $G$ satisfying $g_1 g_2 g_3 g_4 g_5=1$. There are $abs(G)^4$ choices since the first four determine the fifth. Moving the first factor to the end replaces the product $P$ by $g_1^(-1)P g_1$. A cyclic shift therefore preserves the condition $P=1$.

  The tuples fall into sets of five distinct shifts, except those fixed by shifting. Indeed any nontrivial shift generates all rotations of five places. The number fixed is a multiple of five since the total is a multiple of five. At least one fixed tuple exists, the tuple of identities. Thus some other fixed tuple exists. Its entries are all equal to a single $g!=1$ with $g^5=1$, giving an element of order five.
]

Such an element in $S_5$ must be a five-cycle, since the orbit of any moved letter under its powers has length dividing five and greater than one. So $G$ contains a five-cycle and a transposition.

== Turn one swap into every swap

Label the roots $0,1,2,3,4$ in the order visited by the five-cycle $r$, so $r(j)=j+1$ modulo five. If the transposition $s$ swaps $a,b$, then $r^k s r^(-k)$ swaps $a+k,b+k$. So all swaps of step $b-a$ occur.

#plate[
  #image("../art/fields-pentagons.svg", width: 81%, alt: "Steps of one connect the five labels around a pentagon. Steps of two visit all five labels in the order 0, 2, 4, 1, 3 and return to zero.")
][Each edge gives a swap. Reversing direction covers the other two nonzero steps.]

The step is coprime to five, so the edges connect all positions. Swap two endpoints of a path by moving the first object to the end through adjacent swaps. Repeat the swaps in reverse, omitting the last one. This moves the former last object to the start and restores all interior objects.

Hence $G$ contains every transposition. Any permutation can be made by successively swapping the desired object into the next position while leaving earlier positions fixed. This proves $G=S_5$.

== Why a solvable chain is impossible

Write $(a b c)$ for the three-cycle sending $a$ to $b$, $b$ to $c$ and $c$ to $a$. Let $H$ be the subgroup of $S_5$ generated by all three-cycles. We will show that every step in a proposed solvable chain starting at $S_5$ must still contain $H$. Then the chain cannot finish at the identity.

#worked[A commutator producing a three-cycle][
  For distinct letters $a,b,c$ let $d,e$ be the two remaining letters. Put
  $ u=(a b)(d e), quad v=(b c)(d e). $
  Both belong to $H$. For instance $(a b)(d e)=(a d b)(a d e)$ by applying the right-hand cycle first, and the same formula with relabeled letters works for $v$. Both $u,v$ are self-inverse. The two copies of $(d e)$ cancel, so $u v=(a b)(b c)=(a b c)$. Therefore
  $ u v u^(-1)v^(-1)=(a b c)^2=(a c b). $
  As the letters vary this produces every three-cycle as a commutator of members of $H$.
]

#block(breakable: false)[
If a term of a solvable chain contains $H$, the next must contain all these commutators by the test of Lesson 20. Thus it contains every three-cycle and hence $H$. By induction the final term cannot be trivial. This proves $S_5$ is not solvable.

The Galois group criterion of Lesson 20 now excludes a radical expression even for one root of this irreducible polynomial. In particular a formula using only radicals that worked for every rational quintic would have to work for this one, which is impossible. The example $x^5-2$ shows why the individual equation matters.
]

#practice[
+ Approximate the middle real root of $f$ by finding a sign-changing interval of length at most $1/8$ inside $[0,1]$. Give an error bound for the midpoint.
+ If $r$ acts by adding one modulo five and the initial swap is $(0 2)$, list the five conjugate swaps. How can you swap zero and four by using the path through two?
+ Verify $(a b)(d e)=(a d b)(a d e)$ by recording the image of each moved letter. Which letter of the five stays fixed?
+ Repeat the tuple argument for a prime $p$ dividing the order of a finite group. Where does primality enter?
+ Prove that a subgroup of $S_p$ containing a $p$-cycle and a transposition is all of $S_p$ when $p$ is prime. Explain why the same argument can fail with six letters.
+ The polynomial $x^5-2$ is irreducible and has just one real root. What permutation does complex conjugation produce? Give a radical tower containing all its roots and identify the missing ingredient in the proof for $f$.
][
+ We have $f(1/2)=1/32>0$ and $f(5/8)=3125/32768-1/2<0$. Thus $[1/2,5/8]$ has the required length. The midpoint $9/16$ has error at most half that length, $1/16$, since the root lies in the interval.
+ They are $(0 2),(1 3),(2 4),(3 0),(4 1)$. The product $(0 2)(2 4)(0 2)$ exchanges zero and four by conjugating the middle swap. It restores two and leaves the other letters alone.
+ Apply $(a d e)$ first. The composite gives $a mapsto b$, $b mapsto a$, $d mapsto e$, $e mapsto d$. The letter $c$ occurs in neither cycle and remains fixed.
+ The $p$-tuples with product one number $abs(G)^(p-1)$ and are closed under cyclic shift. A shift orbit has length one or $p$ since its length divides the prime $p$. The number of fixed tuples is a positive multiple of $p$, hence more than one. A nonidentity fixed tuple gives $g!=1$ with $g^p=1$, forcing order $p$ by primality.
+ Label by residues modulo $p$ along the given cycle. The conjugate swaps connect every pair at a fixed nonzero step, which visits all positions by coprimality with $p$. The path argument then produces every transposition. With six positions, step two connects only positions of equal parity. The six-cycle and the swap $(0 2)$ preserve the partition into the two parity classes as an unordered pair, so they do not generate all permutations.
+ The remaining four roots form two nonreal conjugate pairs. Complex conjugation swaps both pairs simultaneously, giving a product of two disjoint transpositions. Adjoin a primitive fifth root of unity $zeta_5$ and then the positive fifth root of two. Their products $zeta_5^j root(5,2)$ give all five roots. The single transposition crucial in the other argument is absent here, as solvability together with the five-cycle also confirms.
]

= What a compass can construct

One diagonal took us from the unit square to $sqrt(2)$. To double the volume of a cube with side one we need a new side $x$ satisfying $x^3=2$. Could a longer construction with lines and circles produce this length? We need a description of every possible intersection, independent of any specific drawing.

== Fix the allowed moves

Start with the points $(0,0)$ and $(1,0)$. An unmarked straightedge draws the line through any two distinct known points. A compass draws a circle about a known center using the distance between two distinct known points as its radius. We can keep any isolated intersection points of two curves already drawn. A point is *constructible* if it can be obtained after finitely many moves. A real number is constructible if its point on the horizontal axis is constructible.

The usual perpendicular and parallel constructions are available. For example circles of the same radius around two points, with radius larger than half their separation, meet in two points on the perpendicular bisector. To draw a perpendicular through a point to a line, choose a circle around the point cutting the line twice. The perpendicular bisector of that chord passes through the point. A second perpendicular gives a parallel. A radius large enough can be obtained by repeatedly doubling a known positive length. Thus one may construct the coordinate axes, copy lengths, and project points onto the axes.

== Translate an intersection into equations

Suppose all currently known coordinates belong to a subfield $K$ of $RR$. A line through two known points has an equation $a x+b y=c$ with $a,b,c in K$, obtained by using the differences of their coordinates for a direction. A circle has equation
$ (x-u)^2+(y-v)^2=r^2, $
where $u,v$ and the squared radius $r^2$ lie in $K$. Only the square of a measured distance occurs, so no new square root is needed for these coefficients.

Intersecting two nonparallel lines requires only field operations by elimination. For a line and circle solve the linear equation for one coordinate in terms of the other, choosing a nonzero coefficient. Substitution gives a quadratic with coefficients in $K$. Any real solution has both coordinates in $K(sqrt(d))$ for a nonnegative discriminant $d in K$.

#block(breakable: false)[
For two circles subtract the equations to cancel $x^2+y^2$. If the centers differ this gives a line, returning us to the previous case. Concentric circles have no isolated intersections of positive-radius curves.
]

Consequently every finite construction lies in a tower of real fields beginning at $QQ$, where each step adjoins a square root of a nonnegative element of the preceding field. Each degree is one or two. By the tower law the total degree is a power of two, and the degree of each coordinate divides that power.

== Perform arithmetic with a straightedge

We also need the reverse direction. Sums and differences of signed lengths are obtained by copying distances along a line in the appropriate direction. To multiply positive $a,b$, choose perpendicular rays from $O$. On the horizontal ray mark distances one and $b$, and on the other mark $a$. Join the marks for one and $a$. Draw a parallel through the mark for $b$.

#plate[
  #image("../art/fields-product.svg", width: 66%, alt: "Two similar right triangles share the origin. The smaller has base one and height a, and the larger has base b and height ab. Their sloping sides are parallel.")
][The height-to-base ratio is $a$ in both triangles. The figure shows $b>1$. The same parallel construction works when the second base is shorter than one.]

The second height is $a b$ by similar triangles. To obtain $a/b$, join the point at height $a$ to the point at distance $b$ along the base. Draw the parallel through the unit base point. The resulting height is $a/b$. Reflections handle signs, and multiplication by zero needs no construction. Division always assumes a nonzero denominator.

== Construct the positive square root

For $a>0$ place $A,P,B$ in that order on a line with $A P=1$ and $P B=a$. Draw the circle with diameter $A B$. The perpendicular through $P$ meets the upper semicircle at $Q$.

#plate[
  #image("../art/fields-mean.svg", width: 86%, alt: "Point P divides diameter AB of a semicircle into lengths one and a. The perpendicular at P meets the semicircle at Q, forming two right triangles with common height h.")
][The midpoint $O$ is the circle's center. The altitude $P Q$ has square equal to the product $A P dot P B$.]

The angle at $Q$ in triangle $A Q B$ is right by the angle in a semicircle. The two smaller right triangles $A P Q$ and $Q P B$ are similar because their acute angles match. Writing $h=P Q$ gives $1/h=h/a$, hence $h=sqrt(a)$. Alternatively the circle has radius $(1+a)/2$ and horizontal distance $abs(a-1)/2$ from its center to $P$. Subtracting the squares gives $h^2=a$. Zero has its own square root, already known.

#idea[Constructibility criterion][
  A real number is constructible exactly when it belongs to some finite tower of real square-root extensions of $QQ$. The intersection argument proves necessity. Conversely rational numbers are constructible by arithmetic on the unit segment. At each step the new square root is constructible by the semicircle, and the field it generates consists of expressions in earlier constructible numbers and this root. The arithmetic constructions finish the induction.
]

#worked[Two impossible tasks][
  Doubling the unit cube requires $root(3,2)$, of degree three by Eisenstein, so no such construction exists.

  If we could trisect the $60 degree$ angle of an equilateral triangle, doubling the horizontal coordinate of the $20 degree$ point on the unit circle would construct #box[$z=2cos(20 degree)$]. The triple-angle identity gives #box[$z^3-3z=2cos(60 degree)=1$]. The monic cubic #box[$x^3-3x-1$] has no rational root, since the only candidates $1,-1$ give $-3,1$. Thus $z$ has degree three. This rules out a general trisection by straightedge and compass.
]

== A power-of-two degree can still fail

The degree of a constructible number is a power of two. A stronger necessary condition concerns *all* the conjugates together. Apply the enlargement argument of Lesson 20 to the square-root tower. All exponents are two, so the roots of unity needed initially are already rational. Each enlarged step has a Galois group contained in a product of copies of $lr({1,-1})$, hence has order a power of two. The total Galois extension has degree a power of two and contains all conjugates by normality. Therefore the splitting field of the minimal polynomial also has degree a power of two.

#worked[A real quartic root that cannot be drawn][
  Consider $f=x^4-x-1$. It has a real root between one and two by the sign change. Modulo two the polynomial becomes $x^4+x+1$. It has no linear factor, and the only irreducible quadratic $x^2+x+1$ leaves remainder one since $x^3=1$ modulo that quadratic. Thus $f$ is irreducible over $QQ$.

  In its splitting field group the four roots into two pairs, writing
  $ f=(x^2-s x+p)(x^2+s x+q). $
  The opposite linear coefficients follow from the missing cubic term. Comparison gives $p+q=s^2$, $s(p-q)=-1$ and $p q=-1$. Put $y=s^2$. Then
  $ 1=s^2 (p-q)^2=y((p+q)^2-4p q)=y(y^2+4). $
  The cubic $y^3+4y-1=0$ has no rational root by testing $1,-1$. Thus the splitting field contains an element of degree three. The tower law makes the splitting field degree divisible by three. The real root therefore fails the construction test despite having degree four.
]

== A complete test using the splitting field

The stronger necessary condition is also sufficient for any real algebraic number. The group argument below explains why all the quadratic steps can be kept inside the real numbers, even if the splitting field contains nonreal roots.

#idea[An index-two enlargement][
  Let $G$ be a finite group whose order is a power of two. Every proper subgroup $H$ lies in a subgroup $J$ with $abs(J)=2 abs(H)$.

  Let $H$ act by left multiplication on the left cosets $g H$ of $H$ in $G$. There are $abs(G)/abs(H)$ cosets, an even number. Each orbit has size dividing $abs(H)$ because the map $h mapsto h g H$ onto that orbit has equal-size fibers. Indeed the $h$ giving the same image as $h_0$ are $h_0$ times the subgroup fixing $g H$. So every orbit with more than one point has even size.

  The number of fixed cosets is therefore even. A coset $g H$ is fixed exactly when $g^(-1)H g subset.eq H$, which by equal sizes means equality. The elements $g$ satisfying this equality form a subgroup $N$ by composition and inversion, and $H$ is normal in $N$. The fixed cosets are exactly the members of $N\/H$. There is at least one, $H$ itself. Thus $N\/H$ has positive even order.

  Every finite group of even order has an element of order two. Pair each element with its inverse. An even number of self-inverse elements remain, including the identity, hence at least one more. Take the preimage in $N$ of the two-element subgroup it generates in $N\/H$. This preimage is a subgroup $J$ consisting of two cosets of $H$, as required.
]

Let $z$ be real algebraic and suppose its minimal polynomial has splitting field $S$ of degree a power of two over $QQ$. The Galois group $G$ has that same order by characteristic zero. Start with $H=Gal(S\/QQ(z))$ and repeatedly enlarge it by index two until reaching $G$. The corresponding fixed fields, read in reverse, form a tower of degree-two steps from $QQ$ to $QQ(z)$. Every one lies in $QQ(z) subset.eq RR$.

A real quadratic step $E\/K$ adjoining a root of $x^2+b x+c$ requires only the square root of the positive discriminant $b^2-4c$. Indeed any element outside $K$ generates the degree-two step, and its irreducible quadratic cannot have a repeated root. Thus the tower makes $z$ constructible.

#practice[
+ Describe how to construct $sqrt(3)+1/sqrt(2)$ from a unit segment. Give an explicit tower containing it.
+ In the semicircle construction choose $a=9/4$. Compute the radius, the distance $O P$ and the height $P Q$. Check using both formulas.
+ If a real element $alpha$ has degree two over a field $K subset.eq RR$ of constructible numbers, prove $alpha$ is constructible.
+ Prove that the volume of a cube can be multiplied by eight by a straightedge and compass construction, but cannot be multiplied by three starting from a unit cube.
+ Determine whether a $90 degree$ angle can be trisected. Explain why this is consistent with the $60 degree$ obstruction.
+ Prove every real root of an irreducible cubic over $QQ$ is nonconstructible. Does the same conclusion hold for every real root of a degree-three polynomial over $QQ$ without irreducibility?
][
+ Construct segments of lengths two and three by copying the unit. The two semicircles give their square roots. Divide one by $sqrt(2)$ using parallels, then add $sqrt(3)$. The field tower $QQ subset.eq QQ(sqrt(2)) subset.eq QQ(sqrt(2),sqrt(3))$ contains the result.
+ The radius is $(1+9/4)/2=13/8$. The distance from the midpoint to $P$ is $abs(9/4-1)/2=5/8$. Thus $P Q=sqrt((169-25)/64)=3/2$. Equivalently $P Q=sqrt(1 dot 9/4)=3/2$ by similarity.
+ Its minimal polynomial is $x^2+b x+c$ with $b,c in K$. Since it has a real root and is irreducible over $K$, the discriminant $b^2-4c$ is positive. Its square root is constructible, and the two roots $(-b plus.minus sqrt(b^2-4c))/2$ are obtained by arithmetic on constructible numbers.
+ Multiplying the side length by two multiplies the volume by $2^3=8$, and doubling a segment is allowed. A cube of volume three requires side $root(3,3)$ of degree three by Eisenstein at three. It fails the necessary degree test.
+ Construct a $60 degree$ angle using an equilateral triangle and bisect it to get $30 degree$. This is one third of $90 degree$. The obstruction concerns a different input angle and therefore excludes a procedure valid for all inputs.
+ Each root of an irreducible cubic over $QQ$ has degree three and cannot lie in a tower of square-root extensions. A reducible cubic can have constructible roots. For instance $(x-1)(x^2-2)$ has roots $1,sqrt(2),-sqrt(2)$, all constructible.
]

= Classify the regular polygons

Construct a regular hexagon by stepping a radius around its circle. Bisect right angles to build a regular octagon. The heptagon between them resists such constructions. We can now decide whether this resistance reflects a lack of ingenuity or a genuine obstruction.

#plate[
  #image("../art/fields-neighbors.svg", width: 96%, alt: "Regular polygons with seven, eight and nine sides, labeled respectively with totients 6, 4 and 6.")
][The number of primitive roots of unity is a power of two only for the middle polygon. We will prove that this difference decides constructibility.]

== Reduce the drawing to one real number

Fix $n>=3$. Work on the unit circle with one vertex $A=(1,0)$. A regular $n$-gon has next vertex $B=(cos theta,sin theta)$ for $theta=(2pi)/n$. If the polygon is constructible, the horizontal coordinate $cos theta$ is constructible by projection. Conversely if $cos theta$ is constructible, then so is the positive square root $sin theta=sqrt(1-cos^2 theta)$ since #box[$0<theta<pi$]. Draw the perpendicular through the horizontal coordinate and take the upper intersection with the unit circle.

#plate[
  #image("../art/fields-chord.svg", width: 87%, alt: "A regular pentagon on the unit circle has adjacent vertices A and B. The projection P of B onto the horizontal diameter gives the coordinate cos theta, and the highlighted chord AB advances by one side.")
][For this pentagon $P$ lies to the right of $O$. The signed coordinate of $P$ is $cos theta$ for every $n$, and the squared side length is $(1-cos theta)^2+sin^2 theta=2-2cos theta$.]

With the chord length $A B$ in the compass, a circle centered at $B$ gives the previous and next vertices as its intersections with the unit circle. Repeatedly choose the new intersection. Each step advances by the same central angle, visiting all $n$ vertices before returning to $A$. Thus the drawing is equivalent to constructing one real coordinate. Even if we start with a polygon of another size or orientation, the perpendicular bisectors of two adjacent sides give its center. Divide the side length by the radius to obtain the unit-circle chord $s$. Then $cos theta=1-s^2/2$ by the diagram.

== A degree that decides the question

Write $z=zeta_n$ and $c=z+z^(-1)=2cos((2pi)/n)$. Lesson 19 gives $[QQ(z):QQ]=phi(n)$. Since $z$ is nonreal and solves $x^2-c x+1=0$, we have
$ [QQ(c):QQ]=phi(n)/2. $
Thus constructibility requires $phi(n)$ to be a power of two by the degree condition in Lesson 22.

For sufficiency suppose $phi(n)$ is a power of two. The field $QQ(z)$ is Galois over $QQ$ as the splitting field of $x^n-1$. It contains $c$ and therefore all conjugates of $c$. The splitting field of the minimal polynomial of $c$ is a subfield of $QQ(z)$, so its degree divides $phi(n)$. The complete test of Lesson 22 now proves that $c$ is constructible. Dividing by two gives the horizontal coordinate we need.

#idea[The polygon criterion][
  The regular $n$-gon for $n>=3$ is constructible by straightedge and compass exactly when $phi(n)$ is a power of two. Here the cyclotomic splitting field ensures sufficiency. For arbitrary algebraic numbers, a degree that is a power of two alone would leave a gap in the argument.
]

#worked[The pentagon directly][
  Let $z=zeta_5$. Divide $1+z+z^2+z^3+z^4=0$ by $z^2$ to get
  $ (z^2+z^(-2))+(z+z^(-1))+1=0. $
  For $c=z+z^(-1)$ the first parenthesis equals $c^2-2$. Hence $c^2+c-1=0$. The angle $(2pi)/5$ is less than $pi/2$, so choose the positive root $c=(sqrt(5)-1)/2$. Constructing $(sqrt(5)-1)/4$ on the axis gives the required coordinate exactly.
]

== Count the invertible residues

For a prime power $p^e$ with $e>=1$, the classes failing to be coprime are exactly the multiples of $p$. There are $p^(e-1)$ of these among $p^e$ classes. Thus
$ phi(p^e)=p^(e-1)(p-1). $
For coprime positive integers $a,b$ each residue modulo $a b$ corresponds to a pair of residues modulo $a$ and $b$. To see this choose $u,v$ with $u a+v b=1$. Given residues represented by $r,s$, the integer $r v b+s u a$ reduces to $r$ modulo $a$ and to $s$ modulo $b$. Any two solutions differ by a multiple of both coprime moduli and hence by a multiple of their product. A class is invertible modulo $a b$ exactly when both component classes are invertible, so $phi(a b)=phi(a)phi(b)$.

Write $n=2^a p_1^(e_1) dots p_r^(e_r)$ for distinct odd primes $p_j$, positive exponents $e_j$ and nonnegative $a$. From the formula, the factor $2^a$ contributes a power of two, using $phi(1)=1$ when $a=0$. For an odd prime $p$, the factor $p^(e-1)(p-1)$ is a power of two exactly when $e=1$ and $p-1$ is a power of two.

== Which odd primes can occur?

If $p=2^m+1$ is an odd prime and $m>=1$ has an odd factor $b>1$, write $m=b d$. Then $p=(2^d)^b+1$ is divisible by $2^d+1$ by the odd-power sum factorization. This is a proper divisor, impossible. Hence $m=2^k$ for some $k>=0$. Primes of the form $2^(2^k)+1$ are called *Fermat primes*.

#block(breakable: false)[
#idea[Gauss–Wantzel criterion][
  For $n>=3$ a regular $n$-gon is constructible exactly when $n$ is a power of two times a product of distinct Fermat primes. The exponent on two may be zero, and the product of odd primes may be empty. Each odd factor must itself be prime.
]
]

#block(breakable: false)[
#worked[Decide before drawing][
  For $n=15=3 dot 5$, the totient is $2 dot 4=8$, so a regular fifteen-sided polygon is constructible. For $n=45=3^2 dot 5$ the totient is $6 dot 4=24$. The repeated odd prime prevents constructibility.

  For $n=17=2^4+1$ the totient is sixteen. Thus the real coordinate $2cos((2pi)/17)$ has degree eight. It can be reached in three successive quadratic steps by the subgroup construction of Lesson 22. The next lesson will exhibit these steps explicitly.
]
]

#practice[
+ Classify the regular polygons with $n=10,12,14,18,20,24,25,30$ sides. Give each totient.
+ For $n=17,34,51,85$ compute the degree of $2cos((2pi)/n)$ over $QQ$ and decide constructibility.
+ Prove that if a regular $n$-gon is constructible, then so is a regular $2n$-gon. Give both a drawing argument and an arithmetic argument.
+ For odd $n>=3$ show directly that $QQ(zeta_(2n))=QQ(zeta_n)$ by expressing each root in terms of the other. What changes for even $n$?
+ Give a direct construction of a central angle of $(2pi)/15$ by combining the central angles of a triangle and a pentagon. Explain how to subtract the angles.
+ Suppose distinct odd primes $p,q$ satisfy $p ∣ (q-1)$. Prove a regular $p q$-gon cannot be constructed with straightedge and compass.
][
+ The totients in the given order are $4,4,6,6,8,8,20,8$. Only powers of two qualify, giving $10,12,20,24,30$ as the constructible cases. The factors seven, $3^2$ and $5^2$ cause the failures for fourteen, eighteen and twenty-five respectively.
+ The four factorizations are $17,2 dot 17,3 dot 17,5 dot 17$. Their totients are $16,16,32,64$, so the real degrees are $8,8,16,32$. All four are powers of two and the polygons are constructible.
+ Bisect each central angle of the constructed polygon and add the intersection of each bisector with the circle between the original vertices. This doubles the number of equal angles. Arithmetically an extra factor of two changes only the allowed exponent of two, leaving the odd prime conditions unchanged.
+ Always $zeta_(2n)^2=zeta_n$. For odd $n$ we have $zeta_n^((n+1)/2)=-zeta_(2n)$ by adding $pi$ to the angle $pi/n$, so the reverse containment holds. For even $n$ the power of two in $n$ already has positive exponent. Its totient factor doubles when that exponent increases by one, so $phi(2n)=2phi(n)$. The field extension now has degree two.
+ Two pentagon central angles minus one triangle central angle give #box[$2((2pi)/5)-(2pi)/3=(2pi)/15$]. On one circle mark the common starting ray. Advance two pentagon sides and separately one triangle side in the same direction. The rays to the endpoints differ by exactly this angle, and their chord gives the desired side.
+ The totient is $(p-1)(q-1)$ by coprimality. Since $p$ is an odd divisor of #box[$q-1$], the totient has an odd prime factor. It cannot be a power of two, so the polygon criterion excludes it.
]

= Construct a regular seventeen-gon

The last lesson proved that a regular polygon with seventeen sides can be constructed. We still need the actual lengths. Our task is to start with one unit, make a sequence of arithmetic operations and square roots, and locate two adjacent vertices exactly. A calculator can check the drawing afterward.

== Pair each root with its reflection

Let $z=zeta_17$ and define
$ c_j=z^j+z^(-j)=2cos((2pi j)/17). $
We seek $c_1/2$, the horizontal coordinate of the next vertex after $(1,0)$. Since #box[$z^17=1$], subscripts on $c$ are read modulo seventeen and $c_(-j)=c_j$. Thus $c_0=2$ and we need only $c_1,dots,c_8$ for the other indices. The geometric sum #box[$1+z+dots+z^16=0$] gives
$ c_1+c_2+dots+c_8=-1. $
Multiplying two pairs and grouping the four resulting powers gives the key rule
$ c_j c_k=c_(j+k)+c_(j-k). $
For example $c_4 c_7=c_11+c_(-3)=c_6+c_3$.

#plate[
  #image("../art/fields-pairs.svg", width: 82%, alt: "The nonzero exponents mod seventeen are paired by reflection across the real axis. The pairs indexed by 1, 2, 4, 8 form one color and those indexed by 3, 5, 6, 7 form the other.")
][Each vertical chord joins $z^j$ and $z^(-j)$. Their imaginary coordinates cancel. The highlighted chord joins the powers four and thirteen, giving the real sum $c_4$.]

== Find a useful way to split the sum

The substitution $z mapsto z^2$ is a field automorphism by Lesson 19. It sends $c_j$ to $c_(2j)$. After reducing the doubled indices by reflection, it gives two cycles
$ 1 -> 2 -> 4 -> 8 -> 1, quad 3 -> 6 -> 5 -> 7 -> 3. $
The two orbit sums
$ A=c_1+c_2+c_4+c_8, quad B=c_3+c_5+c_6+c_7 $
are therefore fixed by this substitution. The real field $QQ(c_1)$ has degree eight and contains all $c_j$ by the recurrence $c_(j+1)=c_1 c_j-c_(j-1)$. The substitution has order four on this field by the first cycle, since $c_1,dots,c_8$ are distinct. By the fixed field theorem its fixed field has degree two over $QQ$. This explains why we expect a quadratic equation for $A$ and $B$.

#plate[
  #image("../art/fields-periods.svg", width: 97%, alt: "The sum minus one splits into A and B. A splits into C = c1 + c4 and D = c2 + c8. B splits into E = c3 + c5 and F = c6 + c7.")
][The next split takes alternating entries of each cycle. It is the orbit decomposition of the square of the substitution, which multiplies indices by four.]

We know $A+B=-1$. To find the product, use the table. The entry $(u,v)$ stands for #box[$c_j c_k=c_u+c_v$].

#plate[
  #table(
    columns: 5,
    table.header($j " against " k$, $3$, $5$, $6$, $7$),
    $1$, $(4,2)$, $(6,4)$, $(7,5)$, $(8,6)$,
    $2$, $(5,1)$, $(7,3)$, $(8,4)$, $(8,5)$,
    $4$, $(7,1)$, $(8,1)$, $(7,2)$, $(6,3)$,
    $8$, $(6,5)$, $(4,3)$, $(3,2)$, $(2,1)$,
  )
][For example the last entry uses $8+7=15$, which reflects to two, and $8-7=1$. Count how many times each index occurs in all sixteen entries.]

Each index occurs four times, so $A B=4(c_1+dots+c_8)=-4$.

Thus $A,B$ solve $x^2+x-4=0$. We must distinguish the two roots to choose lengths correctly. Since $(2pi)/17<pi/6$ and $(4pi)/17<pi/4$, we have $c_1>sqrt(3)$ and $c_2>sqrt(2)$. Also $c_4>0$ and $c_8> -2$. Together these inequalities imply $A>0$. Thus the first square root gives
$ A=(-1+sqrt(17))/2, quad B=-1-A. $

#block(breakable: false)[
== Split the first cycle again

Set $C=c_1+c_4$ and $D=c_2+c_8$. Then $C+D=A$. Multiplying gives
$ C D&=(c_3+c_1)+(c_8+c_7) \
 &quad +(c_6+c_2)+(c_5+c_4)=-1. $
The angles $(2pi j)/17$ increase from zero toward $pi$ for $1<=j<=8$, so #box[$c_1>c_2>dots>c_8$]. In particular $C>D$. Therefore the larger root of $x^2-A x-1=0$ is
$ C=(A+sqrt(A^2+4))/2. $
This is our second square-root step.
]

#worked[Recover the other pair without another square root][
  To split $C$ into $c_1$ and $c_4$ we need their product
  $ c_1 c_4=c_5+c_3=E. $
  We could find $E$ and $F=c_6+c_7$ by another quadratic using $E+F=B$. Instead multiply $C$ by $E$ and look for the existing sums,
  $ C E&=(c_4+c_2)+(c_6+c_4) \
  &quad +(c_7+c_1)+(c_8+c_1) \
  &=2C+D+F. $
  Since $D=A-C$, $F=B-E$ and $A+B=-1$, this becomes #box[$C E=C-1-E$]. Hence
  $ E=(C-1)/(C+1). $
  The denominator is nonzero because $C=c_1+c_4>0$. The length we need from the other cycle is already in $QQ(C)$.
]

#block(breakable: false)[
The roots of $x^2-C x+E=0$ are $c_1,c_4$. Since $c_1>c_4$, the discriminant is $(c_1-c_4)^2>0$ and the third square root gives
$ c_1=(C+sqrt(C^2-4E))/2. $
]

== Recover the coordinate of the next vertex

The coordinate $c_1/2$ has degree eight by Lesson 23. Each square-root step can at most double the degree, so all three steps are necessary.

#block(breakable: false)[
#idea[Lengths for the drawing][
  Starting with one unit, use the arithmetic and semicircle constructions of Lesson 22 to obtain
  $ A&=(sqrt(17)-1)/2, \
    C&=(A+sqrt(A^2+4))/2, \
    E&=(C-1)/(C+1), \
    x&=(C+sqrt(C^2-4E))/4. $
  All square roots here are positive. The successive values rounded to six decimal places are $1.561553$, $2.049481$, $0.344151$ and $0.932472$. Use the exact lengths for the construction.
]
]

#plate[
  #image("../art/fields-seventeen.svg", width: 93%, alt: "A regular seventeen-gon on the unit circle. The rightmost vertex V0 and the upper intersection V1 have a highlighted chord. The enlarged detail shows the perpendicular projection of V1 onto the diameter at P.")
][Mark $P$ at distance $x$ to the right of the center $O$. The perpendicular to the diameter through $P$ meets the upper semicircle at $V_1$. The right panel enlarges the small triangle at the end of the diameter.]

#block(breakable: false)[
== Close the polygon

Draw the unit circle centered at $O$ with horizontal radius ending at $V_0$. Place $P$ as in the diagram. Since $x=cos((2pi)/17)$, the upper intersection is precisely the point corresponding to $z$. Set the compass opening to $V_0 V_1$. The new intersection from $V_1$ gives $V_2$, and repeating produces the vertices for $z^3,z^4,dots$. The side length $s$ satisfies
$ s^2=(1-x)^2+1-x^2=2-2x. $
It is about $0.367499$ for a unit radius. The order of $z$ is exactly seventeen, so there is no earlier return and the seventeenth step closes the polygon.
]

#practice[
+ Derive $c_j c_k=c_(j+k)+c_(j-k)$ by expansion. Use the identity to compute $c_8^2$ and $c_7 c_6$ in terms of indices from zero to eight.
+ Verify $E F=-1$ for the two sums from the second cycle. Express $E$ using a square root and $B$, choosing the correct sign by comparing cosines.
+ Prove that the fields $QQ(A)$ and $QQ(C)$ have degrees two and four over $QQ$. Give both a direct argument for the first and a tower argument using the final degree for the second.
+ Suppose you accidentally take the smaller root at the last step while keeping $A,C,E$ correct. Which vertex above the axis do you obtain? How many distinct vertices will stepping by the resulting chord visit?
+ Compute the product $c_2 c_8$. Give a quadratic equation with roots $c_2,c_8$ whose coefficients can be obtained without another square root after $A,C$ are known.
+ Derive the monic degree-eight minimal polynomial of $c_1$ without multiplying eight conjugates. Use $c_0=2$, $c_1=t$, $c_(j+1)=t c_j-c_(j-1)$ and #box[$1+c_1+dots+c_8=0$].
][
+ Multiplying $(z^j+z^(-j))(z^k+z^(-k))$ pairs the terms with exponents $plus.minus(j+k)$ and $plus.minus(j-k)$, giving the formula. Thus $c_8^2=c_16+c_0=c_1+2$ and #box[$c_7 c_6=c_13+c_1=c_4+c_1=C$].
+ Expand $(c_3+c_5)(c_6+c_7)$. The four products give $ (c_8+c_3)+(c_7+c_4)+(c_6+c_1)+(c_5+c_2)=-1. $ Since $E+F=B$ and $c_3>c_6$, $c_5>c_7$, the larger root is $E=(B+sqrt(B^2+4))/2$. It agrees with $(C-1)/(C+1)$ by the product computation in the lesson.
+ The first formula gives $QQ(A)=QQ(sqrt(17))$, quadratic since seventeen is prime. Next $C$ solves a quadratic over $QQ(A)$ and recovers $A=C-1/C$ by $C D=-1$. Thus $QQ(C)$ has degree at most four and contains $QQ(A)$. The final formula puts $c_1$ in an extension of $QQ(C)$ of degree at most two. Since $c_1$ has degree eight, the tower law forces $QQ(C)$ to have degree at least four, hence exactly four.
+ The smaller root is $c_4$, so its half is the coordinate of $z^4$. The upper point is $V_4$ because $(8pi)/17$ lies between zero and $pi$. Each further step advances by four indices. The order of $z^4$ is $17/gcd(4,17)=17$. All seventeen vertices occur, in the order of a star polygon.
+ We get $c_2 c_8=c_10+c_(-6)=c_7+c_6=F$. Also $c_2+c_8=D=A-C$. Compute $B=-1-A$, $E=(C-1)/(C+1)$ and $F=B-E$. The desired equation is $x^2-D x+F=0$.
+ Begin with $c_2=t c_1-c_0=t^2-2$. At each step multiply the previous row by $t$ and subtract the row before it. This gives $ c_3&=t^3-3t, \ c_4&=t^4-4t^2+2, \ c_5&=t^5-5t^3+5t, \ c_6&=t^6-6t^4+9t^2-2, \ c_7&=t^7-7t^5+14t^3-7t, \ c_8&=t^8-8t^6+20t^4-16t^2+2. $ Adding $1+t+c_2$ and the six rows gives $ t^8+t^7-7t^6-6t^5+15t^4+10t^3-10t^2-4t+1. $ This monic polynomial vanishes at $c_1$ and has degree eight, so the known degree of $c_1$ proves it is minimal.
]
