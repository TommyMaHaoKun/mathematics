#import "../press.typ": *
#show: course.with("functional-analysis", 20, 24, [Which measurements of an unknown function let us recover it reliably when the data contain errors?])
#start[You know linear algebra over the reals and complex numbers, metric spaces, compactness, series, and Lebesgue integration including monotone convergence and Fubini’s theorem.][Prove the main theorems on bounded operators, solve integral and variational equations in Hilbert space, and find a sharp recovery bound for noisy measurements.]

= A choice of distance

Two instruments watch a signal $f$ for one second. One records its peak magnitude, the other the area under $abs(f)$. To test them, send the triangular pulse $p_n (t)=max(1-n t,0)$ on $[0,1]$ for successively larger positive integers $n$. Will both instruments report that the signal is getting small?

#plate[
  #image("../art/functional-analysis-pulse.svg", width: 96%, alt: "Triangles of height one and base one third or one fifteenth have areas one sixth or one thirtieth.")
][Both peaks are 1. The base shrinks by a factor of five from left to right. The area shrinks by the same factor.]

Let $C[0,1]$ denote the vector space of continuous scalar functions on the interval, with pointwise operations. Throughout, the field $bb(F)$ is $RR$ or $CC$ unless specified. Each instrument measures a norm on this space.

#idea[Normed vector space][
  A norm assigns each vector $x$ in a vector space $X$ a real number $norm(x)>=0$, zero exactly when $x=0$. For vectors $x,y$ and scalars $c$ it satisfies
  $ norm(c x)=abs(c) norm(x), quad norm(x+y)<=norm(x)+norm(y). $
  Distance is $d(x,y)=norm(x-y)$. Write $B(x,r)$ for the open ball of vectors at distance less than $r$ from $x$. The closed ball includes equality.
]

The triangle inequality for this distance follows by writing $x-z=(x-y)+(y-z)$. Comparing $x=(x-y)+y$ and the same relation with the roles reversed gives
$ abs(norm(x)-norm(y)) <= norm(x-y). $
Thus convergence $norm(x_n-x)->0$ guarantees $norm(x_n)->norm(x)$. Norms turn estimates of vector errors into estimates of scalar errors.

== Test the two instruments

The peak norm $norm(f)_infinity=max_(t in [0,1]) abs(f(t))$ exists by continuity and compactness. Homogeneity and definiteness are immediate. Bound $abs(f(t)+g(t))$ by the sum of the two peak norms at every point and then take the maximum.

#worked[Why area really is a norm here][
  Set $norm(f)_1=integral_0^1 abs(f(t)) dif t$. The scalar triangle inequality integrates, and a constant factor comes out in absolute value. Suppose $f(t_0)!=0$. Continuity gives a subinterval of positive length on which $abs(f(t))>=abs(f(t_0))/2$, even if $t_0$ is an endpoint. The area is then strictly positive.

  For arbitrary integrable functions the indicator of one point has zero area. This explains the convention in $L^1$ of identifying functions equal almost everywhere.
]

Since the interval has length one, $norm(f)_1<=norm(f)_infinity$. Hence uniform convergence implies convergence in area. A reverse estimate $norm(f)_infinity<=C norm(f)_1$ valid for every $f$ would give $1<=C/(2n)$ for every pulse. No fixed $C$ works. In particular $p_n$ converges to zero in one norm and stays at distance one in the other.

#worked[Which observations survive small errors?][
  Take $A(f)=integral_0^1 f(t) dif t$ and $E(f)=f(0)$. Then
  $ abs(A(f)-A(g))<=norm(f-g)_1, quad abs(E(f)-E(g))<=norm(f-g)_infinity. $
  Area control alone allows large errors in $E$. Indeed $sqrt(n) p_n$ has area $1/(2sqrt(n))$ and initial value $sqrt(n)$. A continuous readout for one model of error may be unstable under a change of norm.
]

== Sequences as vectors

Write $ell^infinity$ for bounded scalar sequences $x=(x_j)_(j>=1)$ with $norm(x)_infinity=sup_j abs(x_j)$. For $1<=p<infinity$, the space $ell^p$ consists of sequences with
$ norm(x)_p=(sum_(j=1)^infinity abs(x_j)^p)^(1/p)<infinity. $
For $p=1$ the triangle inequality follows by summation. Lesson 5 proves it for other finite $p$. Let $e_j$ have entry 1 in slot $j$ and zeros elsewhere. The finite linear combinations of these vectors form $c_(00)$, the eventually zero sequences.

#pagebreak(weak:true)
#worked[An infinite vector and its finite records][
  For $x in ell^p$ with finite $p$, let $P_N x=sum_(j=1)^N x_j e_j$. The error satisfies
  $ norm(x-P_N x)_p^p = sum_(j>N) abs(x_j)^p ->0. $
  Hence $c_(00)$ is dense in $ell^p$. Every vector is the norm limit of finite ones. In the peak norm the error is $sup_(j>N) abs(x_j)$. It tends to zero precisely for $x$ in the subspace $c_0$ of sequences tending to zero.

  The constant sequence $u=(1,1,...)$ has peak norm 1, and every finite record of it leaves peak error 1. Each fixed coordinate of $P_N u$ eventually equals the correct value. Checking one coordinate at a time misses errors that travel out to larger indices.
]

The distinction between an infinite vector and its first $N$ entries will matter when we reconstruct a signal. Truncation makes computation finite. To make the error small uniformly over a whole class of possible inputs, we need an estimate on their tails.

#practice[
+ Find the peak and area norms of $f(t)=2t-1$.
+ Show that every open ball in a normed space is convex. A set is convex when it contains the segment joining any two of its points.
+ For $x_j=1/j$ decide membership in $ell^1$, $ell^2$ and $ell^infinity$. Does the sequence tend to zero?
+ Give a sequence of vectors in $RR^2$ whose Euclidean norms converge but whose vectors diverge.
+ Suppose $f_n ->f$ in area and $g$ is continuous on $[0,1]$. Prove convergence of the integrals of $f_n g$. Is the same true of the integrals of $f_n^2$ when $f=0$?
+ If $sum_(j>=1) j^2 abs(x_j)^2 <= 1$, show $norm(x-P_N x)_2<=1/(N+1)$. Can equality occur?
][
+ The absolute value is at most 1 with equality at either endpoint. Two triangles of base $1/2$ and height 1 give total area $1/2$.
+ For $u,v in B(x,r)$ and $0<=t<=1$, subtract $x$ from $(1-t)u+t v$. The norm is at most $(1-t)norm(u-x)+t norm(v-x)<r$.
+ The harmonic sum diverges, so $x$ lies outside $ell^1$. The squares sum by comparison with the integral of $t^(-2)$ over $[1,infinity)$, giving $ell^2$ membership. Its peak is 1 and its entries tend to zero.
+ Take $((-1)^n,0)$. The norms are 1 while even and odd indices give distinct constant subsequences.
+ The absolute integral error is at most $norm(g)_infinity norm(f_n-f)_1$, which vanishes. For the second question use $f_n=sqrt(n) p_n$. Its area vanishes in the limit but $integral_0^(1/n) n(1-n t)^2 dif t=1/3$ for every $n$.
+ For $j>N$, each $abs(x_j)^2$ is bounded by $j^2 abs(x_j)^2/(N+1)^2$. Sum, then take the square root. The vector $e_(N+1)/(N+1)$ attains equality.
]

= Which limits stay in the space?

Suppose an iteration produces $x_1,x_2,...$ and we can prove that its late terms are close to one another. We may have no formula for the desired limit. A complete space allows us to establish existence before finding a description.

#plate[
  #image("../art/functional-analysis-cauchy.svg", width: 96%, alt: "The early terms are far apart. The final points shown lie inside a small disk and move closer together.")
][If a whole tail lies in an open ball of radius $epsilon/2$, the distance between any two terms of that tail is less than $epsilon$.]

#idea[Banach space][
  A sequence in a normed space $X$ is Cauchy if for each $epsilon>0$ there exists $N$ with $norm(x_m-x_n)<epsilon$ whenever $m,n>=N$. The space is complete, or Banach, when every Cauchy sequence converges in $X$.
]

Convergence implies the Cauchy property by a triangle through the limit. A Cauchy sequence is bounded. Take $epsilon=1$ and compare every late term with $x_N$, then enlarge the bound to include the finitely many earlier terms. A closed subspace of a Banach space is Banach because a Cauchy sequence in it converges in the ambient space and closedness retains its limit.

== Recover the limit one coordinate at a time

#worked[Completeness of the sequence spaces][
  Fix $1<=p<infinity$ and take a Cauchy sequence $x^((m))$ in $ell^p$. Since each coordinate error is at most the norm error, the $j$th entries converge to scalars $x_j$. Write $x=(x_1,x_2,...)$. We still need to prove that $x$ belongs to our space and that convergence holds in norm.

  #block(breakable:false)[
    Given $epsilon>0$, choose $N$ so the norm differences are below $epsilon$ for $m,n>=N$. Fix $m>=N$ and any finite $J$. Pass $n$ to infinity in the finite sum to obtain
  $ sum_(j=1)^J abs(x_j^((m))-x_j)^p
    = lim_(n->infinity) sum_(j=1)^J abs(x_j^((m))-x_j^((n)))^p <=epsilon^p. $
  Let $J$ grow. This shows $x^((m))-x in ell^p$ with norm at most $epsilon$. Subtracting this difference from $x^((m))$ proves $x in ell^p$. The same estimate gives norm convergence.
  ]

  For $ell^infinity$ take $n$ to infinity in each coordinate inequality $abs(x_j^((m))-x_j^((n)))<=epsilon$, then take the supremum in $j$. The bound is independent of $j$, giving the same conclusions.
]

The norm inequalities for finite $p$ used here are proved in Lesson 5 without invoking completeness. The distinction in this proof is the order of the limits. A bound on every partial sum survives the coordinate limit and then controls the infinite tail.

#worked[Completeness under the peak norm][
  If continuous $f_n$ are uniformly Cauchy on $[0,1]$, the numbers $f_n (t)$ converge for each $t$ to a value $f(t)$. Taking the limit in $abs(f_m (t)-f_n (t))<=epsilon$ as before gives uniform convergence. To prove continuity at $s$, bound
  $ abs(f(t)-f(s))<=2norm(f-f_m)_infinity+abs(f_m (t)-f_m (s)). $
  Choose $m$ first to make the first term small. Continuity of that one $f_m$ then controls the second for $t$ close to $s$. Thus $C[0,1]$ with its peak norm is Banach.
]

== Add infinitely many corrections

A vector series $sum_k u_k$ converges when its partial sums converge in norm. In a Banach space, $sum_k norm(u_k)<infinity$ suffices. The distance between two partial sums is bounded by the sum of the intervening norms, so the partial sums are Cauchy.

Conversely, suppose every such absolutely summable series converges in $X$. Given Cauchy $x_n$, choose strictly increasing $n_k$ so all terms from $n_k$ onward are within $2^(-k)$ of each other. Then
$ x_(n_1)+sum_(k=1)^infinity (x_(n_(k+1))-x_(n_k)) $
converges, and its partial sums are the chosen subsequence. A Cauchy sequence with a convergent subsequence converges to the same limit by the triangle inequality. This gives an equivalent test for completeness.

#pagebreak(weak:true)
#worked[An iteration with a known error][
  Suppose $norm(x_(k+1)-x_k)<=3/4^k$ for $k>=1$ in a Banach space. The vector series below converges because the norms of its terms have a finite sum. Its partial sums telescope, so
$ x=lim_(n->infinity) x_n=x_1+sum_(k=1)^infinity (x_(k+1)-x_k). $
The tail bounds the error by $norm(x-x_n)<=sum_(k=n)^infinity 3/4^k=4^(1-n)$. The same argument works for functions in the peak norm.
]

#worked[Build a continuous limit with many scales][
  On $[0,1]$ let $u_k (t)=2^(-k) sin(3^k t)$ for $k>=1$. The series of peak norms is at most $sum_(k>=1) 2^(-k)=1$, so the sum is continuous by completeness of the peak space. The uniform error after $N$ terms is at most $2^(-N)$. To guarantee an error below $0.001$ everywhere, ten terms suffice since $2^(-10)=1/1024$.

  Differentiating these terms would produce factors $(3/2)^k$. At zero the resulting terms grow, so the differentiated series diverges there. Convergence in a chosen norm controls exactly the errors measured by that norm.
]

#practice[
+ Show every complete subspace of a normed space is closed.
+ Prove $c_0$ is closed in $ell^infinity$ and hence complete.
+ Exhibit an absolutely summable series in $c_(00)$ with its peak norm whose sum escapes that space.
+ Construct continuous ramps converging in area to the step $1_([1/2,1])$ and prove $C[0,1]$ with the area norm is incomplete.
+ If $T:X->X$ has $norm(T u-T v)<=q norm(u-v)$ with $0<q<1$ on a Banach space, prove iteration from any starting point gives the unique fixed point.
][
+ If vectors of the subspace tend to $x$ in the ambient norm, they are Cauchy. They converge inside the subspace by completeness. Uniqueness of the ambient limit puts $x$ there.
+ For a uniform limit $x$ of members of $c_0$, choose one such member $u$ within $epsilon/2$ in peak norm. Its late entries have magnitude less than $epsilon/2$, so those of $x$ have magnitude less than $epsilon$.
+ Use $sum_(j>=1) 2^(-j) e_j$. The norms sum to 1. Coordinate convergence forces any limit to have every entry nonzero.
+ For $n>=2$ take zero up to $1/2-1/n$, rise linearly to 1 at $1/2$ and stay there. Area error is $1/(2n)$, so the ramps are Cauchy. Any continuous limit must equal the step almost everywhere and hence equal 0 everywhere on the open left half and 1 everywhere on the open right half. Continuity at $1/2$ fails.
+ Write $x_(n+1)=T x_n$ for $n>=0$. Induction gives $norm(x_(n+1)-x_n)<=q^n norm(x_1-x_0)$. Summing the differences gives convergence to $x$. The Lipschitz bound implies continuity, so $T x=x$. The distance between fixed points is at most $q$ times itself, forcing equality of the points.
]

= The compactness test for dimension

A bounded sequence in the plane has a convergent subsequence. In $ell^2$ each coordinate vector $e_j$ has norm one, yet
$ norm(e_j-e_k)_2=sqrt(2) quad (j!=k). $
No subsequence is Cauchy. Could this failure be particular to the geometry of $ell^2$? To answer, begin with a comparison of norms on finite-dimensional spaces.

#idea[Equivalent norms][
  Two norms $N_1$ and $N_2$ on the same vector space are equivalent if there are constants $0<c<=C<infinity$ with
  $ c N_1 (x)<=N_2 (x)<=C N_1 (x) $
  for every $x$. The inequalities applied to differences give the same convergent and Cauchy sequences for both norms.
]

#worked[Use the coordinate sphere][
  Let $v_1,...,v_d$ be a basis of $X$ with $d>=1$. For $t in bb(F)^d$ set $V t=sum_j t_j v_j$. Then
  $ norm(V t)<=norm(t)_infinity sum_j norm(v_j). $
  Consequently $t |-> norm(V t)$ is continuous in the ordinary coordinate norm by the reverse triangle inequality.

  The set $norm(t)_infinity=1$ is closed and bounded in a finite-dimensional real coordinate space, using real and imaginary parts if needed. It is compact. The continuous function just constructed attains a minimum $c$ there. Linear independence excludes zero, so $c>0$. Scaling gives $norm(V t)>=c norm(t)_infinity$ even at $t=0$.
]

Every norm on $X$ is therefore equivalent to the peak norm of its coordinate vector, and hence to every other norm. Coordinatewise completeness gives completeness of $X$. Every finite-dimensional subspace of any normed space is consequently closed. A closed bounded set in $X$ corresponds under $V$ to a closed bounded coordinate set and is compact. These conclusions hold also in dimension zero.

#pagebreak(weak:true)
== Find a direction beyond previous ones

In a Euclidean space we could choose a unit vector perpendicular to a proper subspace. A norm alone gives no inner product with which to test perpendicularity. The following distance argument captures the needed separation.

#plate[
  #image("../art/functional-analysis-riesz.svg", width: 96%, alt: "A circle centered at z touches a line M. A point u on the line is chosen close to the point of contact.")
][For $0<theta<1$, any $u$ close enough to achieving the infimum works. The Euclidean drawing has a nearest point, which the proof never requires.]

#worked[Riesz’s lemma][
  Let $M$ be a closed proper linear subspace of $X$ and let $0<theta<1$. Choose $z$ outside $M$. Write $d="dist"(z,M)=inf_(w in M) norm(z-w)$. This is positive because the complement of $M$ is open. Choose $u in M$ with $norm(z-u)<d/theta$.

  Set $s=norm(z-u)$ and $x=(z-u)/s$. Then $norm(x)=1$ and for all $w in M$,
  $ norm(x-w)=frac(norm(z-(u+s w)),s)>=d/s>theta. $
  The bound $d/s$ is independent of $w$. Thus the entire subspace is at distance greater than $theta$ from $x$.
]

#idea[Compact unit ball criterion][
  The closed unit ball of a normed space is compact if and only if the space is finite-dimensional.
]

One direction was proved by coordinates. For the other suppose $X$ is infinite-dimensional. Start with a unit vector $x_1$. After $k$ steps the span of $x_1,...,x_k$ is closed, finite-dimensional and proper. Riesz’s lemma with $theta=1/2$ gives a new unit vector more than $1/2$ from that span. Continuing yields a sequence in the closed ball with no Cauchy subsequence. A compact metric space would supply a convergent one.

