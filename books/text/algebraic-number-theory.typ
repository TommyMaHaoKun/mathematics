#import "../press.typ": *
#show: course.with("algebraic-number-theory", 19, 24, [How can six have two factorizations into irreducibles, and what still factors uniquely?])
#start[You know complex numbers, polynomial division, modular arithmetic, bases and determinants, and the definitions of rings, fields and group homomorphisms.][You will find rings of integers, prove unique factorization of ideals in number fields, and use geometry to compute ideal classes in imaginary quadratic fields.]

#let Tr=math.op("Tr")
#let disc=math.op("disc")
#let chart(xmin,xmax,ymin,ymax,unit:25pt,axes:true,panels:(),paths:(),points:(),circles:(),notes:())={
  let X(x)=24pt + (x - xmin)*unit
  let Y(y)=16pt + (ymax - y)*unit
  let pos(p)=(X(p.at(0)),Y(p.at(1)))
  box(width:X(xmax)+24pt,height:Y(ymin)+16pt)[
    #for (shade,poly) in panels {
      place(top+left,polygon(..poly.map(pos),fill:shade))
    }
    #if axes {
      place(top+left,line(start:(X(xmin)-4pt,Y(0)),end:(X(xmax)+4pt,Y(0)),stroke:.6pt+rulecolor))
      place(top+left,line(start:(X(0),Y(ymin)+4pt),end:(X(0),Y(ymax)-4pt),stroke:.6pt+rulecolor))
    }
    #for (x,y,r,shade) in circles {
      place(top+left,dx:X(x - r),dy:Y(y+r),circle(radius:r*unit,stroke:1pt+shade))
    }
    #for (shade,ps) in paths {
      for j in range(ps.len()-1) {
        place(top+left,line(start:pos(ps.at(j)),end:pos(ps.at(j+1)),stroke:1pt+shade))
      }
    }
    #for (shade,r,ps) in points {
      for (x,y) in ps {
        place(top+left,dx:X(x)-r,dy:Y(y)-r,circle(radius:r,fill:shade))
      }
    }
    #for (x,y,t) in notes {
      place(top+left,dx:X(x)-35pt,dy:Y(y)-6pt,
        box(width:70pt,height:12pt,align(center+horizon,text(size:10pt,t))))
    }
  ]
}
#let lattice(a,b,m,n,origin:(0,0))=range(-m,m+1).map(i=>range(-n,n+1).map(j=>(
  origin.at(0)+i*a.at(0)+j*b.at(0),origin.at(1)+i*a.at(1)+j*b.at(1)
))).flatten().chunks(2)

= A second factorization of six

Set $w=sqrt(-5)=i sqrt(5)$. Consider the ring

$ A=ZZ[w]= {a+b w : a,b in ZZ}. $

Check that $w^2=-5$ gives two factorizations of 6,

$ 2 dot 3 = (1+w)(1-w). $

Try dividing $1+w$ by 2 inside $A$. Can multiplying either factor by an invertible element turn one factorization into the other? Where would a proof of unique factorization over $ZZ$ encounter trouble here?

== Use a size that multiplies

Write $overline(z)=a-b w$ when $z=a+b w$. Complex conjugation respects multiplication. The *norm*

$ N(z)=z overline(z)=a^2+5b^2 $

is therefore a nonnegative integer on $A$ with $N(z u)=N(z)N(u)$. It vanishes only at zero. A *unit* is an element with a multiplicative inverse in the ring. A unit must have norm 1, since the two integer norms of a unit and its inverse multiply to 1. Conversely if $N(z)=1$, the conjugate is an inverse.

#plate[
  #let v=calc.sqrt(5)
  #chart(-3.25,3.25,-2.55,2.55,unit:28pt,
    points:((muted,2pt,lattice((1,0),(0,v),3,1)),(accent,3.1pt,((1,v),(1,-v),(-1,v),(-1,-v))),(rust,3.1pt,((1,0),(-1,0)))),
    circles:((0,0,1,rust),(0,0,calc.sqrt(6),accent)),
    notes: ((1.65,2.62,[$1+w$]),(1.65,-2.62,[$1-w$]),(1.27,.31,[$1$])))
][The norm is squared distance from zero. Only $1$ and $-1$ lie on the unit circle. The larger circle contains four ring elements on its circumference.]

== Prove irreducibility

An element $r$ of a domain is *irreducible* if it is nonzero, is not a unit, and every factorization $r=a b$ has a unit among its factors. Two elements are *associates* if one is a unit times the other.

There are no elements of $A$ with norm 2 or 3. A nonzero $b$ gives at least 5, while $b=0$ gives a square. This small observation settles all four factors.

#plate[
  #table(columns:3,align:center,
    [Element], [Norm], [Possible split into norms above 1],
    [2],[4],[$2 times 2$],
    [3],[9],[$3 times 3$],
    [$1+w$],[6],[$2 times 3$],
    [$1-w$],[6],[$2 times 3$])
][Every possible split requires a norm the ring lacks. Therefore every displayed element is irreducible.]

The units are $plus.minus 1$, so the two displayed factorizations of six are genuinely different even after reordering and changing associates. In fact 2 divides #box[$(1+w)(1-w)$] but neither factor. If $2(a+b w)=1+w$, the first coefficient gives $2a=1$. The same obstruction applies to $1-w$.

#idea[Two distinct conditions][
  A nonzero nonunit $p$ is *prime* if $p divides x y$ implies $p divides x$ or $p divides y$. A prime in a domain is irreducible. If $p=x y$ and $p divides x$, write $x=p u$ and cancel $p$ to obtain $u y=1$. The other case is symmetric.

  In $A$ the element 2 is irreducible and fails to be prime.
]

Over $ZZ$, a proof of Euclid's lemma uses Bézout's identity. In $A$ the elements 2 and $1+w$ have no common nonunit divisor, but an identity $2u+(1+w)v=1$ would force 2 to divide $1-w$ after multiplying by $1-w$. The set of all such combinations deserves investigation in its own right.

== Decide which ring belongs to a field

Allow rational coefficients and the same arithmetic gives

$ K=QQ(w)={a+b w : a,b in QQ}. $

Every nonzero element has an inverse $(a-b w)/(a^2+5b^2)$, so this is a field. As a vector space over $QQ$ it has basis $1,w$. Its dimension is 2.

A *number field* is a finite-dimensional field extension of $QQ$. We work with copies inside $CC$. Write $[K:QQ]$ for the dimension, called the degree. A subring such as $A$ plays the role of ordinary integers inside the field, but we need a reason to select it. For instance, $ZZ[2w]$ is a different subring generating the same field. Which one should count as its integers?

#worked[A warning from the golden ratio][
  In $QQ(sqrt(5))$ the number $alpha=(1+sqrt(5))/2$ has a denominator, yet $alpha^2=alpha+1$. Its powers never escape the set $ZZ+ZZ alpha$. Indeed, multiplying $a+b alpha$ by $alpha$ gives $b+(a+b)alpha$.

  A definition based solely on integer coordinates in the particular basis $1,sqrt(5)$ would miss this behavior. We will use monic equations with integer coefficients to identify the ring of integers independently of a basis.
]

== What will replace the missing prime?

Even in $ZZ$ it is useful to encode a divisor $m$ by the set $(m)=m ZZ$ of its multiples. Then $m divides n$ means $(n) subset.eq (m)$. Every linear combination of multiples of $m$ is again a multiple of $m$.

In $A$ we can also take all combinations of *two* elements. The set $2A+(1+w)A$ is proper, although the two generators have no common nonunit divisor. We will prove that every nonzero such set, called an ideal, has a unique prime ideal factorization in $A$. Following the fate of this particular set will explain the two factorizations of 6.

#practice[
+ Compute $(2-w)(3+2w)$ and its norm. Check the result by multiplying norms.
+ Find all elements of $A$ with norm 9. Which of these are associates of 3?
+ Show directly that $a+b w$ belongs to $2A+(1+w)A$ if and only if $a$ and $b$ have the same parity.
+ Show that $2A+(1+w)A$ cannot be the set of multiples of any single element of $A$.
+ In $ZZ[i]$, find a factorization of 2 into two nonunits. Explain which step in the proof of irreducibility of 2 in $A$ no longer works.
+ Let $d$ be a squarefree integer with $d!=0,1$. Show that $QQ(sqrt(d))$ is a field of degree 2. For positive $d$, justify the irrationality used in your proof.
][
+ The product is $16+w$ and its norm is $256+5=261$. The original norms are $4+5=9$ and $9+20=29$, whose product is 261.
+ From $a^2+5b^2=9$ we get $b=0,plus.minus 1$. This yields $plus.minus 3$ and the four independent choices $plus.minus 2 plus.minus w$. Only $3,-3$ are associates of 3 because the only units are $1,-1$.
+ Multiplying $1+w$ by $c+d w$ gives $(c-5d)+(c+d)w$ with coefficients equal modulo 2. Adding a multiple of 2 preserves this. Conversely $a+b w=(a-b)+b(1+w)$, and $a-b$ is even under the parity condition.
+ If the set were $g A$, then $g$ would divide 2 and $1+w$. Irreducibility of 2 leaves a unit or an associate of 2. The latter fails to divide $1+w$. A unit would make the set all of $A$, yet the parity test excludes 1.
+ We have $2=(1+i)(1-i)$, with both factors of norm 2. In $ZZ[i]$ the form $a^2+b^2$ represents 2, so the proposed split $4=2 times 2$ is possible.
+ For $d<0$ its square root is nonreal. For positive squarefree $d>1$ any prime dividing $d$ would have opposite exponent parities in $a^2=d b^2$ for nonzero integers $a,b$. Thus $1,sqrt(d)$ are independent over $QQ$. Their span is closed under products, and the inverse of $a+b sqrt(d)!=0$ is $(a-b sqrt(d))/(a^2-d b^2)$, with nonzero denominator by the same independence.
]

= Multiplication as a linear map

For $alpha=2+sqrt(3)$ the product with $2-sqrt(3)$ gives 1. That explains why $alpha$ is invertible even in $ZZ[sqrt(3)]$. What if our field is generated by a root of $X^3-X-1$? There is no obvious single number to serve as the conjugate. A matrix gives a definition of norm in every degree.

== Minimal polynomial and power basis

Let $K$ be a number field of degree $n$ and $alpha in K$. The $n+1$ elements $1,alpha,dots,alpha^n$ are linearly dependent over $QQ$. Consequently some nonzero polynomial over $QQ$ vanishes at $alpha$. Choose one of least degree and divide by its leading coefficient to make it *monic*, meaning that its leading coefficient is 1. Call it $m_alpha (X)$.

#idea[The minimal polynomial][
  Every $f in QQ[X]$ with $f(alpha)=0$ is divisible by $m_alpha$. Divide with remainder. The remainder vanishes at $alpha$ and has smaller degree, so it is zero. This also proves uniqueness of the monic choice.

  The polynomial $m_alpha$ is irreducible over $QQ$, since a nontrivial factorization would give a smaller factor vanishing at $alpha$ in the field.
]

Put $d=deg m_alpha$. Reducing powers modulo $m_alpha$ shows that the ring $QQ[alpha]$ has basis $1,alpha,dots,alpha^(d-1)$ over $QQ$. Independence follows from minimality. For any nonzero $f(alpha)$, the polynomials $f$ and $m_alpha$ are coprime. The polynomial Euclidean algorithm yields $u f+v m_alpha=1$, so $u(alpha)$ is the inverse.

Thus $QQ[alpha]$ is already the field $QQ(alpha)$. Its degree is $d$. A ring generated over $ZZ$ behaves differently. Inverting a polynomial over $QQ$ may introduce rational denominators.

== Read products down the columns

Fix a basis of $K$ over $QQ$. Multiplication by $alpha$ is a rational linear map $L_alpha : x arrow.r alpha x$. Write $M_alpha$ for its matrix. Its $j$th column is the coordinate vector of $alpha$ times the $j$th basis element. A basis change conjugates the matrix by an invertible matrix.

#idea[Field trace and field norm][
  Define $Tr_K (alpha)$ as the trace of $M_alpha$ and $N_K (alpha)$ as its determinant, both taken relative to $QQ$. These are independent of the basis. When the field is clear we omit the subscript.
]

The map $alpha arrow.r M_alpha$ respects addition, multiplication and the identity. Thus trace is $QQ$-linear and norm is multiplicative. For rational $r$ the matrix is $r I_n$, so $Tr_K (r)=n r$ and $N_K (r)=r^n$. In particular $N_K (alpha)!=0$ if $alpha!=0$, since multiplication by $alpha^(-1)$ gives an inverse matrix.

#worked[A quadratic example][
  Write $K=QQ(sqrt(d))$ with $d$ a nonsquare integer. In the basis $1,sqrt(d)$, the two columns for $alpha=a+b sqrt(d)$ come from $a+b sqrt(d)$ and $b d+a sqrt(d)$.

  $ M_alpha=mat(a,b d; b,a), quad
    Tr(alpha)=2a, quad N(alpha)=a^2-d b^2. $

  This agrees with the product $alpha overline(alpha)$ for the field conjugation $overline(alpha)=a-b sqrt(d)$. For $d>0$ this conjugation exchanges two real roots. Ordinary complex conjugation would fix both.
]

The characteristic polynomial $chi_alpha (X)=det(X I_n-M_alpha)$ has leading coefficient 1, coefficient $-Tr_K (alpha)$ at $X^(n-1)$ and constant term $(-1)^n N_K (alpha)$. In degree two these data determine the whole polynomial.

== A cubic field by hand

Let $theta$ be a root of $F(X)=X^3-X-1$. A reducible cubic over $QQ$ has a rational root. For a root $a/b$ in lowest terms with $b>0$, the equation $a^3=a b^2+b^3$ forces $b=1$ and then $a$ divides 1. Neither 1 nor $-1$ works. Thus $F$ is irreducible, and $K=QQ(theta)$ has degree three.

#plate[
  #table(columns:4,align:center,
    [Vector $x$],[$theta x$],[Coordinates of $theta x$],[$theta^2 x$],
    [1],[$theta$],[$(0,1,0)$],[$theta^2$],
    [$theta$],[$theta^2$],[$(0,0,1)$],[$1+theta$],
    [$theta^2$],[$1+theta$],[$(1,1,0)$],[$theta+theta^2$])
][Read the triples as columns. All reductions use the single relation $theta^3=1+theta$.]

$ M_theta=mat(0,0,1;1,0,1;0,1,0), quad
  M_(theta^2)=mat(0,1,0;0,1,1;1,0,1). $

Hence $Tr(theta)=0$, $N(theta)=1$, and $Tr(theta^2)=2$. The inverse of $theta$ is visible in the polynomial as well, since $theta(theta^2-1)=1$.

== Why a matrix satisfies its own polynomial

We need one linear algebra fact. For a square matrix $M$ of size $d$, write $chi(X)=det(X I-M)=sum_(j=0)^d c_j X^j$. The adjugate, the transpose of the cofactor matrix, has polynomial entries of degree at most $d-1$. Call it $B(X)=sum_(j=0)^(d-1) B_j X^j$.

Cofactor expansion gives $(X I-M)B(X)=chi(X) I$. On the diagonal the expansion is the determinant, and off the diagonal it is the determinant of a matrix with a repeated row. Setting $B_(-1)=B_d=0$, compare coefficients to get $B_(j-1)-M B_j=c_j I$. Multiply on the left by $M^j$ and add for $j=0,dots,d$. The left side telescopes to zero. We obtain

$ chi(M)=sum_(j=0)^d c_j M^j=0. $

This is the Cayley–Hamilton theorem. The order of multiplication in the telescoping sum avoids any assumption that arbitrary matrices commute.

== When the element generates a smaller field

For $r in QQ$ the minimal polynomial is $X-r$ while the characteristic polynomial in $K$ is $(X-r)^n$. The same pattern of repetition explains the general case.

Take $L=QQ(alpha)$ with degree $d$ and choose a basis $u_1,dots,u_s$ of $K$ over $L$. The products

$ u_j, alpha u_j, dots, alpha^(d-1)u_j quad (1<=j<=s) $

form a rational basis of $K$. To span, expand each coefficient in $L$ using the power basis. For independence, collect a rational relation by $u_j$ and use both basis properties in reverse. In particular $n=d s$.

In each block of $d$ basis elements, multiplication by $alpha$ shifts to the next basis element. The last column is determined by $m_alpha$. For

$ m_alpha (X)=X^d+c_(d-1)X^(d-1)+dots+c_1 X+c_0 $

the last column has entries $-c_0,dots,-c_(d-1)$. This is the companion matrix. Its characteristic polynomial equals $m_alpha$. For one justification, the characteristic polynomial of this $d$ by $d$ block annihilates the block by the Cayley–Hamilton theorem. Applying it to $u_j$ shows that it vanishes at $alpha$. It is monic of degree $d$, so minimality gives equality.

#idea[The field matters][
  The full matrix has $s$ identical blocks on the diagonal and zero off those blocks. Hence $chi_alpha (X)=m_alpha (X)^s$ with $s=[K:QQ(alpha)]$. Passing to a larger field repeats the trace contributions and raises the norm to the corresponding power.
]

A root $beta$ of $m_alpha$ gives an embedding of $L$ into $CC$ by $f(alpha) arrow.r f(beta)$, since equality of two polynomial expressions is tested by divisibility by $m_alpha$. Conversely any embedding fixing $QQ$ must send $alpha$ to such a root. The roots are distinct. A repeated root would give a common factor of $m_alpha$ and its nonzero derivative of smaller degree, contradicting irreducibility. Thus on $L$ the trace and norm of $alpha$ are the sum and product of its $d$ conjugates.

