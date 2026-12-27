#import "../press.typ": *
#show: course.with("series", 17, 21, [How many terms of an infinite sum must you actually compute to trust the first six decimals?])
#start[You can manipulate powers and logarithms, evaluate limits of sequences, use induction, and differentiate and integrate elementary functions.][You will test sums for convergence, control the tails, turn series into functions, and certify a numerical value using a rapidly converging expansion.]

= What partial sums measure

Take a strip of length one. Cut off $1/2$, then $1/6$, then $1/12$, then $1/20$, always measuring against the original strip. What pattern do you see in the amount left? Can you predict how many cuts it will take to leave less than one hundredth?

The removed lengths are $a_n=1/(n(n+1))$ for $n=1,2,dots.c$ The first four totals are $1/2,2/3,3/4,4/5$. The individual pieces become smaller. The total length already removed becomes larger. We must keep these two sequences separate.

#plate[
  #image("../art/series-two.svg", width: 97%, alt: "From left to right, the first eight terms fall from one half toward zero. The matching totals rise from one half toward a dashed line at one.")
][The left graph measures one cut. The right graph records all cuts through a given index. Each bar on the left is the change in the right-hand sequence.]

#idea[Partial sums and convergence][
  Given terms $a_n$, set $S_0=0$ and $S_N=sum_(n=1)^N a_n$. The series $sum_(n=1)^infinity a_n$ converges to $S$ if the sequence $S_N$ tends to a finite real number $S$. Its remainder after $N$ terms is $R_N=S-S_N$. Otherwise the series diverges.
]

A limit of partial sums means that for each $epsilon>0$ there is a threshold $N_0$ with $abs(S_N-S)<epsilon$ for *all* $N>=N_0$. An isolated partial total close to a target gives no guarantee about what the later terms do.

== Find the hidden cancellation

#worked[An exact tail from a finite calculation][
  The identity
  $ 1/(n(n+1))=1/n-1/(n+1) $
  turns the partial sum into a telescoping sum.
  $ S_N=(1-1/2)+(1/2-1/3)+dots.c $
  $ + (1/N-1/(N+1))=1-1/(N+1). $
  The remaining strip has length $1/(N+1)$. This tends to zero, so the series sums to one. To leave strictly less than 0.01 we need $N+1>100$, first true at $N=100$.
]

A general term of the form $b_n-b_(n+1)$ gives a partial sum $b_1-b_(N+1)$. It converges exactly when $b_n$ has a finite limit. The order of calculation matters. Cancel within a finite sum before taking the limit. Separating the opening example into two infinite reciprocal sums would produce two divergent expressions.

== What the terms must do

If $S_N->S$, then $a_N=S_N-S_(N-1)->S-S=0$. This necessary condition gives a quick test for divergence. For example $n/(2n+1)->1/2$, so the series formed from these terms diverges.

The converse fails. In the harmonic series $sum_(n=1)^infinity 1/n$, each term does tend to zero. But the terms from $n=N+1$ through $2N$ are all at least $1/(2N)$. There are $N$ of them. Their total is at least $1/2$ no matter how far out we start. The cumulative totals cannot settle.

#idea[Cauchy criterion for series][
  A real series converges exactly when for every $epsilon>0$ there is an $N$ such that
  $ abs(sum_(n=p+1)^q a_n)<epsilon quad "for all" q>p>=N. $
  This is the Cauchy condition for $S_N$ because the sum is $S_q-S_p$.
]

Here we use completeness of the real numbers. A sequence is Cauchy if all sufficiently late pairs of terms are arbitrarily close. Every convergent sequence has this property by the triangle inequality. Conversely a real Cauchy sequence is bounded. It therefore has a convergent subsequence, obtained by repeatedly halving a bounded interval and retaining a half containing infinitely many terms. All late terms lie close to a late member of that subsequence and hence to its limit.

#worked[Changing the starting index][
  Removing a fixed number of terms subtracts a fixed constant from every sufficiently late partial sum. Thus convergence is unchanged. In the strip series the total from $n=5$ onward is $1-4/5=1/5$. The tail is itself an infinite sum whose starting index carries numerical information.
]

== Read a remainder backward

If a series has sum $S$ and remainders $R_n$, then $a_n=R_(n-1)-R_n$ because $R_n=S-S_n$. For example, if the missing amount after $n$ steps is $1/(n+1)^2$ starting at $n=0$, then the total is $R_0=1$ and the terms are $1/n^2-1/(n+1)^2$. Summing this difference through $N$ immediately recovers $1-1/(N+1)^2$. Designing terms from a desired tail is a useful way to create test examples.

#practice[
+ Write the first four terms and partial sums for $a_n=2/(n(n+2))$.
+ Find the sum of that series and its exact remainder after $N$ terms.
+ Decide whether $sum_(n=1)^infinity (3n^2+1)/(n^2+7)$ can converge. State the precise test used.
+ If $S_N=4-1/2^N$ for $N>=1$ and $S_0=0$, recover $a_1$ and a formula for later terms. What is the total?
+ Can a divergent series have bounded partial sums? Give an example and show which Cauchy condition fails.
][
+ The terms are $2/3,1/4,2/15,1/12$. Adding successively yields $2/3,11/12,21/20,17/15$. The fact that a partial sum exceeds one is harmless.
+ Use $2/(n(n+2))=1/n-1/(n+2)$. Cancellation leaves $S_N=1+1/2-1/(N+1)-1/(N+2)$, including $N=1$ after simplifying. The sum is $3/2$ and the remainder is $1/(N+1)+1/(N+2)$.
+ The terms tend to 3 after division by $n^2$. The necessary term test therefore proves divergence.
+ The first term is $S_1=7/2$. For $n>=2$, $S_n-S_(n-1)=2^(-(n-1))-2^(-n)=2^(-n)$. The totals tend to 4.
+ Take $1-1+1-1+dots.c$ The partial sums alternate between one and zero. In every tail there are consecutive partial sums a distance one apart, violating the Cauchy requirement for $epsilon=1/2$.
]

= What a geometric sum controls

A pulse returns from a reflector with half the magnitude and the opposite sign. If the first contribution is one, the accumulated signed signal begins
$ 1, quad 1-1/2, quad 1-1/2+1/4, quad dots.c $
Will the alternating returns settle to a predictable value? How much could be missed by stopping after ten arrivals?

#plate[
  #image("../art/series-geometric.svg", width: 95%, alt: "The endpoints move right to 1, left to one half, right to three quarters, then left to five eighths. A vertical line marks two thirds.")
][Each arrow begins at the previous partial sum. The endpoints alternate about a target at $2/3$ while the arrow lengths halve.]

== Count the terms before summing

We often begin geometric sums at $k=0$. The partial sum through exponent $N$ then has $N+1$ terms. Multiplying by $r$ and subtracting leaves just two end terms.
$ S_N=a+a r+dots.c+a r^N, $
$ (1-r)S_N=a-a r^(N+1). $
Thus, for $r!=1$, the finite total is $a(1-r^(N+1))/(1-r)$. When $r=1$ the total is $(N+1)a$.

#idea[Geometric series][
  For $abs(r)<1$,
  $ sum_(k=0)^infinity a r^k=a/(1-r), quad R_N=frac(a r^(N+1),1-r). $
  For $a!=0$ and $abs(r)>=1$, the terms fail to approach zero.
]

To justify $r^n->0$ when $0<abs(r)<1$, write $1/abs(r)=1+h$ with $h>0$. The binomial expansion gives $(1+h)^n>=1+n h$, so $abs(r)^n<=1/(1+n h)->0$. A zero ratio is immediate after the initial term.

#worked[Ten arrivals][
  For the reflector $a=1$ and $r=-1/2$. The accumulated signal tends to $1/(1+1/2)=2/3$. Ten arrivals have exponents 0 through 9. The remainder is
  $ R_9=frac((-1/2)^10,1+1/2)=1/1536. $
  Its positive sign means the ten-term approximation is low. The total of the magnitudes still to come is $2^(-10)/(1-1/2)=1/512$. Cancellation makes the signed error smaller than this bound.
]

== Shift a weighted sum

Consider $W_N=sum_(k=1)^N k r^k$. Multiplication by $r$ shifts the powers while leaving the coefficients in place. Subtract the shifted sum. Every coefficient from the first through the $N$th drops to one, and an end term remains.
$ (1-r) W_N=sum_(k=1)^N r^k-N r^(N+1). $
To pass to the limit for $abs(r)<1$, we must show the end term vanishes. For $r!=0$, choose $q$ strictly between $abs(r)$ and 1. The ratio of consecutive magnitudes of $N r^(N+1)$ equals $(1+1/N)abs(r)$, eventually below $q$. From then on the magnitudes shrink at least geometrically. Thus
$ sum_(k=1)^infinity k r^k=r/(1-r)^2. $
For $r=0$ both sides vanish. This proof never differentiates an infinite expression.

#worked[An average waiting time in a model][
  Suppose the chance that a recording starts on trial $k$ is $p(1-p)^(k-1)$ for $k>=1$, with $0<p<1$. The probabilities add to $p/(1-(1-p))=1$. Their weighted average trial number is
  $ sum_(k=1)^infinity k p(1-p)^(k-1)=1/p $
  by the weighted identity with $r=1-p$. At $p=1/4$ the average is four trials. The model assigns positive probability to much longer waits as well.
]

== A reusable tail bound

Suppose for all $n>=N_0$ we have $abs(a_(n+1))<=q abs(a_n)$ with $0<q<1$. For every $N>=N_0$, the future magnitudes are bounded by a geometric list starting at $abs(a_(N+1))$. The Cauchy criterion proves convergence and yields
$ abs(R_N)<=frac(abs(a_(N+1)),1-q). $
The first omitted term alone is rarely the entire error. A uniform ratio bound on successive magnitudes controls the rest of the tail.