#pagebreak(weak:true)
#worked[How many sensors would cover the ball?][
  A ball of radius $1/4$ can contain at most one member of that separated sequence. No finite choice of centers can cover the unit ball at this accuracy. In contrast, the coordinate cube $[-1,1]^d$ in the peak norm can be covered by $4^d$ closed balls of radius $1/4$. Divide each edge into four intervals and use the centers of the resulting cubes.
]

#worked[What a finite model buys][
  Consider a nonzero finite-dimensional subspace $M subset.eq C[0,1]$. Its peak unit sphere is compact by the coordinate argument. For each unit function $f$ pick $t_f$ with $abs(f(t_f))=1$. The sets $abs(g(t_f))>1/2$ are open in that sphere and cover it. Choose a finite subcover with sample times $t_1,...,t_k$. Scaling now gives
  $ norm(g)_infinity<=2 max_(1<=j<=k) abs(g(t_j)) quad (g in M). $
  If $M$ contains only zero, any single sample works. For all of $C[0,1]$ the same plan fails. Given any finite list of times we can place a continuous triangular pulse of height one in a gap between them, obtaining zero at every sample.
]

#practice[
+ Find the best constants comparing $norm(x)_1$ to $norm(x)_infinity$ on $bb(F)^d$ with $d>=1$.
+ Give a sequence Cauchy in one of the two norms of Lesson 1 on $C[0,1]$ and failing to be Cauchy in the other.
+ Show $ell^2$ is infinite-dimensional using only its coordinate vectors and linear independence.
+ In the real plane with the peak norm, compute the distance from $(3,1)$ to the line $y=x$. Exhibit a nearest point.
+ Show that any finite-dimensional proper subspace $M$ admits a unit vector at distance exactly 1 from $M$. Why does this strengthen Riesz’s lemma here?
][
+ One maximal coordinate contributes the peak, and each of the $d$ entries is bounded by it. Hence $norm(x)_infinity<=norm(x)_1<=d norm(x)_infinity$. The first coordinate vector and the all-ones vector attain the two bounds.
+ The pulses converge in area. At $t=1/(2n)$ the values of $p_n$ and $p_(2n)$ differ by $1/2$, excluding the peak Cauchy property.
+ If a finite linear combination of distinct $e_j$ equals zero, inspecting each corresponding coordinate shows its coefficient vanishes. There are independent families of arbitrarily large finite size.
+ Minimize $max(abs(3-t),abs(1-t))$. Since $2<=abs(3-t)+abs(1-t)$, the maximum is at least 1. Taking $t=2$ gives equality.
+ Take $z$ outside $M$. Any sequence of points approaching the distance infimum is bounded by the triangle inequality. Finite dimension gives a convergent subsequence in $M$ and continuity gives a minimizer $u$. Use the lemma’s calculation with $s=d$ to get a lower bound of 1. The zero vector is at distance 1, so the bound is attained.
]

= Linear maps and error amplification

An instrument doubles the horizontal component of a displacement and leaves the vertical component unchanged. What is its largest amplification factor? At a unit vector $(s,t)$ in the Euclidean plane, the squared output length is $4s^2+t^2=1+3s^2$. Its maximum is 4 at the ends of the horizontal diameter, giving an amplification factor of 2.

#plate[
  #image("../art/functional-analysis-operator.svg", width: 96%, alt: "A unit disk maps to a horizontal ellipse with semiaxes two and one. A circle centered at zero just encloses it.")
][The radius of the smallest closed ball centered at zero containing the image of the unit ball is the operator norm. The two panels use separate scales.]

#idea[Bounded operator][
  A linear map $T:X->Y$ of normed spaces is bounded if $norm(T x)<=C norm(x)$ for every $x$ and some finite $C>=0$. Its operator norm is
  $ norm(T)=sup_(norm(x)<=1) norm(T x). $
  Scaling shows this supremum is the least such $C$. For $X$ nonzero one can equivalently take the supremum over $norm(x)=1$.
]

If $T$ is bounded, $norm(T x-T y)<=norm(T) norm(x-y)$, so it is continuous. Conversely, continuity at zero gives a $delta>0$ such that $norm(u)<delta$ implies $norm(T u)<1$. For $x!=0$ take $u=(delta x)/(2norm(x))$. Linearity gives $norm(T x)<=(2norm(x))/delta$, proving boundedness. A linear map from a finite-dimensional domain is always bounded by applying the coordinate estimates of Lesson 3 to its basis images.

#pagebreak(weak:true)
== Three operators on familiar spaces

#worked[Shifts on sequences][
  The right shift $S$ on $ell^2$ sends $(x_1,x_2,...)$ to $(0,x_1,x_2,...)$. The left shift $L$ deletes the first entry. Summing squares gives
  $ norm(S x)=norm(x), quad norm(L x)^2=norm(x)^2-abs(x_1)^2. $
  Both have norm 1, since $L$ preserves the length of $e_2$. We have $L S=I$ but $S L x=x-x_1 e_1$. A left inverse alone leaves open the question of surjectivity.
]

#worked[Integration on continuous functions][
  On $C[0,1]$ in the peak norm set $(V f)(t)=integral_0^t f(s) dif s$. The estimate $abs((V f)(t))<=t norm(f)_infinity$ gives $norm(V)<=1$, and $f=1$ attains it at $t=1$.

  Integrate the bound once more. We get $abs((V^2 f)(t))<=(t^2 norm(f)_infinity)/2$. Induction gives $abs((V^k f)(t))<=frac(t^k,k!) norm(f)_infinity$. The constant input still attains equality at $t=1$, so $norm(V^k)=frac(1,k!)$.
]

#worked[Differentiate small errors][
  Let $D f=f'$ on the subspace $C^1 [0,1]$ of continuously differentiable functions, taking the peak norm on functions in the domain and range. For $f_n (t)=sin(n t)/n$ the input norm tends to zero, yet $f'_n (0)=1$. Thus $D$ is unbounded. Under the domain norm $norm(f)_infinity+norm(f')_infinity$ it has norm at most 1 by definition.
]

== The operators form a space

Write $cal(B)(X,Y)$ for the bounded linear maps with pointwise addition and scalar multiplication. Taking suprema in the triangle inequality shows the operator norm is a norm. For composable bounded operators,
$ norm(A B x)<=norm(A) norm(B x)<=norm(A) norm(B) norm(x), $
hence $norm(A B)<=norm(A) norm(B)$. Iterated integration shows that this inequality can be strict.

#worked[Completeness when the target is Banach][
  Take operator-norm Cauchy $T_n:X->Y$ with $Y$ Banach. For each fixed $x$ the values $T_n x$ are Cauchy, so define $T x=lim_n T_n x$. Passing to the limit in linear relations proves linearity. The norms $norm(T_n)$ are bounded by some $M$, giving $norm(T x)<=M norm(x)$.

  Given $epsilon>0$, choose $N$ with $norm(T_n-T_m)<epsilon$ for all $m,n>=N$. Let $m$ tend to infinity in $norm(T_n x-T_m x)<=epsilon norm(x)$. For $n>=N$ this gives $norm(T_n-T)<=epsilon$. Thus $cal(B)(X,Y)$ is Banach.
]

#pagebreak(weak:true)
== Extend a rule from finite inputs

Suppose $D$ is a dense linear subspace of $X$, $Y$ is Banach, and $T:D->Y$ is bounded and linear. Given $x in X$, choose $u_n in D$ with $u_n->x$. Then $T u_n$ is Cauchy and has a limit in $Y$. Other approximants $v_n->x$ in $D$ give the same limit since
$ norm(T u_n-T v_n)<=norm(T)norm(u_n-v_n)->0. $
Define $tilde(T)x$ to be this limit. Approximate linear combinations by the same combinations of approximants to obtain linearity. Taking limits in the bound gives $norm(tilde(T))<=norm(T)$. Equality follows by restriction to $D$. Continuity forces uniqueness.

#worked[An initially finite recipe][
  On finite sequences let $T x=sum_j 2^(-j)x_j$. The sum of the positive weights is 1, so $abs(T x)<=norm(x)_infinity$. Applying the rule to the first $N$ ones followed by zeros gives $1-2^(-N)$, so the norm equals 1. The rule extends uniquely to $c_0$ because finite sequences are dense there. On truncating $x in c_0$ we recover the same series formula in the limit.

  Density matters. Finite sequences miss the constant sequence by a distance of at least 1 in $ell^infinity$. Lesson 6 gives an extension theorem for scalar outputs even across such a gap, where uniqueness can fail.
]

#practice[
+ Compute the norm of the matrix with rows $(2,-1)$ and $(1,1)$ under the peak norms on input and output.
+ On $ell^2$ let $(D x)_j=d_j x_j$ for a bounded scalar sequence $d$. Prove $norm(D)=sup_j abs(d_j)$. Give a case with no maximizing unit vector.
+ Show $P_N x->x$ for every $x in ell^2$ while $norm(I-P_N)=1$ for all $N$.
+ Prove the kernel of a bounded operator is closed. Give an example of a bounded operator with nonclosed range.
+ Suppose $X$ is Banach and $norm(T x)>=c norm(x)$ for a bounded operator $T:X->Y$ and $c>0$. Show $T$ has closed range with a bounded inverse there.
][
+ If the input peak is at most 1, the two output magnitudes are at most 3 and 2. Input $(1,-1)$ reaches 3 in the first entry.
+ Sum squares and bound each $abs(d_j)$ by its supremum to obtain the upper bound. Testing $e_j$ gives each lower bound $abs(d_j)$. For $d_j=1-1/j$ the norm is 1 but every nonzero vector has at least one nonzero entry strictly shortened, hence strictly smaller output norm.
+ The tail sum of squares tends to zero. At any fixed $N$ deleting the first $N$ entries cannot increase the norm and preserves the norm of $e_(N+1)$.
+ A limit of vectors sent to zero is sent to zero by continuity. On $ell^2$ use $d_j=1/j$. Its range contains $c_(00)$ and thus is dense, but omits $(1/j)_(j>=1)$ since the required input of all ones lies outside $ell^2$.
+ The lower bound gives injectivity. If $T x_n->y$, then $norm(x_n-x_m)<=norm(T x_n-T x_m)/c$ makes the inputs Cauchy, so they converge to $x in X$ and $T x=y$. Thus the range is closed. Also $norm(x)<=norm(T x)/c$ gives inverse norm at most $1/c$.
]

= Linear observations and dual spaces

A signal may have infinitely many coordinates, but each observation returns just one scalar. A sensor that respects linear combinations and has a finite amplification factor is a continuous linear functional. Which such sensors can act on a given space of sequences?

#plate[
  #image("../art/functional-analysis-dual.svg", width: 96%, alt: "Parallel level lines of a real linear functional sweep across a disk. The last meeting the disk touches it at one point.")
][For a nonzero real functional on the Euclidean plane the largest level on the unit disk equals the norm. In infinite dimensions a supremum may go unattained.]

#idea[Continuous dual][
  The space $X^* = cal(B)(X,bb(F))$ is called the dual of $X$. It is Banach by completeness of the scalars, even if $X$ is incomplete. Pair a sequence of weights $a$ with a sequence $x$ using $sum_j a_j x_j$ whenever this series converges. The pairing is linear in $x$ over either field.
]

== The inequality that controls the pairing

For $1<p<infinity$ define $q$ by $1/p+1/q=1$. For $u,v>=0$, Young’s inequality $u v<=u^p/p+v^q/q$ follows by maximizing $u v-u^p/p$ over $u>=0$ for fixed $v$. Its derivative is $v-u^(p-1)$, so the maximum occurs at $u=v^(1/(p-1))$ and equals $v^q/q$.

#worked[Hölder and the triangle inequality][
  Given nonzero $x in ell^p$ and $a in ell^q$, put $u_j=abs(x_j)/norm(x)_p$, $v_j=abs(a_j)/norm(a)_q$ when $a!=0$. Sum Young’s inequality to get $sum_j u_j v_j<=1/p+1/q=1$. Thus
  $ sum_j abs(a_j x_j)<=norm(a)_q norm(x)_p, $
  also true if either sequence vanishes. The identical argument with integrals in place of sums gives the integral form.

  For finite sequences set $s=x+y$. Bound $abs(s_j)^p$ by $(abs(x_j)+abs(y_j)) abs(s_j)^(p-1)$ and sum. Hölder bounds the right side by
  $ (norm(x)_p+norm(y)_p) norm(s)_p^(p-1), $
  because $(p-1)q=p$. Divide if $s!=0$. The resulting triangle inequality is automatic when $s=0$. Apply the finite bound to each truncation of arbitrary $x,y in ell^p$ and let the length increase. This proves both membership and the triangle inequality for $x+y$.
]

== Identify every functional

Let $phi in (ell^p)^*$, with $1<p<infinity$. Define $a_j=phi(e_j)$. We know $phi(x)=sum_j a_j x_j$ for finite $x$. To test the weights beyond one coordinate, choose $s_j=overline(a_j)/abs(a_j)$ if $a_j!=0$ and $s_j=0$ otherwise. Multiplication by $s_j$ makes $a_j$ nonnegative real.

#worked[Force equality in the finite Hölder estimate][
  Use $x_j=s_j abs(a_j)^(q-1)$ through index $N$ and zero thereafter. Write $B=sum_(j<=N) abs(a_j)^q$. Since $(q-1)p=q$, we have
  $ B=abs(phi(x))<=norm(phi) B^(1/p), quad B^(1/q)<=norm(phi). $
  This holds also for $B=0$. Passing to the limit gives $a in ell^q$ and $norm(a)_q<=norm(phi)$. Hölder makes the pairing with $a$ continuous of norm at most $norm(a)_q$. Agreement on the dense finite sequences implies agreement on all of $ell^p$.
]

Conversely each $a in ell^q$ defines a functional by Hölder. Its weights are recovered by testing $e_j$, and the calculation shows its norm equals $norm(a)_q$. Thus the identification $(ell^p)^* = ell^q$ preserves norms and linear combinations.

#worked[Two endpoints with different test vectors][
  On $ell^1$, the bound $abs(a_j)=abs(phi(e_j))<=norm(phi)$ gives bounded weights. Conversely bounded weights work since $sum_j abs(a_j x_j)<=norm(a)_infinity norm(x)_1$. Density proves $(ell^1)^* = ell^infinity$ isometrically.

  On $c_0$ take the finite vector of phases $s_j$ through index $N$. Its peak norm is at most 1. Hence $sum_(j<=N) abs(a_j)<=norm(phi)$, so $a in ell^1$. These weights work on $c_0$ by the same absolute sum estimate. Density there gives $(c_0)^* = ell^1$ isometrically.
]

The coordinate proof stops at $ell^infinity$. A functional there could vanish on all finite vectors and still be nonzero. We will construct one next.

#pagebreak(weak:true)
== The cost of a prescribed reading

Suppose $a in ell^q$ has norm $A>0$ and $1<p<infinity$. How small can $norm(x)_p$ be if $sum_j a_j x_j=1$? Hölder forces $norm(x)_p>=1/A$. Use the phase convention above and set
$ x_j=frac(s_j abs(a_j)^(q-1),A^q). $
The sum is exactly one. The $p$th powers sum to $A^q/A^(p q)=A^(-p)$, so this input has the least possible norm.

#worked[One observation across infinitely many slots][
  Take $p=2$ and $a_j=2^(-j)$ from index 1. Then $A^2=sum_j 4^(-j)=1/3$. The input $x_j=3 dot 2^(-j)$ has norm $sqrt(3)$ and gives reading 1. Restricting the input to the first $N$ slots decreases the squared weight norm to $(1-4^(-N))/3$. The least input norm rises to $sqrt(3/(1-4^(-N)))$, giving an explicit price for truncation.
]

#practice[
+ Find the norm on $ell^2$ of $phi(x)=3x_1-4i x_2$ over $CC$ and a unit vector attaining it.
+ Does $sum_j x_j/j$ give a bounded functional on $ell^2$, on $ell^1$, and on $c_0$?
+ Prove $phi(x)=sum_j 2^(-j)x_j$ on $c_0$ has norm 1 without any attaining unit vector.
+ For $a in ell^infinity$, characterize when the corresponding functional on $ell^1$ attains its norm on a unit vector.
+ Show directly that $ell^p subset.eq ell^r$ with $norm(x)_r<=norm(x)_p$ whenever $1<=p<r<infinity$. Find a sequence showing strict inclusion.
][
+ The weight norm is $sqrt(9+16)=5$. Use $x=(3/5,4i/5,0,...)$ to get $phi(x)=5$ with unit length.
+ The weights are square summable and bounded, so the first two answers are yes. They have divergent absolute sum, excluding a bounded functional on $c_0$ by the finite phase test.
+ The weights sum to 1, giving norm 1 by the dual formula. Every peak unit vector has a tail of entries of magnitude below $1/2$. This loses a positive part of the weighted sum, so $abs(phi(x))<1$.
+ Attainment holds exactly when some $abs(a_j)$ equals $norm(a)_infinity$. Test $e_j$ for sufficiency. Otherwise any unit vector has a nonzero entry at which $abs(a_j x_j)<norm(a)_infinity abs(x_j)$. Summing yields strict inequality.
+ Divide a nonzero $x$ by its $p$-norm. Now every entry has magnitude at most 1, and its $r$th power is bounded by its $p$th power. Summation and rescaling give the claim. The sequence $x_j=j^(-1/p)$ belongs to $ell^r$ since $r/p>1$, while its $p$th powers form the harmonic series.
]

