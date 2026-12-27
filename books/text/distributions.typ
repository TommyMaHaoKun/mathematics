#import "../press.typ": *
#show: course.with("distributions", 16, 19, [A station averages three shuttle requests per hour. How many seats would cover 95% of its hours?])
#start[You can multiply conditional probabilities along a tree, use powers and logarithms, sum a geometric series, and find areas of triangles.][You will derive probability models for counts and waiting times, compute means and percentiles, and check the assumptions behind a capacity decision.]

= From outcomes to a distribution

During a ten-minute shuttle stop, at most one request comes in. The chances of no request, a single traveler, and a group of three are $0.2$, $0.5$, and $0.3$.

Would two seats cover at least 80% of stops? The station and its schedules throughout this book are imaginary.

== Give the outcome a number

Let $X$ count seats requested during a stop. A *random variable* assigns a number to each outcome. Its *distribution* tells us how probability is placed on the number line. A variable taking finitely many or countably many possible values is *discrete*.

#plate[
  #table(columns: 5,
    [Seats $x$], [0], [1], [2], [3],
    [Mass $p(x)$], [0.2], [0.5], [0], [0.3],
    [Cumulative $F(x)$], [0.2], [0.7], [0.7], [1])
][At two seats the cumulative total holds still.]

The *probability mass function* is $p(x)=P(X=x)$. Its values are nonnegative and add to one. For a discrete variable we can find the probability of any set by adding the masses it contains. For example, the chance of a positive request is $0.5+0.3=0.8$.

#plate[
  #image("../art/distributions-jumps.svg", width: 100%, alt: "Masses of 0.2, 0.5 and 0.3 at demands 0, 1 and 3. The CDF jumps to 0.2, then 0.7, then 1.")
][The right graph accumulates the masses on the left. A filled dot gives the value at each jump. An open dot marks the previous height.]

== A running total and an inverse question

The *cumulative distribution function*, or CDF, is $F(x)=P(X<=x)$ for every real $x$. Here $F(2.6)=0.7$, because 0 and 1 are the only possible values at most 2.6. A two-seat vehicle also serves everyone with probability 0.7. The dispatcher needs three seats to meet the 80% goal.

A CDF never decreases. Raising the upper limit keeps every outcome already counted and may admit more. Its values approach 0 far to the left and 1 far to the right. At any input the CDF includes the probability at that input. This makes the step graph continuous when approached from the right.

#worked[Watch the endpoints][
  To find $P(1<X<=3)$, start with all outcomes up to 3 and take away everything up to and including 1. The result is $F(3)-F(1)=0.3$.

  If the lower inequality becomes $1<=X$, keep the jump at 1. Take away only $P(X<1)=0.2$, giving 0.8. One extra equality sign changed the answer by the entire mass at 1.
]

#idea[Quantiles][
  For $0<q<1$, the $q$-quantile is the smallest $x$ with $F(x)>=q$. Think of moving right until the cumulative probability first reaches the requested level. It may jump past that level. The 50th percentile, or lower median, here is 1.
]

#practice[
+ Find $F(-0.1)$, $F(0.8)$, and $F(1)$. Compute $P(0<X<=2)$ by subtraction.
+ Find the 70th and 71st percentiles. Why do they differ by two whole seats?
+ Let $Y$ count requests in the opening story. Write its mass function. Which of the dispatcher's questions could $Y$ answer on its own?
+ A proposed CDF has heights $0,0.4,0.35,1$ on four successive intervals. Find the impossible mass. Repair the heights by changing just one value and give a corresponding distribution with jumps at 0, 1, and 2.
][
+ Before 0 the cumulative probability is zero. At 0.8 only 0 has appeared, so $F(0.8)=0.2$. At 1 we have $F(1)=0.7$. Subtract $F(0)=0.2$ from $F(2)=0.7$ to get 0.5.
+ The first point reaching 0.70 is 1. No probability lies at 2. Reaching 0.71 requires the next jump, at 3.
+ $P(Y=0)=0.2$ and $P(Y=1)=0.8$. This answers whether anyone called. The value 1 combines singles and groups, so it loses the information needed to plan seats.
+ The second jump is $0.35-0.4=-0.05$, an impossible negative mass. Replace 0.35 by 0.65. The jumps at 0, 1, and 2 then have sizes 0.4, 0.25, and 0.35, all nonnegative and totaling 1.
]

= Averages and shortages

Two dispatchers are asked for one number to summarize the stop. One wants to estimate the total demand across hundreds of stops. The other wants to avoid turning people away. Which parts of the distribution should they use?

#plate[
  #image("../art/distributions-risk.svg", width: 97%, alt: "Two dots at zero seats, five at one and three at three. Their distances from the mean are 1.4, 0.4 and 1.6 seats.")
][Each dot represents probability 0.1. The dotted line balances the stacks. The brackets measure distances from that balance point.]

== An average with probability weights

For a discrete $X$ with masses $p(x)$, its *expectation* is
$ E(X)=sum_x x p(x). $
The sum goes over possible values. For an infinite list, a finite expectation requires $sum_x abs(x)p(x)<infinity$. Our stop has mean $mu=0(0.2)+1(0.5)+3(0.3)=1.4$ seats. An average can lie between possible demands.

A function $g$ of demand changes each value to $g(x)$ and keeps the probability attached to the outcome. When $E(abs(g(X)))<infinity$ this gives $E(g(X))=sum_x g(x)p(x)$. If several inputs give the same output, their contributions simply add.

#worked[What if there is only one spare seat?][
  Suppose a single-seat vehicle is waiting. The number of people left behind is $L=max(X-1,0)$. It is zero for demands 0 and 1, and two for demand 3. Its mean is $2(0.3)=0.6$ person per stop.

  Applying the same rule to the mean gives $max(1.4-1,0)=0.4$. This shortcut lets an empty seat at one stop offset a shortage at another. The actual vehicle leaves at the end of each stop.
]

== Measure fluctuations in the same units

*Variance* weights the squared gaps from the mean. Write $sigma^2="Var"(X)=E((X-mu)^2)$. The *standard deviation* $sigma$ is its nonnegative square root. It has the same units as $X$.

#worked[Two ways to find the variance][
  The squared gaps in the picture are $1.96,0.16,2.56$. Weighting them gives $1.96(0.2)+0.16(0.5)+2.56(0.3)=1.24$. The standard deviation is about 1.11 seats.

  Expand the square and distribute the weighted sum across its terms.
  $ E((X-mu)^2)=E(X^2)-2mu E(X)+mu^2=E(X^2)-mu^2. $
  Here $E(X^2)=0.5+9(0.3)=3.2$. Subtract $1.4^2$ to get 1.24 again. Keep extra digits until the subtraction is complete.
]

