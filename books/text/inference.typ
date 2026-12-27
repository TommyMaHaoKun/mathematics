#import "../press.typ": *
#show: course.with("inference", 17, 21, [A new rehearsal cue seems to improve timing. How much of the difference could chance explain?])
#start[You can compute sample means and variances, work with conditional probabilities, use binomial and normal distributions, differentiate logarithms, and integrate powers.][You will estimate an effect, build and check intervals, compare statistical tests, update a probability model, and decide what a rehearsal trial supports.]

= Whose improvement?

A music class tries a new visual cue for keeping time. The students using it miss the beat by 21 milliseconds on average. Students using the usual cue miss by only 9. Should the teacher drop the new cue? Before calculating, list two facts you would want about how students entered the groups.

We will use invented studies throughout. Smaller timing errors are better. Define each student's score as the mean *absolute* timing error over a full phrase. This avoids canceling early and late beats. We measure improvement as usual error minus new error, so a positive difference favors the new cue.

== Imagine seeing both possible results

#plate[
  #table(columns: 4,
    [Player], [Usual], [New], [Assigned],
    [A], [8], [6], [Usual],
    [B], [10], [8], [Usual],
    [C], [22], [20], [New],
    [D], [24], [22], [New])
][A thought experiment in milliseconds. The two score columns show potential outcomes for the same rehearsal. In a real rehearsal we would observe only the assigned outcome.]

#worked[An apparent penalty][
  The new cue reduces each potential error by 2 milliseconds. Its mean benefit for these four students is also 2. But with the assignments shown, the observed comparison is
  $ (8+10)/2-(20+22)/2=-12. $
  The less accurate players got the new cue. Their starting disadvantage overwhelms the benefit in the comparison between groups.
]

== Name the target

An *estimand* is the precise quantity we want to learn. Here one target is the average benefit if each of these four students could use either cue under the same conditions. Another is the average benefit for next year's incoming class. The second question requires information about who these students represent.

A *statistic* is computed from observed data. A statistic used to estimate a target is an *estimator*. A particular number it produces is an *estimate*. Our difference of observed group means is an estimator. Its usefulness depends on how the data were generated.

== Two distinct uses of chance

*Random sampling* from a roster gives a known way for students to enter the study. *Random assignment* decides which cue a participant receives. To split four players evenly, shuffle four names thoroughly and give the first two the new cue. Each player has a half chance of entering either group. Over such assignments, the mean in each group averages to the mean of its full potential-outcome column. Their difference therefore targets the average benefit.

One unit can supply many measurements. If the teacher assigns cues to players and records 40 beats per player, the randomized units are still the players. Beats from one player share timing habits. Treating them as 40 independent participants would distort the precision calculation.

#practice[
+ Reverse all assignments in the table. Find the observed benefit. Average it with the original comparison and explain the result.
+ The teacher randomly samples 30 students, then lets each choose a cue. Which use of chance is present? Name a reason the comparison could be misleading.
+ A director assigns one cue to an entire ensemble. There are six ensembles and 90 musicians. Identify the units of assignment and suggest a suitable summary per unit.
+ Define an estimand for the question “Does the new cue help beginners on fast passages?” Include the direction, time window, units, and population.
][
+ Usual now averages $(22+24)/2=23$ and new averages $(6+8)/2=7$, giving 16. The two estimates average $(-12+16)/2=2$. Across the complementary assignments each player contributes once to each treatment mean.
+ Sampling is random. Assignment is by choice. Students who already struggle with tempo may be especially eager to try the new cue, mixing baseline skill with the cue comparison.
+ The six ensembles receive the assignments. One summary could average each member's phrase error within an ensemble, giving six ensemble means. Specify whether the target weights ensembles equally or musicians equally.
+ One possible target is the mean reduction, usual minus new, in absolute beat error in milliseconds over the first minute of a fixed fast passage for all first-year beginners at the school. This fixes the population and measurement before the rehearsal.
]

= An estimator has a distribution

In a listening test a correct response earns 1 and an incorrect response earns 0. Model four independent trials with the same success probability $p$. The count $K$ has a binomial distribution. Which value of $p$ should you report if the listener gets one correct?

The sample fraction $hat(p)=K/4$ gives $1/4$. A second proposal adds one imagined success and one imagined failure, giving $tilde(p)=(K+1)/6=1/3$. To compare the procedures, study what each would do over repeated sets of four.

#plate[
  #image("../art/inference-bias.svg", width: 100%, alt: "Disk areas show the five count probabilities for four trials at p equal to one quarter. Adjusted estimates move inward from the two extremes, toward one half.")
][At $p=1/4$ the five counts have probabilities $81,108,54,12,1$ divided by 256. Disk area represents probability. The dashed line is the target. The adjustment multiplies the distance from one half by $2/3$.]

== Bias and precision

The *sampling distribution* of an estimator is its probability law over repeated data sets under the same procedure. Its *bias* is its mean minus the target. Its *standard error* is its standard deviation. Both can depend on the true parameter.

#worked[Raw and adjusted fractions][
  Since $E(K)=4p$ and $"Var"(K)=4p(1-p)$, the raw fraction has mean $p$ and variance $p(1-p)/4$. It is unbiased.

  The adjusted mean is $(4p+1)/6$. Its bias is $(1-2p)/6$ and its variance is $4p(1-p)/36$. Scaling by six compresses the fluctuations more than scaling by four. The shift toward one half introduces bias unless $p=1/2$.
]

#pagebreak()
== Put both errors on one scale

The *mean squared error* of an estimator $T$ for $p$ is $E((T-p)^2)$. Insert and subtract its mean,
$ T-p=(T-E(T))+(E(T)-p). $
On squaring and averaging, the cross term vanishes because $T-E(T)$ has mean zero. Thus
$ "MSE"(T)="Var"(T)+("bias"(T))^2. $

At $p=1/4$ the raw mean squared error is $3/64 approx 0.04688$. The adjusted fraction has variance $1/48$ and bias $1/12$. Its mean squared error is $1/48+1/144=1/36 approx 0.02778$. Under this loss, the reduction in variation outweighs the bias here.

At $p=0$ the raw estimate is always exactly right. The adjusted estimate is always $1/6$. Choosing an estimator requires saying what errors cost and which parameter values matter.

#practice[
+ At $p=1/2$, calculate the two standard errors and mean squared errors. Why do both biases vanish?
+ Show that the adjusted estimate has mean squared error $1/36$ for *every* $p$ in this four-trial experiment.
+ At $p=0.05$ which estimator has lower mean squared error? Would a claim that adjustment always helps be justified?
+ Use $n$ trials instead of four. Find the bias of $(K+1)/(n+2)$ and show that its mean squared error tends to zero for fixed $p$.
][
+ The raw variance is $1/16$, giving standard error $1/4$. The adjusted variance is $1/36$, giving standard error $1/6$. Both means equal the target at the center of the shrinkage, so the mean squared errors equal those variances.
+ Add $4p(1-p)/36$ to $(1-2p)^2/36$. The numerator becomes $4p-4p^2+1-4p+4p^2=1$.
+ The raw error is $(0.05 times 0.95)/4=0.011875$, below $1/36$. The adjusted estimator loses here, just as it does at zero.
+ The mean is $(n p+1)/(n+2)$, giving bias $(1-2p)/(n+2)$. Add its square to $n p(1-p)/(n+2)^2$. The numerator grows at most linearly and the denominator quadratically, so the result tends to zero.
]

= Read a likelihood curve

Another listener answers seven of ten independent items correctly. Assume the items all have the same success probability $p$. How strongly does this particular record favor $p=0.7$ over $p=0.5$?

== Hold the data fixed

For a specified sequence of seven successes and three failures the probability is $p^7(1-p)^3$. Now keep the observed sequence fixed and vary $p$. This same expression, viewed as a function of the candidate parameter, is the *likelihood* $L(p)$.