= Extend a linear functional

Suppose a scalar observation has been calibrated only on a subspace $M$ of possible inputs. An extension to all inputs must preserve linearity. Can we insist on its original error bound too? If $M$ is dense, continuity gives a unique answer. If $M$ is closed and proper, several choices may preserve the bound.

#idea[Hahn–Banach theorem for normed spaces][
  Let $M$ be any linear subspace of a normed space $X$ and let $f in M^*$. There is $F in X^*$ agreeing with $f$ on $M$ and satisfying $norm(F)=norm(f)$. No completeness assumption on $X$ or $M$ is needed.
]

== Choose a new value over the reals

Fix $z in X$ outside $M$, write $K=norm(f)$ and look for an extension to $M+RR z$ in the form $F(u+t z)=f(u)+t c$. The representation of each vector is unique. For $t=1$ the norm bound requires
$ -K norm(u+z)-f(u)<=c<=K norm(u+z)-f(u) $
for every $u in M$. For general nonzero $t$, divide by $abs(t)$ and use the same test at $u/t$. For $t=0$ we have the given bound.

#plate[
  #image("../art/functional-analysis-extension.svg", width: 96%, alt: "A row of possible lower bounds ends to the left of a row of upper bounds. A point c is chosen between the rows.")
][Every lower bound must be below or equal to every upper bound. The common interval can be a single point.]

#worked[Why the interval is nonempty][
  For any $u,v in M$ we have
  $ f(v)-f(u)<=K norm(v-u)<=K(norm(v+z)+norm(u+z)). $
  Thus each lower bound lies below or at each upper bound. Take $c$ equal to the finite supremum of the lower bounds. Restriction to $M$ guarantees norm $K$.
]

To extend over arbitrary dimension we use Zorn’s lemma, a set-theoretic principle. In a nonempty partially ordered set in which every chain has an upper bound, a maximal element exists. Here order all linear extensions bounded by $K$ by further extension. The original $f$ belongs. In a nonempty chain, the union of the domains is a subspace and the functions agree wherever both apply. Taking their union gives a linear extension with the bound, an upper bound for the chain. A maximal extension must have domain $X$ by the one-vector step.

== Recover a complex functional

For complex $X$ view it temporarily as a real space. Apply the real theorem to $g="Re" f$, bounded by $K$. Let $G$ denote its real-linear extension. Set
$ F(x)=G(x)-i G(i x). $
Real linearity and $F(i x)=i F(x)$ give complex linearity. On $M$ this recovers $f$, because $"Re" f(i x)=-"Im" f(x)$. For each $x$ choose $abs(alpha)=1$ so $alpha F(x)=abs(F(x))$. Then
$ abs(F(x))="Re" F(alpha x)=G(alpha x)<=K norm(x). $
This final rotation avoids losing a factor when estimating real and imaginary parts separately.

#worked[Recover the distance to a subspace][
  Let $M$ be closed and $z$ outside $M$, with $d="dist"(z,M)>0$. On $M+bb(F) z$ set $f(u+t z)=t d$. For $t!=0$ we have
  $ norm(u+t z)=abs(t) norm(z+u/t)>=abs(t)d, $
  and $f$ vanishes at $t=0$. Extend with norm at most one. Any functional $phi$ of norm at most one vanishing on $M$ satisfies $abs(phi(z))=abs(phi(z-u))<=norm(z-u)$ for all $u in M$. Thus $d$ is the maximum possible value of $abs(phi(z))$.

  In particular take $M$ to be the zero subspace. Each nonzero $z$ has a norm-one functional with $phi(z)=norm(z)$. Bounded observations separate any two distinct vectors by applying this fact to their difference.
]

#worked[A sensor invisible to every coordinate test][
  On the subspace of convergent sequences in $ell^infinity$, assign to each sequence its limit. This has norm one by the peak estimate and the constant input of ones. Extend to $ell^infinity$ by Hahn–Banach. The extension vanishes on $c_0$, so every $e_j$ gives zero, yet the constant input still gives one. No series of coordinate weights represents this sensor.
]

== Identify inputs that differ by an invisible vector

For closed $M$ form the quotient space $X slash M$ of cosets $[x]=x+M$. Add representatives and multiply them by scalars to define the vector operations. Changing a representative by an element of $M$ leaves the resulting coset unchanged. Set
$ norm([x])="dist"(x,M)=inf_(u in M) norm(x+u). $
This quantity depends only on the coset and vanishes exactly for $x in M$. Scaling representatives gives homogeneity. Adding representatives within $epsilon$ of the two infima and letting $epsilon$ decrease to zero proves the triangle inequality.

#worked[How a functional descends to a quotient][
  If $phi$ vanishes on $M$, its value is the same on all representatives, so $psi([x])=phi(x)$ defines a linear functional on the quotient. For each $u in M$, $abs(psi([x]))<=norm(phi)norm(x+u)$. Taking the infimum gives $norm(psi)<=norm(phi)$. Conversely $norm([x])<=norm(x)$ gives the opposite bound. This realizes the dual of the quotient as the subspace of $X^*$ vanishing on $M$, with the same norm.
]

#practice[
+ Extend $f(t,0)=t$ on the real plane with the sum norm $norm((s,t))_1=abs(s)+abs(t)$. Describe every norm-preserving extension.
+ Repeat for the peak norm. What changes?
+ Prove $norm(x)=sup_(norm(phi)<=1) abs(phi(x))$ with $phi in X^*$ and explain why the supremum is attained.
+ If $M$ is any subspace, show $z$ belongs to its closure exactly when every bounded functional vanishing on $M$ also vanishes at $z$.
+ On real convergent sequences extend the limit to $ell^infinity$ with norm one. Prove every such extension is positive, meaning $F(x)>=0$ for every entrywise nonnegative $x$.
+ Prove $X slash M$ is complete for Banach $X$ and closed $M$ using absolutely summable series.
][
+ Each extension has $F(s,t)=s+c t$. Its norm is $max(1,abs(c))$ by the triangle inequality and the two coordinate tests. All $c in [-1,1]$ work.
+ The norm becomes $1+abs(c)$, attained at $(1,1)$ for nonnegative $c$ or $(1,-1)$ for negative $c$. Only $c=0$ preserves the norm.
+ Every term is at most $norm(x)$ by boundedness. For nonzero $x$ apply the distance construction to the zero subspace. At zero even the zero functional attains the supremum.
+ Continuity forces vanishing on the closure. For $z$ outside it apply the distance construction to the closed subspace $overline(M)$. Its separating functional is nonzero at $z$.
+ For $0<=x_j<=1$ let $u$ be the all-ones vector. Then $norm(u-x)_infinity<=1$, so $1-F(x)=F(u-x)<=1$. Thus $F(x)>=0$. Scale any nonzero nonnegative $x$ by its peak norm to reduce to this case.
+ Given $sum_j norm([x_j])<infinity$, choose representatives $u_j$ with $norm(u_j)<=norm([x_j])+2^(-j)$. Then $sum_j u_j$ converges in $X$. The quotient map is linear with norm at most 1, so the image of that sum is the sum of the coset series. Apply Lesson 2.
]

= From individual to uniform bounds

A sequence of experiments uses bounded linear operators $T_n:X->Y$. For each fixed input $x$, the readings $norm(T_n x)$ stay bounded as $n$ varies. The bound could depend on $x$. Could the operators nevertheless amplify some unit inputs without limit?

The answer depends on completeness. On $c_(00)$ with the peak norm put $T_n x=n x_n$. Each fixed input has eventually zero readings, while $norm(T_n)=n$ by testing $e_n$. The domain is incomplete. To see what completeness buys, first consider a geometric question about closed sets.

#idea[Baire category theorem][
  If a nonempty complete metric space is the union of countably many closed sets, at least one of them has nonempty interior. Equivalently, a countable intersection of open dense subsets is dense.
]

#plate[
  #image("../art/functional-analysis-baire.svg", width: 96%, alt: "Successively smaller closed balls fit inside the preceding ones. Their centers converge to the common point marked in orange.")
][The balls shrink to one point. If the $n$th ball avoids a closed set $F_n$, their common point avoids every $F_n$.]

#worked[Construct a point in every open dense set][
  Let $U_1,U_2,...$ be open dense sets. In any nonempty open set $W$ choose a closed ball $B_0$ of positive radius. Its interior meets $U_1$ in a nonempty open set, so a closed ball $B_1$ of positive radius at most $1/2$ fits inside.

  Similarly put $B_n$ of radius $0<r_n<=2^(-n)$ inside $U_n$ and the interior of $B_(n-1)$. All later centers lie in $B_n$ of diameter at most $2^(1-n)$, so the centers are Cauchy. Their limit lies in every closed $B_n$, hence in $W$ and all the $U_n$.
]

If all the closed sets of a countable cover had empty interior, their complements would be open and dense. A common point in the complements would escape the cover. The nested balls prove the stronger density statement directly.

== A ball of uniformly controlled inputs

#idea[Uniform boundedness principle][
  Let $X$ be Banach and $Y$ normed. Suppose $cal(T) subset.eq cal(B)(X,Y)$ is a nonempty family with $sup_(T in cal(T)) norm(T x)<infinity$ for each $x in X$. Then $sup_(T in cal(T)) norm(T)<infinity$.
]

For each positive integer $k$ let
$ F_k={x in X : norm(T x)<=k " for all " T in cal(T)}. $
It is closed as an intersection of inverse images of closed balls under continuous maps. Pointwise boundedness says the $F_k$ cover $X$, even when the index family of operators is uncountable. Baire gives a ball $B(x_0,r) subset.eq F_k$ for some index $k$ and some positive radius $r$.

For $norm(h)<=1$, both $x_0$ and $x_0+(r/2)h$ belong to that ball. Subtract their images to obtain
$ r/2 norm(T h)<=2k, quad norm(T)<=(4k)/r. $
The estimate holds simultaneously for every operator in the family. This proof uses linearity to move one local bound to the origin and scale it to a unit ball.

#worked[Pointwise limits of operators][
  Let $X$ be Banach and $T_n in cal(B)(X,Y)$. If $T_n x$ converges for every $x$, put $T x=lim_n T_n x$. The limit is linear. Each sequence is bounded, so the principle gives $M=sup_n norm(T_n)<infinity$. Taking limits yields $norm(T x)<=M norm(x)$. On $ell^2$, coordinate truncations converge this way to $I$ even though their operator-norm distances from $I$ are all one.
]

#worked[Find a continuous function with large readings][
  Let $D_n f=n(f(1/n)-f(0))$ on $C[0,1]$ with the peak norm. Then $norm(D_n)<=2n$. A function rising linearly from $-1$ to 1 on $[0,1/n]$ and remaining 1 attains this bound. Uniform boundedness therefore forces some single continuous input to have unbounded readings. The example $f(t)=sqrt(t)$ gives $D_n f=sqrt(n)$.
]

#pagebreak(weak:true)
#worked[Detect square summability from every test][
  Suppose a scalar sequence $a$ satisfies convergence of $sum_j a_j x_j$ for every $x in ell^2$. Is $a$ necessarily square summable? For each $N$ let $F_N x=sum_(j=1)^N a_j x_j$. Lesson 5 gives
  $ norm(F_N)=sqrt(sum_(j=1)^N abs(a_j)^2). $
  For each $x$, convergence bounds the partial sums $F_N x$. Uniform boundedness puts a common upper bound on the displayed norms. The increasing partial sums of squares therefore converge. This argument obtains the coefficient condition without assuming in advance that the limiting observation is continuous.
]

#practice[
+ In the incomplete space $c_(00)$, show that the subspaces of vectors supported on the first $N$ entries form a countable cover by closed sets with empty interior.
+ If $a_n$ are scalars and $(a_n x_n)$ is bounded for every $x in c_0$, prove $sup_n abs(a_n)<infinity$.
+ Let $X$ be Banach and $cal(T) subset.eq cal(B)(X,Y)$ with $sup_(T in cal(T)) norm(T)=infinity$. Show that the inputs with unbounded readings form a dense set.
+ Prove a Banach space with a countable algebraic spanning set is finite-dimensional.
+ Suppose $T_n in cal(B)(X,Y)$ have uniformly bounded norms and converge pointwise on a dense subset of $X$. Assuming $Y$ is Banach, prove pointwise convergence everywhere. Do you need $X$ complete?
][
+ Each subspace is finite-dimensional, hence closed, and their union is $c_(00)$. Any ball around a member contains a small nonzero perturbation in slot $N+1$ outside that subspace.
+ Use $T_n x=a_n x_n$ on the Banach space $c_0$. Its norm equals $abs(a_n)$ by the peak bound and the input $e_n$. Apply uniform boundedness.
+ Each $F_k$ has empty interior since a ball in it would bound every operator norm. The open dense complements have dense intersection by Baire, exactly the inputs with unbounded readings.
+ The increasing finite spans are closed and cover the space. One contains an open ball by Baire. Subtract its center and scale to see this span contains every vector.
+ For a dense test point $u$, bound $norm(T_n x-T_m x)$ by $2M norm(x-u)+norm(T_n u-T_m u)$ with $M=sup_n norm(T_n)$. Choose $u$ close, then $m,n$ large. The resulting Cauchy sequence converges in $Y$. This proof needs no completeness of $X$.
]

= When an inverse is bounded

An equation $T x=y$ can have a unique solution for every $y$ and still raise a practical question. How much does $x$ change under small changes of $y$? For bounded linear bijections between Banach spaces a second use of Baire supplies a global estimate.

#idea[Open mapping theorem][
  Let $X,Y$ be Banach spaces and $T:X->Y$ a bounded linear surjection. Then $T$ maps open sets to open sets. In particular some ball about zero in $Y$ lies in the image of the open unit ball in $X$.
]

== First reach a dense set in a ball

Write $U=B_X (0,1)$. Surjectivity gives $Y=union.big_(n>=1) T(n U)$. Baire in $Y$ yields $n>=1$ and a ball $B_Y (y_0,r)$ contained in $overline(T(n U))$, the closure of that image. For $norm(y)<r$, approximate $y_0+y$ and $y_0$ separately by points of $T(n U)$. Differences approximate $y$ by points of $T(2n U)$ since the differences of the inputs have norm below $2n$. Divide by $2n$ to get
$ B_Y (0,rho) subset.eq overline(T(U)), quad rho=r/(2n)>0. $
This is an approximation statement. The approximating inputs might have no convergent subsequence. We can choose a different approximation that converges by summing small corrections.

#plate[
  #image("../art/functional-analysis-open.svg", width: 96%, alt: "A chain of arrows labeled with images of correction vectors approaches the target y. Dashed gaps connect partial sums to the target.")
][The arrows add in the output space. We choose the input arrows small enough that their norms form a summable series.]

#worked[Remove the closure][
  Take $norm(y)<rho/2$. Scaling the inclusion by $1/2$, choose $norm(x_1)<1/2$ with $norm(y-T x_1)<rho/4$. Use the inclusion scaled by $1/4$ to find $norm(x_2)<1/4$ whose image leaves error below $rho/8$. Inductively choose
  $ norm(x_k)<2^(-k), quad norm(y-sum_(j=1)^k T x_j)<rho 2^(-k-1). $
  Completeness of $X$ gives $x=sum_(j>=1) x_j$. We have $norm(x)<=sum_j norm(x_j)<1$, with strictness already from $x_1$. Continuity gives $T x=y$. Thus $B_Y (0,rho/2) subset.eq T(U)$.
]

For any open set $G$ and any $x in G$, some $x+s U$ with $s>0$ lies in $G$. Its image contains $B_Y (T x,s rho/2)$, proving openness. If $T$ is bijective, this says $T^(-1)$ is continuous and hence bounded. This conclusion is the bounded inverse theorem.

#worked[How to estimate distance to a solution][
  Suppose $T$ is surjective, possibly with nonzero kernel $M$. It induces $A:X slash M -> Y$ by $A([x])=T x$. This is well-defined and bijective. It is bounded since $norm(T x)<=norm(T)norm(x+u)$ for every $u in M$. The kernel is closed, so the quotient is Banach by Lesson 6.

  The bounded inverse theorem now gives a constant $C$ with $norm([x])<=C norm(T x)$. For an exact solution $x_0$ and a candidate $v$, subtract $x_0$. The distance from $v$ to the entire solution set satisfies
  $ "dist"(v,x_0+M)<=C norm(T v-y). $
  A residual estimate controls what can be identified even when many solutions are possible.
]

== Closed graphs

A linear map $A:X->Y$ has closed graph if $x_n->x$ and $A x_n->y$ imply $A x=y$. This says that $G={(x,A x):x in X}$ is closed in the product space with norm $norm((x,y))=norm(x)+norm(y)$. For Banach $X,Y$ this product is Banach by taking limits separately.

#worked[Closed graph theorem][
  If $X,Y$ are Banach and $A$ is linear on all of $X$ with closed graph, $G$ is Banach. The coordinate projection $P:G->X$ is a bounded linear bijection, so its inverse is bounded. Compose that inverse with the bounded second-coordinate projection. The resulting map is $A$, proving it bounded. Conversely every bounded operator has closed graph by continuity.
]

#pagebreak(weak:true)
Differentiation with domain $C^1 [0,1]$ inside $C[0,1]$ and both coordinates in peak norm illustrates the domain restriction. If $f_n->f$ and $f'_n->g$ uniformly then $f(t)=f(0)+integral_0^t g(s) dif s$ by passage to the limit. Hence $f'=g$. The graph is closed in the product of the two continuous function spaces. The examples $sin(n t)/n$ from Lesson 4 still show unboundedness. The theorem on $C[0,1]$ requires a map defined on the entire space.