#practice[
+ Find $sum_(k=3)^infinity 5(2/3)^k$. Explain why the starting index changes the numerator.
+ Find the first number of terms of $1+1/3+1/9+dots.c$ needed to give error below $10^(-4)$.
+ Use the weighted identity to evaluate $sum_(k=1)^infinity k/2^k$ and $sum_(k=1)^infinity k(-1/2)^k$.
+ A convergent series has $abs(a_(11))=0.003$ and every subsequent magnitude is at most 60% of its predecessor. Bound the error after ten terms.
+ For $abs(r)<1$, use the same shift argument on $V_N=sum_(k=1)^N k^2 r^k$ to find the infinite sum. Justify the discarded end term.
][
+ The first term is $5(2/3)^3=40/27$. Divide by $1-2/3$ to obtain $40/9$. Terms with exponents zero through two are absent.
+ After $m$ terms the remainder is $(3/2)3^(-m)$. We need $3^m>15000$. Since $3^8=6561$ and $3^9=19683$, take nine terms.
+ With $r=1/2$ the answer is $(1/2)/(1/2)^2=2$. With $r=-1/2$ it is $(-1/2)/(3/2)^2=-2/9$.
+ The remaining magnitudes have total at most $0.003/(1-0.6)=0.0075$. The signed error has magnitude at most that total.
+ The shift gives $(1-r)V_N=sum_(k=1)^N (2k-1)r^k-N^2 r^(N+1)$. For nonzero $r$ the last magnitude has consecutive ratio $(1+1/N)^2 abs(r)$, eventually below a fixed $q<1$. Taking limits yields $(1-r)V=2r/(1-r)^2-r/(1-r)$, so $V=r(1+r)/(1-r)^3$. At zero the answer is immediate.
]

= Comparing positive series

How could you tell whether $sum_(n=1)^infinity 1/(n^2+3n+7)$ converges without evaluating any partial sum exactly? The denominator behaves much like $n^2$ for large $n$. A comparison should be able to transfer what we know about the simpler series.

== Positivity changes the question

For $a_n>=0$, the partial sums are nondecreasing. If they are bounded above, their supremum is their limit. Given $epsilon>0$, some partial sum exceeds the supremum minus $epsilon$, and all later ones do as well. Thus for nonnegative terms a finite upper bound suffices to prove convergence.

If $0<=a_n<=b_n$ eventually and $sum b_n$ converges, the partial sums of the $a_n$ tail are bounded by the corresponding totals of the larger tail. Conversely if $sum a_n$ diverges, the larger nonnegative series must diverge. The word “eventually” accounts for the irrelevance of a finite beginning.

#worked[Build a comparison from a limit][
  Suppose $a_n,b_n>0$ eventually and $a_n/b_n->L$ with $0<L<infinity$. For large enough $n$,
  $ L/2 b_n<=a_n<=3L/2 b_n. $
  The two inequalities transfer convergence in either direction, since multiplying by a positive constant preserves convergence. This is limit comparison.

  For the opening question, compare with $1/n^2$. The ratio is $1/(1+3/n+7/n^2)->1$. We still need a reason the benchmark converges.
]

== Fit rectangles under a curve

#plate[
  #image("../art/series-integral.svg", width: 96%, alt: "Five rectangles of width one reach a falling curve at their top left corners in the first view and their top right corners in the second.")
][For a nonnegative decreasing function, every unit interval fits between the rectangles built from its two endpoints.]

Suppose $f$ is positive, continuous and nonincreasing on $[1,infinity)$. On $[n,n+1]$ the integral lies between $f(n+1)$ and $f(n)$. Summing gives
$ sum_(n=2)^(N+1) f(n)<=integral_1^(N+1) f(x) dif x<=sum_(n=1)^N f(n). $
The two outside sums differ by at most $f(1)$. Consequently $sum f(n)$ converges exactly when the improper integral converges. The improper integral is the limit of the finite integrals as the upper endpoint tends to infinity. Nonnegative heights let us check boundedness at integer endpoints.

#idea[The power benchmark][
  The series $sum_(n=1)^infinity 1/n^p$ converges exactly for $p>1$. For $p>0$ integrate $x^(-p)$ from 1 to $B$. If $p!=1$ the result is $(B^(1-p)-1)/(1-p)$, finite in the limit just for $p>1$. At $p=1$ it is $ln B$, which grows unboundedly. For $p<=0$ the terms fail to approach zero.
]

== Estimate a positive remainder

Shift the same rectangles to start after $N$. For a convergent series the remainder satisfies
$ integral_(N+1)^infinity f(x) dif x<=R_N<=integral_N^infinity f(x) dif x. $
The first omitted rectangle starts at index $N+1$. Putting its right edge or left edge against the graph explains the two different cutoffs.

#worked[How much is left after 100 terms?][
  For $sum 1/n^2$, the bounds give $1/101<=R_100<=1/100$. The tail is near one hundredth, even though the next term alone is below one ten-thousandth. Adding the midpoint of the two bounds to $S_100$ gives error at most $1/20200$.
]

== Condense exponentially growing blocks

For decreasing nonnegative $a_n$, group indices $2^k$ through $2^(k+1)-1$. There are $2^k$ terms. If $C_k=2^k a_(2^k)$, each block sum lies between $C_(k+1)/2$ and $C_k$. Comparing grouped totals proves that $sum a_n$ converges exactly when $sum_(k=0)^infinity C_k$ converges. This is Cauchy condensation.

For $a_n=1/(n(ln n)^p)$ starting at $n=2$ and $p>0$, the condensed series has terms $1/(k ln 2)^p$ for $k>=1$. It converges exactly when $p>1$. The extra logarithm can move a borderline divergent series either side of the convergence threshold depending on its exponent.

#practice[
+ Test $sum_(n=1)^infinity (3n+2)/(n^3+1)$ by limit comparison.
+ Test $sum_(n=1)^infinity 1/sqrt(n^2+1)$ by direct comparison from below.
+ How many terms of $sum 1/n^3$ guarantee a tail below $10^(-5)$ using the upper integral bound?
+ Determine whether $sum_(n=2)^infinity 1/(n ln n)$ and $sum_(n=2)^infinity 1/(n(ln n)^2)$ converge. Verify by an integral as well as condensation.
+ Suppose $a_n/b_n->0$ with positive terms. Which direction of limit comparison survives? Give an example showing why the other can fail.
][
+ Divide by $1/n^2$. The ratio $(3n^3+2n^2)/(n^3+1)$ tends to 3, so the series converges with the square benchmark.
+ Since $n^2+1<=2n^2$ for $n>=1$, each term is at least $1/(sqrt(2)n)$. This constant multiple of the harmonic series diverges.
+ We have $R_N<=integral_N^infinity x^(-3) dif x=1/(2N^2)$. Requiring $N^2>50000$ gives $N=224$ as the first integer certified by this bound.
+ Condensation gives constant multiples of $1/k$ and $1/k^2$, respectively. The first diverges and the second converges. Substitution $u=ln x$ in the integrals starting at two gives integrals of $1/u$ and $1/u^2$ from $ln 2$ onward, confirming both.
+ Eventually $a_n<=b_n$, so convergence of $sum b_n$ implies convergence of $sum a_n$. But $a_n=1/n^2$ and $b_n=1/n$ have ratio tending to zero while the smaller series converges and the larger diverges.
]

= When ratios and roots decide

Terms like $3^n/n!$ combine two fast processes. Comparing their sizes directly at a large index can be difficult. Comparing the next term with the current one removes nearly every factor. Here $n! = 1 dot 2 dot dots.c dot n$ with $0! = 1$.

== A geometric bound in disguise

#idea[Ratio test][
  Suppose $a_n!=0$ for all sufficiently large $n$ and $abs(a_(n+1)/a_n)->L$. If $L<1$, the series of absolute values converges. If $L>1$, including growth to infinity, the terms fail to approach zero. The case $L=1$ calls for another argument.
]

For $L<1$, choose $q$ with $L<q<1$. Eventually all ratios are at most $q$, and geometric tail comparison applies. For $L>1$, late magnitudes increase from a positive starting value and cannot approach zero. The same test proves convergence of a signed series when the absolute values pass, since every signed tail is bounded by the tail of magnitudes.

#worked[Factorial cancellation gives an error bound][
  For $a_n=3^n/n!$ the ratio is $3/(n+1)$, tending to zero. After term $a_9$, the first omitted term is $a_10=3^10/10!$. Starting at that omitted term every subsequent ratio is at most $3/11$. Thus
  $ R_9<=frac(3^10,10!) 1/(1-3/11). $
  The index used for the ratio is one step beyond the first omitted term. A looser bound $3/10$ would also work.
]

The ratio for $1/n^p$ approaches one for every fixed $p$. Some such series converge and others diverge. Equality with one in the limit leaves both possibilities open.

== Use an average multiplicative scale

Suppose $abs(a_n)^(1/n)$ is eventually at most $q<1$. Raising to the $n$th power gives $abs(a_n)<=q^n$. Conversely, if the root is at least one infinitely often, the terms fail to tend to zero. The root test can handle zeros and strongly alternating ratios.

#plate[
  #image("../art/series-root.svg", width: 96%, alt: "Ratio dots jump above and below the line at 1. The even roots lie on the line at one half. The odd roots descend toward it from above.")
][For $a_n=4 dot 2^(-n)$ at odd indices and $a_n=2^(-n)$ at even indices, successive ratios alternate between $1/8$ and 2. The roots approach $1/2$.]

The odd roots are $4^(1/n)/2$, approaching $1/2$ because $4^(1/n)=e^((ln 4)/n)->1$. The even roots are exactly $1/2$. Despite the jumps, the root test supplies an eventual geometric bound. Direct comparison with $4 dot 2^(-n)$ gives the same verdict.

#idea[Root test with an upper limit][
  Let $L=limsup_(n->infinity) abs(a_n)^(1/n)$. The upper limit is the limit of the suprema of successive tails, allowing infinity. If $L<1$ the series converges absolutely. If $L>1$ it diverges. At $L=1$ either behavior is possible.
]

For $L<1$, all roots lie below a fixed $q$ with $L<q<1$ eventually. For $L>1$, infinitely many roots exceed one. This form also handles a series with many zero terms. The occasional nonzero entries cannot be dismissed simply because they are sparse.

#worked[Exponential versus polynomial growth][
  For $a_n=n^4/3^n$, the root is $n^(4/n)/3$. Its numerator equals $e^((4ln n)/n)$ and tends to one. Indeed $ln n=integral_1^n 1/t dif t<=integral_1^n 1/sqrt(t) dif t<2sqrt(n)$, so $(ln n)/n->0$. The limiting root is $1/3$, proving convergence.
]

== A power can conceal a familiar limit

For $a_n=(n/(n+1))^(n^2)$, take the $n$th root. It becomes $(1+1/n)^(-n)$. The derivative of $ln x$ at 1 gives $n ln(1+1/n)->1$, so the root tends to $e^(-1)$. The series converges. Replacing $n^2$ by $n$ would instead make the terms themselves tend to $e^(-1)$, forcing divergence.

== A quotient close to one can still help

