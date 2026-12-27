#import "../press.typ": *
#show: course.with("riemann-hypothesis", 20, 25, [Why should the real parts of complex zeros govern the size of the error in a count of primes?])
#start[You know unique prime factorization, real analysis through uniform convergence and improper integrals, and complex analysis through Cauchy's formula and the residue theorem.][You will prove the prime number theorem, locate the nontrivial zeros in a strip, and prove two arithmetic statements equivalent to the Riemann hypothesis.]

#let Re=math.op("Re")
#let Im=math.op("Im")
#let Li=math.op("Li")
#let plot(xmin,xmax,ymin,ymax,xunit:25pt,yunit:none,axes:true,bands:(),paths:(),points:(),circles:(),labels:())={
  let yu=if yunit==none {xunit} else {yunit}
  let X(x)=24pt + (x - xmin)*xunit
  let Y(y)=16pt + (ymax - y)*yu
  let pos(p)=(X(p.at(0)),Y(p.at(1)))
  box(width:X(xmax)+24pt,height:Y(ymin)+16pt)[
    #for (shade,poly) in bands {
      place(top+left,polygon(..poly.map(pos),fill:shade))
    }
    #if axes {
      place(top+left,line(start:(X(xmin)-4pt,Y(0)),end:(X(xmax)+4pt,Y(0)),stroke:.6pt+muted))
      place(top+left,line(start:(X(0),Y(ymin)+4pt),end:(X(0),Y(ymax)-4pt),stroke:.6pt+muted))
    }
    #for (x,y,r,shade) in circles {
      place(top+left,dx:X(x - r),dy:Y(y+r),circle(radius:r*xunit,stroke:1pt+shade))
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
    #for (x,y,t) in labels {
      place(top+left,dx:X(x)-35pt,dy:Y(y)-6pt,
        box(width:70pt,height:12pt,align(center+horizon,text(size:10pt,t))))
    }
  ]
}
#let arc(x,y,r,u,v,samples:100)=range(samples+1).map(j=>{
  let t=u+(v - u)*j/samples
  (x+r*calc.cos(t),y+r*calc.sin(t))
})

= What is the error in a prime count?

Write down the primes through 16. Next find the least positive integer divisible by every integer from 1 through 16. Which entries on your list contribute more than one copy to that least common multiple?

There are six primes, $2,3,5,7,11,13$. To be divisible by every number through 16 we need the largest power of each prime in the range. Thus the least common multiple is

$ 2^4 dot 3^2 dot 5 dot 7 dot 11 dot 13=720720. $

Taking its natural logarithm turns the product into a sum. The prime 2 now contributes $ln 2$ at each of $2,4,8,16$, while 3 contributes $ln 3$ at 3 and 9. Each of the larger primes contributes once.

== Three counting functions

For real $x>=1$ define $pi(x)$ as the number of primes at most $x$. Write

$ theta(x)=sum_(p<=x) ln p, quad psi(x)=sum_(p^k<=x) ln p, $

where $p$ ranges over primes and the second sum uses all positive integer exponents $k$. The two weighted counts are called Chebyshev functions. Throughout, $ln$ is the natural logarithm. The letter $pi$ without an argument denotes the circle constant.

#plate[
  #table(columns:4,align:center,
    [$x$], [$pi(x)$], [$theta(x)$], [$psi(x)$],
    [5],[3],[$ln 30$],[$ln 60$],
    [8],[4],[$ln 210$],[$ln 840$],
    [10],[4],[$ln 210$],[$ln 2520$],
    [16],[6],[$ln 30030$],[$ln 720720$])
][Moving from 8 to 10 adds the prime power 9 and no prime. Only the last column changes.]

The weight at a single integer is the *von Mangoldt function*,

$ Lambda(n)=cases(ln p & "if" n=p^k " for a prime " p " and " k>=1,0 & "otherwise"). $

In particular $Lambda(1)=0$ and $Lambda(12)=0$, while $Lambda(8)=ln 2$. The logarithm of the least common multiple through $floor(x)$ is exactly $psi(x)=sum_(n<=x) Lambda(n)$.

#plate[
  #let jumps=((2,2),(3,3),(4,2),(5,5),(7,7),(8,2),(9,3),(11,11),(13,13),(16,2),(17,17),(19,19),(23,23),(25,5),(27,3),(29,29),(31,31),(32,2))
  #let levels=((0,0),)
  #let dots=()
  #let y=0
  #for (q,p) in jumps {
    levels.push((q,y))
    y+=calc.ln(p)
    levels.push((q,y))
    dots.push((q,y))
  }
  #levels.push((33,y))
  #plot(0,33,0,34,xunit:8.1pt,yunit:5.1pt,
    paths:((rust,((0,0),(33,33))),(accent,levels)),
    points:((accent,1.7pt,dots),),
    labels:((8,-1.9,[8]),(16,-1.9,[16]),(24,-1.9,[24]),(32,-1.9,[32]),(-1.75,8,[8]),(-1.75,16,[16]),(-1.75,24,[24]),(-1.75,32,[32]),(23.8,30,[$y=x$]),(30.1,20.3,[$psi(x)$])))
][The step function includes the jump at each prime power. Vertical segments show the jumps. The straight line is a proposed main term.]

Why use logarithmic weights? For every positive integer $m$,

$ sum_(d divides m) Lambda(d)=ln m. $

Indeed, a prime occurring $j$ times contributes through its first $j$ powers. The sum is exactly the logarithm of the prime factorization. This identity lets us study a count involving primes using *all* integers.

== Main terms and errors

Define $E(x)=psi(x)-x$. One central theorem we will prove is the prime number theorem in the form

$ psi(x) tilde.op x, quad "meaning" quad lim_(x arrow.r infinity) frac(psi(x),x)=1. $

Equivalently $E(x)/x$ tends to zero, written $E(x)=o(x)$. This alone permits a wide range of error sizes. For example $x/(ln x)$ and $sqrt(x)$ are both $o(x)$, yet their ratio $sqrt(x)/(ln x)$ tends to infinity.

We write $f(x)=O(g(x))$ for a positive function $g$ if $abs(f(x))<=C g(x)$ for some constant $C$ and all sufficiently large $x$. A subscript on $O$ records permitted dependence of the constants, including the threshold beyond which the bound holds.

#pagebreak(weak: true)
#idea[A stronger error statement][
  For every real $epsilon>0$,

  $ psi(x)=x+O_epsilon (x^(1/2+epsilon)). $

  The quantifier means a separate bound for each fixed $epsilon$. Constants may deteriorate as $epsilon$ approaches zero.
]

This is the arithmetic statement we will prove *equivalent* to the Riemann hypothesis. The prime number theorem will have its own proof, independent of that hypothesis.

#worked[How strong is the quantifier?][
  The function $sqrt(x)(ln x)^2$ meets the error condition since $(ln x)^2/x^epsilon$ tends to zero for any fixed $epsilon>0$. It exceeds every constant multiple of $sqrt(x)$ eventually. Hence substituting $epsilon=0$ would change the claim.

  The function $x^0.51$ meets a bound with $epsilon=0.02$ but fails it for $epsilon=0.005$. A single successful exponent above one half gives less information than the full statement.
]

== A function of a complex variable

Let $s=sigma+i t$ with $sigma,t$ real. For $n>=1$ define $n^(-s)=exp(-s ln n)$ using the real logarithm of $n$. In the half-plane $sigma>1$ put

$ zeta(s)=sum_(n=1)^infinity n^(-s). $

This series defines a holomorphic function there. We will extend it to a meromorphic function on $CC$ with a single pole at $s=1$. The continuation agrees with the series on its original half-plane and is unique by the identity theorem.

#idea[The Riemann hypothesis, abbreviated RH][
  Every zero $rho$ of the continued function $zeta$ in the strip $0<Re rho<1$ satisfies #box[$Re rho=1/2$].

  RH remains an #link("https://www.claymath.org/millennium/riemann-hypothesis/", text(fill:accent)[open problem]). Proving either of our equivalent error estimates unconditionally would settle it.
]

We will justify why exactly these zeros are called nontrivial, why the line #box[$Re s=1/2$] is a symmetry line, and why a zero $rho$ gives rise to a term involving $x^rho$ in a count of prime powers. Its magnitude $abs(x^rho)=x^(Re rho)$ is our first hint of a connection with the exponent in the error statement.

#plate[
  #plot(-.48,1.9,-1.12,1.12,xunit:109pt,yunit:51pt,
    bands: ((wash,((0,-1.12),(1,-1.12),(1,1.12),(0,1.12))),),
    paths: ((muted,((1,-1.12),(1,1.12))),(accent,((.5,-1.12),(.5,1.12)))),
    points: ((rust,3pt,((1,0),)),),
    labels: ((-.1,1.18,[$i t$]),(1.92,-.16,[$sigma$]),(-.09,-.19,[0]),(.397,-.22,[$1/2$]),(.92,-.19,[1]),(1.42,.68,[Series]),(.5,1.32,[Critical line]),(1.25,-.25,[Pole])))
][The original series converges absolutely in the region to the right of 1. The hypothesis concerns the shaded open strip. The pole is on its boundary.]

#practice[
+ Find $Lambda(n)$ for each integer from 17 through 25 and calculate $psi(25)-psi(16)$ exactly.
+ Use the prime factorization of 72 to verify $sum_(d divides 72)Lambda(d)=ln 72$. Explain why the same divisor sum gives zero at 1.
+ Prove $psi(x)=sum_(k>=1) theta(x^(1/k))$ for $x>=1$. How many terms can be nonzero?
+ Which of $sqrt(x) ln x$, $x^(3/5)$ and $x/(ln x)^2$ are $o(x)$? Which satisfy an $O_epsilon (x^(1/2+epsilon))$ bound for every $epsilon>0$?
+ Suppose $rho=beta+i gamma$ with $gamma!=0$. Write $x^rho+x^(overline(rho))$ as a real expression. At which values of $ln x$ does the oscillating factor attain its maximum?
+ A proof establishes the displayed bound on $E(x)$ for $epsilon=1/n$ for every positive integer $n$. Is that sufficient for the statement for all real $epsilon>0$?
][
+ The nonzero entries are $Lambda(17)=ln 17$, $Lambda(19)=ln 19$, $Lambda(23)=ln 23$ and $Lambda(25)=ln 5$. All others vanish. The difference is $ln(17 dot 19 dot 23 dot 5)$.
+ Since $72=2^3 dot 3^2$, the contributing divisors are $2,4,8,3,9$. Their weights add to $3ln 2+2ln 3=ln 72$. At 1 the only divisor is 1, with weight zero.
+ Fixing the exponent $k$ leaves exactly the primes $p<=x^(1/k)$. Sum their logarithms to get the claimed expression. Necessarily $2^k<=x$, so at most $floor(frac(ln x,ln 2))$ terms are nonzero.
+ All three are $o(x)$ by division by $x$. Only the first satisfies the stronger bound for every $epsilon$. For the other two, taking $epsilon=1/20$ leaves ratios $x^(1/20)$ and $x^(9/20)/(ln x)^2$, both unbounded.
+ Expanding the exponentials gives $2x^beta cos(gamma ln x)$. The cosine is 1 when $gamma ln x=2pi k$, so $ln x=(2pi k)/gamma$ with integer $k$.
+ Yes. Given $epsilon>0$, choose $n$ with $1/n<=epsilon$. Then $x^(1/2+1/n)<=x^(1/2+epsilon)$ for $x>=1$. The constants for this $n$ supply an allowed choice for the given $epsilon$.
]

= Read a Dirichlet series

On the vertical line $s=2+i t$ the first few terms of $zeta$ are

$ 1+frac(exp(-i t ln 2),4)+frac(exp(-i t ln 3),9)+frac(exp(-i t ln 4),16)+dots $

Each term has a fixed length and rotates at its own rate. What justifies treating the entire sum as a holomorphic function, multiplying it by a second series or differentiating it?

== Absolute convergence on a half-plane

A *Dirichlet series* is a sum $F(s)=sum_(n>=1) a_n n^(-s)$ with fixed complex coefficients. For $s=sigma+i t$,

$ abs(a_n n^(-s))=abs(a_n)n^(-sigma). $

Thus absolute convergence depends only on $sigma$. If the sum of magnitudes converges on $sigma=c$, it gives a uniform majorant on every point of $sigma>=c$.

#worked[The series defining $zeta$][
  With all coefficients 1, the majorant is $sum n^(-c)$. For $c>1$ and integer $N>=1$, compare a decreasing function with rectangles to find

  $ sum_(n>N) n^(-c) <= integral_N^infinity x^(-c) dif x = frac(N^(1-c),c-1). $

  Every compact subset of $Re s>1$ lies in some $Re s>=c>1$. Therefore the defining series converges uniformly on compact sets to a holomorphic function. At any point with $sigma<=1$, the magnitudes dominate $1/n$, so absolute convergence fails.
]

At $s=2+i t$, stopping at $N=100$ leaves an error of magnitude at most $1/100$ for every real $t$. At $s=1.1+i t$, the same estimate only promises $10 dot 100^(-0.1)$, larger than 6. A single truncation rule can behave very differently on neighboring lines.

== Uniformity and differentiation

On $sigma>=1+delta$ with fixed $delta>0$, the formal derivative series has a majorant

$ sum_(n>=1) frac(ln n,n^(1+delta)). $

For large $n$, $ln n<=n^(delta/2)$, so this converges by comparison. The same argument works with any fixed nonnegative integer power of $ln n$. Locally uniform convergence permits differentiation, giving

$ zeta^((k))(s)=sum_(n>=1)(-ln n)^k n^(-s), quad k>=1. $

One way to justify this step is to choose a small circle and a point strictly inside it. Apply Cauchy's derivative formula to each finite sum. Uniform convergence on the circle passes the limit through the integral, giving the derivative of the limit.

#idea[Basic estimates][
  On $sigma>=1+delta$, both $zeta$ and each of its fixed-order derivatives are bounded by constants depending only on $delta$ and the order. For $sigma>1$,

  $ abs(zeta(s))<=zeta(sigma), quad zeta(overline(s))=overline(zeta(s)). $

  The second identity follows term by term from the real coefficients.
]

== Multiply by collecting equal products

If $F(s)=sum a_m m^(-s)$ and $G(s)=sum b_n n^(-s)$ converge absolutely at $s$, the double sum for their product converges absolutely. Since $m^(-s)n^(-s)=(m n)^(-s)$ we may collect terms with equal $m n$ to get

$ F(s)G(s)=sum_(k>=1) c_k k^(-s), quad
  c_k=sum_(d divides k) a_d b_(k/d). $

The coefficient sequence $c$ is the *Dirichlet convolution* of $a$ and $b$. For $zeta(s)^2$ its $k$th coefficient counts ordered factorizations $d dot (k/d)$ into positive integers. Hence that coefficient is the number of positive divisors of $k$.

#plate[
  #table(columns:7,align:center,
    [$d$],[1],[2],[3],[4],[6],[12],
    [$12/d$],[12],[6],[4],[3],[2],[1],
    [Contribution to $zeta^2$],[1],[1],[1],[1],[1],[1],
    [Contribution from $mu(d)$],[1],[$-1$],[$-1$],[0],[1],[0])
][The coefficient of $12^(-s)$ in $zeta(s)^2$ is six. The bottom row anticipates a different series whose product with $zeta$ has coefficient zero at 12.]

== Find the reciprocal one coefficient at a time

Define the Möbius function $mu(1)=1$, set $mu(n)=0$ if a prime square divides $n$, and otherwise set $mu(n)=(-1)^r$ if $n$ is a product of $r$ distinct primes.

#worked[Why the Möbius signs cancel][
  For $k>1$ choose a prime $p$ dividing $k$. Among the squarefree divisors of $k$, match each $d$ missing $p$ with $p d$. Their signs are opposite. Divisors that are not squarefree contribute zero. Therefore

  $ sum_(d divides k) mu(d)=cases(1 & "if" k=1, 0 & "if" k>1). $
]

Since $abs(mu(n))<=1$, its Dirichlet series converges absolutely on $Re s>1$. Multiplying by $zeta$ gives exactly 1 by the cancellation identity. We have simultaneously proved

$ zeta(s)!=0, quad frac(1,zeta(s))=sum_(n>=1) mu(n)n^(-s) quad (Re s>1). $

The argument gives no extension by itself, since absolute convergence was needed to collect coefficients. One long-term goal will be to relate the growth of $sum_(n<=x)mu(n)$ to how far left the reciprocal can be continued without poles.

== Can two different lists give the same series?

Suppose $sum c_n n^(-s)$ converges absolutely at a real $c$ and vanishes for all sufficiently large real $s$. If any coefficient is nonzero, choose the least such $m$ and multiply the equation by $m^s$. Then

$ 0=c_m+sum_(n>m)c_n (m/n)^s. $

For $s>=c$ the tail after $m$ has magnitude bounded by

$ m^c (m/(m+1))^(s-c) sum_(n>m) abs(c_n)n^(-c), $

which tends to zero as $s$ tends to positive infinity. This would force $c_m=0$. Subtracting two absolutely convergent series therefore proves uniqueness of the coefficient sequence.

#pagebreak(weak: true)
== A vertical line in close-up

On the line $sigma=2$, take $t=pi/(ln 2)$. The terms for $n=2$ and $n=4$ point in opposite directions because $t ln 4=2pi$. The term at $n=3$ leaves the real axis because $(ln 3)/(ln 2)$ is not an integer. Let $S_N$ be the sum through $n=N$ at this particular value of $s$.

#plate[
  #let x=1
  #let y=0
  #let steps=((1,0),)
  #for n in range(2,11) {
    let phase=-180deg*calc.ln(n)/calc.ln(2)
    x+=calc.cos(phase)/(n*n)
    y+=calc.sin(phase)/(n*n)
    steps.push((x,y))
  }
  #plot(.70,1.05,-.045,.153,xunit:630pt,axes:false,
    paths: ((rulecolor,((.70,0),(1.05,0))),(accent,steps)),
    points: ((accent,2.0pt,steps),(rust,2.65pt,(steps.last(),))),
    labels: ((1,-.02,[$S_1$]),(.75,-.02,[$S_2$]),(.778,.13,[$S_3$]),(.844,.13,[$S_4$]),(.806,.021,[$S_10$])))
][Each segment adds one term, beginning at $S_1=1$. The picture shows the complex values of the sums, with equal scales in the two directions.]

