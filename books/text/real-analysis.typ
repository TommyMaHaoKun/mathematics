#import "../press.typ": *
#show: course.with("real-analysis", 18, 22, [When can a finite calculation guarantee the behavior of an entire curve?])
#start[You know single-variable calculus, including elementary derivatives and integrals. You can use induction, inequalities, sets, and proof by contradiction.][You will prove convergence and compactness theorems, test exchanges of limits, and construct polynomials that approximate any continuous function on a closed interval.]

= A gap in the rational line

Which of the following sets has a greatest member? Which has a least upper bound? First answer using rational numbers only, then allow all real numbers.
$ A={q in QQ : 0<=q<=2}, $
$ B={q in QQ : 0<=q, q^2<2}. $
The set $A$ contains its largest member, 2. The decimals $1.4,1.41,1.414,dots.c$ suggest what happens at the upper edge of $B$. The purpose of analysis is to say precisely what that suggestion means and why it is true.

#plate[
  #image("../art/real-analysis-cut.svg", width: 96%, alt: "An open circle marks the cut between 1 and 2, then between 1.4 and 1.5, then between 1.41 and 1.42. Each row magnifies the previous one.")
][Each row magnifies part of the previous one. Rational inputs with square below two approach the same boundary as those with square above two.]

== What the real numbers supply

We use $NN={1,2,3,dots.c}$, $ZZ$ for the integers, $QQ$ for the rationals and $RR$ for the reals. We take the usual ordered field laws of $RR$ as given. An *upper bound* for $S subset.eq RR$ is a number $u$ satisfying $s<=u$ for every $s in S$. A *supremum* is an upper bound no larger than any other upper bound. A maximum must also belong to $S$. Reverse the order for lower bounds, infima and minima.

#idea[Completeness of the real line][
  Every nonempty subset of $RR$ that is bounded above has a supremum in $RR$. We take this least upper bound property as the completeness axiom. Applying it to $-S={-s:s in S}$ gives $inf S=-sup(-S)$ whenever $S$ is nonempty and bounded below.
]

A proposed number $u$ is the supremum of a nonempty set exactly when it is an upper bound and, for every $epsilon>0$, some $s in S$ satisfies $u-epsilon<s$. Indeed, otherwise $u-epsilon$ would be a smaller upper bound. Conversely, any proposed smaller upper bound $v$ fails on choosing $epsilon=u-v$. This approximation property is how we will use a supremum in calculations.

== Construct a square root

#worked[Extract a number by order alone][
  Let $S={x in RR: x>=0, x^2<2}$. It contains 1 and has upper bound 2, so $s=sup S$ exists and $1<=s<=2$.

  If $s^2<2$, choose $0<h<min(1,(2-s^2)/5)$. Then
  $ (s+h)^2=s^2+2s h+h^2<=s^2+5h<2. $
  Thus $s+h$ lies in $S$ above its upper bound.

  If $s^2>2$, choose $0<h<min(1,(s^2-2)/4)$. We have $s-h>=0$ and $(s-h)^2>=s^2-4h>2$. Every member of $S$ must be smaller than $s-h$, so $s$ was not the least upper bound. Both alternatives fail. Hence $s^2=2$.
]

If $s=m/n$ in lowest terms with $n>0$, then $m^2=2n^2$. An odd square is odd, so $m$ must be even. Write $m=2k$ to get $n^2=2k^2$. Then $n$ is even as well, a contradiction. The positive root is irrational.

== Find rational numbers in a short interval

The positive integers have no real upper bound. If they had supremum $u$, some integer $n$ would exceed $u-1$, making $n+1>u$. This Archimedean property lets us choose $n$ so large that $1/n$ is smaller than any prescribed positive length.

Given real $a<b$, choose $n in NN$ with $n(b-a)>1$. Let $m$ be the first integer strictly greater than $n a$. Such an integer exists by the Archimedean property and the well-ordering of positive integers after shifting by a sufficiently large integer. Then
$ n a<m<=n a+1<n b. $
Thus $a<m/n<b$. We say the rationals are *dense* in the real line.

Return to $B$. Its supremum in $RR$ is $s=sqrt(2)$. For each $v<s$, density gives a rational between $max(0,v)$ and $s$, so $v$ fails as an upper bound. No member attains $s$. Within $QQ$, any rational upper bound must exceed $s$ and admits a smaller rational upper bound by density. The missing supremum makes the rational line incomplete.

#worked[Supremum through an approximation][
  Consider $T={x/(1+x):x>=0}$. Rewrite a member as $1-1/(1+x)$. This proves 1 is an upper bound. For $epsilon>0$ take $x=1/epsilon$. The distance to 1 becomes $epsilon/(1+epsilon)<epsilon$. Thus the supremum is 1. No finite nonnegative input has output 1, so there is no maximum. A single formula for a point close to the proposed boundary often replaces a search through all possible smaller bounds.
]

#practice[
+ Find the supremum, infimum, maximum and minimum when they exist for $S={1-2/n:n in NN}$.
+ Suppose $S$ is nonempty and bounded above and $c in RR$. Prove $sup {s+c:s in S}=sup S+c$.
+ For nonempty bounded sets $A,B$ prove $sup {a+b:a in A,b in B}=sup A+sup B$. Explain why the two approximating points may be chosen independently.
+ Find an explicit rational strictly between $sqrt(2)$ and $sqrt(2)+0.001$. Verify it without using a rounded value of the root.
+ Prove every nonempty open interval contains an irrational. You may use rational density and the irrationality of $sqrt(2)$.
][
+ The terms rise from $-1$, so the minimum and infimum equal $-1$. They are all below 1. For any $epsilon>0$ take $n>2/epsilon$ to get a term above $1-epsilon$. The supremum is 1 and there is no maximum.
+ Write $u=sup S$. Each $s+c<=u+c$. Given $epsilon>0$, choose $s>u-epsilon$. Then $s+c>u+c-epsilon$. The upper bound and approximation tests give the claim.
+ Each sum is at most $sup A+sup B$. Given $epsilon>0$, choose $a>sup A-epsilon/2$ and $b>sup B-epsilon/2$. The sum lies within $epsilon$ below the bound. The set contains every pairwise sum, so these choices need no shared index.
+ Take $1.415=1415/1000$. We have $1414^2=1999396<2000000$ and $1415^2=2002225>2000000$. Thus $1.414<sqrt(2)<1.415$ and the upper rational is strictly less than $sqrt(2)+0.001$.
+ In $(a-sqrt(2),b-sqrt(2))$ choose a rational $q$. Then $q+sqrt(2)$ belongs to $(a,b)$. If it were rational, subtraction of $q$ would make $sqrt(2)$ rational.
]

= The order of the quantifiers

A challenger chooses a positive tolerance. You name a point in a sequence after which every term lies inside the requested band about $L$. The challenger then gets to inspect *any* later term. Which parts of your proof may depend on which choices?

#plate[
  #image("../art/real-analysis-tail.svg", width: 96%, alt: "Alternating dots approach a horizontal line at zero. The tenth dot meets the lower tolerance line. Dots 11 through 18 are between the lines.")
][For $a_n=(-1)^(n+1)3/(n+2)$ and $L=0$, the band has radius $1/4$. Term 10 touches its boundary. All terms beginning at 11 are strictly inside.]

#idea[Sequential limit][
  A sequence is a function from $NN$ to $RR$. We write $a_n->L$ when
  $ forall epsilon>0 quad exists N in NN quad forall n>=N, $
  $ abs(a_n-L)<epsilon. $
  The threshold $N$ may depend on $epsilon$ but must work for the whole tail. A finite initial segment has no effect on this property.
]

The negation of convergence to a proposed $L$ is equally useful. There is one $epsilon_0>0$ such that for every $N$ there exists $n>=N$ with $abs(a_n-L)>=epsilon_0$. To prove a sequence has no finite limit, defeat *every* candidate $L$. To show a specific guess fails, defeating that one candidate suffices.

== Turn algebra into a threshold

#worked[Find the standard of accuracy first][
  Prove $(4n-3)/(2n+5)->2$. Subtraction reveals
  $ abs((4n-3)/(2n+5)-2)=13/(2n+5)<13/(2n). $
  Given $epsilon>0$, choose an integer $N>13/(2epsilon)$. Then for all $n>=N$ the final bound is at most $13/(2N)<epsilon$. The strict inequality in the choice removes a boundary case.
]

For $a_n=(-1)^n$, every tail contains 1 and $-1$. A band of radius $1/2$ about any $L$ has length one, too short to contain both values. Thus no $L$ works. Notice that the offending index depends on both the proposed target and the starting index.

== Basic consequences with proofs

Limits are unique. Suppose $a_n->L$ and $a_n->M$ with $L!=M$. Take $epsilon=abs(L-M)/3$. Beyond the larger of the two thresholds, the triangle inequality gives
$ abs(L-M)<=abs(L-a_n)+abs(a_n-M)<2epsilon, $
a contradiction. A convergent sequence is also bounded. For $epsilon=1$, every late term has magnitude at most $abs(L)+1$. The finitely many earlier magnitudes have a maximum if any exist. Enlarge the bound to cover them too.

The sum law uses the same double-threshold move. For $a_n->a$ and $b_n->b$, make each error below $epsilon/2$. Then the error in $a_n+b_n$ is less than $epsilon$. For a product the separate errors interact, and boundedness earns its place.

#worked[An estimate with one moving coefficient][
  Choose $K>=1$ with $abs(a_n)<=K$ for all $n$. Insert and subtract $a_n b$.
  $ abs(a_n b_n-a b) $
  $ <= K abs(b_n-b)+abs(b) abs(a_n-a). $
  Make the first error below $epsilon/(2K)$ and the second below $epsilon/(2(abs(b)+1))$, using the larger threshold. The result is below $epsilon$. This proves $a_n b_n->a b$.
]

If $b_n->b!=0$, eventually $abs(b_n)>abs(b)/2$. Thus $abs(1/b_n-1/b)<=2abs(b_n-b)/b^2$. The reciprocal converges to $1/b$, so the quotient rule follows by multiplication wherever the quotient is eventually defined.

== Order survives with a qualification

Suppose eventually $a_n<=b_n$ and both sequences converge. Then $a<=b$. Otherwise take disjoint bands of radius $(a-b)/3$ around the proposed limits. Eventually $a_n>b_n$, contradicting the hypothesis. Strict inequalities can become equalities in the limit, as $0<1/n$ shows.

If $l_n<=x_n<=u_n$ eventually and both bounds converge to $L$, both are inside any prescribed band around $L$ eventually. The trapped sequence therefore converges to $L$. This squeeze argument proves, for instance, that $sin(n^2)/n->0$ without analyzing the sine values individually.

#worked[Quantifiers in a sequence of averages][
  If $a_n->a$, consider $b_n=(a_1+dots.c+a_n)/n$. Given $epsilon>0$, choose $K$ so each error $abs(a_k-a)$ for $k>K$ is below $epsilon/2$. Keep the finite number $C=sum_(k=1)^K abs(a_k-a)$ fixed. For $n>K$ we have
  $ abs(b_n-a)<=C/n+(n-K)/n dot epsilon/2. $
  Choose $n$ beyond both $K$ and $2C/epsilon$. The first term is then below $epsilon/2$. The order matters. The threshold controlling the finite beginning may depend on the earlier choice of $K$.
]

#practice[
+ Give a threshold proving $(n+1)/(n^2+1)->0$. Use a simple bound valid for all $n>=1$.
+ What does the altered requirement “there exists $N$ such that for every $epsilon>0$ and every $n>=N$, $abs(a_n-L)<epsilon$” mean? Prove your answer.
+ A colleague claims convergence to zero because, for every $epsilon>0$ and every $N$, some $n>=N$ satisfies $abs(a_n)<epsilon$. Give a counterexample and identify the missing quantifier.
+ Prove that if $a_n->0$ and $b_n$ is bounded, then $a_n b_n->0$ even when $b_n$ has no limit.
+ Let $x_n>0$ and $x_n->x>0$. Prove $sqrt(x_n)->sqrt(x)$ by an error inequality. Explain what to do separately if $x=0$.
][
+ The fraction is positive and at most $2n/n^2=2/n$. Any integer $N>2/epsilon$ makes all subsequent terms smaller than $epsilon$.
+ It means eventual equality to $L$. If any $n>=N$ has error $d>0$, choosing $epsilon=d$ contradicts the strict bound. Conversely, exact equality on the tail gives zero error for every positive tolerance.
+ Take $a_n=0$ at even indices and 1 at odd ones. Every tail visits zero, but each also contains a 1. Convergence requires that for each tolerance some tail has *every* term inside the band.
+ Take $K>=1$ with $abs(b_n)<=K$. Once $abs(a_n)<epsilon/K$, the product has magnitude at most $K abs(a_n)<epsilon$. Only boundedness of the second sequence entered the argument.
+ For positive $x$ the error is $abs(x_n-x)/(sqrt(x_n)+sqrt(x))<=abs(x_n-x)/sqrt(x)$. At zero ask instead for $0<x_n<epsilon^2$, which forces the root below $epsilon$.
]