If a ratio tends to one, compare it directly with the ratio of a familiar sequence. For positive $a_n,b_n$, the inequality $a_(n+1)/a_n<=b_(n+1)/b_n$ says $a_n/b_n$ is nonincreasing. If the inequality holds from $N$ onward, then $a_n<=(a_N/b_N)b_n$ throughout that tail.

For example, let $a_1=1$ and $a_(n+1)/a_n=n/(n+3)$. Compare with $b_n=1/n^2$. For $n>=1$ we have $(n+1)^2<=n(n+3)$, hence $n/(n+3)<=n^2/(n+1)^2$. The series of $a_n$ converges by comparison with $1/n^2$, even though both ratios tend to one.

#practice[
+ Test $sum_(n=1)^infinity n!/5^n$ by the ratio test.
+ Test $sum_(n=1)^infinity n! / n^n$ by simplifying the consecutive ratio. Justify the limiting constant.
+ Use roots on $sum_(n=1)^infinity ((2n+1)/(3n+7))^n$.
+ A series has $a_n=2^(-n)$ when $n$ is a square and zero otherwise. Explain why the quotient test is awkward and give a rigorous decision.
+ For $a_n=1/n^2$ and $b_n=1/n$, find both limiting ratios and roots. What other method distinguishes their sums?
][
+ Consecutive magnitudes have ratio $(n+1)/5$, eventually greater than one. The terms grow and the sum diverges.
+ The ratio is $(n/(n+1))^n=(1+1/n)^(-n)$. Its logarithm tends to $-1$ by the derivative of the logarithm at one. The ratio tends to $e^(-1)<1$, so the sum converges.
+ Each root is $(2n+1)/(3n+7)$, tending to $2/3$. The root test yields convergence.
+ Division by a zero term is unavailable at many indices. The roots equal $1/2$ on square indices and zero elsewhere, so their upper limit is $1/2$ and the series converges. Direct comparison with $2^(-n)$ also works.
+ The ratios are $(n/(n+1))^2$ and $n/(n+1)$, both tending to one. The roots are $e^((-2ln n)/n)$ and $e^(( -ln n)/n)$, both tending to one as well. The integral test gives convergence for exponent two and divergence for exponent one.
]

= Alternation and certified errors

The harmonic series diverges. Change every second sign and consider
$ 1-1/2+1/3-1/4+1/5-1/6+dots.c $
The first partial sums are $1,1/2,5/6,7/12,dots.c$ The odd and even totals seem to approach the same value from opposite sides. Which properties of the terms force that behavior?

#plate[
  #image("../art/series-alternate.svg", width: 96%, alt: "The left endpoints, sums 2, 4, 6 and 8, move right. The right endpoints, sums 1, 3, 5 and 7, move left toward the same dashed line.")
][The endpoints are consecutive even and odd partial sums of the alternating harmonic series. The shrinking intervals all contain the limit.]

#idea[Alternating series test][
  Suppose $b_n>=0$, $b_(n+1)<=b_n$, and $b_n->0$. Then $sum_(n=1)^infinity (-1)^(n+1)b_n$ converges. The sum lies between consecutive partial sums. Consequently $abs(R_N)<=b_(N+1)$, and any nonzero remainder has the sign of the next term.
]

Write $S_N$ for these partial sums. The difference $S_(2k+2)-S_(2k)=b_(2k+1)-b_(2k+2)$ is nonnegative, so the even totals rise or stay fixed. The odd totals fall or stay fixed by the same calculation with signs reversed. Each even total is at most the preceding odd total. The nested intervals $[S_(2k),S_(2k-1)]$ have lengths $b_(2k)->0$. Their endpoints converge to one common value. Every partial sum is an endpoint of one of these intervals, establishing convergence.

The same pattern also brackets the limit between $S_(2k)$ and $S_(2k+1)$. This gives the stated error bound after any number of terms. If monotonicity begins only after a finite index, apply the theorem to that tail, reversing all signs first if necessary.

== Estimate before calculating

#worked[How many terms for a specified error?][
  Approximate $sum_(n=1)^infinity (-1)^(n+1)/n^3$ to absolute error below $0.0001$. The terms decrease to zero in magnitude. Ask for $1/(N+1)^3<10^(-4)$. Since $21^3=9261$ and $22^3=10648$, $N=21$ is enough by this test.

  The 21st partial sum ends on a positive term, so it is an upper bound. The 22nd is a lower bound. Their midpoint has error at most half their difference, giving a further improvement once both are available.
]

For the alternating harmonic series itself, this guarantee is expensive. A target error strictly below $10^(-6)$ requires a first omitted denominator above one million under the test. The sum converges, yet this representation is slow for numerical work. We will construct much faster ones.

== Absolute and conditional convergence

A series is *absolutely convergent* when $sum abs(a_n)$ converges. It is *conditionally convergent* when $sum a_n$ converges while $sum abs(a_n)$ diverges. Absolute convergence implies ordinary convergence by the Cauchy criterion and
$ abs(sum_(n=p)^q a_n)<=sum_(n=p)^q abs(a_n). $
The alternating harmonic series is conditional. The example with cubes is absolute by the power benchmark. Alternation alone does not settle the distinction.

#worked[What if magnitudes tend to zero unevenly?][
  Let $a_(2k-1)=1/k$ and $a_(2k)=-1/(2k)$. The terms alternate in sign and tend to zero. Each pair contributes $1/(2k)$, so the even partial sums diverge like half the harmonic sum. Here the magnitude jumps up from $1/(2k)$ to $1/(k+1)$ for $k>1$. A convergence test that discards the monotonicity hypothesis would fail.
]

Monotonicity is sufficient, and there are other ways to prove convergence. For example a sequence of signed terms with magnitudes bounded by $2/n^2$ converges absolutely even if the magnitudes repeatedly increase.

== Make rounding part of the proof

Approximating each of many terms separately can introduce additional error. Suppose the first $N$ terms are each rounded with absolute error at most $eta$. Even if the omitted part is below the next-term estimate, the actual computed answer can differ from the true sum by up to $N eta+b_(N+1)$. This follows by adding the $N$ individual error bounds and the analytical tail bound.

For the alternating cubes with $N=21$, the next-term bound is $1/22^3$, about $0.00009391$. Rounding every included term to seven places after the decimal introduces at most $21 dot 0.00000005=0.00000105$. Together these stay below $0.0001$. The same conclusion from six-place rounding would need a sharper estimate or a longer sum.

#practice[
+ Classify $sum_(n=1)^infinity (-1)^n/sqrt(n)$ and $sum_(n=1)^infinity (-1)^n/n^(3/2)$ as absolute, conditional or divergent.
+ For the alternating harmonic series, find a guaranteed interval using $S_4,S_5$. What is the error guarantee for the midpoint?
+ How many terms guarantee error below $10^(-5)$ for $sum_(n=1)^infinity (-1)^(n+1)/2^n$ by the alternating test? Improve the answer if possible with the exact geometric remainder.
+ Show that $sum_(n=2)^infinity (-1)^n (ln n)/n$ converges conditionally. Check the derivative of the magnitude function.
+ Construct an alternating series with infinitely many increases in magnitude which nevertheless converges absolutely. Verify both claims.
][
+ The first converges by decreasing magnitudes tending to zero, but exponent $1/2$ makes the absolute sum diverge. It is conditional. The second is absolute since $3/2>1$.
+ We have $S_4=7/12$ and $S_5=47/60$. The interval has width $1/5$ because only one term differs. Its midpoint $41/60$ is within $1/10$ of the limit.
+ The alternating bound is $2^(-(N+1))$. Since $2^16=65536$ and $2^17=131072$, take $N=16$. The exact error is $1/(3 dot 2^N)$ from the geometric formula. At $N=15$ this is $1/98304>10^(-5)$, so the exact minimum is also 16.
+ For $x>e$, the derivative $(1-ln x)/x^2$ is negative. Also $(ln n)/n->0$, so the alternating tail converges. For $n>=3$ its magnitude exceeds $1/n$, proving absolute divergence.
+ Set $a_(2k-1)=1/k^2$ and $a_(2k)=-1/(4k^2)$. For $k>1$, $1/(k+1)^2>1/(4k^2)$, so each new positive term increases the magnitude. The absolute pair sums are $5/(4k^2)$, summable by the power benchmark.
]

= Changing the order of addition

Shuffling eight terms leaves their sum unchanged. An infinite rearrangement has a different difficulty. At any finite stage the new order can include terms far out in the original list while leaving gaps in the beginning. Do the missing and extra terms eventually cancel?

#plate[
  #image("../art/series-reorder.svg", width: 96%, alt: "Lines link terms in the alternating harmonic series to their new positions. The denominator order changes from 1 through 8 to 1, 3, 2, 5, 7, 4, 6, 8.")
][A finite permutation of the first eight terms. The two completed rows have equal totals, but their intermediate partial sums can differ.]

A *rearrangement* chooses a bijection $sigma:NN->NN$ and lists the terms $a_(sigma(1)),a_(sigma(2)),dots.c$ Every original index appears exactly once. A *grouping* leaves the order fixed but places parentheses around successive finite blocks. These operations have different consequences.

== Every grouping of a convergent sum works

If $S_N->S$, totals after complete consecutive blocks are a subsequence of the partial sums, so they also approach $S$. The converse can fail. Grouping $(1-1)+(1-1)+dots.c$ gives zero at every complete pair, whereas the ungrouped series diverges. To recover ungrouped convergence one must also control the fluctuations inside blocks.

#worked[Absolute convergence protects every order][
  Suppose $sum abs(a_n)$ converges, with signed sum $S$. Choose $N$ such that $sum_(n>N) abs(a_n)<epsilon$. In a rearranged list there is an $M$ by which all original indices $1,dots.c,N$ have appeared. Take the largest of their finitely many new positions.

  For any $m>=M$, the difference between $S$ and the rearranged $m$-term sum consists entirely of omitted original terms with index above $N$. To justify this, compare first with an original partial sum beyond every one of the selected indices, then pass to the limit. Its absolute magnitude is bounded by the whole absolute tail, below $epsilon$. Hence every rearrangement converges to $S$.
]

== An order that changes a sum

Let $S$ be the alternating harmonic sum. It is positive since the even totals are at least $1/2$. Form a new series by taking one unused positive term and then two unused negative terms, each in its original sign order.
$ 1-1/2-1/4+1/3-1/6-1/8+dots.c $
Every positive odd reciprocal and every negative even reciprocal is used once. The $k$th three-term block is
$ 1/(2k-1)-1/(4k-2)-1/(4k) $
$ =1/2 (1/(2k-1)-1/(2k)). $
Therefore the total after $3m$ terms is half the original $2m$-term partial sum and approaches $S/2$. Within each late block the possible extra contribution is bounded in magnitude by the sum of its three magnitudes, which tends to zero. Thus all rearranged partial sums tend to $S/2$. The order really changed the limit.