If only the count was recorded, its probability is $binom(10,7)p^7(1-p)^3$. The extra factor 120 is the number of orders. It is constant in $p$, so it cancels in every likelihood ratio.

#plate[
  #image("../art/inference-likelihood.svg", width: 99%, alt: "Relative likelihood for seven successes in ten trials rises from zero to a peak at 0.7, then falls to zero. At 0.5 it is about 44 percent of its peak.")
][Divide every likelihood by its largest value. The peak has height 1. A candidate at half that height gives half the probability of the recorded data compared with the peak.]

#worked[Compare two explanations][
  The likelihood ratio is
  $ (L(0.7))/(L(0.5))=(0.7^7 0.3^3)/(0.5^10) approx 2.277. $
  The observed sequence is about 2.28 times as probable under the first candidate as under the second. To assign probabilities to the candidates themselves, we would also need a probability model for those candidates.
]

== Find the maximum

For $k$ successes in $n$ independent trials, maximize the log likelihood. The logarithm is increasing, and it turns products into sums. When $0<k<n$ and $0<p<1$, write
$ l(p)=k ln(p)+(n-k)ln(1-p). $
The derivative is
$ l'(p)=k/p-(n-k)/(1-p)=(k-n p)/(p(1-p)). $
It is positive before $k/n$ and negative afterward. The *maximum likelihood estimate* is therefore $hat(p)=k/n$. The likelihood itself handles the endpoints. With no successes $(1-p)^n$ is largest at 0. With all successes $p^n$ is largest at 1.

#idea[What would change the curve?][
  Independence and a common probability make the sequence probability a simple product. If a listener learns the pattern or grows tired, successive probabilities can change. A different model may use item order as well as the total.
]

#practice[
+ For the observed seven successes, compare $p=0.6$ with $p=0.4$ using a likelihood ratio. Simplify before evaluating.
+ Write the log likelihood for three successes in eight trials. Locate its maximum and check the derivative sign at 0.5.
+ Two records both give a sample fraction of 0.7. One has 7 successes in 10, the other 70 in 100. Compare their likelihood ratios for 0.7 against 0.5.
+ A Poisson count of mean $lambda$ has mass $e^(-lambda)lambda^k/(k!)$. Four independent equal-length intervals give counts 2, 0, 1, 5. Find the maximum likelihood estimate of the mean per interval.
][
+ The ratio simplifies to $(0.6/0.4)^(7-3)=1.5^4=5.0625$. Three success factors cancel against the three failure factors in the reverse direction.
+ The log likelihood up to an additive constant is $3ln(p)+5ln(1-p)$. It peaks at $3/8$. At 0.5 the derivative is $3/0.5-5/0.5=-4$, already negative.
+ The second record multiplies both exponents by ten. Its ratio is the first ratio raised to the tenth power, about $2.277^10$, far larger than 2.277. Equal point estimates can carry different amounts of evidence.
+ Multiply the masses. The parameter-dependent part is $e^(-4lambda)lambda^8$. Its log has derivative $-4+8/lambda$, positive below 2 and negative above. Thus the estimate is two events per interval.
]

= What does 95 percent cover?

Suppose a timing instrument gives independent normal measurements with unknown mean $mu$ milliseconds and known standard deviation $sigma=10$ milliseconds. A sample of 25 gives mean 53. How large a range should we put around 53 to reflect the uncertainty in estimating $mu$?

== Start with a probability statement

For repeated samples of size $n$, the mean is normal with mean $mu$ and standard error $sigma/sqrt(n)$. Standardizing gives $Z=(overline(X)-mu)/(sigma/sqrt(n))$. About 95% of a standard normal curve lies between $-1.96$ and 1.96. Rearrange the event $abs(Z)<=1.96$ to obtain
$ overline(X)-1.96 sigma/sqrt(n) <= mu <= overline(X)+1.96 sigma/sqrt(n). $
This is a two-sided 95% *confidence interval* procedure, using a rounded critical value. Its endpoints vary from sample to sample. The target stays fixed.

#plate[
  #image("../art/inference-coverage.svg", width: 97%, alt: "Twenty confidence intervals of half-width 3.92 surround simulated means. A line at 50 meets all but the intervals numbered 7 and 11.")
][Twenty simulated sample means when $mu=50$, with their intervals. Samples 7 and 11 miss the target line. Coverage describes repetitions over the model, with no fixed quota per twenty samples.]

#pagebreak()
#worked[Report the estimate and interval][
  The standard error is $10/sqrt(25)=2$ milliseconds. The margin is $1.96(2)=3.92$. Report a mean of 53 milliseconds with a 95% confidence interval from 49.08 to 56.92 milliseconds.

  In repeated use under the assumptions, about 95% of intervals made this way contain the true mean. The observed endpoints are now fixed. A probability distribution over $mu$ given these data would require further assumptions.
]

== Precision has a cost

For a desired half-width $h$, solve $1.96 sigma/sqrt(n)<=h$. This gives $n>=(1.96 sigma/h)^2$. Halving the margin requires four times as many observations. Collecting more measurements around a miscalibrated instrument's reading could still miss the physical target. Identify the mean being estimated.

#plate[
  #table(columns: 4,
    [Central coverage], [90%], [95%], [99%],
    [Normal cutoff], [1.645], [1.960], [2.576])
][For a central interval, divide the probability left outside the interval equally between the two tails.]

#practice[
+ With the same mean and sample size, form the 90% and 99% confidence intervals. Which is wider, and why?
+ How many observations are needed for a 95% margin no larger than 2 milliseconds at $sigma=10$?
+ Does the 95% interval for $mu$ also capture about 95% of individual measurements? For $mu=50$, compare a central 95% range of individual readings with the width of the mean interval.
+ A new observation $X_"new"$ is independent of the sample. Derive a 95% prediction interval for it using the difference $X_"new"-overline(X)$. Keep the known-variance normal assumptions.
][
+ Use half-widths $1.645(2)=3.29$ and $2.576(2)=5.152$. The intervals are $[49.71,56.29]$ and $[47.848,58.152]$. Greater coverage uses more of the normal tails and needs a larger margin.
+ Require $n>=((1.96 times 10)/2)^2=96.04$. Round up to 97 observations because 96 falls just short.
+ Individual observations have standard deviation 10. Their central range is $50 plus.minus 19.6$, width 39.2, against width 7.84 for the mean interval. Individual readings vary much more than sample averages.
+ The difference has mean zero and variance $sigma^2+sigma^2/n$ by independence. Its normal quantiles give $overline(X) plus.minus 1.96 sigma sqrt(1+1/n)$. At 53 and $n=25$ this gives approximately $53 plus.minus 19.99$ milliseconds.
]

= A plausible range for a proportion

A listener scores 7 out of 10. Another listener scores 20 out of 20. Should the second estimate come with zero uncertainty? The probability of twenty successes in a row at $p=0.9$ is $0.9^20 approx 0.122$. Several values of $p$ could readily have produced a perfect record.

== Let each candidate supply its own spread

With independent Bernoulli trials, $hat(p)=K/n$ has standard error $sqrt((p(1-p))/n)$. Replacing $p$ by $hat(p)$ gives an estimated standard error of zero after a perfect record. The resulting normal interval, called the Wald interval, collapses to a single point there.

Instead, for each candidate $p$ ask whether the sample fraction is within $z$ of that candidate in standard error units. In the *score interval* or *Wilson interval* we keep the candidates satisfying
$ abs(hat(p)-p)<=z sqrt((p(1-p))/n). $

#plate[
  #image("../art/inference-score.svg", width: 94%, alt: "The absolute gap from 0.7 lies below the allowed score margin between 0.397 and 0.892, the two intersections.")
][For 7 successes in 10 and $z=1.96$, keep the values of $p$ between the intersections. The V measures the observed gap. The arch is the margin allowed by each candidate.]

== Turn the picture into endpoints

