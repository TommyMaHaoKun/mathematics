#import "../press.typ": *
#show: course.with("regression", 17, 21, [How many minutes should a stage crew reserve for the next order of scenery panels?])
#start[You can solve linear equations, compute means and variances, take dot products, use basic probability and normal distributions, and differentiate logarithms.][You will fit and check regression models, separate the contributions of several predictors, quantify uncertainty, and judge forecasts on new orders.]

= Predict the next order

A stage workshop cuts a stencil once for each order, then applies it to several scenery panels. How long should the crew set aside for an order of four panels? Here are six previous orders made with the same equipment. Before fitting anything, write down an estimate and explain which orders you trusted most.

#plate[
  #table(columns: 7,
    [Panels, $x$], [1], [2], [3], [4], [5], [6],
    [Minutes, $y$], [7], [7], [9], [13], [14], [16])
][Each column after the labels records one order. All the data in this book are invented for calculation and model checking.]

== Which quantity is unknown at booking time?

The panel count $x$ is a *predictor*, available when the order comes in. Minutes from starting setup through the last stencil form the *response* $y$. A regression model describes how a feature of the response distribution changes with the predictors. Here we start with the mean time among orders of a given size, written $E(Y | X=x)$.

#plate[
  #image("../art/regression-orders.svg", width: 100%, alt: "Six panel orders grow from one to six panels. The fitted line gives 12 minutes for four panels, one below the observed time.")
][The points show the observed orders. The line forecasts 4 minutes for setup plus 2 per panel. At four panels the observed point lies one minute above the forecast.]

#pagebreak()
#worked[Read a line in workshop units][
  For a proposed rule $hat(y)=4+2x$, the hat marks a fitted or predicted value. The *slope* 2 is the increase in predicted minutes for one more panel. The *intercept* 4 is the value at zero panels. It could describe fixed setup time, but the workshop recorded no zero-panel order. Treat that interpretation as a hypothesis.

  At $x=4$ the rule gives $4+2(4)=12$ minutes. The actual order took 13, leaving a *residual* of $13-12=1$ minute. Always subtract the fitted value from the observed value. A positive residual means the rule predicted too little time.
]

== What makes a forecast useful?

Using just the four-panel order gives 13 minutes. Using nearby sizes shares information if mean times follow a common pattern. A line smooths over individual delays and assumes a constant change in the mean for each extra panel.

A forecast of the mean need not be a good booking limit. If a late finish stops a rehearsal, the director may need a time that most individual orders finish within. Later we will calculate a range for an individual order and compare it with uncertainty about the mean.

A second question is whether *changing* the order size would itself change time by two minutes per panel. Larger orders might also use more colors or an extra crew. A slope from recorded orders describes a comparison. A causal explanation requires a design or argument that separates the competing changes.

#practice[
+ Use the proposed rule for two and for six panels. Find both residuals and interpret their signs.
+ A new order takes 15 minutes. Why should you hesitate to infer that it contained exactly 5.5 panels by solving $15=4+2x$?
+ A student suggests predicting time from the number of paint refills counted at the end of the order. Why might this work poorly at booking time even if refills and minutes are strongly associated?
+ Compare predictions for five and twenty panels. Which requires extrapolation? Give a concrete reason why the same rule might fail there.
][
+ At two panels the rule gives 8 minutes and the residual is $7-8=-1$. It predicted one minute too much. At six it gives 16 and the residual is zero. This one order lands exactly on the line.
+ The line predicts a mean time given a panel count. Individual orders deviate from that mean, and a count must be a whole number. Different sizes could take 15 minutes. Inferring size from time needs a model or data for that direction.
+ The count of refills is unavailable when a booking is made. Testing the rule with refills known would give it information unavailable on a real forecast. Use information recorded before work starts.
+ The line gives 14 and 44 minutes. Five lies within the observed range. Twenty goes beyond it, so the second prediction extrapolates. A large order might need a second setup after the first batch fills the drying rack.
]

= Which line costs least?

For a proposed line $a+b x$, the residual for order $i$ is $e_i=y_i-a-b x_i$. We care about mistakes in minutes, so measure the gaps vertically at the observed panel counts. Adding the gaps would let overestimates cancel underestimates. *Ordinary least squares* chooses the line minimizing the sum of their squares,
$ "SSE"(a,b)=sum_(i=1)^n (y_i-a-b x_i)^2. $
An error twice as large contributes four times as much. That choice makes large mistakes expensive and can give an unusual observation substantial influence.

== First choose the height

Let $overline(x)$ and $overline(y)$ denote the sample means. For a fixed slope $b$, imagine shifting the whole line vertically. Write the residual as
$ e_i=((y_i-overline(y))-b(x_i-overline(x)))+(overline(y)-a-b overline(x)). $
The first bracket sums to zero. The second is constant across orders. On squaring and adding, the cross term disappears. The constant bracket contributes $n(overline(y)-a-b overline(x))^2$, smallest at zero.

Thus the best intercept at this slope is $a=overline(y)-b overline(x)$. Every candidate still in the running passes through the center $(overline(x),overline(y))$.

== Then choose the tilt

Define three centered sums,
$ S_(x x)=sum_i (x_i-overline(x))^2, quad S_(y y)=sum_i (y_i-overline(y))^2, $
$ S_(x y)=sum_i (x_i-overline(x))(y_i-overline(y)). $
With the intercept chosen, expand the remaining squares to obtain $S_(y y)-2b S_(x y)+b^2 S_(x x)$. Completing the square gives
$ S_(x x)(b-S_(x y)/S_(x x))^2+S_(y y)-S_(x y)^2/S_(x x). $
When at least two predictor values differ, $S_(x x)>0$. The first term has a unique minimum at $b=S_(x y)/S_(x x)$. The last two terms then give the minimum sum of squares.

#worked[Fit the six orders][
  For panel counts $1,2,3,4,5,6$ and minutes $7,7,9,13,14,16$, the means are 3.5 and 11. The deviations of time from 11 are $-4,-4,-2,2,3,5$. Pair each with its panel deviation. The products are $10,6,1,1,4.5,12.5$, summing to 35. The squared panel deviations sum to 17.5.

  The slope is $35/17.5=2$ and the intercept is $11-2(3.5)=4$. This recovers the proposed rule. Its residuals are $1,-1,-1,1,0,0$. Their squares sum to 4.
]

#plate[
  #image("../art/regression-slope.svg", width: 94%, alt: "After optimizing the intercept, squared error follows a parabola with minimum 4 at slope 2. Slopes 1 and 3 both cost 21.5.")
][For each slope use its own best intercept. A slope of zero predicts the mean 11 for every order and costs 74 squared minutes. The fitted slope lowers that cost to 4.]

#practice[
+ Fit a line to the points $(1,3),(2,5),(3,4)$. Give the fitted values and the sum of squared residuals.
+ In the panel data fix the slope at 3. Find the best intercept and use the completed square to find the cost.
+ Keep the best panel slope but raise its intercept by 2. What happens to the cost? Use the constant bracket in the first argument.
+ Suppose all six orders had exactly three panels. Explain why the slope would be undetermined. Which prediction could still be estimated?
][
+ The means are 2 and 4. Centered sums are $S_(x x)=2$ and $S_(x y)=1$. Thus $b=1/2$ and $a=3$. Fitted values are $3.5,4,4.5$. Residuals $-0.5,1,-0.5$ give cost $0.25+1+0.25=1.5$.
+ The intercept is $11-3(3.5)=0.5$. The minimum cost at slope 2 was 4, so the cost at 3 is $4+17.5(3-2)^2=21.5$.
+ The mean residual becomes $-2$. The extra constant term contributes $6(-2)^2=24$ on top of 4. The cost rises to 28 squared minutes.
+ Every panel deviation is zero, so $S_(x x)=0$. Any pair satisfying $a+3b=overline(y)$ gives the same fitted values. The mean time for a three-panel order can still be estimated by $overline(y)$.
]

= How much variation does a line explain?

The six orders gave a residual sum of squares of 4. Is that small? We can judge it against the variation present before using panel count. The best constant prediction is the sample mean, with total squared error $S_(y y)$. For the workshop this is 74.

== Two balance conditions

A least squares line with an intercept has
$ sum_i e_i=0, quad sum_i x_i e_i=0. $
The first follows from our choice of height. To check the second, multiply the centered residual $e_i=(y_i-overline(y))-b(x_i-overline(x))$ by $x_i-overline(x)$ and sum. The result is $S_(x y)-b S_(x x)=0$. Adding $overline(x)sum_i e_i=0$ gives the stated identity.

These equations say that the residual vector is perpendicular to both the constant vector and the predictor vector. That means its dot product with any linear combination of those two vectors vanishes.

#plate[
  #image("../art/regression-pieces.svg", width: 98%, alt: "An arrow drops four units from the mean 11 to observation 7. This equals a drop of five to fitted value 6 and a rise of one to the observation.")
][For the first order, the observed deviation from the mean is $7-11=-4$. The fitted gap and residual have opposite signs. Their squares do not add to 16 for this single row.]