Adding a fixed amount $b$ moves the mean and every value by $b$, leaving every gap unchanged. Multiplying by $a$ multiplies each gap by $a$. Thus $E(a X+b)=a mu+b$ and $"Var"(a X+b)=a^2 sigma^2$.

#practice[
+ A crew spends 4 minutes setting up plus 2 minutes per requested seat. Find the mean and standard deviation of the total time.
+ Compare one and two seats. Find the probability of a shortage and the mean number left behind with each capacity. Why can one measure change while the other stays fixed?
+ Find the mean of $X$ by adding $P(X>=1)+P(X>=2)+P(X>=3)$. Explain why this works for any bounded nonnegative integer count with its own upper limit.
+ A manager forecasts a constant $c$ and pays squared error $(X-c)^2$. Show that the mean forecast minimizes expected error. Which whole number should the manager forecast here?
][
+ The mean time is $4+2(1.4)=6.8$ minutes. Standard deviation scales by the absolute multiplier, so it is $2 sqrt(1.24) approx 2.23$ minutes.
+ Either vehicle is too small exactly when the group arrives, with chance 0.3. The one-seat vehicle leaves two people then, for mean 0.6. The two-seat vehicle leaves one, for mean 0.3. The severity changes while the frequency stays fixed.
+ The sum is $0.8+0.3+0.3=1.4$. An outcome of size $k$ appears in exactly the first $k$ events. Its probability therefore contributes $k$ times, just as in the definition of expectation.
+ Write $X-c=(X-mu)+(mu-c)$. On squaring and averaging, the cross term vanishes because $E(X-mu)=0$. The result is $"Var"(X)+(mu-c)^2$, minimized at $c=mu$. Of the whole numbers, 1 is closest to 1.4.
]

= When two quantities move together

Now study a longer period that allows several requests. Does a late train tend to bring a second shuttle request? Let $X=1$ for a late train and 0 otherwise. Let $Y=1$ for a second request and 0 otherwise. Variables coded by 0 and 1 are *indicators*. Their means equal the probabilities of the events they mark.

#plate[
  #table(columns: 4,
    [Train], [$Y=0$], [$Y=1$], [Total],
    [$X=0$], [0.40], [0.10], [0.50],
    [$X=1$], [0.20], [0.30], [0.50],
    [Total], [0.60], [0.40], [1.00])
][The four inner entries form a joint distribution. Its row and column totals are the marginal distributions of the individual variables.]

The chance of a second request is 0.40. Among late trains the chance is $0.30/0.50=0.60$. The clue changes our forecast. For independent discrete variables, every joint cell would be the product of the corresponding margins. The cell for two ones would be $0.50(0.40)=0.20$.

== Sum first or average first?

The sum $S=X+Y$ can be 0, 1, or 2. Group cells with equal sums to find masses $0.40,0.30,0.30$. This gives $E(S)=0.30+2(0.30)=0.90$. Adding the two indicator means gives the same $0.50+0.40$.

#idea[Linearity][
  $ E(X+Y)=E(X)+E(Y) $
  whenever both means are finite. Each joint cell with probability $p$ contributes $(x+y)p=x p+y p$. Gathering the first terms by row and the second by column gives the two marginal means. This argument allows dependence.
]

#pagebreak()
== What happens to variance?

Put $U=X-E(X)$ and $V=Y-E(Y)$. Their average product is the *covariance*. Expanding gives
$ "Cov"(X,Y)=E(U V)=E(X Y)-E(X)E(Y). $
Positive covariance means the products of like-signed deviations outweigh those of opposite signs. Squaring the sum of the deviations gives $U^2+2 U V+V^2$. Taking expectations yields
$ "Var"(X+Y)="Var"(X)+"Var"(Y)+2 "Cov"(X,Y). $

#worked[Count the double events][
  Only the cell $(1,1)$ contributes to $E(X Y)$, giving 0.30. The covariance is $0.30-0.50(0.40)=0.10$. Since squaring an indicator leaves it unchanged, the two variances are $0.50-0.50^2=0.25$ and $0.40-0.40^2=0.24$.

  Add the covariance term to get $"Var"(S)=0.25+0.24+0.20=0.69$. An independence assumption would have missed a substantial part of the variation.
]

For independent variables with finite second moments, the sum for $E(X Y)$ factors into the two means because every joint cell factors. Their covariance is zero. The converse can fail.

#practice[
+ Find $P(X=1 | Y=0)$ and the probability that exactly one indicator equals 1.
+ Check the variance of $S$ directly from its three masses. Then find the variance of $X-Y$ by expanding a square.
+ Build a new joint table with the same margins but independent indicators. Find the new mass at $S=1$.
+ Let $Z$ be equally likely to be $-1$, 0, or 1. Put $W=Z^2$. Show that $Z$ and $W$ have zero covariance but are dependent.
][
+ Restrict to the $Y=0$ column to obtain $0.20/0.60=1/3$. Exactly one indicator is 1 in the two off-diagonal cells, whose masses add to 0.30.
+ $E(S^2)=0.30+4(0.30)=1.50$, so the variance is $1.50-0.90^2=0.69$. In $(U-V)^2$ the cross term changes sign. The difference variance is $0.25+0.24-2(0.10)=0.29$.
+ Each row has total 0.50. Multiply it by the column totals to get 0.30 and 0.20 in each row. The two off-diagonal cells now sum to 0.50.
+ Symmetry gives $E(Z)=E(Z^3)=0$. Hence $E(Z W)-E(Z)E(W)=0$. Yet knowing $Z=0$ makes $W=0$ certain, while $P(W=0)=1/3$ before the clue.
]

= A fixed number of trials

Five trains are due. For this model each is late independently with the same probability $p=0.2$. What is the most likely number of late departures? A count of zero may look tempting because each train is usually on time.

== Turn a record into a count

A single indicator with chance $p$ of 1 is a *Bernoulli* variable. It has mean $p$ and variance $p-p^2=p(1-p)$. Let $X$ be the sum of $n$ independent Bernoulli variables with the same $p$. We write $X tilde.op "Bin"(n,p)$, read “$X$ has a binomial distribution.”

For $0<p<1$, any specified record with $k$ late trains has probability $p^(k)(1-p)^(n-k)$. Choose the $k$ late positions by making $k$ ordered choices without repeating a position. Divide by the $k!$ possible orders of those chosen positions. Here $n!$ means the product from 1 through $n$, and $0! = 1$.
$ P(X=k)=binom(n,k)p^(k)(1-p)^(n-k), quad binom(n,k)=(n!)/(k!(n-k)!). $

