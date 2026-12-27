#import "../press.typ": *
#show: course.with("fourier-analysis", 18, 23, [How much of a periodic signal can you recover from a handful of measurements?])
#start[You can integrate by parts, use complex numbers, geometric series, vectors and double integrals, and justify limits of uniformly converging series.][You will decompose waves, prove several reconstruction theorems, solve boundary and diffusion problems, and give an error budget for sampled data.]

= One period on a circle

A mark on a spinning wheel returns to its starting position eight times a second. Its height above the center, in units of the radius, starts at zero and increases. Write down the height after time $t$, then after $1/32$ second. What changes if the wheel spins twice as fast?

The angle in radians is $2 pi dot 8t$, so the height is $sin(16 pi t)$. At $1/32$ second the angle is $pi/2$ and the height is one. Doubling the speed gives $sin(32 pi t)$, whose height at the same instant is zero. A single sample can miss the fastest movement entirely.

== Keep the angle separate from time

A function $s$ is periodic with period $T>0$ if $s(t+T)=s(t)$ for every $t$. We can study it on a standard interval by setting
$ x=2 pi t/T, quad f(x)=s(T x/(2 pi)). $
Now $f(x+2 pi)=f(x)$. The points $-pi$ and $pi$ represent the same place. When one-sided limits there differ, the periodically extended function has a jump at the join.

#plate[
  #image("../art/fourier-analysis-phase.svg", width: 96%, alt: "The point z in the first quadrant projects to sine on the vertical axis and cosine on the horizontal axis. The cosine graph leads sine by a quarter turn.")
][As $z=e^(i x)$ runs around the circle, its vertical and horizontal coordinates trace the two basic real waves.]

Put $e^(i x)=cos x+i sin x$, where $i^2=-1$. The addition formulas imply $e^(i x)e^(i y)=e^(i(x+y))$. In particular $e^(-i x)$ is both the complex conjugate and the reciprocal of $e^(i x)$.

#idea[Frequency on a circle][
  Write $e_n (x)=e^(i n x)$ for $n in ZZ$. A positive index counts counterclockwise turns per period. A negative index reverses direction. The index zero gives the constant one. In physical time the signed frequency is $n/T$ cycles per unit time.
]

A finite linear combination $p(x)=sum_(n=-N)^N c_n e_n (x)$ is a trigonometric polynomial of degree at most $N$. Adding opposite rotations gives $cos(n x)=(e_n+e_(-n))/2$ and subtracting them gives $sin(n x)=(e_n-e_(-n))/(2i)$, where the common argument is suppressed.

== Amplitude and phase

#worked[Two real coordinates of one frequency][
  Combine $3 cos x+4 sin x$ into a single shifted cosine. Expanding $R cos(x-phi)$ asks for $R cos phi=3$ and $R sin phi=4$. Hence $R=5$ and $phi=arctan(4/3)$ in the first quadrant. The first peak occurs at $x=phi$.

  In complex notation the same expression is
  $ (3-4i)/2 e^(i x)+(3+4i)/2 e^(-i x). $
  Each coefficient has magnitude $5/2$. The two complex terms are conjugates and their imaginary parts cancel. Their combined real amplitude is five.
]

#worked[A period can be shorter than advertised][
  Consider $f(x)=2+cos(4x)+sin(6x)$. Both oscillating terms repeat after $pi$, so a full $2 pi$ observation contains two copies. If the observation lasts ten seconds, the two frequencies are $4/10$ and $6/10$ cycles per second. Each completes an integer number of turns in five seconds.
]

== Beats

Add two nearby frequencies with equal amplitudes. By the cosine addition formulas,
$ cos(8x)+cos(10x)=2 cos x cos(9x). $
The right side describes a fast wave multiplied by a slow factor. The absolute value cannot exceed $2 abs(cos x)$, which vanishes at $x=pi/2$ and $x=-pi/2$. In the original sum the two contributions then have equal magnitudes and opposite signs.

#plate[
  #image("../art/fourier-analysis-beats.svg", width: 96%, alt: "The oscillations shrink to zero where the two dashed curves cross at minus pi over two and pi over two. The central peak reaches 2.")
][The dashed curves are $2 cos x$ and $-2 cos x$. The rapid oscillations fill out a pattern bounded by those curves.]

The product contains the number nine, although the original sum has frequencies eight and ten. Inferring frequencies by counting close peaks can therefore mislead us.

A graph rarely reveals its component amplitudes as directly as these formulas do. When several peaks overlap, their heights depend on phase. In the next lesson we will isolate one rotating component by multiplying the entire observation by a reverse rotation and averaging.

#practice[
+ A signal with period $0.02$ seconds contains the third harmonic. Find its frequency in cycles per second and its angular frequency in radians per second.
+ Express $2 sin(3x)-cos(3x)$ as a sum of complex exponentials. Check conjugate symmetry.
+ Write $-sqrt(3)cos x+sin x$ as $R cos(x-phi)$ with $R>0$ and $0<=phi<2 pi$.
+ On $[-pi,pi)$ put $f(x)=x^2$ and $g(x)=x$. Which periodic extension is continuous at the join? Which has matching one-sided slopes on the open pieces at the join?
+ Prove that the sum of two rotations $e^(i m x)+e^(i n x)$ with distinct positive integer indices repeats after a shift $T$ only if each term does. Find the shortest period for $m=6,n=10$.
][
+ There are $1/0.02=50$ base periods per second. Three turns per base period means 150 cycles per second and $2 pi dot 150=300 pi$ radians per second.
+ The positive rotation has coefficient $1/i-1/2=-1/2-i$. The negative one has $-1/i-1/2=-1/2+i$. Thus the expression is $(-1/2-i)e^(3i x)+(-1/2+i)e^(-3i x)$ with conjugate coefficients.
+ The amplitude is $sqrt(3+1)=2$. Since $cos phi=-sqrt(3)/2$ and $sin phi=1/2$, take $phi=5 pi/6$. Expanding $2 cos(x-5 pi/6)$ recovers both coefficients.
+ The values for $f$ agree at $pi^2$, but its one-sided slopes are $2 pi$ and $-2 pi$. The function $g$ has a jump from $pi$ to $-pi$. Its slopes on the two open sides both equal one. Neither periodic extension is differentiable at the join.
+ At $x=0$ the sum is two. To regain two, each of the two unit complex numbers at $T$ must have real part one, so both equal one. For indices 6 and 10 we need $6T,10T$ multiples of $2 pi$. Then $2T=2(6T)-10T$ is such a multiple. The smallest positive possibility $T=pi$ works.
]

= Measuring one harmonic

Listen mathematically for the third harmonic in
$ f(x)=4+2 cos(3x)+sin(5x). $
If we simply average, both waves disappear. If we first multiply by $cos(3x)$, one resulting product stays nonnegative. Its mean reveals the amplitude. Why do the other products drop out?

== Orthogonality

We use complex-valued $2 pi$-periodic functions that are piecewise continuous. On a period this means a finite subdivision, continuity on the open pieces and finite one-sided limits. Values at isolated points do not affect our integrals. Integrate complex functions by integrating the real and imaginary parts separately.

#idea[Mean and inner product][
  Set
  $ M(f)=1/(2 pi) integral_(-pi)^pi f(x) dif x, $
  $ lr(⟨f,g⟩)=M(f overline(g)), quad norm(f)_2=sqrt(M(abs(f)^2)). $
  We identify functions that differ at only finitely many points per period when using this norm. The product is linear in the first input and conjugate linear in the second. Orthogonality means the product is zero.
]

The mean can be taken over any full period. Cut the shifted interval at the original endpoint, then move the extra piece back by $2 pi$. This simple observation will let us change variables without repeatedly tracking the cut.

#plate[
  #image("../art/fourier-analysis-product.svg", width: 96%, alt: "Cosine squared has two humps above zero with mean one half. Cosine x times cosine 2x has a deep trough at pi and mean zero.")
][A wave times itself has positive mean. In the second product, the signed areas cancel over a period.]

For nonzero integer $k$, integrating $e^(i k x)$ gives $e^(i k x)/(i k)$. Its endpoint values agree, so $M(e_k)=0$. Also $M(e_0)=1$. Therefore
$ lr(⟨e_n,e_m⟩)=M(e_(n-m))=cases(1 & n=m, 0 & n!=m). $
Such a family of pairwise orthogonal unit vectors is called orthonormal.

== Read off a coefficient

Define the Fourier coefficient at index $n$ by
$ c_n (f)=lr(⟨f,e_n⟩)=1/(2 pi) integral_(-pi)^pi f(x)e^(-i n x) dif x. $
If $f$ is a trigonometric polynomial, linearity and orthogonality leave exactly the coefficient of $e_n$. This proves uniqueness of the finite representation. For a general function the coefficients exist before we know anything about convergence of their series.

#worked[Recover all five nonzero coefficients][
  In the opening example the constant is $c_0=4$. Since $2 cos(3x)=e_3+e_(-3)$, we have $c_3=c_(-3)=1$. Also $c_5=1/(2i)=-i/2$ and $c_(-5)=i/2$. Every other coefficient is zero. Multiplying by $cos(3x)$ and averaging picks up $(c_3+c_(-3))/2=1$. Doubling this gives the real cosine amplitude two.
]

For a real signal $c_(-n)=overline(c_n)$ by conjugating the defining integral. Write $a_n=2M(f(x)cos(n x))$ and $b_n=2M(f(x)sin(n x))$ for $n>=1$. Then $c_n=(a_n-i b_n)/2$ and the pair of rotations gives $a_n cos(n x)+b_n sin(n x)$. The constant is $M(f)$, sometimes written $a_0/2$.

#worked[Measure a delay without redoing the integral][
  Let $g(x)=f(x-h)$. Substitute $u=x-h$ in the coefficient integral and use invariance of the mean over one period. Then
  $ c_n (g)=e^(-i n h)c_n (f). $
  A delay turns the coefficient by $-n h$, preserving its magnitude. For $f=cos x$ and $h=pi/2$, the positive coefficient becomes $-i/2$. This is the coefficient of $sin x$, as expected.
]

#practice[
+ Find all nonzero coefficients of $1-4 sin x+6 cos(2x)$.
+ Compute $M(cos(m x)cos(n x))$ for positive integers $m,n$ using exponentials.
+ Prove that a real even function has real Fourier coefficients. What changes for a real odd function?
+ For integer $k$, if $g(x)=e^(i k x)f(x)$, express $c_n (g)$ using the coefficients of $f$. Where does the constant component move?
+ A signal satisfies $f(x+pi)=-f(x)$ for all $x$. Which coefficients must vanish? Account for the constant as well.
][
+ The mean is one. At positive index one the coefficient is $-4/(2i)=2i$ and its negative partner is $-2i$. Each index $2,-2$ has coefficient three. Orthogonality eliminates all others.
+ Expanding gives four rotations at signed sums and differences with factor $1/4$. If $m!=n$ they all have zero mean. If $m=n$ two become constant, giving mean $1/2$.
+ For even $f$, its product with sine is odd and has zero integral on the symmetric interval. Thus $b_n=0$ and $c_n$ is real. For odd $f$, the cosine product and $f$ itself have zero mean. All coefficients are purely imaginary, with $c_0=0$.
+ The product with the testing rotation is $f(x)e^(-i(n-k)x)$, giving $c_n (g)=c_(n-k)(f)$. In particular the old constant moves to index $k$.
+ The shift by $pi$ multiplies $c_n$ by $e^(i n pi)=(-1)^n$. The given identity multiplies it by $-1$. At even indices these can agree only when the coefficient vanishes. Zero is even, so the mean vanishes too.
]

= Corners, jumps, and coefficient decay

Consider three periodic profiles. One jumps in the middle of a period. Another looks smooth until you join the endpoints. A third has a corner but no jump. Can you recognize these differences from the sizes of the coefficients?

#plate[
  #image("../art/fourier-analysis-patterns.svg", width: 96%, alt: "The square wave jumps at zero and at the join, assigning zero at each jump. The ramp resets to its low end. The V meets continuously at the join.")
][Dashed lines mark jumps. Filled dots show assigned values. The last two profiles have been rescaled vertically. Continue each profile past the right endpoint using the left one.]

For a piecewise continuous function, write $f ∼ sum_(n in ZZ) c_n (f)e_n$ to record its Fourier coefficients. We use this notation without claiming that the partial sums converge back to $f$ at every point.

== Two sources of slow decay

