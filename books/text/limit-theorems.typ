#import "../press.typ": *
#show: course.with("limit-theorems", 18, 22, [If averages settle down, why do their errors still draw a bell curve?])
#start[You can compute expectations and variances, use independence and a normal density, integrate polynomials, and follow proofs with limits and two derivatives.][You will prove laws of large numbers and a central limit theorem, distinguish guarantees from approximations, and design a more precise random estimate of an area.]

= What exactly settles down?

Imagine two runs of a fair coin. One produces 10 heads in 16 tosses. The other produces 36 heads in 64 tosses. Which result is closer to fair? Try answering with an error in heads, then with an error in the fraction of heads.

The first count is 2 above its mean of 8. The second is 4 above its mean of 32. As fractions the excesses are $2/16=0.125$ and $4/64=0.0625$. The longer run has twice the count error and half the fraction error. Both errors are exactly one standard deviation on their own scales.

#plate[
  #image("../art/limit-theorems-scales.svg", width: 100%, alt: "Across 16 and 64 tosses, one standard deviation in the count grows from 2 to 4 while one in the fraction falls from 0.125 to 0.0625.")
][Each colored segment reaches one standard deviation to either side of zero. Read the upper row for 16 tosses and the lower for 64.]

== Derive the scales

Let $X_i$ be 1 for heads on toss $i$ and 0 for tails. For independent fair tosses, $E(X_i)=1/2$ and $"Var"(X_i)=1/4$. Write $S_n=sum_(i=1)^n X_i$ and $overline(X)_n=S_n/n$. Independence makes the cross terms in the variance of the sum vanish, giving
$ E(S_n)=n/2, quad "sd"(S_n)=sqrt(n)/2. $
Dividing the sum by $n$ divides its standard deviation by $n$. Thus $E(overline(X)_n)=1/2$ and $"sd"(overline(X)_n)=1/(2 sqrt(n))$. To compare errors in common units, form a *standard score*,
$ Z_n=(S_n-n/2)/(sqrt(n)/2) = (overline(X)_n-1/2)/(1/(2 sqrt(n))). $

== Three distributions from one experiment

For any independent, identically distributed observations with mean $mu$ and finite positive variance $sigma^2$, these same calculations give the following table. We shorten “independent and identically distributed” to *i.i.d.* The *standard error* of a statistic is its standard deviation over repetitions of the sampling procedure.

#plate[
  #table(columns: 3,
    [Quantity], [Mean], [Standard deviation],
    [$S_n$], [$n mu$], [$sigma sqrt(n)$],
    [$overline(X)_n$], [$mu$], [$sigma/sqrt(n)$],
    [$(S_n-n mu)/(sigma sqrt(n))$], [0], [1])
][The last row keeps the fluctuations on a fixed scale. The first two rows give standard deviations in the original measurement units.]

#worked[A steady center and a moving window][
  A fixed tolerance of 0.05 in the heads fraction is one standard error when $n=100$. At $n=10,000$ the same tolerance spans ten standard errors on either side of the center.

  A window of *one standard error* instead narrows with the run. Asking whether the fraction lies in that shrinking window asks about $Z_n$. A law of large numbers will handle fixed tolerances. A central limit theorem will describe the shrinking window.
]

#practice[
+ Find the three standard scores for 55 heads in 100 tosses, 210 in 400, and 520 in 1,000. Rank the absolute discrepancies on this scale.
+ An individual time has mean 12 seconds and standard deviation 3 seconds. For 36 i.i.d. times find the mean and standard deviation of the total and of the average.
+ How large must a fair-coin sample be for the standard error of the fraction to be at most 0.01?
+ Suppose all $X_i$ are copies of the *same* fair-coin outcome. Which entries in the sum and average rows still hold? Explain the missing variance terms.
][
+ Divide count excesses by their standard deviations. The scores are $5/5=1$, $10/10=1$, and $20/(sqrt(1000)/2) approx 1.265$. The first two tie and the last is largest.
+ The total has mean $36(12)=432$ seconds and standard deviation $3 sqrt(36)=18$ seconds. Divide both by 36 for mean 12 and standard error 0.5 second.
+ Solve $1/(2sqrt(n))<=0.01$ to get $sqrt(n)>=50$, so $n>=2500$.
+ The means still hold by linearity. Now $S_n=n X_1$ has standard deviation $n/2$ and the average has standard deviation $1/2$. In the sum variance every ordered cross term contributes $1/4$ because the two centered observations coincide.
]

= Four ways to approach a limit

Fix an outcome and follow it through time. Or fix a time and compare all outcomes. The order matters.

== Trace one point through the rows

Choose $U$ uniformly on $[0,1)$ once. For $2^k<=n<2^(k+1)$ set $j=n-2^k$ and let $X_n$ equal 1 if
$ j/2^k <= U < (j+1)/2^k, $
and zero otherwise. Each block of $2^k$ rows sweeps a short interval across the unit line.

#plate[
  #image("../art/limit-theorems-moving.svg", width: 93%, alt: "Intervals shrink by halves and sweep from left to right. A vertical line at 0.58 meets rows 1, 3 and 6.")
][Rows 1, 3, and 6 cover $U=0.58$. Each later block covers it once.]

At a fixed large $n$, the chance of seeing 1 is only $2^(-k)$, tending to zero. On every fixed vertical line, however, the sequence has infinitely many ones and infinitely many zeros. Its values never settle.

#idea[Two probability statements][
  $X_n$ converges to $X$ *in probability* if, for each $epsilon>0$,
  $ P(abs(X_n-X)>epsilon) -> 0. $
  It converges *almost surely* if the set of outcomes for which $X_n$ tends to $X$ has probability 1. The moving intervals give convergence in probability to zero without almost sure convergence.
]

== Two further comparisons

*Mean-square convergence* asks that $E((X_n-X)^2)->0$. It gives extra weight to rare large misses. In the moving-interval example, the squared error is the indicator itself, so mean-square convergence holds.

*Convergence in distribution* asks that $F_(n)(x)->F(x)$ at every continuity point of the limiting cumulative distribution function (CDF) $F$, where $F_(n)(x)=P(X_n<=x)$ and $F(x)=P(X<=x)$. This compares probability laws. The variables need not even live on one probability space.

#worked[Equal distributions, distant values][
  Let $X=U$ and $Y_n=1-U$ for every $n$. Each $Y_n$ has the uniform distribution, exactly the law of $X$. Yet $abs(Y_n-X)=abs(1-2U)$ exceeds $1/2$ when $U<1/4$ or $U>3/4$. The chance remains $1/2$. Thus convergence in distribution can hold while convergence in probability to this particular $X$ fails.
]

== Two implications

For almost sure convergence, let $A_m$ be the event that some $n>=m$ has error greater than a fixed $epsilon$. These events decrease to the event of infinitely many such errors, which has probability zero. Probability is continuous on decreasing events, so $P(A_m)->0$. Since the error at $m$ is covered, convergence in probability follows.

Now assume convergence in probability. For $delta>0$ put $e_n=P(abs(X_n-X)>delta)$. Outside this error event, the two variables are within $delta$, giving
$ F(x-delta)-e_n <= F_(n)(x) <= F(x+delta)+e_n. $
First send $n$ to infinity, then $delta$ down to zero at a continuity point of $F$. This gives convergence in distribution.

#plate[
  #image("../art/limit-theorems-map.svg", width: 97%, alt: "Almost sure and mean-square convergence each imply convergence in probability, which implies convergence in distribution.")
][An arrow means that convergence in the first sense implies convergence in the second. The squared-error arrow will follow from a probability bound.]

== Does the average error follow?