The tenth partial sum may look close to its neighbors, but a rigorous bound compares the entire remaining tail with $sum_(n>10)1/n^2<=1/10$. The limiting point is inside a disk of radius $1/10$ about $S_10$.

#practice[
+ Give a uniform bound on the error from truncating $zeta(s)$ after 400 terms on $Re s>=3/2$. How many terms would the same bound require for error at most 0.001?
+ Show that $zeta(s)$ tends to 1 uniformly in $t$ as $sigma$ tends to infinity. Use a separate estimate for the $n=2$ term and the tail.
+ Find the coefficient of $18^(-s)$ in $zeta(s)^2$, then in $zeta(s)^3$. In the second case distribute the exponents of 2 and 3 among three ordered factors.
+ Show that $abs(1/zeta(s))<=zeta(sigma)$ for $sigma>1$. Deduce a lower bound on $abs(zeta(2+i t))$ without evaluating $zeta(2)$ exactly.
+ Multiply the Dirichlet series for $-zeta'(s)$ and $1/zeta(s)$. Show that the coefficient at $n$ is $Lambda(n)$. Use the divisor identity from the first lesson.
+ Let $F(s)=sum a_n n^(-s)$ converge absolutely at a real $c$. Show how to recover $a_1$ and then $a_2$ from its values on the positive real axis.
][
+ The tail is bounded by $2/sqrt(400)=0.1$. The estimate $2/sqrt(N)<=0.001$ requires $sqrt(N)>=2000$, or at least four million terms.
+ The magnitude of $zeta(s)-1$ is at most $2^(-sigma)+2^(1-sigma)/(sigma-1)$, using the integral from 2 onward for the terms beginning at 3. Both expressions tend to zero independently of $t$.
+ There are six divisors of $18=2 dot 3^2$. For three factors choose which receives the single 2 in three ways. The two copies of 3 go to one position in three ways or distinct positions in three ways, giving $3 times 6=18$.
+ Bound the Möbius series by the sum of magnitudes. Since $zeta(2)<=1+integral_1^infinity x^(-2) dif x=2$, the modulus of the reciprocal on this line is at most 2, giving $abs(zeta(2+i t))>=1/2$.
+ The coefficient is $sum_(d divides n)mu(d)ln(n/d)$. Expand the logarithm as $sum_(e divides (n/d)) Lambda(e)$. For fixed $e$ the coefficient of $Lambda(e)$ is $sum_(d divides (n/e))mu(d)$, zero unless $e=n$, when it is 1. The result is $Lambda(n)$.
+ Let $s$ tend to positive infinity along the real axis. The tail estimate in the uniqueness proof with $m=1$ gives $a_1=lim F(s)$. With $m=2$ it gives $a_2=lim 2^s (F(s)-a_1)$.
]

= Isolate the prime powers

The series $zeta(s)$ mentions every positive integer once. Unique prime factorization lets us describe the same sum as a product over primes. Differentiating a logarithm of that product will select exactly the prime powers we wish to count.

== Begin with a finite product

For a prime $p$ and $sigma>1$, the geometric series

$ (1-p^(-s))^(-1)=1+p^(-s)+p^(-2s)+dots $

encodes a choice of exponent for $p$. With just the primes 2 and 3 the product expands into a grid.

#plate[
  #table(columns:5,align:center,
    [Product], [1], [$2^(-s)$], [$4^(-s)$], [$8^(-s)$],
    [1], [1], [$2^(-s)$], [$4^(-s)$], [$8^(-s)$],
    [$3^(-s)$], [$3^(-s)$], [$6^(-s)$], [$12^(-s)$], [$24^(-s)$],
    [$9^(-s)$], [$9^(-s)$], [$18^(-s)$], [$36^(-s)$], [$72^(-s)$])
][Each cell is $(2^a 3^b)^(-s)$. Continuing both ways gives all integers whose only possible prime factors are 2 and 3. The term $5^(-s)$ is absent.]

Let $Z_B (s)=product_(p<=B)(1-p^(-s))^(-1)$. Expanding the finitely many absolutely convergent series includes each integer supported on these primes exactly once. Every omitted integer exceeds $B$, although some larger integers are included. Hence

$ abs(zeta(s)-Z_B (s)) <= sum_(n>B)n^(-sigma). $

This tends to zero uniformly for $sigma>=1+delta$, $delta>0$. Thus $zeta(s)$ is the Euler product over all primes in this region. To make sense of a logarithm, we will construct its branch explicitly.

== Which logarithm?

For $abs(z)<1$, integrating the geometric series from zero to $z$ gives the power series $l(z)=sum_(k>=1)z^k/k$ with $l'(z)=1/(1-z)$ and $l(0)=0$. Differentiating $(1-z)exp(l(z))$ shows it is constant, with value 1. Thus $l$ is the holomorphic logarithm of $1/(1-z)$ taking value zero at zero.

#pagebreak(weak: true)
Now sum these logarithms at $z=p^(-s)$ over all primes,

$ L(s)=sum_p sum_(k>=1) frac(p^(-k s),k). $

For $sigma>=1+delta$,

$ sum_p sum_(k>=1) frac(abs(p^(-k s)),k)
  <= sum_p frac(p^(-sigma),1-p^(-sigma))
  <= 2 sum_(n>=2)n^(-1-delta). $

The bound uses $p^(-sigma)<=1/2$. Thus $L$ is holomorphic. Exponentiating the sum through $p<=B$ gives $Z_B (s)$. Passing to the limit gives $exp(L(s))=zeta(s)$, so the Euler product also proves nonvanishing here.

#idea[The branch of $log zeta$ on $Re s>1$][
  Choose $log zeta(s)=L(s)$. It is real for real $s>1$ and tends to zero as $sigma$ tends to infinity. Its real part satisfies

  $ Re L(s)=ln abs(zeta(s))
    =sum_p sum_(k>=1) frac(cos(k t ln p),k p^(k sigma)). $
]

Adding a constant integer multiple of $2pi i$ to $L$ gives another logarithm. The derivative and real part are unaffected. If we later continue a logarithm along a path, its starting value matters for the imaginary part.

== Differentiate once

The derivative of $p^(-k s)/k$ is $-(ln p)p^(-k s)$. The $k$ in the denominator cancels, leaving exactly the weight of a prime power. The differentiated double series converges absolutely and locally uniformly since its absolute sum is at most $sum_(n>=2)(ln n)n^(-sigma)$.

#idea[The logarithmic derivative][
  Put $D(s)=-frac(zeta'(s),zeta(s))$. On $Re s>1$,

  $ D(s)=-L'(s)
    =sum_p sum_(k>=1) frac(ln p,p^(k s))
    =sum_(n>=1) frac(Lambda(n),n^s). $
]

In the series for $L$, the integer 8 contributes $8^(-s)/3$. In $D$ it contributes $(ln 2)8^(-s)$. The integer 12 never appears in either. The coefficients of $D$ agree with those obtained by Möbius convolution in Exercise 5 of Lesson 2.

#pagebreak(weak: true)
#worked[The higher powers][
  For $sigma>=1/2+delta$ the absolute sum for $k>=2$ in $D$ is at most

  $ frac(1,1-2^(-1/2-delta)) sum_(n>=2) frac(ln n,n^(1+2delta)). $

  This follows by summing a geometric tail in $p^(-sigma)$ for each prime. Thus the contribution of higher prime powers alone defines a holomorphic function on $Re s>1/2$.
]

== Why zeros appear when differentiating a logarithm

Suppose $F$ is meromorphic near $rho$ and has a zero of order $m>=1$. Then $F(s)=(s-rho)^m H(s)$ where $H$ is holomorphic and nonzero near $rho$. Direct differentiation gives

$ -frac(F'(s),F(s))=-frac(m,s-rho)-frac(H'(s),H(s)). $

At a pole of order $m$ the sign of the first term reverses. Thus the negative logarithmic derivative records a zero by a simple pole with residue $-m$ and a pole by a simple pole with residue $m$. No logarithm need be single-valued all the way around the zero.

#worked[Signs before any contour shifting][
  Let $F(s)=(s-a)^2/(s-b)$ with $a!=b$. Then $-frac(F',F)=1/(s-b)-2/(s-a)$. Integrating this around a positively oriented circle containing both points gives $2pi i (1-2)=-2pi i$. Ignoring the repeated zero would give the wrong answer.
]

#practice[
+ In the expansion of $Z_5 (s)$, which integers from 10 through 20 occur? Explain why every omitted integer exceeds 5.
+ Compute the coefficients of $16^(-s)$, $25^(-s)$ and $36^(-s)$ in $L$ and in $D$.
+ Bound $abs(L(2+i t))$ uniformly in $t$. Then bound $abs(L(s))$ on $sigma>=1+delta$ using an integral, for fixed $delta>0$.
+ Show that the $k>=2$ part of $L$ stays bounded as real $s$ decreases to 1. Deduce that $sum_p 1/p$ diverges by showing $zeta(s)$ grows without bound.
+ Let $F$ have a zero of order three at $a!=0$. Find the residue there of $-frac(F'(s),F(s))frac(x^s,s)$ for fixed real $x>0$. What changes at a pole of order two?
+ Suppose $log zeta$ can be continued along a loop avoiding zeros and poles of a meromorphic continuation of $zeta$. If the loop winds once counterclockwise around one simple zero and no other zero or pole, how much does the continued value change?
][
+ The included integers are $10,12,15,16,18,20$, with all prime factors among $2,3,5$. An omitted integer has a prime factor above 5 and is at least that large.
+ The first two numbers are $2^4$ and $5^2$, giving coefficients $1/4,1/2$ for $L$ and $ln 2,ln 5$ for $D$. The number 36 has two distinct prime factors, giving zero in both series.
+ We have $abs(L(2+i t))<=2sum_(n>=2)n^(-2)<=2$. In general $2sum_(n>=2)n^(-1-delta)<=2integral_1^infinity x^(-1-delta)dif x=2/delta$.
+ For real $s>1$ the tail is at most $2sum_(n>=2)n^(-2)$ by geometric summation. But $zeta(s)>=integral_1^infinity x^(-s)dif x=1/(s-1)$, so $L(s)=ln zeta(s)$ is unbounded. If $sum_p 1/p$ converged, it would bound the entire first-power contribution for every $s>1$, a contradiction.
+ The factor $x^s/s$ is holomorphic at $a$, so it multiplies the residue by $x^a/a$. The resulting values are $-3x^a/a$ at the triple zero and $2x^a/a$ at a double pole located at $a$.
+ The change equals the integral of $frac(zeta',zeta)$, the derivative of the continued logarithm, around the loop. A simple zero contributes residue 1 to this derivative, giving a change of $2pi i$.
]

= Across the line of convergence

At $s=1/2$ the series of positive terms $sum n^(-1/2)$ diverges. Yet the continuation of $zeta$ at that point is a negative real number. To see how both statements can be true, split a staircase into a straight line and a bounded error.

== An integral for a cumulative count

Let $A(x)=sum_(n<=x)a_n$. Suppose $sigma>0$ and $sum abs(a_n)n^(-sigma)$ converges. For each $n$,

$ n^(-s)=s integral_n^infinity x^(-s-1) dif x. $

Multiply by $a_n$ and add. The sum of the absolute integrals is $(abs(s)/sigma)sum_n abs(a_n)n^(-sigma)$, finite by assumption. Thus summation and integration may be interchanged. At each $x$, the terms with $n<=x$ contribute exactly $A(x)$. We have proved

$ sum_(n>=1) a_n n^(-s)=s integral_1^infinity A(x)x^(-s-1) dif x. $

This is a Mellin integral, in which powers of $x$ take the role of exponentials. It will also work with the von Mangoldt and Möbius functions.

#plate[
  #let staircase=()
  #for j in range(1,7) {
    staircase.push((j,j))
    staircase.push((j+1,j))
  }
  #staircase.push((7,7))
  #plot(0,7.1,0,7.3,xunit:34pt,yunit:17.5pt,
    bands: range(1,7).map(j=>(wash,((j,j),(j+1,j),(j+1,j+1)))),
    paths: ((rust,((0,0),(7,7))),(accent,staircase)),
    points: ((accent,2pt,range(1,8).map(j=>(j,j))),),
    labels: range(1,8).map(j=>(j,-.58,[#j]))+((2.6,4.65,[$x$]),(5.61,3.85,[$floor(x)$])))
][When $a_n=1$, the cumulative count is $floor(x)$. The gap below the diagonal is the fractional part $x-floor(x)$, always in $[0,1)$.]

#pagebreak(weak: true)
== Take out the straight line

Write $r(x)=x-floor(x)$. With $a_n=1$ the integral formula on $sigma>1$ becomes

$ zeta(s) &= s integral_1^infinity (x-r(x))x^(-s-1) dif x \
          &= frac(s,s-1)-s integral_1^infinity r(x)x^(-s-1) dif x. $

The first expression has a problem at the line of absolute convergence. In the second expression we have already integrated the troublesome part. The remaining integral converges absolutely for every $sigma>0$ since $0<=r(x)<1$.

For $Re s>=delta>0$ on a compact set the tail from $N$ onward has magnitude at most $N^(-delta)/delta$ before multiplication by $s$. On a finite integration interval the integrand is entire in $s$ with all its derivatives locally bounded, so each truncated integral is holomorphic. Local uniform convergence proves holomorphy of the remaining integral on the larger half-plane.

#idea[Continuation to the right of zero][
  For $Re s>0$ use

  $ zeta(s)=frac(s,s-1)-s integral_1^infinity r(x)x^(-s-1) dif x. $

  This defines the unique meromorphic continuation there. Its only pole in this region is simple, at $s=1$, with residue 1, because $s/(s-1)=1+1/(s-1)$.
]

The identity theorem connects the two domains. We derived a formula in an overlap, verified that its right side is meromorphic in a larger connected region, and kept that right side as the continuation.

== A zero-free interval and a growth bound

For real $0<s<1$ the term $s/(s-1)$ is negative and the remaining integral is multiplied by $-s$. Thus $zeta(s)<0$. In particular there is no real zero in that interval. On the real ray $s>1$ positivity follows from the original series.

For complex $s$ with $sigma>0$ and $s!=1$, the same formula gives

$ abs(zeta(s)) <= frac(abs(s),abs(s-1)) + frac(abs(s),sigma). $

In a fixed vertical strip $delta<=sigma<=B$ with $delta>0$ and $abs(t)>=2$, this is $O_(delta,B) (1+abs(t))$. Later we will use the resulting upper bound on $ln abs(zeta(s))$ wherever the logarithm is defined.

#pagebreak(weak: true)
#worked[Approximate the continued value at one half][
  Cut off the original sum at an integer $N$. On $sigma>1$ its tail has the integral

  $ s integral_N^infinity (floor(x)-N)x^(-s-1) dif x. $

  Replace $floor(x)$ by $x-r(x)$ and integrate the elementary pieces. The result continues to $sigma>0$ as

  $ zeta(s)=sum_(n=1)^N n^(-s)+frac(N^(1-s),s-1)+R_N (s), $
  $ R_N (s)=-s integral_N^infinity r(x)x^(-s-1) dif x. $

  The error satisfies $abs(R_N (s))<=(abs(s)N^(-sigma))/sigma$. With $s=1/2$ and $N=4$, the finite sum is about 2.78446. The correction is $-4$ and the remainder lies between $-1/2$ and 0. Thus #box[$-1.716 < zeta(1/2) < -1.215$].
]

At this point the original sum has no finite limit. The growing main term $2sqrt(N)$ is subtracted *before* taking a limit, by an identity justified first in a region of convergence.

== What remains at the pole?

Define $H_N=sum_(n=1)^N 1/n$. On each interval $[k,k+1)$ the fractional part is $x-k$. Integrating gives

$ integral_k^(k+1) frac(r(x),x^2) dif x =
   ln((k+1)/k)-1/(k+1). $

Adding for $k=1,dots,N-1$ gives $ln N-H_N+1$. Since the improper integral converges, the sequence $H_N-ln N$ has a limit $gamma_E$, Euler's constant. Subtract the simple pole from our continuation and let $s$ tend to 1. We get

$ lim_(s arrow.r 1) (zeta(s)-1/(s-1))
  = 1-integral_1^infinity frac(r(x),x^2) dif x = gamma_E. $

The function left after removing the pole is holomorphic near 1. Its Taylor expansion gives $zeta(s)=1/(s-1)+gamma_E+O(abs(s-1))$. For a complex approach to a point the $O$ bound uses the modulus of the error in a sufficiently small punctured neighborhood.

#pagebreak(weak: true)
== The role of the simple pole

The Mellin integral for a continuous count $A(x)=x$ would give $s/(s-1)$. A pole with residue 1 is exactly what this linear main term produces. If $A(x)-x$ has a smaller power bound, the difference of the two Mellin integrals can extend farther left.

Reversing this reasoning is subtler. A pole describes an integral average. Recovering a pointwise estimate for a count requires control of oscillations, or an extra condition such as monotonicity. We will examine both routes.