Both sides are nonnegative. Square, multiply by $n$, and bring all terms to the left. With $k=n hat(p)$ the inequality becomes
$ (n+z^2)p^2-(2k+z^2)p+k^2/n <= 0. $
The parabola opens upward. Its roots enclose the accepted region. Apply the quadratic formula to obtain the midpoint $c$ and half-width $h$,
$ c=(k+z^2/2)/(n+z^2), quad h=(z sqrt(n hat(p)(1-hat(p))+z^2/4))/(n+z^2). $

#worked[Use the score interval][
  For $n=10$, $k=7$, and $z=1.96$, the midpoint is $8.9208/13.8416 approx 0.6445$. The half-width is
  $ (1.96 sqrt(2.1+0.9604))/13.8416 approx 0.2477. $
  Our approximate 95% interval is $[0.397,0.892]$. For comparison, substituting the sample fraction in the standard error gives $0.7 plus.minus 0.284$, or $[0.416,0.984]$.
]

== Check the actual coverage

The normal cutoff is an approximation for binomial data. When $p=0.1$ and $n=10$, the allowed margin is about 0.186. Only $K=0,1,2$ put $K/10$ within that margin of 0.1. The actual coverage at this parameter is
$ 0.9^10+10(0.1)0.9^9+45(0.1)^2 0.9^8 approx 0.930. $
The nominal 95% label states a design goal. With a discrete count, the probability jumps as a new count qualifies.

#practice[
+ Find the score interval for zero successes in 20 trials. Use symmetry to give the interval for twenty successes.
+ For seven successes in ten, check $p=0.5$ and $p=0.95$ directly against the original inequality.
+ When $p=0.5$ and $n=10$, which counts produce intervals containing 0.5? Find the exact coverage by counting the excluded outcomes.
+ For zero successes in 20, solve $(1-p)^20=0.05$. What happens to the chance of this result for larger $p$? Explain how the calculation differs from the two-sided score interval.
][
+ At $k=0$, $c=h=z^2/(2(n+z^2))$. The interval is $[0,3.8416/23.8416] approx [0,0.161]$. Interchanging failures and successes gives $[0.839,1]$.
+ At 0.5, the gap 0.2 is below $1.96 sqrt(0.25/10) approx 0.310$. At 0.95, the gap 0.25 exceeds $1.96 sqrt(0.0475/10) approx 0.135$. Only the first candidate stays.
+ The margin is about 0.310, so counts from 2 to 8 qualify. The two tails have $2(1+10)=22$ of the $2^10$ equally probable sequences. Coverage is $1-22/1024 approx 0.979$.
+ The solution is $1-0.05^(1/20) approx 0.139$. Larger values make zero successes even less likely. This upper bound uses an exact binomial probability and spends all 5% in one tail. The score calculation uses a central normal cutoff.
]

= How surprising is ten out of twelve?

A listener hears two short patterns and chooses which one came first in a longer phrase. On each of twelve trials a fresh fair coin determines the correct answer, hidden from the listener. Under pure guessing with no information about the coin, the chance of success is one half on every trial. The listener gets ten correct.

== Specify an extreme result in advance

The *null hypothesis* $H_0$ is the model we will check. Here the count $K$ is binomial with $n=12$ and $p=1/2$. The planned *alternative* $H_1$ says $p>1/2$ for independent trials. High counts give evidence in its direction. Before listening we decide to use the probability of a count at least as high as the observed one.

#plate[
  #image("../art/inference-tail.svg", width: 99%, alt: "Under guessing the central count 6 has 924 of 4,096 orders. Highlighted tails at counts 0 through 2 and 10 through 12 each have 79 orders.")
][Under guessing, all 4,096 ordered correctness records are equally likely. The dark bars mark the upper tail starting at 10. The pale bars mark the equally distant lower tail.]

#worked[Include the more extreme records][
  Ten correct has $binom(12,10)=66$ possible orders. Eleven correct adds 12 more and twelve adds one. Under the null,
  $ P_0(K>=10)=(66+12+1)/4096 approx 0.0193. $
  This is the one-sided *p-value*. The probability of exactly ten correct would leave out the strongest possible results.
]

== Connect the number to a decision

A p-value is the probability, under the null model, of a test statistic at least as extreme as the observed statistic in the prespecified sense. If we plan to reject at p-values at most $alpha=0.05$, this result leads us to reject the guessing model.

How often will we reject it when it is true? Nine correct gives a tail of $(220+79)/4096 approx 0.0730$. Thus ten is the smallest count that triggers rejection. The actual rejection probability under guessing is 0.0193, below the chosen 0.05 level. A *Type I error* occurs when a true null is rejected.

#idea[Which probability did we calculate?][
  We calculated a tail probability given guessing. To find the probability of guessing given the result would require information about the frequency of guessing and the behavior of listeners who have information.
]

== A different question uses a different tail

Suppose consistent reversal of the two patterns would also matter. Choose $abs(K-6)$ as the statistic. At ten correct, the observed distance is four. The two-sided p-value includes both $K>=10$ and $K<=2$. By symmetry it is $158/4096 approx 0.0386$. For an asymmetric null, one must check the chosen definition of extremeness before doubling a tail.

The same logic explains interval inversion. For each candidate parameter run a test of that value, and keep all values that survive. The set misses the truth exactly when the test of the true value rejects. The score inequality in the previous lesson keeps the candidates that survive a two-sided standardized check.

#practice[
+ Find the one-sided p-value after eleven successes. Would a test at the 1% level reject?
+ A listener gets two correct. Compare the planned upper-tail test with the two-sided distance test at 5%.
+ A student sees the result, then chooses the more favorable one-sided test at level 0.05. Describe a defect in this plan. Compute its actual rejection probability under guessing for these twelve trials.
+ The same three recorded questions are played four times in the same order. How might a listener's responses undermine the binomial model?
][
+ The count must be 11 or 12. The probability is $(12+1)/4096 approx 0.00317$, so the 1% test rejects.
+ The upper-tail probability is $1-(1+12)/4096 approx 0.9968$, so it gives no rejection. The distance is four, giving the same two-sided 0.0386 as for ten. A reversal is worth investigating.
+ The choice uses either extreme as a route to rejection. Here it rejects for $K<=2$ or $K>=10$, with probability $158/4096 approx 0.0386$. Discreteness keeps this particular number below 5%, but it is twice the planned one-tail error. In other designs the combined error can exceed 5%.
+ A listener may remember an answer and repeat it every time the same question appears. The four correctness indicators can move together. A calculation assuming twelve fresh independent trials would then count too many independent decisions.
]

= How often would we notice?

Imagine a listener with true success probability 0.8. Would twelve trials usually reveal the skill? The planned test from the previous lesson rejects the guessing model at ten or more correct. To evaluate this rule under skill, keep the rejection boundary fixed and change the distribution used to calculate its probability.

== Power depends on the alternative

The *power* at a particular parameter is the probability of rejecting the null when that parameter is true. A *Type II error* is a failure to reject when the alternative is true. At a specified alternative, its probability is one minus power.

#worked[A skilled listener may miss the cutoff][
  With independent trials at $p=0.8$ the power is
  $ 66(0.8)^10 (0.2)^2+12(0.8)^11 (0.2)+0.8^12 approx 0.558. $
  About 44% of such listeners would miss the boundary. A single failure to reject is compatible with considerable skill.
]

#plate[
  #image("../art/inference-power.svg", width: 94%, alt: "Rejection probability increases with true skill. At 0.8 the curve for 20 trials reaches 0.804 and that for 12 trials reaches 0.558.")
][The shorter test rejects at 10 of 12 and the longer at 15 of 20. The marked powers at $p=0.8$ are about 0.558 and 0.804. Compare the two heights at 0.5 to read the errors under guessing.]