= Completeness in three forms

An iterative calculation may converge even before we know its target. A measurement sequence may oscillate without settling. Can we still extract reliable information? The least upper bound property gives us several ways to recognize or recover convergence.

== Monotone convergence

Suppose $a_(n+1)>=a_n$ and $a_n<=M$ for every $n$. Let $L=sup{a_n:n in NN}$. Given $epsilon>0$, the approximation property gives $N$ with $a_N>L-epsilon$. For all $n>=N$,
$ L-epsilon<a_N<=a_n<=L. $
This proves $a_n->L$. A nonincreasing sequence bounded below converges to its infimum by changing signs. Monotonicity is used to propagate one successful approximation through an entire tail.

#worked[Find the limit without assuming it][
  Put $x_1=0$ and $x_(n+1)=sqrt(2+x_n)$. Induction gives $0<=x_n<=2$ since the update preserves this interval. Also $x_2>x_1$, and the square-root update is increasing, so induction gives $x_(n+1)>=x_n$. Monotone convergence supplies $L$.

  Passing to the limit in $x_(n+1)^2=2+x_n$ gives $L^2=L+2$ because a shift by one index preserves the limit. The only nonnegative solution is 2. Solving the fixed point equation identifies a limit after convergence has been established.
]

== Nested closed intervals

Let $I_n=[a_n,b_n]$ be nonempty bounded closed intervals with $I_(n+1) subset.eq I_n$. Every left endpoint is at most every right endpoint. Indeed, if $j>=k$ then $a_j<=b_j<=b_k$, and if $j<k$ then $a_j<=a_k<=b_k$. Therefore $s=sup{a_n:n in NN}$ lies in every interval. If $b_n-a_n->0$, any two common points differ by at most every width, so $s$ is unique.

#plate[
  #image("../art/real-analysis-nested.svg", width: 95%, alt: "Five nested intervals keep the right, left, right and left halves in turn. A single vertical line crosses all five intervals.")
][Each retained closed half still contains the marked point. Shrinking widths leave room for at most one common point.]

#worked[Bolzano–Weierstrass theorem][
  Every bounded real sequence has a convergent subsequence. Start with a closed interval containing all terms. Halve it and retain a closed half containing terms at infinitely many indices. At least one half qualifies since two finite sets of indices cannot exhaust $NN$.

  Repeat. The intervals have widths tending to zero, so they share a unique point $s$. In the $k$th retained interval pick a term $x_(n_k)$ with $n_k>n_(k-1)$ after the first choice. Infinitely many indices remain available each time. The distance $abs(x_(n_k)-s)$ is at most the $k$th width, hence tends to zero.
]

A subsequence always uses strictly increasing indices. Reusing a single early term would make the theorem trivial and useless. A constant subsequence is legitimate when the same value actually occurs at infinitely many different indices.

== A criterion with no proposed target

#idea[Cauchy criterion in $RR$][
  A sequence is Cauchy if for every $epsilon>0$ there is an $N$ with $abs(x_m-x_n)<epsilon$ for all $m,n>=N$. A real sequence converges if and only if it is Cauchy.
]

A convergent sequence is Cauchy by putting both late terms within $epsilon/2$ of the limit and using the triangle inequality. Conversely, a Cauchy sequence is bounded. With tolerance 1, every term in a suitable tail is within 1 of its first member. The finite beginning is harmless. Bolzano–Weierstrass gives a subsequence converging to some $L$.

For a given $epsilon$, choose a Cauchy threshold $N$ for $epsilon/2$. Choose one subsequence term $x_(n_k)$ with $n_k>=N$ and $abs(x_(n_k)-L)<epsilon/2$. Then for every $n>=N$,
$ abs(x_n-L)<=abs(x_n-x_(n_k))+abs(x_(n_k)-L)<epsilon. $
The one well-placed term connects the unknown tail to the known subsequence limit.

#worked[Control all later changes at once][
  Suppose $abs(x_(n+1)-x_n)<=2^(-n)$. For $m>n$, the triangle inequality and a geometric sum give
  $ abs(x_m-x_n)<=sum_(k=n)^(m-1) 2^(-k)<2^(1-n). $
  This tends to zero independently of $m$, proving the Cauchy condition. A bound on successive changes alone must be summed before it controls an arbitrary pair.
]

#practice[
+ Prove that $x_1=1$, $x_(n+1)=(x_n+6)/3$ produces a convergent sequence and identify the limit.
+ Give nested nonempty open intervals with lengths tending to zero and empty intersection. Locate the failed step of the closed-interval proof.
+ Show that if a Cauchy sequence has a subsequence tending to 5, every term sufficiently far out lies within 0.01 of 5.
+ The successive changes of $s_n=sum_(k=1)^n 1/k$ tend to zero. Use $s_(2n)-s_n$ to show the sequence fails the Cauchy condition.
+ Suppose $abs(x_(n+1)-x_n)<=3(2/3)^n$. Bound the distance from $x_n$ to its eventual limit and justify existence.
][
+ The interval $[1,3]$ is preserved. Within it $(x+6)/3-x=2-2x/3>=0$, so the sequence is nondecreasing and bounded. Its limit satisfies $3L=L+6$, giving 3.
+ Take $(0,1/n)$. Every positive point is eventually too large, and zero never belongs. The supremum of the left endpoints is zero, a point excluded by the open intervals.
+ Choose $N$ making all pairwise tail distances less than 0.005. Fix a subsequence term with index at least $N$ and distance below 0.005 from 5. Every term of the tail is within $0.005+0.005=0.01$ of 5 by the triangle inequality, with strict inequalities.
+ There are $n$ terms from $1/(n+1)$ to $1/(2n)$, each at least $1/(2n)$. Hence $s_(2n)-s_n>=1/2$ for every $n$. Tolerance $1/2$ fails in every tail.
+ The total from index $n$ through any later index is bounded by the geometric tail $3(2/3)^n/(1-2/3)=9(2/3)^n$, tending to zero. Cauchy completeness gives a limit $L$. Letting the later index tend to infinity gives $abs(x_n-L)<=9(2/3)^n$.
]

= What survives in the tails

A bounded sequence may have many subsequential limits. For $x_n=(-1)^n (1+1/n)$ the even terms approach 1 from above and the odd terms approach $-1$ from below. Can we find the highest and lowest limiting values without guessing the right indices?

#plate[
  #image("../art/real-analysis-limsup.svg", width: 96%, alt: "Even terms descend toward 1 from above. Odd terms increase toward minus 1 from below. The gap between the two rows persists.")
][The extreme values of the whole list occur early. The highest and lowest repeated limiting behaviors are visible much farther along.]

== Take bounds after discarding the beginning

For each $N$, let
$ U_N=sup{x_n:n>=N}, quad L_N=inf{x_n:n>=N}. $
As the tail gets smaller, its supremum cannot increase and its infimum cannot decrease. For bounded $x_n$ both new sequences are bounded, so monotone convergence applies.

#idea[Upper and lower limits][
  For a bounded real sequence define
  $ limsup_(n->infinity) x_n=lim_(N->infinity) U_N=inf_N U_N, $
  $ liminf_(n->infinity) x_n=lim_(N->infinity) L_N=sup_N L_N. $
  Since $L_N<=U_N$, the lower limit never exceeds the upper one.
]

In the opening example the supremum of each tail is its first even-indexed value, whereas the infimum is its first odd-indexed value. Thus the upper limit is 1 and the lower is $-1$. In other examples a tail supremum need not be attained. For $x_n=1-1/n$, every tail has supremum 1, even though no term equals 1.

== A practical characterization

Write $s=limsup x_n$. For every $epsilon>0$ the following two statements hold.

- Eventually every term is less than $s+epsilon$, because some $U_N<s+epsilon$.
- Infinitely many terms exceed $s-epsilon$. Otherwise an entire tail would have supremum at most $s-epsilon$, contradicting $U_N>=s$.

Conversely these properties force the upper limit to equal $s$. The first gives $inf_N U_N<=s+epsilon$, while the second gives $U_N>=s-epsilon$ for every $N$. Let $epsilon$ decrease to zero.

#worked[Realize the upper limit as a subsequence][
  For $k=1,2,dots.c$, choose an index later than the one previously chosen and late enough that all terms are below $s+1/k$. Among those late terms choose one above $s-1/k$. That is possible by the second property. The resulting subsequence lies within $1/k$ of $s$.

  Any convergent subsequence has limit at most $s$, since eventually it also lies below $s+epsilon$ for each $epsilon>0$. Hence $s$ is the largest subsequential limit. Changing signs shows the lower limit is the smallest.
]

It follows that a bounded sequence converges exactly when the upper and lower limits coincide. One direction uses that a subsequence of a convergent sequence tends to the same limit. For the other direction, squeeze $L_n<=x_n<=U_n$. The tail width $U_n-L_n$ is another way to measure the Cauchy condition.

== Combine estimates without synchronizing peaks

Suppose $x_n,y_n$ are bounded. Each tail of their sum has supremum no greater than the sum of the separate tail suprema. Taking limits gives
$ limsup (x_n+y_n)<=limsup x_n+limsup y_n. $
The inequality can be strict. With $x_n=(-1)^n$ and $y_n=-x_n$, the sum is identically zero. The separate upper limits add to two. The peaks always occur at different indices.

#worked[Add an error that vanishes][
  If $e_n->0$, the inequality gives $limsup (x_n+e_n)<=limsup x_n$. Apply the same inequality to $(x_n+e_n)+(-e_n)$ for the reverse bound. Thus adding a vanishing error leaves the upper limit unchanged. Negation gives the corresponding fact for the lower limit.
]

== A scattered set of spikes

Set $x_n=2+1/n$ at square indices and $x_n=-1/n$ elsewhere. Square indices become farther apart, but every tail contains infinitely many of them. The square subsequence has limit 2 and the other terms tend to zero. For large $n$ all terms lie within a small tolerance of one of these two levels. Consequently the upper limit is 2 and the lower is zero. Frequency and persistence in every tail answer different questions.

#worked[A threshold hidden in an upper limit][
  Suppose a bounded nonnegative sequence $r_n$ has upper limit $s<1$. Choose $q=(1+s)/2$. The eventual upper bound property gives $r_n<q$ for every sufficiently large $n$. If $a_(n+1)=r_n a_n$ with $a_1>=0$, then from a suitable $N$ onward $0<=a_(N+k)<=a_N q^k$. Since $0<q<1$, the geometric bound forces convergence to zero. Occasional large earlier multipliers only change the starting constant.
]

#practice[
+ Determine both limits for $x_n=cos(n pi/2)+1/n$. List every subsequential limit.
+ Prove $liminf x_n=-limsup(-x_n)$ from the definitions.
+ If a bounded sequence has exactly one subsequential limit, must it converge? Prove your answer.
+ Give two bounded sequences with $limsup x_n=limsup y_n=1$ and $limsup(x_n+y_n)=1$. Compare with synchronized peaks.
+ Show that a bounded sequence is Cauchy exactly when $U_N-L_N->0$. Account for suprema and infima that are never attained.
][
+ The cosine values repeat $0,-1,0,1$. The four residue classes modulo four give limits $0,-1,0,1$ because the added error vanishes. Any convergent subsequence has an infinite subcollection in some one class, forcing its limit to be one of these. The lower limit is $-1$ and the upper is 1.
+ The supremum of the negatives in each tail equals the negative of its infimum. Taking the limit of this equality gives $limsup(-x_n)=-liminf x_n$.
+ Yes. Both the largest and smallest subsequential limits are attained by subsequences, so they are the same. The squeeze between the tail bounds gives convergence.
+ Let $x_n$ be one on even indices and zero otherwise, and put $y_n=1-x_n$. Both upper limits are one but their sum stays at one. Taking $y_n=x_n$ instead would synchronize the high terms and give upper limit two.
+ If the widths tend to zero, every pair in a late tail differs by at most that width. Conversely, choose a Cauchy threshold for $epsilon/2$. For any $m$ in that tail, $x_n<=x_m+epsilon/2$ for all $n>=N$. Taking the supremum over $n$ and then the infimum over $m$ gives $U_N<=L_N+epsilon/2$, requiring no attainment.
]