#plate[
  #image("../art/distributions-binomial.svg", width: 98%, alt: "Bar heights for zero through five late trains are about 0.328, 0.410, 0.205, 0.0512, 0.0064, 0.00032.")
][Bar heights give probabilities for five trains. The tiny last bar represents all five being late. Labels are rounded.]

#pagebreak()
#worked[One late train or none?][
  All on time has chance $0.8^5=0.32768$. Exactly one late has five possible positions, giving $5(0.2)(0.8)^4=0.4096$. Subtracting both from 1 gives $0.26272$ for at least two.

  To check where the probabilities peak, divide successive masses. Factorials cancel to give
  $ (P(X=k+1))/(P(X=k))=(n-k)/(k+1) dot p/(1-p). $
  Here the ratio starts at $5/4$ and drops to $1/2$ on moving from one to two. It keeps decreasing, so one is the unique most likely count.
]

== What the assumptions buy

Linearity gives $E(X)=n p$. Independence makes all covariance terms zero, giving $"Var"(X)=n p(1-p)$. Here the mean is 1 and variance 0.8. If $p=0$ or $p=1$, the count is fixed at 0 or $n$ and has variance zero.

A storm could delay several trains together. A morning express and a local train might have different late chances. Either issue can spoil the binomial formula. Drawing five times from a changing collection of trains can also alter the chances from trial to trial.

#practice[
+ Find the chance of exactly two late trains in the five-train model. Compare with the chance of at least two.
+ Eight independent announcements each need a repeat with probability $1/4$. Find the mean, variance, and probability that none need a repeat.
+ For $X tilde.op "Bin"(5,1/2)$ use the ratio test to locate every most likely count. Explain the tie.
+ On a certain route a common signal fails with chance 0.2, making all five trains late. Otherwise all are on time. Compare the mean and variance with the independent model. What stays the same for an individual train?
][
+ There are $binom(5,2)=10$ placements. Their combined chance is $10(0.2)^2(0.8)^3=0.2048$. The extra probability $0.26272-0.2048=0.05792$ covers three through five late trains.
+ The mean is $8/4=2$ and variance $8(1/4)(3/4)=1.5$. All eight must avoid a repeat, giving $(3/4)^8 approx 0.1001$.
+ The ratios are $(5-k)/(k+1)$. They exceed 1 before $k=2$, equal 1 at $k=2$, and fall below 1 afterward. Counts 2 and 3 tie. Exchanging the two outcomes maps each record with two successes to one with three.
+ The new count is 5 with probability 0.2 and zero otherwise. Its mean is still 1, but the variance is $25(0.2)-1^2=4$ instead of 0.8. Each train retains its own late probability of 0.2. The dependence changes the fluctuations of their sum.
]

= Stop at the first success

A dispatcher offers a spare shift to one volunteer at a time. Assume each fresh offer is accepted independently with probability $p=1/4$. How many offers should the dispatcher be ready to make for at least a 90% chance of filling the shift?

== A count with no fixed upper end

Let $T$ count offers *including* the first accepted one. Write $q=1-p$. For general $0<p<1$, the event $T=k$ consists of $k-1$ refusals followed by one acceptance. The event $T>k$ needs only the first $k$ refusals.
$ P(T=k)=q^(k-1)p quad (k>=1), quad P(T>k)=q^k quad (k>=0). $
This is the *geometric distribution*. Its total mass is the geometric sum $p(1+q+q^2+dots)=p/(1-q)=1$. Although arbitrarily long waits are possible, the chance of waiting forever is zero since $q^k$ tends to zero.

#plate[
  #image("../art/distributions-wait.svg", width: 98%, alt: "After zero, one and two offers the survival probabilities are 1, 0.75 and 0.5625. Successive values shrink by the same factor.")
][The survival probability starts at 1 before the first offer. Each refusal multiplies the probability of still waiting by the same factor.]

#worked[A promise of 90 percent][
  We need $P(T<=k)=1-(3/4)^k>=0.90$. Equivalently $(3/4)^k<=0.10$. Taking logarithms and dividing by the negative number $ln(3/4)$ reverses the inequality.
  $ k >= (ln(0.10))/(ln(3/4)) approx 8.004. $
  Round up to nine offers. Eight would give $1-0.75^8 approx 0.89989$, just short. Rounding the probability to two decimals first would hide that difference.
]

== Does a long wait change the next guess?

After $m$ unsuccessful offers, waiting through another $k$ has conditional probability
$ P(T>m+k | T>m) = q^(m+k)/q^m = q^k. $
This is *memorylessness*. It follows from constant, independent chances. If the dispatcher calls the likeliest volunteers first, later offers may have worse chances.

#worked[The average number of offers][
  Count an offer every time we reach a new trial. Offer 1 is always made, offer 2 is made with probability $q$, and offer 3 with probability $q^2$. Adding gives
  $ E(T)=sum_(j=0)^infinity P(T>j)=1+q+q^2+dots=1/p. $
  To justify the sum, count only the first $m$ possible offers. This gives $E(min(T,m))$ by adding $m$ indicators. As the cap grows, every offer is eventually included and all contributions are nonnegative. For $p=1/4$, the mean is four offers.
]

Some tables count failures before success. Their variable is $T-1$, supported on $0,1,2,dots$. Check which count a question uses before taking powers.

#practice[
+ Find the probability of exactly three refusals before acceptance. Find the probability of at least three refusals.
+ With $p=1/4$, find the median offer number. After six refusals, find the chance of acceptance within two more offers.
+ Cap the search at four offers. Find the mean number actually made, counting four even if all refuse.
+ Suppose offers continue after the first acceptance. Find the probability that the third acceptance comes on offer seven. Explain which position is fixed.
][
+ Exactly three refusals means $T=4$, giving $(3/4)^3(1/4)=27/256$. At least three means $T>3$, giving $(3/4)^3=27/64$.
+ Through two offers the chance of success is $1-9/16=7/16$. Through three it is $1-27/64=37/64$, which crosses half. The median is 3. Memorylessness gives the same two-offer chance $7/16$ after six refusals.
+ The four reach probabilities sum to $1+3/4+9/16+27/64=175/64$, about 2.73 offers. The last term counts anyone who reaches the fourth offer.
+ Offer seven must be an acceptance. Pick exactly two acceptances among the first six in $binom(6,2)=15$ ways. Every qualifying record has three successes and four refusals, so the chance is $15(1/4)^3(3/4)^4$. Waiting for a fixed number of successes gives a negative binomial model.
]

= A sample that depletes the supply

Ten passes lie in a drawer. Three have a special mark. Choose four uniformly without replacement. How many marked passes will you see? A binomial guess with $p=3/10$ gets the mean right. It also gives a positive chance of something impossible. Find it.