For 20 trials, the null tail at 14 is 0.0577 and at 15 it is 0.0207. Use 15 for a 5% upper-tail test. At $p=0.8$, its probability of rejection is
$ sum_(k=15)^20 binom(20,k)0.8^k (0.2)^(20-k) approx 0.804. $
This meets a target of 80% power at that alternative.

== Plan with a meaningful difference

For independent normal measurements with known standard deviation 10, consider testing $mu=0$ against a positive shift. A 5% upper-tail test rejects if $overline(X)>(1.645 times 10)/sqrt(n)$. Suppose a shift of 5 units matters. Under $mu=5$, we want 80% of sample means above the cutoff.

Since 20% of a standard normal curve lies below about $-0.842$, the cutoff should be at least 0.842 standard errors below 5. Thus
$ (5 sqrt(n))/10 >= 1.645+0.842. $
Squaring gives $n>=24.74$ approximately. Plan for 25 independent measurements. This calculation commits to the direction, size of interest, and error rates before collecting data.

== When a dozen questions are asked

If twelve independent tests each have an actual 5% error rate and all their nulls are true, the chance of at least one rejection is $1-0.95^12 approx 0.460$. Reporting only the smallest p-value would hide the other opportunities for a false alarm.

The *Bonferroni rule* allocates $alpha/m$ to each of $m$ planned tests. By the union bound, the probability of rejecting any true null is at most the sum of the error bounds over true nulls, at most $m(alpha/m)=alpha$. This argument works even for dependent tests.

#practice[
+ For a 12-trial rule that requires 11 correct, compute its error under guessing and its power at $p=0.8$. What changed?
+ At $p=0.75$ the 20-trial rule has power about 0.617. Interpret the number and find the chance of missing the effect.
+ Keep the normal planning assumptions but aim to detect a shift of 2.5 with 80% power. Calculate the required sample size directly, before rounding.
+ Six passages are tested. Their p-values are 0.004, 0.011, 0.031, 0.12, 0.34, 0.61. Apply a 5% Bonferroni rule. Would dependence between passages invalidate its bound?
][
+ Under guessing the tail is $13/4096 approx 0.00317$. Under skill it is $12(0.8)^11(0.2)+0.8^12 approx 0.275$. Requiring more successes reduces false alarms and makes real skill harder to detect.
+ At a true rate of 0.75 the test would reject guessing in about 61.7% of repetitions. The Type II error probability there is $1-0.617=0.383$.
+ The requirement becomes $n>=((1.645+0.842)10/2.5)^2 approx 98.96$, so plan for 99. Halving the shift multiplies the unrounded requirement by four.
+ Compare each with $0.05/6 approx 0.00833$. Only 0.004 qualifies. The sum bound uses no independence assumption, so dependence between passages preserves the bound if each individual test is valid.
]

= Estimating the standard error

Two recordings from each of eight players give the following within-player decreases in timing error, in milliseconds,
$ 2, quad 1, quad 3, quad 0, quad 2, quad 4, quad 1, quad 3. $
Subtract each player's new error from their usual error. Assume the players’ scores are independent across players. The sixteen recordings then yield eight independent differences.

== The extra uncertainty in a denominator

Write $D_i$ for a difference. Estimate the unknown population standard deviation $sigma$ by the nonnegative square root of
$ s^2= (sum_(i=1)^n (D_i-overline(D))^2)/(n-1). $
The estimated standard error of the mean is $s/sqrt(n)$. If $s$ happens to be small, a quite ordinary gap between a sample mean and its target can look unusually large after division. Our reference distribution should allow for this.

For independent normal differences of mean $mu$ and common positive variance, the statistic
$ T=(overline(D)-mu)/(s/sqrt(n)) $
has *Student's t distribution* with $nu=n-1$ degrees of freedom. Its tails are heavier than those of a standard normal. At small $n$ the difference is substantial.

#plate[
  #image("../art/inference-student.svg", width: 95%, alt: "The t density with three degrees of freedom has a lower center peak and more area beyond minus and plus 1.96 than a standard normal.")
][The t curve for three degrees of freedom places more than 5% of its area beyond the marked boundaries. A wider interval restores 95% coverage.]

== Why one degree of freedom disappears

A chi-square variable with $nu$ degrees of freedom is the sum of squares of $nu$ independent standard normals. A t variable has the form $Z/sqrt(Q/nu)$ for an independent standard normal $Z$ and chi-square $Q$.

To see where these variables come from, standardize all $n$ differences using the true mean and standard deviation. The joint normal density at a vector $z$ is proportional to $e^(-sum_i z_i^2/2)$. Rotating the axes preserves length and volume. Thus the coordinates along any perpendicular unit axes are again independent standard normals.

Choose one axis in the direction $(1,1,dots,1)/sqrt(n)$. The coordinate along it is $Z=sqrt(n)(overline(D)-mu)/sigma$. Removing the common mean component leaves the deviations from the sample mean, measured in units of $sigma$. Their squared length is
$ Q=((n-1)s^2)/sigma^2. $
There are $n-1$ remaining orthogonal coordinates, so $Q$ is chi-square with $n-1$ degrees of freedom, independent of $Z$. Substitution gives $T=Z/sqrt(Q/(n-1))$.

#plate[
  #table(columns: 4,
    [$nu$], [95th], [97.5th], [99.5th],
    [3], [2.353], [3.182], [5.841],
    [4], [2.132], [2.776], [4.604],
    [7], [1.895], [2.365], [3.499],
    [9], [1.833], [2.262], [3.250],
    [13], [1.771], [2.160], [3.012],
    [19], [1.729], [2.093], [2.861],
    [Normal], [1.645], [1.960], [2.576])
][Quantiles. The 97.5th percentile leaves 2.5% above it. Use it for a central 95% interval or a two-sided 5% test.]

#worked[Eight differences][
  The mean is 2 milliseconds. The deviations are $0,-1,1,-2,0,2,-1,1$. Their sum of squares is 12, so $s=sqrt(12/7) approx 1.309$ and the estimated standard error is $sqrt(12/56) approx 0.463$ milliseconds.

  Use the row for $nu=7$. The 95% interval is $2 plus.minus 2.365(0.463)$, approximately $[0.905,3.095]$ milliseconds. To test zero mean improvement, substitute zero for $mu$ in $T$. The observed value is about 4.32. Even the two-sided 1% cutoff of 3.499 is exceeded, so the two-sided p-value is below 0.01.
]

== Check the pairing

The *paired t test* uses the distribution of differences. A player with large errors on both recordings could have an ordinary difference. Plot the differences themselves and look for a long tail or a solitary value that dominates the mean. With eight observations the normal model matters. The rounded data here illustrate the calculation using a continuous approximation.

If all players used the new cue second, practice could also improve the second recording. Randomizing the order and allowing rest between recordings help separate order from cue. A precise estimate of a poorly designed comparison would still mix them.

#practice[
+ Use the data to test $mu=1$ against $mu>1$ at 5%. Does the two-sided 95% interval exclude 1? Explain the combination.
+ Form a central 99% interval for the mean difference using the table.
+ Five independent normal differences have mean 4 and sample standard deviation 2. Compute a two-sided 95% interval and state its degrees of freedom.
+ A student subtracts the sample mean from all eight observations. The first seven deviations sum to 3. What is the eighth? Explain the connection to the denominator 7 in $s^2$.
+ Suppose the first and second recordings were made by two separate groups of eight players, with no matching. What changes in the analysis?
][
+ The observed value is $(2-1)/0.463 approx 2.16$, above the one-sided cutoff 1.895. Reject in the planned positive direction. The two-sided interval includes 1 because 2.16 falls below 2.365. It allocates only 2.5% to that tail.
+ Use the 99.5th percentile to leave half of 1% in each tail. The interval is $2 plus.minus 3.499 sqrt(12/56)$, about $[0.380,3.620]$ milliseconds.
+ There are four degrees of freedom. Use $4 plus.minus 2.776(2/sqrt(5))$, approximately $[1.52,6.48]$.
+ All deviations sum to zero, so the remaining one is $-3$. Estimating the mean leaves a seven-dimensional space of possible deviations. Under the normal model its seven perpendicular coordinates each contribute one variance in expectation to the squared sum.
+ Each group now has its own estimated mean and spread. The arbitrary row order would give no scientific reason for a particular pairing. Estimate the uncertainty of the difference from the two independent groups.
]