#worked[A unit square wave][
  Let $s(x)=1$ for $0<x<pi$ and $s(x)=-1$ for $-pi<x<0$, with zero at all jumps. Oddness eliminates the cosine coefficients and the mean. For positive $n$,
  $ b_n=2/pi integral_0^pi sin(n x) dif x $
  $ =2/(pi n)(1-(-1)^n). $
  The even indices vanish. At odd indices $b_n=4/(pi n)$. Thus
  $ s(x) ∼ 4/pi (sin x+1/3 sin(3x)+1/5 sin(5x)+dots.c). $
  The surviving coefficients decay as the reciprocal of frequency.
]

For the ramp $f(x)=x$ on $[-pi,pi)$, oddness away from the join again leaves only sine terms. Integration by parts gives
$ b_n=2/pi integral_0^pi x sin(n x) dif x $
$ =2/pi (-frac(pi cos(n pi),n)+frac(sin(n pi),n^2)) $
$ =frac(2(-1)^(n+1),n). $
The entire contribution comes from the boundary term. Extending the ramp periodically creates a jump of size $2 pi$. It persists in the coefficient calculation even when the original graph was drawn without the seam.

== One extra power of decay

#worked[The V-shaped profile][
  Take $v(x)=abs(x)$ on $[-pi,pi]$. This function is even, with mean $pi/2$. The nonconstant cosine coefficients are
  $ a_n=2/pi integral_0^pi x cos(n x) dif x. $
  The boundary term $x sin(n x)/n$ vanishes at both ends. The remaining integral gives
  $ a_n=frac(2,pi n^2)((-1)^n-1). $
  Thus only the odd indices survive and their magnitudes are $4/(pi n^2)$. The series converges absolutely and uniformly because the numerical sum of these bounds converges. We will identify its sum by proving a convergence theorem.
]

The extra power of $n$ has a general explanation. Suppose $f$ is continuous and periodic, with a continuous first derivative on each open piece of a finite partition, extending to finite one-sided values at each end. Call this continuous and piecewise $C^1$. Integrate by parts separately on the pieces. The interior boundary terms cancel by continuity and the outer ones by periodicity. Consequently
$ c_n (f')=i n c_n (f). $
We may assign arbitrary finite values to $f'$ at corners when integrating it. Using $abs(c_n (f'))<=M(abs(f'))$ now gives a bound proportional to $1/abs(n)$ for nonzero $n$. If $f'$ itself is continuous and periodic and piecewise $C^1$, a second application gains another power.

#idea[Inspect the join][
  Each integration by parts needs matching boundary values for the function being differentiated. At an uncanceled jump one must keep the boundary term. A linear function on one period can have derivative one on every open piece and still have nonzero Fourier coefficients of all nonzero indices.
]

#practice[
+ A pulse is one for $abs(x)<a$ and zero elsewhere on $[-pi,pi]$, with $0<a<pi$. Find all its complex coefficients, including the mean.
+ Verify the formula for the square wave's complex coefficients by converting its sine coefficients. Include negative indices.
+ Find the mean and the nonconstant real coefficients of $x^2$ on $[-pi,pi]$, extended periodically. Relate your answer to the ramp.
+ A continuous periodic $f$ has continuous first and second derivatives, with $M(abs(f''))<=12$. Bound $abs(c_20 (f))$. Why does this constrain the high frequencies?
+ For a piecewise $C^1$ function with a jump $J_u=f(u+)-f(u-)$ at each location $u$ in a finite set, derive the corrected expression for $i n c_n (f)$. Count a jump at the join just once.
][
+ The average is $2a/(2 pi)=a/pi$. At nonzero $n$ the sine part cancels by evenness. Integrating cosine over $[-a,a]$ and dividing by $2 pi$ gives $sin(n a)/(pi n)$.
+ Positive odd indices have $c_n=-i b_n/2=-2i/(pi n)$. Conjugating gives the same formula for negative odd $n$ with the signed denominator. Even indices including zero vanish.
+ The mean is $pi^2/3$ and sine coefficients vanish by evenness. For $n>=1$ integrate $2/pi integral_0^pi x^2 cos(n x) dif x$ by parts. The boundary vanishes, leaving $-2/n$ times the ramp's sine coefficient, namely $a_n=4(-1)^n/n^2$.
+ Applying the derivative identity twice gives $abs(c_n (f))<=12/n^2$ for $n!=0$. At 20 this is $12/400=0.03$. A fixed second-derivative budget suppresses large coefficients quadratically as frequency increases.
+ Integrating the ordinary derivative on each open piece gives $c_n (f')=i n c_n (f)-1/(2 pi) sum_u J_u e^(-i n u)$. At $u$ the preceding interval ends with $f(u-)$ and the next starts with $f(u+)$, giving the negative jump. Thus add the jump sum divided by $2 pi$ to $c_n (f')$ to recover $i n c_n (f)$. Periodicity gives the same endpoint calculation at the join.
]

= The best finite approximation

Suppose a device can reproduce a constant and frequencies one through $N$. Which coefficients minimize the mean squared discrepancy from a target $f$? Perhaps altering a low frequency could compensate for a high one that the device cannot reproduce. Orthogonality gives an exact answer.

== Distances between signals

The squared norm $norm(h)_2^2=M(abs(h)^2)$ is the mean square of $h$. Its square root is the root mean square, abbreviated RMS. For a difference $h=f-g$ it measures the typical size of the discrepancy without cancellation of positive and negative errors.

#worked[Why the norm satisfies a triangle inequality][
  If $norm(g)_2>0$ take $lambda=lr(⟨f,g⟩)/norm(g)_2^2$. Then $f-lambda g$ is orthogonal to $g$. Expanding the squared norm using conjugate symmetry,
  $ norm(f)_2^2=norm(f-lambda g)_2^2+abs(lambda)^2 norm(g)_2^2. $
  Dropping the first nonnegative term and substituting gives the Cauchy–Schwarz inequality
  $ abs(lr(⟨f,g⟩))<=norm(f)_2 norm(g)_2. $
  It also holds when $g$ vanishes except at isolated points. In $norm(f+g)_2^2$ the two cross terms sum to at most $2 norm(f)_2 norm(g)_2$. Taking square roots yields $norm(f+g)_2<=norm(f)_2+norm(g)_2$.
]

Let $V_N$ be the space spanned by $e_n$ with $abs(n)<=N$. Form the symmetric partial sum
$ S_N f=sum_(n=-N)^N c_n (f)e_n. $
For each $e_m$ in this list, $lr(⟨f-S_N f,e_m⟩)=c_m (f)-c_m (f)=0$. Linearity and conjugate linearity show the residual is orthogonal to every member of $V_N$.

#plate[
  #image("../art/fourier-analysis-projection.svg", width: 96%, alt: "A right triangle joins f above the plane to its projection S and a different point q in the plane. The segment from f to q is the hypotenuse.")
][The plane represents $V_N$. The point $S=S_N f$ has a perpendicular residual. Moving to any other point $q$ adds a squared distance.]

#idea[Least squares by projection][
  For any $q in V_N$ the decomposition $f-q=(f-S_N f)+(S_N f-q)$ has perpendicular terms. Hence
  $ norm(f-q)_2^2=norm(f-S_N f)_2^2+norm(S_N f-q)_2^2. $
  The unique minimizing polynomial is $S_N f$. Attaining this minimum forces the difference $S_N f-q$ to have zero norm, so every coefficient of that difference vanishes.
]

== How much energy did we capture?

Choosing $q=0$ and expanding the squared norm of the orthonormal sum gives
$ norm(f-S_N f)_2^2=norm(f)_2^2-sum_(n=-N)^N abs(c_n (f))^2. $
All these finite sums are bounded above by $norm(f)_2^2$. They increase with $N$, so their limit is at most the same bound. This is Bessel's inequality. Equality in the limit will require a density argument.

#worked[One harmonic for a square wave][
  The square wave $s$ has mean square one. Its best first-degree fit is $S_1 s=(4/pi) sin x$. This has mean square $(4/pi)^2/2=8/pi^2$, about $0.811$. The remaining RMS error is $sqrt(1-8/pi^2)$, about $0.435$. Changing the sine amplitude to one would keep the fit between $-1$ and one, but would increase squared error by $(4/pi-1)^2/2$.
]

Projection also controls measurement error. Because $S_N$ is linear, $norm(S_N f-S_N g)_2<=norm(f-g)_2$ by the same energy identity. This says that projection cannot amplify an RMS perturbation. A narrow, high peak can have very small RMS, so a pointwise guarantee requires a different estimate.

#worked[An error hidden in a short arc][
  A pulse of height ten occupies one ten-thousandth of the period. The mean square equals $10^2/10000=0.01$, so the RMS is only $0.1$. Replacing the pulse by zero changes individual points by as much as ten. Shrinking its width further drives RMS error to zero while that largest discrepancy stays fixed.
]

#practice[
+ For $f=3+2 cos x-4 sin(5x)$ find $S_2 f$, the total mean square, and the RMS approximation error.
+ Choose a real constant $c$ minimizing $M((abs(x)-c)^2)$ on $[-pi,pi]$. Calculate the minimum.
+ If $p in V_N$ differs from $S_N f$ by coefficient errors $d_n$, derive an exact formula for the increase in mean squared discrepancy.
+ Prove that $c_n (f)->0$ as $abs(n)->infinity$ from Bessel's inequality. Does the argument require differentiability?
+ Bound $abs(p(x))$ by a constant times $norm(p)_2$ for $p in V_N$ using Cauchy–Schwarz on its coefficients. Find the smallest possible constant by exhibiting a polynomial and point where equality holds.
][
+ The allowed modes give $S_2 f=3+2 cos x$. Orthogonality gives total mean square $9+4/2+16/2=19$. Only the last term is lost, with RMS $sqrt(8)=2sqrt(2)$.
+ Constant projection gives $c=M(abs(x))=pi/2$. The minimum mean square is $M(x^2)-c^2=pi^2/3-pi^2/4=pi^2/12$.
+ The increase is $norm(p-S_N f)_2^2$ by the projection identity. Orthogonality makes it exactly $sum_(n=-N)^N abs(d_n)^2$, regardless of their phases.
+ The sum of the squared magnitudes is finite. If infinitely many were at least $epsilon^2>0$, the finite partial sums would exceed any bound. Thus the coefficients tend to zero. The proof uses only finite mean square and orthogonality.
+ At a fixed $x$, $abs(p(x))<=sum abs(c_n (p))<=sqrt(2N+1)(sum abs(c_n (p))^2)^(1/2)$ by the finite vector inequality. The last root is $norm(p)_2$. Set all coefficients equal to one and take $x=0$. Then $p(0)=2N+1$ and $norm(p)_2=sqrt(2N+1)$, attaining the constant.
]

= Sliding averages and convolution

Suppose a sensor records the average over a short arc of a rotating wheel. If a bright stripe fits inside the arc, its measured brightness is diluted. If a pattern completes a whole cycle in the arc, the oscillation disappears altogether. Can we predict the response to every harmonic in one calculation?

== A moving window

For $0<h<pi$ define the local average
$ A_h f(x)=1/(2h) integral_(-h)^h f(x-t) dif t. $
If $f$ is a pulse of height one on $[-a,a]$, the output is the length of overlap of the pulse and $[x-h,x+h]$, divided by $2h$. The calculation uses periodic copies when the window crosses the join.

#plate[
  #image("../art/fourier-analysis-moving.svg", width: 96%, alt: "A rectangular pulse becomes a trapezoid. The window from x minus h to x plus h crosses the right edge of the original pulse.")
][Where the window partly overlaps the pulse, the average decreases linearly. The dot gives the fraction of the highlighted window occupied by the pulse.]

Write $K_h (t)=pi/h$ on $[-h,h]$ and zero elsewhere on the period. The mean of $K_h$ is one. We have $A_h f(x)=M_t (f(x-t)K_h (t))$, where the subscript on $M$ names the integration variable.

#idea[Periodic convolution][
  For periodic piecewise continuous functions define
  $ (f∗g)(x)=1/(2 pi) integral_(-pi)^pi f(x-t)g(t) dif t. $
  The function $g$ is often called the kernel. Substituting $u=x-t$ and using invariance of a full-period integral shows $f∗g=g∗f$. A nonnegative kernel of mean one forms a weighted average.
]

== A product at each frequency