#practice[
+ In $QQ(sqrt(7))$ find the matrix, trace, norm and minimal polynomial of $3+2sqrt(7)$. Deduce its inverse.
+ For the cubic field in the lesson, find $Tr(theta^3)$ and $Tr(theta^4)$ using the reduction rule. Verify one using matrices.
+ Compute $N(1+theta)$ and find an inverse of $1+theta$ in $ZZ[theta]$.
+ In any degree $n$, show that if $Tr_K (alpha beta)=0$ for all $beta in K$, then $alpha=0$. Give an example where knowing only $Tr_K (alpha)=0$ leaves other possibilities.
+ Suppose $K$ has degree four and contains $sqrt(2)$. Determine the characteristic polynomial, trace and norm of $sqrt(2)$ in $K$ and in $QQ(sqrt(2))$.
+ Prove that $m_alpha$ divides the characteristic polynomial without using block structure. Apply Cayley–Hamilton to the vector representing 1.
][
+ The matrix is $mat(3,14;2,3)$ with trace 6 and norm $9-28=-19$. The nonrational element has degree two, so $X^2-6X-19$ is minimal. Dividing the conjugate by the norm gives $(2sqrt(7)-3)/19$.
+ The relations $theta^3=1+theta$ and $theta^4=theta+theta^2$ give traces 3 and 2 respectively. For example $M_theta^3=I_3+M_theta$ by direct multiplication, with three diagonal entries 1.
+ The matrix $I_3+M_theta$ has determinant 1. Alternatively #box[$(1+theta)(theta^2-theta)=theta^3-theta=1$], so $theta^2-theta$ is the requested inverse.
+ A nonzero $alpha$ would allow $beta=alpha^(-1)$, giving $Tr_K (1)=n!=0$. Knowing just one trace can miss a nonzero element, as $Tr(theta)=0$ in the cubic example.
+ In degree two the characteristic polynomial is $X^2-2$ with trace 0 and norm $-2$. The larger field has two blocks, giving $(X^2-2)^2$, trace 0 and norm 4.
+ The vector for 1 is taken to the vector for $alpha^j$ by $M_alpha^j$. Applying $chi_alpha (M_alpha)=0$ to this vector gives $chi_alpha (alpha)=0$. Polynomial division by the minimal polynomial has zero remainder.
]

= Which elements are integers?

For $alpha=1/2$ the equation $2alpha-1=0$ has integral coefficients. For $beta=(1+sqrt(5))/2$ we have $beta^2-beta-1=0$. Why should the second equation be a stronger sign of integrality? Solving it for the highest power introduces no denominator.

#idea[Algebraic integers][
  An element of a number field $K$ is an *algebraic integer* if it satisfies a monic polynomial in $ZZ[X]$ of positive degree. Write $R$ or $cal(O)_K$ for the set of all such elements in $K$.
]

If $alpha=a/b in QQ$ in lowest terms with $b>0$ satisfies a monic equation of degree $r$, multiplying through by $b^r$ shows $b divides a^r$. Hence $b=1$. Conversely an ordinary integer $a$ satisfies $X-a=0$. Thus the algebraic integers in $QQ$ are exactly $ZZ$.

== Use the smallest equation

The definition allows any monic integer equation. The minimal polynomial, however, is defined over $QQ$. We must check that its coefficients retain integrality.

Call a nonzero polynomial in $ZZ[X]$ *primitive* when its coefficients have greatest common divisor 1. A product of two primitive integer polynomials is primitive. Otherwise a prime $p$ would divide all coefficients of the product. Reducing modulo $p$ would give two nonzero polynomials over the field $ZZ slash p ZZ$ with zero product. This is impossible by their leading terms.

#worked[Monic factors stay integral][
  Let $F in ZZ[X]$ be monic and $F=g h$ with $g,h in QQ[X]$ both monic. Clear denominators and remove common factors to write $g=G/a$, $h=H/b$ with $G,H$ primitive and $a,b$ positive integers. The denominators are integers because each is the leading coefficient of its primitive numerator.

  Now $a b F=G H$ is primitive. The left side has all coefficients divisible by $a b$, so $a=b=1$.
]

Apply this argument to a monic integer equation $F$ of an integral $alpha$, with $g=m_alpha$ and $h=F/g$. The divisibility follows from minimality. Thus $alpha$ is integral exactly when $m_alpha in ZZ[X]$. This is the monic case of Gauss's lemma.

Since $chi_alpha$ is a power of $m_alpha$, an integral element has integer trace and norm. Conversely, an integral characteristic polynomial is itself a monic equation for $alpha$. In degree two, trace and norm suffice to test this because #box[$chi_alpha=X^2-Tr(alpha)X+N(alpha)$].

#plate[
  #table(columns:4,align:center,
    [Element in $QQ(sqrt(5))$], [Trace], [Norm], [Integral?],
    [$sqrt(5)$],[0],[$-5$],[Yes],
    [$(1+sqrt(5))/2$],[1],[$-1$],[Yes],
    [$sqrt(5)/2$],[0],[$-5/4$],[No],
    [$(1+2sqrt(5))/3$],[$2/3$],[$-19/9$],[No])
][A denominator in one basis is inconclusive. The characteristic polynomial is independent of that basis.]

== A finite set of generators

If $alpha$ satisfies a monic equation of degree $r$, then $alpha^r$ is an integer combination of $1,alpha,dots,alpha^(r-1)$. Multiplying by $alpha$ and reducing repeatedly shows that these same elements generate the additive group of $ZZ[alpha]$.

For two integral elements $alpha,beta$ with equations of degrees $r,s$, the products

$ alpha^i beta^j quad (0<=i<r, 0<=j<s) $

generate $ZZ[alpha,beta]$ additively. Any higher power reduces using the two monic equations. In particular this finitely generated additive group is stable under multiplication by $alpha+beta$ and by $alpha beta$.

Why is such stability enough? A list of generators may contain dependencies, so it need not give a basis in which to compute a characteristic polynomial. A determinant still works.

== The determinant trick

Suppose $M$ is a nonzero additive subgroup of $K$ generated over $ZZ$ by $v_1,dots,v_s$, and $x M subset.eq M$ for some $x in K$. Express each $x v_j$ as an integer combination of the generators. Arrange the coefficients in rows of an integer matrix $A$.

$ (x I_s-A) vec(v_1,v_2,dots.v,v_s)=0. $

The displayed vector is nonzero over $K$ because at least one generator is nonzero. Hence the matrix is singular. It follows that $det(X I_s-A)$ is a monic polynomial in $ZZ[X]$ vanishing at $x$.

#idea[Stability criterion][
  An element $x in K$ is integral if and only if some nonzero finitely generated additive subgroup of $K$ is stable under multiplication by $x$. For the forward implication take $ZZ[x]$. For the converse use the determinant trick.
]

Apply this criterion to $ZZ[alpha,beta]$ above. Both $alpha+beta$ and $alpha beta$ are integral. The group is also stable under $-alpha$, so additive inverses are integral. Since 0 and 1 satisfy monic linear equations, $R$ is a subring, the *ring of integers* of $K$.

#worked[A monic equation for a sum][
  Let $x=sqrt(2)+sqrt(3)$. The group generated by $1,sqrt(2),sqrt(3),sqrt(6)$ is stable under multiplication by $x$, so $x$ is integral. An explicit equation follows from $x^2=5+2sqrt(6)$. Squaring $x^2-5$ gives

  $ x^4-10x^2+1=0. $

  Finding a monic equation has settled integrality. To call this equation minimal would require ruling out smaller ones.
]

== Equations whose coefficients are integral

Suppose $x in K$ satisfies

$ x^r + a_(r-1)x^(r-1)+dots+a_0=0, quad a_i in R. $

The coefficients may themselves have complicated equations over $ZZ$. Adjoin the finitely many $a_i$ to $ZZ$ to obtain $B=ZZ[a_0,dots,a_(r-1)]$. The same power reduction, one generator at a time, gives finitely many generators $b_j$ for its additive group.

Now $B[x]$ is generated additively by the finitely many products $b_j x^k$ for $0<=k<r$. Indeed the given monic relation reduces powers of $x$ with coefficients in $B$. This group contains 1 and is stable under $x$. The criterion gives $x in R$. We say $R$ is *integrally closed* in $K$.

There is a related way to put any $x in K$ into $R$. Write $m_x (X)=X^r+sum_(j=0)^(r-1)c_j X^j$ and choose a positive common denominator $D$ for the rational coefficients. Multiplying the equation by $D^r$ shows that $D x$ satisfies a monic equation with coefficients $D^(r-j)c_j in ZZ$. Thus $K$ is the field of fractions of $R$.

== Why the ring matters

For a subring $A$ of $K$, being integral *over $A$* means satisfying a monic equation with coefficients in $A$. Our argument shows that replacing $ZZ$ by $R$ as the coefficient ring leaves the set of integral elements in $K$ unchanged. A smaller subring can contain all the coefficients of a monic equation while missing one of its roots in $K$.

#worked[Which denominators are possible?][
  Let $A=ZZ[sqrt(5)]$ and $beta=(1+sqrt(5))/2$. The monic equation $X^2-X-1$ has coefficients in $A$. The element $beta$ belongs to the field of fractions of $A$ but has no expression $u+v sqrt(5)$ with integer $u,v$. Thus $A$ fails to be integrally closed.

  Enlarging it to $ZZ[beta]$ adds $beta$ and every integer combination $m+n beta$. No higher powers need to be added separately because $beta^2=beta+1$. How do we know this finishes the job?
]

#practice[
+ Decide which of $(3+sqrt(13))/2$, $(1+sqrt(7))/2$ and $(4+sqrt(2))/3$ are integral. Find a monic integer equation whenever possible.
+ In $QQ(sqrt(2))$, take $M=ZZ+ZZ sqrt(2)$ and $x=1+sqrt(2)$. Write the matrix of relations for the determinant trick and recover a monic equation.
+ If $alpha$ is an algebraic integer and $N_K (alpha)=plus.minus 1$, prove that $alpha^(-1)$ is integral by using the characteristic polynomial.
+ Let $z$ be a root of $X^3+X/2+1$. Show that in $QQ(z)$ its trace and norm are integers although $z$ is not integral. Justify irreducibility.
+ For $x=sqrt(2)+sqrt(3)$ prove that $X^4-10X^2+1$ really is minimal. Use $1/x=sqrt(3)-sqrt(2)$ and show $sqrt(3) in.not QQ(sqrt(2))$.
+ Suppose a nonzero additive subgroup $M$ satisfies $x M subset.eq M$. Why is finite generation essential? Give a counterexample in $QQ$.
][
+ The first element has trace 3 and norm $-1$, giving $X^2-3X-1$. The second has norm $-3/2$, and the third has trace $8/3$, so both fail the quadratic criterion.
+ With generators $1,sqrt(2)$ the rows are $(1,1)$ and $(2,1)$. The determinant $(X-1)^2-2$ gives $X^2-2X-1$, vanishing at $x$.
+ Write $alpha^n+c_(n-1)alpha^(n-1)+dots+c_0=0$ with integer coefficients. Since $c_0=(-1)^n N_K (alpha)=plus.minus 1$, divide by $alpha$ and solve for its inverse as an integer polynomial in $alpha$. Closure under ring operations proves integrality.
+ Any rational root of $2X^3+X+2$ in lowest terms has numerator and denominator dividing 2, by clearing denominators. The candidates are $plus.minus 1,plus.minus 2,plus.minus 1/2$. None works, so the cubic is irreducible. The monic minimal polynomial gives trace 0 and norm $-1$ but has nonintegral coefficient $1/2$.
+ Adding and subtracting $x$ and $1/x$ recovers both radicals. If $sqrt(3)=a+b sqrt(2)$ with rational $a,b$, squaring forces $a b=0$. Neither 3 nor $3/2$ is a rational square, by prime exponents. Thus adjoining $sqrt(3)$ doubles the degree of $QQ(sqrt(2))$. The field generated by $x$ has degree four, making its monic quartic minimal.
+ Take $M=QQ$ and $x=1/2$. Stability holds but this rational is not integral. Any finite list of rational generators would have a common denominator bounding the denominators of all their integer combinations, so it could not generate $QQ$.
]

= The integer lattice of a quadratic field

Consider $K=QQ(sqrt(d))$ with $d!=0,1$ a squarefree integer. Here squarefree means no prime square divides $abs(d)$. The ring $ZZ[sqrt(d)]$ lies in $R=cal(O)_K$. In some fields there is a second set of points halfway between those we first wrote down.

#plate[
  #let t=calc.sqrt(3)/2
  #let original=lattice((1,0),(0,2*t),3,1)
  #let extra=lattice((1,0),(.5,t),5,3).filter(p=>calc.abs(p.first())<=3.1 and calc.abs(calc.rem(p.last()/t,2))>.5)
  #chart(-3.25,3.25,-2.8,2.8,unit:24pt,
    panels:((wash,((0,0),(1,0),(1.5,t),(.5,t))),),
    paths:((accent,((0,0),(1,0),(1.5,t),(.5,t),(0,0))),),
    points:((ink,2.7pt,original),(rust,2.15pt,extra)),
    notes: ((1.19,-.35,[$1$]),(.34,1.22,[$omega$]),(.57,2.15,[$sqrt(-3)$])))
][In $QQ(sqrt(-3))$, the rows through $0$ and $plus.minus sqrt(-3)$ come from $ZZ[sqrt(-3)]$. The extra rows arise from $omega=(1+sqrt(-3))/2$. The shaded parallelogram uses 1 and $omega$ as sides.]

== Bound the denominators

Write $alpha=x+y sqrt(d)$ with $x,y in QQ$. The quadratic criterion requires

$ 2x in ZZ, quad x^2-d y^2 in ZZ. $

In particular $a=2x$ is integral. Since $d (2y)^2=a^2-4N(alpha)$, the left side is an integer. If $2y=u/v$ in lowest terms with $v>0$, then $v^2 divides d u^2$. Coprimality implies $v^2 divides d$, so $v=1$ by squarefreeness.

Thus every candidate has the form $(a+b sqrt(d))/2$ with $a,b in ZZ$. The remaining condition on its norm is

$ a^2 equiv d b^2 thin (mod 4). $

If $b$ is even, so is $a$. This gives exactly the elements of $ZZ[sqrt(d)]$. If $b$ is odd, then $a^2 equiv d thin (mod 4)$. A square has residue 0 or 1, and squarefree $d$ excludes 0. Hence $d equiv 1 thin (mod 4)$ and $a$ is odd. Conversely these conditions make the norm integral.

#pagebreak(weak: true)
#idea[Quadratic rings of integers][
  Set

  $ omega=cases((1+sqrt(d))/2 & "if" d equiv 1 thin (mod 4), sqrt(d) & "otherwise"). $

  Then $R=ZZ+ZZ omega=ZZ[omega]$. The elements $1,omega$ form an *integral basis*, meaning that every element of $R$ has a unique expression as an integer combination of them.
]

For the first case use $(a+b sqrt(d))/2=(a-b)/2+b omega$. The allowed parities make $(a-b)/2$ an integer. Uniqueness follows from linear independence over $QQ$. In both cases $omega$ satisfies a monic quadratic, so its powers reduce to the additive span.

#worked[Negative residues][
  We have $-3 equiv 1 thin (mod 4)$ but $-5 equiv 3 thin (mod 4)$. Thus $cal(O)_(QQ(sqrt(-3)))$ has the extra rows in the opening figure. In contrast $cal(O)_(QQ(sqrt(-5)))=ZZ[sqrt(-5)]$. The failure of unique factorization for 6 persists in the full ring of integers of that field.
]

== The polynomial encodes the arithmetic

Write $t=Tr(omega)$ and $u=N(omega)$. Then

$ omega^2=t omega-u, quad overline(omega)=t-omega. $

In the basis $1,omega$ this gives

$ Tr(a+b omega)=2a+t b, $
$ N(a+b omega)=a^2+t a b+u b^2. $

The number $Delta=(omega-overline(omega))^2=t^2-4u$ is the *discriminant* of this quadratic basis. In the next lesson we will see why it is unchanged under a different integral basis.

#plate[
  #table(columns:5,align:center,
    [$d$],[$omega$],[$t$],[$u$],[$Delta$],
    [$-5$],[$sqrt(-5)$],[0],[5],[$-20$],
    [$-3$],[$(1+sqrt(-3))/2$],[1],[1],[$-3$],
    [2],[$sqrt(2)$],[0],[$-2$],[8],
    [5],[$(1+sqrt(5))/2$],[1],[$-1$],[5],
    [13],[$(1+sqrt(13))/2$],[1],[$-3$],[13])
][The discriminant is $d$ for $d equiv 1 thin (mod 4)$ and $4d$ otherwise. Its sign distinguishes the two kinds of quadratic field.]

== Real fields need two coordinates

For $d<0$ the complex plane gives the discrete lattice in the opening illustration. The area of its fundamental parallelogram is the base 1 times the height $abs(Im omega)$, or $sqrt(abs(Delta))/2$. A *lattice* in the plane is the set of integer combinations of two real-linearly independent vectors. The parallelogram spanned by these vectors tiles the plane by lattice translations.

When $d>0$ both $1$ and $omega$ lie on the real line. The single line hides the geometry. Use both real embeddings to send

$ alpha arrow.r (alpha,overline(alpha)) in RR^2. $

The images of $1,omega$ are $(1,1)$ and $(omega,overline(omega))$, independent since the determinant #box[$overline(omega)-omega$] is nonzero. The area of this parallelogram is $sqrt(Delta)$.

#plate[
  #let s=calc.sqrt(2)
  #let b=(s,-s)
  #chart(-4,4,-3.7,3.7,unit:21pt,
    panels: ((wash,((0,0),(1,1),(1+s,1-s),b)),),
    paths: ((accent,((0,0),(1,1),(1+s,1-s),b,(0,0))),),
    points: ((muted,2pt,lattice((1,1),b,5,4).filter(p=>calc.abs(p.first())<=4 and calc.abs(p.last())<=3.7)),
             (rust,3pt,((1,1),b))),
    notes: ((1.62,1.34,[$(1,1)$]),(2.37,-1.96,[$(sqrt(2),-sqrt(2))$])))
][The two embeddings of $ZZ[sqrt(2)]$ give this lattice. The product of a point's two coordinates is its norm.]

A bounded rectangle in either lattice contains only finitely many points. Apply the inverse basis matrix to the rectangle. Both coordinates remain bounded and a lattice point maps to an integer pair. We will use this finiteness when studying units and ideal classes.

#pagebreak(weak: true)
#worked[Two bases and two areas][
  In $QQ(sqrt(5))$ the pair $1,sqrt(5)$ spans a parallelogram of area $2sqrt(5)$ under the two real embeddings. The integral basis $1,omega$ gives area $sqrt(5)$. The larger cell has twice the area, matching the two possible parities of the coefficient of $omega$.

  Algebraically, the old vectors in the new basis are the columns of $mat(1,-1;0,2)$ because $sqrt(5)=2omega-1$. The absolute determinant 2 is the ratio of the areas and the number of additive cosets. The same determinant principle will work in higher dimensions.
]