Suppose $D_n=abs(X_n-X)$ is bounded by the same finite number $C$ for every $n$. Split its mean according to whether the error exceeds $epsilon$. On the small-error event its contribution is at most $epsilon$. On the large-error event the contribution is bounded by $C$ times the event's probability. Thus
$ E(D_n)<=epsilon+C P(D_n>epsilon). $
Under convergence in probability, the second term tends to zero. We may choose $epsilon$ as small as we like, forcing the mean absolute error to zero. Applying the same argument to $D_n^2$ gives mean-square convergence under this common bound. Without control of large errors, a small probability can hide a substantial contribution.

#practice[
+ In the moving example which row in the block from 8 to 15 covers $U=0.58$? What is its probability of covering a fresh uniform point?
+ Let $X_n=n$ for $0<U<1/n$ and zero otherwise. Check almost sure convergence, the mean, and the mean square. Which conclusions coexist?
+ Why does convergence in distribution allow a failure at a jump of the limiting CDF? Use the deterministic sequence $X_n=1/n$ tending to zero.
+ Prove that convergence in distribution to a constant $c$ implies convergence in probability to $c$. Choose two continuity points.
][
+ The interval index is $floor(8 times 0.58)=4$. Row $8+4=12$ covers the point. Its length and probability are $1/8$.
+ For any fixed $U>0$ the values eventually vanish, and they are zero at $U=0$. Yet $E(X_n)=n/n=1$ and $E(X_n^2)=n^2/n=n$. Almost sure convergence to zero coexists with failure of mean-square convergence and of convergence of means.
+ At $x=0$ all $F_(n)(0)=0$, while the limiting point mass has $F(0)=1$. At every $x<0$ the values agree and at each $x>0$ they eventually agree. A jump can move a tiny distance yet change the CDF by a full unit at its old location.
+ The limiting CDF is continuous at $c-epsilon$ and $c+epsilon$, where it equals 0 and 1 respectively. Hence $P(abs(X_n-c)>epsilon)$ is at most $F_(n)(c-epsilon)+1-F_(n)(c+epsilon)$, which tends to zero.
]

= Turn a moment into a guarantee

Suppose a nonnegative delay $Y$ averages two minutes. Could a quarter of all delays last ten minutes or more? Try to build the most favorable distribution for such a long tail. Put every shorter delay at zero and every qualifying delay exactly at ten.

Even this arrangement spends $10(1/4)=2.5$ minutes of mean delay. We have only two. The tail probability can be at most $2/10$.

#plate[
  #image("../art/limit-theorems-tail.svg", width: 97%, alt: "A horizontal line cuts at 3. For outcome values 3, 4 and 5 the lower three units of each bar are highlighted.")
][Each bar has height $y$. For $y>=3$ the highlighted part contributes exactly three units to the lower bound.]

== Markov's inequality

Let $I$ be the indicator of $Y>=a$, where $a>0$. For every outcome, $Y>=a I$ provided $Y>=0$. Take expectations. Since $E(I)=P(Y>=a)$,
$ P(Y>=a)<=E(Y)/a. $
This bound uses only a first moment. A distribution with probability $m/a$ at $a$ and the rest at 0 attains it when $0<=m<=a$ is the given mean.

#worked[Chebyshev's inequality][
  To control positive and negative errors, apply Markov's inequality to the nonnegative variable $Y=(X-mu)^2$ with threshold $a=epsilon^2$. If $E(X)=mu$ and $"Var"(X)=sigma^2<infinity$, then
  $ P(abs(X-mu)>=epsilon)<=sigma^2/epsilon^2. $
  At three standard deviations from a mean, with $sigma>0$, the two tails together contain at most $1/9$ of the probability.
]

== A missing implication

For variables on the same probability space, apply Markov's inequality directly to the squared error. For any $epsilon>0$,
$ P(abs(X_n-X)>epsilon)<=E((X_n-X)^2)/epsilon^2. $
The right side tends to zero under mean-square convergence. This proves convergence in probability. The limiting variable may be random, and the error may have a nonzero mean.

#idea[Keep the quantifiers in order][
  Pick an error tolerance $epsilon$ and an allowed failure probability $delta$. Find an index after which the bound is at most $delta$. When the right side decreases with $n$, solving one inequality handles all later *individual* indices. The event of a failure at any later index is a different event.
]

#practice[
+ A nonnegative cost has mean 12. Bound the chance of cost at least 50 and give a two-point distribution attaining the bound.
+ A centered error has variance 9. Bound the chance its magnitude is at least 6. Construct a symmetric law attaining the answer.
+ Suppose $E((X_n-X)^2)<=5/n$. Find a sufficient $n$ for the probability of error greater than 0.1 to be at most 0.02. What if the tolerance is halved?
+ Explain why Markov's inequality can fail for a signed variable. Then give a sequence converging in probability to zero but having mean-square error exactly 1.
][
+ The bound is $12/50=0.24$. Put mass 0.24 at 50 and 0.76 at zero. Its mean is 12 and its upper tail attains the bound.
+ Chebyshev gives $9/36=1/4$. Assign probability $1/8$ to each of $-6$ and 6 and the remaining $3/4$ to zero. The mean is zero and the second moment is $36/4=9$.
+ Require $5/(0.01 n)<=0.02$, giving $n>=25,000$. Halving the tolerance quarters its square and requires four times as many observations by this bound, or 100,000.
+ The values $plus.minus 1$ with equal chances have mean zero but upper tail $1/2$ at 1. Now put mass $1/n$ at $sqrt(n)$ and the rest at 0. The chance of a nonzero value tends to zero while its mean square stays $n(1/n)=1$.
]

= A law for a fixed tolerance

A counter records a fraction of successes. With 100 observations the estimate looks imprecise. A colleague proposes collecting 10,000 under the same conditions. What assumption makes that plan effective? A larger sample can mean many fresh measurements or many repetitions of the same underlying error.

== The weak law of large numbers

Suppose $X_1,X_2,dots$ are i.i.d. with mean $mu$ and finite variance $sigma^2$. Since $E(overline(X)_n)=mu$, we have
$ E((overline(X)_n-mu)^2)=sigma^2/n. $
This proves mean-square convergence to $mu$. Chebyshev now gives, for every fixed $epsilon>0$,
$ P(abs(overline(X)_n-mu)>=epsilon)<=sigma^2/(n epsilon^2) -> 0. $
This is the *weak law* in its finite-variance form. The proof uses only the common mean, common variance, and zero pairwise covariances.

#plate[
  #image("../art/limit-theorems-precision.svg", width: 99%, alt: "The standard error under a shared condition levels off near 0.2. Independent trials keep shrinking toward zero.")
][Averaging independent indicators of mean 0.5 drives the standard error toward zero. In the other model a common condition leaves a floor at 0.2.]

#worked[One condition for the whole sample][
  Toss a fair coin to choose a hidden success probability $P$ of 0.3 or 0.7. Given $P$, take $n$ independent trials. The conditional mean fraction is $P$, and its variance is $0.21/n$.

]

Measure deviations from 0.5 by writing $overline(X)_n-0.5=(overline(X)_n-P)+(P-0.5)$. Given $P$, the first term averages to zero. Squaring and averaging gives $0.21/n+0.04$. The fraction concentrates around the chosen $P$, leaving an error of about 0.2 relative to 0.5.

== A finite mean can suffice

For i.i.d. observations with $E(abs(X_1))<infinity$, even an infinite variance permits convergence in probability. We can see this by cutting off large values temporarily.