#practice[
+ Use the integral identity for $a_n=Lambda(n)$ to write $D(s)$ as a Mellin integral on $Re s>1$. Supply the convergence justification.
+ Verify the cutoff formula by explicitly integrating $s(x-N)x^(-s-1)$ from $N$ to infinity for $sigma>1$.
+ Give an expression for $zeta(1/2)$ as a limit of finite sums. At which $N$ does the remainder bound first guarantee an error of at most 0.01?
+ For $sigma>=1/3$ and $abs(t)>=2$, prove $abs(zeta(s))<=4abs(s)$. Does this estimate give a comparable bound for the reciprocal?
+ Use the expansion at 1 to prove $D(s)=1/(s-1)-gamma_E+O(abs(s-1))$. Why can the error term be differentiated in this argument?
+ If $A$ is locally integrable on $[1,infinity)$ and $A(x)=O(x^alpha)$ for some $alpha>0$, show that $s integral_1^infinity A(x)x^(-s-1) dif x$ is holomorphic for $Re s>alpha$. When $A$ is a partial sum function, prove that this continues its Dirichlet series.
][
+ Since $0<=Lambda(n)<=ln n$, absolute convergence holds for $sigma>1$. Taking $A(x)=psi(x)$ gives $D(s)=s integral_1^infinity psi(x)x^(-s-1) dif x$ there.
+ We get $(s N^(1-s))/(s-1)-N N^(-s)=N^(1-s)/(s-1)$. The terms at infinity vanish because $sigma>1$.
+ The limit is $lim_(N arrow.r infinity)(sum_(n=1)^N 1/sqrt(n)-2sqrt(N))$. The remainder has magnitude at most $1/sqrt(N)$, so $N=10000$ is the first guaranteed size.
+ We have $abs(s-1)>=2$ and $1/sigma<=3$. The upper bound is at most $(1/2+3)abs(s)<4abs(s)$. Bounding the reciprocal would require a positive lower bound on $abs(zeta(s))$.
+ Put $h=s-1$ and write $zeta(s)=h^(-1)U(h)$ with $U(h)=1+gamma_E h+O(abs(h)^2)$ holomorphic. Then $D(s)=1/h-frac(U'(h),U(h))$. Taylor expansion of the holomorphic $U$ gives $frac(U'(h),U(h))=gamma_E+O(abs(h))$. We are differentiating a convergent Taylor expansion. A size estimate alone would not justify differentiating its error.
+ For $sigma>=alpha+delta$ on any compact set the integrand is bounded for large $x$ by a constant times $x^(-1-delta)$. Uniformly converging tails give holomorphy. If $A(x)=sum_(n<=x)a_n$, then $a_n=A(n)-A(n-1)=O(n^alpha)$ for $n>=2$. Absolute convergence holds for $sigma>alpha+1$. The integral identity there gives the required overlap.
]

= Why the line through one is zero-free

We know that the Euler product precludes zeros on $Re s>1$. A product may be nonzero throughout an open region yet approach zero at its boundary. To control the boundary we need an inequality valid as $sigma$ decreases to 1.

== A positive trigonometric polynomial

Combine three terms so that the potentially negative cosines become a square,

$ 3+4cos u+cos(2u)=2(1+cos u)^2>=0. $

The coefficient 4 will be important. We want a zero at one height to contribute more powers of a small parameter than a pole at another height can remove.

#plate[
  #plot(0,2,0,8.5,xunit:128pt,yunit:15.9pt,
    paths: ((accent,range(161).map(j=>(j/80,2*calc.pow(1+calc.cos(j*2.25deg),2)))),),
    points: ((rust,2.5pt,((1,0),)),),
    labels: ((0,-.67,[0]),(.5,-.67,[$pi/2$]),(1,-.67,[$pi$]),(1.5,-.67,[$(3pi)/2$]),(2,-.67,[$2pi$]),(-.084,8,[8]),(-.084,2,[2]),(1,5.5,[$2(1+cos u)^2$])))
][The curve touches zero at $u=pi$. The inequality holds at every angle, so it can be applied separately to every prime power.]

Recall that for $sigma>1$,

$ ln abs(zeta(sigma+i t))=sum_p sum_(k>=1) frac(cos(k t ln p),k p^(k sigma)). $

The expressions at heights $0,t,2t$ have the same positive denominators. Multiply by 3, 4 and 1 respectively and add. For each $p,k$ the numerator is our square with $u=k t ln p$. Absolute convergence justifies the combination. Thus

$ 3ln zeta(sigma)+4ln abs(zeta(sigma+i t))
  +ln abs(zeta(sigma+2i t))>=0. $

Exponentiation gives a lower bound uniform in the two parameters,

$ zeta(sigma)^3 abs(zeta(sigma+i t))^4 abs(zeta(sigma+2i t)) >= 1. $

== Move to the boundary with a fixed height

Suppose $zeta(1+i t)=0$ for some fixed real $t!=0$. The continuation is holomorphic there, so the zero has a finite order $m>=1$. Put $h=sigma-1>0$ and let $h$ decrease to zero.

#plate[
  #table(columns:3,align:center,
    [Point approached], [Local information], [Bound for the factor],
    [1], [Simple pole], [$zeta(1+h)^3=O(h^(-3))$],
    [$1+i t$], [Zero of order $m$], [$abs(zeta(1+h+i t))^4=O(h^(4m))$],
    [$1+2i t$], [Holomorphic], [$abs(zeta(1+h+2i t))=O(1)$])
][The last factor needs only an upper bound. If it also tends to zero the contradiction is stronger.]

The product is $O(h^(4m-3))$ and tends to zero, contradicting the lower bound of 1. There is therefore no zero at any $1+i t$ with $t!=0$. At $t=0$ we have the simple pole.

#idea[The analytic fact required for the prime number theorem][
  The function

  $ D(s)-frac(1,s-1)=-frac(zeta'(s),zeta(s))-frac(1,s-1) $

  extends holomorphically to an open neighborhood of the closed half-plane $Re s>=1$. At 1 the residues cancel. At all other points of that half-plane $zeta$ is holomorphic and nonzero.
]

The neighborhood can have different widths at different heights. Covering every finite segment of the line gives room to draw short contour detours. Obtaining a single fixed width for the entire infinite line would be a stronger conclusion.

#pagebreak(weak: true)
== A real-variable bound for the count

The next proof also needs $psi(x)=O(x)$. The trivial estimate $Lambda(n)<=ln n$ gives $O(x ln x)$, leaving an extra logarithm. A binomial coefficient supplies the improvement.

For a prime $p$, write $v_p (m)$ for its exponent in a positive integer $m$. In $n!$ count one copy for each multiple of $p$, another for each multiple of $p^2$, and so on. Thus $v_p (n!)=sum_(k>=1)floor(n/p^k)$. Subtracting the denominator exponents in $binom(2n,n)$ gives a sum of terms

$ floor((2n)/p^k)-2 floor(n/p^k). $

Each term is 0 or 1, by writing $n/p^k$ as an integer and a fractional part. In particular every layer with $n<p^k<=2n$ contributes 1. Taking logarithms of the prime factorization gives

$ psi(2n)-psi(n)<=ln binom(2n,n)<=2n ln 2. $

The upper bound holds because $binom(2n,n)$ is one summand in the expansion of $(1+1)^(2n)$.

#worked[Add the estimates][
  Sum at $n=1,2,4,dots,2^(j-1)$. Since $psi(1)=0$,

  $ psi(2^j)<2^(j+1) ln 2. $

  For $x>1$ choose the least power $2^j>=x$. Then $2^j<2x$ and monotonicity gives $psi(x)<4x ln 2$. This bound suffices even though it does not predict the best coefficient of $x$.
]

== Convert to a Laplace transform

Set $f(u)=e^(-u)psi(e^u)-1$ for $u>=0$. The binomial estimate makes $f$ bounded, and it is piecewise continuous on every compact interval. For $Re z>0$ the Laplace transform of $f$ is

$ g(z) &= integral_0^infinity f(u)e^(-z u) dif u \
       &= integral_1^infinity psi(x)x^(-z-2) dif x-1/z \
       &= frac(D(1+z),1+z)-1/z. $

We used $x=e^u$ in the second line. The analytic fact above implies that $g$ extends to an open neighborhood of $Re z>=0$. At zero, specifically, $D(1+z)=1/z-gamma_E+O(abs(z))$, so

$ g(0)=-1-gamma_E. $

This equation refers to the continued value. In the next lesson we will prove that the original improper integral at $z=0$ actually converges to it.

#worked[Why continuation at a single point is insufficient][
  Take instead $f(u)=cos u$. Its Laplace transform on $Re z>0$ is $z/(z^2+1)$, obtained by integrating the two complex exponentials. It continues holomorphically across zero. But $integral_0^T cos u dif u=sin T$ has no limit. The poles at $z=plus.minus i$ prevent continuation across the whole imaginary axis. In our prime-counting application every height on the line matters.
]

#practice[
+ Prove the trigonometric identity and explain why the coefficients $1,2,1$ in place of $3,4,1$ would fail. Test $cos u=-1/2$.
+ Suppose the hypothetical zero at $1+i t$ has order 2 and there is a simple zero at $1+2i t$. What power of $h$ bounds the product?
+ Derive $3D(sigma)+4Re D(sigma+i t)+Re D(sigma+2i t)>=0$ for $sigma>1$ directly from the von Mangoldt series. Use it to give another proof of nonvanishing on the line.
+ Check the binomial inequality at $n=5$. Identify which prime powers contribute to $psi(10)-psi(5)$ and any extra factor in $binom(10,5)$.
+ Show $0<=psi(x)-theta(x)=O(sqrt(x)ln x)$ for $x>=2$ using the binomial estimate.
+ Verify the formula for $g(0)$ by isolating the principal part explicitly. What would happen if one subtracted 2 instead of 1 in the definition of $f$?
][
+ Use $cos(2u)=2cos^2 u-1$. The original expression becomes $2+4cos u+2cos^2 u$. The proposed replacement becomes $2cos u+2cos^2 u$, negative at $cos u=-1/2$.
+ The three bounds contribute exponents $-3,8,1$, giving $O(h^6)$. This again contradicts the lower bound 1.
+ Multiply $Lambda(n)n^(-sigma)$ by the nonnegative expression with $u=t ln n$ and sum. If the orders of zeros at the two heights are $m>=1$ and $r>=0$, where $r=0$ allows a regular nonzero value, multiply by $h=sigma-1$ and take the limit. The result $3-4m-r<0$ contradicts the inequality for $t!=0$.
+ The powers 7, 8 and 9 contribute $ln 7+ln 2+ln 3=ln 42$. The binomial coefficient $252=42 times 6$ has an extra factor 6. This comes from the layers 2 and 3 in addition to the layers above 5.
+ We have $psi(x)-theta(x)=sum_(k>=2)theta(x^(1/k))$. At most $(ln x)/(ln 2)$ terms contribute, each bounded by $psi(sqrt(x))<=4sqrt(x)ln 2$. The result follows.
+ Write $g(z)=(1/z)(1/(1+z)-1)-gamma_E/(1+z)+O(abs(z))$. The first term tends to $-1$, giving the claimed value. Subtracting 2 would introduce a further $-1/z$ and leave a pole.
]

= Prove the prime number theorem

We have proved that $f(u)=e^(-u)psi(e^u)-1$ is bounded and its Laplace transform extends across every point of the imaginary axis. How can these facts on the transform force an asymptotic for $psi$? The key is a special contour weight that vanishes at both ends of a semicircle.

#idea[Newman's Tauberian theorem][
  Suppose $f$ is bounded and piecewise continuous on each compact subinterval of $[0,infinity)$, with a single bound $abs(f)<=M$ everywhere. Suppose

  $ g(z)=integral_0^infinity f(u)e^(-z u) dif u, quad Re z>0, $

  extends holomorphically to an open set containing $Re z>=0$. Then the ordinary improper integral $integral_0^infinity f(u) dif u$ converges and equals $g(0)$.
]

A Tauberian theorem draws information about an original sum or integral from a transform, using an extra hypothesis such as boundedness. We give the proof because the role of the whole boundary becomes visible in it.

== Two contours for two functions

Let $g_T (z)=integral_0^T f(u)e^(-z u) dif u$. It is entire. We want $g_T (0) arrow.r g(0)$. Fix a radius $R>0$. Let $C_+$ be the right semicircle from $-i R$ to $i R$, and $C_-$ the left semicircle returning to $-i R$, both counterclockwise on $abs(z)=R$.

For $g$ we may have very little room to the left of the imaginary axis. Compactness of the segment from $-i R$ to $i R$ supplies a thin closed rectangle to its left in the continuation region. Let $L$ follow the three outer sides from $i R$ back to $-i R$. Choose its width less than $R$.

#plate[
  #plot(-2.55,2.55,-2.25,2.25,xunit:33pt,
    bands: ((wash,((-.67,-2),(-.67,2),(0,2),(0,-2))),),
    paths: ((accent,arc(0,0,2,-90deg,90deg)),(accent,((1.86,-.13),(2,.065),(2.12,-.13))),
      (muted,arc(0,0,2,90deg,270deg)),(muted,((-2.12,.12),(-2,-.075),(-1.86,.12))),
      (rust,((0,2),(-.67,2),(-.67,-2),(0,-2))),(rust,((-.8,-.42),(-.67,-.63),(-.54,-.42)))),
    points:((ink,2.7pt,((0,0),(0,2),(0,-2))),),
    labels: ((.32,2.19,[$i R$]),(.37,-2.18,[$-i R$]),(2.39,.41,[$C_+$]),(-2.35,.41,[$C_-$]),(-.94,.51,[$L$]),(.19,-.24,[0])))
][Use $C_+$ and $L$ for $g$, the full circle for $g_T$. Both contours enclose zero. Only $g_T$ needs to be defined far to the left.]

Use the weight

$ W(z)=frac(e^(T z),z)(1+z^2/R^2), $

whose only pole is simple at zero with residue 1. Write #box[$I_C (F)=frac(1,2pi i)integral_C F(z)W(z) dif z$]. The residue theorem applied to the two contours gives the exact identity

$ g(0)-g_T (0)=I_(C_+) (g-g_T)+I_L (g)-I_(C_-) (g_T). $

== Estimate both circular pieces

Put $sigma=Re z$. On the right arc with $sigma>0$, subtracting the finite integral leaves the tail, so

$ abs((g(z)-g_T (z)) e^(T z)) <=
  M integral_T^infinity e^(-(u-T)sigma) dif u=M/sigma. $

On the left arc with $sigma<0$, use the finite integral instead,

$ abs(g_T (z)e^(T z)) <= M integral_0^T e^((T-u)sigma) dif u
    <= M/abs(sigma). $

Both estimates become large as $sigma$ approaches zero. The contour weight was chosen to cancel this loss. On $abs(z)=R$ we have $z overline(z)=R^2$, hence

$ abs(1+z^2/R^2)=abs(z+overline(z))/R=(2abs(sigma))/R. $

The remaining factor $1/z$ contributes $1/R$ in magnitude. The integrands on both arcs are therefore bounded by $(2M)/R^2$ away from the endpoints, and continuity handles the endpoints. Each semicircle has length $pi R$. Including the factor $1/(2pi)$, each contribution is at most $M/R$.

== Let the detour disappear

On $L$ the factor $g(z)(1+z^2/R^2)/z$ is continuous and bounded for fixed $R$ because the path stays away from zero. Also $abs(e^(T z))<=1$ and it tends to zero except at the two endpoints. Thus $I_L (g) arrow.r 0$ by dominated convergence on a finite path. Alternatively remove short endpoint pieces of arbitrarily small total length and use uniform exponential decay on the rest.

Taking the upper limit for $T arrow.r infinity$ gives

$ limsup_(T arrow.r infinity) abs(g(0)-g_T (0))<=(2M)/R. $

Now $R$ can be arbitrarily large. This proves the theorem. The order of limits allows the width of the detour and the size of $g$ there to depend on $R$.

== An integral average becomes a pointwise limit

Apply the theorem to our $f$ and change variables back with $x=e^u$. The result is the ordinary convergence

$ integral_1^infinity frac(psi(x)-x,x^2) dif x=-1-gamma_E. $

We cannot read off a pointwise limit from convergence of an integral alone. Here $psi$ is nondecreasing. For a fixed $lambda>1$ compare it with $psi(x)$ on either side of $x$. On the right we obtain

$ integral_x^(lambda x) frac(psi(v)-v,v^2) dif v
    >= frac(psi(x),x)(1-1/lambda)-ln lambda. $

The left side tends to zero by convergence of the improper integral. Thus the upper limit of $psi(x)/x$ is at most $(lambda ln lambda)/(lambda-1)$. On the left of $x$ the inequality reverses,

$ integral_(x/lambda)^x frac(psi(v)-v,v^2) dif v
    <= frac(psi(x),x)(lambda-1)-ln lambda. $

So the lower limit is at least $(ln lambda)/(lambda-1)$. As $lambda$ decreases to 1 both bounds approach 1. We have proved $psi(x) tilde.op x$.

== From prime powers to primes

Since $psi(x)-theta(x)=O(sqrt(x)ln x)$, the same limit holds for $theta(x)/x$. To remove the remaining logarithmic weights, take $x>=2$ and observe that for each $p<=x$,

$ frac(1,ln p)=frac(1,ln x)+integral_p^x frac(1,v(ln v)^2)dif v. $

Multiply by $ln p$ and sum. Changing order in a finite sum gives the partial summation formula

$ pi(x)=frac(theta(x),ln x)+integral_2^x frac(theta(v),v(ln v)^2)dif v. $

The bound $theta(v)=O(v)$ controls the integral. For $x>=4$, split it at $sqrt(x)$. The first interval contributes $O(sqrt(x))$, using $ln v>=ln 2$, and the second $O(x/(ln x)^2)$, using #box[$ln v>=(ln x)/2$].

#idea[The prime number theorem][
  We have proved

  $ psi(x) tilde.op x, quad theta(x) tilde.op x, quad pi(x) tilde.op frac(x,ln x). $

  The zero-free line $Re s=1$ was enough for this limiting ratio. A rate of convergence requires more information.
]

#practice[
+ Show that $abs(1+z^2/R^2)=(2abs(Re z))/R$ on the circle also follows from $z=R e^(i phi)$. Why would the factor $1-z^2/R^2$ fail at the endpoints?
+ Recalculate the left-arc bound by evaluating the finite integral exactly. Where do we use $T>=0$?
+ Use the theorem to evaluate $integral_0^infinity e^(-u)cos u dif u$ from the Laplace transform. Which step would fail for $cos u$ alone?
+ Derive the two window inequalities explicitly by integrating $1/v^2$ over each interval. Why do we first hold $lambda>1$ fixed?
+ Suppose $A(x)$ is nondecreasing for $x>=1$ and $integral_1^infinity (A(x)-c x)x^(-2)dif x$ converges for a fixed $c>0$. Prove $A(x) tilde.op c x$.
+ Deduce that for each fixed $delta>0$ there is a prime between $x$ and $(1+delta)x$ for every sufficiently large $x$. Why does this reasoning not give a prime between every pair of consecutive large squares?
][
+ Factor $1+e^(2i phi)=2e^(i phi)cos phi$ and use $Re z=R cos phi$. The minus version takes the value 2 at $z=plus.minus i R$ and does not suppress the factor $1/abs(sigma)$.
+ The integral is $(1-e^(T sigma))/abs(sigma)$ for $sigma<0$. With $T>=0$ the numerator lies between zero and 1, giving the bound after multiplying by $M$.
+ The transform is $(z+1)/((z+1)^2+1)$ with poles only at $-1 plus.minus i$. The theorem gives its value $1/2$ at zero. For $cos u$ alone the poles are on the imaginary axis, preventing the left detour across a segment containing either pole.
+ The integrals of $v^(-2)$ are $(1-1/lambda)/x$ on the right and $(lambda-1)/x$ on the left. Replacing $psi(v)$ by $psi(x)$ gives a lower and upper bound respectively. Holding $lambda$ fixed leaves nonzero constant coefficients when taking limits. Shrinking the windows too early could amplify an uncontrolled error.
+ Divide the integral by $c$ and apply the same inequalities to the nondecreasing function $A(x)/c$. The upper and lower bounds for $A(x)/(c x)$ approach 1 as $lambda$ decreases to 1.
+ We have $pi((1+delta)x)-pi(x) tilde.op (delta x)/(ln x)$ because $ln((1+delta)x)/(ln x)$ tends to 1. This difference grows without bound. At most one of those primes can be the upper endpoint. For successive squares the relative length $(2n+1)/n^2$ tends to zero. The argument gives no uniform error estimate for shrinking relative lengths.
]