#practice[
+ For $d=-7,6,17,-10$ give $omega$, its monic minimal polynomial and $Delta$.
+ Decide whether $(3+5sqrt(-7))/2$ is integral. Express it in the integral basis and compute its norm in two ways.
+ A student uses $d=12$ and concludes $R=ZZ[sqrt(12)]$. Locate the problem and exhibit a missing algebraic integer.
+ For $d equiv 1 thin (mod 4)$ show that the additive quotient $R slash ZZ[sqrt(d)]$ has two elements. Which two cosets occur?
+ In $QQ(sqrt(2))$, show that the set of values $a+b sqrt(2)$ with $a,b in ZZ$ contains nonzero numbers arbitrarily close to 0. Explain why the embedded lattice in $RR^2$ still has only finitely many points in a bounded rectangle.
+ Prove that an element $eta in R$ satisfies $R=ZZ[eta]$ exactly when $eta=m plus.minus omega$ for some $m in ZZ$.
][
+ In order the data are $(1+sqrt(-7))/2$, $X^2-X+2$, $-7$, then $sqrt(6)$, $X^2-6$, 24, then $(1+sqrt(17))/2$, $X^2-X-4$, 17, and finally $sqrt(-10)$, $X^2+10$, $-40$. The polynomial comes from $X^2-t X+u$.
+ Both numerator coefficients are odd, so this is $-1+5omega$. Its norm is $(9+7 times 25)/4=46$. In the integral basis the form is $a^2+a b+2b^2$, giving $1-5+50=46$.
+ The radicand 12 contains $2^2$, and $QQ(sqrt(12))=QQ(sqrt(3))$. Its full ring is $ZZ[sqrt(3)]$. The element $sqrt(3)$ satisfies $X^2-3=0$ and would need coefficient $1/2$ on $sqrt(12)$.
+ We have $sqrt(d)=2omega-1$, so the smaller group consists of all combinations $a+b omega$ with even $b$. The two cosets are represented by 0 and $omega$.
+ The powers $(sqrt(2)-1)^k$ lie in the ring and approach zero through positive values. Their conjugates $(-sqrt(2)-1)^k$ grow without bound in magnitude, so the points escape every bounded rectangle. For bounded coordinates $u,v$, the integers $a=(u+v)/2$ and $b=(u-v)/(2sqrt(2))$ are bounded, leaving only finitely many pairs.
+ Write $eta=a+b omega$. Its quadratic characteristic equation reduces every power into $ZZ+ZZ eta=ZZ+ZZ b omega$. This equals $R$ exactly when the second coefficients fill all of $ZZ$, that is, $b=plus.minus 1$.
]

= Trace, index and discriminant

The ring of integers in a quadratic field has an additive basis of size two. For an arbitrary number field $K$ of degree $n$, we want a corresponding basis of size $n$. A rational basis of integral elements is easy to find by clearing denominators. The difficulty is to show that we can choose one that spans *all* integral elements with integer coefficients.

== First count cosets of a subgroup

For additive groups $B subset.eq A$, the index $[A:B]$ counts the cosets $x+B$. Consider the subgroup $B$ of $ZZ^2$ generated by $(3,1)$ and $(0,2)$. Subtract multiples of $(3,1)$ to make the first coordinate 0, 1 or 2. Now subtract multiples of $(0,2)$ to make the second coordinate 0 or 1. These six pairs give unique representatives.

#plate[
  #chart(-.5,6.4,-.4,4.5,unit:30pt,
    panels: ((wash,((0,0),(3,1),(3,3),(0,2))),),
    paths: ((accent,((0,0),(3,1),(3,3),(0,2),(0,0))), (rust,((6,4),(3,3),(0,2),(0,0)))),
    points: ((muted,1.5pt,lattice((1,0),(0,1),6,4).filter(p=>p.first()>=0 and p.last()>=0)),
      (accent,2.8pt,((0,0),(0,2),(0,4),(3,1),(3,3),(6,0),(6,2),(6,4)))),
    notes: ((3.85,.70,[$(3,1)$]),(-.57,2,[$(0,2)$]),(6.1,4.42,[$(6,4)$])))
][The highlighted points form part of $B$. The path subtracts two copies of $(3,1)$ and one of $(0,2)$ from $(6,4)$. The fundamental area is 6.]

The same argument by one coordinate at a time proves two facts we will need in every degree.

#idea[Subgroups of an integer lattice][
  Every subgroup $B$ of $ZZ^n$ has a basis over $ZZ$ with at most $n$ vectors. If it spans $QQ^n$ over $QQ$, it has $n$ basis vectors and $[ZZ^n:B]=abs(det C)$ where $C$ has these vectors as columns.
]

== Proof by projection

In dimension one, a nonzero subgroup of $ZZ$ consists of all multiples of its smallest positive member, by division with remainder. The zero subgroup has the empty basis.

Project $B$ onto the first coordinate. If the image is zero, apply induction inside the remaining $n-1$ coordinates. Otherwise the image is $a ZZ$ for some $a>0$. Choose $v in B$ with first coordinate $a$. Let $B_0$ be the subgroup of $B$ with first coordinate zero. Every element of $B$ can be written uniquely as

$ k v+w, quad k in ZZ, quad w in B_0, $

because the first coordinate determines $k$. Joining $v$ to an inductive basis of $B_0$ gives the desired basis.

If $B$ spans all of $QQ^n$, then $B_0$ has full rank in its $n-1$ coordinates. Reduction of the first coordinate gives exactly $a$ possibilities. Once that coordinate is fixed, two remaining vectors represent the same coset precisely when their difference belongs to $B_0$. Hence the index is $a [ZZ^(n-1):B_0]$, identifying $B_0$ with its last coordinates. Expansion of the determinant along the first row gives the same product in absolute value.

Any two integer bases of $B$ are related by a matrix with integer inverse. Their change of basis therefore has determinant $plus.minus 1$, so the formula holds in every basis. In particular, any subgroup of an additive group with a finite integer basis is itself finitely generated.

== Pin down the ring by traces

Choose a rational basis $e_1,dots,e_n$ of $K$ consisting of algebraic integers. This is possible by multiplying each member of any basis by a suitable nonzero integer. Let $L=sum_i ZZ e_i$. Then $L subset.eq R$. Form the matrix

$ G=(Tr_K (e_i e_j))_(i,j), quad delta=det G. $

Its entries are integers because products of integral elements are integral. The form $(x,y) arrow.r Tr_K (x y)$ is nondegenerate. Indeed, for any nonzero $x$ take $y=x^(-1)$ and obtain $Tr_K (1)=n$. Thus $G$ is nonsingular and $delta!=0$.

If $alpha=sum_i x_i e_i in R$, take traces after multiplying by each $e_j$. This gives the matrix equation

$ G vec(x_1,dots.v,x_n)=vec(Tr(alpha e_1),dots.v,Tr(alpha e_n)). $

The entire right column is integral. Multiplying by the adjugate of $G$ gives $delta x_i in ZZ$ for every $i$. Therefore

$ L subset.eq R subset.eq 1/delta L. $

The outer group has an integer basis $e_1/delta,dots,e_n/delta$. Apply the subgroup result. Since $R$ contains $L$, its rank is exactly $n$. This proves the existence of an integral basis in any number field.

== An index test for a proposed basis

Call $delta$ the discriminant of the proposed basis $e$. If $b$ is an integral basis of $R$, let $C$ give the columns of the $e_i$ in that basis. Bilinearity of the trace pairing gives $G_e=C^T G_b C$, hence

$ disc(e)=(det C)^2 disc(b). $

For two integral bases $det C=plus.minus 1$. Their common discriminant is the *field discriminant* $Delta_K$. For the subgroup $L$ above, our index computation now gives the exact formula

$ disc(e)=[R:L]^2 Delta_K. $

#worked[Quadratic discriminants agree][
  With the earlier notation $t=Tr(omega)$ and $u=N(omega)$, we have #box[$Tr(omega^2)=t^2-2u$]. Thus the integral basis $1,omega$ gives

  $ G=mat(2,t;t,t^2-2u), quad det G=t^2-4u. $

  For $d=5$ the original basis $1,sqrt(5)$ has discriminant 20. The field discriminant is 5, so the smaller lattice has index $sqrt(20/5)=2$.
]

#pagebreak(weak: true)
#worked[A complete cubic ring][
  Return to $theta^3=theta+1$. The traces of $1,theta,theta^2,theta^3,theta^4$ are $3,0,2,3,2$. Consequently

  $ G=mat(3,0,2;0,2,3;2,3,2), quad det G=-23. $

  The square of $[R:ZZ[theta]]$ must divide 23. It can only be 1. Thus $R=ZZ[theta]$ in this field. The discriminant test proves that no extra denominators are needed.
]

#practice[
+ Find the index in $ZZ^2$ of the subgroup generated by $(4,2)$ and $(1,3)$. Give a basis suitable for the projection proof.
+ Let $L$ be generated by $1,3sqrt(2)$ in $QQ(sqrt(2))$. Compute its discriminant from traces and independently from its index.
+ If a rational basis of algebraic integers has discriminant $-108$, list every index compatible with the square divisibility test. Does a square divisor force an index above 1?
+ In the cubic field above, replace $theta$ by $eta=1+theta$. Check that $1,eta,eta^2$ is still an integral basis. What is its discriminant?
+ Let $M subset.eq L subset.eq R$ be full rank additive subgroups. Show #box[$[R:M]=[R:L][L:M]$] by two different methods.
+ For $K=QQ(sqrt(5))$ take $e=(1,sqrt(5))$. Find all $x in K$ satisfying $Tr(x e_i) in ZZ$ for both entries. Give one such $x$ outside $R$ and explain why the trace containment proof is still valid.
][
+ The determinant is $4 times 3-2 times 1=10$. Use $(1,3)$ first and subtract four copies from $(4,2)$ to obtain $(0,-10)$. Reversing its sign gives basis $(1,3),(0,10)$, with coordinate counts 1 and 10.
+ The trace matrix is diagonal with entries 2 and 36, giving 72. The integral basis $1,sqrt(2)$ has discriminant 8 and $L$ has index 3. Thus $3^2 times 8=72$ again.
+ The possibilities are $1,2,3,6$ since $108=2^2 times 3^3$. A square divisor alone does not force a larger index. The integral basis $1,sqrt(2)$ has discriminant 8 and index 1.
+ The columns are $(1,0,0)$, $(1,1,0)$ and $(1,2,1)$. The triangular matrix has determinant 1, so the index is 1 and the discriminant is $-23$.
+ Each coset of $L$ in $R$ splits into $[L:M]$ cosets of $M$ by translating representatives inside $L$. Alternatively the basis matrices multiply, so the absolute determinants multiply.
+ For $x=a+b sqrt(5)$ the conditions are $2a in ZZ$ and $10b in ZZ$. The element $1/2$ passes both but is not integral. The proof uses these tests as necessary conditions to bound denominators, then applies the subgroup theorem to $R$ itself.
]

= Units on a circle and a hyperbola

A unit in the ring of integers $R$ has an inverse in $R$. For any number field $K$ the two integer norms of a unit and its inverse multiply to 1. Conversely, if $alpha in R$ has $N_K (alpha)=plus.minus 1$, multiplication by $alpha$ on an integral basis has integer matrix with determinant $plus.minus 1$. By the adjugate formula its inverse has integer entries. Applied to 1, this produces $alpha^(-1) in R$.

#idea[Unit test][
  The group of units is $R^times={alpha in R : abs(N_K (alpha))=1}$. Integrality is part of the test. A field element of norm 1 can lie outside the ring of integers.
]

How large can this group be? For quadratic fields the sign of the discriminant changes the answer dramatically.

== Imaginary quadratic fields

For negative squarefree $d$ the norm in $QQ(sqrt(d))$ is the square of the complex absolute value. Thus every unit lies on the unit circle. A bounded disk contains only finitely many points of the lattice.

#plate[
  #let h=calc.sqrt(3)/2
  #chart(-1.5,1.5,-1.35,1.35,unit:31pt,circles:((0,0,1,muted),),
    points: ((accent,2.8pt,((1,0),(0,1),(-1,0),(0,-1))),),
    notes: ((0,-1.4,[$ZZ[i]$]),)) #std.h(5pt)
  #chart(-1.5,1.5,-1.35,1.35,unit:31pt,circles:((0,0,1,muted),),
    points: ((rust,2.8pt,((1,0),(.5,h),(-.5,h),(-1,0),(-.5,-h),(.5,-h))),),
    notes: ((0,-1.4,[$ZZ[(1+sqrt(-3))/2]$]),))
][The two exceptional imaginary quadratic fields give a square and a regular hexagon of units.]

When $R=ZZ[sqrt(d)]$, the equation is $a^2+abs(d)b^2=1$. Only $d=-1$ permits $b!=0$, giving the four units $plus.minus 1,plus.minus i$. In the other kind of basis, a unit is $(a+b sqrt(d))/2$ with

$ a^2+abs(d)b^2=4. $

Here $d equiv 1 thin (mod 4)$. The only possible negative $d$ with $b!=0$ is $-3$. The four combinations $(plus.minus 1 plus.minus sqrt(-3))/2$ join $plus.minus 1$. Every other imaginary quadratic field has just the two units $1,-1$.

== Real quadratic fields

Let $d>1$ be squarefree. The two real embeddings place a unit at $(u,overline(u))$ with $u overline(u)=plus.minus 1$. The hyperbolas extend arbitrarily far, leaving room for infinitely many lattice points. To see some actual units, take $epsilon=1+sqrt(2)$. Its norm is $-1$, so every integer power is a unit.

#plate[
  #let s=calc.sqrt(2)
  #let f(k)=calc.pow(1+s,k)
  #let branch(sign)=range(121).map(i=>calc.pow(6.0,(i - 60)/60)).map(x=>(x,sign/x))
  #chart(-.35,6.5,-6.2,6.2,unit:15pt,
    paths: ((accent,branch(1)),(rust,branch(-1))),
    points: ((rulecolor,1.65pt,lattice((1,1),(s,-s),8,7).filter(p=>p.first()>=0 and p.first()<=6.5 and calc.abs(p.last()) < 6.25)),
      (accent,2.8pt,((f(-2),f(2)),(1,1),(f(2),f(-2)))),(rust,2.8pt,((f(-1),-f(1)),(f(1),-f(-1))))),
    notes: ((1.57,5.54,[$epsilon^(-2)$]), (1.42,-2.95,[$epsilon^(-1)$]),(1.5,1.62,[$1$]), (2.78,-1.1,[$epsilon$]),(5.88,.95,[$epsilon^2$])))
][The two branches shown have positive first coordinate. Labels give the first embedding of selected units of $ZZ[sqrt(2)]$.]

If a real quadratic field has even one unit greater than 1, it has a least such unit $epsilon$. Indeed, for $1<=u<=B$ the other coordinate has $abs(overline(u))=1/u<=1$. Only finitely many lattice points occur in this rectangle. Start with any unit $B>1$ and choose the least among the finitely many units in $(1,B]$.

#worked[All units from one][
  For a positive unit $u$ choose an integer $k$ with $epsilon^k<=u<epsilon^(k+1)$, for instance $k=floor(frac(ln u,ln epsilon))$. Then $u epsilon^(-k)$ is a unit in $[1,epsilon)$. Minimality forces it to be 1. For a negative unit apply the same argument after changing the sign.

  Thus $R^times={plus.minus epsilon^k : k in ZZ}$. The least unit above 1 in the chosen real embedding is called a *fundamental unit*.
]

#pagebreak(weak: true)
== Existence by a bounded norm

We still need a unit above 1 for every squarefree $d>1$. Put $s=sqrt(d)$. For each positive integer $Q$, place the fractional parts of $0,s,2s,dots,Q s$ in $Q$ equal half-open intervals partitioning $[0,1)$. Two lie in the same interval. Subtract the expressions with the larger index first. There are integers $x,y$ with

$ 1<=y<=Q, quad abs(x-y s)<1/Q. $

The difference is nonzero because $s$ is irrational. As $Q$ grows the resulting pairs must include infinitely many distinct pairs, since any finite list has a positive least error. Also $x>0$ and

$ 0<abs(x^2-d y^2)<(2Q s+1)/Q<=2s+1. $

Only finitely many nonzero integer norms occur within this bound. Choose an infinite set of pairs with the same signed norm $m$. Among them choose two different pairs $(x,y)$ and $(a,b)$ matching in both coordinates modulo $abs(m)$, and order the pairs so $x+y s>a+b s$.

Their quotient

$ u=(x+y s)/(a+b s)=((x a-d y b)+(y a-x b)s)/m $

belongs to $ZZ[s]$. Indeed, the first numerator is congruent to $a^2-d b^2=m$ and the second to zero modulo $abs(m)$. It has norm $m/m=1$ and $u>1$. This proves existence even in the smaller ring $ZZ[s]$.

== How to certify the smallest unit

For $K=QQ(sqrt(5))$ the number $omega=(1+sqrt(5))/2$ has norm $-1$ and exceeds 1. Suppose a unit $u=a+b omega$ satisfies $1<u<omega$. Then

$ 0<b sqrt(5)=u-overline(u)<=u+1/u. $

For $1<x<y$ one has $y+1/y-x-1/x=(y-x)(1-1/(x y))>0$. Thus #box[$u+1/u<omega+1/omega=sqrt(5)$]. This would force the integer $b$ strictly between zero and one. Hence $omega$ is fundamental. In a real field the choice of the full ring of integers matters even for the smallest unit.

#pagebreak(weak: true)
== A finite search inside an infinite family

Suppose we are given $m in ZZ$ with $m!=0$ and want to describe solutions of $N(alpha)=m$ in the ring of integers of a real quadratic field. Multiplying one solution by any power of $epsilon^2$ preserves its norm. This already suggests that a list of individual solutions could be infinite.

We can reduce every solution to a bounded rectangle. First change the sign if needed to make the first embedding positive. Then multiply by a suitable power of $epsilon^2$ so that

$ 1<=alpha<epsilon^2, quad abs(overline(alpha))=abs(m)/alpha<=abs(m). $

Only finitely many lattice points occur in this rectangle. Test them against the norm equation. Every original solution is recovered from one of these finitely many representatives by a sign and a power of $epsilon^2$.

#worked[Two representatives can be necessary][
  In $ZZ[sqrt(2)]$ consider $N(alpha)=7$. The two elements $3+sqrt(2)$ and $3-sqrt(2)$ solve it and lie between 1 and $(1+sqrt(2))^2$. They already occupy two different positions in the allowed interval. The last exercise asks how to check that neither can be obtained from the other by multiplying by a unit.
]

