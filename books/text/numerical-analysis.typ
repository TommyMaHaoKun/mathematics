#import "../press.typ": *
#show: course.with("numerical-analysis", 17, 22, [How many digits of a computed answer would you be willing to defend?])
#start[You can differentiate and integrate elementary functions, apply the mean value theorem and solve small linear systems. A calculator will help.][You will construct algorithms for equations, curves and differential models, then measure how rounding, imperfect data and the chosen method affect their answers.]

= Defend the last digit

A calculator returns 1.41421356 for a number whose square should equal 2. Without pressing the square root key again, can you establish that 1.414 is correct to three decimal places? Try squaring two nearby decimals. Decide which two would settle the rounding question.

A printed result represents a small range of possible exact values when it has been rounded. For a positive number to round to 1.414, it must lie between 1.4135 and 1.4145, with the endpoint convention depending on how ties are handled. Here
$ 1.4135^2=1.99798225, quad 1.4145^2=2.00081025. $
Squaring increases on positive numbers. These strict inequalities place $sqrt(2)$ inside the required interval. Only a few digits went into the check.

#plate[
  #image("../art/numerical-analysis-round.svg", width: 91%, alt: "On a number line marked in hundredths, 1.244 lies between 1.24 and the halfway point 1.245. Its nearest mark is 1.24.")
][At a spacing of 0.01, the halfway points lie 0.005 on either side. The sample value rounds to 1.24.]

== Absolute and relative errors

For exact value $x$ and approximation $a$, the absolute error is $abs(a-x)$. It has the units of $x$. When $x!=0$, the relative error is $abs(a-x)/abs(x)$. An error of 0.1 meter matters differently on a one-meter workbench and a kilometer track. Near zero a relative target may be impractical. An absolute tolerance still has a meaning.

#worked[An error bound without the exact answer][
  A positive length is known only to lie between 7.246 and 7.254 meters. Report the midpoint 7.250. The largest possible absolute error is half the width, 0.004 meter. For the relative error, use the smallest possible denominator. This gives an upper bound $0.004/7.246 approx 0.000552029$. Rounding up gives a guaranteed bound of 0.0553 percent.
]

If an error bound itself must be guaranteed, round an upper bound up and a lower bound down. A rounded approximation shown with $approx$ may fall on either side of its exact value.

== Three places error enters

First, input data may already be uncertain. Second, an algorithm may replace an infinite process with finitely many steps, giving *truncation error*. Third, a machine stores and operates on finitely many digits, introducing *roundoff*. Improving one source may leave another in control.

Suppose three successive approximations are the ideal answer $x$, the exact-arithmetic output of a finite algorithm $y$, and the computed output $z$. For fixed data,
$ abs(z-x)<=abs(z-y)+abs(y-x). $
The triangle inequality combines the two error budgets even when their signs are unknown. An additional term can account for input uncertainty.

#practice[
+ A length is rounded to 0.01 meter and recorded as 2.37. Bound its absolute and relative errors, assuming rounding to nearest.
+ Without using a square root key, verify that $sqrt(5)$ rounds to 2.24 to two decimal places.
+ An answer should be within 0.01 of the ideal value. Data uncertainty contributes at most 0.004 and computation at most 0.001. How much truncation error remains affordable if the signs are unknown?
+ A computation of a quantity whose exact value is zero gives $-0.00003$. Which error measure is defined? Why would dividing by the computed answer be a poor replacement for relative error?
][
+ The half spacing is 0.005 meter. The exact length is at least 2.365 meters. Thus the relative error is at most $0.005/2.365$, below 0.00212, or 0.212 percent.
+ The halfway values are 2.235 and 2.245. Their squares are 4.995225 and 5.040025. Since 5 lies strictly between them, its positive root rounds to 2.24.
+ The guaranteed absolute errors add to at most $0.005$ before truncation. Allocate at most $0.01-0.005=0.005$ to truncation. Relying on opposite signs could fail.
+ The absolute error is 0.00003. Relative error divides by the exact magnitude zero and is undefined. Dividing by any nonzero computed answer's magnitude would give one here regardless of how close that approximation is to zero.
]

= Separate the problem from the method

Imagine a machine that rounds every operation to four significant decimal digits, with no limit on exponent size for our examples. In that arithmetic $10000+1$ rounds back to 10000. Subtracting 10000 then gives zero. Adding the same three numbers in the order $(10000-10000)+1$ gives one.

The relative spacing varies little away from zero, but absolute gaps increase with magnitude. For a positive number from 1000 up to just below 10000, the four-digit spacing is one. In the next decade it is ten. Our toy machine illustrates why adding a small quantity to a large accumulator can lose information.

== A sensitive problem

For $y=f(x)$, a small input change $h$ gives $f(x+h)-f(x) approx f'(x)h$. When $x$ and $f(x)$ are nonzero, the ratio of relative output change to relative input change is approximately
$ kappa(x)=abs((x f'(x))/(f(x))). $
This local *condition number* describes sensitivity of the underlying problem. For $f(x)=x^2$ it equals 2. For $f(x)=x-1$ at $x=1.001$ it equals 1001. The second problem may magnify relative uncertainty despite its simple formula.

#plate[
  #image("../art/numerical-analysis-slope.svg", width: 94%, alt: "Two horizontal levels separated by the same small amount meet a steep line at nearby inputs. The corresponding inputs on a shallow line are farther apart.")
][The same change in height produces a larger horizontal shift when the graph is shallow. This affects recovery of an input from a measured output.]

== A poor method for a well-behaved problem

#worked[Rescue a small difference][
  Evaluate $sqrt(1+x)-1$ at $x=0.0001$. In four-digit arithmetic $1.0001$ rounds to $1.000$, whose root is 1. The final subtraction returns zero. Multiply top and bottom by the conjugate in exact algebra first.
  $ sqrt(1+x)-1=x/(sqrt(1+x)+1). $
  The new computation gives $0.0001/2=0.00005$, close to the true value. The denominator adds quantities of the same sign and has no dangerous subtraction.
]

In the original formula, *cancellation* exposed earlier rounding error by subtracting two almost equal quantities. To see why the problem itself is well conditioned for small positive $x$, put $s=sqrt(1+x)$. Since $f'=1/(2s)$ and $x=(s-1)(s+1)$, the condition number simplifies to $(s+1)/(2s)$, near one.

A *backward error* asks how much the input would need to change for a computed output to be exact. A method is backward stable when such a change is small on the scale of the arithmetic and data. A sensitive problem may turn even a small backward error into a large output error. Always state which quantity you measured.

#practice[
+ On the four-digit machine evaluate $(10000+3)-10000$ and $(10000-10000)+3$. Explain the difference.
+ Compute the relative condition number of $sqrt(x)$ at any positive $x$. Interpret a small one-percent input error.
+ Rewrite $sqrt(x+1)-sqrt(x)$ for large positive $x$ to avoid cancellation. Estimate its size at $x=10^8$.
+ A method returns $a=3.01$ for $sqrt(9)$. Calculate the absolute forward error and the absolute change to the input that makes this answer exact.
][
+ In the first order 10003 rounds to 10000, leaving zero after subtraction. The second order subtracts first and returns 3 exactly. The first addition lost the small contribution.
+ Substitute $f'(x)=1/(2sqrt(x))$ into the formula to get $1/2$. A small one-percent change in the input produces approximately half a percent change in the root.
+ Multiplication by the conjugate gives $1/(sqrt(x+1)+sqrt(x))$. Each root is close to 10000, so the answer is near $1/20000=0.00005$. This rearrangement retains the small result.
+ The forward error is $abs(3.01-3)=0.01$. The input would have to be $3.01^2=9.0601$. Thus the absolute backward error is 0.0601 in the input's units.
]

= A root inside a shrinking interval