#worked[The convolution identity][
  Take the coefficient of index $n$ in $f∗g$. Interchange the two integrations. In the inner integral put $u=x-t$. This gives
  $ M_x (f(x-t)e^(-i n x))=e^(-i n t)c_n (f). $
  Multiplying by $g(t)$ and averaging in $t$ yields
  $ c_n (f∗g)=c_n (f)c_n (g). $
  Here interchanging integrals is valid for a bounded integrand on a rectangle that is continuous away from finitely many straight line segments. The segments come from jumps in $t$ or $x-t$. They can be covered by narrow strips of arbitrarily small area. Outside them ordinary rectangular sums converge by uniform continuity, so either order gives the same double integral.
]

In particular $e_n∗g=c_n (g)e_n$ directly from the definition. Convolution sends a single frequency to itself times one number. Its magnitude controls amplification and its argument gives a phase shift when the number is nonzero.

#worked[Which stripes disappear?][
  For $n!=0$, integrate the box kernel against $e^(-i n t)$ to get
  $ c_n (K_h)=frac(sin(n h),n h). $
  The constant has multiplier one. Take $h=pi/4$, giving a window one quarter of a period wide. Indices $4,8,12,dots.c$ and their negatives vanish. Index two has multiplier $2/pi$. Index six has multiplier $-2/(3 pi)$, so that component changes sign as well as shrinking.
]

== Two errors from the same instrument

#worked[Control the blur in the original variable][
  Suppose the input satisfies $abs(f(x)-f(y))<=L abs(x-y)$ for all $x,y$ on its periodic extension. Subtract $f(x)$ from the local average by moving the constant inside. We find
  $ abs(A_h f(x)-f(x))<=1/(2h) integral_(-h)^h L abs(t) dif t=L h/2. $
  To limit this discrepancy to $0.03$ when $L=2$, a half-width $h<=0.03$ radians suffices. At a jump there is no such Lipschitz constant. Centering a symmetric window on a step gives the average of the two adjacent heights, no matter how short the window is.
]

What if we measure first and try to undo the blur afterward? A zero multiplier loses information. With $h=pi/4$, adding any multiple of $cos(4x)$ leaves every output value unchanged. Even a small nonzero multiplier makes reversal sensitive. Dividing by $0.01$ multiplies errors in the measured coefficient by 100.

#practice[
+ Find $A_(pi/2) f$ for $f=2+cos x+sin(2x)-3 cos(3x)$.
+ Show $M(f∗g)=M(f)M(g)$. What condition preserves the mean of every input?
+ For $p(x)=sum_(n=-N)^N d_n e_n (x)$ show directly that $(f∗p)(x)=sum_(n=-N)^N d_n c_n (f)e_n (x)$.
+ Prove $norm(f∗g)_infinity<=norm(f)_infinity M(abs(g))$, where $norm(f)_infinity=sup_x abs(f(x))$. Why does a nonnegative averaging kernel preserve a real input's range bounds?
+ Find the kernel obtained by applying $A_h$ twice, for $0<h<pi/2$. Sketch its shape and calculate its harmonic multipliers in two ways if possible.
][
+ The multipliers are $1,2/pi,0,-2/(3 pi)$ at indices $0,1,2,3$ and the same at opposite indices. The resulting function is $2+(2/pi)cos x+(2/pi)cos(3x)$.
+ Apply the product identity at zero. The mean is unchanged for every input exactly when $M(g)=1$, as testing the constant one already shows.
+ Use commutativity to put $p(x-t)$ in the integral. Expand the finite sum and factor out each $e_n (x)$, leaving $M_t (f(t)e^(-i n t))=c_n (f)$.
+ At fixed $x$ bound the magnitude inside the mean by $norm(f)_infinity abs(g(t))$ and take the supremum. If $a<=f<=b$ and $g>=0$, integrating $a g<=f(x-t)g(t)<=b g$ gives the same bounds when $M(g)=1$.
+ The kernel is $K_h∗K_h$, by substituting the two averages and changing the inner variable to the total shift. The two windows overlap by $2h-abs(x)$ for $abs(x)<=2h$ and zero otherwise on $[-pi,pi]$. The triangle has height factor $pi/(2h^2)$ multiplying this overlap. Its multiplier is the square of $sin(n h)/(n h)$, with value one at zero. Directly integrating the even triangle against cosine gives $(1-cos(2n h))/(2n^2 h^2)$ for $n!=0$, the same value.
]

= Where ordinary sums converge

A Fourier partial sum is a single convolution. Its kernel has negative lobes that cancel contributions from distant parts of the graph. To prove convergence we must account for those cancellations, especially where the function jumps.

== The Dirichlet kernel

Set $D_N (t)=sum_(n=-N)^N e^(i n t)$. The finite convolution formula gives $S_N f=f∗D_N$. The kernel is real and even because opposite rotations pair to give twice a cosine. The mean is one. For $t$ away from multiples of $2 pi$, sum the geometric progression to obtain
$ D_N (t)=e^(-i N t) frac(1-e^(i(2N+1)t),1-e^(i t)) $
$ =frac(sin((N+1/2)t),sin(t/2)). $
At zero use the original sum to get $2N+1$.

#plate[
  #image("../art/fourier-analysis-dirichlet.svg", width: 96%, alt: "Both curves are symmetric about zero. The central lobe for N equal to 5 peaks at 11, compared with 5 for N equal to 2.")
][Two Dirichlet kernels on one period. Their signed means agree, although the central peak grows and the side lobes change sign.]

The factor $sin((N+1/2)t)$ oscillates more and more rapidly. Away from zero the denominator causes no difficulty. At zero we will subtract the proposed limit before applying cancellation.

#worked[An elementary oscillation lemma][
  Let $H$ be piecewise continuous on $[a,b]$. Then
  $ integral_a^b H(t)sin(lambda t) dif t ->0 $
  as $lambda->infinity$. First take $H$ constant on each of finitely many intervals. On any one interval the integral of sine has absolute value at most $2/lambda$ by its antiderivative. The finite weighted sum therefore tends to zero.

  For general $H$, extend each continuous piece by its one-sided endpoint limits. Uniform continuity on those closed intervals gives a step function $B$ with $integral_a^b abs(H-B) dif t<epsilon/2$. The integral error against any sine is below $epsilon/2$. Now choose $lambda$ large enough for the step integral to be below $epsilon/2$. The same proof works for cosine or complex exponentials.
]

== A pointwise convergence theorem

Suppose $f$ is periodic and piecewise $C^1$, allowing jumps. On each open piece both $f$ and its derivative extend to finite one-sided endpoint limits. Fix $x$ and denote the one-sided values by $L_-=f(x-)$ and $L_+=f(x+)$. Evenness allows us to pair the positive and negative shifts in the same integral.
$ S_N f(x)=1/(2 pi) integral_0^pi (f(x-t)+f(x+t))D_N (t) dif t. $
Since $integral_0^pi D_N (t) dif t=pi$, subtracting $(L_-+L_+)/2$ leaves the integral of
$ H(t)sin((N+1/2)t)/(2 pi), $
where
$ H(t)=frac(f(x-t)-L_-+f(x+t)-L_+,sin(t/2)). $
The numerator divided by $t$ tends to $-f'(x-)+f'(x+)$ by one-sided differentiation of the continuous extensions. Also $sin(t/2)/t->1/2$. Hence $H$ has a finite right limit at zero and is otherwise piecewise continuous. The oscillation lemma proves
$ S_N f(x)->frac(f(x-)+f(x+),2). $

#worked[Two evaluations at a point][
  For the ramp $x$ on $[-pi,pi)$ the limit at $pi$ is the midpoint of $pi$ and $-pi$, namely zero. Every sine term already vanishes there. For the continuous V shape we may substitute zero into its cosine series. This gives
  $ 0=pi/2-4/pi sum_(j=0)^infinity 1/(2j+1)^2, $
  so the sum of the odd reciprocal squares is $pi^2/8$.
]

#practice[
+ Write $D_2$ using only real cosines. Compute its mean and its value at $pi$.
+ Let a periodic function equal three for $-pi<x<0$ and one for $0<x<pi$. What are the Fourier limits at $-pi/2,0,pi/2,pi$? Does setting $f(0)=100$ change them?
+ Use the square wave at $pi/2$ to evaluate $1-1/3+1/5-1/7+dots.c$
+ Let $f$ be piecewise continuous and vanish on a whole neighborhood of $x$. Prove $S_N f(x)->0$ without any differentiability elsewhere.
+ Apply the theorem to the periodic extension of $x^2$ at $x=pi$ to evaluate $sum_(n=1)^infinity 1/n^2$. Cross-check using the sum over odd indices.
][
+ Pairing positive and negative indices gives $1+2 cos t+2 cos(2t)$. Only the constant contributes to the mean, giving one. At $pi$ the value is $1-2+2=1$.
+ The interior values are three and one. At both jumps the limit is $(3+1)/2=2$. In the requested order these are $3,2,1,2$. An isolated reassignment changes none of the integrals.
+ At $pi/2$ the square wave is continuous with value one. The odd sines there alternate $1,-1,1,-1,dots.c$ Dividing the equality by $4/pi$ gives $pi/4$.
+ In the paired integral take $L_-=L_+=0$. The quotient $H$ vanishes near zero and is piecewise continuous away from it. The oscillation lemma yields the desired limit without controlling derivatives.
+ The cosine coefficients are $4(-1)^n/n^2$ and the mean is $pi^2/3$. At $pi$ the cosines cancel the signs. Thus $pi^2=pi^2/3+4 sum 1/n^2$, giving $pi^2/6$. The even indices contribute one quarter of the total, leaving $3/4$ of it or $pi^2/8$ on odd indices.
]

= The first peak after a jump

A square wave has height one just to the right of zero. Its Fourier approximation with one nonzero sine term has peak $4/pi$, well above one. Does the excess vanish as we add more terms? Tracking the location of the first peak gives a sharper question than evaluating the approximants at a fixed point.

== Differentiate a finite sum

Write the partial sum containing $m$ odd frequencies as
$ Q_m (x)=4/pi sum_(k=0)^(m-1) frac(sin((2k+1)x),2k+1). $
For a fixed $x$ between zero and $pi$, the convergence theorem gives $Q_m (x)->1$. At zero the value is always zero. The graph below looks at an entire neighborhood of the jump.

#plate[
  #image("../art/fourier-analysis-overshoot.svg", width: 96%, alt: "Starting at zero, both approximations overshoot one by similar amounts. The nine-term curve reaches its first peak three times as soon.")
][The first positive maxima occur at $pi/6$ for three terms and $pi/18$ for nine terms. The horizontal guide is the true value one.]

#worked[Locate the first maximum exactly][
  Differentiation cancels the odd denominators. Use
  $ 2 sin x cos((2k+1)x)=sin((2k+2)x)-sin(2k x). $
  Summing telescopes. For $0<x<pi$ we obtain
  $ Q'_m (x)=2/pi frac(sin(2m x),sin x). $
  The denominator is positive there. The numerator first changes from positive to negative at $x_m=pi/(2m)$. This is the first peak, moving toward the jump as $m$ grows.
]

== Magnify the narrowing region

Since $Q_m (0)=0$, integrate its derivative from zero to $u/(2m)$ and set $v=2m x$. For fixed $u>0$ and $m$ large enough that $u<2m pi$,
$ Q_m (u/(2m))=2/pi integral_0^u frac(sin v,v) frac(v/(2m),sin(v/(2m))) dif v. $
Both ratios have removable values one at zero. The second tends uniformly to one on $[0,u]$ because all its inputs $v/(2m)$ approach zero uniformly and the extended ratio is continuous there. The first is bounded in magnitude by one. We may therefore pass to the limit under the integral.

#idea[A profile near the jump][
  At a distance $u/(2m)$ to the right, the limiting height is
  $ G(u)=2/pi integral_0^u frac(sin v,v) dif v. $
  In particular the first peak approaches $G(pi)$, about $1.179$. Its excess of about $0.179$ is nearly nine percent of the full jump of size two. This persistent overshoot is the Gibbs phenomenon.
]

#worked[Verify that the excess is positive][
  Integrate the sine power series divided by $v$ term by term. Factor out $pi$ after setting $u=pi$. This gives
  $ G(pi)=2 sum_(k=0)^infinity frac((-1)^k pi^(2k),(2k+1)(2k+1)!). $
  The ratio of consecutive magnitudes is $pi^2 (2k+1)/((2k+3)^2 (2k+2))$. It is below one at zero, and for $k>=1$ is below $10/(2k+3)^2$. These factorial bounds also justify uniform convergence before integration. The first four terms give a lower bound
  $ 2(1-pi^2/18+pi^4/600-pi^6/35280)>1. $
  For the last inequality use $9<pi^2<10$. Six and seven terms give approximately $1.17896$ and $1.17898$.
]