#practice[
+ Exhibit an element of $QQ(i)$ of norm 1 outside $ZZ[i]$. Why is this no contradiction to the unit test?
+ For $omega=(1+sqrt(-3))/2$ prove that its first six positive powers give the six units of the ring.
+ Prove $1+sqrt(2)$ is fundamental in $ZZ[sqrt(2)]$. List all units of norm 1.
+ Show that no unit of $ZZ[sqrt(3)]$ has norm $-1$. Prove that $2+sqrt(3)$ is fundamental.
+ In $QQ(sqrt(5))$ show that the least unit above 1 belonging to $ZZ[sqrt(5)]$ is $2+sqrt(5)$. Examine the first three powers of $omega$.
+ Suppose $alpha$ is one solution of $N(alpha)=m$ in the ring of integers of a real quadratic field, with $m!=0$. Construct infinitely many distinct solutions of that same equation. Can every solution be obtained this way? Check the two norm-seven elements above.
][
+ The element $(3+4i)/5$ has norm $(9+16)/25=1$ but its coefficients are not integers. The test assumes membership in the ring.
+ We have $omega^2=omega-1$ and $omega^3=-1$. Thus the next three powers are $-omega,1-omega,1$. Together with the first three these are distinct, and each has norm 1.
+ Write $u=a+b sqrt(2)$ with $1<u<epsilon=1+sqrt(2)$. Then #box[$0<2b sqrt(2)<=u+1/u<epsilon+1/epsilon=2sqrt(2)$], impossible for integral $b$. Since $epsilon$ has norm $-1$, the norm-one units are $plus.minus epsilon^(2k)$.
+ Norm $-1$ requires $a^2 equiv -1 thin (mod 3)$, impossible. For every unit $u>1$ the conjugate is $1/u$. Thus $2b sqrt(3)=u-1/u>0$. Below $2+sqrt(3)$ this difference is less than $(2+sqrt(3))-(2-sqrt(3))=2sqrt(3)$, impossible. The proposed generator has norm 1.
+ Every positive unit is a power of $omega$. The first two powers are $(1+sqrt(5))/2$ and $(3+sqrt(5))/2$, both outside the smaller ring. The third is $2+sqrt(5)$ with its inverse also in that ring, by norm $-1$.
+ For a fundamental unit $epsilon$ use $alpha epsilon^(2k)$ with $k in ZZ$. Their norms equal $m$ and their magnitudes are distinct. Different solutions need not be unit multiples. For example $3+sqrt(2)$ and $3-sqrt(2)$ have norm 7, but their quotient $(11+6sqrt(2))/7$ is outside $ZZ[sqrt(2)]$.
]

= A ring where elements factor uniquely

Why does the ring $ZZ[i]$ behave differently from $ZZ[sqrt(-5)]$? In the Gaussian integers $ZZ[i]$, division with remainder can be drawn as a nearest-point problem in the plane. The geometry gives a bound that forces the ordinary Euclidean argument to work.

== Round in both directions

For $z,w in ZZ[i]$ with $w!=0$, compute $z/w=x+i y$ in $CC$. Round $x,y$ to nearest integers to get $q$. The squared distance from $z/w$ to $q$ is at most $1/4+1/4=1/2$. With $r=z-q w$,

$ N(r)=N(w) abs(z/w-q)^2 <= N(w)/2 < N(w). $

The strict decrease gives a Euclidean algorithm for $ZZ[i]$. At a tie either nearest integer works.

#plate[
  #chart(-.35,3.4,-.3,2.25,unit:54pt,
    panels: ((wash,((1.5,.5),(2.5,.5),(2.5,1.5),(1.5,1.5))),),
    paths: ((accent,((1.5,.5),(2.5,.5),(2.5,1.5),(1.5,1.5),(1.5,.5))), (rust,((2,1),(2.4,1.2)))),
    points: ((muted,2.05pt,lattice((1,0),(0,1),3,2).filter(p=>p.first()>=0 and p.last()>=0)),
      (accent,3pt,((2,1),)),(rust,3pt,((2.4,1.2),))),
    notes: ((1.92,.76,[$q$]),(2.85,1.4,[$z/w$])))
][The shaded unit square consists of points for which $q=2+i$ is a nearest Gaussian integer. The maximum squared distance occurs at a corner.]

#worked[Division with a remainder][
  Take $z=6+6i$ and $w=3+i$. Then $z/w=(24+12i)/10$. Choose $q=2+i$, giving $r=(6+6i)-(5+5i)=1+i$. The norm falls from 10 to 2. Since #box[$(3+i)/(1+i)=2-i$], the last nonzero remainder is $1+i$.
]

== From division to unique factorization

Common divisors of $z,w$ are exactly those of $w,r$. Decreasing nonnegative norms force termination.

The last nonzero divisor $g$ divides both inputs, and every common divisor divides $g$. If the first division is exact, take $g=w$. Back substitution gives $g=a z+b w$ with Gaussian integers $a,b$. This gcd is determined up to multiplication by a unit.

Take an irreducible $pi$ dividing $x y$ but not $x$. A gcd of $pi,x$ must be a unit, because any nonunit divisor of $pi$ is an associate of $pi$. Scale a Bézout expression to obtain $1=a pi+b x$. Multiplication by $y$ gives $pi divides y$. Thus every irreducible in this ring is prime.

#idea[Existence and uniqueness have different proofs][
  In every ring of integers a nonzero nonunit factors into irreducibles. Induct on $abs(N_K (alpha))>=2$. A decomposition into two nonunits gives two strictly smaller positive absolute norms. This proves existence.

  If all irreducibles are prime, compare two factorizations. The first irreducible on one side must divide a factor on the other and therefore be its associate. Cancel and repeat. This proves uniqueness up to units and order.
]

For $ZZ[sqrt(-5)]$, the lattice rectangle has half-width $1/2$ and half-height $sqrt(5)/2$. A corner lies at squared distance $3/2$ from a nearest lattice point. For example $(1+sqrt(-5))/2$ is such a corner. Rounding this quotient cannot produce a smaller norm. The opening example already showed that unique factorization of elements fails there.

== Follow a rational prime into the new ring

For a positive rational prime $p$, its Gaussian norm is $p^2$. If $p$ splits as a product of two nonunits, both must have norm $p$. Conversely a solution $p=a^2+b^2$ gives $p=(a+b i)(a-b i)$. A factor of norm $p$ is irreducible by multiplicativity, hence prime.

For $p=2$ the two factors are associates because $1-i=-i(1+i)$. Thus 2 is a unit times $(1+i)^2$. For $p equiv 3 thin (mod 4)$, the equation $a^2+b^2=p$ is impossible since the only square residues modulo 4 are 0 and 1. Such a prime stays prime.

#worked[Why $p equiv 1 thin (mod 4)$ always splits][
  In the nonzero residues modulo $p$, each value pairs with its inverse except $1,-1$. Their product therefore gives $(p-1)! equiv -1 thin (mod p)$. Put $h=(p-1)/2$. Pairing $k$ with $p-k$ gives $(p-1)! equiv (-1)^h (h!)^2$. Here $h$ is even, so $u=h!$ satisfies $u^2 equiv -1$.

  Hence $p$ divides $(u+i)(u-i)$ in $ZZ[i]$. It divides neither factor, as their imaginary coefficients are $plus.minus 1$. Thus $p$ fails to be prime in this ring and must be reducible. The norm argument yields $p=pi overline(pi)$ with $N(pi)=p$.
]

The factors are nonassociate for odd $p$. If $a+b i$ differs from $a-b i$ by a unit $plus.minus 1$, one coordinate is zero and the norm is a square. For a unit $plus.minus i$ one has $abs(a)=abs(b)$, giving even norm. Neither occurs for an odd prime.

#plate[
  #table(columns:3,align:center,
    [Rational prime], [Gaussian factorization], [Distinct primes up to units],
    [2],[$-i(1+i)^2$],[1],
    [7],[7],[1],
    [13],[$(3+2i)(3-2i)$],[2])
][The two single-prime rows differ in multiplicity. One has a repeated prime and the other has a prime with exponent one.]

== Count representations instead of finding one

Let $r_2 (n)$ count ordered integer pairs $(a,b)$ with $a^2+b^2=n>0$. This equals the number of Gaussian integers $z$ with $z overline(z)=n$. Factor $n$ in $ZZ[i]$ using the rational prime rules.

A prime $q equiv 3 thin (mod 4)$ is its own conjugate. Its exponent in $n$ must be twice its exponent in $z$. For 2, its exponent $e$ in $n$ contributes $2e$ copies of $1+i$ up to units, and conjugation preserves that prime up to a unit. Thus $z$ must contain exactly $e$ such copies.

Each rational prime $p equiv 1 thin (mod 4)$ of exponent $e_p$ yields a conjugate pair $pi,overline(pi)$, each occurring $e_p$ times in $n$. In $z$ choose exponents $j,e_p-j$ for this pair. Every $0<=j<=e_p$ works. The choices are independent, and $z$ may be multiplied by any of four units.

#idea[Representation count][
  If any prime $q equiv 3 thin (mod 4)$ has odd exponent in $n$, then $r_2 (n)=0$. Otherwise

  $ r_2 (n)=4 product_(p equiv 1 thin (mod 4), p divides n) (e_p+1). $

  Unique factorization shows these choices give all representations without duplication.
]

#pagebreak(weak: true)
== Two shapes of representation

For $65=5 times 13$ the formula gives 16. To see all of them choose #box[$5=(2+i)(2-i)$] and #box[$13=(3+2i)(3-2i)$]. The products #box[$(2+i)(3+2i)=4+7i$] and #box[$(2+i)(3-2i)=8-i$] give two shapes. Conjugation and multiplication by the four units supply the other points.

#plate[
  #let orbit(a,b)=((a,b),(-a,b),(a,-b),(-a,-b),(b,a),(-b,a),(b,-a),(-b,-a))
  #chart(-8.5,8.5,-8.5,8.5,unit:8.7pt,
    circles: ((0,0,calc.sqrt(65),muted),),
    points: ((accent,2.35pt,orbit(4,7)),(rust,2.35pt,orbit(8,1))),
    notes: ((6.4,7.34,[$4+7i$]),(10.22,-1.25,[$8-i$])))
][The points $(1,8)$ and $(4,7)$ each give eight points by independent sign changes and coordinate exchange.]

#practice[
+ Divide $7+4i$ by $2+i$ with a smaller norm remainder. Continue to a gcd and write it as a linear combination.
+ In $ZZ[sqrt(-5)]$ show directly that division of $1+sqrt(-5)$ by 2 cannot have a remainder of norm below 4.
+ Prove that every Gaussian prime divides some rational prime. Why does this complete the list of prime types above?
+ Find $r_2 (45)$, $r_2 (50)$ and $r_2 (75)$. List the absolute coordinate pairs for 50 up to exchange.
+ Count the solutions of $a^2+b^2=325$ with $gcd(a,b)=1$. Explain how coprimality changes the exponent choices.
+ For $R=ZZ[(1+sqrt(-3))/2]$, write a complex point in the real basis $1,omega$ and round both coefficients. Prove that the norm of the error is at most $3/4$. Deduce unique factorization in this ring.
][
+ The quotient is $(18+i)/5$. Round to 4 to get remainder $-1$. Thus a gcd is $1=4(2+i)-(7+4i)$. The norm of the remainder is 1, below 5.
+ Subtracting $2(a+b sqrt(-5))$ leaves two odd coefficients. Its norm is at least #box[$1+5=6$] for every choice of $a,b$.
+ A Gaussian prime $pi$ divides the positive rational integer $N(pi)=pi overline(pi)>1$. Factoring that integer in $ZZ$ and using primality gives a rational prime divisible by $pi$. Its Gaussian factorization was described above, so $pi$ is an associate of a listed type.
+ The factorizations are $3^2 times 5$, $2 times 5^2$ and $3 times 5^2$. Thus the counts are 8, 12 and 0. For 50 the pairs are $(1,7)$ and $(5,5)$. They yield eight and four signed ordered pairs respectively.
+ We have $325=5^2 times 13$. Both primes split. If both factors above 5 occur in $z$, then 5 divides both coordinates. Thus the two copies must all go to one side, giving two choices. The prime 13 gives two choices as well. Including units gives $4 times 2 times 2=16$. No other common prime can occur since its square would divide 325.
+ Rounding leaves errors $x,y$ of magnitude at most $1/2$. The squared distance $abs(x+y omega)^2=x^2+x y+y^2$ is at most $3/4$. Apply this to a quotient and multiply by the denominator norm to get strict Euclidean decrease. Bézout and the prime argument then give uniqueness.
]

= Ideals as sets of combinations

Return to $R=ZZ[w]$ with $w=sqrt(-5)$. The elements 2 and $1+w$ have no common nonunit divisor. Yet all combinations $2x+(1+w)y$ have coefficients of the same parity, so 1 is missing. What arithmetic can we do with this whole set of combinations?

== Two sorts of generators

In a commutative ring $R$ with identity, an *ideal* $I$ is an additive subgroup with $r x in I$ whenever $x in I$ and $r in R$. The ideal generated by $a_1,dots,a_k$ is

$ (a_1,dots,a_k)=a_1 R+dots+a_k R. $

Every coefficient in a generating expression may come from $R$. A *principal ideal* has one generator, $(a)=a R$. In contrast, an integer basis for an additive group allows coefficients only in $ZZ$.

#plate[
  #let ps=lattice((1,0),(0,1),3,2)
  #chart(-3.4,3.4,-2.4,2.4,unit:26pt,
    panels: ((wash,((0,0),(2,0),(3,1),(1,1))),),
    paths: ((accent,((0,0),(2,0),(3,1),(1,1),(0,0))),),
    points: ((rulecolor,1.9pt,ps),(accent,3pt,ps.filter(p=>calc.rem(p.first()+p.last(),2)==0))),
    notes: ((1,1.44,[$1+w$]),(2.2,-.37,[$2$]),(3.48,0,[$a$]),(0,2.46,[$b$])))
][The coefficient plane for $a+b w$, with equal spacing on the two axes. The darker points form $P=(2,1+w)$. There are two parity classes.]

For this particular $P$, the two ring generators also give an integer basis. Indeed, if $a,b$ have equal parity then $a+b w=((a-b)/2)2+b(1+w)$. Conversely all ring multiples of either generator pass the parity test. Compare $(2)$, which has one ring generator and integer basis $2,2w$.

== The index of an ideal

Let $R$ now be the ring of integers of a number field $K$ of degree $n$. For any nonzero ideal $I$ choose $0!=alpha in I$. Then $(alpha) subset.eq I subset.eq R$. In an integral basis, the columns of $M_alpha$ give an integer basis of $(alpha)$ because multiplication by $alpha$ is injective. The determinant is nonzero, so $(alpha)$ has finite index in $R$.

Every group between them also has finite index by coset counting. The subgroup theorem gives $I$ an integer basis of size $n$. In particular every such $I$ is finitely generated even as an additive group.

#idea[Absolute ideal norm][
  For a nonzero ideal $I$ put $cal(N)(I)=[R:I]$. For a principal ideal the determinant calculation gives

  $ cal(N)((alpha))=abs(N_K (alpha)). $

  If $I subset.eq J$ then $cal(N)(I)=cal(N)(J)[J:I]$. Containment and equal norms force equality.
]

#worked[An ideal requiring two generators][
  In $ZZ[sqrt(-5)]$ the parity ideal $P$ has index 2. If $P=(alpha)$, its generator would satisfy $N_K (alpha)=2$. But $a^2+5b^2=2$ has no integer solution. Thus $P$ is nonprincipal, as promised by the earlier divisibility argument.
]

The same test gives $cal(N)((2))=4$ here, since multiplying both basis vectors by 2 changes the index by $2^2$. This is also visible from the four choices for the parities of the two coefficients modulo $(2)$.

== Add and multiply

The sum $I+J={x+y:x in I,y in J}$ is the smallest ideal containing both. Their intersection is the largest ideal contained in both. The product $I J$ consists of all *finite sums* of products $x y$ with $x in I$ and $y in J$. Allowing sums ensures additive closure.

For generated ideals the rules are concrete. Use all generators together for a sum. For a product take all pairwise products of generators, because distributivity expands every product of combinations into a combination of these. For instance

$ (a,b)(c,d)=(a c,a d,b c,b d). $

The operations are associative and commutative by expansion. We have $(a)(b)=(a b)$, $R I=I$ and $I J subset.eq I inter J$. The last inclusion follows because a product with a factor in an ideal belongs to that ideal. In general equality fails, as $(2)(2)=(4)$ inside $ZZ$ while $(2) inter (2)=(2)$.

#pagebreak(weak: true)
#worked[Square the parity ideal][
  In $ZZ[w]$ with $w^2=-5$ the product rule yields

  $ P^2=(4,2+2w,-4+2w) subset.eq (2). $

  Subtract the third generator from the second to produce 6, then subtract the first to get 2. This proves $(2) subset.eq P^2$ and hence $P^2=(2)$. The ideal $P$ is nonprincipal while its square is principal.
]

In particular, the ideal of multiples of the irreducible element 2 itself has a nontrivial factorization. To decide whether $P$ is a prime factor, we will read its quotient ring.

== What can a quotient tell us?

The quotient $R slash I$ consists of additive cosets $x+I$, with arithmetic on representatives. If $x$ and $y$ change by elements of $I$, then their product changes by an element of $I$, precisely because of the absorption property. For a nonzero ideal in a ring of integers, the quotient has $cal(N)(I)$ elements.

A proper ideal $P$ is *prime* if $x y in P$ implies $x in P$ or $y in P$. Equivalently $R slash P$ has no zero divisors. A proper ideal $M$ is *maximal* if no proper ideal strictly contains it. This is equivalent to $R slash M$ being a field. Indeed, for each $x in.not M$, maximality gives $M+(x)=R$, so $1=m+r x$ and $r$ supplies the inverse modulo $M$. Conversely, such inverses show that adjoining any outside element generates the whole ring.

Every finite integral domain is a field. Multiplication by a nonzero element is injective by cancellation, hence surjective by finiteness, so its image contains 1. In a ring of integers, every *nonzero* prime ideal is therefore maximal.

#worked[Reduction to two values][
  In the opening ring the map $a+b w arrow.r a+b thin (mod 2)$ respects multiplication, since the proposed value $w=1$ satisfies $w^2=-5$ modulo 2. Both residues occur and its kernel is $P$. Thus $R slash P$ is the field with two elements, and $P$ is prime.
]

#pagebreak(weak: true)
== Prescribe two residues at once

Ideals $I,J$ are *comaximal* if $I+J=R$. In this case write $1=x+y$ with $x in I$ and $y in J$. To get a value congruent to $a$ modulo $I$ and to $b$ modulo $J$, take $a y+b x$. Indeed, modulo $I$ we have $x=0$ and $y=1$, while modulo $J$ their roles reverse.

Two values have the same pair of residues precisely when their difference belongs to $I inter J$. Therefore reduction induces a ring isomorphism