Suppose $f$ is continuous on $[a,b]$ and its endpoint values have opposite signs. The intermediate value theorem guarantees at least one solution of $f(x)=0$ between them. A method can protect that guarantee while reducing uncertainty at a predictable rate.

Compute the midpoint $m=a+(b-a)/2$. If $f(m)=0$, stop. Otherwise keep the half whose endpoints have opposite signs. Store the endpoint values so each update needs only one new evaluation. The same argument now applies to the shorter interval. This is *bisection*.

#plate[
  #image("../art/numerical-analysis-bisect.svg", width: 94%, alt: "Five horizontal intervals shrink around the square root of two. The initial interval is from 1 to 2. Each retained half still contains the marked root.")
][At each row the rust point is the current midpoint. The root of the square-minus-two function stays inside every retained interval.]

#worked[Track the invariant][
  Take $f(x)=x^2-2$ on $[1,2]$. The endpoint signs are negative and positive. Evaluate 1.5 to get 0.25, so keep $[1,1.5]$. At 1.25 the value is $-0.4375$, so keep $[1.25,1.5]$. The next midpoints 1.375 and 1.4375 have negative and positive signs respectively. After four updates the interval is $[1.375,1.4375]$.

  The new midpoint 1.40625 is at most 0.03125 from the enclosed root, even without evaluating it. The maintained property that each interval contains a root is an *invariant*.
]

== Count updates before starting

Starting with width $L$, after $n$ halvings the width is $L/2^n$. The returned midpoint has error at most $L/2^(n+1)$. To reach an absolute tolerance $epsilon$, double the allowable full width $2epsilon$ repeatedly until it reaches $L$. The number of doublings gives the required number of halvings. For $L=1$ and $epsilon=0.001$, eight halvings leave a half-width $1/512$, too large. Nine give $1/1024<0.001$.

== When a sign can mislead

The function $1/x$ has opposite signs at $-1$ and 1 yet never vanishes. The discontinuity breaks the argument. Conversely $(x-1)^2$ touches zero without changing sign. A failed sign test leaves the question open.

In finite precision the computed midpoint may equal an endpoint. Stop and report the remaining interval if that happens. The computation can also lose a reliable sign through cancellation. If a function evaluation has known error at most $eta$ and its computed magnitude is at most $eta$, refine that evaluation before discarding either half. Exact mathematical bracketing depends on correct signs.

#practice[
+ Perform three bisection updates for $x^3-3$ on $[1,2]$. Report the retained interval, the next midpoint and its absolute error bound.
+ A starting width is 12. How many halvings guarantee midpoint error at most $0.01$?
+ A program stops at $abs(f(m))<10^(-6)$. For $f(x)=10^(-9)(x-100)$, test this rule at zero. Why is the residual small?
+ Suppose $f$ is differentiable between $m$ and a root $r$, continuous on the closed interval, and $abs(f')>=c>0$ there. Prove $abs(m-r)<=abs(f(m))/c$.
][
+ At 1.5 the cube exceeds 3. At 1.25 and 1.375 the cubes are below 3. The interval becomes $[1.375,1.5]$, so the midpoint is 1.4375 with error at most 0.0625.
+ Require $12/2^(n+1)<=0.01$, or $2^n>=600$. Since $2^9=512$ and $2^10=1024$, ten updates suffice.
+ At zero the residual magnitude is $10^(-7)$, which passes. The actual root is 100 units away. The scale factor makes the slope tiny, so large horizontal errors can produce tiny residuals.
+ For $m!=r$ the mean value theorem gives $f(m)-f(r)=f'(xi)(m-r)$ at an intermediate point $xi$. Take absolute values and use $f(r)=0$ and the lower derivative bound. At $m=r$ both sides are zero.
]

= Turn an equation into an iteration

To solve $x=1$, consider the extravagant instruction “replace your guess by its average with one.” Starting from zero it gives $0,1/2,3/4,7/8,...$. The distance to the answer halves. Another rule, $x -> 2x-1$, has the same fixed point but doubles the distance. Rearranging an equation can change convergence completely.

A *fixed point* of $g$ satisfies $r=g(r)$. A fixed-point iteration takes $x_(n+1)=g(x_n)$. On a graph, travel vertically from the current input to the graph, then horizontally to the diagonal $y=x$. At the diagonal the new height becomes the next input.

#plate[
  #image("../art/numerical-analysis-iteration.svg", width: 89%, alt: "A staircase alternates between the line y equals one half of one plus x and the diagonal y equals x. The steps get shorter near their intersection at (1, 1).")
][Successive vertical and horizontal moves approach the intersection. The diagonal is an input-copying device.]

== A proof that also supplies a stopping rule

Suppose $g$ sends a closed interval $I$ into itself. Assume a number $0<=q<1$ satisfies
$ abs(g(x)-g(y))<=q abs(x-y) $
for all $x,y$ in $I$. Such a map is a *contraction*. A derivative bound $abs(g')<=q$ suffices by the mean value theorem, assuming continuity at endpoints.

Each new step has magnitude at most $q$ times the previous one. From a current point $x_n$, all future travel has length at most
$ abs(x_(n+1)-x_n)(1+q+q^2+...)=abs(x_(n+1)-x_n)/(1-q). $
#pagebreak()
The first step in this sum tends to zero as $n$ grows. Thus terms far enough along are arbitrarily close to one another. Completeness of the real numbers gives a limit, and the interval is closed so the limit lies in it. The contraction inequality implies continuity, so passing to the limit in the update gives a fixed point. Two distinct fixed points would have to lie at most $q$ times their own separation apart, which is impossible.

#worked[A square root inside a square root][
  Solve $x=sqrt(2+x)$ starting in $[1,2]$. The outputs lie between $sqrt(3)$ and 2, hence remain inside. The derivative $1/(2sqrt(2+x))$ is below 0.3 throughout, so use $q=0.3$. From 1 the next values are about 1.73205 and 1.93185. The latest step is about 0.19980. The error of the *newest* value is bounded by the remaining tail, at most $(0.3 times 0.19981)/0.7<0.086$ using an upward step estimate. The exact fixed point is 2, which checks the claim.
]

A small step by itself gives weak evidence when $q$ is nearly one. The geometric sum tells you how much unseen travel that step could still imply.

#practice[
+ Start at zero with $g(x)=1-0.5x$. Calculate four steps. Find the fixed point and describe the signs of the errors.
+ A contraction has $q=0.8$ and the most recent step has magnitude 0.002. Bound the error of the newest value.
+ Show that $g(x)=(x+6)/4$ maps $[0,3]$ into itself and identify a contraction factor. Starting from zero, how many steps guarantee error below 0.01 using the exact fixed point?
+ What goes wrong with using $g(x)=1+x/2$ on $[0,1]$ in the proof above? Propose a suitable larger interval.
][
+ The sequence after zero is $1,0.5,0.75,0.625$. Solve $1.5r=1$ for $r=2/3$. Subtracting the fixed equation multiplies each error by $-0.5$, reversing its sign.
+ The unseen tail begins with a step at most $0.8(0.002)$. The total is at most $(0.8 times 0.002)/(1-0.8)=0.008$.
+ The endpoint outputs are 1.5 and 2.25 and the map increases, so it stays inside. Its slope gives $q=1/4$. The fixed point is 2. Starting error 2 becomes $2/4^n$. Three steps give $0.03125$ and four give $0.0078125$, so four suffice.
+ The slope bound works but $g(1)=1.5$ leaves the interval. On $[0,2]$ the output lies in $[1,2]$, containing the fixed point 2, so the argument applies there.
]

= A tangent aims at a root