Pointwise convergence fixes $x$ before increasing $m$. Following $x_m$ changes the point at each step. The peak height and the pointwise convergence theorem are fully compatible. For an approximation that stays within the input's range, we will next average several partial sums.

The part of the graph between zero and its first peak has width $pi/(2m)$. On that region $Q_m$ increases from zero to a bounded sequence of peak heights. Its contribution to the integral of the squared error is therefore at most a constant times $1/m$. In particular a persistent peak at a moving point need not carry persistent mean square error.

#practice[
+ Locate the first positive local minimum after the first peak of $Q_m$ for $m>=2$. How far apart are these extrema?
+ Explain why $Q_m$ cannot converge uniformly to one on $(0,pi)$ using only its continuity at zero.
+ Replace the square wave's two levels by $-2$ and 4, keeping the upper level on $(0,pi)$. What height do the first peaks approach?
+ Prove that $G$ is strictly decreasing on $(pi,2 pi)$. Why is this consistent with the minimum location from the first problem?
+ Show that $Q_m$ converges uniformly to one on $[delta,pi-delta]$ for each $0<delta<pi/2$. Use summation by parts and a bound for consecutive sums of odd rotations.
][
+ The derivative changes from negative to positive when $2m x=2 pi$, giving $x=pi/m$. Subtracting $pi/(2m)$ gives distance $pi/(2m)$.
+ For each fixed $m$, $Q_m (x)->0$ as $x$ decreases to zero. Thus the supremum of $abs(Q_m (x)-1)$ over the open interval is at least one for every $m$. It cannot tend to zero.
+ The new function is one plus three times the old wave away from the jumps. Its partial sums are $1+3Q_m$, whose first peaks approach $1+3G(pi)$, about $4.537$.
+ Differentiating the defining integral gives $G'(u)=(2/pi)sin(u)/u<0$ there. The rescaled minimum $2m(pi/m)=2 pi$ occurs at the other end of this decreasing interval.
+ The partial sum from $k=m$ through $j$ of $e^(i(2k+1)x)$ is a geometric sum of magnitude at most $2/abs(1-e^(2i x))=1/abs(sin x)<=1/(sin delta)$. The same bound holds for imaginary parts. Write those sines as differences of partial sums starting at $m$. With weights $w_k=1/(2k+1)$, the finite weighted sum through $j$ is bounded by $(w_j+sum_(k=m)^(j-1)(w_k-w_(k+1)))/(sin delta)=w_m/(sin delta)$. Let $j$ tend to infinity and multiply by $4/pi$. This bound for $abs(1-Q_m (x))$ is independent of $x$ in the stated interval and tends to zero.
]

= Averaging the partial sums

Each Fourier sum reproduces a chosen range of frequencies perfectly, then cuts off all higher ones. Instead take the average of many cutoffs. A low frequency appears in most of the sums, a high one in very few. The surprising gain is a kernel that never becomes negative.

== Count the appearances

For integer $m>=1$ set
$ sigma_m f=1/m sum_(j=0)^(m-1) S_j f. $
This is the Fejér mean. When $abs(n)<m$, the index $n$ appears in exactly $m-abs(n)$ sums. Hence
$ sigma_m f=sum_(abs(n)<m) (1-abs(n)/m)c_n (f)e_n=f∗F_m $
with kernel $F_m (t)=1/m sum_(j=0)^(m-1)D_j (t)$.

#worked[Turn the weights into a square][
  Multiply $sum_(k=0)^(m-1) e^(i k t)$ by its conjugate. The coefficient of $e^(i n t)$ counts pairs $k,l$ in the index range with $k-l=n$. There are $m-abs(n)$ for $abs(n)<m$ and none otherwise. Dividing by $m$ gives
  $ F_m (t)=1/m abs(sum_(k=0)^(m-1) e^(i k t))^2 $
  $ =1/m (frac(sin(m t/2),sin(t/2)))^2 $
  away from multiples of $2 pi$. At zero the first form gives $m$. Thus $F_m>=0$, and its constant coefficient shows $M(F_m)=1$.
]

#plate[
  #image("../art/fourier-analysis-fejer.svg", width: 96%, alt: "Two nonnegative curves centered at zero reach heights 3 and 9. The taller has a narrower central lobe, with more zeros on either side.")
][The Fejér kernels for averages of three and nine partial sums. The weight outside a fixed neighborhood of zero shrinks as the center grows.]

== An approximate identity

Fix $0<delta<pi$. On $delta<=abs(t)<=pi$ we have
$ 0<=F_m (t)<=frac(1,m sin^2(delta/2)). $
In particular the normalized integral over this region tends to zero. A family of nonnegative kernels of mean one whose mass concentrates near zero in this way is called an approximate identity.

#worked[Fejér's uniform convergence theorem][
  Let $f$ be continuous and periodic. Then $sigma_m f->f$ uniformly. To prove this, subtract $f(x)$ by inserting the mean-one kernel. This gives
  $ sigma_m f(x)-f(x)=M_t ((f(x-t)-f(x))F_m (t)). $
  Given $epsilon>0$, periodicity and uniform continuity give $delta$ such that $abs(f(x-t)-f(x))<epsilon/2$ whenever $abs(t)<delta$, for every $x$. This part of the mean contributes at most $epsilon/2$ by nonnegativity.

  On the remaining part the difference is bounded by $2 norm(f)_infinity$. Its contribution is at most
  $ frac(2 norm(f)_infinity,m sin^2(delta/2)). $
  Choose $m$ sufficiently large to put this below $epsilon/2$. The same choice works for every $x$.
]

The argument used only positivity, normalization and concentration. It therefore proves uniform convergence for every such approximate identity. It also gives an explicit route from continuous functions to trigonometric polynomials.

#idea[Uniqueness for continuous signals][
  Two continuous periodic functions with identical coefficients have identical Fejér means. The uniform limit is unique, so the functions agree everywhere. At an isolated point changing a discontinuous function's value can still leave all coefficients unchanged.
]

For a real input between $a$ and $b$, every Fejér mean stays between those levels. This eliminates the square wave overshoot, at the cost of slightly attenuating even the lowest nonconstant modes. The ordinary partial sums and their averages answer different approximation questions.

#practice[
+ Write $F_3$ as a sum of a constant and real cosines. Verify its value at zero.
+ Find $sigma_4 f$ when $f=2+4 cos x-3 sin(2x)+cos(4x)$. Compare with $S_3 f$.
+ Suppose $S_j f(x)->L$ at a fixed point. Show $sigma_m f(x)->L$ directly by splitting the average into an initial part and a tail.
+ Let $f$ be continuous and $c_n (f)=0$ for $abs(n)>N$. Prove that $f$ is a trigonometric polynomial.
+ Suppose $abs(f(x)-f(y))<=L abs(x-y)$ and $norm(f)_infinity<=B$. Derive a uniform error bound depending on $delta$. Use $sin(delta/2)>=delta/pi$ and choose $delta=m^(-1/3)$ to give a rate.
][
+ The positive weights are $2/3$ and $1/3$ at indices one and two, and the negative partners agree. Therefore $F_3 (t)=1+(4/3)cos t+(2/3)cos(2t)$. At zero this is three.
+ Multiplying by the weights $1,3/4,1/2,0$ gives $2+3 cos x-(3/2)sin(2x)$. In $S_3 f$ the surviving coefficients are unchanged, giving $2+4 cos x-3 sin(2x)$.
+ Choose $J$ so $abs(S_j f(x)-L)<epsilon/2$ for $j>=J$. The tail in the average contributes at most $epsilon/2$. The first $J$ absolute errors have fixed sum, which divided by $m$ is eventually below $epsilon/2$.
+ The polynomial $S_N f$ has exactly the given coefficients at all indices by orthogonality and the vanishing assumption. Both it and $f$ are continuous, so uniqueness from Fejér means gives equality.
+ On the inner arc use $L delta$, and on the outer arc use $2B/(m sin^2(delta/2))$. Their sum bounds the error. Concavity of sine on $[0,pi/2]$ gives the stated chord inequality, so the bound is at most $L delta+2B pi^2/(m delta^2)$. The indicated choice makes it $(L+2B pi^2)m^(-1/3)$.
]

= Parseval's energy identity

Bessel's inequality allows some energy to remain unaccounted for even after every coefficient has been measured. Could a nonzero signal be invisible to the entire family of harmonics? The approximation theorem for continuous signals lets us close the gap, even in the presence of jumps.

== Approximate in stages

The ordinary sum $S_N f$ is best among all degree-$N$ trigonometric polynomials for RMS error. For continuous $f$, compare it with $sigma_(N+1) f$, which belongs to that space. We get
$ norm(f-S_N f)_2<=norm(f-sigma_(N+1) f)_2 $
$ <=norm(f-sigma_(N+1) f)_infinity -> 0. $
Thus the ordinary sums converge in mean square. We have not needed uniform convergence of the ordinary sums themselves.

#worked[Bridge the jumps][
  Suppose $f$ is piecewise continuous with $abs(f)<=B$. Cover its finitely many discontinuities, including any at the join, by disjoint short arcs of total length below $eta$. On each arc replace $f$ by the straight connection between its endpoint values. Elsewhere keep $f$ unchanged. The resulting periodic function $g$ is continuous with $abs(g)<=B$, because line segments between points in a disk stay in that disk.

  The error is at most $2B$ and is supported on those arcs, so
  $ norm(f-g)_2<=2B sqrt(eta/(2 pi)). $
  Given $epsilon>0$, first make this less than $epsilon/2$. Then choose a trigonometric polynomial $p$ with $norm(g-p)_infinity<epsilon/2$ by Fejér's theorem. The triangle inequality gives $norm(f-p)_2<epsilon$. Whenever $N$ is at least the degree of $p$, projection gives $norm(f-S_N f)_2<epsilon$.
]

#idea[Parseval's identity][
  For a piecewise continuous periodic function, taking limits in the energy identity for projections yields
  $ M(abs(f)^2)=sum_(n in ZZ) abs(c_n (f))^2. $
  For a real signal this becomes
  $ M(f^2)=M(f)^2+1/2 sum_(n=1)^infinity (a_n^2+b_n^2). $
  The factor one half comes from the two opposite complex coefficients of each real wave.
]

#plate[
  #image("../art/fourier-analysis-energy.svg", width: 95%, alt: "The bars show retained energy of 81.1, 90.1, 93.3 and 95.0 percent at cutoffs 1, 3, 5 and 7 respectively.")
][The square wave has unit mean square. Each new odd harmonic adds $8/(pi^2 n^2)$ of that energy. The omitted fraction shrinks to zero.]

== Read an error from the tail

For any $N$, subtraction of the first modes gives
$ norm(f-S_N f)_2^2=sum_(abs(n)>N) abs(c_n (f))^2. $
This is useful even when computing the partial sum itself would take many operations.

#worked[How many ramp harmonics?][
  The ramp has real sine coefficients $2(-1)^(n+1)/n$. Thus
  $ norm(f-S_N f)_2^2=2 sum_(n>N) 1/n^2<=2/N $
  for $N>=1$ by integral comparison. To guarantee RMS error at most $0.05$, take $N>=800$. The jump at the seam makes high accuracy expensive. Squaring the bound on the requested accuracy is essential since the tail above is energy.
]

Parseval also implies an identity for pairs. Take $lr(⟨S_N f,g⟩)=sum_(n=-N)^N c_n (f)overline(c_n (g))$. The left side tends to $lr(⟨f,g⟩)$ because the error has magnitude at most $norm(f-S_N f)_2 norm(g)_2$. The right side converges absolutely by Cauchy–Schwarz on the coefficient sequences.

#worked[Compare a wave with a shifted copy][
  For $f(x)=2 cos x+sin(3x)$ the mean product $M_x (f(x+h)f(x))$ measures overlap after a shift $h$. The shift multiplies each coefficient by $e^(i n h)$. The squared magnitudes for $n=1,-1$ are one each, and for $n=3,-3$ they are $1/4$ each. Pairing opposite rotations gives $2 cos h+(1/2)cos(3h)$. At zero shift this is the mean square $5/2$, and at $pi$ the product average is its negative.
]