== Why any target can be reached

For a real sequence define its positive and negative parts $a_n^+=max(a_n,0)$ and $a_n^-=max(-a_n,0)$. They satisfy
$ a_n=a_n^+-a_n^-, quad abs(a_n)=a_n^++a_n^-. $
If $sum a_n$ is conditionally convergent, both nonnegative part sums must diverge to infinity. If one were finite, convergence of the signed partial sums would force the other to be finite as well, giving absolute convergence.

#idea[Rearrangement to a prescribed real total][
  For a conditionally convergent real series and target $T$, take unused positive terms in order until the running total exceeds $T$. Then take unused negative terms in order until the total falls below $T$. Repeat. Insert any zero terms along the way, one per stage until exhausted.
]

Both supplies are infinite in total magnitude, so each crossing can be achieved in finitely many terms. If the initial total is already above the target, begin by taking negatives. Each subsequent crossing uses at least one new term of its sign. Maintaining the original order within each sign therefore uses every term eventually.

The overshoot at a crossing is at most the size of its last term. These sizes tend to zero because the original terms do and no index is reused. Between crossings, the total moves monotonically between the two nearby boundary totals. All sufficiently late partial sums must therefore lie within any prescribed tolerance of $T$.

#practice[
+ Group the alternating harmonic series into pairs and show the $k$th grouped term is $1/((2k-1)(2k))$. Why does this positive series have the same sum as the original?
+ Can permuting the first million terms of a conditionally convergent series while leaving later terms in place change its limit? Explain.
+ Starting from the alternating harmonic series, take two unused positives followed by one unused negative. Express the $3m$-term total using original harmonic sums $H_n=sum_(k=1)^n 1/k$. Show the limit is $3S/2$.
+ Prove that if the grouped sums converge, the block lengths are bounded by one common integer, and $a_n->0$, then the ungrouped sums converge to the same value.
+ Explain how to rearrange a conditionally convergent real series so that the partial sums diverge to positive infinity while still using all negative terms.
][
+ The pair is $1/(2k-1)-1/(2k)=1/((2k-1)(2k))$. The grouped partial sums are the even original partial sums, a subsequence of a convergent sequence.
+ No. All partial sums from one million terms onward are identical to the original ones, because the first million terms occur exactly once within that prefix.
+ The positive sum is $H_(4m)-H_(2m)/2$ and the negative sum is $-H_m/2$. Their total equals $(H_(4m)-H_(2m))+1/2(H_(2m)-H_m)$. Since $H_(2j)-H_j$ equals the original alternating sum through $2j$, both differences tend to $S$. The resulting total tends to $3S/2$. Extra incomplete-block terms vanish in magnitude.
+ Suppose every block has length at most $B$. Past a suitable index every term has magnitude below $epsilon/(2B)$. A partial block then contributes less than $epsilon/2$. If all preceding completed-block totals are within $epsilon/2$ of the grouped limit from some stage on, the full totals are within $epsilon$.
+ At stage $k$ take at least one unused positive and continue through positives until the running sum exceeds $k$. Then include one unused negative, and a zero if available. Late negatives have magnitude below one, so the end of stage $k$ is above $k-1$. Between these endpoints the intermediate sums first rise and then fall once. The lower bounds tend to infinity, and every sign list is exhausted in order.
]

= Cancellation beyond alternating signs

Suppose a sequence repeats the block $1,1,-2$. Its terms do not alternate, but each block adds to zero. If the $n$th term is divided by $n$, the three contributions in one block no longer cancel exactly. Does the weighted sum still converge?

== Put partial sums to work

For real $a_1,a_2,dots.c$, write $A_0=0$ and $A_n=sum_(j=1)^n a_j$. Thus $a_n=A_n-A_(n-1)$. When the cumulative totals stay bounded, the positive and negative changes are balancing one another over long stretches.

#plate[
  #image("../art/series-summation.svg", width: 95%, alt: "The eight bars have heights 1, 3, 2, 4, 2, 3, 1 and 2. An arrow spans each change, starting with a rise from zero to one.")
][The heights show one possible sequence of partial sums. Each arrow is an original signed term, recovered as a difference of neighboring heights.]

Multiply $a_n=A_n-A_(n-1)$ by $b_n$, add through $N$, and shift the index in the second sum. The coefficient of $A_n$ becomes $b_n-b_(n+1)$ except for the final $A_N$. This rearrangement, called *summation by parts*, yields
$ sum_(n=1)^N a_n b_n=A_N b_N+sum_(n=1)^(N-1) A_n (b_n-b_(n+1)). $
The identity holds for every finite $N$. It resembles integration by parts because it moves a difference from one factor to the other.

#worked[See the boundary term at $N=3$][
  Expand the right side as
  $ A_3 b_3+A_1 (b_1-b_2)+A_2 (b_2-b_3). $
  Collecting the $b$ terms gives $A_1 b_1+(A_2-A_1)b_2+(A_3-A_2)b_3$. The last contribution would be wrong if we dropped $A_3 b_3$ before collection.
]

== A general cancellation test

#idea[Dirichlet's test][
  If the partial sums $A_n$ are bounded and $b_n$ decreases to zero, then $sum a_n b_n$ converges. With $abs(A_n)<=M$, its tail after $N$ has magnitude at most $2M b_(N+1)$.
]

For a tail ending at $P>N$ use the same identity starting at $N+1$. Replace $A_n$ by $C_n=A_n-A_N$, which satisfies $abs(C_n)<=2M$. Then
$ abs(sum_(n=N+1)^P a_n b_n) $
$ <=2M (b_P+sum_(n=N+1)^(P-1) (b_n-b_(n+1))) $
$ =2M b_(N+1). $
The right side tends to zero independently of $P$. The Cauchy criterion proves convergence, and letting $P$ tend to infinity gives the remainder bound. For $a_n=(-1)^n$ each tail partial sum of the $a_n$ has magnitude at most one, recovering the sharper next-term estimate.

#worked[Return to the three-beat pattern][
  With $a_n$ repeating $1,1,-2$, its partial sums repeat $1,2,0$, so $M=2$ suffices. Taking $b_n=1/n$ gives convergence with error at most $4/(N+1)$. At cuts $N$ divisible by three, $A_N=0$, so the tail bound improves to $2/(N+1)$. Absolute convergence fails because $abs(a_n)/n>=1/n$.
]

== An oscillating angle

For $theta$ not an integer multiple of $2pi$, use
$ 2sin(theta/2) sin(n theta) $
$ =cos((n-1/2)theta)-cos((n+1/2)theta). $
The cosine differences telescope. Therefore $abs(sum_(n=1)^N sin(n theta))<=1/abs(sin(theta/2))$. For each fixed such angle the bound is independent of $N$. Dirichlet's test now proves convergence of $sum_(n=1)^infinity (sin(n theta))/n$. At a multiple of $2pi$ every term is zero, so the conclusion holds there too.

The estimate worsens near multiples of $2pi$. This matters if one asks for a single truncation length valid for an entire range of angles. A bound that depends on each individual angle answers only the fixed-angle question.

#practice[
+ Apply summation by parts at $N=4$ to $a_n=1$ and arbitrary $b_n$. Verify the identity by collecting coefficients.
+ Suppose $a_n$ repeats $3,-1,-2$. Prove convergence of $sum a_n/sqrt(n)$ and decide about absolute convergence.
+ Suppose $sum a_n$ converges and $b_n$ is bounded and monotone. Prove that $sum a_n b_n$ converges by subtracting the limit of $b_n$.
+ For $theta=pi/3$, obtain a tail bound for $sum (sin(n theta))/n$ by the general trigonometric estimate. How many terms guarantee error below $0.001$?
+ Give a bounded-partial-sum sequence $a_n$ and a positive $b_n->0$ with $sum a_n b_n$ divergent. Identify the failed condition.
][
+ Here $A_n=n$. The right side is $4b_4+(b_1-b_2)+2(b_2-b_3)+3(b_3-b_4)$. Every coefficient becomes one, giving $b_1+b_2+b_3+b_4$.
+ The partial sums repeat $3,2,0$. With decreasing weights $1/sqrt(n)->0$, Dirichlet's test applies. Magnitudes are at least $1/sqrt(n)$, so the absolute sum diverges.
+ Let $L=lim b_n$, which exists by monotonicity and boundedness. The constant piece $L sum a_n$ converges. Either $b_n-L$ or its negative decreases to zero. The partial sums of $a_n$ are bounded by convergence, so Dirichlet handles the remaining piece.
+ Since $sin(pi/6)=1/2$, take $M=2$. The error is at most $4/(N+1)$. Taking $N=4000$ makes the upper bound strictly below $0.001$.
+ Take $a_n=(-1)^(n+1)$ and $b_(2k-1)=1/k$, $b_(2k)=1/(2k)$. The partial sums of $a_n$ are bounded, yet the weighted pair sums are $1/(2k)$. The weights tend to zero but repeatedly increase between pairs.
]

= Multiply sums and encode a recurrence

A tile strip is built from pieces of length one and two. There is one empty layout, one layout of length one and two layouts of length two. Let $T_n$ count layouts of length $n$. Removing the final tile gives $T_n=T_(n-1)+T_(n-2)$ for $n>=2$. Could one function hold all those counts and their recurrence?

== Multiply by collecting diagonals

Take sums starting at index zero. Ordinary polynomial multiplication says that in a product of two polynomials, the coefficient of degree $n$ is the sum of products whose indices add to $n$. The same finite rule makes sense for infinite coefficient lists.

#plate[
  #image("../art/series-cauchy.svg", width: 96%, alt: "In a five by five array the diagonal runs from row 0, column 4 down to row 4, column 0. Cells above and left have smaller index sums.")
][Each cell represents $a_i b_j$. The highlighted diagonal contains all five products contributing to the coefficient of degree four.]

#idea[Cauchy product][
  Given lists $a_0,a_1,dots.c$ and $b_0,b_1,dots.c$, set $c_n=sum_(k=0)^n a_k b_(n-k)$. If both original numerical series converge absolutely, the series of $c_n$ converges absolutely and
  $ sum_(n=0)^infinity c_n=(sum_(k=0)^infinity a_k)(sum_(j=0)^infinity b_j). $
]