$ R slash (I inter J) tilde.eq (R slash I) times (R slash J). $

This is the Chinese remainder theorem for two comaximal ideals. The fourth exercise identifies the intersection in this case. Distinct maximal ideals are always comaximal, because adding either to the other gives a strictly larger ideal.

#practice[
+ In $ZZ[w]$, $w^2=-5$, find an integer basis and index of the ideal $(3,1+w)$. Show that it is prime and nonprincipal.
+ Let $I=(4,1+i)$ in $ZZ[i]$. Find a single generator and the index.
+ In any number ring $R$ prove that $(a) subset.eq (b)$ exactly when $b divides a$. For $a,b!=0$, what does equality of these ideals mean?
+ Show that if $I+J=R$ then $I J=I inter J$. Use a representation $1=x+y$ with $x in I$ and $y in J$.
+ List the classes in $ZZ[w] slash (2)$ and find a nonzero class whose square is zero. Explain why this proves $(2)$ is not prime.
+ Prove that for a prime ideal $P$, if $I J subset.eq P$ then $I subset.eq P$ or $J subset.eq P$.
][
+ Reduction $a+b w arrow.r a-b$ modulo 3 works because $(-1)^2 equiv -5$. Its kernel consists of $a+b w=(a-b)+b(1+w)$ with $3 divides (a-b)$. Thus $3,1+w$ are an integer basis and the index is 3. The quotient is a field and no element has norm 3.
+ Since $4=(1+i)(2-2i)$, the first generator is redundant. This leaves #box[$(1+i)$], with norm and index 2.
+ Inclusion gives $a in (b)$, so $a=b r$. This also implies every multiple of $a$ is a multiple of $b$. Mutual divisibility of nonzero elements gives $a=b r$ and $b=a s$, hence $r s=1$. Thus equality means the two elements are associates.
+ For $t in I inter J$, write $t=t x+t y$. Both terms are products of an element from each ideal, hence $t in I J$. The reverse inclusion always holds.
+ Representatives are $0,1,w,1+w$. The last is nonzero but #box[$(1+w)^2=-4+2w in (2)$]. The quotient has zero divisors, excluding primality.
+ If neither is contained in $P$, take $x in I$ and $y in J$ both outside $P$. Their product belongs to $I J$ yet cannot lie in $P$, contradicting the hypothesis.
]

= Why ideals factor uniquely

In $ZZ[sqrt(-5)]$ we proved $P^2=(2)$ for the nonprincipal ideal $P=(2,1+sqrt(-5))$. This suggests dividing by $P$ in a way that sends $(2)$ back to $P$. The obstacle is that multiplication by an ordinary ideal can only make an ideal smaller by inclusion. We need to allow denominators.

#idea[Unique ideal factorization][
  Let $R$ be the ring of integers of any number field $K$. Every nonzero ideal of $R$ is a product of nonzero prime ideals, uniquely up to order. The unit ideal $R$ is the empty product.
]

First we find a product contained in a given ideal. It will give an inverse to a prime ideal. The inverse turns containment into division and lets us cancel prime factors.

== Fractional ideals

A *fractional ideal* $F$ is a nonzero additive subgroup of $K$, stable under multiplication by $R$, for which $d F subset.eq R$ for some nonzero $d in R$. Equivalently $F=d^(-1)I$ for a nonzero ordinary ideal $I$. We call ordinary ideals *integral ideals* to emphasize the distinction. Fractional ideals multiply by taking finite sums of products. A product of two denominators clears the resulting denominators.

For a nonzero integral ideal $I$, define

$ I^(-1)={x in K : x I subset.eq R}. $

This contains $R$. For $0!=a in I$ we have $a I^(-1) subset.eq R$, so $I^(-1)$ is a fractional ideal. The definition gives $I I^(-1) subset.eq R$. We must prove equality.

For a principal ideal $(a)$ with $a!=0$ the answer is immediate. The condition is $x a in R$, giving $(a)^(-1)=a^(-1)R$. A prime ideal may lack a single generator.

== A product inside a proper ideal

*Claim.* For every nonzero ideal $I$ there is a finite product of nonzero prime ideals contained in $I$.

Induct on the positive integer $[R:I]$. For $I=R$ use the empty product. If $I$ is prime, use $I$ itself. Otherwise, for proper $I$, there exist $a,b in.not I$ with $a b in I$. Consider

$ A=I+(a), quad B=I+(b). $

Both strictly contain $I$ and have smaller index. Moreover $A B subset.eq I$, since expansion gives terms in $I^2$, $a I$, $b I$ or $(a b)$. By induction $A$ and $B$ each contain a product of prime ideals. Multiplying the products gives one contained in $I$, proving the claim.

#plate[
  #table(columns:3,align:center,
    [Ideal], [Index in $ZZ$], [Role],
    [$(12)$], [12], [Starting ideal],
    [$(12,4)=(4)$], [4], [Larger ideal $A$],
    [$(12,6)=(6)$], [6], [Larger ideal $B$],
    [$(24)$], [24], [Product $A B$])
][Choosing $a=4,b=6$ gives $A B=(24) subset.eq (12)$. This step only promises a product inside the starting ideal. It can overshoot.]

== The inverse of a prime ideal grows beyond the ring

Fix a nonzero prime ideal $P$ and choose $0!=a in P$. By the claim choose a product

$ P_1 P_2 dots P_r subset.eq (a) subset.eq P $

with $r$ as small as possible. Since $(a)$ is proper, $r>=1$. Primality forces at least one factor to lie in $P$. Indeed, if each factor contained an element outside $P$, their product would be outside $P$. Relabel so $P_1 subset.eq P$. Both are nonzero prime ideals, hence maximal, and $P_1=P$.

Put $B=P_2 dots P_r$, with $B=R$ if $r=1$. By minimality $B$ is not contained in $(a)$. Choose $b in B$ with $b in.not (a)$. Since $P B subset.eq (a)$ we have $b P subset.eq (a)$, so

$ b/a in P^(-1), quad b/a in.not R. $

#worked[The parity ideal][
  Take $a=2$ and the known product $P P=(2)$. Use $b=1+sqrt(-5) in P$ outside $(2)$. The element $(1+sqrt(-5))/2$ is outside $R$, yet its products with the generators $2,1+sqrt(-5)$ are $1+sqrt(-5)$ and $-2+sqrt(-5)$, both in $R$.
]

Now $P subset.eq P P^(-1) subset.eq R$. By maximality the middle ideal is either $P$ or $R$. Suppose it were $P$. Every $x in P^(-1)$ would satisfy $x P subset.eq P$. But $P$ is a nonzero finitely generated additive group. The determinant trick forces $x$ to be an algebraic integer in $K$, hence in $R$. The element $b/a$ just constructed contradicts this. We have proved

$ P P^(-1)=R. $

== Divide until the index reaches one

Given a nonzero proper ideal $I$, choose a maximal ideal $P$ containing it. The ideals containing $I$ correspond to ideals of the finite ring $R slash I$ by image and inverse image. Among the proper ones choose $P$ with $P slash I$ of largest cardinality. Strict enlargement would increase this cardinality.

Set $J=I P^(-1)$. Then

$ I subset.eq J subset.eq P P^(-1)=R, quad P J=I. $

Thus $J$ is integral. In fact $I$ is strictly contained in $J$. Otherwise every $x in P^(-1)$ would stabilize $I$ and once again the determinant trick would give $P^(-1) subset.eq R$. The index strictly decreases from $I$ to $J$. Repeating must reach $R$. Multiplying the removed prime factors back gives the asserted factorization.

== Cancellation and uniqueness

Suppose $P_1 dots P_r=Q_1 dots Q_s$ with all factors nonzero prime ideals. A nonempty product lies in its first proper factor, so it cannot equal $R$. If there is a factor $P_1$, then $Q_1 dots Q_s subset.eq P_1$. Some $Q_j$ lies in $P_1$ and equals it by maximality. Multiply by $P_1^(-1)$ to cancel. Continuing proves uniqueness including all multiplicities.

By multiplying the inverses of its factors, every nonzero ideal $I$ now has an inverse $F$. This is the very set $I^(-1)$ defined earlier. Indeed, $I F=R$ implies $F subset.eq I^(-1)$, while $x I subset.eq R$ implies $x R=x I F subset.eq F$.

#worked[Recover the missing factor][
  For $P^2=(2)$ we have $P(P/2)=R$, where $P/2$ denotes all halves of elements of $P$. Hence $P^(-1)=P/2$ and dividing $(2)$ by $P$ gives $P$. None of these equalities requires choosing a generator for $P$.
]

#pagebreak(weak: true)
== Read containment from exponents

Write $v_P (I)$ for the exponent of $P$ in the factorization of $I$. These exponents add in products by uniqueness. If $I subset.eq J$, multiplication by $J^(-1)$ gives an integral ideal $H=I J^(-1)$ with $I=J H$. Thus $v_P (I)>=v_P (J)$ for every $P$. Conversely these inequalities let us form $H$ by subtracting the exponents, showing that $I subset.eq J$.

For example, take distinct nonzero prime ideals $P,Q$ and ideals $A=P^2 Q^3$, $B=P^4 Q$. We have

$ A+B=P^2 Q, quad A inter B=P^4 Q^3. $

The sum is the smallest ideal containing both. Its exponents are as large as both constraints allow, namely their coordinatewise minima. The intersection is the largest ideal contained in both, so its exponents are their coordinatewise maxima. This recovers the familiar rules for greatest common divisors and least common multiples with containment running in reverse.

#practice[
+ For a nonzero prime ideal $P$, explain why $P^(-1)$ can never equal $R$. Which part of the proof supplies a specific element outside $R$?
+ For the parity ideal $P=(2,1+w)$, give an additive basis of $P^(-1)$. Check the inverse relation by multiplying generators.
+ Why did the proof of the containment claim use induction on the index of the *larger* ideals? Illustrate with $I=(18)$ in $ZZ$ and the two elements 3 and 12.
+ Prove directly from invertibility that for nonzero integral ideals, $I subset.eq J$ holds if and only if $I=J H$ for some integral ideal $H$. Give $H$ explicitly.
+ Let $A=ZZ[2i]$ and $M=2ZZ[i]$. Show that $M$ is an ideal of $A$, that $i M=M$ but $i in.not A$, and that $M^2=(2)M$ with $M!=(2)$ in $A$. Which steps of the proof fail?
+ Prove that a nonzero principal ideal $(p)$ is prime exactly when $p$ is a prime element. If $p$ is only irreducible, what can happen to $(p)$?
][
+ The construction using a shortest product inside $(a)$ gives $b/a in P^(-1)$ with $b in.not (a)$. Alternatively $P P^(-1)=R$ rules out $P^(-1)=R$ because $P R=P$ is proper.
+ Since $P^(-1)=P/2$, a basis is $1,(1+w)/2$. The products with #box[$2,1+w$] are #box[$2,1+w,-2+w$]. Their combinations include #box[$(1+w)-(-2+w)-2=1$], giving $R$.
+ Strict containment $I subset.eq A$ with $I!=A$ gives $[R:A]<[R:I]$ by multiplicativity of indices. For 18, the larger ideals are $(18,3)=(3)$ and $(18,12)=(6)$. Their indices are 3 and 6, and their product $(18)$ lies in the starting ideal.
+ For inclusion take $H=I J^(-1) subset.eq J J^(-1)=R$, and then $J H=I$. Conversely any product $J H$ of integral ideals lies in $J$ by absorption.
+ Elements of $M$ have both coefficients even and belong to $A$. Multiplication by $A$ preserves this, and rotation by $i$ permutes them. Yet $i$ is integral and missing from $A$. Products give $M^2=4ZZ[i]=2M$, while $2i in M$ is not in $2A$. Stability gives integrality but no longer membership in $A$. Cancellation would force the false equality $M=2A$.
+ The condition $x y in (p)$ means $p divides x y$. The defining implications are identical and properness excludes units. For an irreducible nonprime element the ideal can factor, as $(2)=P^2$ in $ZZ[sqrt(-5)]$.
]

= How ideal norms multiply

An ideal $I$ of index 12 is multiplied by a prime ideal $P$ of index 5. Does $I P$ have index 60? For principal ideals, element norms settle the question. For a nonprincipal $I$ the quotient $I slash I P$ will supply the missing factor.

== Look inside one quotient

Fix a nonzero prime ideal $P$ and a nonzero integral ideal $I$ in $R=cal(O)_K$. The inclusions

$ R supset.eq I supset.eq I P $

give $[R:I P]=[R:I][I:I P]$. We want $[I:I P]=[R:P]$. One might try multiplying every residue class modulo $P$ by a fixed element $a in I$. This gives a well-defined map

$ R slash P arrow.r I slash I P, quad r+P arrow.r r a+I P. $

Indeed, changing $r$ by an element of $P$ changes $r a$ by an element of $I P$. But if $a in I P$ then the whole map vanishes. How can we choose an $a$ that works?

#idea[Use the inverse ideal to choose a generator modulo $P$][
  Since $I I^(-1)=R$, write $1=sum_j a_j b_j$ with $a_j in I$ and $b_j in I^(-1)$. At least one product $a b$ lies outside $P$. Otherwise the sum would belong to $P$.

  Choose $c in R$ with $c a b equiv 1 thin (mod P)$, using the field $R slash P$. After replacing $b$ by $c b$ we have $a b equiv 1 thin (mod P)$.
]

Now multiplication by $b$ gives a map back. Each $x in I$ satisfies $b x in R$, and $b I P subset.eq P$ makes the map well-defined on $I slash I P$. The two compositions multiply by $a b$. On $R slash P$ this is the identity. On $I slash I P$ it is also the identity since $(a b-1)x in P I$. Thus the two additive groups have the same size.

== Multiplicativity

We have shown $cal(N)(I P)=cal(N)(I)cal(N)(P)$ for every nonzero prime ideal $P$. Factor any nonzero integral ideal $J$ into prime ideals. Applying this calculation repeatedly to $I J$ and then to $R J$ proves

$ cal(N)(I J)=cal(N)(I)cal(N)(J). $

#worked[Check the two maps in the parity example][
  Let $R=ZZ[w]$, $w^2=-5$, and $I=P=(2,1+w)$. Then $I P=(2)$ and $I^(-1)=P/2$. Try $a=1+w$ and $b=(1+w)/2$. Their product is $-2+w$, which maps to 1 modulo $P$.

  The two classes in $R slash P$ have representatives 0 and 1. Multiplication by $a$ sends them to 0 and $1+w$ modulo $(2)$. These are exactly the two classes in $P slash (2)$. This yields $[R:(2)]=2 times 2=4$.
]

The proof shows something stronger than a count. Even when no single element generates $I$, one carefully chosen $a$ suffices to represent *every class* of $I$ modulo $I P$ by a multiple of $a$.

== What is the size of a residue field?

For a nonzero prime ideal $P$, the *residue field* $R slash P$ is finite. The map $ZZ arrow.r R slash P$ sending $k$ to the class of $k$ must have nonzero kernel, since there are infinitely many integers and finitely many classes. The least positive integer $p$ in the kernel is prime. If $p=u v$ with $1<u,v<p$, two nonzero classes would have zero product.

Hence $P inter ZZ=p ZZ$. We say $P$ *lies above* $p$. The image of $ZZ$ in the residue field is a copy of $FF_p=ZZ slash p ZZ$. As a finite vector space over $FF_p$, the residue field has some dimension $f>=1$, its *residue degree*. It has exactly $p^f$ elements because each basis coefficient can be chosen in $p$ ways.

#idea[The degree identity][
  Write $n=[K:QQ]$ and factor the principal ideal of a rational prime,

  $ p R=P_1^(e_1) dots P_g^(e_g). $

  The distinct prime factors are exactly the prime ideals above $p$, since containing $p R$ is equivalent to dividing it. Their exponents $e_j$ are the *ramification indices*. If $f_j$ are their residue degrees, then

  $ sum_(j=1)^g e_j f_j=n. $
]

To prove the last line, take ideal norms. The left side of the ideal factorization has norm $abs(N_K (p))=p^n$. The right side contributes $product_j (p^(f_j))^(e_j)$. Equate exponents.

== Three possibilities in a quadratic field

For $n=2$, write 2 as a sum of positive products $e_j f_j$. This leaves exactly three patterns.

#plate[
  #table(columns:4,align:center,
    [Behavior of $p$], [$p R$], [Indices $e_j$], [Degrees $f_j$],
    [Split], [$P Q$, $P!=Q$], [1, 1], [1, 1],
    [Inert], [$P$], [1], [2],
    [Ramified], [$P^2$], [2], [1])
][In the split case there are two residue fields of size $p$. In the inert case there is one of size $p^2$. In the ramified case the same prime ideal is used twice.]

Our parity ideal in $ZZ[sqrt(-5)]$ has already shown that 2 ramifies there. How does 3 behave?

#worked[Two roots modulo 3][
  Put $w=sqrt(-5)$. Modulo 3 both $1$ and $-1$ satisfy $X^2=-5$. Evaluation at these values gives two surjective maps $R arrow.r FF_3$ with respective kernels

  $ Q=(3,1-w), quad Q'=(3,1+w). $

  These are distinct, since $1-w$ evaluates to 2 at the second root. Each has norm 3. Both contain $(3)$, so each divides $(3)$. The degree identity gives #box[$(3)=Q Q'$].
]

== Account for both factorizations of six

The principal ideal $(1+w)$ lies in $P$ and $Q'$. Since the two primes are distinct, both occur in its factorization. Its norm is $N_K (1+w)=6$. The two known factors already supply $2 times 3=6$, so there is no room for another. Similarly #box[$(1-w)=P Q$].