#practice[
+ If $T$ is bijective and $B_Y (0,r) subset.eq T(U)$, prove $norm(T^(-1))<=1/r$.
+ Prove any two complete norms $N_1,N_2$ on the same vector space are equivalent if $N_1<=C N_2$.
+ Show the range of $D x=(x_j/j)_j$ on $ell^2$ is incomplete under the inherited norm. Why does the inverse on its range have no bound?
+ Prove $C^1 [0,1]$ is complete under the sum of the peak norms of a function and its derivative.
+ Let $T:X->Y$ be bounded between Banach spaces. Show that closed range is equivalent to an estimate $"dist"(x,ker T)<=C norm(T x)$ for all $x$ and some constant $C$.
][
+ For $norm(y)=1$ and $0<t<r$ we have $norm(T^(-1)(t y))<1$. Divide by $t$ and let $t$ increase to $r$. The zero space case is immediate.
+ The identity from the space with $N_2$ to the one with $N_1$ is a bounded bijection between Banach spaces. Boundedness of the inverse gives the missing estimate.
+ The range is dense and proper by Lesson 4 and thus cannot be complete. Its unit vectors $e_j$ have inverse images $j e_j$ with unbounded norms. Completeness of the target of $D$ is missing when it is made onto by restricting the target to its range.
+ The map $f |-> (f,f')$ is an isometry onto the closed graph just established. That graph is a closed subspace of a Banach product.
+ If the range is closed it is Banach. Apply the quotient estimate with this range as target. Conversely if $T x_n$ converges, the estimate makes $[x_n]$ Cauchy in the complete quotient. Its limit $[x]$ is mapped by the continuous induced operator to the given limit, putting it in the range.
]

= Orthogonality and nearest points

A norm tells us how far two candidates are apart. An inner product lets us ask whether a correction is perpendicular to the error. This extra geometry gives best approximations even when closed bounded sets fail to be compact.

#idea[Inner product and Hilbert space][
  An inner product $⟨x,y⟩$ on a real or complex vector space is linear in $x$, satisfies $⟨y,x⟩=overline(⟨x,y⟩)$ and has $⟨x,x⟩>0$ for $x!=0$. Thus it is conjugate-linear in $y$. Write $norm(x)=sqrt(⟨x,x⟩)$. A complete space for this norm is a Hilbert space.

  Vectors are orthogonal, written $x perp y$, if $⟨x,y⟩=0$. In that case expansion gives $norm(x+y)^2=norm(x)^2+norm(y)^2$.
]

#worked[Cauchy–Schwarz by removing one direction][
  For $y!=0$ put $c=⟨x,y⟩/norm(y)^2$. Then $x-c y$ is orthogonal to $y$. The squared norm of $x=(x-c y)+c y$ is
  $ norm(x-c y)^2+abs(c)^2 norm(y)^2. $
  Dropping the first term gives $abs(⟨x,y⟩)<=norm(x)norm(y)$. Equality occurs exactly when the vectors are linearly dependent, including the case $y=0$. Expanding $norm(x+y)^2$ and applying this bound to the real cross term proves the triangle inequality.
]

On $ell^2$ take $⟨x,y⟩=sum_j x_j overline(y_j)$. Absolute convergence follows from Hölder with $p=q=2$. On $L^2 [0,1]$ take $⟨f,g⟩=integral_0^1 f(t) overline(g(t)) dif t$, identifying functions equal almost everywhere. Integral Hölder justifies this product. Its norm is the usual square-integral norm.

#worked[Why the square-integrable functions are complete][
  By Lesson 2 take $sum_j norm(f_j)_2<infinity$ and choose measurable representatives. The functions $g_N=sum_(j<=N) abs(f_j)$ satisfy $norm(g_N)_2<=sum_j norm(f_j)_2$. Apply monotone convergence to $g_N^2$ to obtain $g=sum_j abs(f_j) in L^2$. In particular $g$ is finite almost everywhere.

  #block(breakable:false)[
    Thus $f=sum_j f_j$ exists almost everywhere and is bounded in magnitude by $g$. For the error after $N$ terms apply the same argument to the tail, giving
  $ norm(f-sum_(j=1)^N f_j)_2 <= sum_(j>N) norm(f_j)_2 -> 0. $
  The series test proves completeness.
  ]
]

== Best approximation without compactness

Let $C$ be a nonempty closed convex subset of a Hilbert space $H$, let $x in H$ and put $d=inf_(q in C) norm(x-q)$. Choose $p_n in C$ with $norm(x-p_n)->d$. To show these points converge we will use midpoints.

#plate[
  #image("../art/functional-analysis-projection.svg", width: 96%, alt: "Point x lies above a filled ellipse C. The nearest point p is at the top. A segment connects p to another point q of the ellipse.")
][Convexity lets us move from $p$ a short way toward any $q$ in the set. At a nearest point the squared distance cannot decrease on that move.]

#worked[Hilbert projection theorem][
  Expanding inner products gives the parallelogram identity
  $ norm(u+v)^2+norm(u-v)^2=2norm(u)^2+2norm(v)^2. $
  Use $u=x-p_n$, $v=x-p_m$. Their average has norm at least $d$, since the midpoint of $p_n,p_m$ belongs to $C$. Consequently
  $ norm(p_n-p_m)^2<=2norm(x-p_n)^2+2norm(x-p_m)^2-4d^2. $
  The right side tends to zero. Completeness gives a limit $p$, closedness gives $p in C$, and continuity gives $norm(x-p)=d$. Using two minimizers in the same inequality forces their distance to be zero.
]

For $q in C$ compare $p$ with $p+t(q-p)$ for $0<t<=1$. Subtract $norm(x-p)^2$, divide by $t$ and let $t$ decrease to zero. This gives
$ "Re" ⟨x-p,q-p⟩<=0. $
Conversely this inequality for all $q$ implies minimality by expansion of $norm(x-q)^2$. For a closed linear subspace $M$, take $q=p plus.minus v$ with $v in M$ and also $p plus.minus i v$ in the complex case. Then $x-p$ is orthogonal to every vector of $M$.

Write $M^perp$ for all vectors orthogonal to $M$. Each $x$ therefore has a unique decomposition $x=p+r$ with $p in M$ and $r in M^perp$. Uniqueness follows since $M inter M^perp$ contains only zero. The map $P_M x=p$ is linear by uniqueness, and Pythagoras gives $norm(P_M x)<=norm(x)$.

#worked[Constrain a signal to be nonnegative][
  In real $L^2 [0,1]$ let $C$ consist of functions nonnegative almost everywhere. The proposed nearest point to $f$ is $p(t)=max(f(t),0)$. It lies in $C$ and $abs(p)<=abs(f)$. For every $q in C$ the product $(f-p)(q-p)$ is zero where $f>=0$ and nonpositive elsewhere, so integration verifies the projection inequality. This also shows $C$ is closed. If $f$ is approached by elements of $C$, its nearest distance is zero and $f=p$ almost everywhere.

  Unlike projection onto a subspace, this operation is nonlinear. The constant inputs 1 and $-1$ are mapped to 1 and 0 respectively.
]

#practice[
+ For $x=(1,i)$ and $y=(1,1)$ in $CC^2$, calculate $⟨x,y⟩$, the projection of $x$ on the line through $y$ and the residual norm.
+ Show the peak norm on $RR^2$ cannot arise from an inner product.
+ Find the nearest constant function to $t^2$ in $L^2 [0,1]$ and its squared error.
+ Prove $M^perp$ is closed for any subset $M$ and $(M^perp)^perp=overline(M)$ when $M$ is a linear subspace.
+ Prove the nearest-point map onto a nonempty closed convex set is Lipschitz with constant 1.
][
+ With linearity in the first slot, $⟨x,y⟩=1+i$. Project to $((1+i)/2)y$. Its squared norm is 1, so the squared residual is $2-1=1$ and its norm is 1.
+ Take $u=e_1$ and $v=e_2$. The two squared norms on the left of the parallelogram identity sum to 2, while the right side is 4.
+ Project onto the unit function 1. The coefficient is $integral_0^1 t^2 dif t=1/3$ and the squared error is $1/5-1/9=4/45$ by orthogonality.
+ Each condition $⟨x,y⟩=0$ is closed in $x$ by Cauchy–Schwarz. Intersect over $y in M$. For a subspace, continuity gives $overline(M) subset.eq (M^perp)^perp$. Conversely project onto $overline(M)$ to write $x=p+r$. If $x perp M^perp$, then $0=⟨x,r⟩=norm(r)^2$, so $x=p$.
+ Let $p,q$ be nearest to $x,y$. We have $"Re" ⟨x-p,q-p⟩<=0$ and $"Re" ⟨y-q,p-q⟩<=0$. Add and rearrange to get $norm(p-q)^2<="Re" ⟨x-y,p-q⟩<=norm(x-y)norm(p-q)$. Divide when $p!=q$.
]

= From observations to adjoints

On a Hilbert space each vector $y$ defines a continuous functional $x |-> ⟨x,y⟩$. Cauchy–Schwarz bounds its norm by $norm(y)$, with equality by testing $y/norm(y)$ if $y!=0$. Do all bounded functionals arise this way?

#plate[
  #image("../art/functional-analysis-normal.svg", width: 96%, alt: "A line M is the kernel of a functional. A vector x splits into a component m along the line and a component tz normal to it.")
][Only the component perpendicular to the kernel contributes to the reading. The picture shows the real case.]

#worked[Riesz representation theorem for Hilbert spaces][
  Let $phi in H^*$. The zero functional is represented by zero. Otherwise $M=ker phi$ is a closed proper subspace. Pick $u$ outside it. Subtract $P_M u$ and normalize the nonzero difference to obtain a unit $z in M^perp$ with $phi(z)!=0$.

  For any $x$, the vector $m=x-t z$ with $t=frac(phi(x),phi(z))$ lies in $M$. Taking inner products with $z$ gives $t=⟨x,z⟩$. Hence
  $ phi(x)=phi(z)⟨x,z⟩=⟨x,overline(phi(z))z⟩. $
  Thus $y=overline(phi(z)) z$ represents $phi$ and $norm(y)=norm(phi)$. If two vectors represent the same functional, test their difference against itself to see they coincide.
]

In a complex space the correspondence from $y$ to the functional is conjugate-linear. The convention of linearity in the first slot accounts for the conjugate in the formula.

#worked[Represent a time average][
  On $L^2 [0,1]$ let $phi(f)=2 integral_0^(1/2) f(s) dif s$. The representing vector is $2 dot 1_([0,1/2])$ with norm $sqrt(2)$. The least norm input giving reading one is $1_([0,1/2])$. Its norm $1/sqrt(2)$ meets the Cauchy–Schwarz lower bound.

  Point evaluation is a different matter. It is undefined on general $L^2$ classes since a change at one point leaves the class unchanged. Even on continuous inputs, the triangular pulses have initial value 1 with squared norm $1/(3n)$. The evaluation has no bounded extension for this norm.
]

== Move an operator across the inner product

#idea[Hilbert space adjoint][
  For bounded $T:H->K$ between Hilbert spaces, its adjoint is the unique bounded operator $T^*:K->H$ satisfying
  $ ⟨T x,y⟩_K=⟨x,T^* y⟩_H $
  for all $x in H,y in K$. An operator on $H$ is self-adjoint if $T=T^*$.
]

For fixed $y$, the left side is a bounded linear functional of $x$ with norm at most $norm(T) norm(y)$. Riesz representation gives $T^* y$ and $norm(T^* y)<=norm(T)norm(y)$. Conjugate-linearity in the second slot on both sides and uniqueness give linearity of $T^*$. Taking complex conjugates and reversing the two vectors gives $(T^*)^*=T$. Applying the norm bound twice gives $norm(T^*)=norm(T)$.

#worked[Two adjoints by direct calculation][
  For the right shift on $ell^2$,
  $ ⟨S x,y⟩=sum_(j>=1) x_j overline(y_(j+1))=⟨x,L y⟩. $
  Thus $S^*=L$. For $V f(t)=integral_0^t f(s) dif s$ on $L^2 [0,1]$, integral Cauchy–Schwarz gives $abs((V f)(t))<=sqrt(t)norm(f)_2$, hence boundedness. Fubini gives
  $ ⟨V f,g⟩=integral_0^1 f(s) overline(integral_s^1 g(t) dif t) dif s. $
  Absolute integrability follows by bounding the integral of the absolute product over the square by $norm(f)_2 norm(g)_2$. Thus $(V^* g)(s)=integral_s^1 g(t) dif t$.
]

== Test whether a range is dense

A vector $y$ is orthogonal to the range of $T$ precisely when $⟨x,T^* y⟩=0$ for every $x$, or $T^* y=0$. Taking the second orthogonal complement yields
$ overline("ran" T)=(ker T^*)^perp. $
Hence $T$ has dense range if and only if $T^*$ is injective. To conclude surjectivity we also need that the range is closed. The diagonal operator with entries $1/j$ has injective adjoint and proper dense range.

#worked[Closed range passes to the adjoint][
  Assume $T$ has closed range. Then for every $y in (ker T^*)^perp="ran" T$ we may choose a solution of $T x=y$ orthogonal to $ker T$, by subtracting the projection onto that kernel. Lesson 8 and the nearest-point formula give $norm(x)<=C norm(y)$ with a fixed positive $C$. Thus
  $ norm(y)^2=⟨T x,y⟩=abs(⟨x,T^* y⟩)<=C norm(y) norm(T^* y). $
  After cancellation this is a lower bound for $T^*$ on $(ker T^*)^perp$. Every output of $T^*$ is obtained from that subspace by subtracting the kernel component of the input. Since this subspace is complete, the lower bound gives closed range by Lesson 4. Applying the result to $T^*$ proves the converse as well.
]

#practice[
+ In $CC^2$ find the vector representing $phi(x)=x_1+i x_2$. Determine $ker phi$.
+ Verify $(A B)^*=B^* A^*$ for composable bounded operators between Hilbert spaces and $(c A)^*=overline(c)A^*$.
+ Prove $norm(T^* T)=norm(T)^2$.
+ On $L^2 [0,1]$ let $T f(t)=a(t) f(t)$ with bounded measurable $a$. Compute $T^*$. When is $T$ self-adjoint?
+ For $u,v in H$ set $T x=⟨x,u⟩ v$. Find its adjoint and norm, allowing zero vectors.
+ Suppose $T=T^*$ and $norm(T x)>=c norm(x)$ with $c>0$. Prove $T$ has a bounded inverse on all of $H$.
][
+ Take $y=(1,-i)$ so $overline(y_2)=i$. The equation $x_1=-i x_2$ describes the line spanned by $(-i,1)$.
+ Move $A$, then $B$ across the inner product to obtain $⟨A B x,y⟩=⟨x,B^* A^* y⟩$. For a scalar, $c⟨x,A^* y⟩=⟨x,overline(c) A^* y⟩$. Use uniqueness in each case.
+ The product estimate gives the upper bound. For a unit vector $x$, $norm(T x)^2=⟨x,T^* T x⟩<=norm(T^* T)$ by Cauchy–Schwarz. Take the supremum. The zero space is immediate.
+ The identity $a f overline(g)=f overline(overline(a)g)$ gives multiplication by $overline(a)$. Equality of the two operators on the constant function 1 forces $a$ real almost everywhere, which also suffices.
+ The adjoint is $T^* y=⟨y,v⟩ u$ since $⟨T x,y⟩=⟨x,u⟩⟨v,y⟩$. The norm is $norm(u) norm(v)$ by Cauchy–Schwarz and the input $u/norm(u)$ when $u!=0$. If either vector vanishes the operator is zero.
+ The lower bound gives injectivity, closed range and a bounded inverse on that range by Lesson 4. Self-adjointness gives $ker T^*$ trivial and hence dense range. Closedness makes it all of $H$.
]

= Coordinates and least squares

Suppose a simple recorder can retain only the coefficients of a line $a+b t$ from a curved signal $f(t)$ on $[0,1]$. We want to minimize the integral of $abs(f(t)-a-b t)^2$. Projection guarantees the best answer. An orthonormal coordinate system makes it easy to compute.

#plate[
  #image("../art/functional-analysis-affine.svg", width: 96%, alt: "The parabola t squared and the line t minus one sixth cross twice. The line lies above the parabola in the middle and below near both ends.")
][For $f(t)=t^2$ the best line balances the signed error and its first moment. A line through the endpoints would overestimate in the whole interior.]

An orthonormal family consists of unit vectors $u_j$ with $⟨u_j,u_k⟩=0$ when $j!=k$. The projection onto the span of the first $N$ is
$ P_N x=sum_(j=1)^N ⟨x,u_j⟩ u_j $
because the difference is orthogonal to every $u_j$ in the sum. The squared error is
$ norm(x-P_N x)^2=norm(x)^2-sum_(j=1)^N abs(⟨x,u_j⟩)^2. $
In particular the sum of the squared coefficient magnitudes is bounded by $norm(x)^2$. This is Bessel’s inequality.

== Construct the coordinates

Given independent $v_1,...,v_N$, normalize $v_1$ to get $u_1$. At each subsequent step subtract the projection of $v_j$ onto the span of its predecessors and normalize the residual. Independence keeps the residual nonzero. This Gram–Schmidt procedure preserves each successive span.