= From neighborhoods to compactness

Imagine covering a closed interval with open intervals of many sizes. Around each point someone supplies one interval, perhaps microscopic. Can a finite selection cover everything? A positive answer lets us turn infinitely many local estimates into a single global one.

== Open and closed sets

For $r>0$, the open ball on the line is $B(x,r)=(x-r,x+r)$. A set $U subset.eq RR$ is *open* when each $x in U$ has some ball $B(x,r) subset.eq U$. A set $F$ is *closed* when its complement is open. Both the empty set and the entire line are open and closed. The interval $[0,1)$ is neither in $RR$.

Arbitrary unions of open sets are open. A point in the union belongs to some member, so a ball inside that member suffices. Finite intersections of open sets are open because at a common point we may take the least of finitely many positive radii. Infinite intersections can behave differently. The intersection of all $(-1/n,1/n)$ is the singleton ${0}$, which contains no positive-radius ball.

#worked[Detect a closed set by sequences][
  A set $F$ is closed exactly when every convergent sequence in $F$ has its limit in $F$. If a limit lay outside a closed $F$, a ball about it would miss $F$, contradicting convergence.

  Conversely, suppose the complement is not open. Some $x$ outside $F$ then has every ball meeting $F$. Choose $x_n in F$ with $abs(x_n-x)<1/n$. These terms converge to $x$ outside $F$, contradicting the sequential property.
]

== A finite selection

#plate[
  #image("../art/real-analysis-cover.svg", width: 96%, alt: "Four staggered open intervals overlap to cover the closed interval from 0 to 1, extending beyond both endpoints.")
][Open intervals may extend beyond the set being covered. Their overlaps let the endpoints of one interval be covered by another.]

#idea[Compactness][
  An open cover of $K$ is a family of open sets whose union contains $K$. The set $K$ is compact if every open cover has a finite subcover, a finite selection of members that still covers $K$.
]

#worked[Every closed bounded interval is compact][
  Suppose a cover of $[a,b]$ has no finite subcover. Bisect the interval. At least one closed half has no finite subcover from this family, since otherwise joining two finite selections covers the original. Keep such a half and repeat.

  The nested intervals have widths tending to zero. Their common point $x$ belongs to a cover member $U$. Openness supplies $B(x,r) subset.eq U$ for some $r>0$. As soon as a retained interval has width below $r$, it lies entirely in this ball because it contains $x$. One member covers it, contradicting its selection.
]

== Characterize compact sets on the line

If $K$ is closed and bounded, enclose it in $[a,b]$. Add the open complement of $K$ to any cover of $K$. The enlarged family covers the interval, so finitely many members suffice. Discard the added complement if selected. It covered no point in $K$.

Conversely, compact $K$ is bounded because the intervals $(-n,n)$ cover it and any finite selection fits in the largest selected interval. To prove closedness, fix $x$ outside $K$. The open sets
$ U_n={y in RR:abs(y-x)>1/n} $
cover $K$ and increase with $n$. A finite selection therefore places all of $K$ in some $U_N$, leaving a ball about $x$ disjoint from $K$. The empty set is closed directly.

#idea[Heine–Borel theorem on $RR$][
  A subset of the real line is compact exactly when it is closed and bounded. In particular every sequence in a compact set has a subsequence converging to a point of that set, by Bolzano–Weierstrass and closedness.
]

The missing endpoint in $(0,1]$ causes an actual obstruction. The intervals $(1/n,2)$ for $n>=2$ cover it. Any finite selection leaves out some sufficiently small positive point. A bounded set can therefore fail the finite-cover property.

#practice[
+ Prove the union of finitely many closed sets is closed. Give a countable union of closed sets that is open and nonempty but not closed.
+ Decide whether ${0} union {1/n:n in NN}$ is compact. Prove your answer using an open cover directly.
+ Show that a compact subset of $RR$ contains its supremum if nonempty.
+ Prove that if every sequence in $K subset.eq RR$ has a subsequence converging to a point of $K$, then $K$ is compact.
+ Let $K_1 supset.eq K_2 supset.eq dots.c$ be nonempty compact sets. Prove their intersection is nonempty without assuming the sets are intervals.
][
+ Take complements. A finite intersection of open sets is open. For an infinite union use $[1/n,1-1/n]$ for $n>=2$. Their union is $(0,1)$, since any point strictly inside has positive distance to both endpoints.
+ A cover member containing zero contains some ball around zero and hence all but finitely many reciprocals. Choose one member for each remaining point. These finitely many sets cover the whole set.
+ Compactness gives boundedness and closedness. For $s=sup K$, choose $x_n in K$ with $s-1/n<x_n<=s$. Then $x_n->s$, so closedness gives $s in K$.
+ If unbounded, pick $x_n$ with $abs(x_n)>n$. No subsequence converges. If not closed, there is a sequence in $K$ converging to an outside point, and all its subsequences have that same limit. Thus $K$ is closed and bounded and therefore compact.
+ Choose $x_n in K_n$. All lie in $K_1$, so some subsequence converges to $x in K_1$. For fixed $j$, all sufficiently late subsequence terms belong to $K_j$. Its closedness gives $x in K_j$. This holds for every $j$.
]

= Continuity tested by sequences

Can one badly chosen path to a point destroy a limit? On the line a sequence of inputs can capture every failure of continuity, even one hidden in a sparse exceptional set. This turns a local definition into a practical method of proof.

== The two definitions

Let $D subset.eq RR$ and $a in D$. We say $f:D -> RR$ is continuous at $a$ if for every $epsilon>0$ some $delta>0$ has the property
$ x in D, quad abs(x-a)<delta quad ==> quad abs(f(x)-f(a))<epsilon. $
A limit $lim_(x->a) f(x)=L$ instead compares with $L$ and requires $0<abs(x-a)<delta$. For a limit we assume $a$ is an accumulation point of $D$, meaning every ball around $a$ contains some point of $D$ different from $a$. Continuity at an isolated point of the domain holds automatically.

#worked[Sequential criterion][
  If $f$ is continuous at $a$ and $x_n in D$ tends to $a$, choose a radius for a given $epsilon$ and use convergence to put all late inputs inside it. Thus $f(x_n)->f(a)$.

  Conversely, failure of continuity means that some $epsilon_0>0$ defeats every input radius. For radius $1/n$ choose $x_n in D$ with $abs(x_n-a)<1/n$ and $abs(f(x_n)-f(a))>=epsilon_0$. These inputs approach $a$ while the outputs fail to approach $f(a)$. This proves the equivalence.
]

For example, take $f(x)=sin(1/x)$ on $x!=0$. The inputs $1/(pi/2+2n pi)$ and $1/(3pi/2+2n pi)$ both approach zero, yet their images are 1 and $-1$. No choice at zero makes the function continuous there. In contrast $x sin(1/x)$ extends continuously by zero because its magnitude is at most $abs(x)$.

== Preserve compactness under a map

#idea[Continuous image theorem][
  If $K$ is compact and $f:K -> RR$ is continuous, then $f(K)$ is compact. If $K$ is nonempty, $f$ attains a maximum and a minimum.
]

For any sequence $y_n in f(K)$ choose $x_n in K$ with $f(x_n)=y_n$. Compactness gives a subsequence of the inputs converging to $x in K$. Its images converge to $f(x) in f(K)$. Thus every sequence of image points has a subsequence converging inside the image, which characterizes compactness on the line. The image contains both its supremum and infimum. Each comes from at least one input.

#worked[Positive everywhere versus uniformly positive][
  Suppose $f$ is continuous and positive on a nonempty compact $K$. It attains its minimum at $x_0$, and $m=f(x_0)>0$. Now $1/f$ is bounded by $1/m$ throughout $K$. On $(0,1]$, the function $f(x)=x$ is positive everywhere but its reciprocal is unbounded. The domain condition made the minimum attainable.
]

== A different property of intervals

A continuous function on $[a,b]$ takes every value between its endpoint values. To prove this intermediate value theorem, subtract the desired level and change signs if needed, reducing to $f(a)<0<f(b)$. Set
$ S={x in [a,b]: f(x)<=0}, quad c=sup S. $

#plate[
  #image("../art/real-analysis-intermediate.svg", width: 94%, alt: "The graph starts below zero, crosses the axis three times and ends above zero. The last crossing is labeled c.")
][The supremum chooses the rightmost nonpositive point, even if the graph crosses the axis more than once.]

Choose $x_n in S$ approaching $c$ from the approximation property. Continuity gives $f(c)<=0$, in particular $c<b$. If $f(c)<0$, continuity gives a point just to the right of $c$ where $f$ is still negative, contradicting the upper bound. Hence $f(c)=0$.

Compactness ensured attainment of extrema. The interval property ensures no intermediate heights are skipped. A compact domain with a gap need not have this second property. The identity on $[-2,-1] union [1,2]$ is continuous, but its image omits zero.

== A consequence for inverse functions

A continuous injective function on an interval must be strictly monotone. Indeed, for any $a<b<c$, the value $f(b)$ must lie strictly between $f(a)$ and $f(c)$. If it exceeded both, any level between $max(f(a),f(c))$ and $f(b)$ would be hit once on each side by the intermediate value theorem. A valley produces the same contradiction after negating the function.

Now fix two points $a<b$. If $f(a)<f(b)$, the three-point property orders all points to the left, inside, and to the right of this pair. For any further pair, list its points together with $a,b$ in increasing order, omitting duplicates. Every consecutive triple has the same orientation, so the whole finite list is increasing in value. The other initial ordering yields a strictly decreasing function.

#practice[
+ Construct sequences proving that the indicator of the rational numbers is discontinuous at every real point. The indicator equals one on the set and zero outside.
+ Prove that the indicator of the rationals multiplied by $x$ is continuous at exactly one point.
+ A continuous function $f:[0,1]->[0,1]$ maps the interval into itself. Prove it has a fixed point.
+ Suppose $K$ is compact and $f:K->RR$ is continuous and injective. Prove the inverse on $f(K)$ is continuous by a subsequence argument.
+ A continuous function on $RR$ tends to positive infinity as $abs(x)->infinity$. Prove it attains a global minimum.
][
+ For any $a$, choose one rational and one irrational in $(a,a+1/n)$ for each $n$ by density. Both input sequences tend to $a$ and their outputs are respectively all ones and all zeros. They cannot both tend to one common value.
+ At zero the function's magnitude is at most $abs(x)$, proving continuity. At $a!=0$, rational inputs approaching $a$ give outputs tending to $a$, while irrational ones give zero. The two limits disagree.
+ The continuous difference $g(x)=f(x)-x$ satisfies $g(0)>=0$ and $g(1)<=0$. An endpoint zero works immediately. Otherwise the intermediate value theorem gives an interior zero.
+ If $y_n->f(x)$ but $x_n=f^(-1)(y_n)$ fails to tend to $x$, a subsequence stays at least some fixed positive distance from $x$. It has a further subsequence tending to some $z in K$. Continuity gives $f(z)=f(x)$, hence $z=x$ by injectivity, contradicting the distance condition.
+ Choose $R>0$ so $abs(x)>R$ implies $f(x)>f(0)+1$. On $[-R,R]$ the minimum is attained and is at most $f(0)$. Every point outside has greater value, so this minimum is global.
]

= One radius for every input

Suppose you are selecting a sensor resolution before learning the input. An output accuracy of $0.01$ is required. Ordinary continuity allows the input radius to depend on the point being measured. Can you choose one resolution for the entire domain?

#plate[
  #image("../art/real-analysis-uniform.svg", width: 96%, alt: "Two copies of the parabola show a rise of 0.75 from 0.5 to 1 and a rise of 3.65 from 3.4 to 3.9.")
][For $f(x)=x^2$, a step of $0.5$ produces different rises at $x=0.5$ and $x=3.4$. On a bounded interval the worst rise is still controllable.]

#idea[Uniform continuity][
  For every $epsilon>0$ there exists $delta>0$ such that for all $x,y in D$, the inequality $abs(x-y)<delta$ implies $abs(f(x)-f(y))<epsilon$. The choice of $delta$ comes before the choice of both inputs.
]