Fix $K>0$. Keep $Y_i=X_i$ when $abs(X_i)<=K$ and put $Y_i=0$ otherwise. Let $R_i=X_i-Y_i$. The discarded absolute mean $a_K=E(abs(R_i))$ tends to zero as $K$ increases because the full absolute expectation is finite.

#worked[Control the discarded part][
  The triangle inequality gives
  $ abs(overline(X)_n-mu) <= abs(overline(Y)_n-E(Y_1))+abs(overline(R)_n)+a_K. $
  Fix $epsilon>0$ and choose $K$ so $a_K<epsilon/3$. The chance of the first term exceeding $epsilon/3$ tends to zero by the bounded case. Markov bounds the chance of the second exceeding $epsilon/3$ by $3a_K/epsilon$ because $E(abs(overline(R)_n))<=a_K$.

  A total error greater than $epsilon$ requires one of those two events. We can make $3a_K/epsilon$ arbitrarily small by first choosing $K$, then control the bounded average by choosing $n$. This proves the weak law.
]

#practice[
+ For independent Bernoulli trials with unknown success probability $p$, use $p(1-p)<=1/4$ to guarantee error at least 0.05 has probability at most 0.05. Find a sufficient sample size.
+ In the shared-condition model, find the covariance of two distinct indicators. Use it to verify the average variance from the graph.
+ For $j=0,1,2,dots$ assign $X=2^j$ probability $3/4^(j+1)$. Check that the probabilities sum to one, the mean is finite, and the variance is infinite. Which proof applies?
+ For that same law with $K=2^m$, find $a_K$. Explain why choosing $K$ after fixing the error tolerance is legitimate.
][
+ The bound is $1/(4n (0.05)^2)=100/n$. Requiring $100/n<=0.05$ gives $n>=2000$. This is sufficient and can be conservative.
+ The joint success chance is $(0.3^2+0.7^2)/2=0.29$. Subtract $0.5^2$ to get 0.04. The variance of the fraction is $(0.25 n+0.04n(n-1))/n^2=0.04+0.21/n$.
+ The mass sum is $(3/4)/(1-1/4)=1$. The mean is $(3/4)/(1-1/2)=1.5$. Each term of the second moment is $4^(j)(3/4^(j+1))=3/4$, making the sum infinite. For independent copies, use the truncation proof.
+ The discarded mean is $(3/4) sum_(j=m+1)^infinity 2^(-j)=(3/4)2^(-m)$. Convergence in probability tests each fixed tolerance. The proof can choose a different cutoff for each desired tolerance and probability bound, then hold it fixed as $n$ grows.
]

= Follow a single infinite record

The weak law controls the chance of a poor average at a specified large time. Does one long record eventually stay inside every fixed band around the mean? This is the question of *almost sure* convergence. A moving interval can have tiny probability at each time yet cover every outcome repeatedly. We need to exploit the structure of partial sums.

== Pay for all future failures

For events $A_n$, the chance that any event from index $m$ onward happens is at most $sum_(n=m)^infinity P(A_n)$. This is the union bound. If the full probability series converges, its tails vanish. Infinitely many occurrences would require a failure after every $m$. Thus
$ sum_(n=1)^infinity P(A_n)<infinity
  quad ==> quad P(A_n " infinitely often")=0. $
This is the first Borel–Cantelli lemma. Its proof needed no independence.

#worked[Inspect only the squares][
  For i.i.d. observations of mean $mu$ and finite variance $sigma^2$, Chebyshev gives a bound proportional to $1/n$. Its sum diverges if $sigma>0$. Try only $n=k^2$.
  $ sum_(k=1)^infinity P(abs(overline(X)_(k^2)-mu)>epsilon)
    <= (sigma^2)/(epsilon^2) sum_(k=1)^infinity 1/k^2 < infinity. $
  Almost surely only finitely many square-indexed averages miss this band. Repeat for the countable tolerances $1,1/2,1/3,dots$. The union of their exceptional null sets is still null. Outside it, the square-indexed averages converge to $mu$.
]

#plate[
  #image("../art/limit-theorems-squares.svg", width: 98%, alt: "A middle index n lies between square indices 9 and 16. The sum of nonnegative terms is trapped between the sums there.")
][The next step is to control every intermediate index. The relative width of a gap between successive squares tends to zero.]

== Fill the gaps

Assume first that $X_i>=0$. Then $S_n$ increases or stays fixed with $n$. For $k^2<=n<(k+1)^2$, bounding the numerator and denominator separately gives
$ S_(k^2)/(k+1)^2 <= S_n/n <= S_((k+1)^2)/k^2. $
The left bound equals the average at $k^2$ times $k^2/(k+1)^2$. The right bound equals the average at $(k+1)^2$ times the reciprocal factor. Both tend to $mu$ almost surely, squeezing every intermediate average to the same limit.

#idea[Strong law for finite variance][
  For a signed variable write $X_i=X_i^+-X_i^-$, with $X_i^+=max(X_i,0)$ and $X_i^-=max(-X_i,0)$. Both parts have finite second moment. Apply the nonnegative proof separately to each i.i.d. sequence and subtract on the event where both converge. Then $overline(X)_n -> mu$ almost surely.
]

The proof does not require the positive and negative parts of one observation to be independent. It uses independence across observations. The finite-variance assumption let us reach the squares with Chebyshev. Here we have proved the strong law under that assumption.

#practice[
+ If $P(A_n)<=2/n^3$, show that almost surely only finitely many of these events occur. Is independence needed?
+ A friend argues that $sum P(A_n)=infinity$ forces infinitely many occurrences. Give a counterexample using nested intervals in $[0,1]$.
+ Would the square-subsequence proof work with $n=k^3$? What obstructs the same squeezing step with $n=2^k$?
+ Explain why proving eventual success only for the tolerances $1/j$, $j$ a positive integer, handles every real tolerance $epsilon>0$.
][
+ The upper bounds have finite sum because the power 3 exceeds 1. Apply the first Borel–Cantelli lemma. The union bound needs no independence.
+ For a uniform $U$ take $A_n={0<U<1/n}$. The probabilities sum like the harmonic series, but every positive outcome eventually leaves the intervals and zero is excluded. No outcome occurs infinitely often in the events.
+ Cubes give a summable $1/k^3$ bound and $(k+1)^3/k^3 -> 1$, so both steps work. Powers of two give summable bounds but consecutive indices have ratio 2. The elementary squeeze could leave a whole interval of possible limits for positive $mu$.
+ Outside the countable union of exceptional sets, every $1/j$ band eventually holds. For any $epsilon>0$ choose $j$ with $1/j<epsilon$. Its eventual bound automatically gives the desired one.
]

= Zoom in on the fluctuations

A fair coin is tossed 100 times. How likely are 45 through 55 heads, inclusive? The fraction is then within 0.05 of its mean. At this sample size Chebyshev's upper bound on an error of 0.05 is exactly 1. A limiting shape gives a more useful estimate.

== The central limit theorem

Let $X_i$ be i.i.d. with mean $mu$ and $0<sigma^2="Var"(X_i)<infinity$. The *central limit theorem* (CLT) states that
$ Z_n=(S_n-n mu)/(sigma sqrt(n)) $
converges in distribution to a standard normal variable $Z$. Its density is $phi(z)=e^(-z^2/2)/sqrt(2pi)$ and its CDF is $Phi(z)$. Thus $P(Z_n<=z)->Phi(z)$ for every real $z$. We will prove this by replacing one summand at a time.

#plate[
  #image("../art/limit-theorems-correction.svg", width: 100%, alt: "The shaded binomial bars from 45 to 55 heads align with the normal area between 44.5 and 55.5.")
][Each unit-width bar has area equal to an exact binomial mass. To include every shaded bar, measure from 44.5 through 55.5. The curve has mean 50 and standard deviation 5.]