Near a trial input $x$, replace a smooth curve by its tangent. The tangent at $x$ has value $f(x)+f'(x)s$ after a step $s$. Solve this linear equation for the step that makes it vanish. Provided the slope is nonzero, *Newton's method* updates by
$ x_"new"=x-f(x)/(f'(x)). $

#plate[
  #image("../art/numerical-analysis-newton.svg", width: 94%, alt: "The tangent drawn at the starting point crosses the horizontal axis between the start and the root. Its intercept supplies the next estimate.")
][The orange line crosses the axis near the root of the curved graph. The next tangent will use this new input.]

#worked[Why square roots gain digits rapidly][
  For $f(x)=x^2-a$ with $a>0$ and $x>0$, simplify the update to $x_"new"=(x+a/x)/2$. Let $r=sqrt(a)$. The exact error obeys
  $ x_"new"-r=(x^2-2r x+r^2)/(2x)=(x-r)^2/(2x). $
  After the first step every guess is at least $r$. For $a=2$ starting at 2, the next guesses are $3/2$, $17/12$ and $577/408$. The third is about 1.41421569. Once the error is small, squaring it while dividing by a number near $2r$ roughly doubles the number of accurate digits.
]

#pagebreak()
== Look for the assumptions in the proof

Suppose $f$ has a continuous second derivative near a root $r$. Taylor's theorem, expanding at $x$, gives
$ 0=f(x)+f'(x)(r-x)+1/2 f''(xi)(r-x)^2 $
for an intermediate $xi$. Rearranging gives
$ abs(x_"new"-r)<=M/(2m) abs(x-r)^2 $
if $abs(f'')<=M$ and $abs(f')>=m>0$ throughout that neighborhood. Choose an initial error small enough that the right side shrinks and remains inside the neighborhood. This is *local quadratic convergence*. At a repeated root, the derivative can vanish and the argument breaks.

== Keep an escape route

Take $f(x)=x^3-2x+2$. From zero Newton jumps to 1, then back to zero. The cycle persists in exact arithmetic. Yet $[-2,-1]$ brackets a root. A useful hybrid maintains a sign-changing interval. Try Newton from a current point. If the slope is unreliable or the proposal lies outside the middle half of the interval, use the midpoint instead. Stop at an exact root. Otherwise keep the sign-changing part. Every accepted split leaves at most three quarters of the old width. The rule trades some speed for predictable progress.

#practice[
+ Carry out two Newton updates for $sqrt(5)$ starting at 2, keeping exact fractions. Bound the final error using the identity for the square root.
+ For $f(x)=(x-3)^2$, derive the update away from 3. What factor multiplies the error?
+ Verify both steps of the stated zero-to-one cycle and the sign change on $[-2,-1]$.
+ A hybrid holds $[1,5]$. The Newton proposal is 4.8. Under the middle-half rule, what input is used? If the only accepted steps are midpoint steps, how many updates ensure interval width at most $1/32$?
][
+ The first guess is $(2+5/2)/2=9/4$. The second is $(9/4+20/9)/2=161/72$. Since $2.23<sqrt(5)<2.24$ by squaring, the first error is less than 0.02. The second is below $0.02^2/(2 times 2.25)<0.000089$.
+ Cancel one factor to get $x_"new"=x-(x-3)/2=(x+3)/2$. Subtracting 3 shows that the error halves. This repeated root gives linear convergence despite a smooth function.
+ At zero the value is 2 and slope $-2$, so the update gives 1. At 1 the value and slope both equal 1, returning zero. At $-2$ the function equals $-2$ and at $-1$ it equals 3, so continuity ensures a root between them.
+ The middle half is $[2,4]$, so the proposal is rejected and the midpoint 3 is used. Starting width 4 halves to $4/2^n$. Requiring $4/2^n<=1/32$ gives $n>=7$.
]

= Linear equations on a finite machine

A pair of equations may be mathematically easy yet awkward to solve in short arithmetic. Consider
$ 0.0001x+y=1, quad x+y=2. $
The exact answer is close to $(1,1)$. Use three significant digits, rounding after each elementary operation. The small first coefficient invites a large multiplier if we eliminate $x$ in the stated order.

#worked[The cost of a tiny pivot][
  Subtract 10000 times the first equation from the second. The new coefficient of $y$ is $1-10000=-9999$, which rounds to $-1.00 times 10^4$. The new right side is $2-10000=-9998$, rounding to the same number. We obtain $y=1.00$. The first equation then gives $x=(1-1)/0.0001=0$.

  Now swap the rows and use $x+y=2$ first. Elimination with multiplier 0.0001 gives the second row $(1-0.0001)y=1-0.0002$. Both sides' numerical factors round to one. Back substitution into the new first row gives $x=2-1=1$. The same rounded $y$ now produces a much better $x$.
]

== Make elimination systematic

The *pivot* is the coefficient used as the divisor to eliminate a variable below its row. In *partial pivoting* find the largest magnitude in the current column among rows still available. Move its row into the pivot position, including the right side. Each multiplier then has magnitude at most one. Subtract the corresponding multiple of the pivot row from each lower row. Continue one column to the right and one row down. These operations preserve the solutions in exact arithmetic.

When all entries below and including a needed pivot are zero, no unique solution exists for that square system. Inspect the remaining equations for inconsistency or free variables. Otherwise back substitution starts with the last equation, which has one unknown left. Pivoting helps control arithmetic growth but cannot repair sensitivity already present in the equations.

#plate[
  #image("../art/numerical-analysis-linear.svg", width: 94%, alt: "One line moves slightly in each of two pairs. The intersection moves a short distance in the wide crossing and a long distance in the nearly parallel crossing.")
][Moving one line by a similar amount changes the intersection much more when the directions nearly agree.]

== A small residual and a large error

For a system $A x=b$ and candidate $z$, the residual is $r=b-A z$. It satisfies $A(x-z)=r$. Take the equations $x+y=2$ and $x+1.001 y=2.001$. The exact solution is $(1,1)$. The candidate $(2,0)$ gives residual $(0,0.001)$ despite errors of one in both coordinates. Subtraction of the equations shows why. An input change of 0.001 in the second right side changes the inferred $y$ by one.

Recompute residuals using the original equations, preferably with extra precision. A large residual can reject a candidate immediately. A small residual needs a sensitivity estimate to establish accuracy of the solution.

#practice[
+ Solve $2x+y=5$, $4x-2y=2$ using partial pivoting. Record the row swap, multiplier and last equation.
+ For the opening equations compute the exact solution and residuals of the two rounded proposals. Which proposal fits both equations closely?
+ Change 2.001 in the final example to 2.002. Solve again and quantify the movement.
+ Suppose $A$ is invertible, $A x=b$ and $r=b-A z$. If you can solve $A d=r$ exactly, prove that adding $d$ to $z$ repairs the solution. Why might one try this with a residual evaluated at higher precision?
][
+ Put $4x-2y=2$ first. Subtract half that row from $2x+y=5$, giving $2y=4$. Thus $y=2$ and $x=(2+4)/4=3/2$. Both equations check.
+ Subtraction gives $0.9999x=1$, so $x=10000/9999$ and $y=9998/9999$. At $(0,1)$ the residual is $(0,1)$. At $(1,1)$ it is $(-0.0001,0)$, much smaller in magnitude.
+ Subtract the first equation to get $0.001y=0.002$, hence $y=2$ and $x=0$. A 0.001 data change produced changes $(-1,1)$ of Euclidean length $sqrt(2)$.
+ Multiplication gives $A(z+d)=A z+r=b$. Invertibility gives uniqueness. The subtraction forming $r$ can lose digits when $A z$ nearly matches $b$, so extra precision can preserve useful information for the correction.
]

= Construct a curve through samples

Measurements at inputs 0, 1 and 3 have values 1, 3 and 3. Estimate the missing value at 2. Connecting neighboring samples by straight segments gives 3. A smooth polynomial through the same points arches above 3 between the last two. We need to understand what each method assumes.