On $[-R,R]$ with $R>0$, the estimate
$ abs(x^2-y^2)=abs(x-y) abs(x+y)<=2R abs(x-y) $
gives the uniform choice $delta=epsilon/(2R)$. On $RR$, take $x_n=n$ and $y_n=n+1/n$. The input distances approach zero while the squared outputs differ by $2+1/n^2$. Uniform continuity fails.

== A two-sequence test

A function is uniformly continuous exactly when $abs(x_n-y_n)->0$ for pairs of sequences in its domain always implies $abs(f(x_n)-f(y_n))->0$. The forward implication follows by choosing the uniform radius and using the input limit. If uniform continuity fails, choose one $epsilon_0>0$ and for each $n$ take a pair at distance below $1/n$ whose outputs differ by at least $epsilon_0$. These pairs contradict the sequential condition.

#worked[Heine–Cantor theorem][
  Suppose $K$ is compact and $f:K->RR$ is continuous. If uniform continuity failed, take the bad pairs above. A subsequence $x_(n_k)$ tends to $x in K$. Since $abs(x_(n_k)-y_(n_k))->0$, the corresponding $y_(n_k)$ tend to $x$ too. Continuity makes both output subsequences tend to $f(x)$. Their difference cannot stay at least $epsilon_0$ in magnitude. Thus $f$ is uniformly continuous.
]

Compactness is sufficient. Many functions also obey uniform estimates on unbounded domains. A *Lipschitz* function satisfies $abs(f(x)-f(y))<=K abs(x-y)$ with a single finite $K>=0$. A choice $delta=epsilon/(K+1)$ proves uniform continuity. The mean value theorem makes any differentiable function with bounded derivative on an interval Lipschitz there.

#worked[A weaker but uniform estimate][
  For $x>=y>=0$,
  $ x-y=(sqrt(x)-sqrt(y))(sqrt(x)+sqrt(y)) $
  $ >= (sqrt(x)-sqrt(y))^2. $
  Therefore $abs(sqrt(x)-sqrt(y))<=sqrt(abs(x-y))$ for all nonnegative inputs. A single $delta=epsilon^2$ works on the whole half-line. A Lipschitz constant would have to exceed or equal $sqrt(x)/x=1/sqrt(x)$ for every $x>0$, impossible near zero.
]

== Extend a function to missing points

Uniform continuity sends Cauchy sequences to Cauchy sequences. Given an output tolerance, choose a uniform input radius. Beyond a suitable index all pairwise input distances are below the radius, hence all pairwise output distances meet the tolerance.

Suppose $D$ is dense in $[a,b]$ and $f:D->RR$ is uniformly continuous. For any $x in [a,b]$ choose a sequence $x_n in D$ tending to $x$. Define
$ F(x)=lim_(n->infinity) f(x_n). $
The limit exists by the Cauchy property and completeness of $RR$. A second sequence approaching the same $x$ has distances to the first tending to zero, so the output limits agree. At points of $D$ the constant sequence verifies $F=f$.

To check uniform continuity of $F$, take a radius $delta$ for $f$ at tolerance $epsilon/2$. If $abs(x-y)<delta$, approximating sequences eventually satisfy $abs(x_n-y_n)<delta$. Passing to the limit gives $abs(F(x)-F(y))<=epsilon/2<epsilon$. Any continuous extension must agree with these same limits, proving uniqueness.

#worked[Why extension can fail][
  The function $sin(1/x)$ on $(0,1]$ is continuous at every point of its domain. The sequences giving outputs 1 and $-1$ near zero can be interleaved to form one Cauchy sequence of inputs. Its image alternates between two values two units apart. Thus the function fails to preserve Cauchy sequences and cannot extend continuously to zero.
]

#practice[
+ Prove $f(x)=1/x$ is uniformly continuous on $[1,infinity)$ but fails on $(0,1]$. Give both an estimate and a pair of sequences.
+ Let $f$ be uniformly continuous on $(0,1)$. Prove it is bounded by extending to the endpoints.
+ Show that two bounded uniformly continuous functions on the same domain have uniformly continuous product. Give a counterexample if boundedness is omitted.
+ Does $f(x)=sin(x^2)$ have uniform continuity on $RR$? Compare square roots of two arithmetic progressions of angles.
+ Let $f$ be uniformly continuous on $RR$. Prove there are constants $A,B>=0$ with $abs(f(x))<=A+B abs(x)$ for all $x$.
][
+ For $x,y>=1$, $abs(1/x-1/y)=abs(x-y)/(x y)<=abs(x-y)$. Near zero take $x_n=1/n$, $y_n=1/(n+1)$. Their distance tends to zero but the reciprocal values differ by one.
+ The open interval is dense in its closure. Its uniform extension to $[0,1]$ is continuous and bounded by compactness. The original restriction shares that bound.
+ If both magnitudes are bounded by $M>=1$, the product difference is at most $M abs(f(x)-f(y))+M abs(g(x)-g(y))$. Use the smaller radius for tolerance $epsilon/(2M)$ for each factor. On $RR$ the two identity factors are uniformly continuous and their product $x^2$ is not.
+ Take $x_n=sqrt(2pi n)$ and $y_n=sqrt(2pi n+pi/2)$. Rationalizing their difference gives $(pi/2)/(x_n+y_n)->0$ while their sine-of-square outputs are 0 and 1. This rules out uniform continuity.
+ Choose a radius $delta$ for tolerance one. Split the segment from 0 to $x$ into $m$ equal pieces with $abs(x)/delta<m<=abs(x)/delta+1$. Every step changes the value by less than one. Summing gives $abs(f(x))<=abs(f(0))+1+abs(x)/delta$.
]

= How irregular can a derivative be?

The derivative of a polynomial is continuous. A differentiable function can have a derivative that oscillates indefinitely near a point. Can it have a derivative that jumps directly from one value to another? The answer requires a theorem that survives the loss of continuity of the derivative.

== Differentiability is an approximation statement

At an interior point $a$, differentiability with derivative $m$ means
$ f(a+h)=f(a)+m h+r(h), quad lim_(h->0) r(h)/h=0. $
We abbreviate the remainder by $r(h)=o(h)$. The approximation implies continuity at $a$. The slope is unique because if two such approximations existed, subtraction followed by division by $h$ would force their slopes to agree.

#worked[A differentiable function with a rough derivative][
  Put $f(x)=x^2 sin(1/x)$ for $x!=0$ and $f(0)=0$. At zero the difference quotient is $h sin(1/h)$, tending to zero. Away from zero,
  $ f'(x)=2x sin(1/x)-cos(1/x). $
  Along $x_n=1/(2pi n)$ the derivative equals $-1$. Along $y_n=1/((2n+1)pi)$ it equals 1. Thus $f'$ does not approach $f'(0)$.
]

#plate[
  #image("../art/real-analysis-oscillate.svg", width: 97%, alt: "The cosine of one over x swings between minus 1 and 1 for positive x. The crests crowd together as x approaches zero.")
][The term $cos(1/x)$ oscillates more rapidly near zero. The formula for $f'$ contains its negative, plus a term that tends to zero. Only a finite portion of the oscillation is drawn.]

The derivative is nevertheless bounded on $[-1,1]$, so $f$ is Lipschitz there. A bounded derivative can control finite changes even while it fails to vary continuously.

== An extremum forces a zero slope

If a differentiable function has a local minimum at an interior point, right-hand difference quotients are nonnegative and left-hand ones nonpositive for sufficiently small steps. Their common limit is zero. A local maximum follows by negation.

Suppose $a<b$ and $f$ is continuous on $[a,b]$, differentiable inside, with $f(a)=f(b)$. The extreme value theorem gives a maximum and a minimum. Unless $f$ is constant, one of them differs from the common endpoint value and occurs inside. Thus some $c in (a,b)$ has $f'(c)=0$. This is Rolle's theorem. Applying it after subtracting the secant line gives the mean value identity
$ f(b)-f(a)=f'(c)(b-a). $

#idea[Darboux's theorem for derivatives][
  If $f$ is differentiable on an open interval containing $[a,b]$, then $f'$ takes every value between $f'(a)$ and $f'(b)$ somewhere on $[a,b]$.
]

#worked[Tilt the graph until the target is zero][
  Suppose $f'(a)<lambda<f'(b)$, and put $g(x)=f(x)-lambda x$. Then $g'(a)<0$ and $g'(b)>0$. For a small positive $h$, $g(a+h)<g(a)$ by the sign of the difference quotient. Likewise for small negative $h$, $g(b+h)<g(b)$. Neither endpoint minimizes $g$.

  Continuity on the compact interval supplies a minimizing point, necessarily interior. There $g'=0$, giving $f'=lambda$. Reverse the derivative ordering by applying the proof to $-f$. Endpoint equalities are immediate.
]

In particular a derivative cannot have an ordinary jump. If its left and right limits differed, choose an intermediate value different from the derivative at the point. Close enough on either side this value is never attained. Yet Darboux's theorem demands it between a nearby pair of opposite-side readings.

== A removable defect in a derivative

Suppose $f$ is continuous at $a$, differentiable on a punctured neighborhood, and $f'(x)->L$ as $x->a$. For each small nonzero $h$, apply the mean value theorem on the segment between $a$ and $a+h$. Some interior $c_h$ satisfies
$ (f(a+h)-f(a))/h=f'(c_h). $
Since $abs(c_h-a)<abs(h)$, the right side tends to $L$. Therefore $f'(a)$ exists and equals $L$. Removing continuity of $f$ at the central point loses the conclusion.

#practice[
+ For $g(x)=x^3 sin(1/x)$ off zero and $g(0)=0$, show $g'$ is continuous at zero. Does $g''(0)$ exist?
+ Construct a function whose derivative is zero away from one point, with no derivative there. Explain which hypothesis of the removable-defect argument fails.
+ Suppose $f'$ takes only integer values on an open interval. Must $f$ be affine there, meaning $f(x)=m x+c$ for constants $m,c$? Prove your answer.
+ If $abs(f'(x)-2)<=0.1$ on $(0,3)$ and $f$ is continuous on $[0,3]$, bound $abs(f(3)-f(0)-6)$.
+ Suppose a differentiable $f$ satisfies $f(0)=f(1)=f(2)$. If $f''$ exists on an open interval containing $[0,2]$, show $f''$ vanishes somewhere inside.
][
+ The quotient at zero is $h^2 sin(1/h)->0$. Away from zero $g'=3x^2 sin(1/x)-x cos(1/x)->0$, so $g'$ is continuous. But $frac(g'(h),h)=3h sin(1/h)-cos(1/h)$ has no limit, as the two displayed sequences demonstrate. Thus $g''(0)$ fails to exist.
+ Set $f(x)=0$ away from zero and $f(0)=1$. Then $f'$ vanishes off zero but the central quotient is $-1/h$. Continuity at zero fails.
+ Yes. Two distinct integer values would force every intermediate value, including a noninteger, by Darboux's theorem. Hence $f'$ is a constant $m$ and the mean value theorem makes $f(x)=m x+c$.
+ Apply the mean value theorem to $g(x)=f(x)-2x$. Its derivative has magnitude at most 0.1, so the absolute change over length three is at most 0.3.
+ Rolle's theorem supplies $c_1 in (0,1)$ and $c_2 in (1,2)$ with $f'(c_1)=f'(c_2)=0$. Since $f'$ is differentiable and therefore continuous, apply Rolle's theorem to it on $[c_1,c_2]$ to obtain an interior zero of $f''$.
]

= Taylor's theorem and a flat function

If you know every derivative of a function at zero, do you know its values nearby? Polynomials encourage a yes. The decisive issue is how the remainder behaves when the order grows, with the evaluation point held fixed.

== Repeated use of Rolle's theorem

For a function with $n$ derivatives at $a$, form
$ P_(n)(t)=sum_(k=0)^n frac(f^((k))(a),k!) (t-a)^k, $
where $f^((0))=f$ and $0! = 1$. This polynomial and $f$ agree at $a$ through derivative order $n$. To control the difference at a second point $x!=a$, choose a multiple of $(t-a)^(n+1)$ that cancels the difference there.

#worked[The Lagrange remainder][
  Assume $f$ has $n+1$ continuous derivatives on an interval containing $a,x$. Set
  $ C=frac(f(x)-P_(n)(x),(x-a)^(n+1)), $
  $ H(t)=f(t)-P_(n)(t)-C(t-a)^(n+1). $
  Then $H(x)=H(a)=0$ and $H^((j))(a)=0$ for $1<=j<=n$. Rolle's theorem gives an interior zero of $H'$. Using this zero together with $H'(a)=0$ gives a zero of $H''$. Continue until $H^((n+1))(xi)=0$ at a point strictly between $a$ and $x$.

  The polynomial of degree at most $n$ disappears under $n+1$ differentiations. We get $f^((n+1))(xi)=(n+1)! C$. Substituting for $C$ proves the formula.
]