#pagebreak()
#worked[Why a half unit helps][
  At 100 tosses the count has mean 50 and standard deviation 5. Using the endpoints 45 and 55 gives scores $-1$ and 1 and normal area $2Phi(1)-1 approx 0.6827$.

  Extending to the outer edges of the integer cells gives scores $-1.1$ and 1.1. This *continuity correction* yields $2Phi(1.1)-1 approx 0.7287$. Summing the exact probabilities $binom(100,k)2^(-100)$ for $45<=k<=55$ gives about 0.72875.
]

== What the theorem promises

A continuity correction uses extra information about the integer grid. The CLT itself gives convergence at fixed standardized cutoffs. Its statement above gives no universal error bound for a particular sample size. A highly skewed summand may require far more observations than a nearly symmetric one.

#plate[
  #table(columns: 5,
    [$z$], [0], [1], [1.1], [1.5],
    [$Phi(z)$], [0.50000], [0.84134], [0.86433], [0.93319],
    [$z$], [1.645], [1.96], [2], [2.58],
    [$Phi(z)$], [0.95002], [0.97500], [0.97725], [0.99506])
][Normal areas to the left, rounded to five decimals. Use $Phi(-z)=1-Phi(z)$ for the other side.]

For $n$ increasing, the average still approaches $mu$ in probability. The CLT magnifies the error by $sqrt(n)/sigma$. A close-up can have visible structure even while the unmagnified errors shrink.

#practice[
+ For 100 fair tosses use a continuity correction to estimate the chance of 56 or more heads. Compare it with one half of the complement of the exact central probability.
+ The measurements are i.i.d. with mean 6 and standard deviation 2. Use the CLT to estimate the chance that the average of 100 lies between 5.7 and 6.3.
+ Under the CLT assumptions find the limits of $P(abs(overline(X)_n-mu)<=sigma/sqrt(n))$ and $P(abs(overline(X)_n-mu)<=sigma)$. Explain why they differ.
+ If each of 100 independent indicators has success probability 0.001, calculate the exact chance of zero successes. Why might a smooth normal model be awkward?
][
+ Start the tail at 55.5, giving $1-Phi(1.1) approx 0.13567$. By symmetry the exact chance is about $(1-0.72875)/2=0.135625$. The correction works well in this example.
+ The standard error is $2/10=0.2$. Standardized endpoints are $-1.5$ and 1.5, giving $2Phi(1.5)-1 approx 0.86638$.
+ The first probability tends to $2Phi(1)-1 approx 0.68269$ because the window is always one standard error wide on either side. The second tends to 1 by the weak law for the fixed tolerance $sigma>0$.
+ The exact chance is $0.999^100 approx 0.9048$. Over 90% of the mass sits at one integer. A continuous bell curve also spreads below zero, outside the possible counts. The exact binomial law is easy to use here.
]

= Replace one summand at a time

How can an average of two-valued observations acquire a normal limit? We will first test the distribution with a smooth function, where matching just two moments has a powerful consequence. The next lesson will turn that result into a CDF statement.

== Build two sums

Set $U_i=(X_i-mu)/sigma$. The $U_i$ are i.i.d. with mean zero and variance one. Take independent standard normal variables $G_1,dots,G_n$, independent also of every $U_i$. The two sums to compare are
$ Z_n=(sum_(i=1)^n U_i)/sqrt(n), quad H_n=(sum_(i=1)^n G_i)/sqrt(n). $

The law of $H_n$ is standard normal for every $n$. To see why, take two independent standard normals $A,B$. Their joint density is $e^(-(x^2+y^2)/2)/(2pi)$, unchanged by a rotation of the plane. Rotations preserve area, so the projection $a A+b B$ onto any unit direction $(a,b)$ has the same law as $A$. Now write
$ H_(k+1)=sqrt(k/(k+1)) H_k+1/sqrt(k+1) G_(k+1). $
The squared coefficients add to 1. Since $H_1=G_1$ and $G_(k+1)$ is independent of the earlier sum, induction proves the claim.

#plate[
  #image("../art/limit-theorems-swap.svg", width: 100%, alt: "Starting with U1 to U6, replace one slot at a time by its Gaussian partner. After three replacements the first three slots hold G1, G2 and G3.")
][Think of six slots. At swap 3 only the outlined variable changes. Add the row and divide by $sqrt(6)$ to get the current normalized sum.]

== What must vanish?

Take a bounded function $f$ with bounded first and second derivatives and uniformly continuous $f''$. We claim
$ E(f(Z_n))-E(f(H_n)) -> 0. $
Replace the $U$ variables by their normal partners one at a time, as in the diagram. The total change telescopes into $n$ differences. A bound of order $1/n$ per difference would leave a possible constant. We need a little more cancellation.

At swap $j$, let $W$ be the sum of the other $n-1$ entries divided by $sqrt(n)$. It is independent of $U_j$ and $G_j$. Hold it fixed at $w$. We compare $f(w+U_j/sqrt(n))$ with $f(w+G_j/sqrt(n))$.

#worked[Match the first three terms][
  Taylor's formula at $w$ gives
  $ f(w+h)=f(w)+h f'(w)+h^2/2 f''(w)+R(w,h). $
  For either random increment $h$, we have $E(h)=0$ and $E(h^2)=1/n$. Therefore both conditional polynomial averages are exactly $f(w)+(f''(w))/(2n)$. Only the remainders can change the expectation. The cancellation holds at every $w$.
]

== Control the remainder uniformly

Let $M$ bound $abs(f'')$. For $s>=0$ let $omega(s)$ be the supremum of $abs(f''(x)-f''(y))$ over $abs(x-y)<=s$. It is at most $2M$ and tends to zero as $s$ tends to zero. Integrating the derivative twice gives
$ R(w,h)=h^2 integral_0^1 (1-t)(f''(w+t h)-f''(w)) dif t. $
Thus $abs(R(w,h))<=(h^2/2)omega(abs(h))$. The bound is independent of $w$. With $h=V/sqrt(n)$ for either type of variable, the cost of all $n$ copies of its remainder is at most
$ 1/2 E(V^2 omega(abs(V)/sqrt(n))). $

#pagebreak()
#idea[Small increments and rare large ones][
  For fixed $K$, on $abs(V)<=K$ this expectation without the half is at most $omega(K/sqrt(n))E(V^2)=omega(K/sqrt(n))$. On the remaining event it is at most
  $ 2 M E(V^2 bold(1)_(abs(V)>K)), $
  where $bold(1)_A$ denotes the indicator of $A$. Make this tail small by choosing $K$ large, using $E(V^2)<infinity$. Then take $n$ large for the first part. Both remainder costs vanish, proving the smooth-test claim.
]

The order of these choices matters. A fixed $K$ controls the second-moment tail of a single observation for every swap and every $n$. We never needed a finite third moment.