#worked[Fit the parabola][
  Apply the procedure to $1,t$ in real $L^2 [0,1]$. We get $u_1=1$ and a second direction $t-1/2$. Its squared norm is $1/12$, so $u_2=sqrt(12)(t-1/2)$. For $f(t)=t^2$,
  $ ⟨f,u_1⟩=1/3, quad ⟨f,u_2⟩=sqrt(12)(1/4-1/6)=1/sqrt(12). $
  The projection is $1/3+(t-1/2)=t-1/6$. The squared error is $1/5-1/9-1/12=1/180$. This also proves uniqueness, since any other line adds the squared distance between the two lines to this error.
]

== When infinitely many coordinates suffice

#idea[Orthonormal basis][
  An orthonormal family is a basis in the Hilbert space sense if its finite linear span is dense. Equivalently, only zero is orthogonal to every member. Indeed the orthogonal complement of the closed span is exactly the set of such vectors, so use the projection theorem.
]

For a countable orthonormal family, Bessel gives square summability of the coefficients. The projections $P_N x$ are Cauchy by the sum of the intervening coefficient squares. Their limit $p$ lies in the closed span, and $x-p$ is orthogonal to each $u_j$ since $x-P_N x$ already is for $N>=j$. Thus $p$ is the projection onto the closed span. For a basis this yields norm convergence and Parseval’s identity,
$ x=sum_(j=1)^infinity ⟨x,u_j⟩ u_j, quad norm(x)^2=sum_(j=1)^infinity abs(⟨x,u_j⟩)^2. $

#worked[Run the argument in reverse][
  Given $a in ell^2$, partial sums of $sum_j a_j u_j$ are Cauchy because the squared norm of each tail is the corresponding sum of $abs(a_j)^2$. Their limit has coefficients $a_j$ by continuity of inner products. For an infinite countable basis the coefficient map is therefore a linear isometry onto $ell^2$.
]

A metric space is separable if it has a countable dense subset. A separable Hilbert space has a finite or countable orthonormal basis. Process a dense sequence in order, omitting each vector whose residual after Gram–Schmidt is zero. The span of the accepted vectors contains the entire original sequence, so it is dense. Conversely rational linear combinations of a finite or countable basis, using rational real and imaginary parts, give a countable dense subset.

#worked[Check what a partial list misses][
  In $ell^2$ retain only $e_2,e_4,...$. The closed span consists of sequences zero on the odd slots, by truncation and continuity of each coordinate. For $x_j=2^(-j)$ the total squared norm is $1/3$. The squared norm captured is $sum_(k>=1)16^(-k)=1/15$. The missing squared norm is $4/15$. Infinitely many perpendicular unit vectors can still miss an entire closed subspace.
]

#worked[Point evaluation on the fitted model][
  In the two-dimensional space of affine functions there is a unique continuous representative of each $L^2$ class. For a fixed $s in [0,1]$ put
  $ k_s (t)=1+12(s-1/2)(t-1/2). $
  Expanding in $u_1,u_2$ gives $⟨g,k_s⟩=g(s)$ for every affine $g$. This space is an example of a reproducing kernel Hilbert space. The function $k_s$ represents evaluation at $s$. Its norm squared is $k_s (s)=1+12(s-1/2)^2$, so a unit error in the fitted signal can change an endpoint value by up to 2 but its midpoint value by at most 1.
]

#practice[
+ Verify directly that $r(t)=t^2-t+1/6$ is orthogonal to 1 and $t$.
+ Find the best affine approximation to $t^3$ on $[0,1]$ in the same norm.
+ For a countably infinite orthonormal family and $x in H$, prove $⟨x,u_j⟩->0$.
+ Show any orthonormal family in a separable Hilbert space is at most countable.
+ In $ell^2$ the vectors $v_j=e_j-e_(j+1)$ all have coordinate sum zero. Prove that their finite span is dense. Why does the apparent sum constraint disappear?
][
+ The integrals of $r$ and $t r$ are $1/3-1/2+1/6=0$ and $1/4-1/3+1/12=0$. These are the two inner products.
+ The coefficient against 1 is $1/4$. Against $u_2$ it is $sqrt(12)(1/5-1/8)=3sqrt(12)/40$. The line is $1/4+(9/10)(t-1/2)=9t/10-1/5$.
+ Their squared magnitudes have bounded partial sums by Bessel, so the series converges. Its terms tend to zero, hence so do the coefficients.
+ Distinct family members are distance $sqrt(2)$ apart. Balls of radius $1/2$ about them are disjoint. Each contains an element of a fixed countable dense set. Assign the first such element in an enumeration, obtaining an injection into a countable set.
+ Orthogonality to each $v_j$ forces consecutive entries equal. A constant sequence in $ell^2$ must be zero, so the closed span has zero orthogonal complement. Coordinate summation is unbounded on finite vectors in this norm. A vector of $N$ entries $1/N$ followed by zeros has sum one but norm $1/sqrt(N)$.
]

= Weak limits and moving coordinates

The vectors $e_n$ in $ell^2$ always have norm one. Yet every continuous linear functional tends to zero along this sequence. Indeed Riesz representation writes the reading as $⟨e_n,y⟩=overline(y_n)$ with $y in ell^2$, whose entries necessarily tend to zero.

#plate[
  #image("../art/functional-analysis-escape.svg", width: 96%, alt: "Rows for the second, fifth and eighth unit vectors each carry a single one. Test weights one over j decrease along the last row.")
][The same test vector $y_j=1/j$ gives readings $1/2,1/5,1/8$ on these unit vectors. A norm-one test vector attaining the full norm would have to change with each input.]

#idea[Weak and weak-star convergence][
  In a normed space $X$, a sequence $x_n$ converges weakly to $x$ if $phi(x_n)->phi(x)$ for every $phi in X^*$. Write $x_n ⇀ x$. In $X^*$, a sequence $phi_n$ converges weak-star to $phi$ if $phi_n (x)->phi(x)$ for every $x in X$.
]

The weak topology uses neighborhoods determined by finitely many tests $abs(phi_j (y-x))<epsilon$. The weak-star topology on the dual uses finitely many input vectors as tests. Norm convergence implies weak convergence by continuity. Weak limits are unique because the dual separates points. The opening example shows weak convergence need not preserve norms.

== A second dual

Let $X^(**)=(X^*)^*$ and define $J:X->X^(**)$ by $(J x)(phi)=phi(x)$. It is a linear isometry by the norm formula in Lesson 6. A space is reflexive if $J$ is onto. This is exactly when every bounded linear test on the dual is evaluation at an input.

#pagebreak(weak:true)
#worked[Reflexivity in two examples][
  Write $R y$ for the functional $x |-> ⟨x,y⟩$ on a Hilbert space $H$. For $F in H^(**)$, the map $y |-> overline(F(R y))$ is linear and bounded because $R$ is conjugate-linear and isometric. By Riesz it equals $⟨y,z⟩$ for some $z$. Thus $F(R y)=⟨z,y⟩=(R y)(z)$. Every functional is an $R y$, so $F=J z$.

  In contrast, $c_0^*=ell^1$ and $c_0^(**)=ell^infinity$ by Lesson 5. Under these pairings $J$ is the inclusion, as evaluation on the coordinate functionals confirms. The all-ones sequence is outside its image.
]

#worked[Weak convergence bounds the norms][
  If $x_n ⇀ x$, each sequence $(J x_n)(phi)$ converges, so it is bounded. Apply uniform boundedness to $J x_n$ on the Banach space $X^*$. We obtain $sup_n norm(x_n)<infinity$, even for incomplete $X$. Choose a functional of norm at most 1 with $phi(x)=norm(x)$. Then $abs(phi(x_n))<=norm(x_n)$ and passage to the lower limit gives $norm(x)<=liminf_n norm(x_n)$.
]

== Extract a convergent subsequence

Suppose $X$ is separable with dense sequence $d_1,d_2,...$, and $phi_n in X^*$ satisfy $norm(phi_n)<=1$. First pass to a subsequence for which the bounded scalars $phi_n (d_1)$ converge. Pass to a further subsequence for $d_2$, and continue. Take the $k$th member of the $k$th subsequence. Its tail after stage $j$ lies in the $j$th subsequence, so these diagonal choices converge at every $d_j$.

For any $x$, approximate by $d_j$. The difference between two selected functionals at $x$ is bounded by the absolute value of their difference at $d_j$ plus $2norm(x-d_j)$. Thus the selected readings are Cauchy everywhere. Their pointwise limit is linear and of norm at most 1 by passing to limits. This is weak-star convergence inside the closed dual ball.

#pagebreak(weak:true)
#worked[Compactness for separable preduals][
  On this ball the weak-star topology is given by the metric
  $ d(phi,psi)=sum_(j>=1) 2^(-j) min(1,abs(phi(d_j)-psi(d_j))). $
  The truncated scalar distances obey the triangle inequality, and density separates points. To fit inside a metric ball, first discard a sufficiently small tail and impose suitably small differences at the finitely many remaining $d_j$. Conversely, to control finitely many prescribed tests, approximate each input by a $d_j$ and make $d(phi,psi)$ small enough to control all those chosen coordinates. The bound of 1 on both norms controls the approximation errors.

  In metric spaces sequential compactness is compactness. The extraction therefore proves the Banach–Alaoglu theorem in this separable case.
]

A bounded sequence in a separable Hilbert space has a weakly convergent subsequence. Divide every $R x_n$ by the same positive bound on the norms, extract a weak-star convergent subsequence and undo the scaling. Riesz represents its limit by some $x$. The readings $⟨y,x_n⟩$ along this subsequence converge to $⟨y,x⟩$. Taking conjugates gives exactly the required weak tests.

#worked[Distinguish the two topologies on a dual][
  Regard $ell^1$ as the dual of $c_0$. For the coordinate weights $e_n$ the reading on each fixed input $x in c_0$ is $x_n->0$. This is weak-star convergence to zero. The larger class of all bounded tests on $ell^1$ includes the summation functional. It gives value 1 on every $e_n$, excluding weak convergence to zero. Reflexivity of the original space would make the two families of tests identical.
]

#practice[
+ In a finite-dimensional space prove weak convergence implies norm convergence.
+ Does $e_n$ converge weakly to zero in $c_0$? In $ell^infinity$? Use the restriction of a bounded linear functional to a smaller space.
+ Let $u_n$ be $n$ ones followed by zeros in $c_0$. Prove every bounded linear functional has convergent readings on $u_n$, yet there is no weak limit in $c_0$.
+ Prove that weak convergence and convergence of norms to the limit norm imply norm convergence in a Hilbert space.
+ Show every bounded sequence in any Hilbert space has a weakly convergent subsequence by reducing to a separable subspace.
][
+ Each coordinate functional in a finite basis is continuous by norm equivalence. The coordinates converge, hence so does the vector by Lesson 3.
+ On $c_0$ each functional has summable weights $a$, and $a_n->0$ gives weak convergence to zero. Each bounded functional on $ell^infinity$ restricts to a bounded functional on $c_0$ with the same peak norm on inputs. All $e_n$ lie in $c_0$, so they converge weakly to zero in either space.
+ The readings are partial sums of an absolutely convergent series of weights. Each coordinate test would force the corresponding entry of a weak limit to be 1. The all-ones vector lies outside $c_0$.
+ Expand $norm(x_n-x)^2=norm(x_n)^2+norm(x)^2-2"Re" ⟨x_n,x⟩$. The first term tends to $norm(x)^2$ and the last inner product tends to $norm(x)^2$, yielding zero.
+ The closed span of the sequence is separable by taking finite combinations with rational real and imaginary parts. It is Hilbert by closedness. Extract a weakly convergent subsequence there. Every ambient functional restricts to a bounded functional on that span, so the same convergence holds in the full space.
]

= Compact operators

Repeated averaging often makes a large family of irregular inputs much easier to approximate. For example, integrating a function with $abs(f)<=1$ on $[0,1]$ gives a function whose values change by at most the length of the intervening interval. A finite grid of samples now suffices for a uniform approximation.

#plate[
  #image("../art/functional-analysis-polygon.svg", width: 96%, alt: "A continuous integral curve is approximated by the broken line connecting seven equally spaced samples.")
][Here $(V f)(t)=0.084(1-cos((13 pi t)/4))+0.02t$. Its derivative has magnitude below one. Seven samples determine the dashed interpolant.]

#idea[Compact operator][
  A bounded linear operator $T:X->Y$ is compact if the image of every bounded sequence has a norm-convergent subsequence in $Y$. Equivalently the image of the unit ball has compact closure.
]

For the equivalence, compact closure supplies convergent subsequences after scaling bounded inputs. Conversely, approximate the $n$th member of a sequence from the closure by an image point within $1/n$. A convergent subsequence of the approximants yields one of the original sequence. Apply the metric characterization of compactness.

Every bounded finite-rank operator is compact because its range is finite-dimensional. The identity on an infinite-dimensional space fails by Riesz’s lemma. Composing a compact operator on either side with a bounded operator preserves compactness. Before the compact step bounded sequences stay bounded, and after that step convergent subsequences stay convergent.

== Obtain compactness by approximation

#worked[Operator-norm limits][
  Suppose compact operators $T_k:X->Y$ converge in operator norm to $T$, with $Y$ Banach. Given $norm(x_n)<=M$, extract successive subsequences so that images converge first under $T_1$, then $T_2$, and so on. Take diagonal choices $u_j$ as in Lesson 12. For every fixed $k$, the sequence $T_k u_j$ converges. Estimate
  $ norm(T u_j-T u_l)<=2M norm(T-T_k)+norm(T_k u_j-T_k u_l). $
  First choose $k$ large, then $j,l$ large. This makes $(T u_j)$ Cauchy, and completeness gives convergence.
]

#worked[Compactness of integration][
  Let $V$ act on $C[0,1]$ in peak norm as in Lesson 4. For $norm(f)_infinity<=1$ write $g=V f$, so $abs(g(t)-g(s))<=abs(t-s)$. Let $I_N g$ interpolate $g$ by straight segments on the mesh $j/N$ for $0<=j<=N$. The interpolated value is a convex combination of two endpoint values, each within $1/N$ of $g(t)$. Hence
  $ norm(V-I_N V)<=1/N. $
  The operator $I_N V$ is bounded and finite rank. It follows that $V$ is compact.

  On $L^2 [0,1]$ use the continuous representative $g(t)=integral_0^t f(s) dif s$. Cauchy–Schwarz gives $abs(g(t)-g(s))<=sqrt(abs(t-s)) norm(f)_2$. The same interpolation bounds the peak error on the unit ball by $1/sqrt(N)$, and therefore also bounds its $L^2$ error. This proves compactness on $L^2$ too.
]

The same method proves the compactness direction of Arzelà–Ascoli on $[0,1]$. For a uniformly bounded family with a common modulus of continuity, the interpolation errors tend uniformly to zero. For any sequence in the family, the interpolants at fixed mesh lie in a bounded set of finite dimension. Diagonal extraction and the same Cauchy estimate give a uniformly convergent subsequence.

#pagebreak(weak:true)
== Weak inputs give strong outputs

#worked[An operator that detects limits][
  Suppose $x_n ⇀ x$ and $T$ is compact. The inputs are bounded by Lesson 12. Any norm-convergent subsequence of the outputs must converge to $T x$, since testing with $psi in Y^*$ gives the weak input test $psi compose T$. If the outputs failed to converge in norm to $T x$, a subsequence would stay at distance at least $epsilon>0$. Compactness would give a norm-convergent subsequence of it, contradicting its distance from $T x$.

  On a Hilbert domain the converse holds for bounded linear $T$. Every bounded sequence has a weakly convergent subsequence, so this property supplies the required norm-convergent outputs.
]

#worked[Diagonal operators][
  On $ell^2$ let $(D x)_j=d_j x_j$ for bounded weights. If $d_j->0$, truncating the image after $N$ slots gives finite-rank maps with operator-norm error $sup_(j>N) abs(d_j)->0$. Conversely $e_j ⇀ 0$ forces $norm(D e_j)=abs(d_j)->0$ whenever $D$ is compact. Thus the tail condition characterizes compactness.
]

#practice[
+ Decide compactness on $ell^2$ for the right shift and for $T e_j=e_(j+1)/j$ extended linearly and continuously.
+ Prove the sum of two compact operators with common domain and target is compact.
+ Improve the interpolation bound for $V$ on $C[0,1]$ to $1/(2N)$ by using the weights of the two endpoints.
+ Prove a compact operator bounded below by a positive multiple of the norm has finite-dimensional domain.
+ For a compact operator $T:X->H$ into a Hilbert space, prove finite-rank operators approximate $T$ in operator norm. Deduce that a compact operator between Hilbert spaces has compact adjoint.
][
+ The images $e_(j+1)$ of the shift stay at norm 1 even though $e_j ⇀ 0$. The weighted operator is the shift after a compact diagonal with entries $1/j$, so it is compact.
+ From any bounded sequence extract a subsequence with convergent images for the first operator. Extract a further one for the second. Both images converge there, hence so do their sums.
+ Write $t=a+s/N$ on a mesh cell with left endpoint $a$ and $0<=s<=1$. The weighted error is at most $(1-s)s/N+s(1-s)/N<=1/(2N)$.
+ In infinite dimension take a separated unit sequence by Riesz’s lemma. A positive lower bound would preserve a positive separation of the images, excluding any convergent subsequence.
+ Cover the compact closure of the unit ball image by finitely many balls of radius $epsilon$. Project onto the span $M$ of their centers. Best approximation gives $norm(T-P_M T)<=epsilon$. For Hilbert domains the adjoint has the same norm error and $(P_M T)^*=T^* P_M$ has finite rank, since orthogonal projections are self-adjoint by decomposition. Use the norm limit theorem.
]