#idea[Taylor's theorem][
  With the preceding hypotheses, some $xi$ between $a$ and $x$ satisfies
  $ f(x)-P_(n)(x)=frac(f^((n+1))(xi),(n+1)!) (x-a)^(n+1). $
  A bound $M$ on the absolute derivative throughout the segment gives error at most $M abs(x-a)^(n+1)/(n+1)!$.
]

== Two limits to distinguish

For fixed $n$, a bounded next derivative gives an error of order $abs(x-a)^(n+1)$ as $x->a$. For fixed $x$, the derivative bound may itself depend on $n$. The approximation represents the function by a power series at $x$ only if the error tends to zero as $n->infinity$.

For $e^x$ centered at zero all derivatives equal the same function, so $M=e^abs(x)$ works for every order on the segment. The factor $abs(x)^(n+1)/(n+1)!$ vanishes at $x=0$. For each $x!=0$ it tends to zero because its next-to-current ratio is eventually below $1/2$. Thus the exponential equals its Taylor series everywhere.

== A smooth function with zero Taylor series

Define $f(x)=e^(-1/x^2)$ for $x>0$ and $f(x)=0$ for $x<=0$. We claim $f$ has derivatives of every order, all zero at the origin, even though every positive input gives a positive output.

#plate[
  #image("../art/real-analysis-flat.svg", width: 96%, alt: "A curve is flat at height zero on the left. It climbs on the right, while the dashed line for every Taylor approximation stays at zero.")
][All the Taylor polynomials at zero lie on the horizontal axis. Every neighborhood of zero contains inputs where the curve is above that axis.]

First, for every nonnegative integer $m$,
$ lim_(x->0^+) x^(-m)e^(-1/x^2)=0. $
Set $t=1/x$. For any integer $k>m/2$, positivity of the exponential series gives $e^(t^2)>=t^(2k)/k!$. Hence $0<=t^m e^(-t^2)<=k! t^(m-2k)->0$ as $t->infinity$.

#worked[An induction that also checks the join][
  On $x>0$, every derivative has form $P(1/x)e^(-1/x^2)$ for a polynomial $P$. The original function uses $P=1$. Differentiation replaces $P(t)$ by $-t^2 P'(t)+2t^3 P(t)$ with $t=1/x$, again a polynomial.

  Suppose the current derivative equals zero at and to the left of zero. To differentiate it at zero, divide its positive-side expression by $x$. This introduces one more factor of $1/x$, still dominated by the exponential as proved above. The negative-side quotient is zero. The next derivative exists at zero and vanishes there. The same domination also gives continuity at the join.
]

A function is real analytic near a point if it agrees there on some neighborhood with a convergent power series centered at that point. Such a series must have the Taylor coefficients, as we will prove by differentiating power series. This example distinguishes smoothness from analyticity.

#practice[
+ Use the degree-one remainder to prove $abs(e^x-1-x)<=e x^2/2$ for $abs(x)<=1$.
+ Find the Taylor polynomial of degree three for $ln(1+x)$ at zero. Bound the remainder on $abs(x)<=1/2$ by a constant times $abs(x)^4$.
+ If $f^((4))$ vanishes on an interval, show $f$ agrees there with a polynomial of degree at most three. Assume four continuous derivatives.
+ Compute the first two derivatives of the flat function on $x>0$ and verify their positive-side limits at zero.
+ Suppose on $abs(t-a)<r$ all derivatives satisfy $abs(f^((k))(t))<=M k! R^(-k)$ with $M,R>0$. Where does the remainder estimate guarantee equality with the Taylor series?
][
+ On the segment from 0 to $x$ the second derivative $e^t$ is at most $e$. The degree-one polynomial is $1+x$. The remainder bound gives the inequality.
+ The polynomial is $x-x^2/2+x^3/3$. The fourth derivative is $-6/(1+x)^4$, with magnitude at most $6 dot 16=96$ on the given interval. Dividing by $4!$ gives a bound $4abs(x)^4$.
+ Fix $a$ in the interval. For any other $x$ there, Taylor's formula of degree three has remainder $f^((4))(xi)(x-a)^4/24=0$. The polynomial centered at $a$ therefore agrees throughout.
+ On the positive side $f'=2x^(-3)e^(-1/x^2)$ and $f''=(4x^(-6)-6x^(-4))e^(-1/x^2)$. Each term tends to zero by exponential domination of fixed inverse powers.
+ For $abs(x-a)<r$ the whole segment obeys the bounds. The order-$n$ error is at most $M(abs(x-a)/R)^(n+1)$. This tends to zero for $abs(x-a)<min(r,R)$. At ratio one the estimate need not shrink.
]

= Integrability through oscillation

A bounded function is measured by rectangular strips. In each strip one observer uses the lowest possible height and another uses the highest. Can their totals be brought arbitrarily close by choosing the cuts? This question detects exactly the Riemann integrable functions.

== Lower and upper sums

Let $f$ be bounded on $[a,b]$, with $a<b$. A partition $P$ consists of $a=x_0<x_1<dots.c<x_n=b$. On $I_i=[x_(i-1),x_i]$ put $m_i=inf f(I_i)$ and $M_i=sup f(I_i)$. Write $Delta x_i=x_i-x_(i-1)$. Define
$ L(f,P)=sum_(i=1)^n m_i Delta x_i, $
$ U(f,P)=sum_(i=1)^n M_i Delta x_i. $

#plate[
  #image("../art/real-analysis-darboux.svg", width: 96%, alt: "Six uneven subintervals carry lower rectangles and extra strips up to the upper rectangles. The strips are thinnest where the graph is nearly flat.")
][The shaded gap on each slice has area equal to its oscillation $M_i-m_i$ times its width. Narrowing troublesome slices can reduce the total gap.]

Adding a cut cannot decrease a lower sum or increase an upper sum. On each smaller interval the infimum is at least the old one and the supremum at most the old one. Given two partitions $P,Q$, their union refines both. Hence
$ L(f,P)<=L(f,P union Q)<=U(f,P union Q)<=U(f,Q). $
Every lower sum lies below every upper sum. Thus $sup_P L(f,P)<=inf_P U(f,P)$. Equality defines Darboux integrability and the common value is the integral.

#idea[Oscillation criterion][
  A bounded function is integrable on $[a,b]$ exactly when for every $epsilon>0$ some partition satisfies $U(f,P)-L(f,P)<epsilon$.
]

If the sums can be brought arbitrarily close, the gap between the two extremal values must be zero. Conversely, if the two values equal $I$, take a lower sum above $I-epsilon/2$ and an upper sum below $I+epsilon/2$. A common refinement works.

== Why this agrees with Riemann sums

Any tagged sum, formed by choosing a sample in each interval, lies between that partition's lower and upper sums. Fix a partition $P$ with small gap and let $Q$ have very small mesh. Insert the finitely many interior cuts of $P$ into $Q$. Where no new cut is needed, keep the old sample. The altered pieces have total width at most the number of inserted cuts times the mesh. Since $abs(f)<=M$, the change in the tagged sum is bounded by twice $M$ times that width. The refined sum lies inside the gap for $P$, proving convergence as the mesh shrinks.

Conversely, if all fine tagged sums approach $I$, choose a fine partition and tags approaching each supremum, then tags approaching each infimum. Since there are finitely many slices, each extremal sum can be approximated as closely as desired. Both sums must be close to $I$, giving the oscillation criterion.

== Two sufficient conditions

#worked[Continuous functions and monotone functions][
  For a continuous function choose a uniform continuity radius at tolerance $epsilon/(2(b-a))$. A partition of smaller mesh makes each oscillation at most that tolerance. Summing against the widths gives total gap at most $epsilon/2$.

  For a nondecreasing function choose equal widths $h=(b-a)/n$. Then
  $ U-L=h sum_(i=1)^n (f(x_i)-f(x_(i-1))) $
  $ = h(f(b)-f(a)) ->0. $
  The proof allows jumps. Negating handles nonincreasing functions.
]

The rational indicator on $[0,1]$ takes values 0 and 1 in every interval of positive width. Its lower sums are zero and upper sums one for every partition. Oscillation on a dense set can also be much less destructive when large values become rare.

#worked[A dense collection of shrinking spikes][
  Set $T(x)=0$ at irrationals in $[0,1]$. At a reduced rational $p/q$ with $q>0$, set $T(p/q)=1/q$. Every lower sum is zero. Choose $N$ so $1/N<epsilon/2$. Only finitely many rational points in $[0,1]$ have denominator at most $N$.

  Enclose these finitely many points in short relative neighborhoods with total length below $epsilon/2$. Use their endpoints in a partition, choosing the interior boundary points irrational so that large spikes never sit on an outside slice. The covered pieces contribute less than $epsilon/2$ because $T<=1$. Every remaining piece has supremum at most $1/N$. Thus the total upper sum is below $epsilon$, giving integral zero.
]

#practice[
+ For $f(x)=x^2$ on $[0,2]$, find the upper-minus-lower gap with $n$ equal intervals. How large must $n$ be to make the gap below 0.01?
+ Prove that changing a bounded integrable function at a single point preserves integrability and the integral.
+ Prove that if $f$ is integrable, then $abs(f)$ is integrable. Does the converse hold?
+ Determine all continuity points of the shrinking-spike function $T$ above.
+ Show that a continuous nonnegative function on $[a,b]$ with integral zero must vanish everywhere. Give a bounded integrable counterexample without continuity.
][
+ The width is $2/n$ and the telescoping height change is four. The gap is $8/n$. Strict inequality requires $n>800$, so 801 intervals suffice.
+ The difference function vanishes except at one point. Confine that point to intervals of arbitrarily small total width using neighboring cuts, with one-sided cuts at an endpoint. Its upper and lower sums approach zero in magnitude. Its tagged sums therefore tend to zero. Add them to the original sums.
+ The reverse triangle inequality gives $abs(abs(u)-abs(v))<=abs(u-v)$. Thus the oscillation of $abs(f)$ on each slice is no larger than that of $f$. Conversely the function taking 1 on rationals and $-1$ on irrationals has constant absolute value but a persistent gap $2(b-a)$.
+ At each rational point nearby irrational values zero prevent continuity. At an irrational $x$ and given $epsilon$, avoid the finitely many rationals with denominator at most some $N>1/epsilon$ by taking a sufficiently small neighborhood. All remaining values have magnitude below $epsilon$.
+ A positive value would, by continuity, give an interval of positive length on which the function exceeds half that value, forcing positive integral. A function equal to one at a single point and zero elsewhere has integral zero without vanishing everywhere.
]

= The derivative of an integral

Let $f$ be Riemann integrable on $[a,b]$ and define $F(x)=integral_a^x f(t) dif t$. We know how to evaluate this accumulation when a convenient antiderivative is available. What does integration do to the regularity of a function that has jumps or isolated spikes?

== Accumulation smooths a bounded input

Linearity, additivity over adjacent intervals, and order preservation follow by taking limits of tagged sums. In particular, for $u<v$ and $abs(f)<=M$,
$ abs(integral_u^v f(t) dif t)<=integral_u^v abs(f(t)) dif t<=M(v-u). $
It follows that $abs(F(v)-F(u))<=M abs(v-u)$, so $F$ is Lipschitz even when $f$ is discontinuous. We use the signed convention $integral_v^u f=-integral_u^v f$.

#plate[
  #image("../art/real-analysis-average.svg", width: 96%, alt: "A horizontal line between inputs 2 and 4 cuts a rising curve. The shortfall on the left balances the excess on the right.")
][The difference quotient of $F$ over $[2,4]$ is the average height of $f$ on that interval. The rectangle at the average height has the same area.]