#practice[
+ Verify the rotation coefficients for $H_3$ in terms of $H_2$ and $G_3$. Why does matching the sum of their squares matter?
+ Suppose the replacement variables had mean zero and variance 2. What uncanceled term would remain in the Taylor comparison per swap?
+ Verify the integral remainder by applying the fundamental theorem of calculus twice to $g(t)=f(w+t h)$ on $[0,1]$.
+ Suppose $abs(f''(x)-f''(y))<=L abs(x-y)$. Use the integral form to show $abs(R(w,h))<=L abs(h)^3/6$. If $E(abs(U_1)^3)$ is finite, find a bound for the total change across the $n$ swaps.
][
+ The two coefficients are $sqrt(2/3)$ and $1/sqrt(3)$. Their squares sum to 1. This makes the combination a projection onto a unit direction and preserves the standard normal scale.
+ The replacement increment would have second moment $2/n$. The new quadratic average minus the old one would be $(f''(w))/(2n)$. Adding $n$ differences of this scale could leave a nonvanishing change.
+ Integrate $g'(u)=g'(0)+integral_0^u g''(t) dif t$ from 0 to 1. Reversing integration over $0<=t<=u<=1$ gives $g(1)-g(0)=g'(0)+integral_0^1(1-t)g''(t) dif t$. Insert $g''(t)=h^2 f''(w+t h)$, then subtract the quadratic term using $integral_0^1(1-t)dif t=1/2$.
+ The derivative difference is bounded by $L t abs(h)$. Integrating $t(1-t)$ gives $1/6$. Each remainder then costs at most $L E(abs(V)^3)/(6 n^(3/2))$. Add both kinds over $n$ slots to get $L(E(abs(U_1)^3)+E(abs(G_1)^3))/(6sqrt(n))$.
]

= Recover a sharp cutoff

A CDF is an expectation of an indicator,
$ P(Z_n<=x)=E(bold(1)_(Z_n<=x)). $
The indicator jumps at $x$. Taylor expansion cannot cross that jump. Can two smooth functions trap the indicator closely enough?

== Make the transition flat at both ends

Use a function $b$ equal to 1 for $u<=0$, equal to 0 for $u>=1$, and given between those points by
$ b(u)=1-10u^3+15u^4-6u^5. $
Since $b'(u)=-30u^2(1-u)^2$, the function $b$ decreases from 1 to 0. Its first and second derivatives join the constant pieces continuously. Its second derivative is uniformly continuous because it is continuous and zero off a bounded interval.

#plate[
  #image("../art/limit-theorems-smooth.svg", width: 99%, alt: "Two decreasing curves bracket a step at x. One falls over the preceding interval of width delta and the other over the following interval.")
][The lower test falls over the interval to the left of $x$. The upper test falls to its right. The vertical dotted line marks the indicator's jump.]

For a fixed width $delta>0$, define
$ L(t)=b((t-x+delta)/delta), quad R(t)=b((t-x)/delta). $
Then $L(t)<=bold(1)_(t<=x)<=R(t)$. Both functions meet the smooth-test assumptions. Their derivative bounds may depend on $delta$, so keep it fixed for now.

#pagebreak()
#worked[A sandwich of expectations][
  Write $Z$ for a standard normal. Taking expectations at $Z_n$ bounds $P(Z_n<=x)$ between $E(L(Z_n))$ and $E(R(Z_n))$. By replacement the two bounds tend to $E(L(Z))$ and $E(R(Z))$. The lower test is 1 up to $x-delta$. The upper is zero from $x+delta$ onward.
  $ Phi(x-delta) <= liminf_(n->infinity) P(Z_n<=x)
    <= limsup_(n->infinity) P(Z_n<=x) <= Phi(x+delta). $
]

The lower and upper limits allow a sequence that might still oscillate. As $delta$ decreases to zero, both outer bounds tend to $Phi(x)$ by continuity. Thus the limits agree at every $x$. This proves the i.i.d. finite-variance CLT.

#idea[What an extra moment buys][
  If the third absolute moment exists, the previous remainder estimate bounds a smooth-test error by a constant times $1/sqrt(n)$. The second derivative of $b$ has a bounded rate of change on each polynomial piece and joins continuously. Rescaling by $delta$ multiplies the slope bound for that derivative by $delta^(-3)$. The normal mass in a strip of width $delta$ is at most $delta/sqrt(2pi)$. Thus this proof gives a CDF error at most
  $ delta/sqrt(2pi)+C/(sqrt(n)delta^3) $
  for a constant $C$ independent of $x,n,delta$. This tradeoff explains why a proof of convergence can yield a rather slow numerical bound.
]

#practice[
+ Check $b(0),b(1)$ and derive $b''(u)$ for $0<u<1$. Why does a straight ramp fail the smooth-test assumptions?
+ For a fixed $delta$, prove $E(R(Z))-Phi(x)<=delta/sqrt(2pi)$. Give the matching estimate for $L$.
+ Write $delta=n^(-a)$ in the last bound. Choose $a$ so both terms decay with the same power of $n$. Why would $delta=1/n$ be a poor choice here?
+ If a proposed limiting distribution had an atom at $x$, what would the same sandwich prove at that point? Connect your answer with the definition of convergence in distribution.
][
+ Substitution gives 1 and 0. The second derivative is $-60u(1-u)(1-2u)$, vanishing at both ends. A straight ramp would join a constant with a sudden change of slope, so even the first derivative would fail to exist at the joins.
+ The upper test differs from the indicator only over a strip of length $delta$, by at most 1. The normal density is at most $1/sqrt(2pi)$, giving the bound. The left strip similarly gives $Phi(x)-E(L(Z))<=delta/sqrt(2pi)$.
+ The powers are $-a$ and $-1/2+3a$. Equating them gives $a=1/8$, so this estimate decreases on the scale $n^(-1/8)$. With $a=1$ the second term grows like $n^(5/2)$ and the bound becomes useless.
+ Narrowing the strips would leave the lower limit bounded below by the left limit $F(x-)$ and the upper limit bounded above by $F(x)$. The gap can have the size of the atom. The definition asks for agreement at continuity points, where this gap vanishes.
]

= Bounds that decay exponentially

For 200 fair tosses, how likely is a heads fraction at least 0.10 away from one half? Chebyshev gives the upper bound $0.25/(200(0.1)^2)=0.125$. It uses only the variance. We also know the observations are independent and each lies between 0 and 1. Can we use that information?

== A change of scale before Markov

Let $Y$ be any variable in $[0,1]$ with mean $p$. For $t>=0$, the convex curve $e^(t y)$ lies below its chord over the unit interval,
$ e^(t y)<=(1-y)+y e^t. $
Average and multiply by $e^(-t p)$ to get
$ E(e^(t(Y-p)))<=e^(-t p)(1-p+p e^t). $
The right side is what a Bernoulli variable of mean $p$ would give. We will bound it uniformly in $p$.

#worked[A curvature bound][
  Take $g(t)=ln(1-p+p e^t)-p t$. Write $w=(p e^t)/(1-p+p e^t)$. Differentiation gives
  $ g'(t)=w-p, quad g''(t)=w(1-w)<=1/4. $
  The inequality follows from $(w-1/2)^2>=0$. Since $g(0)=g'(0)=0$, integrate once to obtain $g'(t)<=t/4$, then again to get $g(t)<=t^2/8$ for $t>=0$. Consequently $E(e^(t(Y-p)))<=e^(t^2/8)$.
]

== Use independence

For independent copies $Y_1,dots,Y_n$, write $A=sum_(i=1)^n (Y_i-p)$. Independence makes the expectation of the product $e^(t A)$ factor, giving $E(e^(t A))<=e^(n t^2/8)$. Markov applied at threshold $e^(t n epsilon)$ for $t>0$ gives
$ P(A>=n epsilon)<=exp(n(t^2/8-t epsilon)). $
The exponent is smallest at $t=4epsilon$. This gives $e^(-2n epsilon^2)$. Apply the upper-tail argument to $1-Y_i$ for the other side. For observations $X_i$ in $[a,b]$ with $a<b$, rescale by $Y_i=(X_i-a)/(b-a)$.

#idea[Hoeffding's bound for a common range][
  For i.i.d. observations of mean $mu$ in $[a,b]$ and $epsilon>0$,
  $ P(abs(overline(X)_n-mu)>=epsilon)
    <= 2 exp((-2n epsilon^2)/((b-a)^2)). $
  A bound above 1 can always be reduced to 1.
]