= Compare two independent groups

Three usual-cue errors are 8, 10, 12. Three new-cue errors are 6, 9, 9. Which player used both cues? If these are repeated measurements, this question affects the estimated uncertainty.

#plate[
  #image("../art/inference-pairing.svg", width: 100%, alt: "Usual scores 8, 10 and 12 pair with 6, 9 and 9 on the left, then 9, 9 and 6 on the right. The right-hand links cross.")
][Each line connects one possible pair. Both panels have the same two lists and a mean improvement of 2. The differences on the left are 2, 1, 3. Those on the right are $-1,1,6$.]

For paired data, shared skill can cancel in the subtraction. In symbols, the variance of $A-B$ is the sum of the variances minus twice the covariance, as expansion of the centered square shows. For independent groups the covariance of their means vanishes.

== A difference of means

Suppose separate random samples A and B have independent observations, with sample sizes $n_A,n_B$, means $overline(X)_A, overline(X)_B$, and standard deviations $s_A,s_B$. To estimate $mu_A-mu_B$, subtract the means. Put $v_A=s_A^2/n_A$ and $v_B=s_B^2/n_B$. The estimated standard error is $sqrt(v_A+v_B)$.

*Welch's method* allows unequal population variances. For independent normal groups it uses an approximate t reference with degrees of freedom
$ nu=((v_A+v_B)^2)/(v_A^2/(n_A-1)+v_B^2/(n_B-1)). $
When one group contributes most of the uncertainty, its degrees of freedom dominate the formula. Large independent samples often make the method useful beyond exact normality.

#worked[Two rehearsal rooms][
  In one room ten players using the usual cue have mean error 22.5 and standard deviation 3. In another, ten using the new cue have mean 17.5 and standard deviation 6. Treat the groups as independent. The estimate is $22.5-17.5=5$ milliseconds. Its estimated standard error is $sqrt(0.9+3.6) approx 2.121$.

  The degrees of freedom are $4.5^2/(0.9^2/9+3.6^2/9) approx 13.24$. Using $nu=13$ for a slightly wider interval gives $5 plus.minus 2.160(2.121)$ or about $[0.42,9.58]$ milliseconds. The groups differ, but room and cue vary together. To isolate cue effects, randomize cues within each room.
]

== A difference of proportions

In a separate experiment, 42 of 60 independent listeners using one signal and 30 of 60 others using another identify a pattern. The difference of fractions is $0.70-0.50=0.20$. For a large-sample confidence interval, estimate the two variances separately. Here each group has many successes and failures. The standard error is
$ sqrt((0.7(0.3))/60+(0.5(0.5))/60) approx 0.0876. $
A 95% normal interval is $0.20 plus.minus 1.96(0.0876)$ or about 3 to 37 percentage points.

To test *equal* probabilities, the null specifies one common probability. Estimate it by pooling all successes, $72/120=0.60$. The null standard error becomes $sqrt(0.6(0.4)(1/60+1/60)) approx 0.0894$. The standardized gap $0.20/0.0894 approx 2.24$ exceeds 1.96, giving rejection in a two-sided 5% normal test.

#practice[
+ Compute the sample variance of the differences for each pairing in the picture. Why does the right panel have a larger estimated standard error?
+ In the rehearsal rooms, is a benefit of only 1 millisecond compatible with the interval? What would a two-sided 5% test of a 1 millisecond difference conclude?
+ Show that for equal sample sizes $n$ and equal positive sample variances, Welch's formula gives $2(n-1)$ degrees of freedom.
+ Two independent groups each have 80 listeners. The success counts are 56 and 40. Find the pooled null standard error for an equality test. Would the result pass a two-sided 1% cutoff of 2.576?
][
+ Left deviations from 2 are $0,-1,1$, giving variance $2/2=1$. Right deviations are $-3,-1,4$, giving variance $26/2=13$. Dividing each variance by three gives the variances used for the means. The right pairing preserves far more variation in the differences.
+ The interval includes 1. Equivalently, $(5-1)/2.121 approx 1.89$ lies below 2.160. A two-sided test at 5% would retain 1 as a possible difference.
+ If both variance contributions are $v>0$, the expression reduces to $(2v)^2/(2v^2/(n-1))=2(n-1)$.
+ The pooled fraction is $96/160=0.60$ and the standard error is $sqrt(0.6(0.4)(2/80)) approx 0.07746$. The gap of 0.20 gives $2.582$ to three decimals, just above 2.576. Keep unrounded values near the cutoff.
]

= Replay the random assignments

Ten musicians form five pairs of similar ability. Within each pair an independent fair coin assigns one musician the usual cue and the other the new cue. The differences in timing error, usual minus new in milliseconds, are
$ 1, quad 2, quad 4, quad 5, quad -2. $
The observed total is 10, giving mean improvement 2. How unusual is this result if the cue had no effect on *any* participant?

== A null that determines missing outcomes

Under this *sharp null*, each musician would have produced the same score under either cue. Hold the musicians and their scores fixed. Assume one musician's assigned cue has no effect on another's score. Reversing the assignment in a pair then reverses the sign of its difference and preserves the magnitude.

Every pattern of signs on the five magnitudes has probability $1/2^5$. We can calculate a null distribution directly from the design. This is a *randomization test*. The coins supply its probability model.

#plate[
  #image("../art/inference-signs.svg", width: 99%, alt: "Thirty-two sign assignments give totals from negative 14 to 14. The distribution is symmetric with 4 assignments in each tail at least 10 from zero.")
][All 32 possible assignments grouped by total difference. Four assignments give a total of 10 or more. Flipping every assignment produces the four outcomes in the opposite tail.]

#pagebreak()
#worked[Count the tail without making a long list][
  If every sign favored the new cue the total would be $1+2+4+5+2=14$. Making a magnitude $a$ negative lowers this by $2a$. Thus to reach 10 or more we may give negative signs to a subset totaling at most 2.

  There are four choices. Choose none, choose the 1, choose the first 2, or choose the other 2. At the same numerical value, two distinct pairs still give different assignments. The one-sided p-value is $4/32=0.125$. For a two-sided test based on absolute total it is $8/32=0.25$.
]

== What is random here?

A paired t test can use a sample of pairs to check for a zero mean difference. The sharp null used here says every individual effect is zero. Opposite individual effects can average to zero and still change the scores when cues are swapped. The sign replay then loses its justification as an exact test of that weaker null.

An observational study may contain matched pairs without random assignments. To replay their signs requires a new argument, such as a model under which the differences are symmetric around zero and independent. The appearance of two columns in a table is insufficient.

#idea[A nonzero hypothesis][
  If every musician benefits by exactly $delta$, add $delta$ to each observed new-cue score to reconstruct that musician's usual-cue score. This subtracts $delta$ from each observed difference. The sharp null of constant benefit can now be checked by sign changes on the adjusted differences.
]

#practice[
+ If the observed signs had all been positive, what would the one-sided and two-sided p-values be?
+ Consider the statistic “number of strictly positive differences.” What is its upper-tail probability for four positives among the five nonzero differences? Why does it differ from 0.125?
+ Adjust the five differences for a sharp constant benefit of 2. For a two-sided test based on absolute adjusted total, what is the p-value?
+ A teacher uses a single coin to assign the stronger member of *every* pair to the new cue on heads, and to the usual cue on tails. Can you reuse the 32 assignments? Describe the correct replay.
][
+ Only the all-positive assignment reaches 14, giving $1/32$. Its reverse reaches $-14$, so absolute total gives $2/32=0.0625$. With five pairs this two-sided test cannot reach the 5% level.
+ Exactly four positives allow five choices for the negative pair. All positive adds one. The probability is $6/32=0.1875$. Counting signs gives the same weight to a difference of 1 as to a difference of 5. The total uses magnitudes too.
+ Subtracting 2 gives $-1,0,2,3,-4$. Their total is zero. Every replay has absolute total at least zero, so the p-value is 1. The zero pair has two assignments with the same contribution.
+ There are only two outcomes of the coin. Both keep the assignments linked across all pairs. Evaluate the statistic once under the observed allocation and once with every pair reversed, weighting each result by one half.
]