= A factor with controlled poles

The prime number theorem concerned the right edge of the strip. To understand its center we need a relation between $s$ and $1-s$. A Gaussian integral will supply that relation. A second function enters when we integrate a Gaussian with a power of its argument. We need to know exactly where this factor can vanish or have a pole.

== A continuous factorial

For $Re z=sigma>0$ define

$ Gamma(z)=integral_0^infinity t^(z-1)e^(-t) dif t, $

where $t^(z-1)=exp((z-1)ln t)$ on $t>0$. On compact subsets of the half-plane choose $0<a<=sigma<=b$. The integrand in magnitude is bounded by $t^(a-1)$ near zero and by $t^(b-1)e^(-t)$ for $t>=1$. Both are integrable on their respective pieces. Truncating away from zero and infinity gives holomorphic integrals converging locally uniformly. Hence $Gamma$ is holomorphic.

Integration by parts gives $Gamma(z+1)=z Gamma(z)$, since $t^z e^(-t)$ vanishes at both endpoints. As $Gamma(1)=1$, this implies $Gamma(n+1)=n!$ for nonnegative integers $n$.

#worked[A first continuation][
  In $Re z> -1$ set $Gamma(z)=Gamma(z+1)/z$ wherever $z!=0$. It agrees with the original integral in the overlap and has a simple pole at zero with residue $Gamma(1)=1$. Repeating gives

  $ Gamma(z)=frac(Gamma(z+m+1),z(z+1) dots (z+m)) $

  on $Re z> -m-1$ away from the indicated denominator zeros. This defines a meromorphic continuation to the whole plane.
]

At $z=-m$ for any integer $m>=0$ the numerator is $Gamma(1)=1$ and the other denominator factors multiply to $(-1)^m m!$. Thus $Gamma$ has simple poles at $0,-1,-2,dots$ with residues $frac((-1)^m,m!)$. These are its only poles.

#pagebreak(weak:true)
== Why absence of zeros needs a proof

For positive real $z$ the defining integral is positive. For nonreal $z$ with $Re z>0$, the factor $t^(i Im z)$ rotates as $t$ varies and cancellation could occur. The recurrence alone merely moves any possible zeros. We will exhibit an entire function that is exactly $1/Gamma$.

For each integer $N>=1$ form

$ B_N (z)=integral_0^1 u^(z-1)(1-u)^N dif u. $

For $Re z>0$, integration by parts using the antiderivative $u^z/z$ gives #box[$B_N (z)=(N/z)B_(N-1) (z+1)$]. Starting with $B_0 (z)=1/z$, induction yields

$ B_N (z)=frac(N!,z(z+1)dots(z+N)). $

Change variables to $t=N u$. Then

$ N^z B_N (z)=integral_0^N t^(z-1)(1-t/N)^N dif t. $

At fixed $t>0$, the factor $(1-t/N)^N$ tends to $e^(-t)$. On $0<=t<=N$ it is bounded by $e^(-t)$, since $1-v<=e^(-v)$. Extend the integrand by zero beyond $N$. Its modulus is bounded by the integrable function $t^(sigma-1)e^(-t)$, where $sigma=Re z>0$. Dominated convergence gives Euler's limit

$ Gamma(z)=lim_(N arrow.r infinity) frac(N! N^z,z(z+1)dots(z+N)). $

#plate[
  #plot(0,4.2,0,1.06,xunit:59pt,yunit:117pt,
    paths: ((muted,range(21).map(j=>(j/10,calc.pow(1-j/20,2)))),
            (rust,range(85).map(j=>(j/20,calc.pow(1-j/160,8)))),
            (accent,range(85).map(j=>(j/20,calc.exp(-j/20))))),
    labels: ((-.18,1,[1]),(1,-.1,[1]),(2,-.1,[2]),(3,-.1,[3]),(4,-.1,[4])))
][From bottom to top on $0<t<2$, the approximating factors for $N=2,8$ and the dominating exponential. At $t=2$ the first factor reaches zero.]

#pagebreak(weak:true)
== Construct the reciprocal without dividing by a limit

The reciprocal of the finite quotient in Euler's limit is

$ G_N (z)=z N^(-z) product_(k=1)^N (1+z/k). $

We have not yet assumed that the limit of the original quotients is nonzero. Instead, show these reciprocal functions have a finite limit. Put $H_N=sum_(k=1)^N 1/k$ and rewrite

$ G_N (z)=z exp(z(H_N-ln N))
  product_(k=1)^N (1+z/k)e^(-z/k). $

The exponential tends locally uniformly to $exp(gamma_E z)$. The extra exponentials in the product remove the linear terms that would obstruct convergence.

#worked[Control the tail][
  Fix $abs(z)<=R$ and take $k>2R$. For $w=z/k$ the power series for the logarithm taking value zero at $w=0$ gives

  $ abs(log(1+w)-w)<=sum_(j>=2)abs(w)^j<=2abs(w)^2. $

  The logarithms of the adjusted factors therefore form a uniformly convergent tail bounded in absolute sum by $2R^2 sum_(k>2R)k^(-2)$. Its exponential is a nonvanishing holomorphic function on the disk's interior. Only the finitely many earlier factors can vanish.
]

As $R$ was arbitrary, $G_N$ converges locally uniformly to the entire function

$ G(z)=z e^(gamma_E z) product_(k>=1)(1+z/k)e^(-z/k). $

Its only zeros are $0,-1,-2,dots$, each simple. For $Re z>0$ the finite products $G_N (z)N^z B_N (z)$ equal 1. Passing to the limit gives $G(z)Gamma(z)=1$. The identity extends meromorphically to all of $CC$.

#idea[The gamma factor][
  The continued $Gamma$ has no zeros and has simple poles at the nonpositive integers. Its reciprocal is entire with simple zeros at exactly those integers. In particular $1/Gamma(s/2)$ vanishes simply at $0,-2,-4,dots$.
]

#pagebreak(weak: true)
== The value at one half

Write $I=integral_(-infinity)^infinity e^(-u^2)dif u$. Squaring the positive integral and using polar coordinates gives

$ I^2=integral_(RR^2) e^(-(u^2+v^2)) dif u dif v
    =2pi integral_0^infinity r e^(-r^2) dif r=pi. $

Thus $I=sqrt(pi)$. In the gamma integral, substituting $t=u^2$ gives

$ Gamma(1/2)=2integral_0^infinity e^(-u^2)dif u=sqrt(pi). $

Scaling $u=sqrt(pi a)x$ now gives

$ integral_(-infinity)^infinity e^(-pi a x^2) dif x=a^(-1/2), quad a>0. $

This normalization will make the Gaussian reproduce its shape under Fourier transformation.

#practice[
+ Evaluate $Gamma(5/2)$ and $Gamma(-3/2)$. Use the recurrence in the correct direction each time.
+ Find the residue of $Gamma(s/2)$ at $s=-4$. Find the first nonzero term in the Taylor series of $1/Gamma(s/2)$ there.
+ Show $abs(Gamma(sigma+i t))<=Gamma(sigma)$ for $sigma>0$. Why does this estimate alone leave open the possibility of zeros?
+ Derive the formula for $B_N (z)$ explicitly, including the endpoint terms in the integration by parts.
+ Verify $G_N (z)$ in both displayed forms. Why would replacing each factor #box[$(1+z/k)e^(-z/k)$] by $1+z/k$ ruin the limit at $z=1$ if the prefactor #box[$z exp(z(H_N-ln N))$] stayed the same?
+ For real $a>0$ and $Re z>0$, evaluate $integral_0^infinity e^(-a t)t^(z-1)dif t$. Then evaluate $integral_0^infinity e^(-a x^2)x^(s-1)dif x$ for $Re s>0$.
][
+ Moving forward gives $Gamma(5/2)=(3/2)(1/2)sqrt(pi)=(3sqrt(pi))/4$. Moving backward gives $Gamma(-1/2)=-2sqrt(pi)$ and $Gamma(-3/2)=(4sqrt(pi))/3$.
+ At $z=-2$ the gamma residue is $1/2$. Since $z+2=(s+4)/2$, the residue of $Gamma(s/2)$ is 1. The reciprocal therefore starts with $s+4$.
+ Take absolute values under the integral and use $abs(t^(i y))=1$ for positive $t$. This gives an upper bound and allows a zero value through cancellation.
+ For $N>=1$, the boundary term $(u^z (1-u)^N)/z$ vanishes at both endpoints since $Re z>0$. The derivative of $(1-u)^N$ supplies $-N(1-u)^(N-1)$, giving the stated recurrence. Iteration multiplies by $N!$ and divides by $z(z+1)dots(z+N-1)$ before $B_0 (z+N)=1/(z+N)$.
+ Cancel $N!$ against $1 dot 2 dots N$ to obtain the first product. In the second, multiplying the extra exponentials gives $e^(-z H_N)$, canceling the added term. At $z=1$ the unadjusted product $product_(k=1)^N (1+1/k)=N+1$ diverges while the proposed prefactor tends to a nonzero constant.
+ Substitution $u=a t$ gives $a^(-z)Gamma(z)$. For the second integral take $t=x^2$, so $x^(s-1)dif x=t^(s/2-1)frac(dif t,2)$. The result is $(a^(-s/2)Gamma(s/2))/2$.
]

= A Gaussian meets its Fourier transform

An ordinary Gaussian has width controlled by a parameter $a>0$. Form copies centered at all integers and add them. The result repeats every unit, so we can ask for its Fourier coefficients. We will see the reciprocal parameter $1/a$ appear. That reciprocal is the source of the symmetry $s arrow.r 1-s$ in the zeta function.

#plate[
  #let gaussian(x)=calc.exp(-calc.pi*3*x*x)
  #let xs=range(161).map(j=>j/40 - 2)
  #plot(-2.08,2.08,0,1.12,xunit:68pt,yunit:83pt,
    paths: range(-2,3).map(k=>(muted,xs.map(x=>(x,gaussian(x - k))))) +
      ((accent,xs.map(x=>(x,range(-4,5).map(k=>gaussian(x - k)).sum()))),),
    labels:range(-2,3).map(k=>(k,-.13,[#k]))+((-.17,1.085,[1]),))
][The individual curves are $e^(-3pi (x-k)^2)$ for integer centers $k$. The upper curve adds translated copies. A unit shift simply relabels the centers.]

== The transform on the real line

Put $f_a (x)=e^(-pi a x^2)$. We use the Fourier convention

$ F_a (y)=integral_(-infinity)^infinity f_a (x)e^(-2pi i x y)dif x, quad y in RR. $

From the Gaussian integral $F_a (0)=a^(-1/2)$. To find the remaining values, differentiate with respect to $y$. The derivative is dominated by $2pi abs(x) f_a (x)$, which is integrable. Since $f'_a (x)=-2pi a x f_a (x)$, we have

$ F'_a (y)=frac(i,a) integral_(-infinity)^infinity f'_a (x)e^(-2pi i x y)dif x. $

Integration by parts transfers the derivative to the exponential. The boundary term vanishes by Gaussian decay. We obtain the real-variable differential equation

$ F'_a (y)=frac(i,a)(2pi i y)F_a (y)=-frac(2pi y,a)F_a (y). $

Multiplying by the integrating factor $e^(pi y^2/a)$ makes the derivative of the product zero. The initial value gives the formula

$ F_a (y)=a^(-1/2)e^(-pi y^2/a). $

The Gaussian at $a=1$ is its own Fourier transform in this convention.

== From the line to a period

Define the periodized sum

$ P_a (x)=sum_(n in ZZ) f_a (x+n). $

On $0<=x<=1$ the terms with $abs(n)>=2$ are bounded by $exp(-pi a(abs(n)-1)^2)$, a summable sequence. Thus $P_a$ is continuous and periodic of period 1. Its $k$th Fourier coefficient for integer $k$ is

$ c_k &= integral_0^1 P_a (x)e^(-2pi i k x)dif x \
      &= sum_(n in ZZ) integral_0^1 f_a (x+n)e^(-2pi i k x)dif x \
      &= integral_(-infinity)^infinity f_a (u)e^(-2pi i k u)dif u =F_a (k). $

For the last line put $u=x+n$. The extra factor $e^(2pi i k n)$ is 1, and the consecutive unit intervals cover the line.

We have identified the coefficients. To recover $P_a$ itself, define

$ Q_a (x)=sum_(k in ZZ) F_a (k)e^(2pi i k x). $

The coefficients have Gaussian decay, so this series converges absolutely and uniformly. By termwise integration, $Q_a$ has the same coefficients as $P_a$. To conclude equality, we need uniqueness for Fourier coefficients of continuous periodic functions.

== Recover a function by averaging

Suppose $H$ is continuous, of period 1, and every Fourier coefficient of $H$ is zero. For a positive integer $N$ define the Fejér kernel

$ K_N (y)=frac(1,N) abs(sum_(j=0)^(N-1) e^(2pi i j y))^2. $

Expanding the square as a product with the conjugate shows $K_N$ is a finite sum of exponentials of integer frequency. It is nonnegative, and its integral over a period is 1. Indeed, precisely the $N$ diagonal terms have zero frequency, and every other term integrates to zero.

#plate[
  #let vals(n)=range(201).map(j=>{
    let y=j/200 - .5
    (y,if j==100 {n} else {calc.pow(calc.sin(n*y*180deg)/calc.sin(y*180deg),2)/n})
  })
  #plot(-.52,.52,0,10.5,xunit:243pt,yunit:10.8pt,
    paths:((rust,vals(4)),(accent,vals(10))),
    labels: ((-.5,-1.06,[$-1/2$]),(0,-1.06,[0]),(.5,-1.06,[$1/2$]),(.09,10,[$N=10$]),(-.15,4.4,[$N=4$])))
][The two kernels have equal area. As $N$ increases, most of the area concentrates closer to zero.]

For $0<delta<=abs(y)<=1/2$, summing the geometric series gives

$ K_N (y)=frac(sin^2 (pi N y),N sin^2 (pi y))
    <= frac(1,N sin^2 (pi delta)). $

Thus the mass outside $(-delta,delta)$ within this period tends to zero. Uniform continuity of $H$ now implies

$ integral_(-1/2)^(1/2) H(x-y)K_N (y) dif y arrow.r H(x). $

To check this, subtract $H(x)$ inside using unit mass. Near zero the difference $H(x-y)-H(x)$ is as small as desired once $delta$ is chosen. Elsewhere it is bounded by twice the maximum of $abs(H)$, multiplied after integration by a mass tending to zero.

But every displayed integral is zero. Expanding $K_N$ into its finite sum reduces each term to a Fourier coefficient of $H$ times an exponential, by the substitution $u=x-y$ and periodicity. Hence $H=0$. Applying this to $P_a-Q_a$ proves the Fourier identity.

#pagebreak(weak: true)
== Evaluate at the origin

Since $P_a (0)=Q_a (0)$, we have proved the Gaussian case of Poisson summation. With a capital theta to distinguish it from the prime sum, put

$ Theta(a)=sum_(n in ZZ) e^(-pi n^2 a). $

#idea[The theta transformation][
  For every real $a>0$,

  $ Theta(a)=a^(-1/2) Theta(1/a). $

  The factor $a^(-1/2)$ is the total mass of the original Gaussian.
]

#worked[Why this changes the hard endpoint][
  For $a>=1$, since $n^2>=n$ for positive integers,

  $ 0<Theta(a)-1 <= 2sum_(n>=1) e^(-pi n a)
    =frac(2e^(-pi a),1-e^(-pi a)). $

  For $0<a<=1$, use the transformation at $1/a$. The result is #box[$Theta(a)=a^(-1/2)(1+O(e^(-pi/a)))$] as $a$ decreases to zero. The main term on this side has become explicit.
]

#practice[
+ Verify the periodicity of $P_a$ directly. Identify where absolute convergence is used.
+ Compute the $k$th Fourier coefficient of $P_a (x+b)$ for real $b$. What happens when $b=1/2$?
+ Expand the Fejér kernel and prove that the coefficient at integer frequency $k$ with $abs(k)<N$ is $1-abs(k)/N$. What is it for $abs(k)>=N$?
+ Use the theta transformation to bound $Theta(1/4)-2$ above by an explicit small positive number.
+ Show that $sum_(n in ZZ)(-1)^n e^(-pi n^2/a)=sqrt(a)sum_(n in ZZ) e^(-pi a(n+1/2)^2)$ for $a>0$.
+ Suppose a continuous periodic function has coefficients with a finite absolute sum. Prove that its Fourier series converges uniformly to the function using the uniqueness argument.
][
+ Replace $x$ by $x+1$ and relabel $n+1$ as the index. Absolute convergence guarantees the relabeling leaves the sum unchanged, including for the two infinite tails.
+ Substitute $u=x+b$ in the defining integral. The shifted interval still has length 1 and the integrand is periodic, giving coefficient $e^(2pi i k b)F_a (k)$. With $b=1/2$ the factor is $(-1)^k$.
+ A term of frequency $k$ comes from a pair $0<=j,l<N$ with $j-l=k$. There are $N-abs(k)$ such pairs when $abs(k)<N$, and none otherwise. Divide by $N$.
+ We have $Theta(1/4)=2Theta(4)$. Thus $0<Theta(1/4)-2<=frac(4e^(-4pi),1-e^(-4pi))$, less than $0.000014$.
+ Evaluate the equality $P_a (x)=Q_a (x)$ at $x=1/2$. The Fourier factor becomes $(-1)^k$. Multiplying the equality by $sqrt(a)$ gives the claim.
+ Absolute summability gives a uniformly convergent series with continuous limit. Integrate termwise against each Fourier exponential to recover the original coefficients. The difference of the original function and the limit has all coefficients zero, so the kernel argument makes it identically zero.
]