#plate[
  #image("../art/limit-theorems-tails.svg", width: 99%, alt: "On a logarithmic vertical scale the exponential bound becomes a falling straight line and eventually passes below Chebyshev's bound.")
][For the fair-coin tolerance 0.10, each grid step down reduces the bound by a factor of ten. Neither bound wins at every sample size.]

At 200 tosses the exponential bound is $2 e^(-4) approx 0.03663$. The exact binomial tails contain roughly 0.00569. An upper bound certifies a ceiling. An estimate near the exact value would serve a different purpose.

#practice[
+ Complete the square in $t^2/8-t epsilon$ and recover the best $t$.
+ For observations in $[0,1]$, find a sufficient sample size for absolute error at least 0.10 to have probability at most 0.05. Repeat for $[0,2]$.
+ Explain which terms belong to the two exact binomial tails in the 200-toss calculation, including the endpoints.
+ Suppose you check 20 separate sample averages, each at the same size $n$ with observations in $[0,1]$. What size makes the probability of any error of at least 0.10 at most 0.05? Assume i.i.d. observations within each sample. Is independence among averages needed?
][
+ The expression is $(t-4epsilon)^2/8-2epsilon^2$. The square is minimized at zero, giving $t=4epsilon$.
+ Solve $2e^(-0.02n)<=0.05$ to obtain $n>=ln(40)/0.02$, giving 185. For range length 2 the required real threshold quadruples to $4ln(40)/0.02$, giving 738 after rounding up.
+ Counts at most 80 or at least 120 qualify. Symmetry gives the exact sum $2 sum_(k=0)^80 binom(200,k)2^(-200)$. Removing the boundary counts would change the event.
+ The union bound gives $40e^(-0.02n)$ regardless of dependence among the averages. Requiring it to be at most 0.05 gives $n>=ln(800)/0.02$, so 335 observations in each sample suffice.
]

= A random denominator

The CLT uses the population standard deviation $sigma$. In most measurements the observer sees only the sample. Can we replace $sigma$ with the observed spread and keep the same limiting curve? Both numerator and denominator now depend on the same data.

== A small perturbation

Suppose $A_n$ converges in distribution to a standard normal variable and $D_n$ tends to zero in probability. For $delta>0$,
$ P(A_n<=x-delta)-P(abs(D_n)>delta)
    <= P(A_n+D_n<=x). $
There is a matching upper bound $P(A_n<=x+delta)+P(abs(D_n)>delta)$. First let $n$ grow, then let $delta$ decrease to zero. Normal continuity traps the CDF of $A_n+D_n$ at $Phi(x)$. The two sequences can be dependent.

#worked[Turn a multiplier into a small addition][
  Let $B_n$ tend to 1 in probability. The error in replacing $A_n B_n$ by $A_n$ is $D_n=A_(n)(B_n-1)$. For fixed $K>0$,
  $ P(abs(D_n)>epsilon)<=P(abs(A_n)>K)
    +P(abs(B_n-1)>epsilon/K). $
  Outside those two events the product error is at most $epsilon$. Make the first probability small for all large $n$ by choosing $K$ far into the limiting normal tails. For this fixed $K$, the second tends to zero. The product therefore has the same standard normal limit.
]

This is a form of *Slutsky's theorem*. The key is that $A_n$ stays within a sufficiently large fixed interval with arbitrarily high probability for all sufficiently large $n$. This property is called *boundedness in probability*.

#pagebreak()
== Estimate the scale

For i.i.d. data of mean $mu$ and $0<sigma^2<infinity$, let $n>=2$. Define
$ s_n^2=1/(n-1)sum_(i=1)^n (X_i-overline(X)_n)^2. $
Expansion gives
$ s_n^2=n/(n-1) (1/n sum_(i=1)^n X_i^2-overline(X)_n^2). $
The weak law applies to $X_i$ and $X_i^2$. Both have finite means, so their averages converge in probability to $mu$ and $E(X_1^2)$ respectively.

Continuity gives an input neighborhood for each desired output tolerance. The chance of leaving that neighborhood tends to zero by the union bound. Thus $s_n^2$ tends in probability to $E(X_1^2)-mu^2=sigma^2$ and $s_n$ to $sigma$.

#idea[Studentization][
  Multiply the standardized sample mean by $sigma/s_n$, which tends to 1 in probability. The resulting statistic
  $ T_n=sqrt(n)(overline(X)_n-mu)/s_n $
  has a standard normal limit. If $s_n=0$, assign $T_n$ any fixed value there. The probability of this exceptional event tends to zero because $sigma>0$.
]

#practice[
+ Derive the sample variance expansion by summing the three terms in $(X_i-overline(X)_n)^2$.
+ Explain why assuming a finite fourth moment would be unnecessary for the weak law applied to $X_i^2$.
+ A sample of 100 has mean 51.5 and standard deviation 10. Compute the studentized statistic relative to $mu=50$. What would its limiting normal upper-tail area be?
+ Give an example where $A_n$ has the standard normal law for every $n$ but a multiplier $B_n$ changes the limit because it stays random. Use the same observation to form both variables.
][
+ The sum is $sum_i X_i^2-2 overline(X)_n sum_i X_i+n overline(X)_n^2$. Replace the middle sum by $n overline(X)_n$ and divide by $n-1$ to get the displayed expression.
+ A fourth moment would give a finite variance of $X_i^2$. The truncation proof works with just $E(abs(X_i^2))=E(X_i^2)<infinity$, which follows from finite variance of $X_i$ and finite mean.
+ The sample standard error is $10/sqrt(100)=1$, so $T=1.5$. The limiting upper-tail area is $1-Phi(1.5) approx 0.0668$. The calculation uses a large-sample approximation.
+ Take a single standard normal $Z$ and let $A_n=Z$, $B_n=Z$ for every $n$. Their product is $Z^2$ and is never negative. The multiplier has no tendency to concentrate at 1.
]

= Change the measuring scale

Suppose a device reports the square root of an estimated fraction. Even if the fraction's error is nearly normal, will its square root have a similar error? A tangent line suggests an answer and also shows where that answer fails.

== The delta method

Let $A_n$ converge in probability to $a$ and assume $sqrt(n)(A_n-a)$ tends in distribution to a centered normal of variance $v>0$. For $g$ defined on the possible values and differentiable at $a$, write
$ g(u)-g(a)=(u-a)(g'(a)+r(u)), $
where $r(a)=0$ and $r(u)->0$ as $u->a$. This is precisely the definition of a derivative, with the error in the slope named explicitly.

#plate[
  #image("../art/limit-theorems-linear.svg", width: 99%, alt: "The square-root curve touches the line u plus one quarter at u equal to one quarter. The line lies above the curve elsewhere.")
][At $a=1/4$, the tangent to $sqrt(u)$ is $u+1/4$. Near the contact point the vertical gap is small compared with the horizontal displacement.]

Substitute $u=A_n$ and multiply by $sqrt(n)$. The factor $r(A_n)$ tends to zero in probability. The other random factor $sqrt(n)(A_n-a)$ is bounded in probability by its normal limit. Their product tends to zero by the same large-interval argument as before. The leading part is therefore $g'(a)sqrt(n)(A_n-a)$.

#idea[First-order uncertainty][
  For $g'(a)!=0$, the limiting distribution of $sqrt(n)(g(A_n)-g(a))$ is normal with mean zero and variance $(g'(a))^2 v$. The standard error suggested by the normal approximation is $abs(g'(a)) sqrt(v/n)$. This describes the limiting scale. Actual variances can be sensitive to rare events.
]