#practice[
+ Use the ramp and Parseval to recover $sum_(n=1)^infinity 1/n^2$.
+ Apply the identity to $x^2$ on $[-pi,pi]$ to obtain $sum_(n=1)^infinity 1/n^4$.
+ Suppose $abs(c_n (f))<=C/abs(n)^2$ for $n!=0$. Give an RMS error bound in terms of $C$ and $N>=1$.
+ If $f$ has mean zero, is continuous and piecewise $C^1$, prove $norm(f)_2<=norm(f')_2$. Characterize equality for real-valued functions.
+ Define $R(h)=M_x (f(x+h)overline(f(x)))$. Express $R$ as an absolutely convergent series. Explain why a time shift of $f$ leaves $R$ unchanged.
][
+ The mean square is $pi^2/3$. Using the sine coefficients gives $pi^2/3=(1/2)sum 4/n^2$, hence the sum is $pi^2/6$.
+ Here $M(x^4)=pi^4/5$, the mean of $x^2$ is $pi^2/3$, and $a_n=4(-1)^n/n^2$. Thus $pi^4/5=pi^4/9+8 sum 1/n^4$. Subtract and divide by eight to obtain $pi^4/90$.
+ The squared tail is at most $2 C^2 sum_(n>N) n^(-4)<=2 C^2 integral_N^infinity t^(-4) dif t=2C^2/(3N^3)$. Taking roots gives $C sqrt(2/3) N^(-3/2)$.
+ Integration by parts and Parseval give $norm(f')_2^2=sum n^2 abs(c_n (f))^2$. The constant coefficient of $f$ vanishes and $n^2>=1$ on all remaining indices. Equality requires all coefficients with $abs(n)>1$ to vanish. Continuity and uniqueness then give $f=a cos x+b sin x$, including zero. Each such function attains equality.
+ The translate has coefficients $e^(i n h)c_n (f)$. The pair identity gives $R(h)=sum_(n in ZZ) abs(c_n (f))^2 e^(i n h)$, absolutely convergent by Parseval. A shift changes only phases of $c_n$, leaving every squared magnitude unchanged.
]

= Boundary values on a disk

Suppose a thin circular plate has a prescribed temperature $f(theta)$ around its rim. In the steady model without sources the interior function $u$ must satisfy Laplace's equation
$ Delta u=u_(x x)+u_(y y)=0. $
A twice continuously differentiable function satisfying this equation is harmonic. We will construct the unique harmonic function on the open unit disk continuous up to a given continuous real boundary profile.

== Continue one mode inward

Write $z=x+i y=r e^(i theta)$. On the unit circle $e^(i n theta)=z^n$ for $n>=0$. In the disk the same polynomial is $r^n e^(i n theta)$. Its second $x$ derivative and second $y$ derivative cancel, since differentiating in $y$ twice introduces $i^2=-1$. Negative frequencies arise by conjugation. Thus the extension of $e_n$ is $r^abs(n) e^(i n theta)$, with the constant mode understood as one.

#plate[
  #image("../art/fourier-analysis-disk.svg", width: 96%, alt: "A radius points to the boundary value at angle theta. The graph of r to the fourth stays below the line of slope one for every interior radius above zero.")
][At radius $r$ the fourth harmonic retains only $r^4$ of its boundary amplitude. Near the center high frequencies become difficult to detect.]

This suggests the series
$ u(r,theta)=sum_(n in ZZ) c_n (f)r^abs(n) e^(i n theta). $
On any disk $r<=rho<1$, absolute convergence is uniform since $abs(c_n)<=norm(f)_infinity$. Second Cartesian derivatives of the degree-$k$ monomials, $k>=2$, are bounded by $k(k-1)rho^(k-2)$. These bounds form a summable sequence by the ratio test. The corresponding first derivatives are bounded by $k rho^(k-1)$. Termwise differentiation on smaller disks therefore proves harmonicity even at the center.

== The Poisson kernel

#worked[Fit the boundary without assuming ordinary convergence][
  For $0<=r<1$ sum both geometric series in
  $ P_r (t)=1+sum_(k=1)^infinity r^k (e^(i k t)+e^(-i k t)). $
  Putting their fractions over a common denominator gives
  $ P_r (t)=frac(1-r^2,1-2r cos t+r^2). $
  The denominator is $abs(1-r e^(i t))^2$, so $P_r$ is positive. Its mean is one by uniform convergence and orthogonality. Integrating the series against $f(theta-t)$ yields $u(r,theta)=(f∗P_r)(theta)$.

  On $delta<=abs(t)<=pi$ with $r>=1/2$, the denominator is $(1-r)^2+2r(1-cos t)>=1-cos delta$. Thus the kernel tends uniformly to zero there as $r$ tends to one. It is an approximate identity. Consequently $u(r,theta)->f(theta)$ uniformly in $theta$ as $r$ increases to one.
]

Uniform radial convergence and continuity of $f$ give continuity for any approach to the rim. The value at $z=0$ is the boundary average $c_0$. Throughout the disk, $u$ stays between the smallest and largest boundary values by positivity of the kernel.

#worked[Why another solution cannot differ][
  Let $w$ be the difference of two real solutions. It is continuous on the closed disk, harmonic inside and zero on the rim. For $epsilon>0$, set $v=w+epsilon(x^2+y^2)$. Since $Delta v=4 epsilon>0$, its maximum cannot occur inside. At an interior maximum both second coordinate derivatives would be nonpositive.

  A maximum exists by compactness. On the rim $v=epsilon$, so $w<=epsilon$ everywhere. Let $epsilon$ decrease to zero, then repeat for $-w$. We obtain $w=0$.
]

For boundary data $f(theta)=3+2 cos theta-sin(2 theta)$ the solution is $3+2x-2x y$ because $r^2 sin(2 theta)=2x y$. This direct formula also checks the Laplacian calculation.

== Finite information in the interior

#worked[Use only the first few boundary coefficients][
  Suppose $abs(f)<=8$ and only the indices $abs(n)<=N$ are available. For $r<=1/2$ we can bound the discarded part without knowing how smooth the boundary values are. The bound $abs(c_n)<=8$ gives
  $ abs(u(r,theta)-sum_(abs(n)<=N) c_n r^abs(n) e^(i n theta)) $
  $ <=16 sum_(k=N+1)^infinity 2^(-k)=16 dot 2^(-N). $
  At $N=11$ this is $1/128<0.01$ throughout the disk of radius $1/2$. Near the rim the powers decay more slowly. At $r=1$ this geometric estimate is unavailable, even though continuity still gives the correct limiting values.
]

#practice[
+ Extend $f(theta)=5-3 cos(2 theta)+sin(3 theta)$ harmonically to the disk. Find the values at the center and at $(1/2,0)$.
+ Compute $P_r (0)$ and $P_r (pi)$. Explain what they show as $r$ increases to one.
+ Show $P_r∗P_s=P_(r s)$ for $0<=r,s<1$ using Fourier coefficients.
+ Boundary data are uncertain by at most $0.02$ at every angle. Bound the resulting error at any interior point. Can the same estimate hold with a smaller constant for all such data?
+ Suppose $f$ has mean zero. Bound the absolute value of its harmonic extension on $r<=1/4$ by a multiple of $norm(f)_infinity$ strictly smaller than one.
][
+ The solution is $5-3r^2 cos(2 theta)+r^3 sin(3 theta)$. At the center nonconstant modes vanish, leaving five. At $r=1/2,theta=0$ the result is $5-3/4=17/4$.
+ The two values are $(1+r)/(1-r)$ and $(1-r)/(1+r)$. The kernel becomes high at zero and small opposite it while retaining total normalized mass one.
+ The respective coefficients multiply to $r^abs(n)s^abs(n)=(r s)^abs(n)$, exactly those of $P_(r s)$, with coefficient one at zero. The kernels and convolution are continuous, so coefficient uniqueness gives equality.
+ The interior error is a positive weighted average of boundary errors with total weight one. Its magnitude is at most $0.02$. A constant error of $0.02$ remains constant throughout the disk, proving sharpness.
+ Omit the constant term and bound every other coefficient by $norm(f)_infinity$. The total is at most $2 norm(f)_infinity sum_(k=1)^infinity (1/4)^k=(2/3)norm(f)_infinity$.
]

= Diffusion around a ring

An insulated circular wire has initial temperature $f(x)$ at angle $x$. Model diffusion in scaled units by the heat equation $u_t=u_(x x)$ with periodic boundary conditions. Why should short ripples disappear sooner than broad variations?

== One decay law per frequency

For a single mode $u(x,t)=a(t)e^(i n x)$ the equation becomes $a'(t)=-n^2 a(t)$. Multiplication by $e^(n^2 t)$ gives a constant, so $a(t)=a(0)e^(-n^2 t)$. The constant mode persists. A frequency five times as large has a decay rate 25 times as large.

#plate[
  #image("../art/fourier-analysis-diffusion.svg", width: 97%, alt: "The five ripples at time zero soften by time 0.05. By time 0.45 the line appears to be a single sine wave of smaller amplitude.")
][Starting with $sin x+(1/2)sin(5x)$, the two amplitudes evolve as $e^(-t)$ and $e^(-25t)/2$. The fine variations disappear first.]

By linearity a trigonometric polynomial evolves by multiplying each coefficient by its own decay factor. For continuous periodic $f$ propose
$ u(x,t)=sum_(n in ZZ) c_n (f)e^(-n^2 t)e^(i n x) $
for $t>0$. On any region $t>=tau>0$ the coefficients are bounded by $norm(f)_infinity e^(-n^2 tau)$. Any fixed number of differentiations introduces only a polynomial factor in $n$, still summable against this exponential by the ratio test. Uniform convergence permits all those differentiations and proves the equation at positive times.

== Recover the initial state

It is tempting to set $t=0$ term by term. For continuous data we still need a uniform approximation argument. A property of the heat equation itself provides the necessary bound.

#worked[A maximum principle in time][
  Suppose a real periodic solution $w$ is continuous for $0<=t<=T$, with the indicated derivatives for positive times. For $epsilon>0$ consider $v=w-epsilon t$ on this compact cylinder. If a maximum occurs at $t>0$, then $v_(x x)<=0$ and $v_t>=0$. The latter inequality follows from the left time derivative even at $t=T$. But $v_t-v_(x x)=-epsilon<0$.

  Thus the maximum is attained at time zero. Letting $epsilon$ tend to zero yields $w(x,t)<=max_x w(x,0)$. Applying this to $-w$ gives the corresponding lower bound. For the difference of two solutions the largest absolute error cannot increase.
]

#worked[Use polynomial data first][
  Approximate real $f$ uniformly by real Fejér polynomials $p_j$. Write $u_j$ for the finite heat solution with initial data $p_j$. The maximum principle gives
  $ sup_(x,0<=t<=T) abs(u_j (x,t)-u_k (x,t))<=norm(p_j-p_k)_infinity. $
  Thus the solutions form a uniformly Cauchy sequence. Their uniform limit is continuous and equals $f$ at time zero.

  For each fixed $t>0$, the difference between the proposed series and $u_j$ is bounded by
  $ norm(f-p_j)_infinity sum_(n in ZZ) e^(-n^2 t), $
  since the coefficient errors are at most the uniform input error. This tends to zero with $j$. Hence the same series gives the continuous solution. The maximum principle proves uniqueness.
]

== Long times and reverse time

The mean stays $M(f)$ and Parseval gives
$ norm(u(dot,t)-M(f))_2^2=sum_(n!=0) abs(c_n (f))^2 e^(-2n^2 t) $
$ <= e^(-2t) norm(f-M(f))_2^2. $
In particular the RMS variation decays at least as fast as $e^(-t)$. Conversely, recovering the initial coefficient at index $n$ from a later measurement requires multiplication by $e^(n^2 t)$. A tiny high-frequency measurement error can overwhelm the inferred past.

#worked[A uniform bound after a positive waiting time][
  Bound the nonconstant coefficients by $norm(f)_infinity$ and use $n^2>=n$ for positive $n$. Then
  $ abs(u(x,t)-M(f))<=2 norm(f)_infinity sum_(n=1)^infinity e^(-n t) $
  $ =frac(2 norm(f)_infinity,e^t-1). $
  This bound is poor near zero. It is useful at large times because it goes to zero independently of position. It certifies uniform relaxation to the same mean detected by Parseval.
]