== A decomposition across all rows

Write $y_i-overline(y)=(hat(y)_i-overline(y))+e_i$. Square and sum. The cross term is zero because $hat(y)_i-overline(y)=b(x_i-overline(x))$ and the balance conditions apply. Hence
$ S_(y y)=sum_i (hat(y)_i-overline(y))^2+sum_i e_i^2. $
The first sum measures variation captured by the line. The second is the residual sum of squares.

#worked[The coefficient of determination][
  For a nonconstant response define
  $ R^2=1-"SSE"/S_(y y). $
  With an intercept, least squares can always match or improve the constant-mean fit. Its $R^2$ lies between zero and one. The panel line gives $1-4/74 approx 0.946$. It removes about 94.6% of the squared deviation from the mean in these six orders.

  The number does not tell us the fraction of orders predicted exactly. Only two of the six observations sit on the line. Nor does it say how accurately we will predict a future order.
]

== Where correlation enters

When both variables vary, the sample correlation is
$ r=S_(x y)/sqrt(S_(x x) S_(y y)). $
For one predictor with an intercept the fitted variation is $b^2 S_(x x)=S_(x y)^2/S_(x x)$. Dividing by $S_(y y)$ proves $R^2=r^2$. Here $r approx 0.973$ is positive. The square loses the direction.

If a line is forced through the origin, predicting the sample mean may lie outside the candidate family. Then the same comparison with the mean can give a negative value. The definition of the baseline matters.

#practice[
+ Verify both balance conditions using the six panel residuals. Then compute the fitted variation from $b^2 S_(x x)$ and check the decomposition.
+ If every time is converted from minutes to seconds, how do slope, SSE, and $R^2$ change?
+ Fit $x$ on $y$ for the panel data by giving its slope. Compare it with $1/2$, the slope obtained by solving the original fitted equation for $x$. When would the two slopes agree for nonzero correlation?
+ For points $(1,3),(2,3),(3,4)$ the best line through the origin has slope $(sum_i x_i y_i)/(sum_i x_i^2)$ with each sum taken over all three points. Find its cost and compare it with $S_(y y)$.
][
+ The residuals sum to $1-1-1+1=0$ and their products with counts sum to $1-2-3+4=0$. Fitted variation is $4(17.5)=70$. Adding residual variation 4 returns 74.
+ The slope becomes $60(2)=120$ seconds per panel. All time deviations scale by 60, so SSE and total squared variation scale by $60^2=3600$. The ratio and $R^2$ stay fixed.
+ The reversed slope is $S_(x y)/S_(y y)=35/74 approx 0.473$. The product of the two regression slopes is $S_(x y)^2/(S_(x x) S_(y y))=r^2$. Reciprocal slopes require $abs(r)=1$, a perfect linear relation.
+ The slope is $21/14=1.5$. Residuals $1.5,0,-0.5$ give SSE 2.5. The mean $10/3$ gives $S_(y y)=2/3$, so $1-2.5/(2/3)=-2.75$. This restricted line loses to a constant.
]

= What did the line miss?

The residuals of a fitted line with an intercept add to zero. Their dot product with the predictor is also zero. Can they still contain a strong pattern? Try drawing seven points over the panel counts 1 through 7 with residuals
$ 5, quad 0, quad -3, quad -4, quad -3, quad 0, quad 5. $
Add them. Then multiply each by its distance *with sign* from the central count of four and add again. Both sums vanish, yet a smooth curve passes through every point.

#plate[
  #image("../art/regression-checks.svg", width: 100%, alt: "Residuals show a U shape against panel count, then pairs of opposite sign with widening spread, then a steady increase against run number.")
][Three possible residual plots, in minutes, after fitting straight lines. The horizontal reference is zero. The last graph preserves the order in which jobs were run.]

== Three questions for a residual plot

*Is the mean right?* On the left the line predicts too little at both ends and too much in the middle. A flexible mean function may capture the bend. Check whether a process change, such as a second setup, occurs at a particular size.

*Is the spread stable?* In the middle, residuals occur in opposite pairs of magnitude 1, 2, 3, 4. The average at every count is zero, yet uncertainty grows with count. A common error variance would give too much confidence at the large end. This change in variance across observations is called heteroscedasticity.

*Are neighboring orders related?* On the right, times start below the fitted line and end above it. A machine might warm up, a crew might tire, or the mix of orders might change. A plot against run number can reveal a pattern lost when rows are sorted by panel count.

#worked[Find a trend hidden from the slope calculation][
  For the third plot, panel counts in run order were $2,5,3,7,4,6,1$. The residuals run from $-3$ to 3 in steps of 1. Their products with panel counts sum to
  $ -6-10-3+0+4+12+3=0. $
  This is compatible with a least squares fit. Against run numbers 1 through 7 their products instead sum to $-3-4-3+0+5+12+21=28$. The residual pattern follows time even though the fitted line already accounts for the linear panel trend.
]

== Follow the evidence back to the process

For each pattern, state a proposed cause and identify a measurement that could distinguish it from another cause. If changing crew size seems important, record crew size before the next run. If error spread grows with panel count, collect several orders at each size. Repeated measurements at the same predictor help separate a changing average from changing variation.

A plot of six residuals has little power to reveal subtle departures. It can still expose a unit mistake, a missing group, or an extreme observation. Check raw records before revising the model. Keep any exclusions and the reasons for them explicit.

#practice[
+ For the curved example, verify $sum_i x_i e_i=0$ using the symmetry around four. Why will another straight line fail to remove the pattern by least squares?
+ Suppose a candidate fit gives $hat(y)=6+3x$. Add the seven curved residuals to the predictions. What are the observed values at one, four, and seven panels?
+ In the middle plot compare the mean squared residual at one and at four panels. How would a single error allowance misstate the situation?
+ A crew records eight jobs on each of five days. Jobs on a day share one paint mixture. Describe a diagnostic plot and a way to check whether a proposed model predicts well on a fresh day.
][
+ The residuals sum to zero. At opposite distances from four they match, so $sum_i (x_i-4)e_i=0$. Adding $4 sum_i e_i$ still gives zero. Both least squares equations hold, so changing the slope or intercept raises the cost. The shape of the mean model needs attention.
+ The fitted values are $9,18,27$. Add the respective residuals $5,-4,5$ to get $14,14,32$. The straight line underpredicts at the ends and overpredicts in the middle.
+ At one panel the two squared residuals are 1 and 1. At four they are 16 and 16. The mean squared residual is sixteen times as large at four. A single typical allowance could be too broad at one and too narrow at four.
+ Plot residuals in time order, marking day boundaries or using a separate strip per day. Look for days consistently high or low. Hold out an entire day for evaluation, since randomly holding out individual jobs may leave the same paint mixture represented in the training data.
]

= A point that moves a line

A seventh order appears at the bottom of the workshop log. Fourteen panels took 20 minutes. Under the old line those panels would take 32. The order is far from the usual panel counts and far below the old prediction. What happens if we include it?

#plate[
  #image("../art/regression-leverage.svg", width: 99%, alt: "The new point at 14 panels and 20 minutes lies far below the original line. Refitting lowers the slope and predicts about 21.61 minutes there.")
][The dashed extension shows what the original line predicts outside the six-order range. The new fit tilts toward the seventh point. The gap between that point and the new line looks surprisingly small.]

#worked[Fit all seven records][
  The new means are $overline(x)=5$ and $overline(y)=86/7$. The sums of squared counts and of count times minutes are 287 and 546. Subtract the mean terms to get
  $ S_(x x)=287-7(5^2)=112, quad S_(x y)=546-5(86)=116. $
  The new slope is $116/112=29/28$ and the intercept is $199/28$. The prediction at 14 is $605/28 approx 21.61$ minutes. The residual is now only about $-1.61$. The slope has fallen from 2 to almost 1 minute per panel.
]

#pagebreak()
== How much weight does a point give itself?

Substitute the slope formula into the prediction at a count $u$. Since $sum_i (x_i-overline(x))=0$, we may write $S_(x y)=sum_i (x_i-overline(x))y_i$. Hence the fitted time is a weighted sum,
$ hat(y)(u)=overline(y)+(u-overline(x)) S_(x y)/S_(x x)=sum_i w_i (u)y_i, $
$ w_i (u)=1/n+((u-overline(x))(x_i-overline(x)))/S_(x x). $
These weights sum to one. Some can be negative. At the count $x_i$ itself, the coefficient of its own response is called its *leverage*,
$ h_i=w_i (x_i)=1/n+(x_i-overline(x))^2/S_(x x). $
A point far from the center has greater leverage. In the seven-order fit the new point has $h_7=1/7+81/112=97/112 approx 0.866$. If its recorded time goes up one minute while all counts and other times stay fixed, its own fitted value moves up 0.866 minutes.

== Leverage, discrepancy, and influence