= The functional equation

The transformation $Theta(x)=x^(-1/2)Theta(1/x)$ exchanges large and small arguments. Our aim is to turn that statement into an identity exchanging $s$ and $1-s$. The Mellin integral does exactly this because replacing $x$ by $1/x$ reverses the exponent of every power.

== Remove the constant term

For $x>0$ write

$ A(x)=frac(Theta(x)-1,2)=sum_(n=1)^infinity e^(-pi n^2 x). $

The theta estimate gives $A(x)=O(e^(-pi x))$ for $x>=1$. At the small endpoint the transformation reads

$ A(x)=frac(x^(-1/2)-1,2)+x^(-1/2) A(1/x). $

The first two powers will produce poles. The last term decays very rapidly as $x$ decreases to zero.

#worked[Integrate a single term][
  For $Re s>0$, substitute $u=pi n^2 x$ in the integral

  $ integral_0^infinity e^(-pi n^2 x)x^(s/2) frac(dif x,x)
    =pi^(-s/2) n^(-s) Gamma(s/2). $

  The scale factor $n^2$ in the Gaussian produces $n^(-s)$ because the exponent in the Mellin integral is $s/2$.
]

At $sigma=Re s>1$ the sum of absolute integrals equals $pi^(-sigma/2)Gamma(sigma/2)zeta(sigma)$ and is finite. Thus summing and integrating can be interchanged. Put

$ Z(s)=pi^(-s/2)Gamma(s/2)zeta(s). $

We have proved that for $Re s>1$,

$ Z(s)=integral_0^infinity A(x)x^(s/2) frac(dif x,x). $

#pagebreak(weak: true)
== Fold the integral at one

Leave the part from 1 to infinity alone. On $(0,1)$ use the transformation of $A$. The two elementary terms integrate explicitly,

$ frac(1,2)integral_0^1 (x^((s-1)/2)-x^(s/2)) frac(dif x,x)
    =frac(1,s-1)-frac(1,s). $

In the other term let $u=1/x$. Then $frac(dif x,x)=-frac(dif u,u)$ and

$ integral_0^1 A(1/x)x^((s-1)/2) frac(dif x,x)
   = integral_1^infinity A(u)u^((1-s)/2) frac(dif u,u). $

The small endpoint is gone. Combining the two pieces gives the formula we need.

#idea[Completed zeta function][
  Define

  $ H(s)=integral_1^infinity A(x)(x^(s/2)+x^((1-s)/2)) frac(dif x,x). $

  Then the continuation of $Z$ to the complex plane is

  $ Z(s)=frac(1,s-1)-frac(1,s)+H(s). $
]

For any compact set of $s$ values the two powers on $x>=1$ have magnitude at most $x^B$ for some fixed $B$. Exponential decay of $A$ makes the integral absolutely and locally uniformly convergent, so $H$ is entire. The same decay permits differentiation under the integral any fixed number of times. Thus $Z$ has precisely two poles, simple at 0 and 1 with residues $-1$ and $1$ respectively.

Both $H(s)$ and the rational term $1/(s(s-1))$ are unchanged when $s$ is replaced by #box[$1-s$]. Hence

$ Z(s)=Z(1-s). $

This is the functional equation in symmetric form. It holds as an identity of meromorphic functions, including equality of the corresponding Laurent expansions at the poles after substitution.

== Return to the original function

Remove the extra two factors by writing

$ zeta(s)=pi^(s/2) G(s/2) Z(s), quad G(z)=frac(1,Gamma(z)). $

The function $G$ is entire with simple zeros at the nonpositive integers. The right side agrees with the original $zeta$ on $Re s>1$. By uniqueness it agrees with the fractional-part continuation on $Re s>0$. We have extended $zeta$ to the entire plane apart from possible poles at 0 and 1.

#worked[The apparent pole at zero][
  Since $Gamma(z)$ has residue 1 at zero, $G(z)=z+O(abs(z)^2)$. Consequently

  $ G(s/2)=s/2+O(abs(s)^2), quad Z(s)=-1/s+O(1). $

  Multiplication cancels the singularity. The factor $pi^(s/2)$ tends to 1, so $zeta(0)=-1/2$.
]

At $s=1$, $pi^(1/2)G(1/2)=1$ by the Gaussian integral. Thus the continued function has just the simple pole there with residue 1, consistent with our first continuation.

== Locate the trivial zeros

For $Re s<0$, the reflected point $1-s$ has real part greater than 1. The Euler product and the gamma properties imply $Z(1-s)!=0$ there. By symmetry $Z(s)$ is nonzero on $Re s<0$ as well. Hence the only zeros of $zeta$ there are those of $G(s/2)$,

$ s=-2,-4,-6,dots $

Each is simple. These are the *trivial zeros*. For $Re s=0$ with $s!=0$, reflect to the zero-free line $Re s=1$. Neither the gamma factor nor the reciprocal introduces a zero or pole at these nonreal points. At 0 we already know the value.

Thus every other zero satisfies $0<Re s<1$. These are precisely the nontrivial zeros in the statement of RH.

== An entire function with just the desired zeros

Set

$ xi(s)=frac(1,2)s(s-1)Z(s)
       =frac(1,2)+frac(1,2)s(s-1)H(s). $

The second formula shows that $xi$ is entire and $xi(0)=xi(1)=1/2$. We have #box[$xi(s)=xi(1-s)$] and #box[$xi(overline(s))=overline(xi(s))$]. The latter follows directly by conjugating the integral for $H$. The zeros of $xi$ are exactly the nontrivial zeros of $zeta$, with the same multiplicities.

#plate[
  #table(columns:4,align:center,
    [Point], [$zeta$], [$Z$], [$xi$],
    [1], [Simple pole], [Simple pole], [$1/2$],
    [0], [$-1/2$], [Simple pole], [$1/2$],
    [$-2m$, $m>=1$], [Simple zero], [Nonzero], [Nonzero],
    [Inside strip], [Holomorphic], [Same zeros], [Same zeros])
][The gamma poles remove the trivial zeros in $Z$. The quadratic factor removes the two remaining poles in $xi$.]

#practice[
+ Show directly that $H(1-s)=H(s)$ and $H'(1/2)=0$. What is $xi'(1/2)$?
+ Give an integrable majorant for the second derivative of the integrand defining $H$ on $abs(Re s)<=4$ and $x>=1$.
+ Compute $zeta(-1)$ in terms of $zeta(2)$ and $pi$ by using $Z(-1)=Z(2)$. Does this assign a finite ordinary sum to $1+2+3+dots$?
+ Prove that $zeta'(-2m)=frac((-1)^m m!,2pi^m) Z(2m+1)$ for integers $m>=1$.
+ Show $xi(s)>0$ at every real $s$. Treat the interval $0<s<1$ separately from the outer rays.
+ Fix $B>=1$ and $abs(Re s)<=B$. Bound the effect of replacing $A(x)$ in $H(s)$ by its first $N$ terms using a geometric series in $e^(-pi x)$.
][
+ Replacing $s$ by $1-s$ exchanges the two powers, leaving their sum fixed. Differentiate to get $-H'(1-s)=H'(s)$. Thus $H'(1/2)=0$. The identical symmetry of $xi$ gives $xi'(1/2)=0$.
+ Each power is bounded by $x^(5/2)$, and each second derivative contributes $(ln x)^2/4$. Including the factor $1/x$ and the bound on $A$, an integrable majorant is $frac(x^(3/2)(ln x)^2 e^(-pi x),2(1-e^(-pi)))$.
+ The recurrence gives $Gamma(-1/2)=-2sqrt(pi)$, so $Z(-1)=-2pi zeta(-1)$. Also #box[$Z(2)=zeta(2)/pi$]. Thus $zeta(-1)=-frac(zeta(2),2pi^2)$. The ordinary partial sums $N(N+1)/2$ diverge. The calculation concerns the continued function.
+ At $z=-m$ the gamma residue is $(-1)^m/m!$, so $G'(-m)=(-1)^m m!$. Differentiate $pi^(s/2)G(s/2)Z(s)$ at $s=-2m$. Only the derivative of $G(s/2)$ contributes, bringing the factor $1/2$. Reflection gives $Z(-2m)=Z(2m+1)$.
+ For $s>1$ every factor is positive, and reflection handles $s<0$. On $(0,1)$ the two factors $s-1$ and $zeta(s)$ are negative while the others are positive. At 0 and 1 use the value $1/2$.
+ For $n>=N+1$, $n^2>=(N+1)^2+n-(N+1)$. Thus the tail is at most $e^(-pi (N+1)^2 x)/(1-e^(-pi x))$. Each power in $H$ is at most $x^((B+1)/2)$ in modulus, so the error is bounded uniformly in $Im s$ by $ frac(2,1-e^(-pi))integral_1^infinity e^(-pi (N+1)^2 x)x^((B-1)/2)dif x. $
]

= How an error estimate locates the zeros

How can a bound on a real step function decide where a complex function vanishes? We will integrate the error. The smaller the error, the farther the integral converges into the critical strip. A zero there would force a pole in the logarithmic derivative.

== Reflections in two lines

Let $rho=beta+i gamma$ be a nontrivial zero. The two identities for $xi$ in Lesson 9 give zeros at $overline(rho)$ and $1-rho$. Together these operations give a fourth point $1-overline(rho)$. They preserve multiplicities, as we see by conjugating or substituting in the first nonzero term of a Taylor series.

#plate[
  #plot(-.08,1.08,-1.1,1.1,xunit:215pt,yunit:63pt,
    bands:((wash,((0,-1.1),(1,-1.1),(1,1.1),(0,1.1))),),
    paths:((muted,((1,-1.1),(1,1.1))),(accent,((.5,-1.1),(.5,1.1)))),
    points:((rust,3pt,((.2,.65),(.8,.65),(.2,-.65),(.8,-.65))),),
    labels:((.2,.91,[$1-overline(rho)$]),(.8,.91,[$rho$]),
     (.2,-.91,[$1-rho$]),(.8,-.91,[$overline(rho)$]),(-.04,-.18,[0]),(.45,-.18,[$1/2$]),(1.04,-.18,[1])))
][A hypothetical zero away from the critical line would require all four points. On the line, each horizontal pair coalesces. This is a symmetry diagram.]

A zero with $beta<1/2$ forces one with real part $1-beta>1/2$. Thus RH is equivalent to excluding zeros of $zeta$ from $Re s>1/2$. The pole at 1 must be treated separately.

#worked[What symmetry alone permits][
  For $0<a<1/2$ and $b>0$, take the polynomial whose four roots are #box[$1/2 plus.minus a plus.minus i b$], with signs chosen independently and leading coefficient one. Conjugation permutes its roots. Replacing $s$ by $1-s$ also permutes them and keeps the leading coefficient. The polynomial obeys both symmetries of $xi$. All four roots lie off the critical line.
]

== Integrate just the discrepancy

Recall $D(s)=-frac(zeta'(s),zeta(s))$ and $E(x)=psi(x)-x$. For $Re s>1$ the cumulative sum formula in Lesson 4 gives

$ D(s) &= s integral_1^infinity psi(x)x^(-s-1) dif x \
       &= frac(s,s-1)+s integral_1^infinity E(x)x^(-s-1) dif x. $

Suppose $E(x)=O(x^a)$ for some fixed $0<a<1$. Enlarge the constant to cover $1<=x$ below the original threshold, since there are just finitely many jumps in each bounded interval. For $sigma>a$,

$ integral_1^infinity abs(E(x)x^(-s-1)) dif x
  <= C integral_1^infinity x^(a-sigma-1) dif x
  = C/(sigma-a). $

On a compact subset of $Re s>a$ there is a positive lower bound for $sigma-a$. This supplies a single integrable majorant on the subset. The integral there is holomorphic by local uniform convergence of its truncations.

By the identity theorem for meromorphic functions, the right side gives $D$ everywhere in this half-plane. Its only pole is at 1. A zero of $zeta$ would give $D$ a pole with negative residue, by Lesson 3. Therefore $zeta$ has no zero with real part greater than $a$.

#idea[Use the exponent after choosing a point][
  Suppose $E(x)=O_epsilon (x^(1/2+epsilon))$ for every $epsilon>0$. If there were a nontrivial zero with $beta>1/2$, choose $epsilon=(beta-1/2)/2$. Then $1/2+epsilon<beta$, and our integral excludes that zero. Reflection rules out $beta<1/2$. This proves the implication from the error estimate to RH.
]

#pagebreak(weak: true)
== The boundary matters

Consider the artificial error $x^a cos(b ln x)$, with $b>0$. Euler’s formula splits the cosine into two powers of $x$. Its integral against $x^(-s-1)$ on $[1,infinity)$ equals

$ frac(1,2) (frac(1,s-a-i b) + frac(1,s-a+i b)), quad Re s>a. $

Equality holds by integrating the two powers separately. The continuation has poles at $a plus.minus i b$. The estimate $O(x^a)$ made the integral holomorphic strictly to the right, leaving room for singularities on the boundary.

#plate[
  #let wave=range(161).map(j => {
    let u=j/20
    (u,calc.cos(2.5*u))
  })
  #plot(0,8,-1.15,1.15,xunit:36pt,yunit:35pt,
    paths:((accent,wave),),
    labels:((-.32,1,[1]),(-.38,-1,[$-1$]),(-.32,-.38,[0]),(2,-.42,[2]),(4,.39,[4]),(6,.39,[6]),(8,-.43,[8]),(7,-1.24,[$u=ln x$])))
][Divide the model error by $x^a$ and use $u=ln x$. The waves have constant height and period $(2pi)/b$ in $u$. Here $b=5/2$.]

#worked[Read a pole pair backward][
  A pair of poles at $0.7 plus.minus 3i$ with residues $1/2$ each can come from $x^0.7 cos(3 ln x)$. To see the fastest growth, choose $x=exp((2pi n)/3)$ for a positive integer $n$. The cosine equals one each time. Along this sequence the model exceeds every fixed multiple of $x^0.69$ eventually.

  In a genuine counting problem many oscillations can interact. The argument with the discrepancy integral rules out a smaller exponent without having to line up all the oscillations.
]

#practice[
+ A proposed theorem gives $E(x)=O(x^0.61)$. In what closed strip must the nontrivial zeros then lie?
+ Assume $abs(E(x))<=C sqrt(x)(ln x)^9$ for large $x$. Deduce RH. Which step allows the logarithm?
+ Under $E(x)=O(x^a)$, prove that $D(s)-s/(s-1)$ is bounded in absolute value by $(C abs(s))/delta$ on $Re s>=a+delta$ for $delta>0$, after filling any removable singularity.
+ Evaluate the transform of $x^a ln x$ for $Re s>a$. What changes about the pole?
+ Suppose $zeta$ has a zero with real part $0.64$. Prove that $abs(E(x))/x^0.63$ would exceed every prescribed positive number for arbitrarily large $x$.
][
+ The integral excludes $beta>0.61$. Reflection would send $beta<0.39$ into that excluded region. The remaining strip is $0.39<=beta<=0.61$, with both edges allowed.
+ For each $epsilon>0$ put $u=ln x$. Then $u^9 e^(-epsilon u)$ tends to zero, so the extra factor is $O_epsilon (x^epsilon)$. We have the family of bounds in the implication just proved.
+ The discrepancy integral is bounded by $C/(sigma-a)<=C/delta$. Multiply by $abs(s)$. At 1 the principal parts cancel since both functions have residue 1, and the integral still supplies the value.
+ Put $u=ln x$ to get $integral_0^infinity u e^(-(s-a)u) dif u=1/(s-a)^2$ by integration by parts. The extra logarithm makes a double pole.
+ If the quotient were bounded above on any full tail, then $E(x)=O(x^0.63)$. The integral would exclude the given zero. Thus on every tail the quotient must exceed any prescribed bound.
]

= Control a logarithm on a disk

To go back from zeros to the size of $E(x)$, we will integrate $D(s)x^s/s$ on a rectangle. Its left edge will approach the critical line. We need a bound on $D$ along a whole edge, even when $abs(Im s)$ is large.

Here is the difficulty. An upper bound on $abs(zeta)$ does not by itself give a lower bound on that quantity. Instead use a disk on which a holomorphic logarithm $g$ exists. The identity $Re g=ln abs(zeta)$ gives control from one side of the real part. Surprisingly, this will bound $g'$ on a smaller disk.

== From a half-plane to the unit disk

Suppose $g$ is holomorphic on $abs(z-w)<R$. Write $F(z)=g(z)-g(w)$ and assume $Re F(z)<=A$ there, with $A>0$. For an arbitrary complex $v$,

$ abs(2A-v)^2-abs(v)^2=4A(A-Re v). $

Thus $abs(v/(2A-v))<=1$ whenever $Re v<=A$. The denominator cannot vanish there. Put $h=F/(2A-F)$. It maps the disk into the closed unit disk and satisfies $h(w)=0$.

#plate[
  #grid(columns: 2, column-gutter: 16pt, align:center+horizon,
    plot(-1.55,2.55,-1.2,1.2,xunit:26pt,
      bands:((wash,((-1.55,-1.2),(1,-1.2),(1,1.2),(-1.55,1.2))),),
      paths:((accent,((1,-1.2),(1,1.2))),),
      points:((rust,2.7pt,((2,0),)),),
      labels:((.69,-.4,[$A$]),(2,-.44,[$2A$]),(-.35,-.4,[0]))),
    plot(-1.6,1.6,-1.2,1.2,xunit:31pt,
      bands:((wash,arc(0,0,1,0deg,360deg)),),
      paths:((accent,arc(0,0,1,0deg,360deg)),),
      points:((rust,2.7pt,((0,0),)),),
      labels:((1.29,-.34,[1]),(-.3,-.34,[0]))))
][On the left, shaded points are at least as close to 0 as to $2A$. The quotient of the two distances is at most one, as shown on the right.]

For $0<r<R$, the quotient $h(z)/(z-w)$ has a removable singularity at $w$ and is bounded by $1/r$ on $abs(z-w)=r$. The maximum modulus principle extends that bound to the interior. Let $r$ increase to $R$. We get the disk form of Schwarz’s lemma,