#plate[
  #image("../art/numerical-analysis-curve.svg", width: 93%, alt: "Straight joins and a quadratic both pass through (0, 1), (1, 3) and (3, 3). Between the last two observations the straight join is level and the quadratic arches above it.")
][Both curves reproduce the three observations. Their difference between samples is a modeling choice.]

For an input $x$ between $a$ and $b$ set $t=(x-a)/(b-a)$. Linear interpolation gives $(1-t)f(a)+t f(b)$. The weights sum to one and are nonnegative. Thus the estimate stays between the measured values. If each value has an error at most $delta$, the contribution to the interpolated error is at most $(1-t)delta+t delta=delta$. Extrapolation loses this property.

== Build the polynomial one term at a time

#worked[Preserve old nodes when adding a new one][
  Begin with the line $1+2x$ through the first two samples. Add a multiple of $x(x-1)$ so both old values stay fixed. To match the final sample require $1+6+6c=3$, hence $c=-2/3$. Our quadratic is
  $ p(x)=1+2x-2/3 x(x-1). $
  At $x=2$ this gives $5-4/3=11/3$. A fourth sample could be incorporated by adding a multiple of $x(x-1)(x-3)$. Each old node remains a zero of the correction.
]

#pagebreak()
This construction extends to any distinct inputs. If two degree-at-most-$n$ polynomials match at $n+1$ distinct inputs, their difference has those $n+1$ zeros. A nonzero polynomial of degree at most $n$ cannot have so many roots. Thus the interpolant is unique among polynomials of this degree.

== Bound the error of a short segment

Suppose $f$ is twice continuously differentiable and $abs(f'')<=M$ on $[a,b]$. For fixed interior $x$, expand the endpoint values about $x$ to first order with second derivative remainders. In their weighted sum the linear terms cancel. The absolute error is at most
$ M/2 ((1-t)(x-a)^2+t(b-x)^2). $
Substitution simplifies this to $M(x-a)(b-x)/2$, bounded by $M(b-a)^2/8$. Endpoints have zero interpolation error. Halving the largest segment therefore quarters this bound for smooth data.

Matching every measured point can also match noise. A high-degree interpolant is a stronger assumption about behavior between samples. For tabulated values with modest accuracy, short straight segments often give useful local control. If you expect a smooth global trend obscured by noise, fitting a low-degree curve with residuals can be more informative.

#practice[
+ Interpolate linearly at $x=2.5$ from $f(2)=7$ and $f(4)=11$. What bound on data error follows if each observation is within 0.2 of its true value?
+ Add the point $(2,4)$ to the opening polynomial by the correction method. Find the correction coefficient.
+ For $f(x)=x^2$ on $[0,2]$, find the interpolation error at the midpoint and compare with the derivative bound.
+ Using the same endpoint uncertainties as the first question, extrapolate to $x=6$. How large can the contribution from the two data errors be?
][
+ The weight on 11 is $(2.5-2)/(4-2)=1/4$. The result is $0.75(7)+0.25(11)=8$. Convex weights bound the contribution of the data errors by 0.2. Unknown curvature may add interpolation error.
+ The old value at 2 is $11/3$, so the correction must add $1/3$. The product $2(2-1)(2-3)=-2$ gives coefficient $-1/6$.
+ The line through $(0,0)$ and $(2,4)$ gives 2 at the midpoint, while the square is 1. The absolute error is 1. With $M=2$ the bound $(2 times 2^2)/8=1$ is attained.
+ At 6 the weights are $-1$ and 2, giving $-7+22=15$. In the least favorable signs the data errors contribute $0.2+2(0.2)=0.6$. Oppositely signed endpoint errors attain it.
]

= Differentiate sampled values

A position sensor reports measurements at equally spaced times. To estimate velocity near a time $x$, could we divide the next position change by the next time step? That *forward difference* is
$ D_h^+ f(x)=(f(x+h)-f(x))/h. $
It uses only two values. A *centered difference* reaches equally far in both directions.
$ D_h f(x)=(f(x+h)-f(x-h))/(2h). $

#plate[
  #image("../art/numerical-analysis-slope-approx.svg", width: 94%, alt: "Samples one step on either side of x lie on a secant to a parabola. The tangent at x is parallel to this secant.")
][On a parabola the chord joining symmetric samples is exactly parallel to the tangent at the center.]

== Use Taylor's theorem as an error tool

For sufficiently smooth $f$, Taylor's theorem gives, with an intermediate point $xi$,
$ f(x+h)=f(x)+h f'(x)+h^2/2 f''(xi). $
If $abs(f'')<=M_2$, subtract and divide to bound the forward error by $M_2 h/2$ for $h>0$. An error bounded by a constant times $h$ for small $h$ is written $O(h)$.