#worked[The local form of the fundamental theorem][
  Suppose $f$ is continuous at an interior point $c$. For $h!=0$ with $c+h$ in the interval,
  $ (F(c+h)-F(c))/h-f(c) $
  $ =1/h integral_c^(c+h) (f(t)-f(c)) dif t. $
  Given $epsilon>0$, choose $delta$ making the integrand smaller than $epsilon/2$ in magnitude within $delta$ of $c$. For $0<abs(h)<delta$, the integral is bounded in magnitude by $abs(h)epsilon/2$, with the same estimate on the left. Dividing by $abs(h)$ gives an error below $epsilon$. Hence $F'(c)=f(c)$.
]

Changing one value of $f$ leaves all its integrals unchanged. For the function equal to 1 at $c$ and zero elsewhere, $F$ is identically zero and $F'(c)=0!=f(c)$. For a step from 0 to 1 at $c$, the accumulation has a corner there and no derivative. Thus continuity at the point is a useful sufficient condition with two distinct kinds of failure when absent.

== Integrating a derivative

#idea[The evaluation form][
  Suppose $G$ is continuous on $[a,b]$, differentiable inside, and $G'$ extends to a Riemann integrable function $g$ on $[a,b]$. Then
  $ integral_a^b g(t) dif t=G(b)-G(a). $
]

On each slice of a partition the mean value theorem gives $G(x_i)-G(x_(i-1))=g(t_i)Delta x_i$ at some interior tag. Adding gives exactly $G(b)-G(a)$. As the mesh tends to zero these particular tagged sums converge to the integral. This proof uses integrability of the derivative but allows discontinuities in it.

#worked[Recover a derivative despite one discontinuity][
  On $[0,1]$, put $G(x)=x^2 sin(1/x)$ off zero and $G(0)=0$. The derivative extends with $g(0)=0$, but oscillates near zero. Its magnitude is at most three. For a tiny $d>0$, the Darboux gap on $[0,d]$ is at most $6d$, and the derivative is continuous on $[d,1]$. Combining partitions proves integrability. Consequently $integral_0^1 g=sin 1$, without a continuous derivative at zero.
]

== Extending an integral by a limit

For an integrand Riemann integrable on each finite $[a,B]$, define $integral_a^infinity f$ as $lim_(B->infinity) integral_a^B f$ when that limit is finite. The Cauchy criterion says that for every $epsilon>0$, some $R$ must make
$ abs(integral_u^v f)<epsilon quad "whenever" v>u>=R. $
Necessity follows by subtracting two late partial integrals. For sufficiency, take partial integrals at integer endpoints. They form a Cauchy sequence and hence have a real limit. Compare any large real endpoint to the next integer using the same tail estimate. This gives convergence to that limit for arbitrary endpoints.

#worked[Cancellation on a long tail][
  Integration by parts on $[u,v]$ with $v>u>=1$ gives
  $ integral_u^v (sin t)/t dif t=[-(cos t)/t]_u^v-integral_u^v (cos t)/t^2 dif t. $
  The absolute value is at most $1/u+1/v+integral_u^v t^(-2) dif t=2/u$. This bound tends to zero uniformly over all later endpoints. Therefore $integral_1^infinity (sin t)/t dif t$ converges.
]

#practice[
+ For $f(x)=0$ when $x<1$ and $f(x)=2$ when $x>=1$ on $[0,2]$, find $F(x)=integral_0^x f$ and both one-sided slopes at 1.
+ Suppose a continuous $f$ on $[a,b]$ satisfies $integral_a^x f=0$ for every $x$. Show $f$ vanishes throughout, including the endpoints.
+ Show that the accumulation of the shrinking-spike function from the preceding lesson has derivative zero even at the rational points of $(0,1)$.
+ Prove that convergence of $integral_1^infinity abs(f)$ implies convergence of $integral_1^infinity f$, assuming both integrands are locally Riemann integrable.
+ Prove $integral_1^infinity abs(sin t)/t dif t$ diverges by using one interval per half-period. Contrast this with the signed integral.
][
+ The accumulation is zero for $x<=1$ and $2(x-1)$ for $x>=1$. The left slope is zero and the right slope is two. The assigned height at the single switch does not affect the integral.
+ The accumulation is the zero function, whose derivative is zero at every interior point. The local fundamental theorem gives $f=0$ there. Continuity from inside gives zero at each endpoint as well.
+ The function is nonnegative with total integral zero. Every partial integral is therefore between zero and zero, hence zero. Its derivative vanishes everywhere inside, including at points where the integrand is positive.
+ For $v>u$ the absolute signed tail is at most $integral_u^v abs(f)$. The latter is arbitrarily small for all late pairs by the Cauchy criterion. The signed integral therefore satisfies that criterion too.
+ On $[k pi,(k+1)pi]$ with $k>=1$ the integral is at least $2/((k+1)pi)$ because the absolute sine integrates to two there. Summing gives a divergent harmonic lower bound. The signed integral converges by cancellation and is therefore conditionally convergent.
]

= Uniform and pointwise limits

Near $x=1$, the functions $f_n (x)=x^n$ on $[0,1]$ behave like a moving cliff. At each fixed input below one their values tend to zero. At one the value stays one forever. How did continuous curves create a discontinuous limit?

#plate[
  #image("../art/real-analysis-powers.svg", width: 97%, alt: "The powers 1, 2, 5, 15 and 45 of x all connect (0, 0) to (1, 1). Larger powers delay the steep rise until closer to 1.")
][For each fixed $x<1$ the graphs eventually fall close to zero there. For each fixed $n$ some inputs below one still give heights close to one.]

== Two placements of a quantifier

Pointwise convergence of $f_n$ to $f$ on $D$ means $f_n (x)->f(x)$ for each fixed $x in D$. The threshold $N$ can depend on both $x$ and $epsilon$. In uniform convergence the same $N$ works for every input.

#idea[Uniform convergence][
  For each $epsilon>0$ there is an $N$ such that for all $n>=N$ and all $x in D$,
  $ abs(f_n (x)-f(x))<epsilon. $
  Equivalently $sup_(x in D) abs(f_n (x)-f(x))->0$, allowing infinite suprema for early indices.
]

For the equivalence, uniform error below $epsilon/2$ gives supremum at most $epsilon/2$. Conversely a supremum below $epsilon$ bounds each individual error. The factor of two avoids mistaking a strict pointwise bound for a strict supremum bound.

For the powers, take $x_n=2^(-1/n)<1$. The error there is $1/2$ for every $n$, ruling out uniform convergence on $[0,1]$. On $[0,r]$ with $0<r<1$ the supremum is $r^n$, tending to zero. Uniform convergence depends on the specified domain.

== What survives the limit?

#worked[Preservation of continuity][
  Suppose every $f_n$ is continuous at $a$ and $f_n$ converges uniformly to $f$. For a given $epsilon$, fix one index $n$ with uniform error below $epsilon/3$. Use continuity of this one function to find a radius such that $abs(f_n (x)-f_n (a))<epsilon/3$ inside it. Then
  $ abs(f(x)-f(a))<= abs(f(x)-f_n (x)) $
  $ +abs(f_n (x)-f_n (a))+abs(f_n (a)-f(a))<epsilon. $
  The choice of a single approximating function before the radius is what makes the proof work.
]

If $f_n$ are Riemann integrable on $[a,b]$ and converge uniformly to $f$, then $f$ is bounded by comparison to one sufficiently close bounded function. If the uniform error to that function is at most $eta$, the oscillation of $f$ on each slice is at most the oscillation of $f_n$ plus $2eta$. Choose $eta$ with $2eta(b-a)<epsilon/2$ and a partition making the gap for $f_n$ below $epsilon/2$. The gap for $f$ is below $epsilon$, giving integrability.

Now the integral error satisfies
$ abs(integral_a^b f_n - integral_a^b f) $
$ <=(b-a) sup_(x in [a,b]) abs(f_n (x)-f(x)). $
This tends to zero. The proof covers integrable approximants with discontinuities.

== A fixed area that moves out of sight

#plate[
  #image("../art/real-analysis-spikes.svg", width: 96%, alt: "Three triangles share the left vertex at zero. Their right endpoints are 1, one half and one quarter. Their heights double from 2 to 4 to 8.")
][For $n=2,4,8$ the triangular peaks move toward zero and grow taller. Each triangle has area one.]

On $[0,1]$ let $g_n$ be linear between $(0,0)$, $(1/n,n)$ and $(2/n,0)$, then zero up to 1, for $n>=2$. Every fixed positive $x$ eventually lies to the right of the triangle, and $g_n (0)=0$. Thus $g_n$ tends pointwise to zero. Yet $integral_0^1 g_n=1$ for every $n$. The error peak moves with $n$, exactly what pointwise testing misses.

#worked[A moving peak that is harmless][
  Put $h_n (x)=x^n (1-x)$ on $[0,1]$. Its derivative is $x^(n-1)(n-(n+1)x)$, so the maximum occurs at $n/(n+1)$. The maximum height is
  $ (n/(n+1))^n 1/(n+1)<=1/(n+1). $
  Although the peak moves, its height tends to zero. We have uniform convergence and convergence of the integrals to zero.
]

#practice[
+ Determine the pointwise limit of $f_n (x)=(n x)/(1+n x)$ on $[0,1]$. Is convergence uniform on $[0,1]$ or on $[1/3,1]$?
+ Prove uniform convergence of $sin(n x)/n$ to zero on $RR$. Do the derivatives converge pointwise at zero to the derivative of the limit?
+ On $[0,1]$, investigate pointwise and uniform convergence of $g_n (x)=(n x)/(1+n^2 x^2)$. Locate the largest error.
+ Prove a uniform limit of uniformly continuous functions on a common domain is uniformly continuous.
+ Give a sequence of continuous functions on $[0,1]$ converging pointwise but not uniformly to zero, whose integrals still tend to zero. Use triangles if helpful.
][
+ The limit is zero at zero and one at positive inputs. It is discontinuous at zero, ruling out uniform convergence on the full interval. On $[1/3,1]$ the error is at most $1/(1+n/3)$, giving uniform convergence.
+ The magnitude is at most $1/n$ for every real $x$. The derivatives are $cos(n x)$, all equal to 1 at zero, whereas the zero limit has derivative zero.
+ The pointwise limit is zero, directly at zero and by division by $n^2$ elsewhere. With $t=n x$, the inequality $2t<=1+t^2$ gives maximum $1/2$ at $x=1/n$. Thus convergence fails to be uniform.
+ Fix one approximant with uniform error below $epsilon/3$. Its uniform continuity gives a radius making the difference between its values at any close pair below $epsilon/3$. Add the two approximation errors and that middle difference to obtain the desired global estimate.
+ Divide the pictured $g_n$ by $n$. The resulting triangles retain height one, ruling out uniform convergence, and still shrink away from every fixed positive input. Their total areas are $1/n$, tending to zero.
]

= Differentiate a limit with care

The functions $F_n (x)=sin(n x)/n$ converge uniformly to zero on the real line. Yet $F'_n (0)=1$ for all $n$. Why did differentiation lose the limit? A small vertical error can be divided by a much smaller horizontal step. We need direct information about the slopes.

== The uniform Cauchy criterion

A sequence of real-valued functions on $D$ converges uniformly exactly when for every $epsilon>0$ there is an $N$ with
$ abs(f_n (x)-f_m (x))<epsilon $
for every $m,n>=N$ and every $x in D$. A uniform limit gives the estimate by comparing both functions with it. Conversely, each fixed $x$ gives a real Cauchy sequence and hence a value $f(x)$. Choose the common threshold for $epsilon/2$ and let $m$ tend to infinity in the inequality. Then $abs(f_n (x)-f(x))<=epsilon/2$ for all $n>=N$ and all inputs. This is uniform convergence.

Apply the criterion to partial sums $S_N (x)=sum_(k=0)^N u_k (x)$. If $abs(u_k (x))<=M_k$ on $D$ and the nonnegative numerical series $sum_(k=0)^infinity M_k$ converges, every function tail is bounded by the corresponding numerical tail. The latter becomes arbitrarily small. This is the Weierstrass M-test, proving uniform convergence as well as absolute convergence at every input.

#worked[A trigonometric series][
  The series $sum_(k=1)^infinity sin(k x)/k^2$ converges uniformly on $RR$. The majorant $1/k^2$ has a convergent sum, since for $k>=2$ we have
  $ 1/k^2<=1/(k(k-1))=1/(k-1)-1/k. $
  These upper bounds telescope. The series defines a continuous function. Differentiated terms would have majorant $1/k$, whose sum diverges. At zero the differentiated series itself has terms $1/k$ and diverges there.
]

== Recover a function by integrating the slopes