#worked[A square root of a fraction][
  For a sample fraction $A_n$ from independent Bernoulli trials with fixed $0<p<1$, the variance on the $sqrt(n)$ scale is $v=p(1-p)$. The derivative of $sqrt(u)$ at $p$ is $1/(2sqrt(p))$. The new limiting variance is $(1-p)/4$.

  At $p=1/4$ and $n=300$ the approximate standard error of $sqrt(A_n)$ is $sqrt(0.75/(4 times 300))=0.025$. Here the tangent has slope 1, so the original fraction has the same standard error.
]

== A horizontal tangent

Take $g(u)=u^2$ at $a=0$. The first-order result becomes zero. A different scale keeps the variation visible,
$ n A_n^2=(sqrt(n)A_n)^2. $
For $x>=0$, the probability that the square is at most $x$ equals the probability that $sqrt(n)A_n$ lies between $-sqrt(x)$ and $sqrt(x)$. The limiting normal assigns no mass to either endpoint. With $v=1$ the limiting CDF is $2Phi(sqrt(x))-1$. This law, the square of a standard normal, is called chi-square with one degree of freedom.

#practice[
+ Let $A_n$ be the mean of positive i.i.d. observations with mean 4 and variance 9. Estimate the standard error of $ln(A_n)$ at $n=225$.
+ For the same observations find the variance of the limiting law of $sqrt(n)(1/A_n-1/4)$. What does the negative derivative change?
+ With $a=0$ and $v=1$, estimate $P(n A_n^2<=4)$ for large $n$. Why does a symmetric normal approximation to $n A_n^2$ fit poorly?
+ For a sample fraction at $p=0$, can you insert zero directly into the square-root derivative calculation? Find the actual distribution in that case.
+ Let $Z$ be standard normal. Set $A_n=Z/sqrt(n)$ except that an independent switch replaces the value by $n$ with probability $1/n$. Find the limiting distribution of $sqrt(n)A_n$. Does $n "Var"(A_n)$ tend to the variance of that limit?
][
+ The derivative at 4 is $1/4$. The original standard error is $3/15=0.2$, giving $0.2/4=0.05$ on the log scale.
+ The derivative of $1/u$ at 4 is $-1/16$. The limiting normal has variance $9/256$. The negative sign reverses the direction of small errors, while squaring removes the sign from the variance.
+ The event corresponds to a standardized value between $-2$ and 2. Its limiting chance is $2Phi(2)-1 approx 0.9545$. The square has no negative outcomes and is concentrated toward the lower boundary.
+ The derivative formula divides by $sqrt(p)$ and assumes a positive interior probability. At $p=0$ every indicator equals zero with probability 1, so both the fraction and its square root are always zero.
+ The switch changes any CDF probability by at most $1/n$, so $sqrt(n) A_n$ still tends in distribution to a standard normal. Yet $E(A_n)=1$ and $E(A_n^2)=n+(1-1/n)/n$. The scaled variance is $n(n-1)+1-1/n$, which diverges. Distributional convergence controls fixed cutoffs even when rare large errors dominate the variance.
]

= A different limit wins

Each of $n>=2$ visitors independently needs a special pass with chance $2/n$. As $n$ grows, will the count settle near two, become normal, or keep a discrete shape?

The success probability changes with $n$. The count has mean 2 and variance $2(1-2/n)$ tending to 2. The spacing between possible counts stays at one.

#plate[
  #image("../art/limit-theorems-rare.svg", width: 99%, alt: "Masses for ten trials at probability one fifth compared with a Poisson law of mean two. Both peak near two events.")
][Bars show ten trials with chance 0.2. Horizontal marks give the Poisson limit of mean 2. Counts above seven are omitted.]

== Keep the expected count fixed

Take a constant $lambda>0$ and let $K_n$ count successes in $n$ independent trials with probability $lambda/n$, for $n>lambda$. Fix a nonnegative integer $k$. The binomial probability can be written
$ P(K_n=k)= (lambda^k)/(k!)
  (product_(j=0)^(k-1) (1-j/n))
  (1-lambda/n)^(n-k). $
The finite product tends to 1, with the empty product at $k=0$ defined as 1. The last factor tends to $e^(-lambda)$ by the exponential limit. Thus the mass at $k$ converges to $e^(-lambda)lambda^k/(k!)$.

These limiting masses sum to 1 by the exponential series, defining the Poisson law. For each fixed real cutoff, its CDF sums only finitely many nonnegative integer masses. Taking the limit of that finite sum proves convergence in distribution.

#pagebreak()
#worked[At most one request][
  For $lambda=2$ the limiting probability is $e^(-2)(1+2) approx 0.40601$. At $n=1000$ the exact chance is
  $ (0.998)^1000+1000(0.002)(0.998)^999 approx 0.40573. $
  The limit captures the discrete shape even though most visitors never request a pass.
]

== A maximum hides a rare count

Take independent uniform observations $U_1,dots,U_n$ on $[0,1]$. Set $M_n=max(U_1,dots,U_n)$. For $0<=x<=1$, all observations must be at most $x$ to have $M_n<=x$, so $P(M_n<=x)=x^n$. The maximum tends in probability to 1.

To magnify the remaining gap, fix $t>=0$ and take $n>t$. The chance of $n(1-M_n)>t$ is the chance that no observation lands in the top interval of length $t/n$. It is
$ (1-t/n)^n -> e^(-t). $
This is the survival function of an exponential distribution of rate 1. The natural magnification here is $n$. It arises from a rare event near an endpoint.

#practice[
+ If each trial has probability $5/n$ and $n$ is large, estimate the chance of at least one success. Find the limiting probability of exactly two.
+ For the pass example, show that $K_n/n$ tends to zero in probability even though $K_n$ has a nonconstant limiting law.
+ For uniform observations find the limiting law of $n min(U_1,dots,U_n)$ by reflection.
+ For $n=100$ find the exact chance that the largest observation lies within 0.02 of 1. Compare with the exponential approximation.
+ Let $B_n$ be the second largest uniform observation. Use the pass example to find the limiting survival function of $n(1-B_n)$. Why does it exceed that of the gap from the largest observation for $t>0$?
][
+ The chance of zero tends to $e^(-5)$, so at least one has chance about $1-e^(-5) approx 0.99326$. Exactly two has limiting mass $e^(-5)5^2/2 approx 0.08422$.
+ The fraction is nonnegative with expectation $2/n$. Markov bounds its probability of exceeding $epsilon$ by $2/(n epsilon)$, tending to zero. Dividing by $n$ shrinks the entire count scale.
+ The values $1-U_i$ are also independent uniforms. Their maximum equals one minus the original minimum. The gap theorem therefore gives an exponential limit of rate 1.
+ Subtract the chance all observations are below 0.98 from 1 to get $1-0.98^100 approx 0.86738$. The rescaled gap cutoff is 2, giving $1-e^(-2) approx 0.86466$.
+ For $t>=0$ and $n>t$, the gap exceeds $t/n$ when at most one point lies in the top interval of length $t/n$. Ties have probability zero. That count tends in distribution to a Poisson law with mean $t$ for $t>0$, and the probabilities of 0 and 1 converge separately. Adding them gives $e^(-t)(1+t)$, also correct at zero. The extra term $t e^(-t)$ allows one observation to land near the top.
]

= Design a precise area estimate

A drawing program fills the region below the arch $g(u)=1-u^2$ inside the unit square. Its sampler uses independent uniform random inputs. Before applying it to more complicated outlines, test it on this arch. Integration gives the target area
$ theta=integral_0^1 (1-u^2) dif u=2/3. $