Leverage depends only on the predictors. A point at a remote count can fall on the old line and leave the fit unchanged. A point at an ordinary count may have a very unusual response. *Influence* asks how much a particular fitted result changes when an observation changes or is omitted.

Compare the fit with and without the seventh order and check how the work was done. A second crew on large orders might call for a new predictor or a separate model. An unusual legitimate order deserves to be understood.

#practice[
+ For the original six counts, compute the leverage at one and at four panels. Which fitted value moves more if its recorded time goes up by one minute?
+ Suppose the seventh order had taken 32 minutes. Prove that adding it would leave the old least squares line unchanged.
+ Show that the leverages for a simple line with an intercept sum to 2 whenever the predictor varies.
+ If only the first time in the original data increases by 5 minutes, find the change in slope without fitting the line from scratch.
][
+ At one, $h_1=1/6+6.25/17.5 approx 0.524$. At four, $h_4=1/6+0.25/17.5 approx 0.181$. The first fitted value moves more because it is farther from the center.
+ The old line still gives cost 4 on the first six and zero on the new row. Every other line costs at least 4 on those six and adds a nonnegative square. The unique old minimum therefore persists.
+ Sum the leverage expression. The constant terms give $n/n=1$ and the centered squares give $S_(x x)/S_(x x)=1$. The total is 2.
+ Only one term of $sum_i (x_i-overline(x))y_i$ changes. The slope changes by $(1-3.5)5/17.5=-5/7$, giving a new slope of $9/7$ minutes per panel.
]

= How uncertain is a slope?

A second set of six orders at the same panel counts could take different times and yield a different slope. How much would the slope move? What could make its estimate more precise?

== Separate a fitted rule from a population model

For specified counts $x_1,dots,x_n$, model the random time of order $i$ by
$ Y_i=alpha+beta x_i+epsilon_i. $
Assume the errors have mean zero at these counts, are independent, and share a positive variance $sigma^2$. The unknown population slope is $beta$. Our sample estimate $b$ varies across repetitions. An *error* $epsilon_i$ is the departure from the population mean. A *residual* uses the fitted sample line.

For $S_(x x)>0$ substitute the model into the formula for $b$,
$ b=(sum_i (x_i-overline(x))Y_i)/S_(x x)
    =beta+(sum_i (x_i-overline(x))epsilon_i)/S_(x x). $
The constant term vanishes and $sum_i (x_i-overline(x))x_i=S_(x x)$. Thus $E(b)=beta$. Independence makes the variance of the weighted error sum equal to the sum of its variances. It follows that
$ "Var"(b)=(sigma^2 sum_i (x_i-overline(x))^2)/S_(x x)^2=sigma^2/S_(x x). $

#plate[
  #image("../art/regression-design.svg", width: 98%, alt: "Both normal curves center on 2. Spreading panel counts over one through six narrows the sampling curve compared with using only counts three and four.")
][Sampling distributions of the slope for normal errors with $sigma=1$ and true slope 2. Six counts from 1 to 6 give a tighter estimate than three orders each at 3 and 4. The wider design raises $S_(x x)$.]

== Estimate the missing spread

Use $s^2="SSE"/(n-2)$ when $n>2$. Fitting a height and a tilt leaves $n-2$ independent directions for the residual vector. To see this, take one unit axis along the vector of ones and another along the centered panel counts. They are perpendicular. The fitted vector is the projection onto their plane because the residual is perpendicular to both.

A unit direction $w$ gives a component $sum_i w_i epsilon_i$ with mean zero and variance $sigma^2 sum_i w_i^2=sigma^2$. The residual squared length is the sum of squared error components in those $n-2$ directions, giving expected value $(n-2)sigma^2$. This explains the divisor. The estimated standard error of $b$ is $s/sqrt(S_(x x))$.

If the errors are also normal, perpendicular unit coordinates are independent normals. This follows because the joint density of the standardized errors depends only on squared length, and rotations preserve both length and volume. The standardized slope error uses one fitted direction. The independent residual sum $"SSE"/sigma^2$ is a sum of $n-2$ squared standard normals.

#idea[The t reference][
  Dividing a standard normal by the square root of an independent average of $nu$ squared standard normals gives Student's t distribution with $nu$ degrees of freedom. Here
  $ T=(b-beta)/(s/sqrt(S_(x x))) $
  has that law with $nu=n-2$. Use it to test a proposed slope or to find a range of slopes consistent with the data.
]

#plate[
  #table(columns: 7,
    [Degrees of freedom], [3], [4], [5], [6], [10], [20],
    [Cutoff $t^*$], [3.182], [2.776], [2.571], [2.447], [2.228], [2.086])
][Central 95% of the corresponding t distribution lies between $-t^*$ and $t^*$. The cutoffs are rounded.]

#pagebreak()
#worked[An interval for minutes per panel][
  For the six orders, $s^2=4/(6-2)=1$ square minute. The estimated standard error of the slope is $1/sqrt(17.5) approx 0.239$ minutes per panel. The central 95% t event gives
  $ b-t^* s/sqrt(S_(x x)) <= beta <= b+t^* s/sqrt(S_(x x)). $
  Using four degrees of freedom yields $2 plus.minus 2.776(0.239)$, approximately $[1.34,2.66]$ minutes per panel.

  Under the stated normal model, this confidence procedure covers the fixed population slope in 95% of repeated samples, up to rounding of the cutoff. It describes uncertainty in the slope of the mean function. A single order still has its own time variation.
]

For a two-sided test of $beta=beta_0$ at 5%, substitute $beta_0$ into the statistic. Reject when $abs(T)>t^*$. The same candidate then lies outside the 95% interval. These exact small-sample claims need the model assumptions. A hidden crew change could affect the mean, and shared setup delays could make neighboring errors dependent.

#practice[
+ Test a slope of 1 minute per panel and then a slope of 1.8 using the workshop data. Use the same 5% two-sided rule.
+ For the narrow design in the plot, find $S_(x x)$ and the true standard error when $sigma=1$. Compare with the original six counts.
+ Suppose a new study repeats each of the six panel counts four times using independent orders. If the population error variance stays fixed, how does the true slope standard error change?
+ Why would treating four repeated readings of the *same stopwatch record* as four new orders give a misleading answer to the previous question?
][
+ For 1 the statistic is $(2-1)/0.239 approx 4.18$, beyond 2.776. Reject. For 1.8 it is about $0.2/0.239 approx 0.84$, inside the central region. The second slope remains consistent with the data.
+ Three counts at 3 and three at 4 have mean 3.5 and centered sum of squares $6(0.5)^2=1.5$. The standard error is $1/sqrt(1.5) approx 0.816$, about 3.42 times the original $1/sqrt(17.5)$.
+ The mean count stays 3.5. Each squared deviation appears four times, so $S_(x x)$ quadruples to 70. The true standard error $sigma/sqrt(S_(x x))$ halves.
+ All four readings share the same order delay. Their errors are dependent, invalidating the step that adds variances for independent observations. Repeating a stored record supplies no new independent order time.
]

= A mean or a single order?

A new four-panel order arrives. The fitted line still predicts 12 minutes. Two people want an interval. A planner wants the mean time for such orders over a long season. A stage manager wants the time for *this* order. Which interval should be wider?

== Uncertainty about a mean

Keep the assumptions of independent normal errors with common variance and a straight population mean. At a chosen count $u$, let the target mean be $m(u)=alpha+beta u$. The fitted mean is $hat(y)(u)=overline(Y)+b(u-overline(x))$.

The sample mean time and slope use perpendicular directions in the observations, so their errors are independent under this model. The variance of the first is $sigma^2/n$. The slope variance is $sigma^2/S_(x x)$. Thus
$ "Var"(hat(y)(u))=sigma^2 h(u), quad
h(u)=1/n+(u-overline(x))^2/S_(x x). $
At an observed count this is the same leverage function we met earlier. Uncertainty in the slope matters more the farther we predict from the center. At the exact center, only uncertainty in the sample mean remains.

#plate[
  #image("../art/regression-bands.svg", width: 98%, alt: "Pointwise confidence and prediction bands straddle the rising fitted line. Both are narrowest at 3.5 panels, and the prediction band is wider throughout.")
][The inner boundaries give 95% intervals for the mean. The outer dashed boundaries give 95% intervals for a new order. Each statement is for a particular count chosen in advance.]

== Uncertainty about one future order

Write the future time as $Y_"new"=m(u)+epsilon_"new"$, with an error independent of the fitted sample. The prediction error $Y_"new"-hat(y)(u)$ has two independent parts. The new error contributes variance $sigma^2$ and estimation of the mean contributes $sigma^2 h(u)$. Add to get $sigma^2(1+h(u))$.

Both the fitted mean error and the new order's prediction error are normal and independent of the sample residual variance. Dividing by their estimated standard errors gives the same t reference with $n-2$ degrees of freedom. The extra 1 stays inside the square root for a new order.