= The spectrum beyond eigenvalues

For a square matrix the failure of $z I-T$ to be invertible is detected by an eigenvector. On $ell^2$ the diagonal map $(D x)_j=x_j/j$ is injective, yet its inverse on the range magnifies $e_j$ by $j$ and its range is proper. At $z=0$ an equation can fail without an eigenvector.

#plate[
  #image("../art/functional-analysis-spectrum.svg", width: 96%, alt: "In one complex plane the entire closed unit disk is shaded. In another the positive points one over n approach zero, also in the spectrum.")
][The right shift has a disk of spectral values and no eigenvalues. For the diagonal map every marked positive value is an eigenvalue. Zero belongs to the spectrum as a limit.]

#idea[Spectrum and resolvent][
  Take a nonzero complex Banach space $X$ and $T in cal(B)(X,X)$. The spectrum $sigma(T)$ consists of the $z in CC$ for which $z I-T$ has no bounded two-sided inverse on $X$. At other points define the resolvent $R(z)=(z I-T)^(-1)$. Bijectivity implies a bounded inverse by Lesson 8.
]

An eigenvalue $lambda$ satisfies $T x=lambda x$ for some nonzero $x$. Such a value is in the spectrum by failure of injectivity. More generally, if $norm(x_n)=1$ and $norm((lambda I-T)x_n)->0$, then $lambda$ is spectral. A bounded inverse would send those vanishing outputs back to the unit vectors.

#pagebreak(weak:true)
== A series for the inverse

#worked[Neumann series][
  For $norm(A)<1$ the series $sum_(k>=0) A^k$ with $A^0=I$ converges in operator norm by completeness and the geometric bound. Multiplication by $I-A$ on either side of the partial sum through $N$ gives $I-A^(N+1)$. Passing to the limit yields
  $ (I-A)^(-1)=sum_(k>=0) A^k, quad norm((I-A)^(-1))<=1/(1-norm(A)). $
  Consequently for $abs(z)>norm(T)$ factor out $z$ and use $A=T/z$ to obtain $norm(R(z))<=1/(abs(z)-norm(T))$.
]

At any resolvent point $z$ factor
$ (z+h)I-T=(z I-T)(I+h R(z)). $
For $abs(h) norm(R(z))<1$ the second factor is invertible by the series. Its inverse tends to $I$ as $h->0$. Thus the resolvent set is open, $R$ is continuous there, and the spectrum is closed and bounded, hence compact. Subtraction of the two inverses gives
$ R(z+h)-R(z)=-h R(z+h)R(z). $
Division by nonzero $h$ proves complex differentiability with continuous derivative $-R(z)^2$.

== Why a spectral value must exist

Suppose the spectrum were empty. For any $x in X$ and $phi in X^*$, the scalar function $f(z)=phi(R(z)x)$ would be complex differentiable everywhere with continuous derivative. It tends to zero at infinity by the resolvent bound and is bounded on each compact disk. The following form of Liouville’s theorem would force it to vanish identically.

#pagebreak(weak:true)
#worked[The circular average that detects a derivative][
  Let $f$ be bounded on $CC$ with continuous complex derivative. For fixed $w$ and $r>0$ define
  $ h(r)=1/(2pi) integral_0^(2pi) f(w+r e^(i t)) e^(-i t) dif t. $
  Differentiating under the integral gives $h'(r)$ equal to the average of $f'(w+r e^(i t))$. This differentiation is justified by continuity of the derivative on compact annuli. Integrating by parts in $t$, the periodic boundary terms cancel and the derivative of the inner point is $i r e^(i t)$. Thus $h(r)=r h'(r)$.

  The derivative of $h(r)/r$ is zero. Its constant value equals $lim_(r->0) h'(r)=f'(w)$, but $h$ is bounded, so that value is zero by letting $r$ increase. Since $w$ is arbitrary, $f$ is constant by restriction to straight segments.
]

We conclude $phi(R(z)x)=0$ for all tests. Separation gives $R(z)x=0$ for every $x$, impossible for an inverse on a nonzero space. Thus the spectrum is nonempty.

#worked[The right shift][
  On complex $ell^2$ the spectrum of $S$ lies in the closed unit disk by its norm. For $abs(z)<1$ take $y=(1,overline(z),overline(z)^2,...)$. This vector belongs to $ell^2$ and $(z I-S)^* y=(overline(z) I-L)y=0$. Hence the range of $z I-S$ is orthogonal to $y$ and the operator cannot be onto. Closedness adds the unit circle.

  Yet $S x=z x$ has only the zero solution. For $z!=0$ compare the first coordinate and then successive ones. For $z=0$ use injectivity of $S$.
]

#practice[
+ For a bounded complex diagonal $D$ on $ell^2$ prove that $sigma(D)$ is the closure of its entries. Identify its eigenvalues.
+ For the shift $S$ and $abs(z)=1$ exhibit unit vectors $x_n$ with $norm((z I-S)x_n)->0$.
+ Show the spectrum of $V$ on complex $C[0,1]$ is exactly the singleton containing zero. Use the power norms from Lesson 4.
+ If $z$ lies outside $sigma(T)$ show $norm(R(z))>=1/"dist"(z,sigma(T))$.
+ Show a bounded self-adjoint operator on a nonzero complex Hilbert space has real spectrum.
][
+ If $z$ has positive distance from the entries, the diagonal with entries $1/(z-d_j)$ is a bounded inverse. In the closure choose indices with $d_(j_n)->z$. Then $norm((z I-D)e_(j_n))=abs(z-d_(j_n))->0$. The eigenvalue equation forces $z=d_j$ at any nonzero component, and each $e_j$ witnesses that eigenvalue.
+ Take the first $n$ entries $1,z^(-1),...,z^(-(n-1))$ divided by $sqrt(n)$ and zeros elsewhere. All interior terms cancel, leaving two entries of magnitude $1/sqrt(n)$, hence norm $sqrt(2/n)$.
+ For $z!=0$ the series $sum_(k>=0) z^(-k-1) V^k$ converges in norm by comparison with $sum_k frac(1,abs(z)^(k+1) k!)$. Multiplication on either side by $z I-V$ telescopes to $I$. At zero the range of $V$ omits functions nonzero at the origin.
+ Every $h$ with $abs(h)<1/norm(R(z))$ gives a resolvent point $z+h$ by the local factorization. Hence the distance is at least $1/norm(R(z))$. Rearrange.
+ If $"Im" z!=0$, the imaginary part of $⟨(z I-T)x,x⟩$ is $("Im" z) norm(x)^2$. Cauchy–Schwarz gives $norm((z I-T)x)>=abs("Im" z)norm(x)$ and the same lower bound for the adjoint. The first gives injectivity and closed range, the second dense range. Thus $z I-T$ is bijective.
]

= The compact spectral theorem

A self-adjoint matrix admits an orthonormal basis of eigenvectors. Which operators on an infinite-dimensional Hilbert space behave this way? Multiplication by $t$ on $L^2 [0,1]$ is self-adjoint, but $(t-lambda)f(t)=0$ almost everywhere forces $f=0$ as an $L^2$ class. Compactness restores the matrix argument in a useful form.

#plate[
  #image("../art/functional-analysis-eigen.svg", width: 96%, alt: "A signed list of eigenvalues arranged by decreasing magnitude begins four, minus three, two, one. A vertical line separates the first three from the tail.")
][Order the nonzero eigenvalues by decreasing absolute value, allowing ties. The first six are $4,-3,2,1,-0.6,0.4$. Keeping three leaves error norm 1.]

#idea[Spectral theorem for a compact self-adjoint operator][
  Let $T=T^*$ be compact on a real or complex Hilbert space $H$. There is a finite or countable orthonormal family $u_j$ with $T u_j=lambda_j u_j$, $lambda_j$ real and nonzero, such that
  $ T x=sum_j lambda_j ⟨x,u_j⟩ u_j. $
  The closed span of this family is $(ker T)^perp$. Each nonzero eigenvalue has finite multiplicity. In the infinite case $lambda_j->0$, and the truncated operators converge in operator norm.
]

== Find the first direction

Self-adjointness makes $q(x)=⟨T x,x⟩$ real since it equals its conjugate. Hence eigenvalues are real by testing eigenvectors. Eigenvectors with distinct eigenvalues are orthogonal by comparing $⟨T u,v⟩$ and $⟨u,T v⟩$. For nonzero $x$ the ratio $q(x)/norm(x)^2$ is the Rayleigh quotient.

#worked[Recover the norm from the Rayleigh quotient][
  For nonzero $H$ let $M=sup_(norm(x)=1) abs(q(x))$. Cauchy–Schwarz gives $M<=norm(T)$. For unit vectors $x,y$, multiply $y$ by a scalar of magnitude one to obtain $v$ with $⟨T x,v⟩=abs(⟨T x,y⟩)$. Then
  $ 4abs(⟨T x,y⟩)=q(x+v)-q(x-v) $
  by expansion. The right side is at most $M(norm(x+v)^2+norm(x-v)^2)=4M$ by the parallelogram identity. Taking the supremum first over $y$, then over $x$, gives $norm(T)<=M$.
]

#worked[Turn maximizing vectors into an eigenvector][
  Suppose $M=norm(T)>0$. Choose unit $x_n$ with $abs(q(x_n))->M$. After passing to a subsequence, $q(x_n)->lambda$ for one of $M,-M$. Expand
  $ norm(T x_n-lambda x_n)^2
    <= M^2-2lambda q(x_n)+lambda^2 -> 0. $
  Compactness gives a further subsequence along which $T x_n$ converges. Since $lambda!=0$, the estimate forces $x_n$ along that subsequence to converge to a unit vector $u$. By continuity $T u=lambda u$.
]

== Remove one direction at a time

The orthogonal complement of $u$ is invariant under $T$. Indeed $x perp u$ gives $⟨T x,u⟩=⟨x,T u⟩=0$. The restriction to this closed subspace remains compact and self-adjoint. If the restriction is zero we stop. Otherwise repeat the maximizing argument inside it. Starting with the zero operator gives the empty family.

This yields unit eigenvectors $u_j$ with nonincreasing magnitudes $abs(lambda_j)$. For any $epsilon>0$ there cannot be infinitely many orthonormal eigenvectors with eigenvalues of magnitude at least $epsilon$. The squared distance between two of their images would be at least $2epsilon^2$, contradicting compactness. This proves finite multiplicity for each nonzero eigenvalue and convergence to zero for an infinite list.

#worked[Bound everything left behind][
  Put $T_N x=sum_(j=1)^N lambda_j ⟨x,u_j⟩ u_j$. On the first $N$ directions $T-T_N$ vanishes. On their orthogonal complement it equals $T$, whose restriction has norm $abs(lambda_(N+1))$ by construction, or zero if the list ends. Orthogonal decomposition therefore gives exactly this value for $norm(T-T_N)$.

  Operator-norm convergence follows. Any vector orthogonal to the list is killed by every $T_N$, hence by $T$. Conversely a vector in the kernel is orthogonal to every nonzero eigendirection by self-adjointness. Taking orthogonal complements proves the asserted closed span.
]

To complete the family to an orthonormal basis of $H$, add an orthonormal basis of $ker T$. Even in a nonseparable kernel, Zorn’s lemma gives a maximal orthonormal set since each chain has its union as an upper bound. An omitted perpendicular unit vector could be added, so the closed span is the kernel by Lesson 11.

The proof gives a finite-dimensional approximation with an exact error bound. For a positive tolerance retain every direction whose eigenvalue exceeds it in magnitude.

#worked[A variational test for the next eigenvalue][
  Suppose $T$ is positive, meaning $q(x)>=0$ for all $x$. Then each listed eigenvalue is positive. Provided there are at least $N+1$ listed directions,
  $ lambda_(N+1)=min_(dim M=N) sup_(norm(x)=1, x perp M) q(x). $
  To see the upper bound choose $M$ spanned by the first $N$ eigenvectors. The remaining Rayleigh quotients are at most $lambda_(N+1)$ by the expansion. For any other $N$-dimensional $M$, projection from the first $N+1$ directions into $M$ has nontrivial kernel. A unit vector in this kernel is orthogonal to $M$ and has $q(x)>=lambda_(N+1)$. This proves the minimum formula, a form of the min–max principle.
]

#practice[
+ For positive $T$ define a positive self-adjoint square root using the expansion. Prove it is compact.
+ For the eigenvalues in the figure, how many terms must be kept for operator-norm error at most $0.5$, assuming the rest continue in the displayed order?
+ Show every nonzero spectral value of a compact self-adjoint operator on a complex Hilbert space is an eigenvalue.
+ For compact $T$ on an infinite-dimensional complex Hilbert space, prove zero belongs to its spectrum even without self-adjointness.
+ Show no operator of rank at most $N$ can approximate $T$ with smaller operator-norm error than $T_N$ when there are at least $N+1$ listed directions.
][
+ Replace each $lambda_j$ by $sqrt(lambda_j)$ and keep zero on the kernel. The expansion defines a positive self-adjoint operator by orthogonality, with square $T$. Its finite-rank truncations converge in operator norm because the new tail magnitudes also tend to zero. The norm limit theorem gives compactness.
+ The first five magnitudes are $4,3,2,1,0.6$ and the sixth is $0.4$. Retaining five suffices, while retaining four leaves error $0.6$.
+ If $z!=0$ differs from every listed value, its distance from the list and zero is positive since the only possible accumulation is at zero. Invert $z I-T$ by multiplying the kernel component by $1/z$ and the $j$th eigencomponent by $1/(z-lambda_j)$. The multipliers are uniformly bounded. Parseval on the closed span gives a bounded inverse.
+ An inverse would make $I=T^(-1) T$ compact by composition, contradicting the compact unit ball criterion.
+ For a rank at most $N$ operator $B$, restriction to the span of $u_1,...,u_(N+1)$ has a nonzero kernel by dimension. Choose a unit $x$ there killed by $B$. Then $norm((T-B)x)=norm(T x)>=abs(lambda_(N+1))$ by summing squared eigencomponents.
]

= A boundary problem inside a kernel

For a force distribution $f$ on a unit interval consider the response
$ (K f)(t)=integral_0^1 min(t,s) f(s) dif s. $
We will find a complete family of functions on which this transformation simply multiplies by a number. The key is to turn the integral equation into an ordinary differential equation and then prove the implication in reverse.

#plate[
  #image("../art/functional-analysis-kernel.svg", width: 96%, alt: "The kernel rises with slope one up to t equal to s and stays level thereafter. Two sine modes start at zero and finish with horizontal tangent.")
][At the left endpoint the response vanishes. At the right endpoint its derivative vanishes. The modes shown have unit peak before normalization.]

Work on $H=L^2 [0,1]$. Here a kernel is the function of two variables in the integral. The null space of $K$ will be denoted $ker K$ to distinguish the two uses of the word.

== Factor the response

Let $V$ be integration from 0 to $t$. Lesson 10 gives $(V^* f)(r)=integral_r^1 f(s) dif s$. By changing the order,
$ (V V^* f)(t)=integral_0^t integral_r^1 f(s) dif s dif r
=integral_0^1 min(t,s) f(s) dif s. $
Indeed for fixed $s$ the variable $r$ ranges from 0 to $min(t,s)$. Absolute integrability follows from $norm(f)_1<=norm(f)_2$. Thus $K=V V^*$ is compact by Lesson 13 and self-adjoint by the adjoint product rule. It is positive since $⟨K f,f⟩=norm(V^* f)^2$.

#worked[Rule out a missing subspace][
  If $K f=0$, then $V^* f=0$ almost everywhere. This tail integral is continuous by Cauchy–Schwarz, so it vanishes everywhere. Subtracting values shows that $f$ has zero integral on every interval.

  To see why this suffices, finite unions of disjoint intervals also have zero integral. Every Lebesgue measurable subset $E$ of $[0,1]$ can be approximated in measure by such unions. Cover $E$ by open intervals of total length within $epsilon$ of its measure and truncate the countable cover so the omitted lengths sum to less than $epsilon$. The resulting finite union $A$, intersected with $[0,1]$, differs from $E$ on a set of measure at most $2epsilon$.

  By Cauchy–Schwarz the integrals over $E$ and $A$ differ by at most $sqrt(2epsilon)norm(f)_2$. Hence every measurable set has integral zero. Apply this to the positive and negative regions of each real and imaginary part to obtain $f=0$ almost everywhere.
]

== Determine the nonzero eigenvalues

If $K f=lambda f$ with $f!=0$, positivity and injectivity give $lambda>0$. Set $u=K f$. The representative $V^* f$ is continuous, so $u$ is continuously differentiable with
$ u(0)=0, quad u'(t)=integral_t^1 f(s) dif s, quad u'(1)=0. $
Use $f=u/lambda$ as a continuous representative. Now ordinary differentiation gives $-u''=f=u/lambda$. This order justifies classical differentiation starting from a square-integrable input.

#worked[Mixed endpoint conditions][
  Put $omega=1/sqrt(lambda)$. Solutions of $u''+omega^2 u=0$ are linear combinations of $sin(omega t)$ and $cos(omega t)$. The condition at 0 removes the cosine. A nonzero solution with $u'(1)=0$ requires $cos omega=0$. Therefore, indexing from zero,
  $ omega_n=(n+1/2)pi, quad lambda_n=1/omega_n^2, quad n=0,1,2,... . $

  Conversely let $f(t)=sin(omega_n t)$. The functions $K f$ and $lambda_n f$ both have second derivative $-f$, vanish at zero and have zero derivative at one. Their difference is affine with these homogeneous boundary conditions, hence zero. This verifies every candidate in the original integral equation.
]