#plate[
  #table(columns:3,align:center,
    [Element product], [First ideal], [Second ideal],
    [$2 dot 3$], [$P^2$], [$Q Q'$],
    [$(1+w)(1-w)$], [$P Q'$], [$P Q$])
][The prime ideals in each row are $P,P,Q,Q'$. Only the grouping into principal ideals differs.]

Each of $P,Q,Q'$ is nonprincipal, since an element generating one of them would need norm 2 or 3. The different pairings give distinct irreducible elements, yet the complete ideal factorization of $(6)$ is the same.

#pagebreak(weak: true)
== The same norm can hide a different ideal

The norm identifies how much of each rational prime occurs. A residue test may still be necessary to tell two prime ideals of the same norm apart.

#worked[Which ideal of norm 9?][
  The element $2+w$ has norm 9. Its principal ideal must factor over the primes above 3. The possibilities are $Q^2$, $Q Q'$ and $(Q')^2$. Modulo $Q$, the value $w=1$ makes $2+w$ vanish. Modulo $Q'$, the value $w=-1$ leaves 1. Thus $Q$ divides this ideal and $Q'$ does not.

  It follows that $(2+w)=Q^2$. In the same way $(2-w)=(Q')^2$. All three ideals of norm 9 are principal although neither prime ideal of norm 3 is principal. This behavior will motivate the ideal class group.
]

#practice[
+ Let $I$ have index 12 and $P$ index 5. Compute $[R:I P]$, $[I:I P]$ and $[P:I P]$. Then find all three indices using comaximality and the Chinese remainder theorem.
+ Prove that an integral ideal of rational prime norm is prime. Give an example of a prime ideal whose norm is not a rational prime.
+ If a rational prime is inert in a quadratic field, prove that it divides a nonzero integral element's norm only to even exponent.
+ List every possible collection of pairs $(e_j,f_j)$ above a rational prime in a cubic field, up to order.
+ In $ZZ[sqrt(-5)]$ factor the ideals $(6)$, $(2+2w)$ and $((1-w)^2)$ into $P,Q,Q'$ and check their norms.
+ Find all integral ideals of norm 6 in $ZZ[sqrt(-5)]$. Which are principal?
][
+ Multiplicativity gives $[R:I P]=12 times 5=60$. Index multiplication then gives $[I:I P]=60/12=5$ and $[P:I P]=60/5=12$. Alternatively, $[R:I+P]$ divides 12 and 5, so $I+P=R$. Thus $I P=I inter P$ and the Chinese remainder theorem gives $[R:I P]=12 times 5$ directly. The same index divisions finish the calculation.
+ A ring with identity of prime size $p$ has additive group generated by 1. Thus the quotient is $FF_p$ and the ideal is prime. In $ZZ[i]$, the element 3 is prime by the sum-of-squares test, so $(3)$ is a prime ideal with norm 9.
+ The only prime above $p$ is $(p)$ of norm $p^2$. Every other prime ideal has norm a power of a different rational prime. Thus in the norm of $(alpha)$ the exponent of $p$ is twice $v_((p))((alpha))$ for nonzero $alpha$.
+ One factor gives $(3,1)$ or $(1,3)$. Two factors give $(1,1)$ together with $(2,1)$ or $(1,2)$. Three factors must all have $(1,1)$. This exhausts the partitions of 3 and the possible products for each part.
+ The factorizations are $P^2 Q Q'$, $P^3 Q'$ and $P^2 Q^2$ respectively. Their norms are $4 times 9=36$, $8 times 3=24$ and $4 times 9=36$, agreeing with the element norms.
+ The only norm-2 prime is $P$ and the norm-3 primes are $Q,Q'$. The norm 6 forces one of each, so the possibilities are $P Q=(1-w)$ and #box[$P Q'=(1+w)$]. Both are principal.
]

= From polynomial factors to prime ideals

How does the ideal $(5)$ factor in the cubic field defined by $theta^3-theta-1=0$? Its norm is 125. The degree identity allows several patterns. To choose between them we can study a polynomial over a field with just five elements.

== Reduce a power basis

Suppose $R=ZZ[theta]$ is the full ring of integers of $K$ and the monic minimal polynomial $F$ of $theta$ has degree $n$. Then $1,theta,dots,theta^(n-1)$ is an integral basis. For a rational prime $p$, write $F_p$ for its reduction modulo $p$.

Send $X$ to the class of $theta$ in $R slash p R$ and reduce coefficients modulo $p$. This gives a surjective map from $FF_(p)[X]$. The polynomial $F_p$ maps to zero. Divide any polynomial by $F_p$. A remainder of degree below $n$ maps to zero only if all its coefficients vanish, because membership in $p R$ means all integral basis coordinates are divisible by $p$. Thus

$ R slash p R tilde.eq FF_(p)[X] slash (F_p). $

#worked[The cubic field at five][
  From the discriminant calculation for $X^3-X-1$ we know $R=ZZ[theta]$. Modulo 5 the value 2 is a root. Division gives

  $ F_5=(X-2)(X^2+2X+3). $

  The quadratic factor has discriminant $4-12 equiv 2 thin (mod 5)$, a nonsquare, so it is irreducible. One factor should give a residue field with five elements and the other a field with twenty-five.
]

Why does factorization over the finite field describe *ideal* factors? Each irreducible factor defines a way to impose a new relation on the image of $theta$.

#pagebreak(weak: true)
== One prime ideal per irreducible factor

Write $F_p=g_1^(e_1) dots g_r^(e_r)$ in $FF_(p)[X]$, using distinct monic irreducibles. Lift $g_j$ to a polynomial $G_j$ in $ZZ[X]$ by choosing integer representatives for its coefficients. Form the ideal

$ P_j=(p,G_j (theta)). $

Changing the lift alters $G_j (theta)$ by a multiple of $p$, leaving the ideal unchanged. Reducing further from $F_p$ to $g_j$ gives

$ R slash P_j tilde.eq FF_(p)[X] slash (g_j). $

Indeed the second reduction is allowed since $g_j$ divides $F_p$, and its kernel modulo $p$ consists of the multiples of $g_j$. This quotient is a field by the polynomial Euclidean algorithm. Its elements are represented uniquely by polynomials of degree below $f_j=deg g_j$, so it has size $p^(f_j)$. Hence $P_j$ is prime of that norm. Distinct factors give distinct ideals since $g_i$ is nonzero modulo $g_j$ for $i!=j$.

== Why multiplicities survive

Expand the ideal product $P_1^(e_1) dots P_r^(e_r)$. Every generating product using at least one copy of $p$ belongs to $p R$. The one remaining product uses only the polynomial values. It is congruent to $F(theta)=0$ modulo $p R$. Thus the entire product lies in $p R$.

Its norm is $p^(sum_j e_j f_j)=p^n$, using the polynomial degree count. This is also the norm of $p R$. Equal indices now turn the inclusion into equality.

#idea[Prime decomposition from a power basis][
  For $R=ZZ[theta]$, each irreducible factor of $F_p$ contributes the prime $(p,G_j (theta))$, with the same exponent and with residue degree equal to the factor's degree. In particular a repeated factor corresponds to ramification.
]

For the opening cubic, $(5)=(5,theta-2)(5,theta^2+2theta+3)$. The product norm is #box[$5 times 25=125$], as required.

#plate[
  #table(columns:3,align:center,
    [$p$], [Reduction of $X^3-X-1$], [Prime ideal norms with repetition],
    [2], [Irreducible], [8],
    [5], [$(X-2)(X^2+2X+3)$], [5, 25],
    [23], [$(X-3)(X-10)^2$], [23, 23, 23],
    [59], [$(X-4)(X-13)(X-42)$], [59, 59, 59])
][All prime ideals in the last two rows have degree one. At 23 one prime ideal is repeated. At 59 there are three distinct ideals.]

For the first row the polynomial has no root in $FF_2$ and a cubic without a root is irreducible. For 23 and 59 direct multiplication checks the claimed reductions. In particular, with $P=(23,theta-10)$ and $Q=(23,theta-3)$ we have $(23)=P^2 Q$.

== The full quadratic rule, including two

For a quadratic field use its integral basis $1,omega$ and the polynomial $F=X^2-t X+u$, where $Delta_K=t^2-4u$. At an odd prime $p$, completing the square gives

$ 4F(X)=(2X-t)^2-Delta_K. $

Thus $p$ splits if $Delta_K$ is a nonzero square modulo $p$, ramifies if $p divides Delta_K$, and stays inert if the discriminant is a nonsquare.

At $p=2$ the completed square loses information. Use $F$ directly. For even $Delta_K$ the polynomial is $X^2-d$ and has a repeated root modulo 2. For odd $Delta_K=d$ the polynomial is $X^2-X+(1-d)/4$.

#plate[
  #table(columns:3,align:center,
    [Odd $d equiv 1 thin (mod 4)$], [Polynomial modulo 2], [Behavior],
    [$d equiv 1 thin (mod 8)$], [$X(X+1)$],[Split],
    [$d equiv 5 thin (mod 8)$], [$X^2+X+1$],[Inert])
][The second polynomial has no root in the field with two elements. The parity of $(1-d)/4$ determines which row occurs.]

== What if the chosen ring is smaller?

Let $theta$ be an integral generator of the field $K$, put $A=ZZ[theta]$, and suppose $m=[R:A]$ may exceed one. If $p$ does not divide $m$, the reduction method still works.

The additive quotient $R slash A$ has order $m$, so $m x in A$ for every $x in R$. To see this, the multiples of the class of $x$ form a cyclic subgroup whose size divides $m$ by coset counting. Choose $u$ with $u m equiv 1 thin (mod p)$. Then $u m x in A$ represents $x$ modulo $p R$. Thus the natural map

$ A slash p A arrow.r R slash p R $

is surjective. Both sides have $p^n$ elements by integer bases, so it is an isomorphism. The previous construction of the prime ideals, inclusions and norms now goes through unchanged in $R$.

#pagebreak(weak: true)
#worked[How a wrong basis can suggest ramification][
  In $QQ(sqrt(5))$ the smaller ring $ZZ[sqrt(5)]$ has index 2. At 2 its polynomial $X^2-5$ reduces to $(X+1)^2$. In the full ring, using $omega=(1+sqrt(5))/2$ gives $X^2-X-1$, irreducible modulo 2. The prime 2 is inert. The index hypothesis prevented a false conclusion.
]

#practice[
+ In the cubic field of the lesson, factor $(7)$. Find the linear root and test the remaining quadratic.
+ In $QQ(sqrt(-5))$ determine the behavior of $2,3,5,7,11$ and write the actual prime ideals for 5 and 7.
+ For $QQ(sqrt(17))$ describe the two prime ideals above 2. Why would $X^2-17$ give misleading information?
+ Prove that a quadratic field has exactly the prime divisors of $Delta_K$ as its ramified rational primes. Include the even prime.
+ In the cubic field, determine the quotient ring $R slash 5R$ as a product of fields. How many of its elements are units?
+ Suppose $F_p$ has a repeated factor and $R=ZZ[theta]$. Exhibit a nonzero nilpotent in $R slash p R$, meaning a nonzero element some positive power of which is zero.
][
+ Modulo 7 the value 5 is a root, and $F_7=(X-5)(X^2+5X+3)$. The quadratic discriminant is $13 equiv 6$, absent from $0,1,2,4$. Thus #box[$(7)=(7,theta-5)(7,theta^2+5theta+3)$] with norms 7 and 49.
+ For $X^2+5$, 2 gives a repeated root, 3 gives roots $plus.minus 1$, 5 gives the double root 0, 7 gives $plus.minus 3$ and 11 gives no root since 6 is a nonsquare. Thus 2 and 5 ramify, 3 and 7 split, and 11 is inert. We get $(5)=(5,sqrt(-5))^2$ and #box[$(7)=(7,sqrt(-5)-3)(7,sqrt(-5)+3)$].
+ With $omega=(1+sqrt(17))/2$ the polynomial is $X^2-X-4$. Modulo 2 it has roots 0 and 1, giving $(2,omega)$ and $(2,omega-1)$. The ring generated by $sqrt(17)$ has index 2, so the repeated root of its polynomial at 2 gives no valid conclusion about ramification.
+ For odd $p$, a repeated root occurs exactly when $Delta_K equiv 0 thin (mod p)$ by completing the square. If $Delta_K$ is even the polynomial $X^2-d$ has a double root modulo 2. An odd discriminant gives derivative 1 modulo 2 and hence no repeated root.
+ The distinct primes above 5 are comaximal, so the Chinese remainder theorem gives $FF_5 times (FF_5[X] slash (X^2+2X+3))$. A unit needs both entries nonzero, giving $4 times 24=96$ choices.
+ Take $g$ to be the product of the distinct monic irreducible factors once each. Its degree is smaller than $deg F_p$, so its class is nonzero. Raising to the largest exponent in the factorization produces a multiple of $F_p$, hence zero in the quotient.
]

= Ideal classes and irreducible elements

In $ZZ[sqrt(-5)]$ we have seen prime ideals $P,Q,Q'$ with

$ P^2=(2), quad Q Q'=(3), quad P Q=(1-w), quad P Q'=(1+w), $

where $w=sqrt(-5)$. None of the three ideals is principal, yet several of their products are. Is there one common obstruction to principality, or are there several independent ones?

== Allow cancellation before taking classes

The nonzero fractional ideals form an abelian group under multiplication. Indeed, each $F$ can be written $d^(-1)I$ with $I$ integral and $0!=d in R$. Then $d I^(-1)$ is an inverse. Fractional ideals of the form $alpha R$ for $alpha in K^times$ form a subgroup, the *principal fractional ideals*.

Every fractional ideal has a unique factorization into prime ideals with integer exponents, allowing negative ones. In the expression $F=(d)^(-1) I$ subtract the exponents for $(d)$ from those for $I$. If two expressions agree, clear their principal denominators and use uniqueness for integral ideals. Thus the exponent differences are well-defined.

#idea[The ideal class group][
  Declare $I tilde.op J$ if $I=alpha J$ for some nonzero $alpha in K$. The equivalence classes form the quotient group of fractional ideals by principal fractional ideals, written $op("Cl")(R)$. Multiplication is $[I][J]=[I J]$ and the identity is $[R]$.
]

Every class has an integral representative. Given a fractional one, multiply by a nonzero denominator. If an integral ideal $I$ represents $[R]$, then $I=alpha R$ for some $alpha in K^times$. Since $alpha=alpha dot 1 in I subset.eq R$, it is an ordinary principal ideal. Thus the class of $I$ is exactly the test for principality.

== Calculate with the opening examples

The relations for the ideals above 2 and 3 give

$ [P]^2=[R], quad [Q][Q']=[R], quad [P][Q]=[P][Q']=[R]. $

Since $P$ is nonprincipal, $[P]$ has order exactly two. Consequently #box[$[Q]=[Q']=[P]$]. All three primes have the same nonidentity class.

#plate[
  #table(columns:3,align:center,
    [Multiply classes],[$[R]$],[$[P]$],
    [$[R]$],[$[R]$],[$[P]$],
    [$[P]$],[$[P]$],[$[R]$])
][This is the group generated by the three known classes. To conclude it is the entire class group, we must still control ideals of arbitrarily large norm.]

#worked[An explicit scaling][
  From $P Q=(1-w)$ and $P^(-1)=P/2$ we have $Q=((1-w)/2)P$. The scalar need only lie in the field. Its norm is $6/4=3/2$, consistent with the ratio $frac(cal(N)(Q),cal(N)(P))=3/2$. Equal classes need not have equal ideal norms.
]

For an integral ideal built only from $P,Q,Q'$, principality is now equivalent to the total number of prime factors being even, counted with multiplicity. No assumption about the rest of the group is required for this conclusion.

== When is element factorization unique?

The ring $R$ is a *principal ideal domain* if every ideal is principal. This is equivalent to triviality of its class group, since the zero ideal is already principal.

If every ideal is principal, take an irreducible element $a$. Factor $(a)$ into nonzero prime ideals. Replacing each by a generator expresses $a$ up to a unit as a product of nonunits. Irreducibility forces exactly one prime factor. Thus $(a)$ is prime, so $a$ is a prime element. Existence of element factorizations by norm descent now gives uniqueness.

Conversely suppose every nonzero nonunit has unique factorization into irreducibles. Each irreducible $a$ is then prime. To see this, if $a$ divides a product of two nonzero elements, uniqueness puts an associate of $a$ in the factorization of at least one of them. A zero factor already settles the implication.

Take any nonzero prime ideal $P$ and any $0!=x in P$. Factor $x$ into irreducible elements. One of them, $a$, belongs to $P$ because $P$ is prime. Then $(a)$ is a nonzero prime ideal contained in $P$. Maximality gives $(a)=P$. Every prime ideal is principal, so their products are principal.

#idea[Three equivalent conditions for a ring of integers][
  Unique factorization of elements, principality of all ideals and triviality of the ideal class group are equivalent. The converse argument used maximality of nonzero prime ideals, a special property of the rings here.
]

== How classes detect an irreducible element

Suppose $x$ is a nonzero nonunit with $(x)=P_1 dots P_s$. The classes of these prime ideals multiply to $[R]$. If a nonempty proper subcollection has product class $[R]$, its ideal product is principal. The complementary subcollection also has product class $[R]$ by cancellation.

Both ideal products are proper and integral. Write them $(a)$ and $(b)$. Then #box[$(x)=(a b)$], so $x$ differs from $a b$ by a unit. This gives a factorization into nonunits. Conversely any factorization of $x$ into two nonunits splits the multiset of prime ideals into two such subcollections by uniqueness.

#worked[Four copies of a class of order two][
  For $x=6$ in the opening ring the four prime ideals are $P,P,Q,Q'$. Each has the same class of order two. A pair is the smallest nonempty group with identity class. The pairing $P P$ and $Q Q'$ gives $2 dot 3$. The pairing $P Q$ and $P Q'$ gives $(1-w)(1+w)$. Each pair is minimal, so each corresponding element is irreducible.
]

== How many pairings really differ?

For $x=9$ the prime ideals in $(x)$ are $Q,Q,Q',Q'$. Distinguishing the two copies of each prime would make three pairings. But identical factors cannot be distinguished in an element factorization. Up to reordering, there are only two possible collections of ideal products.

#plate[
  #table(columns: 3,align:center,
    [Group], [Group], [Element factorization],
    [$Q Q'$], [$Q Q'$], [$3 dot 3$],
    [$Q^2$], [$(Q')^2$], [$(2+w)(2-w)$])
][Every group has two nonprincipal factors in the same class of order two. Each generator is therefore irreducible.]

Each principal ideal determines a generator up to a unit. So the table gives exactly two factorizations of 9 up to order and associates. The fact that 9 is a square in $ZZ$ has a visible effect in the first row, while the second uses two nonassociate factors.

#pagebreak(weak: true)
== Different lengths can occur

Imagine two distinct prime ideals $A,B$ with $[A]$ of order three and $[B]=[A]^(-1)$. Then $A^3$, $B^3$ and $A B$ are all principal. Each product is minimal among nonempty products of its own factors having identity class.

#plate[
  #table(columns:2,align:center,
    [Two groups of three], [Three groups of two],
    [$(A A A)(B B B)$], [$(A B)(A B)(A B)$],
    [Two irreducible elements], [Three irreducible elements])
][The multiset of prime ideals is identical. The lengths of the associated element factorizations differ.]

We will realize this pattern with an explicit quadratic field. First we need a way to show that the classes we find exhaust the group.