== Count subsets

Let $N$ be the population size, $K$ the number marked, and $n$ the sample size. Each subset of size $n$ has the same chance. To get exactly $k$ marks, choose $k$ of the $K$ marked passes and $n-k$ of the $N-K$ others. Every such pair of choices describes one sample. This gives the *hypergeometric distribution*
$ P(X=k)=(binom(K,k)binom(N-K,n-k))/(binom(N,n)). $
Require $0<=k<=K$ and $0<=n-k<=N-K$. Outside these ranges the probability is zero.

#worked[Two marked passes][
  There are $binom(10,4)=210$ possible samples. Choose two marks in $binom(3,2)=3$ ways and two plain passes in $binom(7,2)=21$ ways. The chance is $63/210=0.30$. The counts for zero through three marks are 35, 105, 63, and 7. Their sum checks the denominator.
]

#plate[
  #image("../art/distributions-finite.svg", width: 100%, alt: "Both models center near one mark. The bar for four marks disappears without replacement.")
][Replacing the pass after each draw makes four marks possible. It also puts more probability at zero. Both models center on the same mean.]

== Why does the spread shrink?

Mark each draw by an indicator $I_j$. Each position is equally likely to contain any original pass, so $E(I_j)=p=K/N$ and $E(X)=n p$. Assume $N>1$ and $0<K<N$. For distinct positions $i,j$, the chance both are marked is
$ E(I_i I_j)=K/N dot (K-1)/(N-1). $
Subtract $p^2$ to get covariance $-p(1-p)/(N-1)$. A mark in one position makes another mark less likely.

#idea[Finite population correction][
  When squaring a sum of $n$ centered indicators there are $n$ squares and $n(n-1)$ ordered cross terms. For $N>1$,
  $ "Var"(X)=n p(1-p)-n(n-1)(p(1-p))/(N-1)
    = n p(1-p)(N-n)/(N-1). $
  If $n=N$, the count is fixed and its variance is zero. A population with only one pass also gives a fixed count.
]

In our drawer, the binomial variance would be $4(0.3)(0.7)=0.84$. Sampling without replacement gives $0.84(6/9)=0.56$. For a tiny sample fraction, the correction is close to 1. A binomial approximation then deserves consideration, especially for counts well inside the possible range.

#practice[
+ From the ten passes, find the chance of at least one mark in four draws. Compare with four draws with replacement.
+ A box holds eight marked and two plain passes. Five are selected without replacement. Find the smallest possible marked count and its probability.
+ Derive the covariance above by simplifying $p(K-1)/(N-1)-p^2$. Check the sign in the drawer example.
+ Choose two passes from 100, of which 30 are marked. Compare the exact probability of two marks with the binomial value. Explain the difference.
][
+ Without replacement subtract $35/210$ from 1 to obtain $5/6$. With replacement the chance is $1-0.7^4=0.7599$. Every plain pass removed raises the fraction of marks left behind.
+ At most two plain passes can appear, forcing at least three marked. To get three choose both plain passes and three of eight marks. This gives $binom(8,3)/binom(10,5)=56/252=2/9$.
+ Factor out $p/(N-1)$. The bracket is $K-1-p(N-1)=p-1$ because $p N=K$. The covariance is therefore negative for a mixed drawer, here $-(0.3 times 0.7)/9=-7/300$.
+ The exact chance is $(30/100)(29/99)=29/330 approx 0.08788$. With a fixed $p$ the binomial value is $0.3^2=0.09$. The first mark lowers the next chance slightly because the sample is small compared with the drawer.
]

= Counts in a window

A desk averages two calls in ten minutes. Could we split the window into many tiny slots and ask whether a call begins in each one?

== A limiting experiment

Take $n>lambda>0$ with $n$ an integer. In each independent slot put one call with probability $lambda/n$ and none otherwise. The mean count stays $lambda$. For fixed $k$ rearrange the binomial mass as
$ (lambda^k)/(k!) times (n(n-1) dots (n-k+1))/(n^k) times (1-lambda/n)^(n-k). $
The middle factor contains $k$ ratios tending to 1. At $k=0$ the empty product is 1. Use $(1+a/n)^n -> e^a$ for the final factor. Dropping $k$ powers leaves the limit unchanged because their product tends to 1.

#idea[Poisson distribution][
  The limiting mass of count $k$ is
  $ p_k=e^(-lambda) (lambda^k)/(k!), quad k=0,1,2,dots $
  The exponential series $1+lambda+lambda^2/2!+dots=e^lambda$ shows that these masses sum to one. The parameter is the mean count in the chosen window.
]

#plate[
  #image("../art/distributions-counts.svg", width: 95%, alt: "Two Poisson mass functions with peaks around two and six. The second spreads across a wider range of counts.")
][Both Poisson models allow counts greater than 12.]

#worked[Three calls or more][
  With $lambda=2$, start at $p_0=e^(-2)$. Dividing consecutive masses gives the recursion $p_(k+1)=p_k lambda/(k+1)$. Thus $p_1=2e^(-2)$ and $p_2=2e^(-2)$. The chance of three or more is
  $ 1-(p_0+p_1+p_2)=1-5e^(-2) approx 0.3233. $
  Calculate from unrounded values. Reusing rounded masses can accumulate error down the column.
]

== Why the mean equals the variance

The recursion says $k p_k=lambda p_(k-1)$ for $k>=1$. Sum this identity. The left gives $E(X)$ and the shifted probabilities on the right sum to 1, so $E(X)=lambda$. Applying the recursion twice gives
$ E(X(X-1))=sum_(k=2)^infinity lambda^2 p_(k-2)=lambda^2. $
Since $X^2=X(X-1)+X$, the variance is $lambda^2+lambda-lambda^2=lambda$.

== Check the clock

A homogeneous Poisson process assumes independent counts in disjoint time intervals, with a Poisson count of mean $r t$ in any interval of length $t$ at constant rate $r$. Two calls per ten minutes means $r=0.2$ per minute. A train unloading a crowd could produce a burst of related calls, violating the slot model. Check for shared triggers before using it.

#practice[
+ At the stated rate, find the mean and probability of zero calls in 15 minutes.
+ For a Poisson count with mean 4, use the recursion to compare counts 2, 3, and 4. Which counts tie for the largest mass?
+ In the ten-minute model, given at least one call, find the chance of exactly one.
+ Two disjoint five-minute intervals each have independent Poisson counts of mean 1. Compute the chance of exactly two calls altogether by listing three ways. Compare with the ten-minute formula.
][
+ The mean is $0.2(15)=3$. The zero mass is $e^(-3) approx 0.0498$.
+ The ratio from 2 to 3 is $4/3$ and from 3 to 4 it is $4/4=1$. Earlier ratios exceed 1 and later ones are smaller than 1. Counts 3 and 4 tie for the largest mass.
+ Exactly one is included in at least one. Divide to get $2e^(-2)/(1-e^(-2)) approx 0.3130$.
+ The pairs $(0,2),(1,1),(2,0)$ have probabilities $e^(-2)/2,e^(-2),e^(-2)/2$. They sum to $2e^(-2)$, matching the mass at 2 with mean 2.
]