Since $integral_0^1 sin^2 (omega_n t) dif t=1/2$, the functions $u_n (t)=sqrt(2)sin(omega_n t)$ are normalized. Distinct eigenvalues give orthogonality. The differential equation shows each eigenspace is one-dimensional. The compact spectral theorem and the trivial kernel now prove that the $u_n$ form an orthonormal basis of all $L^2 [0,1]$.

#worked[The sharp integration estimate][
  We have $norm(K)=lambda_0=4/pi^2$. By $norm(V V^*)=norm(V^*)^2=norm(V)^2$ this gives $norm(V)=2/pi$. In particular
  $ integral_0^1 abs(integral_0^t f(s) dif s)^2 dif t
  <=4/pi^2 integral_0^1 abs(f(s))^2 dif s. $
  Equality holds for $f(t)=cos((pi t)/2)$ since its integral is $(2/pi)sin((pi t)/2)$ and the two trigonometric functions have equal squared norms.
]

#practice[
+ Compute $K 1$ directly and verify both boundary conditions.
+ Find the operator-norm error of keeping the first $N$ modes, indexed from 0 through $N-1$. How many are needed for error at most $0.001$?
+ Use Parseval on the constant function 1 to evaluate $sum_(n>=0) 1/(2n+1)^2$.
+ Compute the action of $V^* V$ on $cos(omega_n t)$.
+ If the interval is $[0,L]$ for $L>0$ and the same kernel is used, determine the eigenvalues and normalized eigenfunctions.
][
+ Split at $s=t$. The integral is $t^2/2+t(1-t)=t-t^2/2$, with value 0 at $t=0$ and derivative $1-t$ vanishing at $t=1$.
+ The first omitted value is $1/((N+1/2)^2 pi^2)$. Require $N+1/2>=sqrt(1000)/pi$, about $10.066$. The least integer $N$ is 10.
+ The coefficient is $sqrt(2)/omega_n$ because $cos omega_n=0$. Parseval gives $1=sum_(n>=0)2/omega_n^2=(8/pi^2)sum_(n>=0)1/(2n+1)^2$. Thus the odd reciprocal squares sum to $pi^2/8$.
+ First integrate from zero to get $sin(omega_n t)/omega_n$. Integrating this from $t$ to 1 leaves $cos(omega_n t)/omega_n^2$, since $cos omega_n=0$.
+ Now $cos(omega L)=0$ gives $omega=(n+1/2)pi/L$. The eigenvalues are $L^2/((n+1/2)^2 pi^2)$ and the unit functions are $sqrt(2/L)sin((n+1/2)pi t/L)$ since their unscaled squared integral is $L/2$. The change of variable $t=L s$ carries completeness over from the unit interval.
]

= Resonance and the Fredholm alternative

Consider $x-mu K x=y$ with a compact operator $K$ and a scalar parameter $mu$. If $K u=lambda u$ and the input and output lie along $u$, solving requires division by $1-mu lambda$. What happens when this denominator vanishes? What if the operator has no orthonormal basis of eigenvectors?

#plate[
  #image("../art/functional-analysis-resonance.svg", width: 96%, alt: "The curve one over one minus mu has a vertical asymptote at one. The points at one half and three halves give two and minus two.")
][Along an eigenvector with eigenvalue 1, the inverse amplifies by this signed factor for real $mu!=1$. At $mu=1$ the equation along that direction changes from division to a compatibility test.]

== Solve along orthogonal directions

Suppose first that $K=K^*$ on a Hilbert space $H$. Write $x=x_"ker"+sum_j x_j u_j$ with $x_"ker" in ker K$ and $x_j=⟨x,u_j⟩$ for the nonzero eigenvalues $lambda_j$. Decompose $y$ in the same way. The equation becomes
$ x_"ker"=y_"ker", quad (1-mu lambda_j)x_j=y_j. $
All but finitely many denominators have magnitude at least $1/2$ because the eigenvalues tend to zero if the list is infinite. The nonvanishing denominators are therefore bounded away from zero. Division at those indices preserves square summability.

At a zero denominator we need $y_j=0$ and may choose any $x_j$. Thus the equation is solvable precisely when the forcing is orthogonal to the resonant eigenspace. The solution of smallest norm sets every free coefficient to zero.

#pagebreak(weak:true)
#worked[Resonance for the kernel of Lesson 16][
  For the integral operator with kernel $min(t,s)$, choose $mu=pi^2/4$. Here index the eigenvectors from zero as in Lesson 16. The denominator for the first mode $u_0$ vanishes. The constant forcing 1 has inner product $sqrt(2)/omega_0!=0$ with it, so there is no solution.

  For forcing $u_1$, $mu lambda_1=1/9$. Every solution is $(9/8)u_1+c u_0$, with arbitrary scalar $c$. One condition $⟨x,u_0⟩=0$ selects the minimum-norm solution.
]

== Without a self-adjointness assumption

#idea[Fredholm alternative for compact operators on Hilbert space][
  Let $A=I-B$ with $B$ compact. The range of $A$ is closed and equals $(ker A^*)^perp$. The spaces $ker A$ and $ker A^*$ have the same finite dimension. Consequently either $A$ has a bounded inverse or the equation $A x=y$ requires finitely many independent orthogonality conditions and each solvable case has nonunique solutions.
]

Take $B=mu K$ to apply this to our equation. The adjoint tests matter when $K$ is asymmetric. We prove the statement in three steps.

#worked[Finite kernels and closed range][
  Write $M=ker A$. On $M$, $B$ acts as the identity, so compactness forces $M$ finite-dimensional. The same argument applies to $A^*$ since $B^*$ is compact by Lesson 13.

  On $M^perp$, the operator $A$ is bounded below by a positive multiple of the norm. Otherwise choose unit $x_n in M^perp$ with $A x_n->0$. Compactness gives a subsequence along which $B x_n$ converges. Then $x_n=A x_n+B x_n$ converges along it to a unit vector in both $M$ and $M^perp$, impossible. The lower bound and completeness of $M^perp$ give closed range, since deleting the kernel component leaves the output unchanged. Lesson 10 now gives the claimed range formula.
]

#worked[Injectivity forces surjectivity][
  Suppose $A$ is injective but fails to be onto. Let $H_n="ran"(A^n)$ for $n>=0$. Each is closed because $A$ is bounded below and so are its powers. The inclusions $H_(n+1) subset.eq H_n$ are strict. Equality would let us write $A^n x=A^n A y$ for every $x$ with some $y$, and cancellation would give surjectivity.

  Choose unit $v_n in H_n$ perpendicular to $H_(n+1)$ by projection. For $m>n$, $B v_m$ and $A v_n$ lie in $H_(n+1)$, since $B=I-A$. Thus
  $ norm(B v_n-B v_m)=norm(v_n-(A v_n+B v_m))>=1. $
  This contradicts compactness.
]

#worked[Match the two dimensions][
  Suppose $dim ker A<dim ker A^*$. Add a finite-rank map $F$ that sends $ker A$ injectively into $ker A^*$ and vanishes on $(ker A)^perp$. Then $A x$ and $F x$ are orthogonal. If their sum is zero both vanish, giving $x=0$. Yet $A+F$ misses a nonzero direction of $ker A^*$ perpendicular to the image of $F$. This contradicts the preceding step applied to $A+F=I-(B-F)$. Applying the same argument to $A^*$ excludes the reverse inequality.
]

#practice[
+ Let $K$ be the orthogonal projection onto a unit vector $u$. Solve $x-mu K x=y$ for all scalar $mu$.
+ For the operator of Lesson 16 find the exact norm of $(I-mu K)^(-1)$ for real $0<=mu<pi^2/4$.
+ On $RR^2$ take $A(s,t)=(s+t,0)$. Determine both kernels and the compatibility condition on $y$ for $A x=y$.
+ Show that every nonzero spectral value of a compact operator on a complex Hilbert space is an eigenvalue with a finite-dimensional eigenspace.
+ For $A=I-B$ as above and $y$ outside its range, show there is a unique smallest-norm minimizer of $norm(A x-y)$. Describe its residual.
][
+ Write $y=a u+v$ with $v perp u$. For $mu!=1$ the answer is $frac(a u,1-mu)+v$. For $mu=1$ solvability requires $a=0$ and every $x=v+c u$ works.
+ The smallest denominator is $1-(4mu)/pi^2>0$, at the first mode. Orthogonality bounds the inverse norm by its reciprocal, attained on that mode.
+ $ker A$ is spanned by $(1,-1)$. Since $A^* (s,t)=(s,s)$, $ker A^*$ is spanned by $(0,1)$. The second component of $y$ must be zero, which is also sufficient.
+ For $lambda!=0$, write $lambda I-K=lambda(I-K/lambda)$. If this is not invertible, the alternative gives a nonzero finite-dimensional kernel of $I-K/lambda$. That kernel is the eigenspace.
+ Orthogonally project $y$ to the closed range. Solve for that projected value, then subtract the projection of any solution onto $ker A$. This uniquely minimizes input norm among solutions to the projected equation by Pythagoras. The residual $A x-y$ is the negative of the projection of $y$ onto $ker A^*$.
]

= Variational equations

Suppose an unknown $u$ is specified through a response to every test vector $v$,
$ a(u,v)=F(v) quad "for every " v in H. $
A finite computation can use only finitely many tests. We want conditions guaranteeing a unique answer and a bound on how much we lose by solving in a small subspace.

In this lesson $H$ is a real Hilbert space, $F in H^*$ and $a:H times H -> RR$ is bilinear. Assume for constants $M,c>0$ that
$ abs(a(u,v))<=M norm(u)norm(v), quad a(v,v)>=c norm(v)^2. $
The first estimate is boundedness. The second is called coercivity. Symmetry is optional.

#idea[Lax–Milgram theorem][
  Under these assumptions there is a unique $u in H$ with $a(u,v)=F(v)$ for every $v in H$. Moreover $norm(u)<=norm(F)/c$. Changing the data by $Delta F$ changes the solution by at most $norm(Delta F)/c$.
]

#worked[Represent both sides][
  For fixed $u$ the functional $v |-> a(u,v)$ has a unique representing vector $A u$ by Riesz. Thus $a(u,v)=⟨A u,v⟩$ by real symmetry of the inner product. Uniqueness gives linearity of $A$ and $norm(A u)<=M norm(u)$. Coercivity gives $norm(A u)>=c norm(u)$ by Cauchy–Schwarz. Consequently $A$ is injective with closed range.

  If $w$ is orthogonal to the range then $a(w,w)=⟨A w,w⟩=0$, hence $w=0$. The range is dense and therefore all of $H$. Represent $F(v)=⟨f,v⟩$ and solve $A u=f$. The lower bound gives $norm(u)<=norm(f)/c=norm(F)/c$. Subtract two equations to obtain the data estimate.
]

For symmetric $a$ the same solution minimizes the energy $E(v)=a(v,v)/2-F(v)$. Expanding gives $E(u+w)=E(u)+a(w,w)/2$ since the linear terms cancel. Coercivity makes the minimum strict.

#pagebreak(weak:true)
== The Galerkin approximation

Let $H_N$ be a finite-dimensional subspace. Solve for $u_N in H_N$ by requiring $a(u_N,v)=F(v)$ for all $v in H_N$. It is enough to use a basis as test vectors by linearity. The restricted space is complete and both bounds persist, so the theorem gives a unique solution. Subtraction gives the orthogonality relation
$ a(u-u_N,v)=0 quad (v in H_N). $

#worked[Céa’s estimate][
  Set $e=u-u_N$. For each $w in H_N$, subtract $a(e,w-u_N)=0$ from $a(e,e)$. Then
  $ c norm(e)^2<=a(e,u-w)<=M norm(e) norm(u-w). $
  If $e!=0$ cancel its norm. Taking the infimum also covers the zero error.
  $ norm(u-u_N)<=M/c inf_(w in H_N) norm(u-w). $
  Thus any increasing sequence of trial spaces with dense union gives norm convergence. For symmetric $a$ the form itself is an inner product and $u_N$ is the best approximation in the corresponding energy norm.
]

#plate[
  #image("../art/functional-analysis-galerkin.svg", width: 96%, alt: "The amplitudes of successive entries decay geometrically with ratio 0.7. The first four are retained and later ones omitted.")
][A finite solve for a one-sided shift. Here the Galerkin method returns exactly the leading entries, even though the operator is asymmetric.]

#worked[A nonsymmetric recurrence][
  On real $ell^2$ take $0<q<1$, $A=I-q S$ with the right shift, and $F(v)=v_1$. Then $a(u,v)=⟨A u,v⟩$ is bounded by $M=1+q$. Also
  $ a(v,v)=norm(v)^2-q⟨S v,v⟩>=(1-q)norm(v)^2, $
  since the shift is an isometry. The equation $A u=e_1$ yields $u_1=1$ and $u_j=q u_(j-1)$ for $j>=2$. Thus $u_j=q^(j-1)$.

  Use the span of the first $N$ coordinate vectors as the trial space. Its tests impose the first $N$ equations only, so the approximation is the truncation $P_N u$. The exact error is
  $ norm(u-P_N u)=sqrt(sum_(j>N) q^(2j-2))=q^N/sqrt(1-q^2). $
  This equals the best approximation error. The general factor $(1+q)/(1-q)$ in Céa’s estimate is safe but can overestimate the loss substantially.
]

== Estimate the error from the computed vector

For an approximation $w$, define its residual functional by $r(v)=F(v)-a(w,v)$. Then $r(v)=a(u-w,v)$, so $norm(r)<=M norm(u-w)$. Testing with $v=u-w$ gives the other direction as well.
$ c norm(u-w)<=norm(r)<=M norm(u-w). $
A useful residual estimate must include tests beyond the trial space. For an exact Galerkin solve all trial-space tests give zero, even if the error is substantial.

#worked[The first omitted equation][
  In the shift problem $A P_N u=e_1-q^N e_(N+1)$. The residual has just one nonzero coefficient, $q^N$, so $norm(r)=q^N$. Its bound $norm(u-P_N u)<=q^N/(1-q)$ follows without solving the infinite system. Testing only the retained $N$ coordinates would have missed that coefficient.
]

#practice[
+ For the shift example with $q=0.7$, find the relative error after four entries and the least $N$ for relative error below $1/100$.
+ Write the Galerkin matrix and right side in a basis $w_1,...,w_N$, stating which index gives the test vector.
+ In the symmetric case prove the stronger bound with factor $sqrt(M/c)$ in place of $M/c$.
+ On $RR^2$ consider $a(u,v)=u_1 v_1+u_2 v_2+3u_2 v_1-3u_1 v_2$. Find a coercivity constant and solve for $F(v)=v_1$.
+ For $A(s,t)=(t,-s)$ show $A$ is invertible but the Galerkin equations for $a(u,v)=⟨A u,v⟩$ may fail on a line. Which hypothesis breaks?
][
+ Divide the error by $norm(u)=1/sqrt(1-q^2)$ to get $q^N$. Four terms leave $0.7^4=0.2401$. The condition $N>ln(0.01)/ln(0.7)$ gives the least integer 13, since the ratio is about $12.91$.
+ Write $u_N=sum_j b_j w_j$. Testing with $w_i$ gives $sum_j a(w_j,w_i)b_j=F(w_i)$. Thus row $i$ uses the test $w_i$ and column $j$ the trial vector $w_j$.
+ Projection in the energy norm gives $a(e,e)<=a(u-w,u-w)$ for any trial $w$. Use $c norm(e)^2<=a(e,e)$ and $a(u-w,u-w)<=M norm(u-w)^2$. Take square roots and the infimum.
+ The skew terms cancel at equal inputs, so $c=1$. Matching coefficients gives $u_1+3u_2=1$ and $u_2-3u_1=0$, hence $u=(1/10,3/10)$.
+ Since $A^2=-I$, the inverse is $-A$. But $a(v,v)=0$ for every $v$, violating coercivity. On the line through $e_1$ the restricted form vanishes, so the test $e_1$ cannot match $F(e_1)=1$ for $F(v)=v_1$.
]

= A weak boundary problem on a mesh

A string is held at zero at both ends of a unit interval. In a simple equilibrium model the displacement $u$ under a distributed load $f$ satisfies
$ -u''(t)=f(t), quad u(0)=u(1)=0. $
Piecewise linear approximations have corners and no classical second derivative there. Multiplying the equation by a test function $v$ vanishing at the endpoints and integrating by parts suggests an equation involving only first derivatives.

#plate[
  #image("../art/functional-analysis-mesh.svg", width: 96%, alt: "A parabolic displacement and its polygonal approximation meet at five mesh nodes. Both have value zero at each endpoint.")
][A constant load gives a parabola. On a mesh with four cells the finite-dimensional solution takes the exact values at the nodes. We will prove why.]

== Build the energy space

Work over the reals. Let $H$ consist of the functions
$ u(t)=integral_0^t g(s) dif s, quad g in L^2 [0,1], quad integral_0^1 g(s) dif s=0. $
These are continuous by Cauchy–Schwarz and vanish at both endpoints. The function $g$ is uniquely determined almost everywhere by its interval integrals as in Lesson 16. Write $u'=g$ in this sense. It agrees with the ordinary derivative for continuously differentiable functions. This gives a concrete model of the one-dimensional Sobolev space $H_0^1 (0,1)$.