#worked[Make the two forecasts][
  At $u=4$, $h(4)=1/6+0.25/17.5 approx 0.181$. Use $s=1$ and $t^*=2.776$. For the mean, the 95% confidence interval is
  $ 12 plus.minus 2.776 sqrt(0.181) approx [10.82,13.18]. $
  For a new order the 95% prediction interval is
  $ 12 plus.minus 2.776 sqrt(1+0.181) approx [8.98,15.02]. $
  Both are in minutes. The upper endpoint for an individual is about two minutes higher than the upper endpoint for the mean.
]

Repeated use of the prediction procedure at a preselected count covers about 95% of new order times under the model. The curves in the figure show many such pointwise intervals. Covering a whole mean curve simultaneously would require a different calculation.

#practice[
+ At six panels compute the two estimated standard errors and the two 95% intervals. Compare with four panels.
+ What would the model predict for fourteen panels? Find the estimated standard error for a new order there. Why might even a wide interval fail?
+ The planner will average nine new, independent four-panel orders. Derive the prediction standard error for this future average, and evaluate it.
+ If many independent orders were added near the original counts, which source of prediction uncertainty could shrink close to zero? Which would remain?
][
+ Here $h(6)=1/6+6.25/17.5 approx 0.524$. The standard errors are about 0.724 and 1.234. The intervals are $16 plus.minus 2.01$ and $16 plus.minus 3.43$ minutes. Both widen because six is farther from 3.5.
+ The original line gives 32. Now $h(14)=1/6+10.5^2/17.5 approx 6.467$, giving estimated prediction standard error $sqrt(7.467) approx 2.73$. A changed setup or crew can bend the mean function outside the observed range. The formula presumes the same line continues.
+ The average of nine future errors has variance $sigma^2/9$. Estimation uncertainty remains shared across the nine predictions. Add $sigma^2 h(4)$ before taking the square root. The estimate is $sqrt(1/9+0.181) approx 0.540$ minutes.
+ As the number of informative observations and their centered sum of squares grow, $h(u)$ can approach zero at a fixed count. An individual future order still has error variance $sigma^2$, even with the true mean known.
]

= Several predictors at once

Larger scenery orders often use more colors. The workshop records both the panel count $x$ and the color count $z$ on eight further orders. How could we allow for both?

#plate[
  #table(columns: 9,
    [$x$], [1], [1], [2], [2], [3], [3], [4], [4],
    [$z$], [1], [2], [1], [2], [2], [3], [2], [3],
    [Minutes $y$], [8], [9], [8], [13], [13], [18], [17], [18])
][The eight columns are orders. Comparing the two orders at a given panel count changes the number of colors by one.]

The *multiple regression* rule $hat(y)=a+b x+c z$ describes a plane. At fixed $z$ the change per panel is $b$. At fixed $x$ the change per color is $c$. These are statements about the fitted mean. Deciding whether they describe a causal effect takes more than solving the equations.

== Extend the balance conditions

A least squares fit minimizes $sum_i (y_i-a-b x_i-c z_i)^2$. Shifting the intercept gives $sum_i e_i=0$ as before. To check the slope for $x$, change $b$ by $d$ while keeping the other coefficients fixed. The new residuals are $e_i-d x_i$, so the change in cost is
$ -2d sum_i x_i e_i+d^2 sum_i x_i^2. $
If $sum_i x_i e_i$ were nonzero, choosing a sufficiently small $d$ of the same sign would lower the cost. At a minimum this sum must vanish. The same argument holds for $z$.

Use the intercept equation to get $a=overline(y)-b overline(x)-c overline(z)$. Substituting it into the other two equations gives
$ b S_(x x)+c S_(x z)=S_(x y), quad b S_(x z)+c S_(z z)=S_(z y). $
Each $S$ is a sum of products of centered columns. For instance, $S_(x z)=sum_i (x_i-overline(x))(z_i-overline(z))$.

#pagebreak()
#worked[Fit the workshop plane][
  The means are $overline(x)=2.5$, $overline(z)=2$, $overline(y)=13$. The three centered predictor sums are $S_(x x)=10$, $S_(x z)=4$, and $S_(z z)=4$. The response products are $S_(x y)=32$ and $S_(z y)=20$. Solve
  $ 10b+4c=32, quad 4b+4c=20. $
  Subtract to get $6b=12$, so $b=2$. Then $c=3$ and $a=13-2(2.5)-3(2)=2$. The fitted rule is $2+2x+3z$. It predicts 14 minutes for three panels and two colors.
]

== The matrix form

The *design matrix* $X$ has one row per order and one column per coefficient. Here row $i$ is $(1,x_i,z_i)$. Write $b$ in bold as $bold(b)$ for the whole column of coefficients $(a,b,c)$, and $bold(y)$ for the response column. Matrix multiplication $X bold(b)$ gives the vector of fitted values.

The transpose $X^T$ puts each predictor column along a row. The three balance conditions say $X^(T)(bold(y)-X bold(b))=0$, giving the *normal equations*
$ X^T X bold(b)=X^T bold(y). $
For our eight orders, the first row of $X^T X$ contains $8,20,16$, since the constant column sums each variable. The vector $X^T bold(y)$ contains $104,292,228$. These are raw products. Centering was a convenient way to eliminate the intercept.

#plate[
  #image("../art/regression-projection.svg", width: 94%, alt: "A vector from the origin to the observation is the sum of an in-plane projection and a residual at right angles to that plane.")
][A schematic view in observation space. All possible prediction vectors lie in the span of the columns of $X$. The residual from the closest point is perpendicular to this entire space.]

#pagebreak()
== Why the equations suffice

Let $bold(e)=bold(y)-X bold(b)$ satisfy $X^T bold(e)=0$. For any other coefficient vector $bold(b)+bold(d)$, the new residual is $bold(e)-X bold(d)$. Its squared length equals the old squared length plus that of $X bold(d)$, since their dot product is zero. No change can reduce the cost.

The prediction vector is unique. If the columns are linearly independent, $X bold(d)=0$ implies $bold(d)=0$, so the coefficients are unique too. Then $X^T X$ has an inverse. Indeed, if $X^T X bold(d)=0$, taking the dot product with $bold(d)$ gives $0=(X bold(d)) dot (X bold(d))$, which forces $bold(d)=0$. The solution is $(X^T X)^(-1) X^T bold(y)$. Numerical methods often use perpendicular columns directly to avoid magnifying rounding error.

#practice[
+ Compute the eight residuals of the plane. Verify that their sum, their dot product with $x$, and their dot product with $z$ vanish.
+ Compute the complete $X^T X$ from the table. Verify that multiplying by the column $(2,2,3)$ gives $X^T bold(y)$.
+ A designer asks for a five-panel, one-color forecast. Compute the prediction and discuss how much support the observed combinations give it.
+ Suppose every order used exactly twice as many colors as panels. Show that many coefficient pairs $(b,c)$ would describe the same predictions. Which combination could still be learned?
+ Show why fitting an additional predictor with an unconstrained coefficient cannot raise the training SSE. Does this alone justify adding it?
][
+ The residuals are $1,-1,-1,1,-1,1,1,-1$. Each pair at a fixed $x$ sums to zero, so the sum and the dot product with $x$ vanish. The color products sum to $1-2-1+2-2+3+2-3=0$. SSE is 8.
+ The three rows are $(8,20,16)$, $(20,60,44)$, and $(16,44,36)$. The second row, for example, comes from $sum x_i$, $sum x_i^2$, and $sum x_i z_i$. Dotting the rows with $(2,2,3)$ gives $104,292,228$ respectively.
+ The plane gives $2+2(5)+3=15$ minutes. Five exceeds all observed counts, and even at three and four panels the workshop used at least two colors. The estimate extrapolates the additive rule.
+ With $z=2x$ the rule reduces to $a+(b+2c)x$. For any $d$, changing $b$ to $b-2d$ and $c$ to $c+d$ leaves the fitted times fixed. Only $b+2c$ can be learned as a slope if $x$ varies.
+ Set the new coefficient to zero. That recovers the old fit, so minimizing over the larger set can only match or improve its cost. The new predictor could fit sample noise. Evaluate new observations or use a comparison that allows for extra flexibility.
]

= What does holding colors fixed mean?

Fit the eight workshop orders using only panel count. The slope is $S_(x y)/S_(x x)=32/10=3.2$ minutes per panel. Add color count to the model and the slope drops to 2. Where did the other 1.2 minutes go?

== A precise account of an omitted predictor

Let $b,c$ denote the slopes in the two-predictor fit. Divide its first centered equation $b S_(x x)+c S_(x z)=S_(x y)$ by $S_(x x)$. This gives an identity about fitted slopes,
$ S_(x y)/S_(x x)=b+c S_(x z)/S_(x x). $
The omitted variable matters through two quantities. Color count has a fitted time cost $c=3$. Color count itself rises with panel count at fitted slope $4/10=0.4$. Their product is $3(0.4)=1.2$ minutes per panel. A one-predictor fit absorbs both changes.