#practice[
+ Solve the heat equation for $f(x)=7-2 cos(3x)+sin(4x)$. When does the magnitude of the cosine coefficient first reach one?
+ A ripple has frequency eight and another has frequency two. Compare the times each takes to decay to one tenth of its initial amplitude.
+ Show that the evolution for time $s$ followed by time $t$ gives exactly the solution at time $s+t$.
+ For a real smooth solution prove $frac(d,d t) M(u^2)=-2M(u_x^2)$ using integration by parts. What condition gives zero instantaneous loss?
+ At time $t=0.1$ the measured cosine amplitude at frequency 12 has error at most $10^(-5)$. How large could the inferred initial amplitude error be? Construct a perturbation attaining the bound.
][
+ The solution is $7-2e^(-9t)cos(3x)+e^(-16t)sin(4x)$. Solve $2e^(-9t)=1$ to get $t=(ln 2)/9$.
+ At index $n$, solving $e^(-n^2 t)=1/10$ gives $t=(ln 10)/n^2$. For eight this is $(ln 10)/64$, one sixteenth of $(ln 10)/4$ for two.
+ The coefficient multipliers satisfy $e^(-n^2 s)e^(-n^2 t)=e^(-n^2(s+t))$. Thus every coefficient agrees. Continuity and uniqueness of the Fourier coefficients give equality of the temperature profiles.
+ Differentiate inside the mean to get $2M(u u_t)=2M(u u_(x x))$. Integrating by parts produces no boundary contribution because $u$ and $u_x$ are periodic, leaving $-2M(u_x^2)$. This vanishes precisely when $u_x$ vanishes everywhere by continuity, so the profile is spatially constant.
+ The error may be $10^(-5)e^(144 dot 0.1)=10^(-5)e^(14.4)$, about $17.94$. Add $10^(-5)cos(12x)$ to the observed profile. The corresponding initial perturbation is $10^(-5)e^(14.4) cos(12x)$ and evolves to exactly that error.
]

= The discrete Fourier transform

Take $L$ equally spaced measurements around the circle. Can we replace these $L$ numbers by exactly $L$ Fourier coefficients and later recover every measurement? Because time is now a finite grid, the answer follows from a finite geometric sum.

== A basis for a list

Set $x_j=2 pi j/L$ for $j=0,dots.c,L-1$, and write $y_j$ for the data. Indices of the sample list repeat modulo $L$. Put $omega=e^(2 pi i/L)$. A rotation of index $k$ gives the vector with entries $omega^(j k)$.

#plate[
  #image("../art/fourier-analysis-dft.svg", width: 93%, alt: "Starting at 1 on the unit circle, counterclockwise arrows trace an octagon in single steps and a square by taking every second point.")
][At eight sample positions the first rotation visits all eight points. The second visits four points twice. In both cases the vector sum of the visited positions is zero.]

For integer $k$,
$ 1/L sum_(j=0)^(L-1) omega^(j k)=cases(1 & L " divides " k,0 & "otherwise"). $
In the first case every term is one. Otherwise the ratio $omega^k$ differs from one but its $L$th power equals one, so the geometric sum is zero. In particular the $L$ vectors indexed by $0$ through $L-1$ are orthonormal for the inner product given by the mean of products with conjugates.

#idea[Forward and inverse formulas][
  Our discrete Fourier transform, or DFT, is
  $ d_k=1/L sum_(j=0)^(L-1) y_j omega^(-j k). $
  It repeats modulo $L$. The inverse is
  $ y_j=sum_(k=0)^(L-1) d_k omega^(j k). $
  We place the normalization on the forward transform to match the mean in the continuous Fourier coefficients.
]

Substitute the first formula into the second. The contribution of $y_l$ is multiplied by $1/L sum_(k=0)^(L-1) omega^((j-l)k)$, which equals one for $l=j$ and zero otherwise. Expanding the inverse in the discrete squared norm also gives
$ 1/L sum_(j=0)^(L-1) abs(y_j)^2=sum_(k=0)^(L-1) abs(d_k)^2. $

#worked[Four readings][
  Let $L=4$ and $y=(3,1,-1,1)$. Here $omega=i$. The mean is one. The testing vector at index one is $(1,-i,-1,i)$, so $d_1=(3-i+1+i)/4=1$. At index two use alternating signs, giving $d_2=(3-1-1-1)/4=0$. Real data give $d_3=overline(d_1)=1$. The inverse reads $y_j=1+2 cos(pi j/2)$. The mean of the four squares is three, matching the sum of squared magnitudes.
]

== Split the computation

#worked[Even and odd samples][
  Suppose $L=2M$. Form two length-$M$ transforms $E_k,O_k$ of the even and odd sample lists separately. Their root is $omega^2$ and their normalization is $1/M$. Splitting the defining sum gives
  $ d_k=1/2 (E_k+omega^(-k) O_k), $
  $ d_(k+M)=1/2 (E_k-omega^(-k) O_k) $
  for $0<=k<M$. The sign changes because $omega^(-M)=-1$.

  When $L=2^p$, repeat until each list has one entry. At each of $p$ levels the total number of entries to combine is $L$. With precomputed rotations or successive powers this takes order $L log_2 L$ arithmetic operations, compared with order $L^2$ for separate direct sums. This is a radix-two fast Fourier transform.
]

For the four readings above, the even list $(3,-1)$ has two-point transform $(1,2)$ and the odd list $(1,1)$ has transform $(1,0)$. Combining at $k=0$ gives $(d_0,d_2)=(1,0)$. At $k=1$ the odd component vanishes, giving $(d_1,d_3)=(1,1)$. Each pair shares most of its arithmetic.

The inverse recovers every sample in exact arithmetic. It makes no claim about what happened between the samples.

#practice[
+ Compute the four-point DFT of $(1,0,-1,0)$. Verify by inversion.
+ Find the transform of the list that equals one at a single index $j_0$ and zero elsewhere. Check discrete Parseval.
+ Let $L$ be even and $y$ real. Why is $d_(L/2)$ always real? Which sampled wave does it multiply?
+ For a cyclic shift $z_j=y_(j-h)$, derive its transformed coefficients. What happens to their squared magnitudes?
+ Define cyclic convolution by $z_j=1/L sum_(l=0)^(L-1)y_(j-l)w_l$. Prove the transform multiplies componentwise. Explain why the factor $1/L$ belongs in this definition with our convention.
][
+ The mean and alternating average vanish. At indices one and three the value is $(1+1)/4=1/2$ since the sample at position two gains a minus sign. Inversion gives $cos(pi j/2)$, the stated list.
+ Only one summand survives, so $d_k=omega^(-j_0 k)/L$ for every $k$. Each squared magnitude equals $1/L^2$, totaling $1/L$, which is also the sample mean square.
+ At $k=L/2$, $omega^(-j k)=(-1)^j$. The coefficient is an alternating real average. The inverse mode is the same real alternating sequence $(-1)^j$, since this index equals its negative modulo $L$.
+ Set $l=j-h$ modulo $L$ in the defining sum. The result is $omega^(-h k)d_k$. The multiplier has magnitude one, preserving squared magnitudes.
+ Insert the convolution in the forward sum and set $r=j-l$ modulo $L$. The phase becomes $omega^(-r k)omega^(-l k)$. The normalized double sum factors into the two normalized transforms. Without the factor in convolution the result would be $L$ times their product.
]

= What samples can hide

At eight equally spaced angles, $cos x$ and $cos(7x)$ give the same readings. A perfect inverse DFT can reproduce those samples, yet it must make a choice to draw a curve between them. What information about the original signal makes that choice legitimate?

#plate[
  #image("../art/fourier-analysis-alias.svg", width: 96%, alt: "Cosine x completes one cycle while cosine 7x completes seven. Both reach the same minimum at pi and match at each quarter multiple of pi.")
][All marked sample values agree. The endpoint at $2 pi$ repeats the first reading. The two continuous functions differ sharply in between.]

== Frequency classes

At $x_j=2 pi j/L$, $e^(i(k+q L)x_j)=e^(i k x_j)$ for every integer $q$. Such frequencies are called aliases on this grid. With $L=8$ the positive index seven is congruent to $-1$. Pairing it with its negative gives the sampled cosine at index one.

#worked[Collect exactly what each coefficient measures][
  Suppose $f(x)=sum_(n in ZZ) c_n e^(i n x)$ with $sum abs(c_n)<infinity$. Use data $y_j=f(x_j)$ in the DFT. Absolute convergence permits collecting the terms, and the finite geometric identity gives
  $ d_k=sum_(n in ZZ) c_n (1/L sum_(j=0)^(L-1) e^(i(n-k)x_j)) $
  $ =sum_(q in ZZ) c_(k+q L). $
  The observed coefficient is the sum over a whole frequency class. For instance, on a grid of eight points the two sine waves $sin x$ and $sin(7x)$ have opposite samples, so their sum disappears.
]

#idea[Exact recovery of a finite band][
  Suppose $f$ is known to be a trigonometric polynomial of degree at most $N$. When $L>=2N+1$, the indices $-N,dots.c,N$ are all distinct modulo $L$. The alias identity reduces to $d_k=c_k$ for these indices, and
  $ f(x)=sum_(k=-N)^N d_k e^(i k x). $
  Negative DFT indices are read modulo $L$.
]

At $L=2N$ the two edge frequencies coincide. In fact $sin(N x)$ vanishes at every sample. No method using only these data can distinguish it from zero on the full degree-$N$ space.

== Interpolate or filter?

For odd $L=2N+1$, arbitrary readings define a unique interpolating polynomial in this band. Inserting the DFT gives
$ p(x)=1/L sum_(j=0)^(L-1) y_j D_N (x-x_j). $
At the $j$th sample, its own kernel contributes $L$ and the others contribute zero before division by $L$. This identity follows either from inversion or from the geometric sum. If the degree is chosen strictly smaller, some frequency classes are omitted and the resulting polynomial generally smooths the data.

#worked[Control aliasing by a coefficient tail][
  Suppose again that $f$ equals its absolutely convergent Fourier series. For $L>2N$ let $p_N$ use only indices $abs(k)<=N$ of the sampled transform. Put $T_N=sum_(abs(n)>N) abs(c_n)$. The discarded continuous modes contribute at most $T_N$ to the error at any point. For each retained index the coefficient error is the sum over its other aliases. These sets of aliases are disjoint and lie outside the retained range, so their total absolute contribution is also at most $T_N$.

  Consequently $norm(f-p_N)_infinity<=2T_N$. The second copy of the tail is the price of estimating coefficients by samples. If the true coefficients were used, one copy would suffice.
]

== An observation that ends midcycle

Aliasing is one effect of a sampling grid. A second effect comes from the observation interval itself. Record $y_j=e^(i alpha x_j)$ with a noninteger number $alpha$ of cycles over the nominal period. The finite geometric sum gives
$ d_k=frac(1-e^(2 pi i alpha),L(1-e^(2 pi i(alpha-k)/L))). $
The numerator is nonzero and no denominator vanishes. A single complex oscillation now gives a nonzero contribution to every DFT index. This spreading is called spectral leakage. Periodic repetition of the record has a mismatch at the join. If the observed interval contains an integer number of cycles, discrete orthogonality instead puts the oscillation in a single frequency class.

#practice[
+ On an eleven-point grid, which index between $-5$ and 5 represents a rotation of index 37? What about $-25$?
+ For $L=9$ sample $f(x)=1+cos(2x)+2 sin(7x)$. Find the unique interpolating polynomial of degree at most four.
+ Explain why the exact recovery result also holds for equally spaced samples shifted by a known angle $h$. Specify how the recovered coefficients change.
+ Suppose $abs(c_n)<=0.4^abs(n)$ and $f$ equals its series. At $L=17$ bound the uniform interpolation error by a numerical value.
+ For any fixed $L$ construct a nonzero real trigonometric polynomial of mean zero that vanishes on the grid. Why can an arbitrarily small sample error give no general bound on error between the samples without a restriction on the signal?
][
+ Since $37=3 dot 11+4$ the representative is four. Also $-25=-2 dot 11-3$, giving $-3$.
+ The index seven is congruent to $-2$ modulo nine. Its sine samples equal $-sin(2x_j)$. Thus $1+cos(2x)-2 sin(2x)$ interpolates, and distinct frequency classes give uniqueness in the specified band.
+ Apply ordinary sampling to $g(x)=f(x+h)$. Its true coefficient at $k$ is $e^(i k h)c_k (f)$. Recovery in the band gives this number, so multiplication by $e^(-i k h)$ yields the desired coefficient.
+ Here $N=8$, so $2T_8<=4 sum_(n=9)^infinity 0.4^n=4(0.4)^9/0.6<0.00175$. Both signs of each omitted index are counted.
+ Take $A sin(L x)$ for any $A>0$. Its mean is zero, its grid values vanish, and its maximum absolute value is $A$. Even identical readings allow arbitrary differences between grid points if such modes are permitted.
]