#idea[A sufficient condition for differentiation][
  Let $F_n$ have continuous derivatives on $[a,b]$. Suppose $F_n (c)$ converges at one point $c in [a,b]$, and $F'_n$ converges uniformly to $g$ on the interval. Then $F_n$ converges uniformly to a function $F$ with $F'=g$ on the interior.
]

#plate[
  #image("../art/real-analysis-termwise.svg", width: 96%, alt: "Downward arrows take derivatives from F sub n to its derivative and from F to g. Horizontal arrows show uniform convergence in both rows.")
][Read the bottom arrow as the hypothesis. A single convergent value fixes the vertical constants, and integration supplies the upper arrow.]

The uniform limit $g$ is continuous. Put $A=lim F_n (c)$ and define $F(x)=A+integral_c^x g(t) dif t$. By the fundamental theorem $F'=g$. For every $x$,
$ abs(F_n (x)-F(x))<=abs(F_n (c)-A) $
$ + (b-a) sup_(t in [a,b]) abs(F'_n (t)-g(t)). $
Both terms tend to zero independently of $x$. The value at $c$ is essential. The functions $F_n (x)=n$ have identically zero derivatives but no finite pointwise limit.

== Work strictly inside a power series

Suppose the numerical series $sum_(k=0)^infinity a_k R^k$ converges for a particular $R>0$. Its terms then tend to zero by subtracting consecutive partial sums. In particular $abs(a_k R^k)<=M$ for some finite $M>0$. Fix $0<r<R$ and write $q=r/R$. On $abs(x)<=r$,
$ abs(a_k x^k)<=M q^k, $
$ abs(k a_k x^(k-1))<=(M/R) k q^(k-1) quad (k>=1). $
Both majorants are summable. The second has successive ratio $(1+1/k)q$, eventually bounded by a number strictly between $q$ and 1, so its tail is dominated by a geometric sum. The M-test and the differentiation theorem justify termwise differentiation on the interior.

Repeating on successively smaller intervals around zero gives derivatives of every finite order there and $F^((k))(0)=k! a_k$. Thus a power series representing a function near zero is uniquely determined by its derivatives. This settles why the flat function cannot be analytic at zero.

#worked[What changes at an endpoint?][
  The series $sum_(k=1)^infinity x^k/k^2$ converges uniformly on $[-1,1]$ by the M-test. Its derivative for $abs(x)<1$ is $sum_(k=1)^infinity x^(k-1)/k$. At 1 the formal derivative series is harmonic. The estimates that control the derivative on $[-r,r]$ depend on $r<1$.
]

#practice[
+ Prove uniform convergence of $sum_(k=0)^infinity x^k$ on $[-r,r]$ for $0<r<1$. Give an explicit upper bound for the tail after degree $N$.
+ Use termwise differentiation to obtain $sum_(k=1)^infinity k x^(k-1)$ on $abs(x)<1$.
+ Show $sum_(k=1)^infinity sin(k x)/k^3$ defines a differentiable function on $RR$. Find its derivative.
+ Explain why pointwise convergence of derivatives is too weak using $F_n (x)=sqrt(x^2+1/n)$ on $[-1,1]$.
+ For the endpoint example, prove the left difference quotient at 1 grows without bound. Use only a finite initial segment of the series at a time.
][
+ The absolute tail is bounded by $sum_(k=N+1)^infinity r^k=r^(N+1)/(1-r)$, which tends to zero independently of $x$.
+ Differentiate the geometric identity $sum_(k=0)^infinity x^k=1/(1-x)$ inside any smaller interval. The result is $1/(1-x)^2$ at every input of magnitude below one.
+ The derivative series is $sum_(k=1)^infinity cos(k x)/k^2$, uniformly convergent by the M-test. Every original partial sum vanishes at zero. The differentiation theorem on arbitrary bounded intervals containing zero gives the conclusion everywhere.
+ The derivatives $x/sqrt(x^2+1/n)$ tend to the sign of $x$ away from zero and to zero there. The functions converge uniformly to $abs(x)$ because the error is at most $1/sqrt(n)$. This limit has no derivative at zero.
+ For $0<x<1$, each summand of $(F(1)-F(x))/(1-x)$ is nonnegative. Its first $N$ terms sum to $sum_(k=1)^N (1+x+dots.c+x^(k-1))/k^2$, tending to $sum_(k=1)^N 1/k$ as $x->1^-$. Choose $N$ to put this finite limit above any prescribed height and then take $x$ close enough to 1. The full quotient exceeds that height.
]

= Distances between functions

A sequence of points on a line, a sequence of images on a grid, and a sequence of continuous curves all invite the same question. Do the later objects lie arbitrarily close together? The answer depends on how we measure distance.

#idea[A metric space][
  A metric on a set $X$ assigns a real number $d(x,y)$ to each pair. It is nonnegative, is zero exactly when $x=y$, is symmetric, and satisfies
  $ d(x,z)<=d(x,y)+d(y,z). $
  A set with such a distance is a metric space. The open ball $B(x,r)$ consists of the $y$ with $d(x,y)<r$.
]

For two points of the plane, write $h,k$ for their coordinate differences. Three useful distances are $abs(h)+abs(k)$, $sqrt(h^2+k^2)$, and $max(abs(h),abs(k))$. The triangle inequality for the sum follows by adding the coordinate inequalities. For the maximum it follows by bounding each coordinate separately. The middle distance is ordinary Euclidean distance.

#plate[
  #image("../art/real-analysis-metric.svg", width: 96%, alt: "The distance-one boundaries are a diamond for sum distance, a circle for Euclidean distance and an axis-aligned square for maximum distance.")
][Unit balls under three metrics on the same plane. Each outline represents distance exactly one and is excluded from the open ball.]

Writing the distances as $d_1,d_2,d_infinity$, we have
$ d_infinity<=d_2<=d_1<=2d_infinity. $
Thus a sequence converges in one precisely when it converges in all three. The constants control one distance by another. With other pairs of metrics the notions of convergence can differ.

== Transport the definitions

A sequence in $X$ converges to $x$ when $d(x_n,x)->0$. It is Cauchy when for every $epsilon>0$ there exists $N$ making $d(x_m,x_n)<epsilon$ for all $m,n>=N$. A space is *complete* when every Cauchy sequence in it has a limit belonging to the space.

An open set contains a ball about each of its points. A closed set contains every limit in $X$ of sequences in the set. The proofs of these equivalent formulations for complements carry over from the line using the same balls. A closed subspace of a complete space is complete. Indeed, a Cauchy sequence there also converges in the larger space, and closedness retains its limit.

#worked[An incomplete interval][
  Give $(0,1)$ the usual distance. The sequence $1/(n+1)$ is Cauchy because the real sequence converges to zero. An interval limit would also be a real limit and must therefore equal zero. That point is missing from the space. Completeness requires both a distance and a place for the limiting point.
]

== Continuous curves as points

Let $C([a,b])$ denote the set of continuous real-valued functions on a closed bounded interval. Define the uniform distance
$ d_infinity (f,g)=max_(x in [a,b]) abs(f(x)-g(x)). $
The maximum exists by compactness. Nonnegativity, symmetry and separation follow directly. The pointwise triangle inequality bounds each $abs(f(x)-h(x))$ by $d_infinity (f,g)+d_infinity (g,h)$. Taking the maximum gives the metric triangle inequality.

#worked[Completeness of the uniform metric][
  A Cauchy sequence in this metric satisfies the uniform Cauchy criterion. It has a uniform limit by completeness of $RR$. The uniform limit of continuous functions is continuous, so the limit belongs to $C([a,b])$. Hence this space is complete.
]

Compare with the area distance $d_1 (f,g)=integral_a^b abs(f-g)$ for $a<b$. For continuous functions it is a metric, since a nonzero discrepancy persists throughout a small neighborhood and gives positive integral. We have $d_1<= (b-a)d_infinity$. Small uniform error therefore gives small area error. In the opposite direction a height-one triangular peak of vanishing width keeps its maximum while losing its area.

== A warning about bounded sets

The discrete metric sets $d(x,y)=1$ at distinct points and zero otherwise. Every singleton is a ball of radius $1/2$. Thus every subset is open, hence every subset is also closed. An infinite discrete metric space is bounded, closed in itself, and complete, yet the cover by all singletons has no finite subcover. Closedness and boundedness characterized compactness in $RR$ because of the geometry of that particular space.

#worked[An incomplete metric on the same curves][
  On $[0,1]$ let $f_n$ equal zero up to $1/2$, then rise linearly to one by $1/2+1/n$ and remain one, for $n>=2$. Any two late curves differ only on $[1/2,1/2+1/min(n,m)]$, with discrepancy at most one. They are Cauchy in the area distance.

  If a continuous area limit $f$ existed, its absolute integral on $[0,1/2]$ would vanish, forcing $f=0$ there. On every $[1/2+d,1]$ with $0<d<1/2$ the late curves equal one, forcing $f=1$ there by the same argument. Continuity at $1/2$ is impossible. The choice of distance changes completeness even on a fixed collection of functions.
]

#practice[
+ Verify $d(x,y)=min(1,abs(x-y))$ defines a metric on $RR$. Does it have the same convergent sequences as the usual distance?
+ Prove that every complete subspace of a metric space is closed in that space.
+ For $f_n (x)=x^n$ on $[0,1]$, calculate the uniform distance and area distance to zero. Why does one approach zero while the other does not?
+ Prove that a sequence in a discrete metric space is Cauchy precisely when eventually constant.
+ Prove that continuous functions on $[0,1]$ with $f(0)=0$ form a complete subspace in the uniform distance.
][
+ Symmetry, nonnegativity and separation are immediate. The triangle inequality follows from $min(1,s+t)<=min(1,s)+min(1,t)$ for nonnegative $s,t$, combined with the usual triangle inequality. All balls of radius less than one are unchanged, so convergence is unchanged.
+ If a sequence of subspace points converges in the larger space, it is Cauchy there and in the subspace. Completeness gives a subspace limit. Uniqueness of the ambient limit puts that point in the subspace. Thus the subspace is closed.
+ The maximum is always one at $x=1$, whereas $integral_0^1 x^n dif x=1/(n+1)->0$. Area measures the narrowing region near one as well as its height.
+ Choose tolerance $1/2$. All sufficiently late pairs then have distance zero, so the tail is constant. Conversely a constant tail satisfies every Cauchy tolerance.
+ The uniform limit of functions vanishing at zero also vanishes at zero by pointwise convergence. The subspace is closed in the complete space $C([0,1])$ and therefore complete.
]

= An iteration with a guarantee

Start with $x_0=0$. Repeatedly replace the current number by its cosine in radians. The first few values are approximately $0,1,0.5403,0.8576,0.6543$. The alternation suggests an intersection with the diagonal. Why should this particular iteration find it?

#plate[
  #image("../art/real-analysis-fixed.svg", width: 95%, alt: "From zero, successive vertical and horizontal moves trace shrinking rectangles around the intersection of cosine with the diagonal.")
][Move vertically to the graph of cosine, then horizontally to the diagonal. This makes the last output the next input.]

For $x,y in [0,1]$ the mean value theorem gives $abs(cos x-cos y)<=sin(1) abs(x-y)$, since $abs(sin t)<=sin 1<1$ throughout this interval. Cosine maps the interval to itself. A fixed fraction of the previous distance bounds every new distance.

#idea[Contraction mapping theorem][
  Let $(X,d)$ be a nonempty complete metric space and $T:X->X$ satisfy $d(T x,T y)<=q d(x,y)$ for all $x,y$, where $0<=q<1$. Then $T$ has exactly one fixed point $p$. Starting from any $x_0 in X$, the iterates $x_(n+1)=T x_n$ converge to $p$.
]

== The proof gives two error bounds

Let $D=d(x_1,x_0)$. Repeated application gives $d(x_(k+1),x_k)<=q^k D$ for $k>=1$, and the initial distance is $D$. The triangle inequality bounds the distance from $n$ to $m>n$ by the sum of the intervening steps, giving
$ d(x_m,x_n)<= D sum_(k=n)^(m-1) q^k <= frac(D q^n,1-q). $
For the case $q=0$ the map is constant and the conclusion holds after one step. Otherwise the right side tends to zero with $n$ uniformly in $m$. The iterates are Cauchy. Completeness gives $x_n->p in X$.