$ abs(h(z))<=frac(abs(z-w),R). $

#pagebreak(weak: true)
== Return to the original variable

Solving for $F$ gives $F=(2A h)/(1+h)$. Consequently, for $0<r<R$,

$ max_(abs(z-w)<=r) abs(g(z)-g(w)) <= frac(2A r,R-r). $

This form of the *Borel–Carathéodory estimate* uses one value at the center and an upper bound on a real part. Removing $g(w)$ was essential. Otherwise an arbitrarily large imaginary constant would be invisible to the hypothesis.

#worked[Leave room for a derivative][
  Fix an inner radius $0<q<r$. If $abs(z-w)<=q$, the circle centered at $z$ of radius $r-q$ stays in the closed disk of radius $r$ about $w$. Cauchy’s estimate applied to $F$ gives

  $ abs(g'(z))=abs(F'(z))<=frac(2A r,(R-r)(r-q)). $

  For example $R=3$, $r=2$, $q=1$ give $abs(g'(z))<=4A$ on the innermost disk.
]

#plate[
  #plot(-3.4,3.4,-3.2,3.2,xunit:39pt,axes:false,
    circles:((0,0,3,muted),(0,0,2,accent),(0,0,1,muted),(1,0,1,rust)),
    paths:((ink,((-3,0),(1,0))),(rust,((1,0),(2,0)))),
    points:((ink,2pt,((0,0),(1,0))),),
    labels:((-.32,-.28,[$w$]),(1.22,-.28,[$z$]),(-2.7,2,[$R$]),(-1.94,1.36,[$r$]),(-1,.91,[$q$]),(1.49,.32,[$r-q$])))
][The circle centered at $z$ has the red segment as its radius. Even with $z$ at the edge of the inner disk, the circle fits inside the middle disk.]

#pagebreak(weak: true)
== A logarithm exists where we need it

Let $f$ be holomorphic without zeros on a disk. The function $f'/f$ is holomorphic there. Integrate it from the center $w$ to $z$ and add a chosen logarithm of $f(w)$. Cauchy’s theorem gives path independence since the disk is simply connected. Call the result $g$.

The derivative of $f e^(-g)$ is zero by construction. Its value at $w$ is one. Hence #box[$f=e^g$], which proves the existence of the logarithm. Every such choice gives

$ Re(g(z)-g(w))=ln abs(f(z))-ln abs(f(w)). $

An upper bound $abs(f(z))<=M$ on the disk and a lower bound $abs(f(w))>=m>0$ at its center therefore suffice. We can use $A=1+ln(M/m)$ without knowing which value of the logarithm was chosen.

#idea[Pay for distance from the boundary][
  Under these assumptions the estimate for $g'$ gives a bound for $f'/f$. It deteriorates when either $R-r$ or $r-q$ shrinks. In Lesson 13 we will keep these gaps fixed as the height grows.
]

#practice[
+ Show that $Re v=A$ is mapped to the unit circle by $v/(2A-v)$. Is the point $-1$ reached by a finite $v$?
+ Let $R=4$ and $q=2$. Choose $r=3$ and bound $abs(g')$ when $Re g<=7$ and $Re g(w)=-1$.
+ Prove that an entire function whose real part is bounded above is constant, using the derivative estimate.
+ For $f(z)=z$ on $abs(z-2)<R$, which positive radii permit a holomorphic logarithm? What happens to the supremum of $abs(f'/f)$ on this disk as $R$ increases to 2?
+ Suppose the disk estimate holds with $M/m<=T^6$ for $T>=2$, with all three radii fixed. Find the order of the resulting bound on $abs(f'/f)$ in the inner disk.
][
+ The difference of squared distances is zero, so the quotient has modulus one. A value $-1$ would imply $v=-2A+v$, impossible for $A>0$.
+ Use $A=8$. The bound is $(2 dot 8 dot 3)/((4-3)(3-2))=48$.
+ At any center $w$, take a fixed positive $A$ larger than the global upper bound minus $Re g(w)$. Take $r=R/2$ and $q=R/4$. The derivative at $w$ is bounded by $(8A)/R$. Let $R$ grow without bound. Thus $g'$ vanishes everywhere.
+ The open disk avoids the origin exactly for $R<=2$. For $R<2$, the supremum of $1/abs(z)$ is $1/(2-R)$, unbounded as $R$ tends to 2. The same function has a logarithm on the open disk of radius 2.
+ Take $A=1+6 ln T$. All radius factors are constants. This gives $O(ln T)$, even though the original ratio can grow as a power of $T$.
]

= Why the strip has infinitely many zeros

The symmetries in Lesson 10 explain what a zero would bring with it. Have we proved that even one nontrivial zero exists? We have yet to do so. We will show that finitely many could never account for the growth of $xi$.

== A restriction on entire functions

Suppose $f$ is an entire function, is never zero, and for some constant $C>0$ and all sufficiently large $R$ satisfies

$ ln abs(f(z)) <= C R ln R quad "on" abs(z)=R. $

What can $f$ be? The plane is simply connected, so we can integrate $f'/f$ exactly as in Lesson 11 to obtain an entire logarithm $g$. By the maximum modulus principle applied to $f$, the displayed growth bound holds on the whole disk. Thus

$ Re(g(z)-g(0))<= C R ln R + abs(Re g(0)). $

#worked[Eliminate the higher coefficients][
  Use the estimate in Lesson 11 with $w=0$ and $r=R/2$. The factor $(2r)/(R-r)$ is two, so $abs(g(z)-g(0))=O(R ln R)$ on this smaller disk. Expand $g(z)=sum_(k>=0) b_k z^k$. For each fixed $k>=2$, Cauchy’s coefficient estimate gives

  $ abs(b_k)<=frac(C' R ln R,(R/2)^k) arrow.r 0 quad (R arrow.r infinity). $

  The coefficients are independent of $R$. Every one with $k>=2$ must vanish.
]

#idea[The possible zero-free factor][
  Under the indicated growth bound, an entire function without zeros has the form $exp(a+b z)$, where $a,b$ are constants. The hypothesis concerns $ln abs(f)$, which only measures the real part of a logarithm.
]

The threshold matters. The function $e^(z^2)$ has no zeros but reaches $ln abs(f(R))=R^2$ on the positive real axis. It lies outside our estimate.

#pagebreak(weak: true)
== An upper bound from the theta integral

Recall $xi(s)=1/2+(s(s-1)H(s))/2$ and the integral for $H$ in Lesson 9. If $abs(s)<=R$ with $R>=2$, put $m=ceil((R+1)/2)$. For $x>=1$, both $abs(x^(s/2))$ and $abs(x^((1-s)/2))$ are at most $x^m$. Since $A(x)<=C e^(-pi x)$ for $x>=1$,

$ abs(H(s)) &<=2C integral_1^infinity e^(-pi x)x^m frac(dif x,x) \
            &<=2C integral_0^infinity e^(-x)x^m dif x = 2C m! . $

The last equality is the gamma integral. Even the coarse upper bound $m! <= m^m$ suffices. Since $m=O(R)$, there is a constant $C_1$ with

$ max_(abs(s)<=R) abs(xi(s))<=exp(C_1 R ln R). $

== Suppose the zeros end

Suppose there are only finitely many zeros. List them with repetitions according to their orders and form the monic polynomial $P(s)=product_rho (s-rho)$. With an empty list put $P=1$. The quotient $f=xi/P$ extends through every listed point, with nonzero value there. We have removed precisely the zeros, including all multiplicities.

Choose $R$ larger than twice every root modulus and larger than 2. Each factor on $abs(s)=R$ has size at least $R/2$. Hence $abs(P(s))>=1$ on that circle. The growth bound for $xi$ carries over to $f$. We conclude

$ xi(s)=P(s)exp(a+b s). $

Reflection sends the list of roots to itself. If $d$ is the degree of $P$, then #box[$P(1-s)=(-1)^d P(s)$]. Away from the roots the identity $xi(1-s)=xi(s)$ gives

$ exp(b(1-2s))=(-1)^d. $

Differentiate. Since the exponential never vanishes, this forces $b=0$. So $xi$ itself would be a polynomial.

#pagebreak(weak: true)
== A lower bound from positive integers

At the positive even integers every factor in the defining formula is easy to estimate. In particular $zeta(2n)>1$ and $Gamma(n)=(n-1)!$. Hence for integers $n>=1$,

$ xi(2n)=n(2n-1)pi^(-n)(n-1)! zeta(2n)
  > (2n-1) frac(n!,pi^n). $

#plate[
  #table(columns: 5,
    [$n$],[3],[4],[5],[6],
    [$n!/pi^n$],[$0.194$],[$0.246$],[$0.392$],[$0.749$],
    [Next ratio],[$4/pi$],[$5/pi$],[$6/pi$],[$7/pi$])
][The middle row is rounded. Ratios explain what happens far beyond this small sample.]

For every fixed nonnegative integer $d$, the ratio of successive terms of $n!/(pi^n n^d)$ is

$ frac(n+1,pi)(frac(n,n+1))^d arrow.r infinity. $

Eventually the ratio exceeds two. Thus $xi(2n)$ outgrows every fixed power of $n$, contradicting the polynomial conclusion. There must be infinitely many zeros. They must reach arbitrarily large heights in absolute value since a compact rectangle contains only finitely many zeros of a nonzero entire function.

#practice[
+ Why is $f$ holomorphic at a zero of order three if three copies of its factor occur in $P$? What if it occurs only twice?
+ Show that every bounded horizontal band contains just finitely many nontrivial zeros of $zeta$, counting their multiplicities.
+ For $n>=6$ prove $n!/pi^n$ more than doubles on the next step. Why is a fixed growth ratio also sufficient to beat any polynomial?
+ Replace $C R ln R$ in the opening argument by $C R^(5/2)$. What is the strongest degree bound on $g$ available by the same method? Give an example attaining it.
+ Does the proof place infinitely many zeros on the critical line? Identify exactly where the real parts enter the argument.
][
+ Locally write $xi(s)=(s-rho)^3 U(s)$ and $P(s)=(s-rho)^3 V(s)$ with $U,V$ nonzero at $rho$. The quotient $U/V$ is holomorphic and nonzero there. If we divide out only two factors the quotient still has a zero, so a global holomorphic logarithm is lost.
+ The zeros lie in $0<Re s<1$. Intersect a closed horizontal band with the closed strip. An infinite set of distinct zeros in that compact rectangle would have a limit point, forcing $xi$ to vanish identically by the identity theorem. Each zero has finite order since $xi(1)=1/2$.
+ The next ratio is $(n+1)/pi>=7/pi>2$. Repeated doubling gives an exponential lower bound. For any fixed $d$, $2^n/n^d$ tends to infinity since successive ratios tend to two.
+ Cauchy gives $O(R^(5/2-k))$ for coefficient $k$. This tends to zero for every $k>=3$, giving degree at most two. Take $g(z)=z^2$ and $f=e^(z^2)$.
+ The proof uses the reflection symmetry and the bounded strip. An infinite sequence of reflected quadruples away from the critical line would obey both conditions. The argument establishes infinitude in the strip and unbounded heights.
]

= Stay a fixed distance from the line

We now assume RH and begin the reverse implication of Lesson 10. Choose a number $0<delta<=1/4$ and write $b=1/2+delta$. We need a bound on $D(s)$ along the line $Re s=b$ and along horizontal segments running from this line to the region of absolute convergence.

The obstacle is the denominator of $D$. Even on a segment free of zeros and poles, $abs(zeta)$ could be very small. We will use a value well to the right as an anchor and an upper bound on a disk around that value.

== Where is a lower bound easy?

Take $w=2+i t$ for real $t$. On the vertical line through $w$, both $zeta$ and its reciprocal have absolutely convergent Dirichlet series by Lessons 2 and 3. The Möbius function satisfies $abs(mu(n))<=1$. Hence

$ abs(1/zeta(w))<= sum_(n>=1) frac(abs(mu(n)),n^2)<=zeta(2)<=2. $

Bound the tail after 1 by $integral_1^infinity x^(-2)dif x=1$. Thus $abs(zeta(w))>=1/2$ for every $t$.

== Build the disk

Take $abs(t)>=4$ for now. With $w$ as center, choose

$ R=3/2-delta/4, quad r=3/2-delta/2, quad q=3/2-delta. $

The leftmost point of the closed outer disk has real part $1/2+delta/4$. Every point in the disk has imaginary part of magnitude greater than $4-3/2=5/2$. The disk therefore misses the pole at 1. This is where RH enters. Under RH, the disk misses every zero as well. A holomorphic logarithm exists on it.

#plate[
  #plot(.25,3.72,-1.53,1.53,xunit:41pt,axes:false,
    paths:((rust,((.5,-1.55),(.5,1.55))),(accent,((.75,0),(2,0)))),
    circles:((2,0,1.4375,muted),(2,0,1.25,accent)),
    points:((ink,2.5pt,((2,0),(.75,0))),),
    labels:((2,.22,[$w$]),(.51,1.78,[$Re s=1/2$]),(1.33,-.26,[$b+i t$]),(3.55,1.22,[$R$])))
][A horizontal slice at height $t$, drawn for $delta=1/4$. The inner disk reaches the point #box[$b+i t$]. The outer disk stops short of the critical line.]

== Trade polynomial growth for a logarithm

For $z$ in the outer disk, $Re z>1/2$ and $abs(Im z)>2$. Recall the estimate from the integral of the fractional part in Lesson 4,

$ abs(zeta(z))<=abs(z)(frac(1,abs(z-1))+frac(1,Re z)). $

This is at most $3abs(z)$, and $abs(z)<=abs(t)+2+R<=2abs(t)$ when $abs(t)>=4$. Thus we may take $M=6 abs(t)$ and $m=1/2$ in the last part of Lesson 11.

#worked[Check every radius factor][
  We may set $A=1+ln(12 abs(t))$. Since $R-r=delta/4$, $r-q=delta/2$ and $2r<=3$, the estimate applied to $g=log zeta$ gives
  $ abs(g'(z))<=frac(24,delta^2)(1+ln(12 abs(t))) $
  on $abs(z-w)<=q$. For $z=sigma+i t$ with $b<=sigma<=2$, we have #box[$abs(z-w)=2-sigma<=q$]. This covers the whole segment.
]

Here $D=-g'$ for any branch. For #box[$abs(t)<=4$], RH keeps $D$ continuous on the compact segment #box[$b+i t$], giving a bound depending only on $delta$.

#idea[The two estimates used in moving the contour][
  Assume RH. Retain the choices of $b$ and $delta$.

  $ abs(D(b+i t)) &= O_delta (ln(2+abs(t))) quad (t in RR), \
    abs(D(sigma+i T)) &= O_delta (ln(2+abs(T))) $

  The second line uses $b<=sigma<=2$ and $abs(T)>=4$, avoiding the pole at 1.
]

#pagebreak(weak: true)
== The cost of a vertical integral

On the line $Re s=b$, $abs(x^s)=x^b$ for $x>=1$. Let $T>=4$. The magnitude of the vertical integral is at most

$ abs(integral_(b-i T)^(b+i T) D(s) frac(x^s,s) dif s)
  <= C_delta x^b integral_(-T)^T frac(ln(2+abs(t)),abs(b+i t)) dif t. $

For $abs(t)<=1$ use $abs(b+i t)>=b>=1/2$. For $1<=abs(t)<=T$, use $abs(b+i t)>=abs(t)$. The second part therefore costs at most $2 ln(2+T) ln T$. The result is

$ O_delta (x^b (ln T)^2). $

One logarithm comes from $D$ and a second from integrating $1/t$. The most important term is $x^b$. Moving an integral from real part just above one toward one half is exactly how the exponent in the prime-counting error will change.

#practice[
+ For $delta=1/5$, compute $b,q,r,R$ and the real part of the leftmost point of the outer disk.
+ Why can the lower bound at $w$ be derived from $1/zeta(w)$ on this line without assuming RH?
+ Suppose a zero has real part $0.61$ and imaginary part $t$ with $abs(t)>=4$. With $delta=1/5$, which step in the argument fails, even though the point $b+i t$ is to the right of that zero?
+ Bound the integral of $D(s)x^s/s$ along the segment from $b+i T$ to $c+i T$ for $b<c<=2$ and $T>=4$, assuming RH. Use $x>=2$.
+ A reader suggests taking $delta=0$ immediately. Give two distinct obstructions in this proof.
][
+ The numbers are $b=0.7$, $q=1.3$, $r=1.4$, $R=1.45$. The left endpoint has real part $2-1.45=0.55$.
+ The reciprocal series converges absolutely when the real part is 2. Unique factorization gives the inverse by multiplication of absolutely convergent series. No property inside the strip is required.
+ The zero is $2-0.61=1.39$ away from the center $w$. This is less than $R=1.45$, so a logarithm of $zeta$ cannot exist on the outer disk. The method asks for a neighborhood of the target.
+ On the segment $abs(s)>=T$ and $abs(x^s)<=x^c$. The length is at most 2. The second estimate in the box gives $O_delta ((x^c ln T)/T)$.
+ The radius differences become zero, so the derivative estimate loses its finite constant. Also the vertical path could run straight through zeros on the critical line. At such points $D$ has poles.
]

= A contour that tests a cutoff

We know how to turn a cumulative sum into an integral. To run in reverse, we need an analytic test for whether $n<x$. The ratio $y=x/n$ converts that question to $y>1$. For $c>0$, $T>0$ and $y>0$ define the truncated Perron kernel

$ K_(c,T)(y)=frac(1,2pi i) integral_(c-i T)^(c+i T) frac(y^s,s) dif s. $

The line of integration is to the right of zero. There is one pole, at zero, with residue one. We will close this segment to one side or the other. The direction in which $y^s$ decays determines whether the pole is inside.

== First case. A number above one

Let $y>1$. Start at $c-i T$, walk up the original segment, then go left to $-U+i T$, down to $-U-i T$, and back to the start. For $U>0$ this is a positively oriented rectangle. The residue theorem gives one after division by $2pi i$.