To prove absolute convergence, note that $sum_(n=0)^N abs(c_n)$ is at most the sum of $abs(a_i b_j)$ over $i+j<=N$. This is bounded by $A B$, the product of the two absolute totals. For the signed value compare this triangle of products with the square $0<=i,j<=N$. The square sum is the product of the two partial sums, tending to the desired product.

Every missing cell of the square has $i>N/2$ or $j>N/2$. Hence the absolute difference of the sums is bounded by
$ B sum_(i>N/2) abs(a_i)+A sum_(j>N/2) abs(b_j). $
Both tails vanish. This geometric comparison of index sets justifies the infinite multiplication.

#worked[Square the geometric sum][
  For $abs(x)<1$, multiplying $sum_(n=0)^infinity x^n$ by itself gives $n+1$ copies of $x^n$ on the $n$th diagonal. Thus
  $ 1/(1-x)^2=sum_(n=0)^infinity (n+1)x^n. $
  The new coefficients count ordered nonnegative pairs adding to $n$.
]

== A formal identity needs no numerical input

A formal power series records coefficients using a symbol $x$. Two formal series agree when every coefficient agrees. Addition and multiplication are defined coefficient by coefficient, with finite sums for each output. We need no convergence claim until we choose to substitute an actual number for $x$.

For the strip layouts define $G(x)=sum_(n=0)^infinity T_n x^n$. Multiplication by $x$ shifts each coefficient forward one place. In $G-x G-x^2 G$, the constant term is $T_0=1$, the linear term is $T_1-T_0=0$, and every later term vanishes by the recurrence. Thus
$ (1-x-x^2)G(x)=1. $
The notation $G(x)=1/(1-x-x^2)$ means that $G$ is the unique formal inverse of this polynomial. Uniqueness follows by solving the coefficients successively from the constant term onward.

#worked[Read off a formula][
  Put $alpha=(1+sqrt(5))/2$ and $beta=(1-sqrt(5))/2$. Their sum is one and product $-1$, so the denominator factors as $(1-alpha x)(1-beta x)$. Clearing denominators verifies
  $ G(x)=1/(alpha-beta) (alpha/(1-alpha x)-beta/(1-beta x)). $
  Expanding each geometric series formally gives
  $ T_n=frac(alpha^(n+1)-beta^(n+1),alpha-beta). $
  The formula at $n=0$ gives one. At $n=1$ it gives $alpha+beta=1$. Both geometric expansions also converge numerically when $abs(x)<1/alpha$.
]

If both series converge only conditionally, their Cauchy product can diverge. Let $a_n=b_n=(-1)^n/sqrt(n+1)$. Each series converges by alternation. All products on diagonal $n$ have sign $(-1)^n$ and each magnitude is at least $1/(n+1)$. Thus $abs(c_n)>=1$. The product series fails the term test.

#practice[
+ For $a_n=2^n$, $b_n=1$, find $c_n$ in the formal product. Verify by a finite sum.
+ Compute $sum_(n=0)^infinity (n+1)/4^n$ by multiplying two geometric sums.
+ For the tile problem find $T_6$ by recurrence. Verify that the coefficient of $x^6$ in $(1-x-x^2)G$ vanishes.
+ If length-two tiles come in two colors, derive the new generating function. Find its coefficient of degree four.
+ For $abs(x)<1$, prove $(1-x)^(-3)=sum_(n=0)^infinity ((n+1)(n+2))/2 x^n$ by one further multiplication.
][
+ The diagonal sum is $sum_(k=0)^n 2^k=2^(n+1)-1$. Each $b_(n-k)$ contributes the factor one.
+ Substitute $x=1/4$ into the square identity to get $1/(3/4)^2=16/9$.
+ Starting with $1,1$, the recurrence gives $2,3,5,8,13$ through index six. The degree-six coefficient is $13-8-5=0$.
+ Removing the last tile gives $C_n=C_(n-1)+2C_(n-2)$ with $C_0=C_1=1$. Therefore the inverse denominator is $1-x-2x^2$, so the function is $1/(1-x-2x^2)$. The next counts are $3,5,11$, making the degree-four coefficient 11.
+ Multiply the square identity by $sum_(j=0)^infinity x^j$. The coefficient of degree $n$ is $sum_(k=0)^n (k+1)=((n+1)(n+2))/2$ by pairing. All sums converge absolutely in this range, so the numerical identity follows.
]

= How far does a power series reach?

A power series uses a variable to control the weight of later terms. Consider $sum_(n=1)^infinity x^n/n$. At $x=1$ it is harmonic and diverges. At $x=-1$ it converges conditionally. At $x=1/2$ even the magnitudes are bounded by a geometric sum. Why is the central interval so predictable while its boundary is delicate?

#plate[
  #image("../art/series-radius.svg", width: 96%, alt: "A segment centered at c ends in open circles at c minus R and c plus R. The rays beyond both circles mark divergence.")
][For a positive finite radius, all inputs strictly inside have absolute convergence. The open circles mean the endpoint decisions are pending.]

== One converging input controls many others

A power series centered at $c$ has form
$ sum_(n=0)^infinity a_n (x-c)^n. $
At $x=c$ only the constant term remains. Suppose the series converges at some $x_0!=c$. Its terms there tend to zero and are therefore bounded in magnitude by a constant $M$. For $abs(x-c)<abs(x_0-c)$,
$ abs(a_n (x-c)^n)<=M (abs(x-c)/abs(x_0-c))^n. $
The right side is geometric with ratio below one. Thus the series converges absolutely at every closer input, even if its convergence at $x_0$ was conditional.

#idea[Radius of convergence][
  There is a radius $R$ from zero to infinity such that the series converges absolutely for $abs(x-c)<R$ and diverges for $abs(x-c)>R$. For $0<R<infinity$, test $x=c-R$ and $x=c+R$ separately.
]

Indeed, take the supremum of distances from $c$ at which convergence occurs, using $R=infinity$ if those distances are unbounded. For every smaller distance there is a converging point farther out, so the previous estimate applies. Beyond the supremum no converging point exists. A radius of zero leaves the center alone.

== Let the coefficients choose the radius

Write $L=limsup_(n->infinity) abs(a_n)^(1/n)$. The $n$th root of the absolute term has upper limit $L abs(x-c)$ for $x!=c$. By the root test the radius is $1/L$ for positive finite $L$, infinity when $L=0$, and zero when $L=infinity$. This is the Cauchy–Hadamard formula.

#worked[Missing coefficients][
  Find the radius of $sum_(k=0)^infinity 3^k (x-2)^(2k)$. The odd coefficients vanish, so ratios of consecutive coefficients are unhelpful. For $k>=1$ the even coefficient roots equal $(3^k)^(1/(2k))=sqrt(3)$. Their upper limit is $sqrt(3)$, giving $R=1/sqrt(3)$.

  Alternatively it is a geometric series in $3(x-2)^2$. At either endpoint the ratio equals one and the series diverges.
]

If the coefficients are eventually nonzero, the ratio test is often faster. For $sum_(n=1)^infinity (x+2)^n/(n 4^n)$, the magnitude ratio for $x!=-2$ tends to $abs(x+2)/4$. The center is $-2$ and the radius is 4. The right endpoint 2 gives the harmonic series. The left endpoint $-6$ gives its alternating negative. Therefore the interval of convergence is $[-6,2)$.

== Extreme radii

#worked[A series for every input and one for almost none][
  For $sum_(n=0)^infinity x^n/n!$, the ratio at fixed nonzero $x$ is $abs(x)/(n+1)$, tending to zero. Every real input works. The series $sum_(n=0)^infinity n! x^n$ has ratio $(n+1)abs(x)$, tending to infinity for nonzero $x$. It converges only at zero.
]

A useful habit is to carry the center through every inequality. If $abs(2x-3)<1$, then $abs(x-3/2)<1/2$. The radius measures distance on the $x$ axis. The coefficient of $x$ inside a bracket changes the scale.

#practice[
+ Determine the radius and full interval of convergence of $sum_(n=1)^infinity (x-3)^n/(2^n n^2)$.
+ Do the same for $sum_(n=1)^infinity n(2x+1)^n$.
+ Find the radius of $sum_(k=1)^infinity x^(k^2)$. Test both real endpoints.
+ Suppose a series centered at 5 converges at 8 and diverges at 1. Which distances for $R$ remain possible? What can you conclude at 3 and at 9?
+ For an arbitrary $R>0$, exhibit four power series centered at zero having that radius with all four possible patterns of endpoint inclusion.
][
+ For $x!=3$ the ratio tends to $abs(x-3)/2$, so $R=2$. At $x=1,5$, the magnitudes are $1/n^2$, summable. Both endpoints belong, giving $[1,5]$.
+ Off center the magnitude ratio tends to $abs(2x+1)$. Solve $-1<2x+1<1$ to get $-1<x<0$. At the endpoints the magnitudes are $n$, so both fail. The center is $-1/2$ and radius $1/2$.
+ The coefficient roots are one at square indices and zero elsewhere, with upper limit one. At either endpoint the listed nonzero terms have magnitude one and fail the term test. Thus $R=1$ and the interval is $(-1,1)$.
+ Distances 3 and 4 give $3<=R<=4$. At 3 the distance two ensures absolute convergence. At 9 the distance is four. The series may diverge there, or converge there if $R=4$ and the other endpoint behaves differently.
+ Put $t=x/R$ and sum from $n=1$. The four choices $t^n$, $t^n/n^2$, $t^n/n$, and $(-t)^n/n$ as terms give neither endpoint, both, only the left, and only the right, respectively. For $t!=0$ the ratio limit is $abs(t)$ in all four cases.
]

= Operate inside the radius

The formal derivative of $1+x+x^2+dots.c$ is $1+2x+3x^2+dots.c$ Does that new series really give the derivative of the original sum? To justify a limit of derivatives we need control over a whole interval.

== A shared threshold

For partial sums $S_N$ and a function $S$, uniform convergence on $D$ means that for every $epsilon>0$ one threshold $N_0$ gives $abs(S_N (x)-S(x))<epsilon$ for all $N>=N_0$ and all $x in D$. Pointwise convergence permits the threshold to depend on the input.

#plate[
  #image("../art/series-local.svg", width: 96%, alt: "Between minus one half and one half the two curves nearly coincide. To the right the polynomial bends upward more gently than the function.")
][The geometric partial sum through degree eight follows $1/(1-x)$ closely on the shaded interval. Near one the gap grows quickly.]

For a geometric series on $abs(x)<=r<1$ the absolute tail is at most $r^(N+1)/(1-r)$. This single number tends to zero with $N$. On $(-1,1)$ there is no such uniform convergence. For any fixed $N$, the partial sum stays finite as $x$ approaches one while $1/(1-x)$ grows without bound.