If the two-predictor model describes the population mean with errors of conditional mean zero, the same equation in expectation explains *omitted variable bias* when the target is the fixed-color slope. With no linear association between the predictors, the extra term vanishes.

== Remove the part predicted by colors

Another route to the adjusted slope starts by predicting both panel count and time from color count alone. Let $r_x$ and $r_y$ denote the two residual columns. For these orders, the simple fits are
$ hat(x)=0.5+z, quad hat(y)=3+5z. $
An order with $x=1$, $z=2$, $y=9$ has adjusted coordinates $r_x=-1.5$, $r_y=-4$. Among orders of that color count, it has fewer panels and takes less time than the two simple fits predict.

#plate[
  #image("../art/regression-partial.svg", width: 99%, alt: "Three observations coincide at each adjusted panel count of minus and plus one half with adjusted time zero. Two other points sit at opposite ends, at minus 1.5 and minus 4, and at 1.5 and 4.")
][The slope of adjusted time against adjusted panel count is 2. Three orders coincide at each of the two larger disks. All eight orders contribute to the fit.]

#worked[Recover the adjusted slope][
  In order, the panel residuals are $-0.5,-1.5,0.5,-0.5,0.5,-0.5,1.5,0.5$. The time residuals are $0,-4,0,0,0,0,4,0$. Both columns sum to zero. Their dot product is $6+6=12$ and the squared panel residuals sum to 6. The simple residual slope is $12/6=2$.
]

Why does this work? The column $x$ consists of a combination of the constant and $z$, plus $r_x$. Using $r_x$ in place of $x$ leaves the prediction space unchanged, with the same coefficient on $r_x$ as on $x$. Since $r_x$ is perpendicular to the other columns, the balance condition for $r_x$ gives
$ b=(r_x dot y)/(r_x dot r_x)=(r_x dot r_y)/(r_x dot r_x). $
The final equality holds because the part of $y$ predicted by the constant and $z$ also lies perpendicular to $r_x$. This method is called *partialing out*.

== When adjusting leaves little variation

Under independent errors with common variance $sigma^2$, the last formula gives $"Var"(b)=sigma^2/(r_x dot r_x)$, by adding variances with squared weights. When $x$ is almost predictable from $z$, the denominator is tiny. This *collinearity* makes separate slopes uncertain even when the fitted values follow the observed data closely.

#pagebreak()
#worked[An interval after adjustment][
  In a model with $p$ linearly independent columns including the constant, the residual vector has $n-p$ available directions. Use $s^2="SSE"/(n-p)$ when $n>p$. For independent normal errors of mean zero with common variance, the same perpendicular-directions argument as for a simple line gives a t reference with $n-p$ degrees of freedom.

  Here $s^2=8/(8-3)=1.6$. The adjusted panel slope has estimated standard error $sqrt(1.6/6) approx 0.516$. The 95% interval using five degrees of freedom is $2 plus.minus 2.571(0.516)$, about $[0.67,3.33]$ minutes per panel. Even though the slope came from a plot of two residual columns, all three fitted coefficients count in the degrees of freedom.
]

== Pay for the extra column

The ordinary $R^2$ never decreases when we add a predictor. An adjusted version compares the residual and total sums of squares *per degree of freedom*,
$ R^2_"adj"=1-("SSE"/(n-p))/(S_(y y)/(n-1)). $
For the eight observations, $S_(y y)=132$. With panel count alone the residual sum is $132-32^2/10=29.6$. The adjusted values for one and two predictors are $1-(29.6/6)/(132/7) approx 0.738$ and $1-(8/5)/(132/7) approx 0.915$. Here the extra color column improves even the adjusted comparison. Its usefulness on future orders remains a question for new data.

#practice[
+ Which two features of the eight orders make the one-predictor slope larger than the two-predictor slope? What if color count decreased by 0.4 per extra panel instead, with the same adjusted slopes?
+ Suppose $r_x dot r_x$ dropped from 6 to 1.5 with the same true error variance. What happens to the standard error of the adjusted slope?
+ For the eight orders, show that the ratio $S_(x x)/(r_x dot r_x)$ equals $1/(1-r^2)$, where $r$ is the correlation of $x$ and $z$. Compute its value.
+ A manager concludes that adding a color physically causes three minutes of extra work. Name a possible confounder and describe a comparison that could isolate the color change.
][
+ The color slope and the association between colors and panels are both positive. With the association reversed the simple slope would become $2+3(-0.4)=0.8$ minutes per panel.
+ The variance denominator falls to a quarter of its old value. Variance quadruples, so the standard error doubles.
+ Regressing $x$ on $z$ gives $r^2=1-(r_x dot r_x)/S_(x x)$ by the simple regression decomposition. Rearrange to get the ratio, here $10/6=5/3$. This is the variance inflation factor for the panel slope relative to an equally spread predictor perpendicular to the other centered column.
+ More elaborate designs may require more colors and finer edges. In a designed trial hold panel count, stencil geometry, and equipment fixed. Randomly assign comparable orders to one of two color counts and compare preparation times.
]

= A line for each finish

The workshop now records two finishes, plain and detailed. A detailed stencil may take longer to set up *and* longer to apply on every panel. How could a single regression equation represent both changes?

#plate[
  #image("../art/regression-finishes.svg", width: 99%, alt: "The detailed-finish line rises three minutes per panel and starts higher than the plain line, which rises two. The gap grows by one minute per extra panel.")
][At counts 1 through 4 the plain times are 7, 7, 9, 13. The detailed times are 9, 14, 17, 18. The lines are separate least squares fits for the two finishes.]

== Turn a category into a column

Define an indicator $g$ taking value 0 for plain and 1 for detailed. The rule $a+b x+c g$ predicts $a+b x$ for plain and $(a+c)+b x$ for detailed. The coefficient $c$ shifts the line by a constant number of minutes. The slopes must agree.

To let slopes differ, include the product $x g$. The *interaction model* is
$ hat(y)=a+b x+c g+d x g. $
For plain orders this remains $a+b x$. For detailed orders it becomes $(a+c)+(b+d)x$. Thus $d$ is the change in slope for detailed orders. The fitted difference between finishes at count $x$ is $c+d x$.

#worked[Convert two lines into one equation][
  Both finishes have $overline(x)=2.5$ and $S_(x x)=5$. Their $S_(x y)$ values of 10 and 15 give slopes 2 and 3. Their mean times give intercepts $9-2(2.5)=4$ and $14.5-3(2.5)=7$.

  Plain fixes $a=4$, $b=2$. Detailed needs $a+c=7$, $b+d=3$. With $c=3$, $d=1$, the model is
  $ hat(y)=4+2x+3g+x g. $
  ]

Each pair of lines corresponds to one coefficient vector. Minimizing their two separate costs therefore fits the interaction model.

== Give the intercept a useful location

The coefficient 3 compares the finishes at zero panels. At three panels the fitted difference is $3+3=6$ minutes. Set $u=x-3$ and expand the same equation,
$ hat(y)=10+2u+6g+u g. $
Now the coefficient 6 on $g$ answers a question at an observed size. The two slopes and every fitted value stay the same.

For three or more categories, choose one as a reference and include a separate indicator for every other category. If we included an indicator for every finish as well as a constant, their sum would duplicate the constant column. That would prevent unique coefficients.

== Are the slopes clearly different?

Under independent normal errors with a common variance and straight means for each finish, use the combined residual sum of squares $4+4=8$ and four degrees of freedom, giving $s^2=2$. The two slopes are estimated from separate observations. Their difference has estimated standard error $sqrt(2(1/5+1/5)) approx 0.894$. The 95% interval for the change in slope is about $1 plus.minus 2.776(0.894)$, or $[-1.48,3.48]$ minutes per panel. A common slope remains compatible with this small experiment.

#practice[
+ Predict times for a two-panel order for each finish. Check that their difference equals $c+d x$.
+ Change the indicator to 1 for plain and 0 for detailed. Write the new interaction equation using the original panel count.
+ Suppose you require parallel lines. After allowing separate group intercepts, the common slope minimizes the sum of the two within-group costs. Use the centered sums to find that slope and the two intercepts.
+ A third finish, metallic, is introduced. With plain as the reference, write a model allowing each finish a separate slope and intercept. How many coefficients will you fit?
][
+ Plain gives $4+2(2)=8$. Detailed gives $7+3(2)=13$. The difference is 5 minutes, agreeing with $3+1(2)$.
+ For $h=1-g$, substitute $g=1-h$ into the equation. The rule becomes $7+3x-3h-x h$. At $h=0$ this gives the detailed line, and at $h=1$ the plain line.
+ Add the two centered quadratic costs. The common slope is $(10+15)/(5+5)=2.5$. The plain intercept is $9-2.5(2.5)=2.75$ and the detailed intercept is $14.5-2.5(2.5)=8.25$. Their constant gap is 5.5 minutes.
+ Let $g,h$ indicate detailed and metallic respectively. Use $a+b x+c g+d x g+f h+k x h$. The six coefficients give the plain intercept and slope plus two differences for each other finish.
]