#practice[
+ Prove that the class multiplication rule is independent of representatives. Show that the class of $I^(-1)$ is the inverse of $[I]$.
+ In $ZZ[sqrt(-5)]$, decide which of $P^3 Q^2$, $P^3 Q Q'$ and $P^2 Q^2$ are principal. Give a generator whenever possible.
+ Find an integral representative of the inverse class of an arbitrary nonzero integral ideal $I$ using any $0!=a in I$. Compute its norm.
+ Prove that if the class group has exactly two elements, then all factorizations of a given nonzero nonunit into irreducible elements have the same length. Count principal and nonprincipal prime ideal factors separately.
+ In the hypothetical order-three example, show why the generators of $A^3$ and $A B$ must be irreducible. If $A B=(p)$, $A^3=(u)$ and $B^3=(v)$, what is the relation between $p^3$ and $u v$?
+ Show that in a ring of integers where every prime ideal is principal there is a Bézout relation for any two elements $x,y$ that have no common nonunit divisor.
][
+ If $I'=alpha I$ and $J'=beta J$, then $I'J'=(alpha beta)I J$ with a nonzero field scalar. Thus the product classes agree. Since $I I^(-1)=R$, their classes multiply to $[R]$.
+ The total multiplicities are 5, 5 and 4. Only the last product is principal. As $P Q=(1-w)$, a generator of $P^2 Q^2$ is $(1-w)^2$.
+ Use $J=(a)I^(-1)$. The inclusion $(a) subset.eq I$ makes $J$ integral. Its class is $[I]^(-1)$, and $I J=(a)$ gives $cal(N)(J)=frac(abs(N_K (a)),cal(N)(I))$.
+ A minimal group of factors with identity class must consist of one principal prime or exactly two nonprincipal primes. If there are $r$ principal and $s$ nonprincipal prime factors counted with multiplicity, every element factorization has length $r+s/2$.
+ Neither $[A]$ nor $[A]^2$ is the identity. For $A B$, neither single class is the identity. Thus both products satisfy the minimality criterion. Since $(p^3)=A^3 B^3=(u v)$, the two elements differ by a unit.
+ By ideal factorization all ideals are principal. Write $(x,y)=(d)$. Then $d$ divides both $x$ and $y$, so it is a unit and $1 in (x,y)$. By definition $1=r x+s y$ for ring elements $r,s$.
]

= A small ideal in every class

The number of integral ideals is infinite even in $ZZ$. Why should grouping them by classes ever leave a finite list? The key is to choose a representative of each class with small norm. We will prove finiteness in every number field, then sharpen the estimate enough to compute examples in the plane.

== The target inequality

For an integral ideal $I$ and any $0!=alpha in I$, the ideal

$ J=(alpha)I^(-1) $

is integral, has class $[I]^(-1)$ and satisfies

$ cal(N)(J)=frac(abs(N_K (alpha)),cal(N)(I)). $

To bound the norm of $J$ independently of $I$, we seek a nonzero $alpha in I$ with $abs(N_K (alpha))<=C cal(N)(I)$, where $C$ depends only on the field and our choice of basis. As $[I]$ runs through the classes, so does $[I]^(-1)$.

== Many points and few cosets

Choose an integral basis $b_1,dots,b_n$ of $R$. Let $m=cal(N)(I)$ and $H=floor(m^(1/n))$. Form all sums $sum_i x_i b_i$ with integers $0<=x_i<=H$. There are $(H+1)^n>m$ distinct points but only $m$ cosets modulo $I$. Two lie in the same coset. Their nonzero difference is

$ alpha=sum_i y_i b_i in I, quad abs(y_i)<=H. $

Let $B_i$ be the matrix of multiplication by $b_i$ in this basis. Then $M_alpha=sum_i y_i B_i$. Choose $C_0$ to be the sum, over $i$, of the largest absolute entry of $B_i$. Each entry of $M_alpha$ has absolute value at most $C_0 H$. The determinant expansion has $n!$ terms, each a product of $n$ entries. Consequently

$ abs(N_K (alpha))<= n! (C_0 H)^n <= n! C_0^n m. $

This establishes the target inequality with a field-dependent constant. The constant can be large. Its independence from $I$ is the point.

== Why bounded norm leaves finitely many ideals

If $cal(N)(J)=r$, then the additive group $R slash J$ has order $r$. Multiplication by $r$ kills every class by coset counting, so $r R subset.eq J$. Such an ideal is the inverse image of a subgroup of the finite additive group $R slash r R$. A finite group has only finitely many subgroups. Since there are only finitely many positive integers up to our bound, only finitely many ideals qualify.

#idea[Class number][
  The ideal class group of a number field is finite. Its size $h_K$ is called the *class number*. To find it concretely, a small bound on representatives can matter as much as the existence of a bound.
]

== Use the geometry of an imaginary quadratic field

For an imaginary quadratic field the norm of an element is its squared length in $CC$. The lattice $R$ has fundamental area $sqrt(abs(Delta_K))/2$. An ideal $I$ is a sublattice of index $m=cal(N)(I)$, so by the determinant formula its fundamental area is

$ A=(m sqrt(abs(Delta_K)))/2. $

We want a lattice point other than 0 near the center of a disk. Begin with a slightly different problem. A bounded disk of area strictly greater than $A$ is cut along translates of a fundamental parallelogram. Slide each piece back into one chosen parallelogram by a lattice translation. All pieces now lie in a region of area $A$, and their areas sum to more than $A$.

Some two pieces must overlap. This argument uses only finitely many pieces because the disk is bounded and the lattice is discrete. Assign boundary edges to just one adjacent cell to avoid counting a shared edge twice. The two original points that slide to the same place are distinct and their difference is a nonzero lattice vector.

#plate[
  #chart(-.1,3.2,-.1,2.2,unit:43pt,axes:false,
    panels: ((wash,((0,0),(1,0),(1,1),(0,1))),),
    paths: range(4).map(i=>(rulecolor,((i,0),(i,2)))) +
      range(3).map(i=>(rulecolor,((0,i),(3,i)))) +
      ((rust,((1.05,1.33),(2.05,1.33))),),
    circles: ((1.55,1.12,.66,accent),),
    points: ((rust,2.7pt,((1.05,1.33),(2.05,1.33))), (ink,1.8pt,((.05,.33),))),
    notes: ((.24,.42,[$z$]),(1.21,1.51,[$x$]),(1.86,1.51,[$y$])))
][For the square lattice the two marked points inside the disk differ by $(1,0)$. Both translate to $z$ in the shaded cell. The area argument works for slanted cells too.]

== Double the radius

Take a disk of radius $r/2$ with $(pi r^2)/4>A$. By the overlap argument there are two points inside it whose nonzero difference belongs to $I$. The triangle inequality puts that difference inside the disk of radius $r$ centered at zero.

A shortest nonzero vector exists, since one can start with any nonzero lattice point and compare the finitely many no longer than it. Denote its length by $ell$. We have $ell<=r$ for every $r$ with $r^2>(4A)/pi$, so $ell^2<=(4A)/pi$. For a shortest element $alpha$ this gives

$ N_K (alpha)<=2/pi sqrt(abs(Delta_K)) cal(N)(I). $

#idea[The imaginary quadratic Minkowski bound][
  Every class in an imaginary quadratic field has an integral representative of norm at most

  $ B_K=2/pi sqrt(abs(Delta_K)). $

  Use the disk estimate for an integral ideal in the inverse class and form $(alpha)I^(-1)$.
]

== Two exact class numbers

#worked[For $QQ(sqrt(-5))$][
  The discriminant is $-20$, so $B_K=(2sqrt(20))/pi<3$. Every class therefore has an ideal of norm 1 or 2. Norm 1 gives $R$. The only prime above 2 is #box[$P=(2,1+sqrt(-5))$] of norm 2, and every ideal of norm 2 is prime. We have already proved $P$ nonprincipal. Thus $h_K=2$.
]

This proves in particular that the two-class argument about factorization lengths applies to *every* nonzero nonunit of this ring. Although 6 has more than one irreducible factorization, their lengths must agree.

#worked[For $QQ(sqrt(-11))$][
  Now $Delta_K=-11$ and $B_K<3$. Since $-11 equiv 5 thin (mod 8)$, the prime 2 is inert. There is no ideal of norm 2. Only the identity class remains, so $h_K=1$ and the ring of integers has unique factorization of elements.
]

#practice[
+ For $K=QQ(i)$ calculate the general determinant bound using the basis $1,i$. Compare it with the disk bound and determine the class number using the latter.
+ Show that $QQ(sqrt(-7))$ has class number one. How does 2 behave in this field?
+ Compute the class number of $QQ(sqrt(-6))$. Determine whether an element of norm 2 exists and identify the prime above 2.
+ For $K=QQ(sqrt(-5))$ and $Q=(3,1-w)$, $w=sqrt(-5)$, use $alpha=1-w$ to obtain a representative of $[Q]^(-1)$ by the construction in the lesson.
+ A student applies the overlap argument directly to a disk of radius $r$ and concludes that a disk of area greater than $A$ must contain a nonzero lattice point. Locate the missing factor and give a counterexample in $ZZ^2$.
+ Prove that the order of every ideal class divides $h_K$. Deduce that $I^(h_K)$ is principal for every nonzero integral ideal $I$. Does this imply that $I$ must itself be principal?
][
+ The two multiplication matrices have largest absolute entry 1, so $C_0=2$ and $2! C_0^2=8$. The disk bound is $(2sqrt(4))/pi=4/pi<2$. Thus only norm 1 is needed, giving class number one.
+ Here $Delta_K=-7$, so $(2sqrt(7))/pi<2$. The class number is one. Since $-7 equiv 1 thin (mod 8)$, the prime 2 splits, even though no norm-2 ideal is needed to represent an extra class.
+ The discriminant is $-24$ and $3<B_K<4$. Norms 1, 2 and 3 must be examined. Both primes ramify, with $P=(2,sqrt(-6))$ and $Q=(3,sqrt(-6))$ their unique primes of norms 2 and 3. No $a^2+6b^2$ equals 2 or 3. But #box[$(sqrt(-6))=P Q$] by containment and norm 6. Hence $[Q]=[P]^(-1)=[P]$ since $P^2=(2)$. There are exactly two classes.
+ Since #box[$(1-w)=P Q$], the construction gives $(1-w)Q^(-1)=P$. Its norm is $6/3=2$, as the bound predicts.
+ Two points in a disk of radius $r$ can be almost $2r$ apart. The difference is controlled by the diameter. For $ZZ^2$ the centered disk of radius $3/4$ has area $(9pi)/16>1$ yet contains only 0 from the lattice.
+ The cyclic subgroup generated by $[I]$ has size equal to its order, and its cosets partition the class group. Hence the order divides $h_K$ and $[I]^(h_K)=[R]$. The nonprincipal parity ideal with principal square in the class number two example shows why the last implication fails.
]

= Which primes are of the form x² + 5y²?

Both 3 and 29 split in $QQ(sqrt(-5))$. Yet $29=3^2+5 times 2^2$ while 3 has no representation by this form. Splitting gives an ideal of norm $p$. To get an *element* of norm $p$, the ideal must also be principal. The class group will tell us what replaces the missing representation.

Write $w=sqrt(-5)$, $R=ZZ[w]$ and $P=(2,1+w)$. The class number calculation gives two classes $[R],[P]$ and $P^2=(2)$. Take an odd prime $p!=5$.

== A second form appears

Suppose $p$ splits as $(p)=Q Q'$ with $cal(N)(Q)=cal(N)(Q')=p$. If $Q$ is principal, write $Q=(x+y w)$. Then $p=x^2+5y^2$. If $Q$ is nonprincipal, $[Q]=[P]$ and $P Q$ is principal of norm $2p$.

A generator of $P Q$ belongs to $P$, so it can be written $2x+(1+w)y$. Its norm gives

$ 2p=(2x+y)^2+5y^2, $
$ p=2x^2+2x y+3y^2. $

The second expression is another positive definite binary quadratic form. It takes integer values and is positive for every nonzero pair, as its doubled expression shows.

#plate[
  #table(columns:3,align:center,
    [$p$], [Form], [One pair $(x,y)$],
    [3], [$2x^2+2x y+3y^2$], [$(0,1)$],
    [7], [$2x^2+2x y+3y^2$], [$(1,1)$],
    [29], [$x^2+5y^2$], [$(3,2)$],
    [41], [$x^2+5y^2$], [$(6,1)$])
][The second form is the norm on the ideal $P$, divided by the index of $P$. The first form is the norm on $R$.]

== Separate the two possibilities modulo five

For $p=x^2+5y^2$, reduction modulo 5 gives $p equiv 1$ or $4$. For the second form, $2p$ is a nonzero square modulo 5, so $p equiv 2$ or $3$. These two possibilities do not overlap.

Conversely either representation forces splitting. We have $p=x^2+5y^2$ or #box[$2p=(2x+y)^2+5y^2$]. If $p$ divided $y$, the equation would force $p divides x$, making its right side divisible by $p^2$. Neither $p$ nor $2p$ permits this for odd $p$. Divide by $y^2$ modulo $p$ to see that $-5$ is a square. Since $p!=5$, this means splitting.

We have reduced the problem to a test for $-5$ modulo $p$. We will derive it from a fifth root of unity. This avoids assuming any general reciprocity theorem.

== A fifth root in a larger field

In $FF_p$ the polynomial $X^5-1$ has no repeated root because its derivative $5X^4$ cannot vanish at a fifth root of unity. We need a root $z!=1$, possibly in an extension field of $FF_p$. One exists by taking any irreducible factor $g$ of

$ X^4+X^3+X^2+X+1 $

and using the class of $X$ in the field $FF_(p)[X] slash (g)$. This root $z$ has multiplicative order 5 since $z^5=1$ and $z!=1$.

Divide $1+z+z^2+z^3+z^4=0$ by $z^2$ and set $t=z+z^(-1)$. We obtain

$ 0=(t^2-2)+t+1=t^2+t-1, $

so $(2t+1)^2=5$. If $t in FF_p$, then 5 is a square there. Conversely, if 5 is a square in $FF_p$, both roots $(-1 plus.minus sqrt(5))/2$ of this quadratic belong to $FF_p$, so $t$ must belong to $FF_p$.

== Test whether the root comes from the base field

An element $a$ of our extension field is in $FF_p$ exactly when $a^p=a$. Indeed, each nonzero residue of $FF_p$ satisfies $a^(p-1)=1$ by permuting the nonzero residues under multiplication and canceling their product. Together with zero that gives $p$ distinct roots of $X^p-X$, exhausting its degree.

In characteristic $p$ the binomial theorem gives $(a+b)^p=a^p+b^p$. The intermediate coefficients $binom(p,j)$ are divisible by $p$ for $0<j<p$, as seen from the factorial formula. Therefore

$ t^p=z^p+z^(-p). $

The elements $z$ and $z^(-1)$ are the two roots of $X^2-t X+1$. Hence $t^p=t$ exactly when $z^p$ equals $z$ or $z^(-1)$. The order of $z$ is 5, so this is precisely the condition $p equiv plus.minus 1 thin (mod 5)$.

#idea[A reciprocity calculation for five][
  For odd primes $p!=5$, the number 5 is a square modulo $p$ precisely when $p$ is a square modulo 5. The two nonzero square classes modulo 5 are $1,-1$.
]

== Combine the tests

Factorial pairing gave a square root of $-1$ for $p equiv 1 thin (mod 4)$. For $p equiv 3 thin (mod 4)$ a root $a$ would give #box[$a^(p-1)=(-1)^((p-1)/2)=-1$], impossible.

In $FF_p^times$ the squares form a subgroup of index two since each square has two roots $a,-a$. In the quotient of order two the classes of $-1$ and 5 multiply to the identity exactly when they agree.

#plate[
  #table(columns:4,align:center,
    [$p$ modulo 20], [$-1$ square?], [5 square?], [Behavior],
    [1, 9], [Yes], [Yes], [Split, principal],
    [3, 7], [No], [No], [Split, nonprincipal],
    [11, 19], [No], [Yes], [Inert],
    [13, 17], [Yes], [No], [Inert])
][For split primes the residue modulo 5 selects the form.]

Thus $x^2+5y^2$ represents primes in classes 1 and 9 modulo 20, and #box[$2x^2+2x y+3y^2$] represents those in classes 3 and 7. Neither represents inert primes. The first gives 5 at $(0,1)$ and misses 2 since $5y^2<=2$ forces $y=0$. The second gives 2 at $(1,0)$ and misses 5 since $10-5y^2$ cannot be a square.

#practice[
+ Classify the primes 23, 31, 47, 61 and 89 by the two forms. Find representations whenever possible.
+ Explain why $p=3$ gives a square root of $-5$ modulo $p$ but no element of norm $p$ in $R$. Which ideal can play the role of $Q$?
+ In the fifth-root argument show directly that $t^p=t$ when $p equiv -1 thin (mod 5)$. Where is the hypothesis $p!=5$ used?
+ Find all signed ordered pairs solving $x^2+5y^2=29$. Give an ideal-theoretic reason that a represented odd prime $p!=5$ has exactly four such pairs.
+ Prove that a representation of an odd prime $p!=5$ by the second form gives a nonprincipal ideal of norm $p$ without using a table of residues. Use $P^(-1)$.
+ Show that every inert prime has even exponent in $m=x^2+5y^2>0$. Why is this condition insufficient for representation?
][
+ Their residues are $3,11,7,1,9$. The second form gives 23 at $(1,-3)$ and 47 at $(2,3)$. The first gives $61=4^2+5 times 3^2$ and $89=3^2+5 times 4^2$. The prime 31 is inert.
+ Since $-5 equiv 1 thin (mod 3)$ the roots are $plus.minus 1$. One choice is $Q=(3,1-w)$. It has norm 3 but cannot be principal since $a^2+5b^2=3$ is impossible. Its product with $P$ is principal.
+ We have $z^p=z^(-1)$ and $z^(-p)=z$, so $t^p=t$. At $p=5$ the polynomial #box[$X^5-1=(X-1)^5$] has no nonidentity root in any extension, and the construction of $z$ fails.
+ The pairs are $(plus.minus 3,plus.minus 2)$ with independent signs. Generally there are two primes above $p$. A representation makes one principal and then the other is principal since their product is $(p)$. Each has two generators because $R^times={1,-1}$. These give all elements of norm $p$.
+ Put $alpha=2x+(1+w)y$. Then $alpha in P$, so $J=(alpha)P^(-1)$ is integral. Its norm is $(2p)/2=p$, and its class is $[P]^(-1)=[P]$, nonprincipal.
+ The only prime above $p$ has norm $p^2$, so the norm of $(x+y w)$ contains an even power of $p$. But 3 has no inert prime factor and is still unrepresented by the first form. The split primes can have nontrivial classes.
]