= Frequencies on the whole line

A single flash of light need never repeat. To test it against a rotation we can integrate over the whole line, using any real angular frequency $xi$. The set of possible frequencies is now continuous. The normalization must change with it.

== From a long period to a transform

Embed a compactly supported pulse $f$ in a period of length $T$ containing its support. Its periodic extension has angular frequencies $xi_n=2 pi n/T$ spaced by $Delta xi=2 pi/T$. The coefficient is
$ 1/T integral_RR f(x)e^(-i xi_n x) dif x. $
Writing $1/T=Delta xi/(2 pi)$ suggests a Riemann sum in frequency. This motivates the following convention. We will prove an inversion theorem separately.

#idea[Fourier transform on the line][
  For a bounded piecewise continuous function with $norm(f)_1=integral_RR abs(f(x)) dif x<infinity$, set
  $ hat(f)(xi)=integral_RR f(x)e^(-i xi x) dif x. $
  We assume finitely many discontinuities on each bounded interval, with finite one-sided limits. The transform has $abs(hat(f)(xi))<=norm(f)_1$ for every real $xi$.
]

#worked[A rectangular pulse][
  Let $f(x)=1$ on $[-a,a]$ and zero elsewhere, $a>0$. Evenness cancels the sine part. For $xi!=0$ we obtain
  $ hat(f)(xi)=2 integral_0^a cos(xi x) dif x=frac(2 sin(a xi),xi). $
  At zero the transform equals the area $2a$, also the limiting value. Doubling the pulse width halves the distance to the first zero, which lies at $pi/a$ on the positive axis.
]

#plate[
  #image("../art/fourier-analysis-transform.svg", width: 96%, alt: "A rectangular pulse spans minus one to one. Its transform has a central peak between zeros at minus pi and pi. The nearest side lobes dip below zero.")
][The pulse with $a=1$ and its transform. The sharp edges give oscillating lobes that decay slowly.]

== Two results by cutting off tails

On $[-R,R]$ the difference between rotations at $xi+h$ and $xi$ is bounded in magnitude by $abs(h)R$ since $abs(e^(i s)-1)<=abs(s)$. On the two tails it is at most two. Consequently
$ abs(hat(f)(xi+h)-hat(f)(xi)) $
$ <=abs(h)R norm(f)_1+2 integral_(abs(x)>R) abs(f(x)) dif x. $
Choose $R$ to make the second term small, then choose $h$ small for the first. This proves uniform continuity.

The same cutoff proves $hat(f)(xi)->0$ as $abs(xi)->infinity$. First bound the discarded integral by the absolute tail. On the remaining interval use the oscillation lemma from the Dirichlet kernel proof. This decay statement is the Riemann–Lebesgue lemma.

#worked[Translation, modulation and scale][
  Substituting $u=x-h$ shows that $f(x-h)$ has transform $e^(-i h xi)hat(f)(xi)$. Multiplying $f(x)$ by $e^(i a x)$ shifts its transform to $hat(f)(xi-a)$. For a nonzero real scale $b$, substitution $u=b x$ in the transform of $f(b x)$ yields $frac(hat(f)(xi/b),abs(b))$. The absolute value accounts for reversed integration limits when $b<0$.
]

== Convolution on the line

Use $(f∗g)(x)=integral_RR f(x-t)g(t) dif t$ on the line, with no averaging factor. For bounded absolutely integrable inputs of the stated type the integral exists and is bounded by $norm(f)_infinity norm(g)_1$.

The convolution is also continuous. At a fixed $x$, first restrict $t$ to a large bounded interval. The discarded tails are uniformly small by the same estimate with the tail integral of $abs(g)$. Exclude short neighborhoods of the finitely many points there where $f$ is discontinuous at $x-t$. Their contribution is small by boundedness. On what remains, $f(x+h-t)$ tends uniformly to $f(x-t)$ as $h->0$ by uniform continuity away from discontinuities. This proves the claim.

The integral of the absolute product over the plane equals $norm(f)_1 norm(g)_1$, by first translating $x$ for each $t$. Thus the convolution is absolutely integrable, and absolute integrability allows interchanging the two integrations. Substituting $u=x-t$ gives
$ hat(f∗g)(xi)=hat(f)(xi)hat(g)(xi). $

#practice[
+ Compute the transform of $e^(-a x)$ on $x>=0$, extended by zero for $x<0$, where $a>0$.
+ Deduce the transform of $e^(-a abs(x))$ by reflection and addition.
+ Find the transform of the pulse of height three on $[2,6]$. Check its value at zero.
+ If $f$ is continuously differentiable with compact support, prove $hat(f')(xi)=i xi hat(f)(xi)$. Deduce a high-frequency bound from $norm(f')_1$.
+ Convolve the indicator of $[-1/2,1/2]$ with itself. Determine the output graph and transform. Why is the new transform absolutely integrable?
][
+ The integral is $integral_0^infinity e^(-(a+i xi)x) dif x=1/(a+i xi)$ since the upper exponential decays in magnitude as $e^(-a x)$.
+ Reflection changes $xi$ to $-xi$. Adding yields $1/(a+i xi)+1/(a-i xi)=2a/(a^2+xi^2)$. The value counted twice at zero has no effect on an integral.
+ The pulse is a height-three translate by four of the centered indicator of half-width two. Its transform is $6e^(-4i xi) (sin(2xi))/xi$ for $xi!=0$. At zero its value by continuity or area is twelve.
+ Integrate the derivative by parts on an interval outside the support at both ends. Boundary terms vanish. Differentiating the testing exponential contributes $-i xi$, and the integration by parts sign gives $i xi hat(f)(xi)$. Thus $abs(hat(f)(xi))<=norm(f')_1/abs(xi)$ for $xi!=0$.
+ The overlap length is $max(1-abs(x),0)$, a triangle. Its transform is $(2 sin(xi/2)/xi)^2$ away from zero and one at zero. It is bounded near zero and at most $4/xi^2$ in magnitude on the tails, giving absolute integrability.
]

= Gaussian smoothing and inversion

A direct attempt to invert the transform by inserting its defining integral produces an inner integral of a rotation over an infinite interval. That integral need not exist. Introduce a Gaussian factor, perform the inversion with it in place, and then remove it by a controlled limit.

== The Gaussian pair

For $t>0$ let
$ G_t (x)=frac(1,sqrt(4 pi t))e^(-x^2/(4t)). $
Its integral is one. To verify the constant, square $I=integral_RR e^(-x^2) dif x$ and use polar coordinates in the plane to obtain
$ I^2=2 pi integral_0^infinity r e^(-r^2) dif r=pi. $
For justification one can bound the integral over a square of half-width $R$ between the integrals over disks of radii $R$ and $sqrt(2)R$. Both disk integrals tend to $pi$. Then substitute $x=2sqrt(t)u$ to normalize $G_t$.

#worked[Transform by a differential equation][
  Put $H(xi)=hat(G_t)(xi)$. Differentiating under the integral gives
  $ H'(xi)=integral_RR (-i x)G_t (x)e^(-i xi x) dif x. $
  The difference quotients are bounded by $abs(x)G_t (x)$, which is integrable. Truncating to a finite interval makes differentiation uniform there, and this bound controls the tails.

  Since $x G_t (x)=-2t G'_t (x)$, integration by parts gives $H'=2i t(i xi)H=-2t xi H$. The boundary terms vanish by Gaussian decay. From $H(0)=1$ it follows that $H(xi)=e^(-t xi^2)$. Rescaling the same formula with the sign reversed gives
  $ 1/(2 pi) integral_RR e^(-t xi^2)e^(i xi y) dif xi=G_t (y). $
]

#plate[
  #image("../art/fourier-analysis-gauss.svg", width: 96%, alt: "The kernel at time 0.04 has a taller peak than at 0.5. The corresponding frequency curves have equal peaks, with a wider one at the smaller time.")
][Smaller $t$ makes the spatial kernel narrower and the transform flatter near any fixed frequency.]

== Invert after smoothing

For bounded absolutely integrable $f$ of the preceding type, form
$ I_t (x)=1/(2 pi) integral_RR hat(f)(xi)e^(-t xi^2)e^(i xi x) dif xi. $
Insert the definition of $hat(f)$. The double integral is absolutely convergent since its magnitude before integration is bounded by $abs(f(y))e^(-t xi^2)/(2 pi)$. Interchange the integrals and evaluate the inner one by the Gaussian pair. We get
$ I_t (x)=integral_RR f(y)G_t (x-y) dif y. $

#worked[Remove the Gaussian on the spatial side][
  The kernels are nonnegative with total integral one. For any fixed $delta>0$, substitution $y=2sqrt(t)u$ gives
  $ integral_(abs(y)>delta) G_t (y) dif y $
  $ =1/sqrt(pi) integral_(abs(u)>delta/(2sqrt(t))) e^(-u^2) dif u ->0 $
  as $t$ decreases to zero. At a continuity point $x$ split the integral of $(f(x-y)-f(x))G_t (y)$ at $abs(y)=delta$. Continuity makes the near part arbitrarily small, and the far part is bounded by twice the supremum of $abs(f)$ times the vanishing mass. Thus $I_t (x)->f(x)$.
]

#idea[An inversion theorem][
  If also $integral_RR abs(hat(f)(xi)) dif xi<infinity$, then at every continuity point
  $ f(x)=1/(2 pi) integral_RR hat(f)(xi)e^(i xi x) dif xi. $
  Indeed the damping factor tends uniformly to one on each bounded frequency interval, and the absolute tails of $hat(f)$ bound the remaining error. Thus the same $I_t$ has the displayed integral as its limit.
]

For continuous $f$ under both integrability assumptions, multiply the inversion formula by $overline(f(x))$ and integrate. The product of the two absolute integrals is finite, so we may interchange again. The inner spatial integral equals $overline(hat(f)(xi))$. We obtain the Plancherel identity in this class,
$ integral_RR abs(f(x))^2 dif x=1/(2 pi) integral_RR abs(hat(f)(xi))^2 dif xi. $

#practice[
+ Use the Gaussian pair to show $G_s∗G_t=G_(s+t)$ for positive $s,t$. Specify the uniqueness argument.
+ Apply inversion at zero to $f(x)=e^(-a abs(x))$ with $a>0$ to evaluate $integral_RR 1/(a^2+xi^2) dif xi$.
+ Prove that a bounded continuous absolutely integrable function with zero transform vanishes, even without first invoking the final inversion formula.
+ For bounded Lipschitz $f$ with constant $L$, prove $abs((f∗G_t)(x)-f(x))<=2L sqrt(t/pi)$ at every $x$.
+ Use the triangle $f(x)=max(1-abs(x),0)$ and inversion at zero to find $integral_RR ((sin u)/u)^2 dif u$. Verify the hypotheses.
][
+ The product of transforms is $e^(-s xi^2)e^(-t xi^2)=e^(-(s+t)xi^2)$. Both sides are continuous and integrable, as are their transforms. Inversion gives equality everywhere. Continuity of the convolution follows from uniform continuity of one Gaussian and integrability of the other.
+ Its transform is $2a/(a^2+xi^2)$, continuous and integrable. Setting $x=0$ in inversion gives $1=(a/pi)integral_RR 1/(a^2+xi^2) dif xi$, so the integral is $pi/a$.
+ Every damped integral $I_t$ equals zero by the transform assumption. At every point continuity gives $f(x)=lim_(t->0^+) I_t (x)=0$.
+ Bring $f(x)$ inside the integral using unit mass and bound the difference by $L abs(y)$. The first absolute moment is $2/sqrt(4 pi t) integral_0^infinity y e^(-y^2/(4t)) dif y=2sqrt(t/pi)$ by substitution. Multiplying by $L$ proves the claim.
+ The continuous compactly supported triangle has transform $(2 sin(xi/2)/xi)^2$, integrable by the reciprocal-square bound and continuity at zero. Thus $1=1/(2 pi) integral_RR (2 sin(xi/2)/xi)^2 dif xi$. Put $u=xi/2$. The required integral is $pi$.
]

= A sampling theorem on the line

A sequence of equally spaced numbers contains countably many values. Can it determine a function at every real input? Yes, if the function is built from a prescribed band of angular frequencies. Fourier series on the frequency interval will give the interpolation formula.