#idea[The M-test][
  If $abs(u_n (x))<=M_n$ for every $x in D$ and $sum M_n$ converges, then $sum u_n (x)$ converges uniformly and absolutely on $D$. Indeed the same numerical tail bounds the absolute value of every function tail.
]

A uniform limit of continuous functions is continuous. Given an output tolerance, fix one approximant with uniform error below one third that tolerance. Its continuity controls the difference at two nearby inputs by another third. The two approximation errors plus that middle difference give continuity of the limit.

== Integrals and derivatives

If continuous $S_N$ converge uniformly to $S$ on $[a,b]$, then
$ abs(integral_a^x (S_N (t)-S(t)) dif t) $
$ <=(b-a) sup_(a<=t<=b) abs(S_N (t)-S(t)). $
The right side tends to zero. Thus we may integrate the series term by term on the interval.

#worked[Justify termwise differentiation][
  Suppose in addition that the derivatives of the partial sums are continuous and converge uniformly to $G$. The fundamental theorem gives
  $ S_N (x)=S_N (a)+integral_a^x S'_N (t) dif t. $
  Passing to the limit by uniform integration yields
  $ S(x)=S(a)+integral_a^x G(t) dif t. $
  As a uniform limit of continuous functions, $G$ is continuous. Hence $S'=G$ in the interior. The slope control here is essential. For example $sin(n x)/n$ tends uniformly to zero, but its derivatives all equal one at zero.
]

For a power series centered at zero with radius $R>0$, choose $0<r<s<R$. The terms at $s$ are bounded, say $abs(a_n s^n)<=M$. On $abs(x)<=r$ set $q=r/s<1$. Then
$ abs(a_n x^n)<=M q^n, $
$ abs(n a_n x^(n-1))<=(M/s)n q^(n-1). $
The two majorant series converge by the geometric and weighted geometric formulas. Hence both uniform convergence hypotheses hold on every smaller closed interval. Shifting $x$ gives the argument for any center.

== Build new sums from old ones

#worked[Geometric sum to logarithm][
  For $abs(x)<1$, integrate the identity $1/(1-t)=sum_(n=0)^infinity t^n$ from 0 to $x$. All intermediate inputs lie in a smaller closed interval inside the radius. The result is
  $ -ln(1-x)=sum_(n=1)^infinity x^n/n. $
  Replacing $x$ by $-x$ and changing the sign gives $ln(1+x)=sum_(n=1)^infinity (-1)^(n+1)x^n/n$. Deciding that formula at $x=1$ will require a separate argument.
]

Differentiating the geometric identity gives $1/(1-x)^2=sum_(n=1)^infinity n x^(n-1)$. Multiplying by $x$ recovers the weighted formula without a finite shift. A second round gives quadratic weights. Repeated differentiation also shows that if $S(x)=sum a_n x^n$ near zero, then $S^((k))(0)=k! a_k$. The coefficients are unique.

#practice[
+ Find a uniform error bound for the geometric partial sum through degree $N$ on $[-1/2,1/2]$. What degree ensures error below $10^(-4)$?
+ Differentiate the geometric series twice and deduce $sum_(n=1)^infinity n^2 x^n$ for $abs(x)<1$.
+ Integrate $1/(1+t^2)$ as a geometric expansion to derive the series for $arctan x$ on $abs(x)<1$.
+ Find $sum_(n=1)^infinity 1/(n 2^n)$ and $sum_(n=1)^infinity (-1)^(n+1)/(n 3^n)$ using the logarithm formulas.
+ Prove that the derivative series of a power series with $0<R<infinity$ has the same radius. Explain what happens to an endpoint in the example $sum x^n/n$.
][
+ The bound is $(1/2)^(N+1)/(1-1/2)=2^(-N)$. Degree 14 suffices since $2^14=16384$ and $2^13=8192$.
+ Twice differentiating gives $sum n(n-1)x^(n-2)=2/(1-x)^3$ starting at 2. Multiply by $x^2$ and add $sum n x^n=x/(1-x)^2$. The result is $x(1+x)/(1-x)^3$.
+ Expand $1/(1+t^2)=sum_(k=0)^infinity (-1)^k t^(2k)$ and integrate from 0 to $x$. This gives $arctan x=sum_(k=0)^infinity (-1)^k x^(2k+1)/(2k+1)$, with uniform convergence on the intervening interval.
+ The first is $-ln(1-1/2)=ln 2$. The second is $ln(1+1/3)=ln(4/3)$. Both substitutions are strictly within the relevant radius.
+ The local estimates give derivative convergence for every $abs(x)<R$. If the derivative series had larger radius, integrating it termwise from the center to an input at distance greater than $R$ within that larger radius would recover convergence of the original series there. This contradicts the radius definition. For $sum x^n/n$ the original converges at $-1$, but derivative terms $x^(n-1)$ have magnitude one there.
]

= Arriving at an endpoint

The alternating harmonic series converges. Its associated power series equals $ln(1+x)$ for $abs(x)<1$. Is its sum at $x=1$ really $ln 2$? Two limits are involved. At fixed $x$ we include more and more terms. We also want to move $x$ toward one. We need a reason these procedures agree.

== Weight the partial sums

Write $S_n=a_0+dots.c+a_n$ and suppose $S_n -> S$. For $0<=x<1$ form the series $F(x)=sum_(n=0)^infinity a_n x^n$. Both the terms $a_n$ and partial sums $S_n$ are bounded. Two absolutely convergent power series therefore give
$ F(x)=(1-x) sum_(n=0)^infinity S_n x^n. $
Indeed the constant term is $S_0=a_0$ and the coefficient of $x^n$ for $n>=1$ is $S_n-S_(n-1)=a_n$. This is summation by parts in another form.

#plate[
  #image("../art/series-weights.svg", width: 96%, alt: "At x equal to 0.42 the bars fall rapidly from 0.58. At x equal to 0.84 the bars start at 0.16 and remain visible through index 10.")
][The first eleven weights $(1-x)x^n$ in each average. Moving $x$ toward one shifts more of the total weight to later partial sums.]

Each weight is nonnegative and the geometric sum of all weights is one. Near the endpoint the weight on any fixed early index dwindles. Once the later partial sums are close to $S$, their combined contribution should be close to $S$.

#worked[Abel's endpoint theorem][
  Fix $epsilon>0$. Choose $N>=1$ so that $abs(S_n-S)<epsilon/2$ whenever $n>=N$. Subtract $S$ times the sum of all weights. The tail contributes at most $epsilon/2$ to $abs(F(x)-S)$. The earlier terms contribute at most
  $ (1-x) sum_(n=0)^(N-1) abs(S_n-S). $
  The finite sum is now a constant. For all $x$ sufficiently close to one from below this product is below $epsilon/2$. Hence $F(x)->S$ as $x$ increases to one.
]

The proof chooses two controls in order. First we decide which partial sums count as late. Only then do we decide how near the endpoint to go.

#worked[A stronger conclusion on the closed interval][
  If $sum a_n$ converges, the power series actually converges uniformly on $[0,1]$. Given $epsilon>0$, the Cauchy criterion supplies $M$ so all sums $B_k=a_m+dots.c+a_k$ have magnitude below $epsilon$ for $k>=m>=M$. For $n>=m$ summation by parts now gives
  $ sum_(k=m)^n a_k x^k=B_n x^n+sum_(k=m)^(n-1) B_k (x^k-x^(k+1)). $
  On $[0,1]$ these weights are nonnegative and total $x^m$. The entire tail segment has magnitude at most $epsilon x^m<=epsilon$. Letting $n$ increase proves the uniform tail bound. Thus even conditional convergence at one can give uniform control on the approach from the interior.
]

At the opposite endpoint the factors $x^k$ change sign with $k$. That destroys the nonnegativity used here. For instance $sum_(k=1)^infinity (-1)^(k+1)x^k/k$ converges uniformly on $[0,1]$ by this proof and diverges at $-1$. The direction of approach matters.

== Two boundary values

#worked[Evaluate the alternating harmonic sum][
  Choose $a_0=0$ and $a_n=(-1)^(n+1)/n$ for $n>=1$. The alternating test proves convergence of the endpoint series. The theorem identifies its sum with the limit of $ln(1+x)$ as $x$ increases to one. Continuity of the logarithm gives
  $ 1-1/2+1/3-1/4+dots.c=ln 2. $
]

Apply the same argument to the expansion of $arctan x$. Insert zero coefficients at every even power. At one the nonzero terms alternate with decreasing magnitudes tending to zero. Zeros between them just repeat partial sums. Hence
$ pi/4=1-1/3+1/5-1/7+dots.c $
This identity looks promising for computing $pi$. The error bound after $m$ nonzero terms is $4/(2m+1)$ for $pi$ itself. To push this below one millionth we need two million terms using that bound. We will soon find much faster inputs.

#idea[The converse fails][
  The sum function of $sum_(n=0)^infinity (-1)^n x^n$ has limit $1/2$ as $x$ increases to one, by the geometric formula. Yet at one the partial sums alternate between one and zero. An interior formula and its limiting value do not establish endpoint convergence.
]

#practice[
+ Compute the combined weight of indices $0$ through $N-1$ in the proof. What happens to it as $x$ tends to one with $N$ fixed?
+ A power series $sum_(n=0)^infinity a_n x^n$ converges at $x=-1$. Explain how to get its sum there from the interior values on $(-1,0)$.
+ Evaluate $sum_(n=1)^infinity (-1)^(n+1)/(n(n+1))$ using the alternating harmonic sum.
+ For $0<x<1$ let $F(x)=sum_(n=0)^infinity (-1)^n x^n/(2n+1)$. Identify its interior formula and its limit at one. Verify endpoint convergence separately.
+ Suppose $a_n>=0$ and $sum a_n x^n<=M$ for $0<x<1$. Prove convergence of $sum a_n$ and determine the limit of the sum function at one.
][
+ Summing the finite geometric progression gives $(1-x)(1-x^N)/(1-x)=1-x^N$. For each fixed $N$ this tends to zero.
+ Put $t=-x$. The coefficients become $(-1)^n a_n$. Convergence of this series at $t=1$ is the given hypothesis. Apply the theorem as $t$ increases to one, so $x$ approaches $-1$ from above.
+ Split $1/(n(n+1))=1/n-1/(n+1)$. Both alternating sums converge. The first gives $ln 2$ and the second $1/2-1/3+1/4-dots.c=1-ln 2$. Subtract to obtain $2 ln 2-1$.
+ Insert $sqrt(x)$ into the arctangent series and divide by $sqrt(x)$. The result $arctan(sqrt(x))/sqrt(x)$ tends to $pi/4$. At one the decreasing odd reciprocals tend to zero, so the alternating test applies and the theorem gives the same sum.
+ Every finite partial sum $sum_(n=0)^N a_n x^n$ is at most $M$ by nonnegativity. Let $x$ tend to one in this polynomial. Thus $sum_(n=0)^N a_n<=M$ for all $N$. The partial sums are increasing and bounded, hence converge. By the theorem the limit of the function is their sum.
]