= Count ideals by norm

How many ideals of $ZZ[i]$ have norm at most 10? We can answer by multiplying prime ideals. We can also count points in a disk. The agreement is a small example of how algebra and geometry describe the same arithmetic function.

== Local choices at each rational prime

For a number field $K$ write $a_K (m)$ for the number of nonzero integral ideals of norm $m$. This is finite, since such ideals contain $m R$. To build an ideal of norm $m$ choose its factors above each rational prime dividing $m$ independently. Thus $a_K (m n)=a_K (m)a_K (n)$ whenever $m,n$ are coprime.

For quadratic fields the possibilities are particularly simple. If $p$ splits as #box[$(p)=P Q$], an ideal of norm $p^e$ is $P^j Q^(e-j)$ with $0<=j<=e$. If $p$ ramifies there is only one prime of norm $p$. If $p$ stays inert there is only one prime of norm $p^2$.

#plate[
  #table(columns:4,align:center,
    [Behavior], [$a_K (p)$], [$a_K (p^2)$], [$a_K (p^e)$],
    [Split], [2],[3],[$e+1$],
    [Ramified], [1],[1],[1],
    [Inert], [0],[1],[1 if $e$ even, 0 if odd])
][Each entry is a count of ideals. A split rational prime gives two choices of ideal even when neither is principal.]

#worked[The Gaussian integers through ten][
  Here 2 ramifies, 3 and 7 stay inert, and 5 splits. The counts for $m=1,dots,10$ are

  $ 1,1,0,1,2,0,0,1,1,2. $

  There are nine in all. Norm 9 gives only $(3)$. For norm 10 multiply $(1+i)$ by either prime above 5.
]

== A series that records the counts

For real $s>1$ define the *Dedekind zeta function* on this interval by

$ zeta_K (s)=sum_(m>=1) frac(a_K (m),m^s)
  = sum_I frac(1,cal(N)(I)^s), $

summing over nonzero integral ideals. We must justify convergence. For finitely many prime ideals the product of their geometric sums lists exactly the ideals supported on those primes by unique factorization. All terms are nonnegative.

For each rational prime $p$ there are at most $n=[K:QQ]$ prime ideals above it, each with norm at least $p$. Thus for primes through $B$,

$ product_(P " above " p<=B) 1/(1-cal(N)(P)^(-s))
  <= product_(p<=B) 1/(1-p^(-s))^n <= zeta(s)^n. $

Here $zeta(s)=sum_(m>=1) m^(-s)$ converges. The integers from $2^k$ through $2^(k+1)-1$ contribute at most $2^(k(1-s))$, and these bounds form a convergent geometric series. The last product inequality follows from ordinary unique factorization, since restricting prime factors can only decrease that series.

The ideal products increase with $B$ and their expansions eventually include every finite list of ideals. Hence their limit equals the convergent sum $zeta_K (s)$. We have proved the Euler product

$ zeta_K (s)=product_P (1-cal(N)(P)^(-s))^(-1). $

For a split, inert or ramified prime in a quadratic field the whole factor at $p$ is, respectively,

$ 1/(1-p^(-s))^2, quad 1/(1-p^(-2s)), quad 1/(1-p^(-s)). $

Expanding each geometric expression recovers the local counts on the first page.

== Count in one ideal class

Now restrict to an imaginary quadratic field. Let $w_K$ be the number of units, equal to 2 except in the two fields with extra rotations. Choose an integral ideal $I$ representing the inverse of a fixed class $C$. Every integral ideal $J$ in $C$ has $I J=(alpha)$ and $alpha in I$. Conversely any $0!=alpha in I$ gives an integral ideal $J=(alpha)I^(-1)$ of class $C$.

The condition $cal(N)(J)<=X$ becomes $abs(alpha)^2<=X cal(N)(I)$. Each ideal arises exactly $w_K$ times from lattice points, because two generators of the same principal ideal differ by a unit and a nonzero generator has $w_K$ distinct associates. Thus our count equals the number of nonzero points in a disk of radius $r=sqrt(X cal(N)(I))$ in the lattice $I$, divided by $w_K$.

#plate[
  #let grid=lattice((1,0),(0,1),4,4).filter(p=>p.first()*p.first()+p.last()*p.last()<=10)
  #chart(-4.1,4.1,-4.1,4.1,unit:19pt,
    panels:grid.map(p=>(wash,((p.first()-.5,p.last()-.5),(p.first()+.5,p.last()-.5),(p.first()+.5,p.last()+.5),(p.first()-.5,p.last()+.5)))),
    circles: ((0,0,calc.sqrt(10),accent),(0,0,calc.sqrt(10)+calc.sqrt(.5),muted),(0,0,calc.sqrt(10)-calc.sqrt(.5),muted)),
    points: ((ink,1.9pt,grid),(rust,2.45pt,((0,0),))))
][For $ZZ[i]$ the shaded cells are unit squares centered on 37 lattice points of norm at most 10. Remove the origin and divide by four units to recover the nine ideals.]

== Estimate the boundary error

Take a fixed half-open fundamental parallelogram centered at each lattice point. Its area is $A=(cal(N)(I)sqrt(abs(Delta_K)))/2$. Let $D$ bound the distance from the center to any point in this cell. The union of the cells whose centers lie in the disk of radius $r$ lies in the disk of radius $r+D$. It also covers the disk of radius $r-D$ for $r>=D$, by considering the center of the cell containing each point.

If $L(r)$ counts lattice points including zero, these two inclusions give

$ pi(r-D)^2 <= A L(r) <= pi(r+D)^2. $

The discrepancy from $pi r^2$ is bounded by $2pi D r+pi D^2$. We write $O(r)$ for a quantity bounded in absolute value by a constant times $r$ for all sufficiently large $r$. Thus $L(r)=(pi r^2)/A+O(r)$. Subtract 1 for the origin and divide by $w_K$. The main term for class $C$ simplifies to

$ (pi X cal(N)(I))/(w_K A)
  = (2pi)/(w_K sqrt(abs(Delta_K))) X. $

The choice of $I$ cancels out. There are only $h_K$ classes, each with error $O(sqrt(X))$ for its fixed lattice. Adding them proves the following count.

#pagebreak(weak: true)
#idea[An average that sees the class number][
  For an imaginary quadratic field,

  $ sum_(m<=X) a_K (m) =
    (2pi h_K)/(w_K sqrt(abs(Delta_K))) X + O(sqrt(X)). $

  The proportion of ideals of norm at most $X$ in each class therefore tends to $1/h_K$.
]

#worked[Compare two fields][
  For $QQ(i)$, the leading coefficient is $(2pi)/(4sqrt(4))=pi/4$. For $QQ(sqrt(-5))$, it is $(4pi)/(2sqrt(20))=pi/sqrt(5)$. The second field has fewer units and two ideal classes. Both facts affect the average number of ideals of each norm.
]

#practice[
+ In $ZZ[i]$, find the number of ideals of norms 25, 45, 75 and 100. How many elements have each of these norms?
+ In an arbitrary quadratic field, use prime ideal choices to show $a_K (m)$ never exceeds the number of positive divisors of $m$.
+ For $QQ(sqrt(-5))$ expand the Euler factors at 2, 3 and 11 through terms corresponding to their squared primes. What is $a_K (66)$?
+ Prove the local identity $a_K (p^e)=1+chi(p)+dots+chi(p)^e$ for $e>=1$, where $chi(p)$ is 1 for split, $-1$ for inert and 0 for ramified primes.
+ Use the disk estimate to bound the error in counting ideals of $ZZ[i]$ of norm at most $X>=1$ by an explicit expression. Take centered unit squares.
+ Write $A(m)=sum_(j<=m) a_K (j)$ and $A(0)=0$. For real $s>1$, prove $zeta_K (s)=sum_(m>=1) A(m)(m^(-s)-(m+1)^(-s))$ in an imaginary quadratic field. First prove a finite identity. Why does the endpoint term vanish?
][
+ In order the counts are 3 from $5^2$, 2 from $3^2 times 5$, zero from $3 times 5^2$, and 3 from $2^2 times 5^2$. Every ideal is principal and has four generators. The element counts are 12, 8, 0 and 12.
+ On prime powers the table bounds the count by $e+1$, the number of positive divisors of $p^e$. Both counts multiply independently across distinct primes, proving the inequality.
+ With $t=p^(-s)$, the factors begin $1+t+t^2$ for 2, $1+2t+3t^2$ for 3 and $1+t^2$ for 11. Since 11 is inert and occurs to the first power, $a_K (66)=0$.
+ At a split prime the right side is $e+1$. At an inert prime the alternating sum is 1 for even $e$ and 0 for odd $e$. At a ramified prime every term after the initial 1 vanishes.
+ We have $D=sqrt(2)/2$, $A=1$ and $r=sqrt(X)$. The lattice point error is at most $pi sqrt(2X)+pi/2$. After removing the origin and dividing by 4, the difference from $(pi X)/4$ is at most $(pi sqrt(2X)+pi/2+1)/4$.
+ Substitute $a_K (m)=A(m)-A(m-1)$ in the sum through $M$ and shift the second index. We obtain $sum_(m=1)^(M-1) A(m)(m^(-s)-(m+1)^(-s))+A(M)M^(-s)$. Since $A(M)=O(M)$, the endpoint is $O(M^(1-s))$ and tends to zero.
]

= Two different lengths for eight

In the ring of integers of $QQ(sqrt(-5))$ the prime ideals above 2 and 3 explained two factorizations of 6 of the same length. Can replacing the field change even the number of irreducible factors? Investigate

$ K=QQ(sqrt(-23)), quad omega=(1+sqrt(-23))/2. $

Our goal is to determine the entire ideal class group, identify the irreducible factors of 8 and count how its factorizations differ. Before reading on, try to find two nonrational elements whose product is 8.

== Build a short list of ideals

Since $-23 equiv 1 thin (mod 4)$, the full ring is $R=ZZ[omega]$, with discriminant $-23$. We have

$ omega^2-omega+6=0, quad overline(omega)=1-omega, $
$ N(a+b omega)=a^2+a b+6b^2=(a+b/2)^2+(23b^2)/4. $

The last form gives a lower bound of $23/4$ if $b!=0$. Hence no element has norm 2 or 3. An element of norm 4 must be $plus.minus 2$. In particular, the only principal ideal of norm 4 is $(2)$.

The imaginary quadratic bound gives

$ 3< (2sqrt(23))/pi <4. $

Every class therefore has a representative of norm 1, 2 or 3. Norm 1 contributes just $R$. Ideals of norms 2 and 3 are prime. To find them reduce the polynomial $X^2-X+6$ modulo those primes. In both cases the reduction is $X(X-1)$, with distinct roots. Thus 2 and 3 both split.

#plate[
  #table(columns:3,align:center,
    [Norm], [Root 0], [Root 1],
    [2], [$P=(2,omega)$], [$P'=(2,1-omega)$],
    [3], [$Q=(3,omega)$], [$Q'=(3,1-omega)$])
][These are all the nontrivial candidates needed to represent the classes. Each column fixes the value of $omega$ in a residue field.]

== Identify repeated classes

The element $omega$ belongs to $P$ and $Q$. Since $N(omega)=6$, its ideal has exactly these factors. Conjugation gives the other column. Together with the prime decompositions we have

$ (omega)=P Q, quad (1-omega)=P' Q', $
$ (2)=P P', quad (3)=Q Q'. $

Consequently $[Q]=[P]^(-1)=[P']$ and $[Q']=[P]$. The list of possible classes is now $[R],[P],[P']$.

#worked[Why the last two classes are distinct][
  Neither is principal because norm 2 is impossible. If $[P]=[P']$ then $[P]^2=[R]$, making $P^2$ principal of norm 4. But the only such principal ideal is #box[$(2)=P P'$]. Cancellation would give $P=P'$, contradicting the two different roots modulo 2.
]

Thus there are exactly three classes. Writing $g=[P]$, the classes are $1,g,g^2$ with $g^3=1$ and $[P']=g^2$. The symbol 1 here denotes the identity class.

#plate[
  #let pts=((0,2.75),(-1.65,0),(1.65,0))
  #chart(-2.15,2.15,-.5,3.23,unit:36pt,axes:false,
    paths:((accent,(pts.at(0),pts.at(1),pts.at(2),pts.at(0))),
      (accent,((-.85,1.55),(-.855,1.325),(-.65,1.43))),
      (accent,((-.11,.11),(.12,0),(-.11,-.11))),
      (accent,((.85,1.2),(.795,1.425),(1.03,1.36)))) ,
    points:((rust,3.7pt,pts),),
    notes:((0,3.13,[$1$]),(-1.65,-.4,[$g$]),(1.65,-.4,[$g^2$]),(-1.28,1.65,[$times g$]),(0,.27,[$times g$]),(1.26,1.65,[$times g$])))
][Start at 1 and move to the lower left. Multiplication by $[P]$ moves one step around the triangle. Multiplication by $[P']$ moves one step in the reverse direction.]

== Turn ideal products back into elements

A generator of $P^3$ must have norm 8. For $a^2+a b+6b^2=8$ the completed square forces $abs(b)<=1$. The choice $b=0$ fails. For $b=1$, solve $a^2+a-2=0$ to get $a=1,-2$. The choice $b=-1$ gives the negatives of these two elements. Up to the two units, there are exactly two candidates,

$ 1+omega, quad 2-omega. $

Reduce each modulo $P$ and $P'$. At $omega=0$ modulo 2, the second element vanishes and the first does not. At $omega=1$ their roles reverse. The norm 8 has no odd prime factor, so

$ (2-omega)=P^3, quad (1+omega)=(P')^3. $

Both generators are irreducible since three copies of their class are needed to reach the identity. The element 2 is also irreducible because $P P'$ is a minimal product with identity class. We have arrived at

$ 8=2 dot 2 dot 2=(1+omega)(2-omega). $

The last equality holds exactly since the two factors are conjugate and have norm 8. These are factorizations of lengths three and two.

== Prove that the list is complete

The prime ideal factors of $(8)$ are three copies each of $P$ and $P'$. An irreducible factor corresponds to a minimal group whose classes multiply to 1. If it uses both primes, one copy of each already suffices, so it must be $P P'$. If it uses just one prime, it must be a triple. Removing one mixed pair leaves two copies of each, which can only be grouped into more mixed pairs. Removing a triple forces the other triple. Thus the two displayed factorizations exhaust the possibilities up to order and units.

#idea[What the ideal class group explains][
  Ideal factorization fixes the multiplicities of the primes. A factorization of an element partitions that fixed list into minimal groups with principal product. The arithmetic of the classes decides which partitions are possible.
]

== Check the answer through a counting problem

For the same field, the mean number of ideals per norm is governed by

$ frac(2pi h_K,w_K sqrt(abs(Delta_K)))=frac(3pi,sqrt(23)), $

since $h_K=3$ and $w_K=2$. Among ideals of norm at most a growing $X$, the principal proportion tends to $1/3$. At a *single* norm the behavior can be quite different.

#pagebreak(weak: true)
#worked[All ideals of norm 8][
  Splitting of 2 gives four ideals $P^j (P')^(3-j)$ for $j=0,1,2,3$. A product is principal precisely when $g^(j+2(3-j))=1$, which occurs for $j=0,3$. Thus exactly two of the four are principal. Each has two generators, in agreement with the four elements of norm 8 found above.

  The principal ideal $(8)$ itself has norm 64. Keeping the integer 8, its element norm and the norms of the individual ideal factors separate is essential in this count.
]

#practice[
+ Recover the primes above 2 and 3 from the reductions of $X^2-X+6$. Check explicitly that $(2,omega)$ and $(2,1-omega)$ are distinct even though the characteristic is two.
+ Factor the ideals of $1+2omega$ and $3-2omega$. Prove that 27 also has irreducible factorizations of lengths two and three.
+ How many ideals have norm 64? Which of these are principal, and how many elements of $R$ have norm 64?
+ Prove that $13$ splits but neither prime above it is principal. Recover one of them from $4+omega$. What binary quadratic form represents 13 on $P$ after division by $cal(N)(P)$?
+ Show that $59$ is the norm of $5+2omega$. Explain why its two prime ideals are principal, and find a root of $X^2-X+6$ modulo 59 from the given element.
+ For each positive integer $k$, classify the possible lengths of the irreducible factorizations of the element $2^k$. Describe a factorization of each length and prove that no other length occurs.
][
+ The reduction at each prime is $X(X-1)$, giving $P,P'$ over 2 and $Q,Q'$ over 3. At the first root modulo 2 the class of $omega$ is zero, while at the second it is 1. Thus $omega in P$ but $omega in.not P'$. The same check distinguishes the primes above 3.
+ Both norms are 27. The element $1+2omega$ vanishes only at the root 1 modulo 3, so $(1+2omega)=(Q')^3$. The conjugate $3-2omega$ gives $Q^3$. The ideals $Q,Q'$ have inverse classes of order three. Thus the two triples and the pair $Q Q'$ are minimal. We get $27=(1+2omega)(3-2omega)=3 dot 3 dot 3$ with irreducible factors.
+ The seven ideals are $P^j (P')^(6-j)$ for $0<=j<=6$. Their classes are $g^(12-j)$, so $j=0,3,6$ give the three principal ideals. Each has two generators, giving six elements of norm 64.
+ We have $N(4+omega)=26$. A prime ideal of norm 13 divides $(4+omega)$ because the exponent of 13 in 26 is one. Since $13$ does not divide the discriminant, it splits. Reduction at 2 gives $P$ alone, so $J=(4+omega)P^(-1)$ has norm 13 and class $g^(-1)$. In fact $J=(13,omega-9)$ by reducing $4+omega$ modulo 13. The other prime has the inverse class. On $P$, $N(2x+y omega)/2=2x^2+x y+3y^2$, which gives 13 at $(2,1)$.
+ The norm is $25+10+24=59$. Its principal ideal is prime of norm 59. The other prime above 59 is generated by the conjugate since the product is $(59)$ and 59 is unramified. Solving $5+2omega equiv 0$ gives $omega equiv 27 thin (mod 59)$, and #box[$27^2-27+6=708=12 times 59$].
+ We must group $k$ copies each of $P$ and $P'$ into mixed pairs and pure triples. The two kinds of triples must occur equally often, say $j$ times each, leaving $k-3j$ mixed pairs. The length is $2j+k-3j=k-j$ for every $0<=j<=floor(k/3)$. Use $2^(k-3j)(1+omega)^j (2-omega)^j$ and expand the powers into factors. The minimal class products allow no other grouping.
]