The team wants an absolute error below 0.01 with probability at least 0.95. It also pays for every evaluation of the height function. Compare three ways to use the random inputs, then recommend a method and sample size.

#plate[
  #image("../art/limit-theorems-area.svg", width: 99%, alt: "A point lies under the arch one minus u squared. Opposite inputs 0.3 and 0.7 give heights 0.91 and 0.51, averaging 0.71.")
][A dart at $(0.3,0.56)$ lands inside. The vertical height there is 0.91. Pair the location with 0.7 to average heights 0.91 and 0.51.]

== Three observations with the same mean

*Dart.* Take independent uniforms $U,V$ and return $D=bold(1)_(V<=g(U))$. The chance of success equals the area, so $E(D)=theta$. Its variance is $theta(1-theta)=2/9$.

*Height.* Take $U$ alone and return $H=g(U)$. A vertical line at $u$ has a fraction $g(u)$ of its height inside the region. Averaging these heights integrates the area. This replaces a random hit or miss by its conditional mean given $U$.

*Pair.* Take one uniform $U$ and return the average of the heights at $U$ and $1-U$,
$ A=(g(U)+g(1-U))/2=1/2+U-U^2. $
Each location is uniform. The two heights are dependent, and linearity still gives the same mean. Generate a fresh independent $U$ for every pair.

== Measure the improvement

#worked[Remove the vertical randomness][
  Since $H=1-U^2$ and $E(U^k)=1/(k+1)$ for positive integers $k$, we get
  $ "Var"(H)="Var"(U^2)=1/5-(1/3)^2=4/45. $
  The mean of $n$ independent heights therefore has variance $4/(45 n)$. Compare with $2/(9 n)$ for darts. Removing $V$ more than halves the variance without increasing the number of evaluations.
]

Each paired observation costs two evaluations. To decide whether pairing pays, compare $n$ pairs with $2n$ independent heights. A high value at $U$ tends to accompany a low one at $1-U$. The covariance is what can make the extra evaluation worthwhile.

== Choose the meaning of precision

If one observation has variance $v$, the normal approximation suggests
$ 1.96 sqrt(v/n)<=0.01. $
This is a planning estimate using the limiting distribution. Two finite-sample alternatives follow from Chebyshev and Hoeffding. If the observation lies in an interval of length $R$, require either
$ v/(n(0.01)^2)<=0.05 quad "or" quad 2e^(-2n(0.01)^2/R^2)<=0.05. $
Each criterion suffices separately. A pair counts as one observation with its own variance and range.

#plate[
  #table(columns: 4,
    [Observation], [Mean], [Range length], [Evaluations],
    [Dart], [$2/3$], [1], [1],
    [Height], [$2/3$], [1], [1],
    [Pair], [$2/3$], [to find], [2])
][The final column counts calls to $g$ per observation. The comparison holds the price of a height evaluation fixed.]

#pagebreak()
== Check one simulated run

A computer simulation of 1,000 independent pairs gave the rounded totals
$ sum A_i approx 668.587109, quad sum A_i^2 approx 452.474802. $
Use both totals to compute a sample variance. The paired mean alone cannot reveal how variable individual pairs were. Decide whether this run illustrates a method, supplies a guarantee, or does both.

#practice[
+ Find the exact range and variance of $A$. Use $A=1/2+U(1-U)$ and integrate the square of the product.
+ With a budget of $2n$ evaluations compare the variance of the mean of $n$ pairs with that of $2n$ independent heights. Derive the correlation between $g(U)$ and $g(1-U)$.
+ Use the normal planning rule to find the required numbers of independent darts, heights, and pairs. Compare evaluation counts.
+ For each method calculate sufficient sample sizes under each finite-sample bound. Which method and bound use the fewest evaluations for the requested guarantee?
+ From the simulated totals find the mean, sample standard deviation, standard error, and studentized discrepancy from $2/3$. Did the realized estimate meet the tolerance? Does the chosen sample size meet either finite-sample criterion?
+ Suppose the next outline has unknown integral and any height in $[0,1]$. Which parts of your guarantee transfer? Give a plan that remains valid if $g(u)=g(1-u)$.
+ Try a different design for the arch. Divide $[0,1]$ into 50 equal intervals. Draw one independent uniform location within each interval and average the 50 heights. Show the mean is correct and prove that this meets the tolerance requirement. Each height varies by at most $2/50$ within its interval. Use the variance bound for a bounded variable. If the bound falls short, calculate the range on each interval separately.
][
+ The product $U(1-U)=1/4-(U-1/2)^2$ ranges from 0 to $1/4$, so $A$ ranges from $1/2$ to $3/4$. The product mean is $1/2-1/3=1/6$. Its second moment is $1/3-2/4+1/5=1/30$. Subtract $1/36$ to obtain variance $1/180$ for the product and for $A$.
+ The paired mean has variance $1/(180n)$ and the height mean $4/(90n)$, eight times as large. Write $v=4/45$ and let $c$ be the covariance of the two heights. Then $1/180=(2v+2c)/4$. This gives $c=-7/90$ and correlation $c/v=-7/8$.
+ Round up $1.96^2 v/(0.01)^2$ for each variance. The counts are 8,537 darts, 3,415 heights, and 214 pairs. These need 8,537, 3,415, and 428 evaluations respectively. The small paired count is an approximation-based plan.
+ Chebyshev requires $n>=v/(0.05(0.01)^2)$, giving 44,445 darts, 17,778 heights, or 1,112 pairs. Hoeffding requires $n>=R^2 ln(40)/(2(0.01)^2)$, giving 18,445 darts, 18,445 heights, or 1,153 pairs. Choose 1,112 pairs using Chebyshev, costing 2,224 evaluations. A bound using the exact small variance has beaten the range-only bound here.
+ The mean is 0.668587. Use $(452.474802-1000(0.668587109)^2)/999$ to obtain sample variance about 0.005472. Taking the root gives $s approx 0.07397$ and dividing by $sqrt(1000)$ gives standard error 0.002339. The discrepancy is about $0.821$ standard errors. The observed error of about 0.00192 is below 0.01. With 1,000 pairs we fall short of both sufficient sample sizes. This successful run illustrates the calculation.
+ Uniform locations still give the correct mean, and independent observations still support Hoeffding with range length at most 1. The small paired range and variance were specific to the arch. If the new shape is symmetric, the two heights in a pair coincide and the second evaluation adds nothing. Use 18,445 independent heights for a range-based guarantee.
+ For interval $I_j$, the expected height is $50 integral_(I_j) g(u) dif u$ by the uniform density there. Averaging these expectations sums the 50 integrals to the whole area. Since $abs(g'(u))<=2$, each range has length at most $2/50$. For a variable $Y$ in an interval of length $R$ and midpoint $m$, we have $"Var"(Y)+(E(Y)-m)^2=E((Y-m)^2)<=R^2/4$. Each variance is therefore at most $1/50^2$. Independence bounds the variance of the average by $50/50^4=1/50^3$. Chebyshev gives failure probability at most $1/(50^3(0.01)^2)=0.08$. To sharpen the bound, subtract endpoint heights on interval $j$. Its range length is $(j^2-(j-1)^2)/50^2=(2j-1)/50^2$. The sum of squared odd numbers $1^2+3^2+dots+99^2$ equals $50(4 dot 50^2-1)/3=166650$. Sum the individual variance bounds and divide by $50^2$ for the average. Chebyshev now gives a failure bound of $166650/(4 dot 50^6 dot 0.01^2) approx 0.0267$. This design is called *stratified sampling*. Its gain here depends on how little the arch varies within each interval.
]