#plate[
  #grid(columns:2,column-gutter:14pt,align:center+horizon,
    plot(-2.6,1.3,-1.55,1.55,xunit:30pt,
      bands: ((wash,((-2.3,-1.35),(.94,-1.35),(.94,1.35),(-2.3,1.35))),),
      paths: ((accent,((.94,-1.35),(.94,1.35))),(muted,((.94,1.35),(-2.3,1.35),(-2.3,-1.35),(.94,-1.35)))),
      points: ((rust,2.8pt,((0,0),)),),
      labels: ((-.33,-.38,[0]),(.68,-.38,[$c$]),(-1.84,-.38,[$-U$]),(-1.14,.73,[$arrow.l$]),(-1.13,1.8,[$y>1$]))),
    plot(-.5,3.4,-1.55,1.55,xunit:30pt,
      bands: ((wash,((.94,-1.35),(3.15,-1.35),(3.15,1.35),(.94,1.35))),),
      paths: ((accent,((.94,-1.35),(.94,1.35))),(muted,((.94,1.35),(3.15,1.35),(3.15,-1.35),(.94,-1.35)))),
      points: ((rust,2.8pt,((0,0),)),),
      labels: ((-.33,-.38,[0]),(.68,-.38,[$c$]),(2.85,-.38,[$U$]),(2,.73,[$arrow.r$]),(1.85,1.8,[$0<y<1$]))))
][Start upward on the dark vertical segment at $c$. The top edge runs toward the side of decay. Only the left rectangle captures the pole at zero.]

On the far side $abs(s)>=U$ and $abs(y^s)=y^(-U)$. The integral there, before normalization, has magnitude at most $(2T y^(-U))/U$. With $T$ fixed, this tends to zero as $U$ tends to infinity.

The top and bottom edges are different. They become long, but the denominator is at least $T$ in magnitude, so each edge contributes at most

$ frac(1,T)integral_(-U)^c y^sigma dif sigma
 = frac(y^c-y^(-U),T ln y)<=frac(y^c,T ln y). $

#pagebreak(weak: true)
== Second case. A number below one

If $0<y<1$, close to the right at $U>c$. The rectangle is now clockwise, but contains no pole. Its integral is zero in either orientation. The distant side has bound $(2T y^U)/U$, which tends to zero. The horizontal integrals have the bound

$ frac(1,T)integral_c^U y^sigma dif sigma
 = frac(y^c-y^U,T abs(ln y))<=frac(y^c,T abs(ln y)). $

Add the two horizontal bounds and divide by $2pi$. Let $bold(1)_(y>1)$ be one for $y>1$ and zero otherwise.

#idea[The cutoff estimate][
  For $y>0$, $y!=1$ and $c,T>0$,
  $ abs(K_(c,T)(y)-bold(1)_(y>1)) <= frac(y^c,pi T abs(ln y)). $
  Thus at each fixed $y!=1$ the kernel converges to the required test as $T$ tends to infinity.
]

== Exactly at the jump

Set $s=c+i t$. Now $y=1$ gives $y^s=1$ independently of $s$. The imaginary part of $1/(c+i t)$ is odd in $t$ and cancels between opposite heights. Therefore

$ K_(c,T)(1)=frac(1,2pi) integral_(-T)^T frac(c,c^2+t^2) dif t
  =frac(1,pi)arctan(T/c). $

The limit is $1/2$. A vertical integral counts an entry exactly at the threshold with half its weight in this limit. For a sum indexed by integers we will put the threshold halfway between consecutive indices.

#worked[A three-term experiment][
  Take $F(s)=2+3 dot 2^(-s)+5 dot 3^(-s)$. Integrate $F(s)x^s/s$ from $c-i T$ to $c+i T$ and divide by $2pi i$. Linearity gives
  $ 2K_(c,T)(x)+3K_(c,T)(x/2)+5K_(c,T)(x/3). $
  At $x=5/2$ the three arguments are above, above and below one. The limit is $2+3=5$. At $x=2$ the middle weight is halved and the limit becomes #box[$2+3/2=7/2$].
]

#pagebreak(weak: true)
== A moving threshold

Suppose a classmate replaces $y$ by $1+1/T$ and tries to use the estimate to prove the kernel tends to one. Its denominator has a factor $T$, but $T ln(1+1/T)$ tends to one. The upper bound on the error approaches $1/pi$ for a fixed $c$. The estimate by itself leaves a nonvanishing uncertainty.

#plate[
  #table(columns:4,
    [$T$], [$y=2$], [$y=1.1$], [$y=1+1/T$],
    [10], [0.0918], [0.3674], [0.3674],
    [100], [0.0092], [0.0367], [0.3231],
    [1000], [0.0009], [0.0037], [0.3188])
][Rounded upper bounds $y/(pi T abs(ln y))$ at $c=1$. Only the last column changes the evaluation point with the height.]

Each $y=x/n$ in the application has a different distance from the jump. The next lesson budgets the errors together, with special care for those $n$ closest to $x$.

#practice[
+ Show that $K_(c,T)(y)$ is real for real $y>0$. Write it as an integral from 0 to $T$ involving sine and cosine.
+ For $y=1/2$ and $c=1$, give a sufficient integer $T$ to make $abs(K_(c,T)(y))<10^(-3)$.
+ What fails if we close to the left when $0<y<1$?
+ In the three-term experiment, compute the limit at $x=1,3,4$. Which values of $x$ produce a limit of exactly 5?
+ Show that if $abs(u)<=1/2$ then $abs(ln(1+u))>=(2abs(u))/3$. How does this constrain the cutoff error near one?
][
+ The values at $t$ and $-t$ after substitution are conjugates. Add their real parts to get $frac(y^c,pi) integral_0^T frac(c cos(t ln y)+t sin(t ln y),c^2+t^2)dif t$.
+ The target step is zero. The upper bound $1/(2pi T ln 2)$ is less than $10^(-3)$ for $T=230$, since $1000/(2pi ln 2)$ is about $229.6$.
+ At $-U$ the factor $y^(-U)$ grows exponentially. The bound on the far side grows, and the horizontal estimates also lose decay. The contour identity is still true but we cannot discard those three integrals by this argument.
+ At 1 the answer is $2/2=1$. At 3 it is $2+3+5/2=15/2$. At 4 it is $2+3+5=10$. The full weight of the second entry and none of the third give 5 precisely on $2<x<3$.
+ The derivative of $ln v$ on $[1/2,3/2]$ is at least $2/3$. Apply the mean value theorem between 1 and $1+u$. For $0<abs(u)<=1/2$ the bound becomes at most $(3(3/2)^c)/(2pi T abs(u))$, displaying the cost of approaching the jump.
]

= Recover a staircase from a series

We will add the cutoff tests of Lesson 14 with weights $Lambda(n)$. How can we control infinitely many errors at once?

== Place the cutoff between jumps

Take $x=N+1/2$ for an integer $N>=4$. Put $c=1+1/(ln x)$ so $1<c<2$ and $x^c=e x$. This secures absolute convergence while keeping the numerator of order $x$. For $T>=4$ write
$ I(x,T)=frac(1,2pi i) integral_(c-i T)^(c+i T) D(s)frac(x^s,s) dif s. $

On this finite segment the sum of absolute values of the integrand terms is at most $x^c D(c)/c$. Indeed, $abs(s)>=c$ and $D(c)=sum Lambda(n)n^(-c)$ converges. Integrating term by term yields
$ I(x,T)=sum_(n>=1) Lambda(n) K_(c,T)(x/n). $

#worked[Put every term on the same footing][
  Since $x$ is a half-integer, $x/n$ is never one, and $n<x$ selects exactly the terms in $psi(x)$. The kernel estimate gives
  $ abs(I(x,T)-psi(x))
     <=frac(1,pi T)sum_(n>=1)frac(Lambda(n)(x/n)^c,abs(ln(x/n))). $
  Aim for a bound of order $x(ln x)^2$ on the sum. The denominator can be small only when $n$ is close to $x$, so separate that range.
]

== The distant terms

For $n<=x/2$ or $n>=2x$, $abs(ln(x/n))>=ln 2$. These terms together contribute at most
$ frac(x^c,ln 2)D(c)=O(x ln x) $
to the sum. Here we used the pole expansion $D(c)=1/(c-1)+O(1)$ as $c$ decreases to one. The reciprocal gap $1/(c-1)$ is exactly $ln x$.

#pagebreak(weak: true)
== The terms close to the cutoff

Now $x/2<n<2x$. We have $(x/n)^c<=4$ and $Lambda(n)<=ln(2x)$. By the mean value theorem for $ln u$ between $x$ and $n$, some intermediate $v$ satisfies
$ abs(ln(x/n))=abs(x-n)/v>=abs(x-n)/(2x). $

This leaves a sum of reciprocal distances. The half-integer choice keeps the smallest distance at $1/2$. There can be at most two integers at each distance.

#plate[
 #plot(-3.85,3.85,-.88,1.2,xunit:38pt,yunit:31pt,axes:false,
   paths: ((muted,((-3.8,0),(3.8,0))),(rust,((0,-.12),(0,1.05)))),
   points: ((accent,2.7pt,((-3.5,0),(-2.5,0),(-1.5,0),(-.5,0),(.5,0),(1.5,0),(2.5,0),(3.5,0))),),
   labels: ((0,1.39,[$x$]),(-.5,-.52,[$N$]),(.5,-.52,[$N+1$]),
    (-.5,.56,[$1/2$]),(.5,.56,[$1/2$]),(-1.5,.56,[$3/2$]),(1.5,.56,[$3/2$]),
    (-2.5,.56,[$5/2$]),(2.5,.56,[$5/2$]),(-3.5,.56,[$7/2$]),(3.5,.56,[$7/2$])))
][The upper labels measure distance to the cutoff. Bounding each pair together produces a harmonic sum.]

All distances under consideration are less than $x$. Therefore
$ sum_(x/2<n<2x) frac(1,abs(x-n))
   <= 2 sum_(j=0)^ceil(x) frac(1,j+1/2)
   <= 4 +2 sum_(j=1)^ceil(x) 1/j. $

The final sum is at most $1+ln(ceil(x))$ by comparison with an integral. Multiplying by $8x ln(2x)$ gives the desired bound for the nearby terms. Together with the distant terms and the outside factor, we obtain the following formula.

#idea[Truncated Perron formula for prime powers][
  For $x=N+1/2$, $N>=4$, $c=1+1/(ln x)$ and $T>=4$,
  $ psi(x)=frac(1,2pi i) integral_(c-i T)^(c+i T)
        D(s)frac(x^s,s) dif s+O((x (ln x)^2)/T). $
  The constant is independent of $x$ and $T$. The derivation uses absolute convergence and elementary estimates. RH has yet to enter this formula.
]

#pagebreak(weak: true)
== Choose a height for a purpose

Increasing $T$ reduces the truncation error. It also lengthens the integral. From Lesson 13 we anticipate a bound of order $x^b (ln T)^2$ for the new vertical side after shifting, under RH. This slow dependence on height leaves considerable freedom.

#plate[
 #table(columns:3,
  [Height], [Truncation error], [Shifted side under RH],
  [$ln x$],[$O(x ln x)$],[$O_delta (x^b (ln ln x)^2)$],
  [$sqrt(x)$],[$O(sqrt(x)(ln x)^2)$],[$O_delta (x^b (ln x)^2)$],
  [$x$],[$O((ln x)^2)$],[$O_delta (x^b (ln x)^2)$])
][Use these comparisons for sufficiently large $x$, with $b=1/2+delta$ fixed. Two horizontal sides are still to be estimated.]

#worked[Why a half-integer is harmless][
  For $u=20.99$ choose $x=20.5$. Both counts include exactly the indices 1 through 20. An estimate for $psi(x)-x$ therefore gives one for $psi(u)-u$ after adding $x-u=-0.49$. In general $x=floor(u)+1/2$ costs at most $1/2$ in the main term.
]

#practice[
+ Replace $c$ by $1+2/(ln x)$. Find $x^c$ and the leading term of $D(c)$ as $x$ grows. Does the error order change?
+ At $x=10.5$, list the integers in the nearby range. Which distances from $x$ occur only once there?
+ Give a bound using the single estimate $abs(x-n)>=1/2$ on all nearby terms. Compare it with the harmonic argument.
+ Choose $T=x^(1/3)$. Find the order of the truncation error. Is this estimate enough to reach a target exponent $0.55$?
+ Suppose the coefficients in place of $Lambda(n)$ obey $abs(a_n)<=1$. Repeat the estimates and find a bound on the truncation error.
][
+ We get $x^c=e^2 x$ and $D(c)=(ln x)/2+O(1)$. Eventually $c<=2$, so the nearby bound is unchanged and the distant bound differs by a constant factor. The error is still $O((x (ln x)^2)/T)$.
+ Here $5.25<n<21$, giving 6 through 20. Both sides occur up through distance $4.5$, using the pair 6 and 15. Only 16 through 20 contribute at distances $5.5,6.5,7.5,8.5,9.5$.
+ Each reciprocal distance would be at most two, with $O(x)$ terms. This gives $O((x^2 ln x)/T)$ after the other factors. Pairing distances replaces one factor $x$ by $ln x$.
+ The bound is $O(x^(2/3)(ln x)^2)$. Its exponent already exceeds $0.55$. A greater height or a sharper estimate is needed for this route.
+ For distant terms use $sum abs(a_n)n^(-c)<=zeta(c)=O(ln x)$. For nearby terms the factor $ln(2x)$ is replaced by one. Both contributions are now $O(x ln x)$ before division by $pi T$, giving $O((x ln x)/T)$.
]

= Move the line of integration

Assume RH, fix $0<delta<=1/4$, and keep
$ b=1/2+delta, quad x=N+1/2, quad c=1+1/(ln x) $
with $N>=4$ an integer. The line at $c$ gives the approximate count. The line at $b$ gives the desired smaller exponent. We will connect them by an equality.

== Inventory the poles first

Consider $J(s)=D(s)x^s/s$. Inside the rectangle $b<=Re s<=c$, $abs(Im s)<=T$, the exponential $x^s$ is holomorphic and never zero. The denominator $s$ cannot vanish there. The pole of $zeta$ at one gives $D$ a simple pole with residue one. Under RH the zeros are all outside the rectangle. Thus, for any $T>=4$,
$ "Res"_(s=1) J(s)=1 dot frac(x^1,1)=x. $

#plate[
  #plot(.1,1.75,-1.1,1.1,xunit:154pt,yunit:57pt,axes:false,
    bands:((wash,((.7,-1),(1.45,-1),(1.45,1),(.7,1))),),
    paths:((muted,((.5,-1.1),(.5,1.1))),
      (accent,((.7,-1),(1.45,-1),(1.45,1),(.7,1),(.7,-1)))),
    points:((rust,3pt,((1,0),)),),
    labels:((.5,-1.27,[$1/2$]),(.7,-1.27,[$b$]),(1.45,-1.27,[$c$]),
      (1,-.22,[1]),(1.06,.86,[$arrow.l$]),(1.06,-.85,[$arrow.r$]),
      (.8,.38,[$arrow.b$]),(1.34,.38,[$arrow.t$]),
      (1.62,.99,[$c+i T$]),(1.62,-.99,[$c-i T$])))
][The right side goes up and the left side goes down on the positive circuit. The dot alone contributes the main term. The gray line marks real part one half.]

Write $I_a$ for the integral of $J$ up a vertical segment at real part $a$ from height $-T$ to $T$, divided by $2pi i$. Write $B$ and $U$ for the normalized bottom and upper integrals in the directions shown. The residue theorem gives
$ I_c+U-I_b+B=x, quad I_c=x+I_b-U-B. $

The plus sign before $I_b$ in the second equation comes from reversing the left edge. The term $x$ comes from a residue, with no estimate involved.

#pagebreak(weak: true)
== The three error terms

Lesson 13 gives $I_b=O_delta (x^b (ln T)^2)$. Each horizontal side has length at most two. Along it, $abs(x^s)<=x^c=e x$, $abs(s)>=T$ and $abs(D(s))=O_delta (ln T)$. Hence
$ abs(B)+abs(U)=O_delta (frac(x ln T,T)). $

The truncation error in Lesson 15 still belongs to the original line. Combining the estimates gives
$ psi(x)-x &= O_delta (x^b (ln T)^2)
          + O_delta (frac(x ln T,T)) \
          &quad + O(frac(x(ln x)^2,T)). $

#worked[Make one choice and check every term][
  Choose $T=x$. The first bound becomes $O_delta (x^b (ln x)^2)$. The second becomes $O_delta (ln x)$ and the third $O((ln x)^2)$. Both smaller terms can be absorbed into the first. Thus
  $ psi(x)-x=O_delta (x^(1/2+delta)(ln x)^2). $
  For an arbitrary large real $u$ choose $x=floor(u)+1/2$. We have $psi(u)=psi(x)$ and $abs(x-u)<=1/2$. Since $x/u$ tends to one, the same bound holds with $u$ in place of $x$.
]

== Spend a little of the exponent

Let the requested exponent be $1/2+epsilon$ with $epsilon>0$. Set $delta=min(epsilon/2,1/4)$. Now #box[$epsilon-delta>0$] and $(ln x)^2=O_epsilon (x^(epsilon-delta))$. This absorbs the two logarithms.

#idea[First equivalence][
  Combining this conclusion with Lesson 10 gives the theorem
  $ "RH" quad ⇔ quad
    psi(x)=x+O_epsilon (x^(1/2+epsilon))
    quad "for every" epsilon>0. $
  In one direction an error integral rules out poles. In the other direction the absence of zeros permits a contour move and gives bounds along its edges.
]

A more precise target such as $O(sqrt(x)(ln x)^2)$ would require finer control. In our estimate the constant depends on $delta$ through the disk radii and the compact part of the vertical line. Setting $delta$ equal to zero would lose both controls.

#pagebreak(weak: true)
== What happens when a contour crosses a zero?

Set aside RH. Move the line to a positive real part $a<1$, keeping all four sides free of zeros of $zeta$. This is a finite rectangle. In addition to the pole at 1, suppose there are zeros $rho$ in its interior, of multiplicities $m_rho$. Each produces the residue
$ -m_rho frac(x^rho,rho) $
by the logarithmic derivative calculation. For this contour the exact identity is
$ I_c=x-sum_rho m_rho frac(x^rho,rho)+I_a-U-B. $

The sum uses distinct zeros inside the rectangle. Writing $rho=beta+i gamma$, the power $x^rho=x^beta e^(i gamma ln x)$ oscillates in $ln x$. The exponent $beta$ controls its amplitude. This explains the model error in Lesson 10.