= Curves from linear regression

On a second machine, setup time rises sharply when there are many panels. Five test runs with panel counts from one to five take 9, 7, 12, 19, 23 minutes. How can least squares fit a bend without changing its central idea?

== Make a new predictor column

Set $u=x-3$, so that the observed values of $u$ are $-2,-1,0,1,2$. Fit
$ hat(y)=a+b u+c u^2. $
The curve bends in $x$, yet each coefficient still multiplies a known column. This is *polynomial regression*, a linear model in its coefficients. Its columns are the constant, $u$, and $u^2$.

#plate[
  #image("../art/regression-bend.svg", width: 97%, alt: "The fitted quadratic lies above the straight line at counts one and five, and below it at counts two, three and four.")
][The straight and quadratic fits use the same five orders. The solid curve allows the predicted cost of another panel to change with the starting order size.]

#worked[Use symmetry to find the bend][
  The mean of $u$ is 0 and the mean of $u^2$ is 2. Center the square column to make $v=u^2-2$. Its values are $2,-1,-2,-1,2$. Both $u$ and $v$ sum to zero, and $u dot v=0$ by symmetry.

  In the perpendicular columns $1,u,v$, each slope is a separate dot-product calculation. The mean time is 14. For the linear column $u dot y=40$ and $u dot u=10$. For the curved column $v dot y=14$ and $v dot v=14$. Thus
  $ hat(y)=14+4u+v=12+4u+u^2. $
  The predictions $8,9,12,17,24$ leave residuals $1,-2,0,2,-1$, giving SSE 10. The straight line $14+4u$ has SSE 24.
]

== Read changes in the original units

Compare $u$ with $u+1$. The increase is
$ 4+(u+1)^2-u^2=5+2u. $
Going from three to four panels adds 5 predicted minutes. From four to five it adds 7. The coefficient 4 is the rate of change at $u=0$ for a continuous curve. With whole panels it is useful to compute actual one-step differences.

A polynomial of degree four could pass through all five observed points with zero cost. It would use all five available dimensions, leaving no residual information for estimating the error variance. Plot predictions between observations and check future orders before choosing a degree.

== What if the response is transformed?

For strictly positive times another model might specify $E(ln Y | x)=a+b x$. A one-unit increase in $x$ multiplies the fitted *geometric mean* $e^(a+b x)$ by $e^b$. Exponentiating a fitted log mean can give a misleading arithmetic mean.

For example, let the log error be $ln 2$ or $-ln 2$, equally likely. It averages to zero. On the original scale, time is the fitted geometric mean multiplied by 2 or by $1/2$. Their mean factor is $1.25$. An arithmetic-mean forecast in this model therefore needs that extra multiplier.

#practice[
+ Verify the three dot products $v dot y$, $v dot v$, and $u dot v$ in the worked calculation.
+ Express $12+4u+u^2$ using $x$ alone. Confirm the prediction at five panels.
+ Extrapolate to eight panels with both fitted models. Why is the difference between those two forecasts worth reporting?
+ For a log model with $b=ln(1.10)$, find the multiplicative change in fitted geometric mean over three extra panels. Contrast this with adding 10% of the initial value three times.
][
+ We obtain $v dot y=18-7-24-19+46=14$ and $v dot v=4+1+4+1+4=14$. The dot product $u dot v$ is $-4+1+0-1+4=0$.
+ Expand $12+4(x-3)+(x-3)^2=x^2-2x+9$. At five panels this gives $25-10+9=24$, as before.
+ At $x=8$ the centered count is 5. The straight forecast is $14+4(5)=34$, while the curve gives $12+4(5)+25=57$. Both are beyond the observed sizes. The 23-minute difference reveals sensitivity to the assumed shape.
+ Each step multiplies by 1.10. Three steps give $1.10^3=1.331$, a 33.1% increase. Adding 10% of the starting value three times would give only 30%, since it omits compounding.
]

= An honest forecast test

A model can fit old jobs closely and miss the next week badly. To evaluate a booking rule, set aside orders whose times will be hidden until the forecasts are fixed. Fit the rule on the *training set*. Measure its errors on the *test set*.

#worked[Three new orders][
  Keep the original fitted line $4+2x$. New orders of 2, 5, 6 panels take 9, 17, 15 minutes. Predictions are 8, 14, 16. The errors, observed minus predicted, are $1,3,-1$.

  The *mean absolute error* is $(1+3+1)/3 approx 1.67$ minutes. The *root mean squared error* is $sqrt((1+9+1)/3) approx 1.91$ minutes. The square puts extra weight on the three-minute miss. Both measures are in minutes, so compare them with scheduling needs.

  For a benchmark, predict the training mean of 11 minutes for every new order. Errors are $-2,6,4$, with sum of squares 56 versus 11 for the line. The line improves on that simple forecast here. Three new orders still give a noisy estimate of future accuracy.
]

== Respect the way new jobs arrive

When predicting later days, train on earlier ones. If whole orders come from a single stage production and the goal is a new production, keep productions intact across the split. Otherwise part of a supposedly new production may already have taught the model its design habits.

#plate[
  #image("../art/regression-validation.svg", width: 100%, alt: "Train on days 1 to 6 for testing on 7 and 8. Then use 1 to 8 for 9 and 10, and 1 to 10 for 11 and 12.")
][Three forecast checks in time order. Each fit uses all days available at that point. It forecasts the next two days. The final pair of days stays untouched until the last check.]

== Repeat the split without leaking answers

For independent, similarly distributed orders, *cross-validation* divides the data into groups called folds. Fit on all but one fold and forecast the omitted fold. Repeat until every observation has one forecast made without its response. Combine the held-out errors to compare candidate models.

All data-driven choices, including replacing missing values, selecting predictors, and scaling columns, belong inside each training fold. Using the entire response list to choose a predictor and then hiding one fold lets answers leak into its forecasts. If cross-validation helps choose among many rules, use an untouched final test set to assess the chosen one, or repeat the selection inside an outer set of folds.

== Leave one order out

For a fixed least squares model, suppose removing row $i$ still leaves independent design columns. Let $p_i$ be its prediction from a fit without that row. Replace the original response there by $p_i$ and refit to all rows. The reduced fit now gives zero error on the replaced row and already minimizes cost on the rest. It therefore remains optimal.

For any such design the fitted vector $X (X^T X)^(-1) X^T bold(y)$ is linear in the responses. Call the coefficient of $y_i$ in $hat(y)_i$ its leverage $h_i$. Changing $y_i$ to $p_i$ shifts the fit there by $h_i (p_i-y_i)$. Hence
$ p_i=hat(y)_i+h_i (p_i-y_i), quad y_i-p_i=e_i/(1-h_i). $
A high-leverage row can have a modest residual and a large held-out error.

#practice[
+ Compute the training root mean squared error of the original six orders. Compare with the three new orders. Why does the training value often look smaller?
+ At the first order $e_1=1$ and $h_1=11/21$. Calculate its leave-one-out error and prediction. At the sixth order $e_6=0$ and $h_6=11/21$. What changes?
+ The first two test days in the figure are days 7 and 8. Which days train the second fit? Why is it legitimate to include the first test days then?
+ A workshop tries twenty models, looks at a final test set, and reports the one with the smallest error there. How would you redesign the comparison?
+ Why is $h_i<1$ here? Project the unit vector pointing along coordinate $i$ onto the prediction space. What would $h_i=1$ imply?
][
+ The training value is $sqrt(4/6) approx 0.816$ minutes against about 1.91 on the new orders. The same training responses helped choose the coefficients that minimize training squared error. Chance differences between small sets can also matter.
+ The first error is $1/(1-11/21)=2.1$, so the prediction is $7-2.1=4.9$ minutes. At six the numerator vanishes and the denominator is positive. The held-out prediction remains exactly 16.
+ Train the second fit on days 1 through 8 and forecast 9 and 10. At that later date the outcomes of days 7 and 8 are genuinely available. They played no part in forecasting themselves.
+ The reported minimum benefits from selecting on the test results. Compare candidates inside the training data, for example by cross-validation. Fix the choice, refit using the training data, and evaluate once on fresh orders.
+ The least squares fit projects any response vector onto the prediction space. Let $u$ have entry 1 in row $i$ and zero elsewhere. Its projection $v$ has entry $h_i$ there by definition of leverage. Since $u-v$ is perpendicular to $v$, we get $h_i=u dot v=v dot v<=1$. Equality forces $v=u$. A linear combination of design columns would then produce $u$. Deleting row $i$ would turn that combination into zero, contradicting the assumed independence of the remaining columns.
]

= Will a second crew be needed?

Some orders require a second crew to finish on time. The response now takes value 1 for yes and 0 for no. At a given panel count $x$, the mean response is $1p+0(1-p)=p$, the probability of needing help.