= From bars to area

A bus departs every eight minutes. Imagine a passenger whose arrival time is spread uniformly across a departure interval. How likely is a wait between two and six minutes? How likely is a wait of exactly five minutes, measured with unlimited precision?

== A different kind of probability model

The wait $W$ is uniform on $[0,8]$. Reversing the direction of a time interval changes none of its lengths. An arrival in the first two minutes means a wait in the last two minutes of the range. Every interval of length $h$ inside the range therefore gets probability $h/8$.

#plate[
  #image("../art/distributions-density.svg", width: 100%, alt: "Uniform wait from 0 to 8 with area one half between 2 and 6. A rising density on 0 to 2 has area one quarter below 1.")
][On the left the shaded rectangle has width 4 and height $1/8$. On the right the shaded triangle has base 1 and height $1/2$. Read probabilities as areas.]

A *probability density* $f$ is nonnegative and has total area 1. The probability of an interval is the area under $f$ over that interval. The CDF $F(x)$ collects all area up to $x$. In integral notation,
$ F(x)=integral_(-infinity)^x f(t) dif t, quad P(a<X<=b)=F(b)-F(a). $
Here $dif t$ indicates the variable used for measuring widths. Geometry suffices for rectangles and triangles.

A single point has zero width. Under a density its probability is zero, so including or excluding an endpoint makes no difference. A clock reading of exactly five minutes *after rounding* represents an interval and can have positive probability.

#worked[A density that rises][
  The right graph has $f(x)=x/2$ on $[0,2]$ and zero elsewhere. For $0<=x<=2$, a triangle of base $x$ and height $x/2$ gives $F(x)=x^2/4$. Below zero the CDF is zero and above two it is one.

  The chance of exceeding 1 is $1-F(1)=3/4$. To find the median solve $x^2/4=1/2$. Only the positive root $sqrt(2)$ lies in the range.
]

== What sets the height?

A uniform density on $[a,b]$, with $a<b$, has height $1/(b-a)$ so that its rectangle has area 1. On an interval of width 0.2 this gives height 5. Density measures probability *per unit* of the horizontal scale. Changing from minutes to seconds makes the same interval 60 times wider and the density 60 times lower.

For a variable with a density, expectations use area weights too. A thin strip of width $h$ near $x$ has probability approximately $f(x)h$ when the density varies little there. Weighting by $x$ and taking finer strips gives $E(X)=integral_(-infinity)^infinity x f(x) dif x$ when the absolute mean is finite. For a uniform interval symmetry puts the mean at its midpoint.

For two independent bounded variables, the addition rule for variances still holds. Round each variable down to the nearest multiple of $1/m$. The rounded values are independent, since the probability of falling in any two specified intervals factors. Their variances add by the discrete rule. As $m$ grows, rounding errors shrink to zero, and boundedness makes the errors in the squares shrink to zero too. Thus the means and variances converge to those of the original variables.

#practice[
+ In the bus model find $P(W>6)$ and the 90th percentile. What assumption would fail for passengers who time their arrival to a timetable?
+ A clock rounds the uniform wait to the nearest minute. Find the chance it reads 5, and the chance it reads 0.
+ For the rising density find $P(0.5<X<1.5)$ and the 75th percentile.
+ Let $U$ be uniform on $[0,1]$. A fair independent indicator $B$ selects which half of the interval to use. Explain why $(B+U)/2$ is uniform on $[0,1]$. Use variances to show that $"Var"(U)=1/12$ and find $"Var"(W)$.
][
+ The final two minutes have chance $2/8=1/4$. The 90th percentile is $0.9(8)=7.2$ minutes. Timetable users might concentrate near departures, upsetting uniform arrival within the interval.
+ A 5 covers $[4.5,5.5)$, of length 1, with chance $1/8$. A 0 covers only $[0,0.5)$ after restricting to possible waits, giving $1/16$. The exact rounding rule at ties has no effect.
+ Subtract the two triangle areas to get $(1.5^2-0.5^2)/4=1/2$. Solving $x^2/4=3/4$ within the interval gives $sqrt(3)$.
+ Conditional on $B$, the new value is uniform on the selected half. Each half gets probability $1/2$ spread over length $1/2$, giving density 1 throughout. Put $v="Var"(U)$. Independence gives $v=(1/4+v)/4$, so $3v=1/4$. Since $W$ has the law of $8 U$, its variance is $64/12=16/3$ square minutes.
]

= A clock with no memory

A call desk starts empty. A homogeneous Poisson process at rate $r=0.2$ calls per minute models incoming calls. The operator has already waited ten minutes. Is the first call now overdue?

== Translate time into a count

Let $T$ be time to the first call and $N(t)$ the count by minute $t$. The event $T>t$ is exactly $N(t)=0$. In a Poisson model of mean $r t$, the mass at zero is $e^(-r t)$. This gives the *exponential distribution* with rate $r>0$.
$ P(T>t)=e^(-r t), quad F(t)=1-e^(-r t) quad (t>=0). $
For negative $t$ the CDF is zero. The density on positive times is $r e^(-r t)$, the rate of increase of the CDF. The product $r t$ is a pure number. Match the time units before multiplying.

#plate[
  #image("../art/distributions-survival.svg", width: 100%, alt: "The exponential curve falls from 1 to about 0.368 after five minutes, 0.135 after ten and 0.050 after fifteen.")
][Every extra five minutes multiplies the chance of still waiting by $e^(-1)$, about 0.368. The vertical drops get smaller, while the ratio stays fixed.]

#worked[After ten quiet minutes][
  The conditional chance of waiting at least another five minutes is
  $ (P(T>15))/(P(T>10))=e^(-3)/e^(-2)=e^(-1). $
  In general $P(T>s+t | T>s)=e^(-r t)$ for $s,t>=0$. The elapsed wait leaves the distribution of the remaining time unchanged. This is the continuous version of geometric memorylessness.
]

== The middle wait and the average wait

For the median, set the survival probability to $1/2$. Taking logs gives $t=ln(2)/r$, about 3.47 minutes. The mean is $1/r=5$ minutes. The long right tail pulls it beyond the median.