= When the observations are counts

Assign 120 independent players at random to two cues, 60 per cue. A fixed timing window classifies each player's one response as early, on time, or late. The on-time counts match. Do the *whole distributions* look alike?

#plate[
  #table(columns: 5,
    [Cue], [Early], [On time], [Late], [Total],
    [Usual], [30], [20], [10], [60],
    [New], [15], [20], [25], [60],
    [Total], [45], [40], [35], [120])
][Each player contributes to one of six cells. The last row pools both groups.]

== Expected counts under a common distribution

Under the null, both groups share three positive probabilities. Estimate each by its pooled fraction. For the usual group, the expected early count is $60(45/120)=22.5$. For any row $i$ and column $j$, the fitted expected count is
$ E_(i j)=("row total" times "column total")/"grand total". $
The two rows each have expected counts 22.5, 20, 17.5.

#plate[
  #image("../art/inference-cells.svg", width: 93%, alt: "The usual and new groups have 30 and 15 early responses against 22.5 expected, 20 and 20 on time as expected, then 10 and 25 late against 17.5 expected.")
][The two groups differ in opposite directions for early and late responses.]

== Scale the discrepancies

*Pearson's chi-square statistic* adds squared deviations of observed counts $O$ from expected counts $E$, each divided by its expectation,
$ X^2=sum_"cells" ((O-E)^2)/E. $
A shortfall of five matters more for an expected count of six than for six hundred. The square root of the expected count sets a scale for fluctuations. Squaring the scaled gaps prevents cancellation.

#worked[Which cells matter?][
  The middle cells contribute zero. Both early cells deviate by 7.5, as do both late cells. Thus
  $ X^2=(2 times 7.5^2)/22.5+(2 times 7.5^2)/17.5 approx 11.43. $
  With fixed margins, filling the first two cells in the first row determines all the others. There are two free discrepancies. In general use $(r-1)(c-1)$ degrees of freedom for an $r$ by $c$ table under the common-distribution model.

  Under the null, $X^2$ is approximately chi-square. At two degrees of freedom its upper tail beyond $x$ is $e^(-x/2)$. We obtain about 0.0033. The evidence concerns the early-to-late shift. It gives no observed gain in the on-time rate.
]

The same calculation tests independence of two categorical variables in a random sample. For a *goodness-of-fit test* against $c$ specified category probabilities, use $E_j=n p_j$ and $c-1$ degrees of freedom. Only the grand total is fixed. Estimating parameters can reduce the degrees of freedom.

#plate[
  #table(columns: 5,
    [Degrees of freedom], [1], [2], [3], [4],
    [Upper 5% cutoff], [3.841], [5.991], [7.815], [9.488])
][For tiny expected counts prefer an exact or simulated null distribution.]

#practice[
+ Which contributes more to $X^2$, an early cell or a late cell? Compute both contributions.
+ A 3 by 4 table has positive expected counts. How many discrepancies are free after the margins are specified? Describe which cells could be chosen first.
+ A rhythm generator should send each of three signals equally often, independently. Counts from 60 uses are 24, 20, 16. Test the proposed model at 5%.
+ Suppose each player had supplied 20 responses to the original trial. Explain why multiplying the entire table by 20 and retaining the original reference calculation would be risky.
][
+ Each early cell contributes $56.25/22.5=2.5$. Each late cell contributes $56.25/17.5 approx 3.214$. Equal discrepancies get more weight at the smaller expectation.
+ Choose the first three columns of the first two rows subject to feasible counts. Row totals fix the fourth column there, and column totals fix the last row. This leaves $2(3)=6$ free cells.
+ Expect 20 in each category. The statistic is $(4^2+0^2+(-4)^2)/20=1.6$. At two degrees of freedom this is below 5.991. The upper-tail probability is $e^(-0.8) approx 0.449$, so retain the equal-probability model.
+ Multiplying all counts by 20 multiplies the squared deviations by 400 and divides by expectations 20 times larger. The statistic grows twentyfold. Identical repeated responses carry no extra independent player information. Replay or analyze whole players to preserve the grouping.
]

= Three means and one comparison

Randomly assign nine players to three cues. Their timing errors vary little within each group. The centers vary more. Could the gaps arise from a common mean?

#plate[
  #image("../art/inference-anova.svg", width: 93%, alt: "Each of the three groups has scores one unit below, at and one unit above its mean. The group means are 8, 10 and 12.")
][The three scores are 7, 8, 9 for A, 9, 10, 11 for B, and 11, 12, 13 for C. Rings mark group means. The grand mean averages all nine scores.]

== Split a deviation in two

The one-way *analysis of variance*, or ANOVA, tests equality of group means for one grouping factor. Let $y_(i j)$ denote response $j$ of group $i$, $m_i$ its group's sample mean, and $m$ the grand mean. Write
$ y_(i j)-m=(y_(i j)-m_i)+(m_i-m). $
Square the two gaps and their sum. Within each group $m_i-m$ is fixed and $sum_j (y_(i j)-m_i)=0$, so the cross terms cancel. The total squared deviation is $W+B$, where
$ W=sum_(i,j)(y_(i j)-m_i)^2, quad B=sum_i n_i (m_i-m)^2. $
The between-group term weights each squared gap by group size.

#worked[Divide by the available degrees of freedom][
  Each group contributes $1+0+1=2$ to $W$, giving $W=6$. The centers contribute
  $ B=3(8-10)^2+3(10-10)^2+3(12-10)^2=24. $
  For $N=9$ observations and $g=3$ groups, each group loses one degree of freedom to its mean. That leaves $N-g=6$ within groups and $g-1=2$ between group centers.
]

== Two estimates of the same variance under the null

For independent normal errors with the same positive variance $sigma^2$ in every group, the quantities $W/sigma^2$ and $B/sigma^2$ under equal means are independent chi-square variables with $N-g$ and $g-1$ degrees of freedom. The geometric reason is the same as for the t statistic. Within-group deviations sum to zero in each group, so they are perpendicular to every vector that is constant within groups. Group-center departures lie in this second set of directions. Their weighted sum $sum_i n_i (m_i-m)$ vanishes, leaving $g-1$ directions after the grand mean is removed.

Dividing each sum of squares by its degrees of freedom gives a *mean square*. Under the null, each estimates $sigma^2$. Real differences between means tend to inflate the between-group mean square. Compare their ratio to an upper tail.

#plate[
  #table(columns: 5,
    [Source], [Squares], [df], [Mean square], [$F$],
    [Between], [24], [2], [12], [12],
    [Within], [6], [6], [1], [],
    [Total], [30], [8], [], [])
][The F statistic divides the between-group mean square by the within-group mean square. Under the null, this gives a ratio of independent chi-squares, each divided by its degrees of freedom.]

For numerator and denominator degrees of freedom $(2,6)$ the upper 5% cutoff is 5.143 and the upper 1% cutoff is 10.925. The observed value 12 exceeds both. We have evidence that the three means are not all equal. The test leaves open which pairs differ. Plan follow-up comparisons and account for their number.

With only three players per group, a single outlier can change either mean square. Inspect the raw scores and question the common spread. Players assigned in groups would need a different analysis.