For the centered rule expand through the quadratic terms at $x$, with remainders bounded by $M_3 h^3/6$ when $abs(f''')<=M_3$. Subtracting cancels both the constant and the matching quadratic term. The two remaining errors total at most $2M_3 h^3/6$. Divide by $2h$ to obtain $M_3 h^2/6$. This $O(h^2)$ accuracy explains why halving the step can reduce the dominant error about fourfold.

#worked[Test a cubic][
  For $f(x)=x^3$ at $x=2$, expand $(2+h)^3=8+12h+6h^2+h^3$. The forward formula gives $12+6h+h^2$. Subtract the corresponding expression at $2-h$ and divide by $2h$ to get the centered value $12+h^2$. The true derivative is 12. At $h=0.1$, the errors are 0.61 and 0.01. The bound from $M_3=6$ is exact here.
]

== A smaller step can hurt

Suppose each sample value has absolute error at most $delta$. In the centered numerator, opposite sign errors can add to $2delta$. Division contributes up to $delta/h$ to the derivative error. Combining this with the smoothness bound gives
$ E(h)=M_3 h^2/6+delta/h. $
For positive $M_3$ and $delta$, differentiation gives a minimum at $h=(3delta/M_3)^(1/3)$, provided that step stays in the region where the bound holds. The balance changes for a different sensor, a different function or a one-sided boundary.

#practice[
+ Use $f(1.9)=6.859$, $f(2)=8$ and $f(2.1)=9.261$ to estimate both derivatives. Check the cubic calculation.
+ For $f(x)=sin x$ in radians, bound the centered error at zero with $h=0.01$ if all values are exact.
+ Suppose $delta=10^(-6)$ and $M_3=3$. Find the recommended step from the bound. Evaluate both error terms at that step.
+ Derive a centered approximation to $f''(x)$ using samples at $x-h,x,x+h$. Show that errors bounded by $delta$ in each sample can contribute up to $4delta/h^2$.
][
+ The forward quotient is $(9.261-8)/0.1=12.61$. The centered quotient is $(9.261-6.859)/0.2=12.01$. These reproduce the two expansions.
+ The third derivative is $-cos x$ of magnitude at most one. The bound is $0.01^2/6=1/60000$, below 0.00001667.
+ The cube of the minimizing step is $(3 times 10^(-6))/3=10^(-6)$, giving $h=0.01$. The two terms are $(3 times 0.01^2)/6=0.00005$ and $10^(-6)/0.01=0.0001$, totaling 0.00015.
+ Add the Taylor expansions about $x$. The linear terms cancel and the two quadratic terms give $h^2f''(x)$. Subtract $2f(x)$ and divide by $h^2$ to get $(f(x-h)-2f(x)+f(x+h))/h^2$. The magnitudes of the three numerator coefficients sum to four, giving the stated bound with opposite errors at center and ends.
]

= Turn samples into areas

A meter gives a rate $f(x)$ over an interval $[a,b]$. The accumulated amount is the integral. When the rate is known at only a few positions, we have to decide what to draw between them. Two useful choices are midpoint rectangles and straight joins between endpoint readings.

Divide the interval into $n$ equal panels of width $h=(b-a)/n$. Let $x_i=a+i h$ and $m_i=(x_i+x_(i+1))/2$. On panel $i$ the midpoint contribution is $h f(m_i)$. The area under a straight join is the trapezoid $h(f(x_i)+f(x_(i+1)))/2$.

#plate[
  #image("../art/numerical-analysis-area.svg", width: 94%, alt: "Equal-width panels under a convex graph use a horizontal top at each midpoint on the left and a sloping line joining each pair of endpoints on the right.")
][For the convex curve shown, midpoint rectangles underestimate the total. Trapezoids overestimate it.]

== Share the internal nodes

Every internal endpoint belongs to two trapezoids, so its half weights add to one. Only the first and last get half weight overall.
$ T_n=h(f(a)/2+sum_(i=1)^(n-1) f(x_i)+f(b)/2). $
This *composite trapezoid rule* needs just $n+1$ distinct values. Doubling $n$ reuses all of them.

#worked[Integrate a square][
  For $f(x)=x^2$ on $[0,1]$ and two panels the trapezoid estimate is
  $ T_2=1/2 (0+1/4+1/2)=3/8. $
  The midpoint estimate is $M_2=(1/16+9/16)/2=5/16$, using the squares of one quarter and three quarters. The integral is $1/3$. The errors are $+1/24$ and $-1/48$, with opposite signs. The trapezoid error has twice the magnitude here.
]

== Derive a usable bound

Suppose $abs(f'')<=K$ with continuous second derivative. On one panel, linear interpolation has error at most $K s(h-s)/2$ at distance $s$ from its left edge. Integrate this bound from zero to $h$ to obtain $K h^3/12$. Over $n$ panels, adding absolute errors gives
$ abs(T_n-I)<=K(b-a)h^2/12. $
For midpoint rectangles, expand about the center. The linear term integrates to zero on the symmetric panel. Integrating the remaining bound $K s^2/2$ from $-h/2$ to $h/2$ gives $K h^3/24$. The composite midpoint error is therefore at most $K(b-a)h^2/24$.

These bounds need a uniform curvature limit. A sharp corner or a narrow feature between samples deserves attention before trusting a small change between two approximations. Splitting at a known corner often restores smoothness on the two subintervals.

#practice[
+ Compute $T_4$ for $x^2$ on $[0,1]$. Compare its error with the two-panel error.
+ On $[0,1]$, $f(x)=1/(1+x)$ has $abs(f'')<=2$. Find the smallest panel count the trapezoid bound certifies for error at most $0.0001$.
+ A constant measurement bias of $+0.005$ affects every reading on $[0,8]$. How much extra area does it add to either composite rule?
+ Give a continuous nonnegative function on $[0,1]$ whose trapezoid approximations with one and two panels both vanish but whose integral is positive. Explain the missed feature.
][
+ The four-panel values are $0,1/16,1/4,9/16,1$. With the endpoint half weights, $T_4=11/32$. Its excess over $1/3$ is $1/96$, one quarter of $1/24$.
+ Require $2/(12n^2)<=0.0001$, so $n^2>=1666.66...$. Since $40^2=1600$ and $41^2=1681$, choose 41 panels.
+ Both rules integrate constants exactly. The extra area is $8(0.005)=0.04$. More panels preserve the same bias.
+ Take $f(x)=sin^2(2pi x)$. It vanishes at 0, $1/2$ and 1. Both rules sample only zeros, while the curve reaches one at $1/4$ and $3/4$. Its integral is $1/2$ by the double-angle identity.
]

= Cancel the leading error

The midpoint and trapezoid errors for a square have opposite signs in the ratio one to two. Try combining one trapezoid estimate with two copies of the midpoint estimate and dividing by three. Will that work beyond this one example?

For a single panel $[a,b]$ with midpoint $m$, the weighted estimate is *Simpson's rule*.
$ S=(b-a)/6 (f(a)+4f(m)+f(b)). $
The coefficients sum to the panel width once scaled, as required to integrate a constant exactly.

#plate[
  #image("../art/numerical-analysis-simpson.svg", width: 89%, alt: "A quadratic passes through readings at the two endpoints a and b and the midpoint m. The displayed weights from left to right are one, four and one.")
][A quadratic through the three samples gives the Simpson area. The labels show the relative weights.]

== Why a cubic also works

Translate the midpoint to zero and use endpoints $-h$ and $h$. The odd powers $x$ and $x^3$ integrate to zero by symmetry, and the rule gives zero because the endpoint weights match. For the constant 1 the result is $2h$. For $x^2$ the rule gives $2h(2h^2)/6=2h^3/3$, also exact. Both integration and the weighted sum respect addition and scalar multiplication, so the result holds for every polynomial of degree at most three, even after translating back.

#pagebreak()
#worked[Spend five readings][
  For $f(x)=x^4$ on $[0,1]$, a single Simpson panel gives $(0+4/16+1)/6=5/24$. Split at $1/2$ and apply the rule to each half. The central endpoint is counted twice, giving
  $ S_"fine"=1/12 (0+4/256+2/16+4(81/256)+1). $
  This equals $77/384 approx 0.200521$. The exact value is $1/5$. Refinement reduced the error from $1/120$ to $1/1920$, a factor of 16.
]

== Estimate an error by refinement

If an approximation behaves as $A(h)=I+C h^p$ up to terms of higher order, then the finer result has approximately $1/2^p$ of the coarse error. Subtract to eliminate the unknown exact answer. The signed correction to add to the finer result is approximately
$ (A(h/2)-A(h))/(2^p-1). $
For a composite Simpson rule on a sufficiently smooth curve the expected order is four. To see the scale, expand about each panel midpoint through the cubic. The rule integrates that polynomial exactly. A bounded fourth derivative leaves pointwise error of order $h^4$, multiplied by a width of order $h$ in each panel. Adding across a fixed interval restores order four.

That argument gives an order bound. The correction estimate also assumes that one leading term dominates. Check a third mesh to see whether successive differences fall by about the expected factor. A flat sequence from repeatedly missing a narrow peak can defeat this test.

#practice[
+ Apply one Simpson panel to $x^3+2x+1$ on $[0,2]$ and check with an antiderivative.
+ Use $p=4$ to correct the finer estimate in the fourth-power example. Does the correction recover $1/5$?
+ A calculation yields 2.08, 2.02 and 2.005 as the step halves twice. Estimate the order and extrapolated answer.
+ A composite trapezoid rule uses endpoints and internal equally spaced points. Show $T_(2n)=(T_n+M_n)/2$. Derive the Simpson combination in terms of $T_n,T_(2n)$ only.
][
+ Values at 0, 1 and 2 are 1, 4 and 13. The rule gives $(2(1+16+13))/6=10$. Integrating $x^3+2x+1$ gives $x^4/4+x^2+x$, also 10 between those limits.
+ The fine minus coarse difference is $77/384-5/24=-3/384$. Divide by 15 to get $-1/1920$. Adding it to the fine estimate gives $1/5$ exactly. Here the fourth-power error scales exactly.
+ Successive changes have magnitudes 0.06 and 0.015. Their ratio of four suggests $p=2$. Add $(2.005-2.02)/3=-0.005$ to the finest estimate, obtaining approximately 2.
+ On each old panel, the two new trapezoids give half the old trapezoid plus half the old midpoint estimate. Summing proves the relation. Solve for $M_n=2T_(2n)-T_n$ and substitute into $(T_n+2M_n)/3$ to obtain $(4T_(2n)-T_n)/3$.
]

= Advance an initial value

A differential equation gives a rule for the slope at each time and state. Suppose $y'=f(t,y)$ and $y(0)=y_0$. At the start you know a point and a slope. Over a short duration $h$, the tangent suggests the change $h f(0,y_0)$. Then recompute the slope at the point you actually reached.

The *forward Euler method* uses $t_j=j h$ and
$ y_(j+1)=y_j+h f(t_j,y_j). $
The right side uses only known quantities. This is an *explicit* method.

#plate[
  #image("../art/numerical-analysis-euler.svg", width: 90%, alt: "Starting at height one, forward Euler takes four steps of one quarter. The piecewise linear path stays below the exponential curve, with the widest gap at time one.")
][For growth at a rate equal to the current value, the left-end slopes miss the upward curve. The discrepancy accumulates.]

#worked[Track growth for one unit of time][
  Take $y'=y$ and $y(0)=1$. The exact solution is $e^t$, so we can check a method against it. Euler gives $y_(j+1)=(1+h)y_j$. To reach $t=1$ with four steps, use $h=1/4$ and multiply by 1.25 four times. The output is $2.44140625$ compared with $e approx 2.71828$. Ten steps give $(1.1)^10 approx 2.59374$. The exact answer grows within each step, while our slope stays at its opening value.
]

#pagebreak()
== One-step error and accumulated error

If the exact solution has $abs(y'')<=M$, Taylor's theorem bounds the error of one Euler step starting from the true state by $M h^2/2$. Real steps also inherit earlier errors. Suppose changing the state by an amount $d$ changes the slope by at most $L abs(d)$ throughout the relevant region. Write $E_j=abs(y(t_j)-y_j)$. Then
$ E_(j+1)<=(1+h L)E_j+M h^2/2. $
The first term bounds propagation of old error. The second accounts for the new tangent approximation.

Starting with exact data, repeat the inequality for $n$ steps. The error bound is $M h^2/2$ times a geometric sum with ratio $1+h L$. For $L>0$ and $T=n h$, this gives
$ E_n<=M h/(2L) ((1+h L)^n-1)<=M h/(2L) (e^(L T)-1), $
using $1+u<=e^u$. For $L=0$ the sum is simply $n$. In both cases, for fixed $T$ the accumulated error is $O(h)$. Counting $O(h^2)$ as the final accuracy would overlook the growing number of steps.

== A second slope

The explicit midpoint method takes a half step with the old slope, evaluates $f$ at that predicted midpoint and uses the new slope for a full step from the original state. For $y'=y$ this produces the multiplier $1+h+h^2/2$, matching the exponential expansion through the quadratic term. Two slope evaluations can give much more accuracy, though a fair comparison counts the extra work.

#practice[
+ For $y'=t+y$ starting at $y(0)=1$, take two Euler steps with $h=0.1$. Show both slope evaluations.
+ Use one explicit midpoint step of width 0.2 for the same problem. Compare with the Euler result and with the exact value from $y(t)=2e^t-t-1$.
+ For $y'=2t$ and $y(0)=0$ use equal Euler steps to reach 1. Derive the exact final error in terms of the number of steps.
+ With $M=3,L=1,T=1$, give a sufficient $h$ for the global bound to be below 0.01. Try an integer number of equal steps.
][
+ At $(0,1)$ the slope is 1, giving $y_1=1.1$. At $(0.1,1.1)$ the slope is 1.2, giving $y_2=1.1+0.12=1.22$.
+ The midpoint guess is $(0.1,1.1)$ with slope 1.2. The full update gives $1+0.2(1.2)=1.24$. The exact result is about 1.24281, so here the midpoint error is about 0.00281 versus 0.02281 for Euler.
+ With $h=1/n$, the sum is $2h^2 sum_(j=0)^(n-1) j=h^2n(n-1)=1-1/n$. The exact value is 1 by integration. The absolute error is $1/n=h$.
+ Require $3h(e-1)/2<0.01$. Taking $h=1/260$ gives a bound about 0.00992. This is a sufficient choice under the assumptions. The actual error could be smaller.
]

= Stability in a decaying system

A model predicts decay $y'=-a y$ for a constant $a>0$. With $y(0)=1$ the exact solution is $e^(-a t)$, positive and decreasing. Can a computer using a familiar method produce oscillations or even growth?

Forward Euler gives $y_(j+1)=(1-a h)y_j$. To have the computed values approach zero for fixed $h$ and growing step count, require $abs(1-a h)<1$. This means $0<a h<2$. For monotone nonnegative decay we require the stronger $0<a h<=1$. At $a h=1$ the result jumps to zero in one step. A stable simulation can still have large error.

#plate[
  #image("../art/numerical-analysis-response.svg", width: 93%, alt: "Both methods start at one. Forward Euler moves to minus one half, then one quarter, alternating as it decays. Backward Euler remains positive, multiplying by two fifths at each step.")
][With $a h=1.5$, the two formulas use multipliers of $-1/2$ and $2/5$.]

== Use a future slope

An *implicit* method includes the unknown new state in the update. Backward Euler uses the slope at the end,
$ y_(j+1)=y_j+h f(t_(j+1),y_(j+1)). $
For the decay problem, collect terms involving the new state to find $y_(j+1)=y_j/(1+a h)$. The multiplier lies between zero and one for every positive $h$. Small perturbations in the old state shrink as well. This property can justify the cost of an implicit solve.

#pagebreak()
#worked[One slow and one fast component][
  Take $u'=-u$ and $v'=-100v$, each starting at 1. At $h=0.05$ the slow forward multiplier is 0.95. The fast one is $1-5=-4$. After four steps the computed fast value is 256. Its exact value at $t=0.2$ is $e^(-20)$, about two billionths. Backward Euler gives $1/6^4 approx 0.000772$. It damps the fast component, although it still misses its tiny exact magnitude by a large relative factor.
]

A system can contain a rapidly decaying mode even when the desired observable changes slowly. When stability forces explicit steps much shorter than the steps needed to track the slow behavior, the problem exhibits *stiffness*. Judge the method using the desired quantities. Resolving the fast transient itself can demand short steps regardless of stability.

== A nonlinear implicit solve

For $y'=-y^2$ the backward equation for $z=y_(j+1)$ is $h z^2+z-y_j=0$. From positive $y_j$ take the positive root. The conjugate form
$ z=(2y_j)/(1+sqrt(1+4h y_j)) $
avoids subtracting nearly equal quantities when $h$ is small. Harder equations often require Newton updates inside each time step. Errors in those solves consume part of the accuracy budget.

#practice[
+ For $a=12$ describe the first five forward Euler values after a start of one when $h=1/8$. Compare their signs with the exact solution.
+ Find the range of $h>0$ giving decay for both forward components in the worked example. Find the range preserving nonnegativity as well.
+ With $a=2$ and $h=0.5$, compare one forward step, one backward step and the exact multiplier.
+ Derive the conjugate expression for the nonlinear step. Verify directly that a positive input produces a smaller positive output.
][
+ The multiplier is $1-12/8=-1/2$, so the sequence is $-1/2,1/4,-1/8,1/16,-1/32$. It decays while switching sign. The exponential stays positive.
+ Require $h<2$ and $100h<2$, so $0<h<0.02$. Requiring $1-100h>=0$ further limits the choice to $0<h<=0.01$, which also suffices for the slow component.
+ Forward gives $1-1=0$ and backward gives $1/(1+1)=0.5$. The exact multiplier $e^(-1) approx 0.368$ lies between them. Stability alone does not give its value.
+ The positive root is $(-1+sqrt(1+4h y_j))/(2h)$. Multiply numerator and denominator by $1+sqrt(1+4h y_j)$ and cancel $2h$. For $y_j>0$ and $h>0$ the resulting denominator exceeds 2 and the numerator is $2y_j$. Hence $0<z<y_j$.
]

= Boundaries at both ends

On a unit interval a steady temperature profile satisfies
$ -u''(x)=f(x), quad u(0)=u(1)=0. $
Here $f$ is a specified heating profile in scaled units. The temperature is given at both ends. Stepping from the left would require an initially unknown slope. Instead, solve for all interior values together.

Divide the interval into $N$ equal subintervals of width $h=1/N$. Write $x_i=i h$ and let $U_i$ approximate $u(x_i)$. The centered second difference leads to
$ -U_(i-1)+2U_i-U_(i+1)=h^2 f(x_i). $

#plate[
  #image("../art/numerical-analysis-mesh.svg", width: 93%, alt: "A uniform row of seven nodes has fixed endpoints. At three consecutive nodes centered on i the weights are minus one, two and minus one.")
][Each row couples a node only to its two neighbors. The end values are prescribed.]

For a smooth function with $abs(u^((4)))<=K$, adding the two Taylor expansions through cubic terms cancels the odd terms. The fourth-order remainders total at most $K h^4/12$. Dividing by $h^2$ bounds the error in the second derivative formula by $K h^2/12$. We will check how this local discrepancy translates into a solution error in the final investigation.

#pagebreak()
#worked[Three unknown temperatures][
  Take $N=4$ and $f(x)=2$. The right side in each equation is $1/8$. With the endpoint values inserted, the system is
  $ 2U_1-U_2=1/8, quad -U_1+2U_2-U_3=1/8, $
  $ -U_2+2U_3=1/8. $
  Subtract the outer equations to get $U_1=U_3$. The middle one now says $U_2-U_1=1/16$. Combining with the first gives $U_1=3/16$, $U_2=1/4$ and $U_3=3/16$. The exact function $x(1-x)$ agrees at every node. The second difference is exact on a quadratic.
]

== Why the discrete solution is unique

If two solutions fit, subtract them. The difference $D_i$ has zero endpoints and satisfies $2D_i=D_(i-1)+D_(i+1)$. Rearranging shows $D_(i+1)-D_i=D_i-D_(i-1)$. All first differences are equal. A sequence rising by a constant step cannot begin and end at zero unless its step vanishes. Thus the solutions coincide.

The coefficient array has only three occupied diagonals, so elimination need only update one row directly below each pivot. The first pivot is 2. The next becomes $2-1/2$, and in general the next equals $2-1/p$ for previous pivot $p$. Starting above one keeps every pivot above one. Both elimination and back substitution take work proportional to $N$.

#practice[
+ For $N=2$ and constant $f=4$, find the single unknown and check against $2x(1-x)$.
+ Keep $N=4$ and choose $f=0$, $U_0=2,U_4=6$. Find the interior values without performing elimination.
+ With $N=3$ and $f(x)=6x$, set up and solve the two equations. Check against $u=x-x^3$.
+ Prove by induction that the pivot at position $i$ equals $(i+1)/i$, numbering the first pivot 1. How does that confirm the linear work estimate?
][
+ Here $h=1/2$, so $2U_1=(1/4)4=1$. The result $1/2$ equals $2(1/2)(1-1/2)$.
+ A zero source forces equal first differences. Four steps gain $6-2=4$, so each adds one. The interior values are 3, 4 and 5.
+ With $h=1/3$ the equations are $2U_1-U_2=2/9$ and $-U_1+2U_2=4/9$. Elimination gives $U_1=8/27$ and $U_2=10/27$. Substitution in $x-x^3$ at one third and two thirds gives those same values.
+ The first value is $2/1$. If $p=(i+1)/i$, then $2-1/p=2-i/(i+1)=(i+2)/(i+1)$. Hence each pivot can be used without a swap and only its neighbor needs updating. A constant number of operations per row sums to linear work.
]

= Build a solution from small pieces

The boundary method gave nodal values. Can we construct a function on the whole interval and derive equations for it without taking second derivatives at sharp corners? A simple *finite element method* uses straight pieces on each interval and tests an integrated form of the equation.

== Move one derivative

For $-u''=f$ with zero boundary values, choose a continuous test function $v$ that is continuously differentiable on each mesh interval. Allow different one-sided slopes at nodes. Require $v(0)=v(1)=0$ and multiply by $v$. Integrate by parts.
$ integral_0^1 u'(x)v'(x) dif x=integral_0^1 f(x)v(x) dif x. $
The boundary term vanishes because $v$ is zero there. For piecewise linear $v$, integrate on each interval separately. Contributions involving the exact smooth $u'$ and common $v$ cancel at shared nodes. The resulting *weak form* needs just one derivative on each piece.

#plate[
  #image("../art/numerical-analysis-hats.svg", width: 94%, alt: "On a mesh spaced one quarter apart, triangular functions peak at one quarter and one half. They overlap between these two positions and vanish outside their own two intervals.")
][A hat takes value one at its own interior node and zero at the others. Neighboring hats overlap on one interval.]

Write $phi_i$ for the hat at interior node $i$. Our trial function $U=sum_j U_j phi_j$ is the piecewise linear interpolant through unknown nodal values $U_j$ and zero endpoints. Demand the integrated identity for each test $v=phi_i$, using $U$ in place of $u$. Linearity gives the identity for every linear combination of the hats as well.

#pagebreak()
#worked[Compute one row by geometry][
  On a uniform mesh the hat slope is $1/h$ on its left interval and $-1/h$ on its right. The integral of its squared slope is $2h/h^2=2/h$. Each neighboring hat overlaps with opposite slope on one interval, contributing $-h/h^2=-1/h$. All other hats contribute zero. Thus the row is
  $ (-U_(i-1)+2U_i-U_(i+1))/h=integral_0^1 f phi_i dif x. $
  For constant $f=2$ the hat has area $h$, so the right side is $2h$. Multiplying by $h$ recovers the earlier difference equation.
]

== What the approximation minimizes

For an allowed piecewise linear candidate $W$ define its energy
$ J(W)=1/2 integral_0^1 (W')^2 dif x-integral_0^1 f W dif x. $
Set $W=U+v$ with $v$ another combination of hats. Expand the square. The term $integral U' v' dif x-integral f v dif x$ vanishes by the tested equation. Thus the energy difference is half the integral of $(v')^2$, always nonnegative. It is zero only for a constant $v$, and the endpoints force that constant to be zero. The computed solution uniquely minimizes energy among these candidates.

#practice[
+ On four equal intervals, write the three nonzero coefficients in the middle row before multiplication by $h$.
+ For one interior midpoint and $f=2$, find the coefficient of the single hat and evaluate the approximation at $x=1/4$. Compare with the exact solution.
+ Suppose a hat has adjacent widths $a$ on the left and $b$ on the right. Derive the diagonal and neighboring coefficients and the integral of the hat.
+ For a continuous linear source $f(x)=c+d x$ on a uniform mesh, show that the load integral at node $i$ equals $h f(x_i)$. Why can curvature change this?
][
+ The width is $1/4$, so the neighboring entries are $-4$ and the center entry is 8. These are integrals of products of slopes.
+ The diagonal is $2/h=4$ and the load is $2h=1$. Hence the coefficient is $1/4$. The hat is at half height at $1/4$, giving $1/8$. The exact value is $3/16$, a gap of $1/16$ between nodes.
+ The slopes are $1/a$ and $-1/b$. Integrating their squares gives $1/a+1/b$. The neighbors give $-1/a$ and $-1/b$ by opposite slopes on the two intervals. The triangle's area is $(a+b)/2$.
+ Write $f(x)=f(x_i)+d(x-x_i)$. The second term times the symmetric hat is odd about the node and integrates to zero. The constant term gives its value times the area $h$. An even quadratic term generally survives that symmetry.
]

= Verify a solver before relying on it

A colleague supplies a table of 99 interior temperatures, all printed to ten decimals. The values look smooth. The residuals of the discrete equations are tiny. What would you check before trusting the third decimal place of the predicted physical profile?

Try a *manufactured solution*. Choose a smooth function whose exact values and derivatives you control. Substitute it into the differential equation to work out a matching source and boundary data. Then ask the numerical method to recover the profile. Choose a function curved enough that its answer will expose the method's errors. The quadratic from our first boundary example was too easy because the second difference reproduced its curvature exactly.

== Build the test

Choose $u(x)=x-x^4$ on $[0,1]$. It vanishes at each end, and differentiating twice gives $-u''=12x^2$. Solve the discrete problem with $N=4$, $h=1/4$. The three right sides $h^2 f(x_i)$ are $3/64,12/64,27/64$.

#worked[Eliminate by hand][
  Write $A=64U_1$, $B=64U_2$ and $C=64U_3$. The first and last equations give $A=(3+B)/2$ and $C=(27+B)/2$. Insert these into $-A+2B-C=12$ to obtain $B-15=12$. Hence $B=27$, $A=15$ and $C=27$. The discrete midpoint is $27/64=0.421875$. The true midpoint is $1/2-1/16=7/16$, leaving an error of $1/64$.
]

#plate[
  #image("../art/numerical-analysis-test.svg", width: 93%, alt: "A smooth reference curve and straight segments over four equal intervals share both endpoints. Between mesh points the smooth curve rises above the segments near its peak.")
][Nodal values marked in rust can be close while straight joins between them miss a curved peak.]

#pagebreak()
== Derive the exact nodal error

For a sequence $v$ define the scaled difference operator
$ (L_h v)_i=(-v_(i-1)+2v_i-v_(i+1))/h^2. $
It preserves sums and scalar multiples. Expand $(x+h)^4+(x-h)^4=2x^4+12x^2h^2+2h^4$. Thus the exact nodal samples obey $(L_h u)_i=12x_i^2+2h^2$. The computed solution in exact arithmetic satisfies $(L_h U)_i=12x_i^2$.

Subtract. The nodal error $e_i=u(x_i)-U_i$ has zero endpoints and $L_h e=2h^2$. Applying $L_h$ to the samples $x_(i)(1-x_i)$ gives 2. By linearity and uniqueness,
$ e_i=h^2 x_(i)(1-x_i). $
The largest possible error is $h^2/4$, attained at the midpoint for an even number of intervals. For such a mesh, doubling $N$ quarters the error. No extra printed digits can remove it.

#plate[
  #table(columns: 4, [Intervals], [Midpoint], [Error], [Ratio],
    [4], [$27/64$], [$1/64$], [ ],
    [8], [$111/256$], [$1/256$], [4],
    [16], [$447/1024$], [$1/1024$], [4])
][The ratio divides the preceding error by the new error. This is a check against an exact reference.]

== Give a guarantee between nodes

Suppose the report shows straight joins. Compare them first with the straight interpolant through the exact samples. Nonnegative interpolation weights summing to one bound that difference by $h^2/4$. Compare the exact interpolant with the true curve using the curvature bound $abs(u'')<=12$. This adds at most $12h^2/8$. Combining gives
$ abs("plotted value"-u(x))<=7h^2/4. $
For a tolerance 0.002, choose $N=30$. Indeed $7/(4 times 30^2)<0.002$. A guarantee on the whole plotted curve costs more than one at the nodes alone.

== Allow for a solve that stops early

Let $Z$ be an approximate table with exact zero endpoints and $abs((L_h Z)_i-f(x_i))<=rho$. Then $D=Z-U$ has $abs(L_h D)<=rho$ at every interior node. To turn this into a value bound, compare with $B_i=rho x_(i)(1-x_i)/2$. We have $L_(h)(B+D)>=0$ and $L_(h)(B-D)>=0$.

#idea[A discrete minimum principle][
  For a sequence $w$ with zero endpoints and $L_h w>=0$, each interior value is at least the average of its neighbors. A negative minimum would force both neighbors to equal that minimum as well. Repeat to an endpoint and obtain a contradiction. Thus all entries are nonnegative.
]

Apply this argument to $B+D$ and $B-D$. It gives $abs(D_i)<=B_i<=rho/8$. Add that term to the error budget for a computed table. Use the scaled residual in this test. An unscaled row residual must first be divided by $h^2$.

This investigation checks algebra, implementation and numerical accuracy for known inputs. For a physical prediction also check measured sources, boundary temperatures and whether a one-dimensional steady model is appropriate. A successful reference test and a measurement of the physical system answer different questions.

#practice[
+ Verify the third quarter node for four intervals. Compare the exact sample, the discrete value and the nodal error formula.
+ Find the smallest even $N$ giving a maximum nodal error of at most $10^(-4)$ for an exact solve. What sufficient $N$ follows for the entire straight-line plot?
+ At $N=100$ the unscaled row residual has magnitude at most $10^(-8)$. Combine solve and discretization errors at nodes. State your assumptions. At $x=0.32$ the table gives 0.30949248. Can the bound certify its third decimal? Check against $u$.
+ A program gives midpoint errors 0.014, 0.007 and 0.0035 as the interval count doubles twice. What order do they suggest? Give a diagnostic check to distinguish a faulty stencil from inaccurate linear solves.
+ For a general smooth exact solution with $abs(u^((4)))<=K$ and correct zero endpoints, combine the centered derivative error with the discrete minimum principle to obtain a uniform nodal bound. Compare it with the manufactured solution when $K=24$.
+ Suppose both measured endpoint temperatures now have absolute errors at most $delta$. Show how to modify the barrier $B$ to include this uncertainty and give a single bound on the whole plotted curve for the manufactured example.
][
+ At $x=3/4$ the exact sample is $3/4-81/256=111/256$. The discrete value is $27/64=108/256$. Their difference is $3/256=(1/16)(3/4)(1/4)$, matching the formula.
+ For nodes require $1/(4N^2)<=10^(-4)$, giving $N>=50$. This bound is attained at the midpoint for even $N$. For the plot require $7/(4N^2)<=10^(-4)$, or $N^2>=17500$. Taking 133 intervals suffices, or 134 if an even mesh is required.
+ With $h^2=10^(-4)$ the scaled residual is at most $10^(-4)$. The solve contributes at most $0.0000125$ and discretization contributes at most $0.000025$. The sum is $0.0000375$, assuming exact endpoints, the stated source and a reliable residual bound including evaluation error. Since $0.30949248+0.0000375>0.3095$, the permitted interval straddles a rounding boundary. Indeed $u(0.32)=0.30951424$ rounds to 0.310, while the table value rounds to 0.309.
+ The factor of two suggests first order, whereas the midpoint error should fall by four here. Reevaluate the scaled residual against the independently written three-term equations and compare $rho/8$ with the measured error. If tiny, check the source, mesh nodes and stencil against exact samples. If large, tighten the solve and rerun.
+ The exact samples have scaled residual at most $K h^2/12$ by Taylor's theorem. Use them as $Z$ in the minimum-principle comparison, obtaining $abs(u(x_i)-U_i)<=K h^2/96$. At $K=24$ this is $h^2/4$, exactly attained at the midpoint for even meshes in the test.
+ Replace $B_i$ by $delta+rho x_(i)(1-x_i)/2$. The added constant has zero second difference. Both comparison sequences now have nonnegative endpoints, which is sufficient in the negative-minimum proof. Thus the solve error including the endpoints is bounded by $delta+rho/8$. Linear interpolation cannot enlarge this contribution. Adding the exact nodal error and curvature error gives $delta+rho/8+7h^2/4$ throughout. Even an arbitrarily fine mesh leaves the endpoint allowance in the budget.
]