#worked[Derive the mean using a coarse clock][
  Divide time into intervals of length $h$. A slot contains at least one call with probability $1-e^(-r h)$, independently from slot to slot. Count through the first occupied slot. That count is geometric with mean $1/(1-e^(-r h))$.

  Reporting the right endpoint of that slot overstates the actual wait by at most $h$. Thus
  $ h/(1-e^(-r h))-h <= E(T) <= h/(1-e^(-r h)). $
  As $h$ decreases to zero, both bounds approach $1/r$, using the exponential slope limit $(1-e^(-u))/u -> 1$ as $u -> 0$. This pins down the mean.
]

A bus on an exact eight-minute schedule with a uniformly arriving passenger also has a waiting-time distribution. After seven minutes without a bus, at most one minute remains. Here the elapsed wait tells us a great deal.

#practice[
+ At rate 0.2 per minute, find the chance of waiting between 2 and 5 minutes.
+ Find the 90th percentile of $T$. Then express the rate in calls per hour and check the percentile in hours.
+ Two independent desks receive Poisson calls at rates 0.2 and 0.3 per minute. Find the distribution of the time to the first call at either desk.
+ Let $T_2$ be the time to the second call at the original desk. Find $P(T_2>t)$ for $t>=0$. Is this waiting time memoryless? Check using $t=5$ and 10.
][
+ Subtract survival probabilities, $e^(-0.4)-e^(-1) approx 0.3024$. These are the chances of getting beyond the two endpoints.
+ Solve $e^(-0.2t)=0.1$ to obtain $t=5 ln(10) approx 11.51$ minutes. The rate is 12 calls per hour, so $ln(10)/12 approx 0.192$ hour gives the same duration.
+ Both desks must stay quiet for $t$ minutes. Independence gives $e^(-0.2t)e^(-0.3t)=e^(-0.5t)$. The minimum is exponential with rate 0.5 per minute.
+ At most one call can have arrived. Add the zero and one masses to get $e^(-0.2t)(1+0.2t)$. At 5 and 10 this gives $2/e$ and $3/e^2$. Since $3/e^2 != (2/e)^2$, memorylessness fails.
]

= Reading a bell curve

A clock may run early or late. Let $X$ be its signed error in seconds. An engineer proposes a normal model with mean 2 and standard deviation 4. What fraction of readings should lie between $-2$ and 10 seconds? What upper limit would cover 95% of the readings?

== Move the center and change the unit

A *standard normal* variable $Z$ has mean 0, variance 1, and density
$ phi(z)=1/sqrt(2pi) e^(-z^2/2). $
Its bell curve is symmetric about zero. Write $Phi(z)=P(Z<=z)$ for the area to the left of $z$. Symmetry gives $Phi(-z)=1-Phi(z)$.

#plate[
  #image("../art/distributions-bell.svg", width: 100%, alt: "At one standard deviation on either side, the two tails have area about 0.1587 each and the middle has area 0.6827.")
][The central band is within one standard deviation of the mean. The equal tails extend beyond the visible window. Areas are rounded.]

A normal variable with mean $mu$ and standard deviation $sigma>0$ has the distribution of $mu+sigma Z$. We write $X tilde.op N(mu,sigma^2)$ with the *variance* as the second argument. Undo the shift and stretch to find its *standard score*
$ Z=(X-mu)/sigma. $
Since $sigma$ is positive, an upper cutoff $x$ becomes $(x-mu)/sigma$ with the same inequality direction.

#plate[
  #table(columns: 6,
    [$z$], [0], [0.25], [0.50], [0.75], [1.00],
    [$Phi(z)$], [.5000], [.5987], [.6915], [.7734], [.8413],
    [$z$], [1.25], [1.50], [1.75], [2.00], [3.00],
    [$Phi(z)$], [.8944], [.9332], [.9599], [.9772], [.9987])
][Left-tail areas rounded to four decimal places. Reflect the argument for negative scores.]

#worked[An interval and an upper cutoff][
  Standardizing $-2$ and 10 under $N(2,16)$ gives $-1$ and 2. Subtract left-tail areas to find
  $ P(-2<=X<=10)=Phi(2)-Phi(-1)
    approx 0.9772-0.1587=0.8185. $

  This uses the rounded table. More precise areas give 0.8186 to four places.

  For a one-sided 95% limit use $Phi(1.645) approx 0.95$. Transform back to get $2+4(1.645)=8.58$ seconds. A central 95% band instead leaves 2.5% in each tail, using $Phi(1.96) approx 0.975$ and cutoffs $2 plus.minus 4(1.96)$.
]

== When is the curve useful?

A signed measurement error can reasonably extend to either side of its center. Check observed values for skew, gaps, and unusually heavy tails. A bell curve fitted by its middle can miss extremes. A strict bound also matters. A normal model for a short nonnegative wait could place noticeable probability on negative times.

For more percentile calculations, useful approximate standard scores for left areas 0.75, 0.90, 0.99 are 0.6745, 1.2816, 2.3263 respectively. A score converts to original units by multiplying by $sigma$ and adding $mu$.

#practice[
+ For the clock, find $P(X<0)$ and $P(X>8)$. Interpret the sign of the first event.
+ Find the central 95% band in seconds and the 90th percentile. Which cutoff would matter for a delay exceeded about one time in ten?
+ A normal variable has median 20 and 75th percentile about 22.698. Estimate its standard deviation.
+ A proposed normal waiting-time model has mean 2 minutes and standard deviation 4 minutes. Estimate the fraction of impossible predictions and suggest a different model with a stated assumption.
][
+ Zero seconds standardizes to $-0.5$. Thus $P(X<0) approx 1-0.6915=0.3085$, the fraction of early readings if positive means late. Eight standardizes to 1.5, giving upper tail $1-0.9332=0.0668$.
+ The band is $2 plus.minus 7.84$, from $-5.84$ to $9.84$. The 90th percentile is $2+4(1.2816) approx 7.13$. Use the latter for a one-in-ten upper exceedance.
+ Symmetry gives $mu=20$. Then $22.698 approx 20+0.6745 sigma$, so $sigma approx 2.698/0.6745=4$.
+ The chance of a negative wait is again about $0.3085$. If arrivals follow a constant-rate Poisson process, an exponential wait with rate $1/2$ per minute matches the mean and stays nonnegative. Its spread would need checking against data.
]

= One wait plus another

A traveler makes two transfers. Suppose the waits $X$ and $Y$ are *independent* and both uniform on $[0,8]$ minutes. The total $S=X+Y$ ranges from 0 to 16. Would you assign the same chance to the first four minutes of this range as to the next four?

== A map of possible pairs