#practice[
+ Check the total sum of squares directly by subtracting 10 from each of the nine readings and squaring.
+ Subtract 2 from every C score. Recalculate $W$, $B$, and $F$. Does the 5% decision change?
+ A design has four groups of sizes 8, 7, 9, 6. Give the two degrees of freedom and the formula for its grand mean in terms of group means.
+ Stretch every reading to twice its value. What happens to the mean squares and the F statistic? Explain why the units should cancel.
][
+ The three groups contribute $9+4+1=14$, $1+0+1=2$, and $1+4+9=14$. Their sum is $30=6+24$.
+ Each within-group gap stays fixed, so $W=6$. The means are now $8,10,10$ with grand mean $28/3$. Then $B=3((4/3)^2+2(2/3)^2)=8$. The ratio is $(8/2)/(6/6)=4$, below 5.143. The revised data give no rejection at 5%.
+ There are $4-1=3$ numerator and $30-4=26$ denominator degrees of freedom. The grand mean is $(8m_1+7m_2+9m_3+6m_4)/30$. Its weights count observations.
+ Doubling all scores doubles deviations and multiplies both sums of squares by four. The degrees of freedom stay fixed, so both mean squares quadruple. Their ratio is unchanged because both carry the same squared units.
]

= Update a probability model

Return to the listener with seven successes in ten trials. Suppose we initially consider just two possible success probabilities, 0.5 and 0.7, with equal chances. How should the record change the odds?

#worked[Two candidates][
  The likelihood ratio favoring 0.7 was about 2.277. Conditional probability gives
  $ (P(0.7 | "record"))/(P(0.5 | "record"))=(L(0.7))/(L(0.5)) (P(0.7))/(P(0.5)). $
  Here $P(0.7)$ abbreviates the prior probability that the parameter equals 0.7. The prior odds were one to one, so the posterior odds are 2.277 to one. The posterior probability for 0.7 in this two-candidate model is $2.277/(1+2.277) approx 0.695$.
]

== Let the parameter vary continuously

A *prior* distribution describes uncertainty about $p$ before seeing the current data. The *posterior* updates that distribution using the likelihood. For a continuous prior density $pi(p)$, the posterior density is proportional to $L(p)pi(p)$. Divide the product by its integral over $[0,1]$ to make the total area one. This is Bayes' rule for densities.

A beta distribution with positive parameters $a,b$ has density proportional to $p^(a-1)(1-p)^(b-1)$ on $(0,1)$. A uniform prior is beta with $a=b=1$. Multiplying by the binomial likelihood for $k$ successes among $n$ independent trials gives a posterior proportional to
$ p^(a+k-1)(1-p)^(b+n-k-1). $
Thus the new parameters are $a+k$ and $b+n-k$. The likelihood adds the success and failure counts to the two parameters separately.

#plate[
  #image("../art/inference-beta.svg", width: 99%, alt: "The beta posterior from a uniform prior peaks at 0.7 with about 89 percent of its mass above one half. The more concentrated prior moves the peak closer to one half.")
][With a uniform prior, seven of ten gives a beta $(8,4)$ posterior. The shaded area to the right of one half gives its probability of above-chance skill. A beta $(5,5)$ prior instead gives the dashed beta $(12,8)$ posterior.]

== Evaluate an area

The beta $(8,4)$ density is $1320p^7(1-p)^3$. To verify the constant and get the cumulative distribution, expand $(1-p)^3$ and integrate each power from zero to $x$. The result is
$ F(x)=1320(x^8/8-(3x^9)/9+(3x^10)/10-x^11/11). $
At $x=1$ this gives 1. At one half it gives $232/2048$. Thus the posterior probability of $p>1/2$ is about 0.887 under this model.

Solving $F(x)=0.025$ and $F(x)=0.975$ by bisection gives about 0.390 and 0.891. For each target start with $[0,1]$. Evaluate $F$ at the midpoint and replace the lower endpoint if the value is too small, or the upper endpoint otherwise. The interval between those two quantiles is a 95% *credible interval*. It contains 95% of the posterior probability for $p$ given these data and prior.

A confidence interval may look similar. Its probability statement describes coverage over repeated samples at a fixed parameter. A credible interval uses a distribution of parameter values conditional on the observed sample.

#pagebreak()
== Predict another trial

For positive integers $a,b$, the integral of $p^(a-1)(1-p)^(b-1)$ from zero to one is
$ I(a,b)=((a-1)!(b-1)!)/((a+b-1)!). $
One proof integrates by parts, taking $p^(a-1)$ as the factor to integrate. For $b>1$ the endpoints vanish and $I(a,b)=((b-1)/a) I(a+1,b-1)$. Repeat until $I(a+b-1,1)=1/(a+b-1)$.

Multiplying the density by $p$ adds one to its first exponent. The beta mean is therefore $I(a+1,b)/I(a,b)=a/(a+b)$. Each proposed $p$ predicts success with probability $p$. Averaging over the posterior gives predictive probability $8/12=2/3$ on a fresh trial with the same unknown success probability.

#practice[
+ In the two-candidate model start with prior odds of 1 to 3 for 0.7 versus 0.5. Find the posterior probability for 0.7.
+ Start with a beta $(5,5)$ prior. Compute the posterior mean after the same ten trials and compare it to $2/3$.
+ Starting with the beta $(8,4)$ posterior, find the probability of two more successes in a row. Update after the first. Why is this probability larger than $(2/3)^2$?
+ A colleague chooses a highly concentrated prior centered on 0.7 *after* seeing the seven successes, then uses all ten trials as fresh data. What went wrong?
+ The original four-trial estimator $(K+1)/6$ appeared early in the book. Find a prior and loss function that make this a natural estimate. For squared error, use the variance decomposition conditional on the data.
][
+ Multiply odds $1/3$ by 2.277. The posterior odds are about 0.759 to one, giving probability $0.759/1.759 approx 0.432$.
+ The parameters become 12 and 8. The mean is $12/20=0.6$. More prior weight near one half pulls the estimate closer to one half.
+ First success has probability $8/12$. It would give beta $(9,4)$, so a second then has probability $9/13$. Multiply to get $6/13 approx 0.462$. Both trials share the unknown $p$, so observing success increases the prediction for the next trial.
+ These data influenced both the prior and likelihood. The second use treats information already included as fresh evidence. Set a prior from separate information or model the way its parameters were estimated.
+ A uniform prior gives beta $(K+1,5-K)$ after four trials. Its mean is $(K+1)/6$. For any reported value $a$, posterior expected squared error equals posterior variance plus the squared gap from $a$ to the posterior mean. Setting that gap to zero minimizes the loss.
]

= A population made from the sample

Three independent improvements are 0, 1, and 5 milliseconds. How might our sample mean vary in new studies? Use the three observations as a small model of the unknown population.

== The nonparametric bootstrap

Give each *observation* one ticket with probability $1/n$. Draw $n$ times independently with replacement, then recompute the statistic. Repeat. A repeated value gets a ticket for each occurrence. This model is called the empirical distribution.

For the pilot study every ordered sample of three has probability $1/27$. One possible draw is $(5,5,0)$, giving mean $10/3$. Another is $(1,1,1)$, giving mean 1. Without replacement every draw of three would be a rearrangement of the original sample and every mean would equal 2.

#plate[
  #image("../art/inference-bootstrap.svg", width: 99%, alt: "Ordered resamples of three values from 0, 1 and 5 give 27 means. Six orders produce a mean of 2. The extreme means each occur once.")
][The extreme means 0 and 5 each occur once among 27 equally likely ordered samples.]

#worked[What spread does the bootstrap predict?][
  One draw has empirical mean 2 and variance
  $ ((0-2)^2+(1-2)^2+(5-2)^2)/3=14/3. $
  Three independent draws give a bootstrap mean with variance $14/9$. Its standard deviation is about 1.247 milliseconds. Using divisor 2 for the sample variance gives the larger estimate $s/sqrt(3)=sqrt(7/3) approx 1.528$.
]

== Build a percentile interval