The contraction estimate gives continuity. Passing to the limit in $x_(n+1)=T x_n$ yields $p=T p$. If $p'$ is another fixed point then $d(p,p')<=q d(p,p')$, forcing zero distance because $q<1$.

Letting $m$ tend to infinity in the tail estimate yields the first error bound. For an estimate based on a current trial $x$, use
$ d(x,p)<=d(x,T x)+d(T x,T p) $
$ <=d(x,T x)+q d(x,p). $
Thus $d(x,p)<=d(x,T x)/(1-q)$. The residual of one trial certifies its distance from the unknown solution.

#worked[Why strict improvement alone can fail][
  On the complete interval $[1,infinity)$, put $T(x)=x+1/x$. It maps the interval into itself. Its derivative $1-1/x^2$ is nonnegative and strictly less than one at each finite point. The mean value theorem gives $abs(T(x)-T(y))<abs(x-y)$ for distinct inputs. Yet there is no fixed point, since $1/x$ never vanishes. The derivative approaches one, preventing a common contraction factor.
]

== Solve simultaneously at every time

Consider the equation
$ y(t)=1+integral_0^t y(s) dif s, quad 0<=t<=1/2. $
Seeking a solution amounts to finding a fixed point in the space $C([0,1/2])$ with the uniform distance. Define $(T y)(t)$ by the right-hand side. It is continuous for every continuous input $y$, and
$ abs((T y)(t)-(T z)(t))<=t d_infinity (y,z). $
Taking the maximum gives contraction factor $1/2$. Completeness supplies a unique continuous solution.

#worked[Build the solution and certify the result][
  Starting with $y_0 (t)=1$, the first two iterates are $1+t$ and $1+t+t^2/2$. Induction gives $y_n (t)=sum_(k=0)^n t^k/k!$. The initial distance is $1/2$, so the uniform error is at most $2^(-n)$. After ten iterations it is below $0.001$ on the whole interval.

  The fixed point satisfies $y'=y$ by the fundamental theorem and $y(0)=1$ by substitution. The product $e^(-t)y(t)$ has derivative zero, so $y(t)=e^t$.
]

A bound obtained by successive distances can be conservative. Here a Taylor estimate gives a much smaller error for large $n$. The fixed point proof also applies to nonlinear equations where a power series formula may be unavailable.

#practice[
+ On $RR$ use $T(x)=(x+6)/4$. Find the fixed point and a contraction factor. Starting at zero, how many steps guarantee error below $0.001$?
+ For cosine iteration, suppose a trial $x in [0,1]$ satisfies $abs(x-cos x)<10^(-5)$. Give an error bound using $sin 1<0.85$.
+ Give a contraction on an incomplete space with no fixed point. Show exactly where the proof leaves the space.
+ For $(T y)(t)=2+integral_0^t sin(y(s)) dif s$ on $0<=t<=3/4$, prove a unique continuous fixed point exists and give its differential equation.
+ If contractions $T,S$ on the same complete nonempty space have fixed points $p,r$ and $d(T x,S x)<=eta$ everywhere, use a contraction factor $q$ for $T$ to bound $d(p,r)$.
][
+ The fixed point is 2 and $q=1/4$. From zero the error is $2(1/4)^n$, also the theorem's estimate because $D=3/2$. Since $4^5=1024$ and $4^6=4096$, six steps are enough and five are too few.
+ Use $d(x,p)<=d(x,T x)/(1-q)$ to get error below $10^(-5)/0.15$, about $0.0000667$.
+ On $(0,1)$ take $T(x)=x/2$. Its factor is $1/2$ and the iterates are Cauchy, but their only real limit is the excluded endpoint zero. The completeness step fails.
+ The mean value theorem gives $abs(sin u-sin v)<=abs(u-v)$. The integral difference is at most $(3/4)d_infinity (y,z)$, a contraction on the complete continuous-function space. The fixed point satisfies $y'=sin y$ and $y(0)=2$.
+ Insert $T r$ between $T p$ and $S r$. We obtain $d(p,r)<=q d(p,r)+eta$, so $d(p,r)<=eta/(1-q)$.
]

= A polynomial built from samples

An instrument records an unknown continuous response $f$ at the equally spaced points $0,1/n,dots.c,1$. Can a polynomial assembled from those readings approximate the entire response uniformly as the number of readings grows? We will construct one, including an error bound for imprecise samples.

== A weighted average at each input

For $0<=x<=1$ and $k=0,dots.c,n$, define the weights
$ w_(n,k)(x)=binom(n,k)x^k (1-x)^(n-k). $
The binomial coefficient is $n!/(k!(n-k)!)$. At the endpoints interpret an exponent zero as the constant polynomial one. The weights are nonnegative and by the binomial theorem sum to $(x+(1-x))^n=1$. The Bernstein polynomial is
$ B_n f(x)=sum_(k=0)^n f(k/n) w_(n,k)(x). $
It is a polynomial of degree at most $n$. It stays between the smallest and largest sample. At 0 and 1 it reproduces the corresponding endpoint readings. At interior sample points it can differ from the data.

#plate[
  #image("../art/real-analysis-bernstein.svg", width: 96%, alt: "Degree 4, 16 and 64 polynomials have successively lower minima at x equal to one half. All meet the V-shaped function at both endpoints.")
][For $f(x)=abs(2x-1)$ the approximating curves round off the corner. Higher degrees reduce the gap even though $f$ has no derivative at the corner.]

#worked[Inspect the first nontrivial case][
  With $n=2$ and the pictured $f$, the samples are $1,0,1$. Thus $B_2 f(x)=(1-x)^2+x^2$. At the center its value is $1/2$, while the actual value is zero. The two outer samples still have substantial weight at the center. We need to prove that weights on faraway samples become small.
]

== Locate the weight

Fix $x$ and abbreviate $w_(n,k)(x)$ to $w_k$. The identities
$ sum_(k=0)^n k w_k=n x, $
$ sum_(k=0)^n k(k-1) w_k=n(n-1)x^2 $
follow from the binomial theorem. For the first, use $k binom(n,k)=n binom(n-1,k-1)$ for $k>=1$, pull out $n x$, and sum the remaining binomial expansion of degree $n-1$. For the second, apply the identity twice for $k>=2$. For $n=1$ both sides of the second identity vanish.

It follows that the weighted center of $k/n$ is exactly $x$, so $B_n$ reproduces linear functions. Expanding a square and using $k^2=k(k-1)+k$ gives
$ sum_(k=0)^n (k/n-x)^2 w_k $
$ =frac(n(n-1)x^2+n x,n^2)-2x^2+x^2 $
$ =frac(x(1-x),n)<=1/(4n). $
This weighted spread is small for every $x$ simultaneously.

#idea[Limit the contribution of distant samples][
  For any $delta>0$, a sample with $abs(k/n-x)>=delta$ contributes at least $delta^2 w_k$ to the weighted square. Therefore the sum of all weights at those distant samples is at most $1/(4n delta^2)$.
]

== Prove uniform approximation

Continuity on the compact interval gives $M=max abs(f)$ and uniform continuity. Given $epsilon>0$, choose $delta>0$ so input distances below $delta$ give output differences below $epsilon/2$. Subtract $f(x)$ from the weighted average using $sum w_k=1$.
$ abs(B_n f(x)-f(x))<=sum_(k=0)^n abs(f(k/n)-f(x)) w_k. $
For the near samples, the differences are below $epsilon/2$ and their weights sum to at most one. For the distant ones, each difference is at most $2M$ and their total weight is at most $1/(4n delta^2)$. Hence
$ abs(B_n f(x)-f(x))<=epsilon/2+M/(2n delta^2). $
Any integer $n>M/(epsilon delta^2)$ makes the right side less than $epsilon$ for all $x$. This is a constructive proof of the Weierstrass approximation theorem on $[0,1]$. A linear change of variable gives the result on any closed bounded interval.

== Account for measurement error

#worked[What if each reading is rounded?][
  Suppose $abs(y_k-f(k/n))<=eta$ and put $P(x)=sum_(k=0)^n y_k w_k$. Nonnegativity and the sum of the weights give
  $ abs(P(x)-B_n f(x))<=sum_(k=0)^n eta w_k=eta. $
  The entire polynomial inherits the sample error bound. Add it to the uniform approximation error to bound $abs(P-f)$. No additional factor depending on degree multiplies the measurement error.
]

For a more useful numerical estimate, assume $f$ is Lipschitz with constant $K$. The approximation error $abs(B_n f(x)-f(x))$ is at most $K sum abs(k/n-x) w_k$. For nonnegative weights summing to one, the square of a weighted mean is no greater than the weighted mean of the squares. To see this, expand $sum (u_k-m)^2 w_k>=0$ with $m=sum u_k w_k$. Applying it to the distances yields
$ abs(P(x)-f(x))<=eta+K/(2sqrt(n)). $

== Preserve an increasing response

If a device is known to be nondecreasing, a fitted curve that turns downward between exact samples would imply a false reversal. The Bernstein construction protects this feature. Differentiate a weight with the product rule and simplify the binomial coefficients. With out-of-range indices assigned weight zero,
$ w'_(n,k)(x)=n(w_(n-1,k-1)(x)-w_(n-1,k)(x)). $
This identity holds at the endpoints too, since both sides are polynomials. Shift the first sum by one index after differentiating $B_n f$. Then
$ (B_n f)'(x)=n sum_(k=0)^(n-1) (f((k+1)/n)-f(k/n)) w_(n-1,k)(x). $
All differences are nonnegative and all weights are nonnegative. Thus the fitted polynomial never decreases. Rounding all readings to the same precision can introduce ties. If measurement errors reverse the order of two readings, this monotonicity proof no longer applies, though the uniform error estimate still holds.

For the final investigation, separate the two promises a measuring device might make. One concerns how much sampling can change the shape. The other concerns how much rounding can change a recorded value. Both enter a useful error budget.

#practice[
+ Calculate $B_n f$ exactly for $f(x)=x^2$. Find its largest error and the point where that error occurs.
+ A device response is Lipschitz with constant 3 and the sample errors are at most 0.002. Choose the smallest integer degree $n$ for which the displayed bound guarantees total error at most 0.012. How many samples are needed?
+ Show that if $f$ is continuous on $[a,b]$ with $a<b$, composing the Bernstein approximants for $g(u)=f(a+(b-a)u)$ with the inverse change gives uniform polynomial approximation on $[a,b]$.
+ Suppose $f$ is continuous on $[0,1]$ and $integral_0^1 x^k f(x) dif x=0$ for every integer $k>=0$. Prove $f$ is identically zero by approximating it with polynomials.
+ For any one fixed $n$, construct a continuous function on $[0,1]$ that vanishes at every sample $k/n$ but reaches one between two samples. Explain why this does not contradict uniform convergence for each fixed continuous function.
][
+ We have $B_n f=sum_(k=0)^n (k/n)^2 w_k$. Split $k^2=k(k-1)+k$ and apply both moment identities. This yields
  $ B_n f(x)=frac(n(n-1)x^2+n x,n^2)=x^2+frac(x(1-x),n). $
  The error is nonnegative. Its largest value is $1/(4n)$ at $x=1/2$, since $x(1-x)=1/4-(x-1/2)^2$. The exact rate here is faster than the general Lipschitz bound.
+ We need $3/(2sqrt(n))<=0.010$, or $sqrt(n)>=150$. Take $n=22500$. Including both endpoints requires 22501 samples. This is the smallest degree certified by that bound.
+ Let $P_n$ approximate $g$ uniformly on $[0,1]$. The polynomial $Q_n (x)=P_n ((x-a)/(b-a))$ has the same maximum error against $f$ as $P_n$ has against $g$, because the linear substitution maps one interval onto the other. This error tends to zero.
+ By linearity $integral_0^1 P f=0$ for every polynomial $P$. Choose $P_n->f$ uniformly. Then $abs(integral_0^1 f^2)=abs(integral_0^1 f(f-P_n))<=max abs(f) max abs(f-P_n)->0$. The continuous nonnegative function $f^2$ has zero integral, so it vanishes everywhere and so does $f$.
+ For a chosen degree $n$, set
  $ g_n (x)=max(0,1-abs(2n x-1)). $
  The maximum of two continuous functions is continuous. At $x=1/(2n)$ the value is one. At every sample $k/n$ the number $abs(2k-1)$ is at least one, so all readings vanish. Its degree-$n$ Bernstein approximation is zero. The example changes with the chosen degree. The theorem fixes one function first, then lets the degree increase. A common threshold for a whole class needs a common control such as a Lipschitz bound.
]