= Taylor polynomials and their errors

Knowing every derivative of a function at one point gives a candidate power series. Does that series reproduce the function at a nearby point? The answer rests on how much the discarded terms can change the value.

== Match derivatives at the center

For a function $f$ with $N$ derivatives at $a$, define
$ T_N (x)=sum_(k=0)^N frac(f^((k))(a),k!) (x-a)^k. $
The convention $f^((0))=f$ includes the constant term. When we differentiate $j$ times and set $x=a$, powers below $j$ have disappeared and powers above $j$ still have a factor $x-a$. The surviving coefficient is multiplied by $j!$. This proves matching and uniqueness among polynomials of degree at most $N$.

#plate[
  #image("../art/series-taylor.svg", width: 94%, alt: "All three graphs touch at (0, 1). The quadratic drops below the function on either side. The quartic lies above it and turns up again.")
][For $1/(1+x^2)$, the first three nonzero terms are $1-x^2+x^4$. Higher degree improves the fit near zero. Outside the radius the last included power grows.]

Here a geometric remainder is exact. After powers through $x^(2m)$ the error equals $(-x^2)^(m+1)/(1+x^2)$. Its magnitude tends to zero precisely for $abs(x)<1$. At $x=1$ the polynomial values alternate between zero and one while the function has value $1/2$.

== Keep the remainder

#worked[Integral form of Taylor's theorem][
  Suppose $f$ has $N+1$ continuous derivatives on an interval containing $a,x$. Then
  $ f(x)=T_N (x)+R_N (x), $
  $ R_N (x)=integral_a^x frac((x-t)^N,N!) f^((N+1))(t) dif t. $
  For $N=0$ this is the fundamental theorem of calculus. For $N>=1$, integrate the proposed remainder by parts, differentiating $(x-t)^N/N!$ and integrating the derivative of $f$. The upper boundary vanishes. The lower boundary and integral give
  $ R_N (x)=-frac((x-a)^N,N!) f^((N))(a)+R_(N-1)(x). $
  Thus increasing the degree transfers exactly one term from the old remainder to the polynomial, proving the identity by induction.
]

If $abs(f^((N+1))(t))<=M$ between $a$ and $x$, taking absolute values and integrating the power over that distance gives
$ abs(R_N (x))<=M abs(x-a)^(N+1)/(N+1)!. $
The estimate works on either side of $a$. To prove equality of the infinite series with $f(x)$, show that these remainders tend to zero.

#worked[A bound that survives every degree][
  For $f(x)=e^x$ at $a=0$, every derivative on the intervening interval is at most $e^abs(x)$. For $x!=0$ fixed, the bound $e^abs(x) abs(x)^(N+1)/(N+1)!$ tends to zero by successive ratios. At the center the error vanishes. Hence $e^x=sum_(k=0)^infinity x^k/k!$ for every real $x$. For sine and cosine every derivative has magnitude at most one, so their Taylor series also recover them on the entire real line.
]

#worked[Design a polynomial for an interval][
  Approximate $e^x$ throughout $[-1,1]$ with error below $0.0001$. Because $k!>=2^(k-1)$ for $k>=1$ with strict inequality for $k>=3$, the expansion at one gives $e<1+sum_(k=1)^infinity 2^(1-k)=3$. The common remainder bound becomes $3/(N+1)!$. Since $7! = 5040$ and $8! = 40320$, degree seven suffices. Evaluating only at a few sample inputs would not establish this interval estimate.
]

== When every coefficient vanishes

Define $h(0)=0$ and $h(x)=e^(-1/x^2)$ for $x!=0$. For each integer $m>=0$ the quantity $abs(x)^(-m) h(x)$ tends to zero at zero. Indeed $e^u>=u^k/k!$ for positive $u$ by the expansion just proved. Choose $2k>m$ and put $u=1/x^2$. The resulting upper bound is $k! abs(x)^(2k-m)$.

Away from zero each derivative is a polynomial in $1/x$ times $h(x)$, by the chain and product rules. At zero the difference quotient of each such expression, extended by zero, still tends to zero by the same estimate. Induction proves that all derivatives at zero exist and vanish. The Taylor series sums to zero everywhere. The function is strictly positive elsewhere.

#practice[
+ Write the Taylor polynomial of $ln x$ through degree three at $a=1$. Bound the error at $x=1.1$ using the fourth derivative.
+ Derive the sine and cosine series at zero, including the general coefficient and a proof of convergence to the given functions.
+ Approximate $cos(0.2)$ by $1-x^2/2+x^4/24$. Use the vanishing fifth coefficient to obtain a sharper error bound.
+ Find the least $m$ for which $sum_(k=0)^m (-1)^k x^(2k)$ approximates $1/(1+x^2)$ within $10^(-5)$ at $x=1/2$.
+ Give two different smooth functions with the same Taylor series at 3, whose common series converges at every real number and has nonzero constant term.
][
+ With $u=x-1$, successive derivatives at one are $1,-1,2$ for orders one through three. The polynomial is $u-u^2/2+u^3/3$. Since $abs(f^((4))(x))=6/x^4<=6$ on $[1,1.1]$, the error is at most $6(0.1)^4/24=0.000025$.
+ At zero the derivatives of sine cycle through $0,1,0,-1$, and those of cosine through $1,0,-1,0$. Their series are $sum_(k=0)^infinity (-1)^k x^(2k+1)/(2k+1)!$ and $sum_(k=0)^infinity (-1)^k x^(2k)/(2k)!$. In either case the degree-$N$ error is at most $abs(x)^(N+1)/(N+1)!$, tending to zero at each fixed input.
+ The value is $1-0.02+0.0016/24=0.9800666 dots.c$ This degree-four expression is also $T_5$. The sixth derivative has magnitude at most one, giving error at most $(0.2)^6/720<9 times 10^(-8)$.
+ The absolute error is $(1/4)^(m+1)/(5/4)=1/(5 dot 4^m)$. We need $4^m>20000$. Since $4^7=16384$ and $4^8=65536$, choose $m=8$.
+ Take $e^(x-3)$ and $e^(x-3)+h(x-3)$ with $h$ from the lesson. Every derivative of the added term vanishes at 3, so the common series is $sum_(k=0)^infinity (x-3)^k/k!$ with constant term one. Away from 3 the extra term is positive.
]

= Taking powers by recurrence

How would you compute the first ten coefficients of $sqrt(1+x)$? Differentiating a square root nine times works, but its first derivative already encodes a repeating rule. An equation relating the function to its derivative can determine all the coefficients together.

== Guess the coefficients

For any real $alpha$ the function $y=(1+x)^alpha$ satisfies
$ (1+x)y'=alpha y, quad y(0)=1 $
on $x> -1$. If $y=sum_(n=0)^infinity c_n x^n$ near zero, then $c_0=1$. In $(1+x)y'$ the coefficient of $x^n$ is $(n+1)c_(n+1)+n c_n$. Matching with the right side requires
$ c_(n+1)=(alpha-n)/(n+1) c_n. $
At this stage the calculation gives necessary coefficients. We still need to check that their series exists and gives the desired function.

#idea[Generalized binomial coefficients][
  Define $binom(alpha,0)=1$. For $n>=1$ let
  $ binom(alpha,n)=frac(alpha(alpha-1)dots.c(alpha-n+1),n!). $
  These coefficients obey exactly the recurrence. For a nonnegative integer $alpha$ the recurrence produces zeros after degree $alpha$, recovering the ordinary binomial polynomial.
]

#plate[
  #image("../art/series-binomial.svg", width: 95%, alt: "All three polynomials meet the square root at (0, 1). From there to the left they lie above the curve and have finite slopes at minus one.")
][At $x=-1$ the partial sums of degrees 1, 3 and 12 appear from top to bottom. The square root itself reaches zero with a vertical tangent.]

== Prove the formula

#worked[Convergence and identification][
  When the coefficients continue forever, their successive absolute ratio is $abs(alpha-n)/(n+1)->1$. Thus $Y(x)=sum_(n=0)^infinity binom(alpha,n)x^n$ has radius one. Inside it we can differentiate term by term. Matching the coefficients now proves $(1+x)Y'=alpha Y$ and $Y(0)=1$ for the actual sum.

  Consider $H(x)=(1+x)^(-alpha)Y(x)$. By the product rule,
  $ H'(x)=(1+x)^(-alpha-1)((1+x)Y'-alpha Y)=0. $
  By the mean value theorem $H$ is constant on $(-1,1)$, and at zero its value is one. Therefore $Y(x)=(1+x)^alpha$ there. The same verification works with finite polynomials when the recurrence terminates.
]

For $alpha=1/2$ the coefficients begin $1,1/2,-1/8,1/16,-5/128$. For $n>=1$ each ratio is negative with magnitude below one. At a positive input below one the terms from degree one onward alternate with decreasing magnitudes. At a negative input the odd powers introduce another sign, making all nonconstant terms negative.

#worked[Approximate a square root][
  Write $sqrt(101)=10 sqrt(1+0.01)$. Through degree two the estimate is
  $ 10(1+0.005-0.0000125)=10.049875. $
  The first omitted term is positive, with value $10(0.01)^3/16=0.000000625$. Thus the true square root lies between $10.049875$ and $10.049875625$. The calculation used only three coefficients because the nearby square 100 made the input so small.
]

== The delicate endpoint

For $0<t<1$ write $sqrt(1-t)=1-sum_(n=1)^infinity b_n t^n$ with $b_n=abs(binom(1/2,n))$. Every $b_n$ is positive and the sum $1-sqrt(1-t)$ stays below one. Every finite sum of $b_n$ is therefore at most one, by letting $t$ increase to one in the finite inequality. Monotone convergence of real sequences gives convergence, and Abel's theorem gives $sum b_n=1$. This proves absolute convergence of the original square root expansion at both real endpoints. Its derivative series needs a separate test.