== Turn samples into coefficients

Fix a spacing $h>0$. Let $F$ be piecewise continuous on $[-pi/h,pi/h]$. Define a band-limited function by
$ f(x)=1/(2 pi) integral_(-pi/h)^(pi/h) F(xi)e^(i x xi) dif xi. $
This includes continuous signals satisfying our inversion hypotheses whose transforms vanish outside this band. We can also use the displayed integral as a direct definition without requiring $f$ itself to be absolutely integrable.

Put $theta=h xi$ and $g(theta)=F(theta/h)$ on a period. Substitution gives
$ f(x)=1/h M_theta (g(theta)e^(i(x/h)theta)). $
Only the interval $[-pi,pi]$ is used for this mean. At the grid points $x=k h$ we find
$ f(k h)=frac(c_(-k)(g),h). $
Thus the samples, in reverse index order and scaled by $h$, are precisely the Fourier coefficients of $g$.

#plate[
  #image("../art/fourier-analysis-sinc.svg", width: 96%, alt: "The unit peaks occur at 0 and 2. On the integer grid from minus 3 through 4 both curves cross zero wherever neither has its peak.")
][Two shifted interpolation functions for unit spacing. Each equals one at its own grid point and vanishes at all the others.]

== Reconstruct away from the grid

Define $S(u)=(sin(pi u))/(pi u)$ for $u!=0$ and $S(0)=1$. This is the normalized sinc function. Direct integration gives
$ 1/(2 pi) integral_(-pi)^pi e^(i u theta) dif theta=S(u) $
for every real $u$, including zero by continuity.

#worked[Use mean-square convergence in frequency][
  Replace $g$ in the integral for $f(x)$ by $S_N g$, its ordinary Fourier partial sum. The term at index $-k$ has coefficient $h f(k h)$ and contributes $f(k h)S(x/h-k)$ after integration. We obtain the finite approximation
  $ p_N (x)=sum_(k=-N)^N f(k h)S(x/h-k). $

  Cauchy–Schwarz gives
  $ abs(f(x)-p_N (x))<=1/h norm(g-S_N g)_2 $
  because the testing exponential has magnitude one. The right side tends to zero by the mean-square theorem and does not depend on $x$. Hence the interpolation series converges uniformly on the entire line.
]

#idea[An exact error budget in samples][
  Parseval for the frequency function gives
  $ 1/h^2 norm(g-S_N g)_2^2=sum_(abs(k)>N) abs(f(k h))^2. $
  Thus the square root of the omitted sample energy bounds the absolute interpolation error uniformly. To turn a finite record into a numerical certificate one needs some control of the omitted values.
]

#worked[Two samples determine a whole profile][
  Let $h=1$ and $F(xi)=1+2e^(-2i xi)$ on $[-pi,pi]$. The only nonzero samples are $f(0)=1$ and $f(2)=2$. Thus
  $ f(x)=S(x)+2S(x-2). $
  At the unmeasured point $x=1/2$, the value is $2/pi-4/(3 pi)=2/(3 pi)$. At all other integer grid points except zero and two, the two sinc terms vanish separately.
]

The band condition is crucial. Replacing a frequency by one shifted by $2 pi/h$ leaves the samples unchanged. On the line we can shift an entire band in this way, producing a different continuous function with the same samples.

#worked[Translate an angular bandwidth into sample spacing][
  Suppose a signal is represented by an integral supported on $[-80 pi,80 pi]$ in radians per second. To fit this interval into $[-pi/h,pi/h]$ take $h<=1/80$ second, extending the integrand by zero outside its original support as needed. At $h=1/100$ second the reconstruction uses 100 samples per second. An isolated pure sinusoid exactly at an endpoint is a different model, since a bounded density supported at a single frequency has zero integral.
]

#practice[
+ Take $F=1$ on $[-pi/h,pi/h]$. Compute $f$ and list its nonzero samples.
+ Show $h sum_(k in ZZ) abs(f(k h))^2=1/(2 pi) integral_(-pi/h)^(pi/h) abs(F(xi))^2 dif xi$.
+ For fixed real $u$, prove $sum_(k in ZZ) S(u-k)^2=1$ by applying Parseval to a rotation on $[-pi,pi]$. Use it to show absolute convergence of the sampling series at each $x$.
+ Suppose $abs(f(k h))<=C/abs(k)^2$ at every nonzero sample index. Bound the error from using only indices $-N$ through $N$.
+ Let $f$ be a nonzero function of the given band-limited form. Show that $q(x)=e^(2 pi i x/h)f(x)$ gives the same samples and describe a frequency interval supporting its integral representation.
][
+ Direct integration gives $f(x)=S(x/h)/h$. Since $S(k)$ is zero at every nonzero integer, the only nonzero sample is $f(0)=1/h$.
+ Parseval gives $norm(g)_2^2=sum abs(c_(-k)(g))^2=h^2 sum abs(f(k h))^2$. The change of variable $theta=h xi$ in the mean square gives $norm(g)_2^2=h/(2 pi) integral abs(F(xi))^2 dif xi$. Divide by $h$.
+ On the interval let $q(theta)=e^(i u theta)$ with periodic continuation. Its coefficient at $k$ is $S(u-k)$ by direct integration. Its mean square is one, proving the identity. Cauchy–Schwarz bounds the sum of absolute products by $(sum abs(f(k h))^2)^(1/2)$ times one, finite by the preceding result.
+ The squared omitted energy is at most $2C^2 sum_(k>N) k^(-4)<=2C^2/(3N^3)$ by integration of $t^(-4)$. Taking roots gives the uniform bound $C sqrt(2/3) N^(-3/2)$ for $N>=1$.
+ At $x=k h$ the added factor is one. In the inverse integral it changes each frequency from $xi$ to $xi+2 pi/h$. The new band is $[pi/h,3 pi/h]$. A nonzero continuous $f$ stays nonzero on some open interval, which contains points where that added rotation differs from one.
]

= Designing a circular scan

A scanner records the height of a smooth circular track at 51 equally spaced angles $x_j=2 pi j/51$. Heights are measured in millimeters. Its readings $y_j$ have the following error model.
$ y_j=f(x_j)+eta_j, quad (1/51 sum_(j=0)^50 abs(eta_j)^2)^(1/2)<=0.0007. $
The real periodic profile is three times continuously differentiable, with $M(abs(f'''))<=0.16$ in the chosen units. Can the entire track be reconstructed to within $0.0053$ millimeters, including angles between sample points?

== Design a reconstruction rule

Compute the normalized DFT $d_k$ of the readings. For $1<=N<=25$ consider the real polynomial
$ p_N (x)=sum_(k=-N)^N d_k e^(i k x). $
Conjugate symmetry makes this real. Large $N$ retains more detail but also incorporates more noise. We need two bounds that hold at every angle.

#worked[Detail lost and detail folded into the band][
  Integrate by parts three times, using periodicity at every step. For $n!=0$,
  $ abs(c_n (f))=frac(abs(c_n (f''')),abs(n)^3)<=frac(0.16,abs(n)^3). $
  These coefficients are absolutely summable. Their uniformly convergent series is continuous and has the original coefficients by termwise integration. Uniqueness therefore identifies it with $f$.

  The absolute tail satisfies
  $ T_N<=0.32 sum_(n>N) n^(-3)<=0.32 integral_N^infinity t^(-3) dif t=0.16/N^2. $
  With exact samples, the omitted modes and their aliases together contribute at most $2T_N<=0.32/N^2$ to the uniform error since $51>2N$.
]

#worked[Control all sample errors together][
  Let $b_k$ be the DFT of just the errors. Discrete Parseval bounds $sum_(k=0)^50 abs(b_k)^2$ by $0.0007^2$. At a fixed $x$, the error from the retained terms satisfies
  $ abs(sum_(k=-N)^N b_k e^(i k x))<=sqrt(2N+1) (sum_(k=-N)^N abs(b_k)^2)^(1/2) $
  $ <=0.0007 sqrt(2N+1). $
  The first step is Cauchy–Schwarz. The second uses distinct indices modulo 51. No independence, zero mean or random sign assumption enters.
]

== Select the cutoff

Adding the two contributions gives
$ norm(f-p_N)_infinity<=B(N)=0.32/N^2+0.0007 sqrt(2N+1). $

#plate[
  #image("../art/fourier-analysis-allocation.svg", width: 97%, alt: "The combined bound starts near 0.008 at cutoff 8, falls to about 0.0052 at 18 and rises slightly toward 25. The two error curves cross near 10.")
][For $8<=N<=25$, the bound on unresolved detail falls while the noise allowance rises. The sum has a shallow minimum.]

Treat $N$ temporarily as a real variable $t>0$. Then
$ B'(t)=-0.64/t^3+0.0007/sqrt(2t+1). $
The sign is determined by whether $t^3/sqrt(2t+1)$ exceeds $0.64/0.0007$. This ratio increases strictly since its logarithmic derivative $3/t-1/(2t+1)$ is positive. It crosses the threshold between 17 and 18, so only those adjacent integers can minimize the bound.

#plate[
  #table(columns: 3,
    table.header([Degree $N$], [Kept indices], [Error bound in mm]),
    [12], [25], [0.005723],
    [17], [35], [0.005249],
    [18], [37], [0.005246],
    [25], [51], [0.005511],
  )
][Bounds rounded upward to six decimals. The largest admissible degree gives a weaker guarantee than degree 18.]

Choose $N=18$. The bound $0.005246$ is strictly below $0.0053$. Thus the requested uniform accuracy is certified under the stated smoothness and measurement assumptions. The optimum here minimizes a guaranteed upper bound. A particular scan could give a smaller actual error at a different degree.

The procedure can be carried out entirely with real outputs. Use $d_0$ once. For each $k$ from one through 18, add $2 "Re"(d_k e^(i k x))$. The unused DFT indices are deliberately excluded, so the final curve need not pass through each recorded reading.

#practice[
+ What is the smallest number of equally spaced readings for which the same degree-18 argument works, if both the smoothness bound and sample RMS bound remain unchanged?
+ For $N=18$ determine the largest sample RMS limit allowed by this bound to keep the final error at most $0.0053$ millimeters.
+ Suppose every error is the same constant $0.0007$. Compute the reconstructed perturbation exactly. Compare it with the worst-case bound.
+ Construct errors satisfying the RMS hypothesis that attain the noise bound at angle zero for $N=18$. Use a finite sum of rotations at the sample points.
+ Construct two different profiles satisfying the given smoothness assumption with identical noiseless readings. Explain why this does not conflict with the accuracy guarantee.
+ Suppose a display rounds each reconstructed height to the nearest $0.0001$ millimeters. Does the degree-18 guarantee still meet the original tolerance after rounding? Also test a display using increments of $0.001$ millimeters with the same error argument.
][
+ We need $L>2N=36$, so 37 samples suffice. At 36 the two edge indices coincide and the sine at frequency 18 is missed. The tail and noise arguments otherwise depend only on $N$ and the two stated bounds.
+ Write the RMS limit as $E$. The condition is $0.32/18^2+E sqrt(37)<=0.0053$. Hence $E<=(0.0053-0.32/324)/sqrt(37)$, about $0.0007089453$ millimeters. At eight decimal places, $0.00070894$ rounds the limit down and preserves the guarantee.
+ The DFT of constant errors has only $b_0=0.0007$. The reconstruction changes by exactly that constant at every angle. The general allowance $0.0007 sqrt(37)$ is larger because it permits errors in all retained modes to reinforce one another.
+ Prescribe $b_k=0.0007/sqrt(37)$ on the 37 retained classes and zero elsewhere. Inversion gives real errors $eta_j=0.0007 frac(D_18 (x_j),sqrt(37))$. Discrete Parseval gives RMS exactly $0.0007$. At zero all retained rotations equal one, giving perturbation $0.0007 sqrt(37)$.
+ Use zero and $f(x)=(0.16/51^3)sin(51x)$. At every sample the sine vanishes. Its third derivative has magnitude at most $0.16$, hence also satisfies the mean bound. The difference has tiny amplitude $0.16/51^3$. The guarantee permits such uncertainty and controls its size.
+ Rounding to the finer increment adds at most $0.00005$. Even the upward-rounded total $0.005246+0.00005=0.005296$ fits the tolerance. With the coarser display the allowance becomes $0.0005$, making the bound $0.005746$, above tolerance. This estimate grants no certification for the coarser display.
]