Draw one axis for each wait. A rectangle of width $a$ and height $b$ inside the square has probability $(a/8)(b/8)=a b/64$ by independence. Regions cut by diagonals can be approximated by ever smaller rectangles. Their probability is also their area divided by 64.

#plate[
  #image("../art/distributions-square.svg", width: 98%, alt: "Two squares of side eight. The line x plus y equals four cuts off area eight at lower left. At total twelve it cuts off area eight at upper right.")
][Numbers inside the regions are areas. On the left the small triangle gives $S<=4$. On the right the small triangle gives $S>12$, except for a boundary of zero area.]

#worked[How much connection time?][
  For $0<=s<=8$, the region $x+y<=s$ is a triangle with legs $s$. Its probability is $s^2/128$. At 4 minutes we get $16/128=1/8$. At 8 minutes we get $64/128=1/2$. The second four-minute interval therefore gets $1/2-1/8=3/8$.

  For $8<=s<=16$, count the uncovered corner. Each leg has length $16-s$. Thus $P(S<=s)=1-(16-s)^2/128$. Twelve minutes covers $7/8$ of trips.
]

== Combine two discrete variables

For discrete independent $X,Y$, fix a possible total $s$. If $X=x$, the other value must be $s-x$. These routes are disjoint for different choices of $x$. Adding their probabilities gives the *convolution*
$ P(X+Y=s)=sum_x P(X=x)P(Y=s-x). $

For example, two independent buses each have a 0.2 chance of a three-minute delay and otherwise no delay. Total delay 3 can come from $(0,3)$ or $(3,0)$. The probability is $0.8(0.2)+0.2(0.8)=0.32$. If the buses share a delay, use the actual joint probabilities in the sum.

== The first or the last?

If either of two buses works, the wait is $min(X,Y)$. It exceeds $t$ only if both waits exceed $t$. If two friends travel separately and you need both, the wait is $max(X,Y)$. It is at most $t$ only if both are ready by $t$. These intersection events lead to products under independence.

#practice[
+ For the two-transfer model, find the mean and variance of $S$. Compare its variance with that of a uniform variable on $[0,16]$.
+ Find the smallest total allowance covering 95% of trips. Select the right triangle before solving.
+ Using the same independent waits, find $P(min(X,Y)<=2)$ and $P(max(X,Y)<=2)$. Explain the difference.
+ Suppose the timetables lock together so that $Y=8-X$. Check the marginal law of $Y$ and find the distribution of $S$. What fails in the square argument?
][
+ Each wait has mean 4 and variance $8^2/12=16/3$. Add means and, by independence, variances to get $E(S)=8$ and $"Var"(S)=32/3$. A uniform 16-minute interval would have variance $16^2/12=64/3$, twice as large.
+ Since the median is 8, use the upper corner. Set $(16-s)^2/128=0.05$. Within the range, $16-s=sqrt(6.4)$, so $s=16-sqrt(6.4) approx 13.47$ minutes.
+ The minimum exceeds 2 when both exceed 2. Its complement has chance $1-(6/8)^2=7/16$. The maximum is at most 2 when both waits are that short, giving $(2/8)^2=1/16$.
+ Reflection about 4 preserves every interval length, so $Y$ is still uniform. The sum is always 8. All pairs lie on one diagonal. The rectangle probabilities no longer factor because learning one wait determines the other.
]

= A shared kind of day

Four trains each have a 20% chance of being late. A planner suggests the binomial distribution. A second planner asks whether all four run on the same day. Why could the answer matter?

Suppose a day is quiet with probability $3/4$ and busy with probability $1/4$. On a quiet day the trains are late independently with chance 0.1 each. On a busy day they are late independently with chance 0.5 each. First choose the day type once, then generate all four outcomes.

== Mix whole distributions

The late chance for one train is $0.75(0.1)+0.25(0.5)=0.2$. For the count $X$, let $b_(k)(p)$ be the mass at $k$ of a binomial count in four trials. The two routes to $k$ late trains give
$ P(X=k)=0.75 b_(k)(0.1)+0.25 b_(k)(0.5). $

#plate[
  #image("../art/distributions-mix.svg", width: 99%, alt: "The shared day model has larger chances of zero delays and four delays than the independent model.")
][The dark bars mix two day types. The outlined bars use four independent trials with probability 0.2. Look at both ends of the distribution.]

#worked[One delay changes the forecast][
  If the first train is late, the chance of a busy day rises to
  $ (0.25 dot 0.5)/(0.75 dot 0.1+0.25 dot 0.5)=0.625. $
  The second train's late probability becomes $0.375(0.1)+0.625(0.5)=0.35$. The first delay carries information about the common day type. Independence within each day type coexists with dependence in the mixed population.
]

== Where the extra variance comes from

For each day type $D$, write $m_D$ for its conditional mean count and $v_D$ for its conditional variance. The overall mean $mu$ is the weighted mean of the $m_D$ values. To measure a deviation from $mu$, take two steps,
$ X-mu=(X-m_D)+(m_D-mu). $
Within type $D$, the first term averages to zero and the second is constant. Thus the cross term vanishes when we square and average within a type. Average once more across types.

#idea[Total variance][
  $ "Var"(X)=E(v_D)+"Var"(m_D). $
  The first term measures variation within types. The second measures variation between the centers of the types.
]

#worked[Four trains on one day][
  The conditional means are 0.4 and 2, giving overall mean 0.8. The conditional variances are $4(0.1)(0.9)=0.36$ and $4(0.5)(0.5)=1$. Their weighted mean is 0.52.

  The day means contribute $0.75(0.4-0.8)^2+0.25(2-0.8)^2=0.48$. The total variance is 1, greater than the $4(0.2)(0.8)=0.64$ from a single binomial model.
]

#practice[
+ Compute the probability of no late trains in the shared-day model. Compare with four independent trains at probability 0.2.
+ Find the chance that the first two trains are both late, then calculate the covariance of their indicators.
+ Given no delays in the first two departures, update the chance of a busy day. Predict the third train's late probability.
+ A new study chooses one train from each of four independently selected days, with all random choices independent across days. Which of the two plotted distributions applies and why?
][
+ Staying on time throughout has probability $0.75(0.9)^4+0.25(0.5)^4=0.5077$. The independent model gives $0.8^4=0.4096$. The shared quiet day makes a clean run more common.
+ The joint chance is $0.75(0.1)^2+0.25(0.5)^2=0.07$. Subtract $0.2^2$ to get covariance 0.03. Each of the twelve ordered cross terms adds 0.03 to the independent count variance.
+ The busy route has weight $0.25(0.5)^2=0.0625$. The quiet route has weight $0.75(0.9)^2=0.6075$. The updated busy chance is $0.0625/0.67 approx 0.0933$. The next late chance is $0.1+0.4(0.0625/0.67) approx 0.1373$.
+ The outlined binomial bars apply. Each train still has marginal late chance 0.2. Choosing fresh day types independently for each train eliminates the shared source of dependence.
]