#worked[Read a counting formula from a negative power][
  Let $d$ be a positive integer. How many ordered $d$-tuples of nonnegative integers sum to $n$? On multiplying $d$ copies of $1+x+x^2+dots.c$, a contribution to $x^n$ chooses one exponent from each factor. Each tuple supplies exactly one choice.

  The product equals $(1-x)^(-d)$ for $abs(x)<1$, whose coefficient of $x^n$ is
  $ (-1)^n binom(-d,n)=frac(d(d+1)dots.c(d+n-1),n!). $
  This is $binom(n+d-1,n)$. For instance three shelves can receive five identical books in $binom(7,5)=21$ ways, allowing empty shelves. The negative exponent records the number of separate choices being multiplied.
]

#practice[
+ Find the coefficients through degree four for $(1+x)^(-1/2)$. Indicate the radius of the full series.
+ Approximate $sqrt(24)$ through degree two using the nearby square 25. Bound the entire omitted tail by comparison with a geometric series.
+ Apply the recurrence at $alpha=-2$. Recover a sum already obtained by differentiating a geometric series.
+ Show that the derivative series for $sqrt(1+x)$ diverges at $x=-1$ by considering the sum on $(-1,0)$ and using the endpoint theorem.
+ Multiply the power series of $(1+x)^alpha$ and $(1+x)^beta$ to prove a finite identity for $sum_(k=0)^n binom(alpha,k)binom(beta,n-k)$. Explain the justification for arbitrary real exponents.
+ Starting with the derivative of $arcsin x$, derive its series through degree seven and find a formula for its general coefficient of odd degree. Where have you justified the identity?
][
+ Multiply successively by $-1/2,-3/4,-5/6,-7/8$. The coefficients are $1,-1/2,3/8,-5/16,35/128$. Since the absolute coefficient ratios tend to one and the series continues, the radius is one.
+ Use $5 sqrt(1-1/25)$. The estimate is $5(1-1/50-1/5000)=4.899$. All omitted terms are negative. The first omitted magnitude is $5/(16 dot 25^3)=0.00002$. Each later ratio has magnitude below $1/25$, giving total error at most $0.00002 dot 25/24$.
+ Starting from one, the step ratio is $-(n+2)/(n+1)$, so $c_n=(-1)^n (n+1)$ by induction. Thus $(1+x)^(-2)=sum_(n=0)^infinity (n+1)(-x)^n$ for $abs(x)<1$. This is the geometric derivative at $-x$.
+ Inside the radius, the derivative series sums to $1/(2sqrt(1+x))$, unbounded as $x$ tends to $-1$ from above. If that series converged at $-1$, applying Abel's theorem after the substitution $t=-x$ would give a finite limit, a contradiction.
+ On $abs(x)<1$ both series converge absolutely, so the Cauchy product gives the coefficient sum displayed in the question. The product function equals $(1+x)^(alpha+beta)$ because the base is positive. Uniqueness of coefficients identifies the sum with $binom(alpha+beta,n)$.
+ The derivative $(1-x^2)^(-1/2)$ has coefficients $(-1)^k binom(-1/2,k)$ at degree $2k$. These equal $(1 dot 3 dots.c(2k-1))/(2^k k!)=binom(2k,k)/4^k$ by multiplying numerator and denominator by the even factors through $2k$. Integration from zero inserts a divisor $2k+1$ and raises the degree by one. Thus the coefficient of $x^(2k+1)$ is $binom(2k,k)/(4^k (2k+1))$. The polynomial begins $x+x^3/6+3x^5/40+5x^7/112$. Termwise integration proves the identity for $abs(x)<1$.
]

= Six decimals under control

The alternating expansion for $pi/4$ uses an input on the boundary of a power series. Near the center powers decay geometrically. Can we split the angle into two smaller angles whose tangents are simple fractions? The goal is the correctly rounded value of $pi$ to six decimal places.

== Find a faster identity

#plate[
  #image("../art/series-angles.svg", width: 94%, alt: "Rays from the origin through (2, 0), (2, 1) and (1, 1) divide a 45-degree angle. Alpha lies below the middle ray and beta above it.")
][Three rays give two angles. Measure their tangents by slopes and the tangent subtraction formula.]

The ray through $(2,1)$ makes angle $alpha=arctan(1/2)$ with the horizontal. The diagonal makes angle $pi/4$. Their difference $beta$ lies between zero and $pi/4$. Hence
$ tan beta=frac(1-1/2,1+1 dot 1/2)=1/3. $
The angle range guarantees $beta=arctan(1/3)$ with no adjustment by a multiple of $pi$. We obtain
$ pi=4(arctan(1/2)+arctan(1/3)). $
Both inputs are now well inside the radius one.

== Bracket before rounding

Define $A_m (t)=sum_(k=0)^(m-1) (-1)^k t^(2k+1)/(2k+1)$ and $P_m=4(A_m (1/2)+A_m (1/3))$. For $0<t<=1$ the arctangent series alternates with strictly decreasing magnitudes. An even number of terms gives a lower bound, an odd number gives an upper bound. The next term changes the sum by
$ P_(m+1)-P_m=frac(4(-1)^m,2m+1) (2^(-2m-1)+3^(-2m-1)). $

#worked[Build a table using exact rational steps][
  Start with $P_1=4(1/2+1/3)=10/3$. Subtract $4(1/8+1/27)/3$ to form $P_2$. Continue adding the displayed differences as fractions. For instance
  $ P_9=226226867530011415/72010240942768128, $
  $ P_10=154739157603402615025/49255004804853399552. $
  Decimal bounds can be checked by multiplying by the positive denominators. Round the lower endpoints down and the upper endpoints up.
]

#plate[
  #table(columns: 3,
    table.header([Terms per angle], [Lower bound], [Upper bound]),
    [6 and 7], [$3.14156158$], [$3.14159935$],
    [8 and 9], [$3.14159118$], [$3.14159299$],
    [9 and 10], [$3.14159257$], [$3.14159299$],
    [10 and 11], [$3.14159257$], [$3.14159268$],
  )
][Each row uses consecutive sums. For 9 and 10 the smaller sum comes second.]

To round to $3.141593$ it suffices to lie strictly between $3.1415925$ and $3.1415935$. Both bounds in the third row lie inside that interval. Therefore
$ pi approx 3.141593 quad "to six decimal places." $
Only ten nonzero terms per angle were needed, including the terms used to verify the error.

#idea[Precision and rounding][
  An absolute error below half a unit of the last place controls distance. To certify a particular rounded answer, check whether the whole interval lies on the same side of each relevant rounding boundary. A very short interval may still straddle a boundary.
]

== Separate two sources of error

#worked[What if arithmetic has limited precision?][
  Suppose each of the twenty signed fractions in $P_10$ before multiplying by four is rounded to nine decimal places. Add those decimals exactly. Each rounding changes a term by at most $0.5 times 10^(-9)$. By the triangle inequality the final weighted error is at most $4 dot 20 dot 0.5 times 10^(-9)=4 times 10^(-8)$. The same bound covers $P_9$.

  Expanding the third interval by this amount on both sides gives $[3.14159253,3.14159303]$. Even with that allowance the interval fits inside the rounding boundaries. Rounding intermediate running totals as well would require another error allowance.
]

The proof began with geometry, used an identity of convergent series, and ended with two explicit numerical inequalities. Each stage answers a different question. Which number are we computing? How large can its unseen tail be? How far can the arithmetic move the result?

#practice[
+ Check the tangent addition formula directly for the two smaller angles. Use their ranges to resolve the ambiguity in the tangent.
+ For the direct expansion $4 A_m (1)$, determine the least $m$ for which the alternating error bound is strictly below $5 times 10^(-7)$.
+ Prove from the difference formula that for $m>=1$ the width $abs(P_(m+1)-P_m)$ shrinks by a factor less than $1/4$ at each step.
+ Take the third interval in the table. Would a worst-case allowance from rounding every signed fraction to eight decimal places preserve this certification? Show your comparison with the boundary.
+ A different split uses $pi/4=2 arctan(1/3)+arctan(1/7)$. Derive it, then find a common number of terms per expansion giving a guaranteed absolute error below $10^(-7)$ for $pi$. Give a bound without assuming the value of $pi$.
+ For the original split, take $m$ terms at $1/2$ and $n$ at $1/3$. Using the sum of the two absolute tail bounds, minimize $m+n$ subject to guaranteed error below $10^(-7)$. Explain why checking each bound separately against the full tolerance can fail.
][
+ The fraction $(1/2+1/3)/(1-(1/2)(1/3))$ equals $(5/6)/(5/6)=1$. Each positive angle is less than $pi/4$, so their sum is in $(0,pi/2)$. The unique angle there with tangent one is $pi/4$.
+ We need $4/(2m+1)<5 times 10^(-7)$, equivalently $2m+1>8000000$. The first integer $m$ satisfying this is $4000000$.
+ From step $m$ to $m+1$ the two positive powers in the magnitude formula are multiplied by $1/4$ and $1/9$. Their sum therefore decreases by a factor strictly below $1/4$. The prefactor also decreases, multiplying by $(2m+1)/(2m+3)<1$.
+ The allowance becomes $4 dot 20 dot 0.5 times 10^(-8)=4 times 10^(-7)$. The lower endpoint could move down to $3.14159217$, below $3.1415925$. This worst-case estimate leaves two possible roundings.
+ Let $u=arctan(1/3)$. Since $0<2u<pi/2$, the double-angle tangent $2(1/3)/(1-1/9)=3/4$ implies $2u<pi/4$. Then $tan(pi/4-2u)=(1-3/4)/(1+3/4)=1/7$, proving the split by the angle range. For $m$ terms the error is bounded by $(8 dot 3^(-2m-1)+4 dot 7^(-2m-1))/(2m+1)$. At $m=7$ this is below $12/(15 dot 3^15)<10^(-7)$ since $3^15=14348907$.
+ Write $E_j (t)=4t^(2j+1)/(2j+1)$. Each bound decreases with its index. Since $E_9 (1/2)>4 times 10^(-7)$ and $E_6 (1/3)>1.9 times 10^(-7)$, we need $m>=10$ and $n>=7$. At these indices the bounds are individually below tolerance. Their sum exceeds it, since $E_10 (1/2)>9 times 10^(-8)$ and $E_7 (1/3)>1.8 times 10^(-8)$. Thus at least 18 terms are needed by this method. With $(m,n)=(10,8)$ we have $E_10 (1/2)<9.1 times 10^(-8)$ and $E_8 (1/3)<2 times 10^(-9)$, so 18 suffice.
]