The workshop observes ten independent orders at each count 1, 2, 3. The numbers needing a second crew are 2, 5, 8. A straight line through the three proportions gives $p=-0.1+0.3x$. At four panels it predicts 1.1. How can we retain a linear predictor while keeping every predicted probability in range?

#plate[
  #image("../art/regression-logit.svg", width: 99%, alt: "Both fits pass through probabilities 0.2, 0.5 and 0.8 at counts one, two and three. At four the line exceeds one while the logistic curve approaches one from below.")
][Both models give the observed proportions at 1, 2, 3. The straight line leaves the probability range. The logistic curve remains in range, though its shape beyond three panels still needs checking.]

== A line on the log odds scale

The *odds* of success for $0<p<1$ are $p/(1-p)$. They run from near zero to arbitrarily large values. Their logarithm, the *logit*, can take any real value. Logistic regression specifies
$ ln(p/(1-p))=eta, quad eta=a+b(x-2). $
Exponentiating gives odds $e^eta$. Solve $p=e^eta (1-p)$ to get
$ p=e^eta/(1+e^eta)=1/(1+e^(-eta)). $
Increasing the count by one adds $b$ to the log odds, multiplying the odds by $e^b$. The corresponding probability change depends on the starting value.

#worked[Fit these three groups][
  The observed odds are $2/8=1/4$, $5/5=1$, and $8/2=4$. Their logarithms are $-ln 4,0,ln 4$. Taking $a=0$ and $b=ln 4$ matches every group. At four panels the fitted odds are $4^2=16$ and the probability is $16/17 approx 0.941$.
]

== How the fit is chosen

For independent binary outcomes with a common probability $p$ within a group, $k$ successes in $n$ orders have likelihood proportional to $p^k (1-p)^(n-k)$. Substituting the logistic expression gives a group log likelihood, up to a constant,
$ l(eta)=k eta-n ln(1+e^eta). $
Its derivative is $k-n p$, the observed count minus its fitted expectation. The second derivative is $-n p(1-p)<0$. For $0<k<n$ each group achieves its maximum at $p=k/n$. Our example reaches all three maxima at once.

Usually the group proportions do not line up exactly in log odds. Maximize the sum of the log likelihoods. If $u_i=x_i-2$ and $p_i$ is the fitted probability for group $i$, the chain rule gives the two equations for a finite maximum,
$ sum_i (k_i-n_i p_i)=0, quad sum_i u_i (k_i-n_i p_i)=0. $
These resemble the least squares balance conditions, with nonlinear fitted probabilities in place of fitted times.

#worked[One numerical route][
  Fix $a=0$ in the symmetric example. Let $q=1/(1+e^(-b))$. At counts one and three the probabilities are $1-q$ and $q$. The slope equation reduces to $16-20q=0$. Its derivative with respect to $b$ is $-20q(1-q)$.

  Newton's method replaces a function by its tangent and moves to that tangent's zero, subtracting the function value divided by its derivative. Here it updates
  $ b_"next"=b+(0.8-q)/(q(1-q)). $
  Starting with $b=0$ gives $q=0.5$ and $b_"next"=1.2$. Further updates give 1.37693 and 1.38627, approaching $ln 4 approx 1.38629$.
]

#pagebreak()
== Check the forecasts before making a decision

If a model predicts 0.8 for many similar new orders, about 80% of those orders should need a second crew. Comparing predicted probabilities with observed frequencies on held-out orders checks *calibration*. Allow for sampling variation, especially in small groups.

Choosing when to book help is a separate decision. Suppose missing a needed crew costs 30 minutes of delay, while booking an unnecessary crew costs 8 minutes of idle time. Treat both kinds of minutes equally and assume correct decisions have zero cost. Booking has expected cost $8(1-p)$ and skipping has expected cost $30p$. Book when $8(1-p)<30p$, that is, $p>8/38 approx 0.211$.

#practice[
+ Under the fitted rule, how do the odds change between one and three panels? How does the probability change? Explain why the multiplication factor differs.
+ Use the cost rule at counts 1, 2, and 3. At one panel calculate both expected costs before deciding.
+ A fresh set of 40 three-panel orders needs a second crew on 26 occasions. Compare the observed fraction with the prediction and calculate the expected count and standard deviation under independent trials at the fitted probability.
+ Suppose all one-panel orders gave 0 and all three-panel orders gave 1, with no middle group. Fix $a=0$. What happens to the likelihood as $b$ increases without bound? Why might a fitting algorithm fail to return a stable finite slope?
+ Verify the first two terms contributed to the slope equation by the outer groups when $a=0$. Why does the middle group make no direct contribution to this equation?
][
+ The odds change from $1/4$ to 4, a factor of 16. The probability changes from 0.2 to 0.8, a factor of 4. The conversion $p="odds"/(1+"odds")$ has a denominator that also increases.
+ At one panel, booking costs $8(0.8)=6.4$ expected minutes and skipping costs $30(0.2)=6$. Skip. At two and three panels, probabilities 0.5 and 0.8 exceed the threshold, so book.
+ The observed fraction is $26/40=0.65$ against 0.8. The expected count is 32 and the standard deviation is $sqrt(40(0.8)(0.2)) approx 2.53$. The shortfall is about 2.37 standard deviations. Check calibration on further cases and look for changed conditions.
+ Larger slopes move both probabilities toward their observed classes. The likelihood increases toward 1, yet every finite slope leaves positive probability on the wrong outcome. This is complete separation. There is no finite maximizer in this model.
+ At one panel the contribution is $(-1)(2-10(1-q))=8-10q$. At three it is $1(8-10q)=8-10q$. Their sum is $16-20q$. At two, $u_i=0$, so the middle group enters the intercept equation but drops out of this slope equation.
]

= Counts, rates, and exposure

Two finishing methods produce six flaws each. Inspectors checked 20 meters of trim for A and 40 for B. The length inspected, called the *exposure*, was twice as great for B.

#plate[
  #image("../art/regression-exposure.svg", width: 95%, alt: "Two rays through the origin predict six flaws at 20 meters for A and 40 meters for B. The slope for A is twice that for B.")
][The slopes estimate flaw rates per meter. For equal lengths, B predicts half as many flaws as A.]

== Put the exposure in the model

Assume independent Poisson counts $Y_i$ on strips of lengths $L_i>0$ meters, with rate $lambda_i$ per meter. The mean and variance of $Y_i$ both equal $mu_i=L_i lambda_i$.

Set $g_i=0$ for method A and 1 for B. Let the *log rate* be $a+b g_i$. Then
$ ln(mu_i)=ln(L_i)+a+b g_i. $
The known term $ln(L_i)$ is an *offset*. Its coefficient is fixed at one. With the same method, doubling length doubles the expected count. At the same length, switching from A to B multiplies the expected count by $e^b$.

#worked[Estimate a rate from several strips][
  For a group of strips sharing rate $lambda$, the Poisson mass at count $y_i$ is $e^(-L_i lambda) frac((L_i lambda)^(y_i),(y_i)!)$. Multiply across strips and take logs. Dropping terms independent of the rate gives
  $ l(lambda)=(sum_i y_i) ln lambda-lambda sum_i L_i. $

  For a positive total count, $l'(lambda)=(sum_i y_i)/lambda-sum_i L_i$ changes from positive to negative at the rate $hat(lambda)=(sum_i y_i)/(sum_i L_i)$.
]

The two groups give 0.30 and 0.15 flaws per meter. Thus $a=ln(0.30)$ and $b=ln(0.15/0.30)=ln(0.5)$ for the fitted log rates. For a 30-meter inspection the fitted counts are 9 and 4.5. Expected counts may be fractional.

== A common structure

A *generalized linear model* uses a response distribution from the exponential family. With fixed spread parameters, these models have log mass or log density of the form $y theta-A(theta)+C(y)$ for a suitable parameter $theta$. For a Poisson count take $theta=ln mu$, $A(theta)=e^theta$, and $C(y)=-ln(y!)$.

Connect the conditional mean $mu$ to a linear predictor $eta$ by a link function $g$ with $g(mu)=eta$. The predictor may include an offset.

#plate[
  #table(columns: 3,
    [Response model], [Link $g(mu)$], [Mean from $eta$],
    [Normal time], [$mu$], [$eta$],
    [Binary outcome], [$ln(mu/(1-mu))$], [$1/(1+e^(-eta))$],
    [Poisson count], [$ln mu$], [$e^eta$])
][The link determines how a predictor changes the mean.]

The log link acts on the positive *mean count*. Zero observations are allowed. Taking the logarithm of every observed count would fail at zero. If *all* counts for a method vanish, the likelihood increases as its rate falls toward zero. No finite log rate attains that limit.

Flaws may cluster along rough segments. The variance can then exceed the Poisson mean, a pattern called overdispersion. Check repeated equal-length strips before using Poisson uncertainty estimates.