= How many shuttle seats?

Each hour ends with a shuttle departure. Each request uses one seat. The dispatcher wants the *smallest whole capacity* covering all requests in at least 95% of hours. Mean demand is three seats per hour.

Two models fit this average. The first uses a Poisson process at rate 3 per hour. The second assigns each hour a quiet or busy type with probabilities $3/4$ and $1/4$. Given the type, requests follow a homogeneous Poisson process at rate 2 or 6 per hour respectively.

== Build the two forecasts

Let $N$ count requests in one entire hour. Write $F_(m)(c)$ for the CDF at capacity $c$ of a Poisson count with mean $m$. The first model gives $F_3(c)$. The second gives
$ G(c)=0.75 F_2(c)+0.25 F_6(c). $
The same type applies throughout an hour.

#plate[
  #image("../art/distributions-capacity.svg", width: 100%, alt: "Circles for mixed hours and squares for a single rate climb toward one as seats increase. The 95 percent guide crosses at different capacities.")
][The horizontal guide marks the target. Squares use one rate. Circles mix the quiet and busy hours. Lines connect integer capacities to guide the eye.]

#worked[Make a column without a special calculator][
  For a quiet hour start with $p_0=e^(-2)$. Multiply by $2/1$, then $2/2$, then $2/3$, continuing to build the masses. Keep a running sum. For example,
  $ F_2(3)=e^(-2)(1+2+2+8/6) approx 0.85712. $
  Repeat the same recursion with 3 and 6 for the other columns.
]

#plate[
  #table(columns: 4,
    [Seats $c$], [$F_2(c)$], [$F_3(c)$], [$F_6(c)$],
    [4], [0.94735], [0.81526], [0.28506],
    [5], [0.98344], [0.91608], [0.44568],
    [6], [0.99547], [0.96649], [0.60630],
    [7], [0.99890], [0.98810], [0.74398],
    [8], [0.99976], [0.99620], [0.84724],
    [9], [0.99995], [0.99890], [0.91608],
    [10], [0.99999], [0.99971], [0.95738])
][Cumulative probabilities rounded to five places. To certify a minimum, check the chosen row and the one immediately above it.]

== A second way to judge a shortage

The chance of a shortage treats one stranded passenger and six alike. For a capacity $c$, the actual number without seats is $L=max(N-c,0)$. In a Poisson hour of mean $m$, use $k p_k=m p_(k-1)$ to calculate
$ E(L)=sum_(k=c+1)^infinity (k-c)p_k
  = m P(N>=c)-c P(N>c). $

Lowering the index in $k p_k$ shifts the first limit to $c$. The second term still starts at $c+1$. For mixed hours, calculate this expectation within each type and then weight the answers.

#worked[Change the mix][
  Suppose the busy-hour share changes from $1/4$ to $w$. Seven seats then cover about
  $ (1-w)(0.99890)+w(0.74398)=0.99890-0.25492w $
  of hours. Requiring this to reach 0.95 gives $w<=0.04890/0.25492 approx 0.192$. A decision about the vehicle can depend on how frequently busy hours occur, even with both arrival rates fixed.
]

#pagebreak()
== A clue before departure

Suppose the dispatcher can use the first half hour to decide whether to call for a larger vehicle. In a quiet hour the count in thirty minutes has mean 1. In a busy hour it has mean 3. Observing no requests shifts the chances of the two types. Counts in disjoint intervals are independent *given the type*. In the mixed model, news about the first half carries information about the other half.

#practice[
+ Verify that both models have mean 3. Find the variance in each. What would you look for in a long record of hourly counts to help choose between the models?
+ Find the minimum capacity under the single-rate model. If the mixed model describes the station, what fraction of hours would this vehicle actually cover?
+ Find the minimum capacity under the mixed model. If a new promise requires 95% coverage *within each type* of hour, what capacity would you choose?
+ Under the mixed model, estimate the mean number of passengers left without a seat at capacity 8. Compare with the probability of any shortage. About how many passengers are left behind on average during hours with shortages?
+ Under the mixed model, no requests arrive in the first half hour. Find the updated probability of a busy hour. Predict the chance of no requests in the remaining half hour. Compare with the unconditional half-hour chance.
+ Write a decision note for the dispatcher. Include the dependence on the model, which target you used, and one way to check whether the assumptions miss an important source of demand.
][
+ The single-rate model gives mean and variance 3. The mixed mean is $0.75(2)+0.25(6)=3$. Its average within-type variance is also 3. The extra variance of the means is $0.75(2-3)^2+0.25(6-3)^2=3$, giving total variance 6. Compare the observed spread and upper tail with both forecasts, and check for identifiable busy hours.
+ The single-rate column crosses 0.95 between 5 and 6, so choose 6. In mixed hours the same capacity gives $0.75(0.99547)+0.25(0.60630) approx 0.8982$. About 10.2% of hours would have a shortage.
+ For seven seats $G(7) approx 0.9352$. For eight $G(8) approx 0.9616$. Monotonicity makes eight the minimum. Within busy hours the first row reaching 0.95 is ten, while quiet hours already reach it at five. Use ten to satisfy both groups.
+ Using the rounded table gives $2(1-0.99890)-8(1-0.99976)=0.00028$ for a quiet hour and $6(1-0.74398)-8(1-0.84724)=0.31404$ for a busy hour. Keeping extra digits in the recursion gives 0.000294 and 0.314021 to six places. Subtraction magnifies the relative rounding error in the small quiet-hour answer. Weighting gives about 0.079 passenger per hour. The chance of any shortage is about $1-0.9616=0.0384$. In affected hours the average shortage is about $0.079/0.0384 approx 2.1$ passengers.
+ The two routes to zero calls in the first half have probabilities $0.75e^(-1)$ and $0.25e^(-3)$. The updated busy chance is $w=1/(3 e^2+1) approx 0.0432$. The chance of zero calls in the second half is $(1-w)e^(-1)+w e^(-3) approx 0.3541$. Before seeing the first half, the probability was $0.75e^(-1)+0.25e^(-3) approx 0.2884$.
+ One recommendation is, “For 95% coverage across all hours, reserve eight seats if quiet and busy hours occur in the proposed mix. Six seats would cover the target at a single steady rate but would leave shortages in about one in ten mixed hours. Record requests by hour and by train arrival, including those turned away. Compare overflow frequencies with the two predictions. If one arrival brings whole groups at once, model group sizes before fixing a longer contract.”
]