Define $⟨u,v⟩_H=integral_0^1 u'(s)v'(s) dif s$. The map $u |-> u'$ is an isometry onto the closed subspace of mean-zero functions in $L^2$, since integration is a bounded functional there. Thus $H$ is Hilbert. Point evaluation is continuous since
$ abs(u(t))<=sqrt(t) norm(u')_2<=norm(u)_H. $

#idea[Weak formulation][
  For $f in L^2 [0,1]$, find $u in H$ such that for every $v in H$,
  $ integral_0^1 u' v' dif t=integral_0^1 f v dif t. $
  The left form is the inner product on $H$. The right side has magnitude at most $norm(f)_2 norm(v)_2<=norm(f)_2 norm(v)_H$. Lesson 18 gives a unique solution with $norm(u)_H<=norm(f)_2$.
]

#worked[Recover the ordinary equation][
  Let $G(s)=integral_s^1 f(t) dif t$. Insert $v(t)=integral_0^t v'(s) dif s$ in the right side. Fubini gives $integral_0^1 G(s)v'(s) dif s$, justified by the finite product $norm(f)_1 norm(v')_1$. Hence $u'-G$ is orthogonal to every mean-zero function. It is constant almost everywhere. The zero-mean condition fixes
  $ u'(s)=G(s)-integral_0^1 G(r) dif r. $
  If $f$ is continuous, the right side is continuously differentiable and $-u''=f$ in the classical sense. Conversely any classical solution with zero endpoints has this same first derivative by integration and thus solves the weak equation.
]

#pagebreak(weak:true)
== Finite elements

Choose a uniform mesh $x_j=j h$ for $0<=j<=N$, with $N>=2$ and $h=1/N$. Restrict trial and test functions to $H_h$, the continuous piecewise linear functions on this mesh with zero endpoints. The hat function $phi_j$ equals one at its interior node $x_j$ and zero at all other nodes. A function in $H_h$ is determined by its interior node values, so the hats form a basis.

#plate[
  #image("../art/functional-analysis-hat.svg", width: 96%, alt: "A tent centered at one interior node has slopes one over h and minus one over h on the adjacent mesh cells.")
][Only the two neighboring cells contribute when testing with the hat at node $j$. Elsewhere its derivative is zero.]

#worked[Assemble one row][
  Put $U_j=u_h (x_j)$ with $U_0=U_N=0$. On the left cell the slopes of $u_h$ and $phi_j$ are $(U_j-U_(j-1))/h$ and $1/h$. On the right they are $(U_(j+1)-U_j)/h$ and $-1/h$. Integrating their products gives the row
  $ frac(2U_j-U_(j-1)-U_(j+1),h)=integral_0^1 f(t)phi_j (t) dif t. $
  For $f=1$ this right side is the area $h$ of the hat. The values $U_j=frac(x_j (1-x_j),2)$ satisfy the resulting second-difference equation. Uniqueness follows from the restricted variational theorem.
]

#worked[Why all the nodes are exact][
  Let $I_h u$ interpolate the exact solution at the nodes. On each cell $[a,b]$ the derivative of $I_h u$ is constant and integrates to $u(b)-u(a)$, the same integral as $u'$. Therefore
  $ integral_a^b (u'-(I_h u)') v'_h dif t=0 $
  for every trial function $v_h$, whose derivative is constant on that cell. Adding over cells gives Galerkin orthogonality, so uniqueness gives $u_h=I_h u$. This argument uses the exact load integrals and the unweighted derivative form.
]

For $f=1$ the exact solution is $u(t)=frac(t(1-t),2)$. In each cell the polygonal error is $frac((t-a)(b-t),2)$, with maximum $h^2/8$. The nodal values alone would report no error. A bound between nodes explains how refinement changes the entire curve.

#worked[What if the load is also approximated?][
  Suppose a measurement replaces $f$ by $tilde(f)$ and the finite equations are solved with this new load, producing $tilde(u)_h$. Test the difference of the two discrete equations with $w=u_h-tilde(u)_h$ to get
  $ norm(w)_H^2=integral_0^1 (f-tilde(f))w dif t<=norm(f-tilde(f))_2 norm(w)_H. $
  Cancel when $w!=0$. Even at the nodes, where exact load integration would leave no discretization error in the values, the load error can change the answer. At all points it contributes at most $norm(f-tilde(f))_2$ to peak error by the evaluation bound.
]

#practice[
+ Solve the three interior equations for $f=1$, $N=4$ and compute the peak error.
+ For the same unit load and general $N$, show the energy error is $h/sqrt(12)$.
+ Replace $f$ by $2t$. Find the exact solution and the values at the two interior nodes for $N=3$.
+ Show $k_s (t)=min(s,t)-s t$ represents evaluation at $s$ in $H$. Find the exact norm of this evaluation.
+ For any bounded load $abs(f)<=M$ almost everywhere, prove $norm(u-u_h)_H<=M h$ and a peak error bound of $M h^2$.
][
+ The rows are $2U_1-U_2=1/16$, $2U_2-U_1-U_3=1/16$ and $2U_3-U_2=1/16$. The first and third give $U_1=U_3$. Solving gives $U_1=U_3=3/32$, $U_2=1/8$. The peak error is $h^2/8=1/128$.
+ The derivative error on $[a,b]$ is $(a+b)/2-t$. Its squared integral on a cell is $h^3/12$. Summing $N=1/h$ equal contributions and taking a square root gives $h/sqrt(12)$.
+ Integrate $-u''=2t$ twice and impose the endpoints to get $u(t)=(t-t^3)/3$. Nodal exactness gives $u(1/3)=8/81$ and $u(2/3)=10/81$.
+ This piecewise linear function vanishes at the endpoints. Its derivative is $1-s$ to the left and $-s$ to the right. Integrating against $v'$ gives $(1-s)v(s)+s v(s)=v(s)$. Its squared norm is $k_s (s)=s(1-s)$, so the observation norm is $sqrt(s(1-s))$.
+ By the formula for $u'$ its values vary by at most $M h$ on any cell. The interpolant slope is their cell average. The derivative error is at most $M h$, which also bounds its $L^2$ norm over length one. Integrating the error from a node over at most $h$ gives $M h^2$.
]

= How much can a noisy signal reveal?

An instrument reports an infinite sequence $y$ of attenuated mode amplitudes. The unknown $x$ and the noise $eta$ lie in real $ell^2$, with
$ y=A x+eta, quad (A x)_j=x_j/j, quad norm(eta)_2<=delta. $
The instrument weakens high modes most. Calibration also supplies a smoothness bound
$ sum_(j>=1) j^2 abs(x_j)^2<=K^2, quad K>0. $
Here $delta>0$ and $K$ are known. Can we design a recovery rule and prove a worst-case guarantee? For $K=1$ and $delta=0.0004$ we will also decide whether any rule, even nonlinear, could improve that guarantee.

== Why inversion fails

The compact diagonal map $A$ is injective and has dense range. In exact data one would multiply coordinate $j$ by $j$. Noise $delta e_j$ then produces error $j delta$, unbounded as $j$ increases. Even the formal output can lie outside $ell^2$ since the range is proper.

One remedy keeps only the first $N$ coordinates. Let $z_j=j y_j$ for $j<=N$ and $z_j=0$ otherwise. The retained errors come from noise and the omitted ones from the signal. They have disjoint supports. The tail inequality in Lesson 1 gives
$ norm(z-x)_2^2<=N^2 delta^2+frac(K^2,(N+1)^2). $
This suggests taking $N$ near $sqrt(K/delta)$. For our numerical values $N=50$ gives an upper bound near $0.0280$ for the norm. A gentler reduction of the high modes can improve it.

#idea[Tikhonov regularization][
  For a parameter $alpha>0$ choose $z$ to minimize
  $ J(z)=norm(A z-y)_2^2+alpha norm(z)_2^2. $
  The first term measures disagreement with the readings. The second penalizes large reconstructed vectors. We choose the parameter using the given noise and smoothness bounds.
]

#worked[Derive the reconstruction][
  The normal equation $(A^* A+alpha I)z=A^* y$ is diagonal because $A=A^*$. Coordinatewise it gives
  $ z_j=frac(j,1+alpha j^2)y_j. $
  The weights are bounded by $1/(2sqrt(alpha))$, since $1+t^2>=2t$ at $t=sqrt(alpha) j$. Hence $z in ell^2$. The equation indeed holds there.

  Expand $J(z+h)$. Its cross term equals $2⟨A^* (A z-y)+alpha z,h⟩$, which vanishes. Thus $J(z+h)-J(z)=norm(A h)_2^2+alpha norm(h)_2^2$. This proves existence and uniqueness of the minimizer and explains the normal equation.
]

#plate[
  #image("../art/functional-analysis-filter.svg", width: 96%, alt: "The curve t over fifty divided by one plus the square of t over fifty rises to one half at fifty and then decreases.")
][For $alpha=1/2500$ the scaled gain $(sqrt(alpha) t)/(1+alpha t^2)$ peaks at $t=50$. The same curve bounds both signal loss and noise amplification.]

== Split the error into two parts

Insert $y_j=x_j/j+eta_j$ to obtain
$ z_j-x_j=-frac(alpha j,1+alpha j^2)(j x_j)+frac(j,1+alpha j^2)eta_j. $
The first diagonal multiplier has magnitude at most $sqrt(alpha)/2$, and the second at most $1/(2sqrt(alpha))$. The two error vectors may align, so use the triangle inequality and the given bounds.
$ norm(z-x)_2<=frac(K sqrt(alpha),2)+frac(delta,2sqrt(alpha)). $
The two terms have fixed product $K delta/4$. Their sum is smallest when they are equal, giving $alpha=delta/K$ and
$ norm(z-x)_2<=sqrt(K delta). $
For our data $alpha=1/2500$ and the error is at most $0.02$. Each estimate holds simultaneously for every allowed signal and every allowed noise vector.

== Prove no method can do better

For a recovery rule $R:ell^2 -> ell^2$, define its worst-case error as the supremum of $norm(R(A x+eta)-x)_2$ over the allowed pairs $(x,eta)$. The smallest possible worst-case error, taking the infimum over all such rules, is the minimax error. To bound it from below look for two possible signals that lead to identical data.

#plate[
  #image("../art/functional-analysis-ambiguity.svg", width: 96%, alt: "Inputs minus and plus one fiftieth attenuate to opposite values one over 2500 from zero. Either can yield zero readings after noise.")
][Both signals use slot 50. The lower axis magnifies readings by 50. Noise of magnitude $1/2500$ can move either reading to zero.]

#worked[Two indistinguishable worlds][
  Put $v=e_50/50$. Both $x=v$ and $x=-v$ satisfy the smoothness bound with equality when $K=1$. Each can produce $y=0$ by taking $eta=-A x$, since $norm(A v)_2=1/2500=delta$. Any rule must then report the same $w=R(0)$ in both cases.

  By the triangle inequality,
  $ 2norm(v)_2<=norm(w-v)_2+norm(w+v)_2. $
  At least one error is at least $norm(v)_2=0.02$. The upper bound from our regularized solution matches it. Therefore the minimax error for this experiment is exactly $0.02$.
]

The upper bound used bounded operators and a prior bound on weighted coordinates. The lower bound used only the data that the instrument can distinguish. This second argument is what turns a guarantee for one method into a limit on every possible reconstruction.

#pagebreak(weak:true)
== When the peak falls between slots

Can the minimax error be found exactly if $sqrt(K/delta)$ is not an integer? The previous method still gives the bound $sqrt(K delta)$, but testing individual integer slots can leave a small gap. We can close it by using two adjacent slots and altering the recovery rule.

Assume $K/delta>=1$. Choose an integer $m>=1$ with $m^2<=K/delta<=(m+1)^2$, and put $a=m^2$, $b=(m+1)^2$. Seek positive weights $p,q$ for which $p j^2+q/j^2>=1$ at every positive integer $j$, with equality at $m$ and $m+1$. The two equations give
$ p=1/(a+b), quad q=frac(a b,a+b). $
To verify the inequality observe
$ p j^2+q/j^2-1=frac((j^2-a)(j^2-b),(a+b)j^2)>=0. $
The numerator is nonnegative exactly because there is no integer square strictly between $a$ and $b$.

#worked[Fit both error budgets at once][
  Given the reading $y_j$, minimize the scalar quadratic
  $ Q_j (s)=p j^2 s^2+q(s/j-y_j)^2. $
  Its minimizer $z_j=frac(q j y_j,p j^4+q)$ defines a bounded linear rule on $ell^2$, since the multipliers tend to zero. Completing the square gives
  $ Q_j (x_j)=Q_j (z_j)+(p j^2+q/j^2)(x_j-z_j)^2. $
  Drop the nonnegative minimum and use the integer inequality. Summing over $j$ gives the sharper guarantee
  $ norm(x-z)_2^2<=p K^2+q delta^2. $
  The first term uses the smoothness budget. The second uses $x_j/j-y_j=-eta_j$.
]

#pagebreak(weak:true)
#worked[Choose the indistinguishable pair][
  Seek a vector $v$ supported in slots $m$ and $m+1$ with squared amplitudes $P$ and $Q$ respectively. To spend both budgets at equality we require
  $ a P+b Q=K^2, quad P/a+Q/b=delta^2. $
  Solving this pair of equations gives
  $ P=frac(a(b^2 delta^2-K^2),b^2-a^2), quad Q=frac(b(K^2-a^2 delta^2),b^2-a^2). $
  Both are nonnegative by the choice of $m$. Take $v=sqrt(P)e_m+sqrt(Q)e_(m+1)$. Opposite signs of this vector can again produce zero data. Since $p j^2+q/j^2=1$ on its two slots, multiplying the first budget by $p$ and the second by $q$ and adding gives
  $ norm(v)_2^2=P+Q=p K^2+q delta^2. $
  Thus the sharper bound is exact.
]

This calculation illustrates how to design a recovery method from the most difficult inputs. When $a<K/delta<b$, both amplitudes are positive, so this exact lower bound uses two slots. At either endpoint one amplitude vanishes, recovering the single-slot construction.

#practice[
+ For the numerical experiment compute the Tikhonov weights at slots 1, 50 and 100. Compare each with exact inversion.
+ For a general cutoff $N$ show that the squared error bound for hard truncation is sharp by specifying $x$ and $eta$ together.
+ If $sqrt(K/delta)$ is an integer $m$, prove the minimax error is $sqrt(K delta)$. Which pair realizes the lower bound?
+ For $K=1$, $delta=1/2600$, find the best lower bound from pairs supported in one coordinate. Compare it with the Tikhonov bound.
+ Given only the first $N$ noisy readings, use the Tikhonov formula there and zero elsewhere. Derive a guarantee combining the noise estimate and a bound for the invisible tail.
+ Suppose $A$ is replaced by $B$ with $(B x)_j=x_j/j^2$ while the same smoothness assumption holds. Design a hard cutoff and a two-signal lower bound for $K=1$ and $delta=10^(-6)$. What scale of error do they predict?
+ Compare the exact squared minimax error with $K delta$ for $K>=delta$ by factoring the difference. Determine the minimax error also for $0<K<delta$.
][
+ Use $j/(1+j^2/2500)$. The weights are $2500/2501$, $25$ and $20$, compared with $1$, $50$ and $100$. Suppression is strongest in relative terms at 100 among these slots.
+ Let $x=K e_(N+1)/(N+1)$ and $eta=delta e_N$. The noise contributes $N delta$ in coordinate $N$ and the missing signal contributes $K/(N+1)$ in slot $N+1$. Their squared lengths add, attaining the bound.
+ Take $v=(K/m)e_m$. The weighted norm is $K$ and $norm(A v)_2=K/m^2=delta$. Opposite inputs $plus.minus v$ give zero data with opposite admissible noises. Their half-distance $K/m=sqrt(K delta)$ matches the regularized upper bound.
+ In slot $j$, a symmetric pair $plus.minus a e_j$ can produce zero data for $a<=min(1/j,j/2600)$. Any pair in that slot sharing data has half-distance bounded by the same minimum by the triangle inequality. The rising and falling bounds cross at $sqrt(2600)$, between 50 and 51. Compare $50/2600=1/52$ and $1/51$ to obtain $1/51$, about $0.019608$, below the upper bound $1/sqrt(2600)$ by a small positive amount.
+ On the measured coordinates the same bias and noise proof gives norm error at most $sqrt(K delta)$ for $alpha=delta/K$. The omitted tail has norm at most $K/(N+1)$ and is orthogonal to the measured error. Thus total error is at most $sqrt(K delta+K^2/(N+1)^2)$.
+ Keep the first $N$ coordinates with gains $j^2$. Squared error is at most $N^4 delta^2+1/(N+1)^2$. Balance $N^2 delta$ with $1/N$ to choose $N=100$. The error is below $0.0141$. With $v=e_100/100$, both signs satisfy the prior and $norm(B v)_2=10^(-6)$. The zero-data argument forces error at least $0.01$. Both bounds are on the scale $delta^(1/3)$.
+ We have $K delta-(p K^2+q delta^2)=frac((K-a delta)(b delta-K),a+b)$. This is nonnegative, with strict improvement for an interior ratio $a<K/delta<b$. If $K<delta$, report zero for every input. The ordinary norm never exceeds the weighted bound $K$. Both signs of $K e_1$ can give zero readings under admissible noise, so the minimax error is exactly $K$ in this range.
]