#practice[
+ For two strips of 5 and 15 meters with counts 3 and 3, compute the shared-rate estimate. Compare with the unweighted average of the two observed rates.
+ Under method B, find the fitted probability of no flaw on ten meters. Use the Poisson mass at zero, $e^(-mu)$.
+ Re-express the two fitted rates per centimeter. Which coefficient of the log-rate model changes?
+ If the length inspected were ignored, what rate comparison would the two equal totals suggest? Identify the information that repairs the comparison.
][
+ The shared estimate is $6/20=0.30$. The separate rates are 0.6 and 0.2, averaging to 0.4 without weights. Weighting by length gives more weight to the longer exposure and returns 0.30.
+ The mean is $10(0.15)=1.5$. The fitted probability of zero is $e^(-1.5) approx 0.223$.
+ Rates become 0.003 and 0.0015 per centimeter. Their ratio remains one half, so $b$ is unchanged. The intercept falls by $ln 100$ as the numerical exposure grows by a factor of 100.
+ Equal counts could suggest equal performance if one assumed equal inspected lengths. Recording each exposure gives the denominator for its count. The second method has half the observed flaws per meter.
]

= Reserve time for a banner order

The workshop has taken on concert banners. Indoor banners use a plain backing and outdoor banners need an extra seal. The scheduler wants a rule using information available at booking time. Would recording the finish as well as the number of banners improve the forecasts enough to use it?

== Agree on the comparison

Call the banner count $x$, the outdoor indicator $z$, and the total minutes $y$. Fit two rules to the eight completed orders. Rule A uses an intercept and $x$ alone. Rule B uses an intercept, $x$, and $z$, with a common count slope. The scheduler will use B provisionally if its mean absolute error on four later orders is at most one minute and below A's. Leave these four out of all fitting.

#plate[
  #image("../art/regression-banners.svg", width: 99%, alt: "Indoor observations span one to four banners and outdoor observations three to six. Outdoor times are higher at the two overlapping sizes.")
][Training orders. Indoor counts 1, 2, 3, 4 took 8, 8, 10, 14 minutes. Outdoor counts 3, 4, 5, 6 took 14, 18, 20, 20 minutes.]

Outdoor orders tend to be larger. Only counts 3 and 4 are observed with both finishes. Think about what supports a comparison of finishes at those counts and what extra assumption a comparison at six would need.

#pagebreak()
== Prepare a check on the calculations

#worked[Center one column][
  There are four zeros and four ones in the outdoor column, so $overline(z)=1/2$ and $S_(z z)=8(1/2)^2=2$. The mean counts for indoor and outdoor are 2.5 and 4.5. The overall mean is 3.5. Each outdoor order contributes $1-1/2=1/2$ to the centered indicator, and each indoor order contributes $-1/2$. Therefore
  $ S_(x z)=4(4.5-3.5)(1/2)+4(2.5-3.5)(-1/2)=4. $
  Use these two sums when solving the centered normal equations. For an independent check on the common count slope, center both $x$ and $y$ separately within each finish and pool their within-finish products.
]

== A time allowance for the next order

The next booking is for four outdoor banners. The scheduler wants to reserve the upper endpoint of a 95% prediction interval from the prespecified rule B, rounded *up* to a whole minute. Treat the order errors as independent and normal with mean zero and common variance around the parallel lines. Identify a reason this model could fail. The 95% coverage is for B across repeated studies with B fixed. Among only those studies where B passes the forecast check, the coverage could differ.

Here is a useful formula for a new count $u$ in finish group $g$. Let $n_g$ and $overline(x)_g$ be the training size and mean count in that group. Let $W$ be the sum over both groups of the squared within-group count deviations. The estimated prediction standard error is
$ s sqrt(1+1/n_g+(u-overline(x)_g)^2/W). $
To justify it, write the fitted mean as $overline(y)_g+b(u-overline(x)_g)$. The group mean time has variance $sigma^2/n_g$. The common slope uses within-group count deviations with zero sum in each group, so it is independent of the group mean under the normal model. Its variance is $sigma^2/W$. The extra 1 allows for variation in the new order itself.

#pagebreak()
== Open the later records

#plate[
  #table(columns: 5,
    [Later order], [I], [II], [III], [IV],
    [Banners], [2], [3], [4], [5],
    [Outdoor], [No], [Yes], [No], [Yes],
    [Minutes], [9], [16], [14], [18])
][Use these orders once to evaluate the two fitted rules. Keep the training coefficients fixed for the scheduling calculation.]

#practice[
+ Find the training mean time and the centered sums $S_(x x)$, $S_(x y)$, and $S_(z y)$. Fit rule A.
+ Solve for rule B. Check its count slope by pooling within-finish centered products. Explain why the slope differs from A's.
+ Compute the training residuals for B and estimate the error variance. Find a 95% confidence interval for the outdoor coefficient, using $S_(z z)-S_(x z)^2/S_(x x)$ as the squared length of the adjusted indicator.
+ Predict the four later times with each rule. Compare their mean absolute errors and root mean squared errors. Apply the agreed criterion. Do rounding only after averaging the errors.
+ For the next four outdoor banners find the point prediction, the estimated prediction standard error, and the 95% interval using rule B. How many whole minutes would the scheduler reserve?
+ Investigate the common slope assumption. Fit separate indoor and outdoor lines and form an interval for the slope difference using a common error variance. How large a difference remains plausible?
+ As a sensitivity check, suppose the four-banner outdoor training time had been 20 minutes instead of 18. Refit rule B using the change in within-group products. What would its new prediction be for four outdoor banners? Keep the original observations for the report.
+ Report your recommendation in everyday language. Include one reason to be cautious about the interval and a plan for checking future performance.
][
+ The training times total 112, giving mean 14. From the eight rows, $sum x_i^2=116$, $sum x_i y_i=444$, and $sum z_i y_i=72$. Subtracting products of means times eight gives $S_(x x)=116-8(3.5)^2=18$, $S_(x y)=444-8(3.5)(14)=52$, and $S_(z y)=72-4(14)=16$. Rule A has slope $52/18=26/9$ and intercept $14-(26/9)(3.5)=35/9$.
+ The equations are $18b+4c=52$ and $4b+2c=16$. Subtract twice the second from the first to get $10b=20$. Thus $b=2$, $c=4$, $a=14-2(3.5)-4(0.5)=5$. Rule B is $5+2x+4z$. Within each finish the count squares sum to 5 after centering and the centered time products sum to 10. The pooled slope is $20/10=2$. Rule A absorbs part of the finish difference because larger orders are more often outdoor.
+ The residuals are $1,-1,-1,1,-1,1,1,-1$. They give $s^2=8/(8-3)=1.6$. The adjusted indicator has squared length $2-16/18=10/9$. Its coefficient standard error is $sqrt(1.6/(10/9))=1.2$. Using five degrees of freedom, the interval is $4 plus.minus 2.571(1.2)$, about $[0.915,7.085]$ minutes for the outdoor difference under the model.
+ A gives $87/9,113/9,139/9,165/9$, with errors $-6/9,31/9,-13/9,-3/9$. Its mean absolute error is $53/36 approx 1.47$ and its root mean squared error is $sqrt(1175/324) approx 1.90$ minutes. B predicts $9,15,13,19$, giving errors $0,1,1,-1$. Its scores are $3/4=0.75$ and $sqrt(3/4) approx 0.87$ minutes. B meets both conditions for provisional use.
+ The prediction is $5+2(4)+4=17$. Here $n_g=4$, $overline(x)_g=4.5$, and $W=10$. The estimated prediction standard error is $sqrt(1.6(1+1/4+0.25/10)) approx 1.428$. With five degrees of freedom the interval is about $17 plus.minus 2.571(1.428)$, or $[13.33,20.67]$ minutes. Reserve 21 minutes.
+ Each slope is $10/5=2$. The corresponding intercepts are $10-2(2.5)=5$ and $18-2(4.5)=9$. The residual sum of squares stays 8, now with $8-4=4$ degrees of freedom. The slope difference has estimated standard error $sqrt(2(1/5+1/5)) approx 0.894$. The 95% interval is $0 plus.minus 2.776(0.894)$, about $[-2.48,2.48]$ minutes per banner. Substantial differences remain plausible despite the equal fitted slopes.
+ The changed row contributes an extra $(4-4.5)(2)=-1$ to the pooled within-group products. The slope becomes $19/10=1.9$. Indoor mean time stays 10 while the outdoor mean rises to 18.5. The intercepts are $10-1.9(2.5)=5.25$ and $18.5-1.9(4.5)=9.95$. Thus the new outdoor prediction is $9.95+1.9(4)=17.55$ minutes. A two-minute change in this record shifts the forecast by 0.55 minutes.
+ “Record the finish. On four later orders, including it reduced our average absolute miss from 1.47 to 0.75 minutes. Allow 21 minutes for four outdoor banners. The range used for this allowance assumes both finishes have the same spread and per-banner rate. We have only four training orders per finish. Collect more orders at matching sizes and check whether a separate outdoor slope improves forecasts on a fresh batch.”
]