Use the 2.5th and 97.5th percentiles of the bootstrap statistics. Define each as the first value where the cumulative probability reaches the desired fraction.

In this example the probability at either extreme is $1/27>0.025$. The percentile interval $[0,5]$ spans every bootstrap mean. Three observations could easily miss rare large gains. Enumerating every resample still gives only the distribution implied by this sample.

For larger samples, simulate. To bootstrap the median for 80 players, draw 80 player labels with replacement and find the median of their recorded improvements. Repeat 10,000 times. Sort the simulated medians. Entries 250 and 9,750 form a central percentile interval. More resamples reduce simulation noise.

#idea[Match the design][
  Draw independent units together with all their measurements. For a paired analysis resample whole pairs. For separate independent groups with fixed sizes, resample within each group. A bootstrap treats the observed units as representative. If the sample omits a group, resampling gives that group no chance to appear.
]

Percentile intervals can miss their intended coverage with tiny samples, skewed estimators, or parameters near boundaries.

#practice[
+ Enumerate the three orders of a sample giving mean $10/3$. What is the probability of drawing one?
+ Why do six orders give mean 2? Verify that no other combination gives that mean.
+ For any sample of size $n>1$ with sample variance $s^2$, show that the bootstrap variance of its resampled mean is $((n-1)s^2)/n^2$. Compare with $s^2/n$.
+ A pilot study records no failures in 30 trials. What does the percentile bootstrap give for the failure rate? Give one way to assess the risk of unseen failures.
+ A rehearsal study includes ten classes chosen independently, then every player in each class. Propose a resampling unit for an equally weighted mean over classes.
][
+ The orders are $(5,5,0),(5,0,5),(0,5,5)$. Each has probability $1/27$, giving $3/27=1/9$ in total.
+ The total must be 6. With three entries from 0, 1, 5, we need exactly one 5. The other two must be 1 and 0. Three choices for the 5 and two for the 1 give six orders.
+ One empirical draw has variance $sum_i (x_i-overline(x))^2/n=((n-1)s^2)/n$. Average $n$ independent draws to divide this by $n$. The result is $(n-1)/n$ times the usual variance estimate.
+ Every resample has zero failures and the interval collapses to $[0,0]$. Under independent equal-risk trials, a one-sided binomial calculation solves $(1-p)^30=0.05$ for an upper bound of about 0.095.
+ Draw ten classes with replacement. Average their means. Keeping classes intact respects shared conditions and equal class weights.
]

= Should the rehearsal cue change?

A director has to decide whether to purchase new cue equipment for a school program. A reduction of more than one millisecond in mean absolute timing error would justify the change. The director has written down a rule before the trial. Purchase only if the lower endpoint of a *two-sided 95% interval* for the mean improvement exceeds 1 millisecond.

== The trial record

The program forms pairs of beginners with similar timing on a preliminary passage. Ten pairs are sampled independently from the program's population of matched pairs. A fair independent coin in each pair assigns one player to each cue. The players rehearse separately, and a scorer unaware of the assignments measures the mean absolute timing error over a fixed new phrase. Scores are rounded to whole milliseconds.

#plate[
  #image("../art/inference-pairs.svg", width: 99%, alt: "Error falls with the new cue in eight pairs, stays the same in pair 6 and rises in pair 10. The largest drop is 6 milliseconds in pair 9.")
][One line per matched pair. The usual-cue errors from pair 1 to pair 10 are 10, 17, 16, 9, 22, 12, 14, 11, 21, 15. The new-cue errors are 7, 15, 11, 8, 18, 12, 11, 9, 15, 16. In pair 6 the markers coincide.]

#pagebreak()
== State the estimand before testing

Our target is the mean improvement, usual minus new, per player in the population of matched beginners under this rehearsal protocol. The unit for calculating uncertainty is the pair. To see why the observed difference targets a benefit even though it compares two players, imagine each player's potential error under both cues.

#worked[Average over a coin][
  For players A and B, let $u_A,u_B$ be their usual-cue potential errors and $v_A,v_B$ their new-cue errors. With no interference, the observed difference is equally likely to be $u_A-v_B$ or $u_B-v_A$. Its average over the coin is
  $ ((u_A-v_B)+(u_B-v_A))/2=((u_A-v_A)+(u_B-v_B))/2. $
  This is the mean of the two individual improvements. Equal pair sizes make an average across pairs target an average across players.
]

== Use two kinds of evidence

The primary analysis treats the ten differences as independent observations with an approximately normal population distribution. Build a t interval. Check the observed differences before relying on that model. The director's rule concerns a minimum worthwhile effect, so keep 1 millisecond visible throughout.

A second analysis tests the sharp null of no effect on any player. It conditions on these twenty musicians and uses only the assignment coins. For the planned two-sided test, use the absolute value of the total difference. Each pattern of coin tosses has probability $1/1024$. In a tied pair, both assignments give the same contribution. The coin still has two outcomes.

#idea[Write a decision that can be audited][
  Give a point estimate with units, quantify its uncertainty, and apply the written rule. State whether a test of zero benefit tells the director everything needed. If the decision is close, keep enough digits to show which side of the boundary the calculation lands on.
]

#pagebreak()
#practice[
+ List the ten differences. Find their mean and median. Count improvements, ties, and reversals. Is there a single observation that obviously dominates the total?
+ Use $sum_i (d_i-overline(d))^2=sum_i d_i^2-n overline(d)^2$ to find the sample standard deviation and estimated standard error of the mean. State why you use ten observations here.
+ Build the two-sided 95% interval using the t table. Test zero mean improvement at 5% and apply the purchase rule. Give both conclusions.
+ A colleague now suggests a one-sided 5% test against a mean above 1 millisecond. Calculate its statistic and compare it with the one-sided cutoff. Explain why this result may differ from the purchase decision.
+ Compute the exact two-sided randomization p-value for the sharp null. Start from all favorable signs and count the assignments within two units of the largest total. Include both assignments of the tied pair.
+ Write a short report to the director. Name one design feature that makes a causal interpretation reasonable and one limitation on the population or setting. Suggest a follow-up that could reduce uncertainty.
][
+ The differences are $3,2,5,1,4,0,3,2,6,-1$. They sum to 25, so the mean is 2.5 milliseconds. Sorted, the two center values are 2 and 3, also giving median 2.5. There are eight improvements, one tie, and one reversal. Even removing the largest leaves a positive total of 19. The small sample still gives limited information about the tails.
+ The sum of squares is $9+4+25+1+16+0+9+4+36+1=105$. Subtract $10(2.5)^2$ to obtain 42.5. Thus $s=sqrt(42.5/9) approx 2.173$ and the estimated standard error is $sqrt(42.5/90) approx 0.6872$ milliseconds. The ten independently sampled pairs each supply one comparison.
+ For $nu=9$ the table gives 2.262. The interval is $2.5 plus.minus 2.262(0.6872)$, about $[0.946,4.054]$ milliseconds with these rounded inputs. The statistic for zero is $2.5/0.6872 approx 3.64$, above 2.262. Reject zero mean improvement. The lower endpoint is below 1, so the purchase rule calls for waiting.
+ At 1, $(2.5-1)/0.6872 approx 2.183$ exceeds 1.833 but falls below 2.262. The one-sided test spends all 5% in the upper tail. Switching rules after seeing the data would change the error properties.
+ The absolute magnitudes sum to 27. A total at least 25 allows a negative subset with sum at most 1. Choose no nonzero magnitude or either of the two 1s. Each of these three choices admits both assignments for the tie, giving six possibilities. Their reverses give six more at or below $-25$. The exact probability is $12/1024 approx 0.0117$.
+ “For these matched beginners and this phrase, the estimated reduction was 2.5 milliseconds. The approximate 95% interval, 0.95 to 4.05 milliseconds, falls just short of our purchase criterion. Random assignment within pairs supports a cue effect. I recommend waiting and running a larger trial with more passages.”
]