#worked[Combine a conjugate pair][
  Since $x$ is real and positive, the terms at $rho$ and $overline(rho)$ are conjugates. Together their contribution is
  $ -2m_rho Re(frac(x^rho,rho))=
    -frac(2m_rho x^beta,abs(rho))cos(gamma ln x-arg rho). $
  The phase shift comes from division by $rho$. The minus sign comes from the logarithmic derivative. No passage to an infinite sum over zeros is needed.
]

#practice[
+ Redo the three error estimates with $T=sqrt(x)$. Does the proof of the equivalence still work?
+ A target exponent is $0.51$. Give a value of $delta$ and explain the remaining margin for logarithms.
+ If the left line has real part $0.4$ and the rectangle contains exactly one conjugate pair of simple nontrivial zeros on the critical line, write the exact residue contribution including the pole at one.
+ For one conjugate pair at height $gamma>0$, by what factor must $x$ increase to repeat the phase? How does the amplitude change?
+ Why is it unsafe to send $T$ to infinity in the finite identity without further bounds?
][
+ The vertical contribution is $O_delta (x^b (ln x)^2)$, the horizontal contribution $O_delta (sqrt(x)ln x)$, and truncation $O(sqrt(x)(ln x)^2)$. The first dominates for $b>1/2$. For sufficiently large $x$, $T>=4$ and the same proof works.
+ Take $epsilon=0.01$ and $delta=0.005$. Then $b=0.505$ and $(ln x)^2/x^0.005$ tends to zero. This supplies the remaining margin.
+ With $rho=1/2+i gamma$, the sum of residues is $x-x^rho/rho-x^overline(rho)/overline(rho)=x-2Re(x^rho/rho)$.
+ A full turn means $gamma ln(x_"new"/x)=2pi$. Thus $x$ grows by $e^((2pi)/gamma)$ and the amplitude by $e^((2pi beta)/gamma)$.
+ The horizontal edges might approach poles, the vertical estimates depend on height, and a growing rectangle includes more zeros. To pass to a limit we must control the other integrals and prove convergence of the ordered sums, or specify a suitable limiting procedure with proof.
]

= From weighted jumps to actual primes

Our theorem concerns $psi$, which counts prime powers with logarithmic weights. A reader who asks “How many primes are there up to $x$?” wants $pi(x)$. Two steps separate the counts, and each step has to preserve our error exponent *in both directions*.

#plate[
  #table(columns: 4,
    [Count], [Jump at 5], [Jump at 8], [Jump at 9],
    [$psi$],[$ln 5$],[$ln 2$],[$ln 3$],
    [$theta$],[$ln 5$],[0],[0],
    [$pi$],[1],[0],[0])
][Discarding higher powers takes out the last two jumps. Removing the logarithmic weights turns the first jump into one.]

== Remove all higher powers

Lesson 5 gave $psi(x)-theta(x)=O(sqrt(x)ln x)$. For every $epsilon>0$ this is $O_epsilon (x^(1/2+epsilon))$. By subtraction or addition the family of error estimates for $psi(x)-x$ is therefore equivalent to the same family for $theta(x)-x$.

== Which smooth function should replace the count?

For $x>=2$, set
$ Li(x)=integral_2^x frac(dif t,ln t). $
We use the normalization $Li(2)=0$. Other conventions can differ by a constant, harmless for these error estimates. The function has derivative $1/(ln x)$. This is the local weight needed to undo the factor $ln p$ in $theta$.

Recall the partial summation identity proved in Lesson 6,
$ pi(x)=frac(theta(x),ln x)+integral_2^x frac(theta(t),t(ln t)^2)dif t. $

Replace $theta(t)$ by its main term $t$. Since
$ frac(dif,dif t) (t/(ln t))=1/(ln t)-1/(ln t)^2, $
the result of this replacement is $Li(x)+2/(ln 2)$. Keeping this constant makes the identity work even at $x=2$.

#pagebreak(weak: true)
== Unweight the primes

Write $R(x)=theta(x)-x$ and $P(x)=pi(x)-Li(x)$. Subtraction gives the exact relation

$ P(x)=frac(2,ln 2)+frac(R(x),ln x)
       +integral_2^x frac(R(t),t(ln t)^2)dif t. $

For any fixed $a>0$, a bound $abs(R(t))<=C t^a$ for $t>=2$ gives
$ abs(integral_2^x frac(R(t),t(ln t)^2)dif t)
   <= frac(C,(ln 2)^2) integral_2^x t^(a-1) dif t
   = O(x^a). $
The other terms obey this bound too. Thus $R(x)=O(x^a)$ implies #box[$P(x)=O(x^a)$].

== Put the weights back

For each prime $p<=x$, write $ln p=ln x-integral_p^x frac(dif t,t)$. Summing over primes and interchanging a finite sum and an integral gives

$ theta(x)=pi(x)ln x-integral_2^x pi(t) frac(dif t,t). $

By the product rule, the derivative of $Li(x)ln x$ is $1+Li(x)/x$. Integrating from 2 gives the companion formula

$ x-2=Li(x)ln x-integral_2^x Li(t) frac(dif t,t). $

#worked[Track the constant and the exponent][
  Subtract the two identities. As $theta(x)-(x-2)=R(x)+2$, we obtain
  $ R(x)=P(x)ln x-integral_2^x P(t) frac(dif t,t)-2. $
  If $P(x)=O(x^a)$ with $a>0$, the integral is $O(x^a)$ but the first term costs $O(x^a ln x)$. To obtain an exponent $1/2+epsilon$, first use the bound for $P$ with #box[$a=1/2+epsilon/2$]. The factor $ln x=O_epsilon (x^(epsilon/2))$ fits the remaining margin.
]

#idea[Second equivalence][
  RH is equivalent to $pi(x)=Li(x)+O_epsilon (x^(1/2+epsilon))$ for every $epsilon>0$. We use a family of exponents because one conversion can cost a logarithm.
]

#pagebreak(weak: true)
== Why the prime number theorem needs a refinement

Can we use $x/(ln x)$ in place of $Li(x)$ in the second equivalence? The two have the same leading order. Their difference, however, is
$ Li(x)-x/(ln x)=integral_2^x frac(dif t,(ln t)^2)-2/(ln 2). $
For $x>=4$ just the interval $[x/2,x]$ contributes at least $x/(2(ln x)^2)$. This is eventually much larger than $x^0.6$, since $x^0.4/(ln x)^2$ tends to infinity.

Under RH the error about $Li(x)$ is $O(x^0.6)$, so the error about $x/(ln x)$ cannot also be $O(x^0.6)$. A first-order asymptotic can be an inadequate center for a more precise error statement.

#worked[Check the endpoint before trusting a formula][
  At $x=2$, $pi(2)=1$, $theta(2)=ln 2$ and $Li(2)=0$. Our formula gives #box[$P(2)=2/(ln 2)+(ln 2-2)/(ln 2)=1$]. In reverse it gives $R(2)=ln 2-2$. Missing either constant would break this check.
]

#practice[
+ Replace $Li(x)$ throughout by $Li(x)+7$. Why does the equivalence survive? Which term in the exact expression for $P$ changes?
+ Derive $theta(x)=pi(x)ln x-integral_2^x pi(t)frac(dif t,t)$ at $x=5$ by directly evaluating the integral on its two intervals.
+ Starting with $P(x)=O(x^0.53)$, what bound does the reverse calculation give for $psi(x)-x$? Can you guarantee $O(x^0.54)$?
+ Prove $Li(x) tilde.op x/(ln x)$ by estimating the discrepancy integral separately before and after $sqrt(x)$.
+ Suppose $abs(psi(x)-x)<=C sqrt(x)(ln x)^2$ for large $x$. Deduce $P(x)=O(sqrt(x)ln x)$ directly, without enlarging the exponent.
][
+ A fixed constant is absorbed by every power bound here. In the exact forward identity replace $2/(ln 2)$ by $2/(ln 2)-7$. The quantities involving $R$ are unchanged.
+ From 2 to 3 the count is one, then up to 5 it is two, apart from endpoints. Thus the integral is $ln(3/2)+2 ln(5/3)$. Subtract it from $3 ln 5$ to get $ln 2+ln 3+ln 5=theta(5)$.
+ We get $R(x)=O(x^0.53 ln x)$. Higher powers add $O(sqrt(x)ln x)$, so the same bound holds for $psi(x)-x$. Since $ln x=O(x^0.01)$ this implies $O(x^0.54)$.
+ Up to $sqrt(x)$ the integral is $O(sqrt(x))$. Above that point $ln t>=(ln x)/2$, giving $O(x/(ln x)^2)$. Both terms and the constant are $o(x/(ln x))$. The ratio therefore tends to one.
+ The higher powers cost less, so $R(t)=O(sqrt(t)(ln t)^2)$. Then $R(x)/(ln x)=O(sqrt(x)ln x)$. The integral in the forward relation is bounded by a constant times $integral_2^x t^(-1/2)dif t=O(sqrt(x))$. The first bound dominates.
]

= Can cancellation be too strong?

Our last problem returns to the Möbius function from Lesson 2. Define the running total
$ M(x)=sum_(n<=x) mu(n) quad (x>=1). $
Its terms are $1$, $0$ and $-1$. A prime square dividing $n$ forces $mu(n)=0$. For a squarefree integer, the sign records the parity of its number of distinct prime factors. How thoroughly can the signs cancel?

#plate[
  #let steps=(1,-1,-1,0,-1,1,-1,0,0,1,-1,0,-1,1,1,0,-1,0,-1,0,1,1,-1,0,0,1,0,0,-1,-1,-1,0,1,1,1,0,-1,1,1,0)
  #let total=0
  #let dots=()
  #let ps=((0,0),)
  #for (j,a) in steps.enumerate() {
    ps.push((j+1,total))
    total+=a
    ps.push((j+1,total))
    dots.push((j+1,total))
  }
  #plot(0,41,-4.3,1.3,xunit:7.35pt,yunit:22pt,
    paths:((accent,ps),),
    points:((rust,1.65pt,dots),),
    labels:((-1.8,1,[1]),(-1.8,0,[0]),(-1.8,-2,[$-2$]),(-1.8,-4,[$-4$]),
      (10,.58,[10]),(20,.58,[20]),(30,.58,[30]),(40,.58,[40]),(6,-3.62,[$M(x)$])))
][Through 40 the count returns to zero after falling to $-4$. Check the three rises at 33, 34 and 35 by factoring those integers.]

Two proposals might seem compatible with a small sample.

+ For every $epsilon>0$, $M(x)=O_epsilon (x^(1/2+epsilon))$.
+ The quotient $M(x)/sqrt(x)$ tends to zero.

The second claim implies the first. Before reading on, try to show that the first would imply RH. Then decide how you might test the stronger claim at the boundary itself.

== An integral for the reciprocal

By the reciprocal series and the cumulative sum formula, for $Re s>1$,
$ frac(1,zeta(s))=s integral_1^infinity M(x)x^(-s-1) dif x. $
Absolute convergence is immediate from $abs(mu(n))<=1$. The sign changes in the coefficients do not disturb the identity.

#pagebreak(weak: true)
== Follow the first proposal into the strip

Suppose $M(x)=O(x^a)$ for some fixed $0<a<1$. As in Lesson 10 the integral is holomorphic for $Re s>a$. In that region $1/zeta$ must agree with it as a meromorphic function. At the pole of $zeta$ the reciprocal has a zero, which causes no difficulty. At any zero of $zeta$ it would have a pole. We conclude that no such zero lies in $Re s>a$.

Apply this to a family of bounds with $a=1/2+epsilon$ for arbitrarily small positive $epsilon$. They exclude all zeros with real part greater than one half. By reflection the first proposal implies RH.

== A boundary test

The second proposal, $M(x)=o(sqrt(x))$, has a further consequence. We need one estimate which also works for other counts. Let $A(x)$ be locally integrable and $A(x)=o(x^a)$ for some $a>0$. Fix a point $rho=a+i gamma$. For real $h>0$, define
$ B(h)=h integral_1^infinity A(x)x^(-rho-h-1) dif x. $

#worked[Prove that the boundary limit is zero][
  Choose any $eta>0$. Pick $X$ so large that $abs(A(x))<=eta x^a$ for $x>=X$. On the tail the absolute value of the contribution to $B(h)$ is at most
  $ eta h integral_X^infinity x^(-h-1) dif x=eta X^(-h)<=eta. $

  On $[1,X]$, the contribution has magnitude at most $h integral_1^X abs(A(x))x^(-a-1) dif x$, which tends to zero with $h$. Thus for small enough $h$ the whole magnitude is at most $2eta$. Since $eta$ was arbitrary, $B(h)$ tends to zero as $h$ decreases to zero.
]

The factor $h$ is deliberate. It exactly cancels the integral of $x^(-h-1)$ on $[1,infinity)$. At the same time it detects a possible simple pole at the point we are approaching.

#pagebreak(weak: true)
== Bring in the existence of zeros

Under the second proposal RH would follow from the first. Lesson 12 guarantees that a nontrivial zero exists. Choose one and write it as $rho=1/2+i gamma$. For every real $h>0$ the continued integral represents $1/zeta(rho+h)$, since $Re(rho+h)>1/2$. The boundary test with $A=M$ and $a=1/2$ gives

$ frac(h,zeta(rho+h))=(rho+h)B(h) arrow.r 0. $

But if $rho$ is a zero of order $m>=1$, write $zeta(s)=(s-rho)^m V(s)$ with $V(rho)!=0$. Then
$ frac(h,zeta(rho+h))=frac(h^(1-m),V(rho+h)). $
For $m=1$ this tends to the nonzero number $1/V(rho)$. For $m>1$ its magnitude tends to infinity. Both contradict the boundary test.

#idea[The conclusion is unconditional][
  The estimate $M(x)=o(sqrt(x))$ is impossible. We deduced the location of the zeros from the proposed estimate itself. We used no separate assumption of RH for this conclusion.
]

== One test, two kinds of pole

Compare the two integrals you have used. An upper bound on a summatory function gives an open half-plane of convergence. A little-$o$ estimate gives information at its boundary too.

#plate[
 #table(columns:3,align:center,
   [Function in the integral],[After multiplying by $s$],[Effect of a zero of order $m$],
   [$M(x)$],[$1/zeta(s)$],[Pole of order $m$],
   [$psi(x)-x$],[$D(s)-s/(s-1)$],[Simple pole, residue $-m$])
][In both rows integrate against $x^(-s-1)$ from 1 to infinity. The third column refers to a nontrivial zero of $zeta$.]

#pagebreak(weak: true)
== Final investigation

The problem below asks you to transfer the boundary argument, decide how much of a counting function must be sampled, and find the gap in a tempting proof. For each part, mark the first line that depends on a hypothesis and the point where it is discharged.

#practice[
+ Use the factorization of 30 to compute $mu(30)$ and explain the next five changes in $M$ at the integers 31 through 35. Compare your result with the graph.
+ If $M(x)=O(sqrt(x))$, what can you deduce about the location and multiplicity of every nontrivial zero? Repeat the boundary estimate with a fixed constant instead of $eta$.
+ Prove that $psi(x)-x=o(sqrt(x))$ is impossible. State the residue that contradicts the boundary test.
+ Suppose someone proves $abs(psi(n^2)-n^2)<=C n (ln n)^4$ at every sufficiently large integer $n$. Using only monotonicity between these samples, prove RH.
+ Change the samples to $n^3$ and assume an error bound $C n^(3/2)(ln n)^4$ there. What power bound for all $x$ follows from the same monotonicity argument? Which strip for the zeros does it give?
+ An argument claims that $psi(x)=x+o(x)$ proves RH by continuing the discrepancy integral. Identify the missing estimate. Supply an explicit function that is $o(x)$ but whose corresponding transform has a pole in the open critical strip to the right of one half.
][
+ Three distinct primes give $mu(30)=-1$. The prime 31 gives another decrease, $32=2^5$ gives no change, and $33=3 dot 11$, $34=2 dot 17$, $35=5 dot 7$ each give an increase. The values from 30 through 35 are $-3,-4,-4,-3,-2,-1$.
+ The estimate implies the first proposal, hence RH. For each zero on the line, the tail estimate now gives $abs(B(h))<=C+O(h)$. Thus $h/zeta(rho+h)$ stays bounded. The local factorization excludes all orders greater than one. Every nontrivial zero would have to be simple.
+ This error estimate implies all the bounds in Lesson 10, hence RH. Choose a zero $rho$ on the line by Lesson 12. For $s=rho+h$, the integral with $A(x)=psi(x)-x$ gives $h(D(s)-s/(s-1))=s B(h)$, which tends to zero. The rational term is regular at $rho$. The left side must tend to the residue $-m$ of $D$ there, a contradiction.
+ Take $n^2<=x<(n+1)^2$. The value $psi(x)$ lies between its two sampled values. The larger of the two absolute endpoint errors, plus $(n+1)^2-n^2=2n+1$, bounds $abs(psi(x)-x)$. This gives $O(sqrt(x)(ln x)^4)$, which implies RH by Lesson 10.
+ The endpoint errors are $O(sqrt(x)(ln x)^4)$, but the gap $3n^2+3n+1$ is $O(x^(2/3))$. Since the endpoint error is smaller in order, monotonicity gives $O(x^(2/3))$. Lesson 10 and reflection put all nontrivial zeros in $1/3<=Re rho<=2/3$.
+ The little-$o$ estimate at exponent one need not supply a smaller power. For example $A(x)=x^(3/4)$ is $o(x)$ but $s integral_1^infinity A(x)x^(-s-1)dif x=s/(s-3/4)$ for $Re s>3/4$. Its continuation has a pole at $3/4$. The missing step is a bound that gives convergence for every real part greater than $1/2$, or another valid continuation argument excluding such poles.
]

== Further reading

Compare the error term in Lesson 17 with #link("https://www.claymath.org/wp-content/uploads/2022/05/riemann.pdf",text(fill:accent)[Enrico Bombieri’s account of the Riemann hypothesis]) for the Clay Mathematics Institute. Track the normalization of the logarithmic integral and the strength of the bound in each formulation.

The NIST Digital Library of Mathematical Functions collects the #link("https://dlmf.nist.gov/25.4",text(fill:accent)[reflection formulas]) and the #link("https://dlmf.nist.gov/25.10",text(fill:accent)[distribution of zeros]). Compare the factors in its symmetric function with $xi$ in Lesson 9.
