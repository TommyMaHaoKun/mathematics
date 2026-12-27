#import "../press.typ": *
#show: course.with("calculus", 16, 19, [How can a camera glide into motion and stop at a precise mark without a sudden jolt?])
#start[You can factor, solve equations, read graphs, and use trigonometry.][You will measure local change, recover totals, design and check models, and extend these methods to curves and functions of two variables.]

= A moving camera

A camera rolls along a straight rail. At time $t$ seconds, a marker on the carriage is $s(t)=t^2$ meters from the start, for $0<=t<=4$. Find the distance it covers during the third second. Then try to answer the director's next question. How fast was the camera moving at the exact instant $t=2$?

== A rate over an interval

The third second begins at $t=2$ and ends at $t=3$. The position changes from four meters to nine meters. Dividing the change by the duration gives an average velocity of five meters per second.

#plate[
  #image("../art/calculus-camera.svg", width: 96%, alt: "The position graph bends upward. Its secant joins a reading of 4 meters at 2 seconds to 9 meters at 3 seconds.")
][The sloping line through the two readings is a secant. Its slope is the vertical change divided by the horizontal change.]

For any position function $s$ and times $a<b$, the average velocity is
$ (s(b)-s(a))/(b-a). $
Read the units from the quotient. A height change in meters divided by a duration in seconds gives meters per second. The sign records the direction of the net change. Average *speed* uses the entire distance traveled in the numerator.

#worked[An interval that hides a reversal][
  Another cart has position $p(t)=(t-2)^2$ meters. From $t=1$ to $t=3$ both endpoint positions are 1, so the average velocity is zero. The position decreases to zero at $t=2$ and then returns to 1. The cart travels two meters in two seconds. Its average speed is one meter per second.
]

== Shorten the interval

Return to $s(t)=t^2$. Keep one end of a secant at $t=2$ and put the other at $2+h$. The signed increment $h$ can be positive or negative. For a negative increment both differences reverse their order, so the quotient still gives the slope between the points.

#plate[
  #table(columns: 4,
    table.header([$h$ in s], [$s(2+h)$ in m], [Change in m], [Slope in m/s]),
    [$-0.5$], [2.25], [$-1.75$], [3.5],
    [$-0.1$], [3.61], [$-0.39$], [3.9],
    [$0.1$], [4.41], [0.41], [4.1],
    [$0.5$], [6.25], [2.25], [4.5],
  )
][As the second reading moves toward the first, both sides suggest a slope of four.]

Here the algebra settles what happens between and beyond the sampled values. For any allowed $h!=0$,
$ (s(2+h)-s(2))/h = ((2+h)^2-4)/h $
$ = (4h+h^2)/h=4+h. $
The slope differs from 4 by exactly $h$. Ask for an error below 0.001 in meters per second and every nonzero increment of magnitude below 0.001 seconds works. The same argument succeeds for any smaller positive request.

#idea[Instantaneous velocity][
  If the slopes over intervals from $t$ to $t+h$ approach one number as $h$ approaches zero from the available sides, that number is the instantaneous velocity at $t$. For the camera at two seconds it is 4 meters per second. Its magnitude is the instantaneous speed.
]

We never divided by zero. The expression $4+h$ extends the slope calculation to $h=0$ after cancellation has exposed its behavior for nearby, nonzero increments.

== Change the time of interest

#worked[One calculation for every interior time][
  Keep $t$ fixed but unspecified, with $0<t<4$. Expand before canceling.
  $ ((t+h)^2-t^2)/h = (2t h+h^2)/h = 2t+h. $
  The difference from $2t$ again has size $abs(h)$. Thus the velocity function is $v(t)=2t$. Three seconds into the shot the cart travels at 6 meters per second.
]

The original position and the new velocity are different functions of the same time. A position graph tells you the velocity by its steepness. A velocity graph tells you the velocity by its height. Keep the vertical axis in view whenever you interpret a diagram.

#practice[
+ For the camera, find the average velocity over $[1,3]$ and the instantaneous velocity at each endpoint.
+ A runner travels from the 7-meter mark to the 19-meter mark in four seconds and returns to the 10-meter mark in three more seconds, moving in one direction on each leg. Find the overall average velocity and average speed.
+ For $s(t)=7-3t$, simplify the slope from $t$ to $t+h$. What does its sign mean?
+ For $s(t)=t^2$, find the secant slope over $[2-h,2+h]$ for $0<h<=2$. Explain how the result compares with the slope over $[2,2+h]$.
+ A technician sees only $s(2)=4$ and $s(3)=9$. Find a straight-line position rule fitting both readings. Compare its velocity at 2 with the quadratic model. What information was missing?
][
+ The slope from 1 to 3 is $(9-1)/(3-1)=4$ meters per second. The instantaneous values given by $2t$ are 2 and 6 meters per second.
+ The net change is $10-7=3$ meters in seven seconds, giving $3/7$ meter per second. Total distance is $12+9=21$ meters, so average speed is 3 meters per second.
+ The numerator is $7-3(t+h)-(7-3t)=-3h$. Dividing by $h$ gives $-3$ for every nonzero increment. The position decreases by three units per time unit.
+ Expand the numerator $(2+h)^2-(2-h)^2=8h$. The duration is $2h$, giving slope 4. The one-sided slope is $4+h$. The symmetric choice cancels the extra term for this quadratic.
+ A line with slope five through $(2,4)$ has rule $s(t)=4+5(t-2)$. Its velocity is 5 even at 2, whereas the quadratic gives 4 there. Two readings fix the secant, leaving the intervening and nearby motion unspecified.
]

= The meaning of a limit

Imagine a device that returns $(x^2-4)/(x-2)$ when $x!=2$, and displays 1 when $x=2$. Predict the reading for $x=2.00001$. How close must the input be to 2 to guarantee a reading close to 4?

For $x!=2$ we may factor the numerator and cancel $x-2$. The rule becomes $x+2$, giving 4.00001 for that input. At exactly 2 the separate instruction applies. The behavior of nearby readings and the assigned reading can be studied independently.

#plate[
  #image("../art/calculus-limit.svg", width: 96%, alt: "The graph follows y equals x plus 2 except at x equal to 2, where an open circle marks height 4 and a filled dot marks height 1. The input band omits 1.3, 2 and 2.7.")
][For $0<abs(x-2)<0.7$ the output lies in the shaded strip. The filled dot marks the assigned value at $x=2$.]

== Promise an output accuracy

We write $lim_(x->a) f(x)=L$ when we can guarantee any requested closeness to $L$ by taking $x$ sufficiently close to $a$, excluding $a$ itself. Assume there are allowed inputs arbitrarily close to $a$. Here is an exact version of the promise.

#idea[The limit test][
  For every output tolerance $epsilon>0$, there must be an input radius $delta>0$ such that every input in the domain satisfying
  $ 0<abs(x-a)<delta $
  also satisfies $abs(f(x)-L)<epsilon$. We may choose $delta$ after seeing $epsilon$. The choice must cover all those inputs at once.
]

For the device, $abs((x+2)-4)=abs(x-2)$. Simply take $delta=epsilon$. It is often useful to first work backward from the desired inequality on scratch paper, then write the proof forward from the chosen input restriction.

#worked[A changing extra factor][
  Prove $lim_(x->3) x^2=9$. The output error factors as $abs(x-3) abs(x+3)$. If we first require $abs(x-3)<1$, then $2<x<4$ and the second factor is below 7.

  Given $epsilon>0$, choose $delta=min(1,epsilon/7)$. For every allowed $0<abs(x-3)<delta$, the error is less than $7delta<=epsilon$. The first restriction controls the extra factor. The second delivers the requested accuracy.
]

== Combine simpler limits

If $f(x)->L$ and $g(x)->M$, their sum tends to $L+M$. For a requested error of $epsilon$, get each error below $epsilon/2$ and take the smaller of the two input radii. The triangle inequality bounds the total error by the sum of the two separate errors.

Products tend to $L M$ as well. To see the role of boundedness, insert and subtract $f(x) M$.
$ abs(f(x) g(x)-L M) $
$ <= abs(f(x)) abs(g(x)-M)+abs(M) abs(f(x)-L). $
Near $a$, the first factor $abs(f(x))$ is below $abs(L)+1$. Make each of the two errors smaller than $epsilon/(2(abs(L)+abs(M)+1))$ and the right side is below $epsilon$.

For a quotient, require $M!=0$. Close enough to $a$, $abs(g(x))>abs(M)/2$, so
$ abs(frac(1,g(x))-1/M) <= (2abs(g(x)-M))/M^2. $
This proves the reciprocal limit. The product rule for limits gives $frac(f(x),g(x))->L/M$. In particular we can substitute directly into polynomials and into rational functions whose denominators stay nonzero at the target.

== The two sides can disagree

The right-hand limit $lim_(x->a^+) f(x)$ uses only $x>a$. The left-hand one uses $x<a$. At an interior point the full limit exists exactly when both sides exist and agree. If they agree, take the smaller input radius to cover both. For $abs(x)/x$ at zero the two answers are $1$ from the right and $-1$ from the left. A two-sided answer is impossible.

#worked[Trap an oscillation][
  Suppose $l(x)<=f(x)<=u(x)$ for nearby inputs and both bounding functions tend to $L$. Eventually both fit inside any strip about $L$, so $f$ fits too. This is the squeeze theorem.

  For $x!=0$ we have $-x^2<=x^2 sin(1/x)<=x^2$. The oscillating factor need never settle. Its amplitude is at most one, and both bounds approach zero. Hence the product tends to zero.
]

#practice[
+ Simplify $(x^2-25)/(x-5)$ away from 5 and find its limit at 5. What value would fill the hole?
+ Prove $lim_(x->2)(7-3x)=1$ with an explicit choice of $delta$.
+ Find $lim_(x->0)(sqrt(9+x)-3)/x$ by multiplying by a suitable form of one.
+ Find both one-sided limits of $(x-1)/abs(x-1)$ at 1. Can a new value at 1 make a full limit exist?
+ Give a bound proving $x cos(1/x)->0$ as $x->0$. Explain why the bounds $-x$ and $x$ need care on the left.
][
+ For $x!=5$ the expression becomes $x+5$, with limit 10. Assigning 10 at 5 fills the hole at the limiting height.
+ We have $abs((7-3x)-1)=3abs(x-2)$. Set $delta=epsilon/3$. Every input within that radius has output error below $epsilon$.
+ Multiply by $(sqrt(9+x)+3)/(sqrt(9+x)+3)$ to get $1/(sqrt(9+x)+3)$. The root approaches 3 since $abs(sqrt(9+x)-3)=abs(x)/(sqrt(9+x)+3)<=abs(x)/3$. Thus the limit is $1/6$.
+ The ratio is $-1$ for $x<1$ and 1 for $x>1$. These disagree regardless of the assigned value at 1.
+ The absolute error is at most $abs(x)$ since $abs(cos(1/x))<=1$. Equivalently squeeze between $-abs(x)$ and $abs(x)$. For negative inputs $-x$ is the larger of $-x$ and $x$, so their roles as bounds would reverse.
]

= Crossing a target level

A stage platform begins below a mark and ends above it. A sensor samples the two endpoints. Under what assumption can you guarantee that the platform was exactly at the mark at some intermediate time? A function that jumps could skip the target entirely.

== Match values to limits

A function is *continuous at* $a$ if it is defined there and $lim_(x->a)f(x)=f(a)$. At the endpoints of a closed interval we take limits from the available side. A function continuous at every point of an interval is continuous on the interval.

The limit rules show that sums, differences and products of continuous functions are continuous. Quotients are continuous where their denominators are nonzero. A composition $f(g(x))$ is continuous at $a$ if $g$ is continuous at $a$ and $f$ is continuous at $g(a)$. Indeed, first ask $f$ how close its input must be to $g(a)$. Then ask $g$ for the corresponding input accuracy at $a$. If $g(x)=g(a)$, the outer error is already zero.

#worked[Join two programs at a switch][
  Up to and including $t=2$, a platform follows $p(t)=t^2$. After that, it follows $p(t)=3t+c$. To have a continuous position, the right limit $6+c$ must equal the old value 4, so $c=-2$. The position then joins without a jump. The two velocities may still differ.
]

#idea[Intermediate value theorem][
  If $f$ is continuous on $[a,b]$ and $K$ lies between $f(a)$ and $f(b)$, there is some $c$ in $[a,b]$ with $f(c)=K$. When the endpoint values are strictly on opposite sides of $K$, at least one such $c$ lies strictly inside.
]

Subtracting $K$ turns the question into a search for a zero. Reversing the sign if necessary, assume $f(a)<0<f(b)$ with target zero. Keep track of an interval whose endpoints give opposite signs. Test the midpoint. If it gives zero we are done. Otherwise keep the half whose endpoint signs still differ.

#plate[
  #image("../art/calculus-zeros.svg", width: 96%, alt: "The curve crosses zero between 1 and 2. The intervals at right keep the left half, then the right half twice, retaining the root.")
][For $f(x)=x^2-2$, the first three cuts shrink $[1,2]$ to $[1.375,1.5]$. The dotted line marks the positive root.]

== Why halving proves existence

After $n$ cuts the width is $(b-a)/2^n$, which tends to zero. The left endpoints increase or stay fixed and are bounded above. They approach a limit $c$ by completeness of the real numbers. More explicitly, take their least upper bound. Every smaller number is eventually exceeded. The right endpoints approach the same $c$ because the widths shrink to zero.

Continuity forces the endpoint values to approach $f(c)$. The left ones are negative, so $f(c)<=0$. The right ones are positive, so $f(c)>=0$. These two inequalities force $f(c)=0$. This proof also gives a numerical method called *bisection*.

#worked[How many cuts?][
  Begin with $[1,2]$ for $x^2-2$. The midpoint of the interval after $n$ cuts is within $1/2^(n+1)$ of a root. To make that bound below 0.001, take $n=9$, since $2^10=1024$. After nine cuts the root lies in $[1.4140625,1.416015625]$. The midpoint is $1.4150390625$.
]

A sign change finds at least one crossing. A function may cross several times. A zero such as the one at 0 for $x^2$ can also occur without any sign change. If the function is discontinuous, a sign change can occur with no zero. The function $1/x$ on either side of zero illustrates that hazard.

== At large inputs and near poles

The notation $lim_(x->infinity) f(x)=L$ says that for any positive tolerance all sufficiently large $x$ have outputs within that tolerance of $L$. For example,
$ (3x+1)/(x-2)=3+7/(x-2) $
approaches 3 as $x$ grows. The line $y=3$ is a horizontal asymptote. To the right of $x=2$ the same formula grows above every prescribed height as $x$ approaches 2. To the left it falls below every prescribed negative level. We call $x=2$ a vertical asymptote. The symbols $+infinity$ and $-infinity$ in such a description express unbounded behavior.

#practice[
+ Choose $c$ so that $f(x)=2x+c$ for $x<1$ and $f(x)=x^2+4$ for $x>=1$ join continuously.
+ Use the intermediate value theorem to show $x^3+x=5$ has a root between 1 and 2. Carry out two bisection cuts.
+ A continuous function has opposite signs at the ends of an interval of length 6. How many cuts guarantee a midpoint error below 0.01?
+ Find the horizontal and vertical asymptotes of $(2x-7)/(x+1)$. What happens on the right side of the vertical line?
+ Give a polynomial with three distinct zeros in $(-2,2)$ and opposite signs at the endpoints. Explain why bisection might report only one.
][
+ The right value at 1 is five and the left limit is $2+c$. Equating them gives $c=3$.
+ For $f(x)=x^3+x-5$, the values at 1 and 2 are $-3$ and 5. Continuity supplies a zero. At $1.5$ the value is $-0.125$, so keep $[1.5,2]$. At $1.75$ the value is positive, leaving $[1.5,1.75]$.
+ The midpoint error is at most $3/2^n$. We need $2^n>300$. Nine cuts suffice since $2^8=256$ and $2^9=512$.
+ Write $2-9/(x+1)$. The horizontal asymptote is $y=2$ and the vertical one is $x=-1$. On approach from the right the denominator is small and positive, so the expression tends to $-infinity$.
+ Take $f(x)=(x+1)x(x-1)$, with zeros $-1,0,1$. Its endpoint values are $-6$ and 6. The first midpoint is already a zero, so the procedure can stop before locating the others.
]

= What a tangent line promises

Zoom in on the graph of $f(x)=x^2$ near $(1,1)$. A straight line seems to fit better and better. Which line should it be, and what can “better” mean when every line through the point gets close to the curve near that same point?

#plate[
  #image("../art/calculus-tangent.svg", width: 97%, alt: "A rising curve touches its tangent at (1, 1). Magnification shrinks the original horizontal range of 0.1 to 1.9 to the interval from 0.85 to 1.15.")
][The two windows have the same shape. The second magnifies both axes sixfold. The curve and its tangent become harder to distinguish.]

The line through $(1,1)$ with slope $m$ predicts $f(1+h)$ by $1+m h$. The actual value is $1+2h+h^2$. Their signed difference is $(2-m)h+h^2$. Divide that difference by $h$ and let $h$ tend to zero. The result is $2-m$. Exactly one choice, $m=2$, makes the error negligible *relative to the size of the step*.

#idea[Derivative at a point][
  At an interior point $a$, the derivative is the finite limit
  $ f'(a)=lim_(h->0) (f(a+h)-f(a))/h $
  if it exists. The function is then *differentiable* at $a$. The tangent line there is $y=f(a)+f'(a)(x-a)$. The notation $(dif y)/(dif x)$ also denotes the derivative when $y=f(x)$.
]

The limit means we can write
$ f(a+h)=f(a)+f'(a)h+h r(h), quad r(h)->0. $
For $h!=0$ take $r(h)$ to be the difference quotient minus $f'(a)$. Set $r(0)=0$ if useful. This identity separates the constant value, the linear response, and the smaller error. It also proves differentiability implies continuity. Both $f'(a)h$ and $h r(h)$ go to zero, so $f(a+h)$ tends to $f(a)$.

== Calculate before approximating

#worked[The square root of a nearby number][
  To estimate $sqrt(4.08)$, start with $f(x)=sqrt(x)$ at $a=4$. Multiplying the difference quotient by the conjugate gives
  $ (sqrt(4+h)-2)/h=1/(sqrt(4+h)+2) ->1/4. $
  The line predicts $2+0.08/4=2.02$. We can even bound the error without a calculator. Squaring gives $2.02^2=4.0804$. Thus
  $ 2.02-sqrt(4.08)=0.0004/(2.02+sqrt(4.08)). $
  The error is positive and below $0.0001$ because the denominator exceeds four.
]

The argument generalizes. At any $a>0$ the derivative of $sqrt(x)$ is $1/(2sqrt(a))$. At zero the available right-hand quotient is $1/sqrt(h)$, which grows without bound. There is a vertical tangent in the geometric sense and no finite right derivative.

== When a line will not fit

For $f(x)=abs(x)$ at zero, the difference quotient $abs(h)/h$ has limits $-1$ and $+1$ from the two sides. The graph is continuous there, since $abs(h)->0$, but the corner gives two competing slopes.

A tangent can also cross a graph. For $f(x)=x^3$ at zero the quotient is $h^2$, so the tangent is the horizontal line $y=0$. The function changes sign at zero. The defining feature of the tangent is the quality of its local linear approximation.

#worked[An instrument with a nonlinear scale][
  A dial converts a setting $x$ to $P(x)=1/x$ for $x>0$. The difference quotient at $a$ is
  $ (1/(a+h)-1/a)/h = -1/(a(a+h)). $
  Letting $h$ tend to zero gives $P'(a)=-1/a^2$. At setting 2 a small increase of $0.04$ should lower the reading by about $0.01$. The exact drop is $1/2-1/2.04=1/102$, close to the prediction.
]

== What a centered measurement can miss

With a table of measurements, it is convenient to estimate the slope at $a$ by the centered quotient
$ (f(a+h)-f(a-h))/(2h). $
Insert $f(a)-f(a)$ into the numerator. The quotient becomes the average of a forward slope and a backward slope. If the derivative exists, both slopes approach it and their average follows.

The implication goes only one way. For $f(x)=abs(x)$ at $a=0$, the centered slope is zero for every $h!=0$. The slopes on the two sides cancel exactly while the corner persists. When estimating a rate from samples, inspect the one-sided slopes as well. Their disagreement can signal a change in the motion that a centered estimate hides.

#practice[
+ Use the definition to differentiate $f(x)=3x^2-2x+1$ at an arbitrary $a$. Write the tangent line at 2.
+ Estimate $sqrt(8.94)$ by a tangent at 9. Decide from the square of your estimate whether it is high or low.
+ A function equals $2x+1$ for $x<=0$ and $x^2+1$ for $x>0$. Check continuity and differentiability at zero.
+ For $f(x)=x^3$, compute the derivative at 1 from the limit. Find the exact signed error of the linear prediction at $1+h$.
+ Prove that if two slopes both give errors negligible compared with $abs(h)$, then those slopes agree.
][
+ The numerator expands to $(6a-2)h+3h^2$. Division by $h$ and passage to the limit give $6a-2$. At 2 the height is 9 and the slope 10, so $y=9+10(x-2)$.
+ The slope at 9 is $1/6$. The estimate is $3-0.06/6=2.99$. Its square is $8.9401$, just above the target, so the estimate is high.
+ Both branches approach 1, the assigned value. From the left the quotient is 2 and from the right it is $h$, tending to zero. The function is continuous with no derivative at the join.
+ Expand $(1+h)^3=1+3h+3h^2+h^3$. The quotient tends to 3. Subtract the prediction $1+3h$ from the actual value to get $3h^2+h^3$.
+ Subtract the two predictions. Their difference is $(m_1-m_2)h$. Divide its absolute value by $abs(h)$. The triangle inequality bounds $abs(m_1-m_2)$ by the sum of two relative errors tending to zero. This constant must be zero.
]

= Products, quotients and powers

A rectangle has sides $f(x)$ and $g(x)$, both changing as a slider moves. How does its area respond to a small change in $x$? The product rule becomes easier to remember once you can point to the pieces that contribute.

#plate[
  #image("../art/calculus-product.svg", width: 93%, alt: "The original rectangle has sides f and g. A strip of width delta f and one of height delta g leave a tiny rectangle at the lower right.")
][For positive increments the new area consists of the old rectangle, two strips and a corner. The algebra works for signed increments as well.]

Let $Delta f=f(x+h)-f(x)$ and define $Delta g$ in the same way. Multiplication gives
$ Delta (f g)=g Delta f+f Delta g+Delta f Delta g, $
where the unmarked $f$ and $g$ are the old values. Divide by $h$. If both functions are differentiable, the first two terms tend to $g f'$ and $f g'$. The last becomes $((Delta f)/h) Delta g$. Its first factor has a finite limit and its second tends to zero by continuity.

#idea[Two rules for building functions][
  For differentiable $f,g$ and constants $a,b$,
  $ (a f+b g)'=a f'+b g', $
  $ (f g)'=f' g+f g'. $
  Linearity follows by distributing the difference quotient over the sum. In the product rule each term changes one factor while keeping the other at its old value.
]

For $f(x)=g(x)=x$, the product rule gives $2x$, as expected. Multiplying the derivatives would give 1, missing both strips and retaining no information about the original side lengths.

== Powers from a repeated product

A constant has derivative zero because it never changes. The identity function $x$ has derivative 1. Suppose $x^n$ has derivative $n x^(n-1)$ for some positive integer $n$. Apply the product rule to $x^n dot x$.
$ (x^(n+1))'=n x^(n-1) x+x^n=(n+1)x^n. $
Starting at $n=1$, induction now proves the rule for every positive integer exponent. You can also factor the difference of two $n$th powers in the original quotient.

#worked[A polynomial at a particular point][
  For $P(x)=4x^5-3x^2+7$, the derivative is $20x^4-6x$. At $x=-1$, the height is $-4-3+7=0$ and the slope is $20+6=26$. The tangent therefore has equation $y=26(x+1)$. Keep the derivative function separate from its value at the chosen input.
]

== Reciprocals and division

If $g(a)!=0$ and $g$ is differentiable at $a$, continuity keeps $g$ away from zero nearby. Directly,
$ (frac(1,g(a+h))-frac(1,g(a)))/h $
$ = -1/(g(a+h) g(a)) dot (g(a+h)-g(a))/h. $
Thus the derivative of $1/g$ is $-g'/g^2$. Applying this to $g(x)=x^n$ gives $-n x^(-n-1)$ for $x!=0$, extending the power rule to negative integers.

#worked[The quotient rule in use][
  Write $f/g=f dot (1/g)$. Apply the product and reciprocal rules and put the result over a common denominator.
  $ (f/g)'=(f' g-f g')/g^2. $
  For $R(x)=(x^2+1)/(x-2)$ this gives
  $ R'(x)=(2x(x-2)-(x^2+1))/(x-2)^2 $
  $ = (x^2-4x-1)/(x-2)^2, quad x!=2. $
  A check uses long division. Since $R(x)=x+2+5/(x-2)$, its derivative is $1-5/(x-2)^2$, the same result.
]

== A value table can be enough

Suppose at one time the rectangle has sides 8 and 5 centimeters. They grow at 2 and 3 centimeters per second. The rate of area growth is $2 dot 5+8 dot 3=34$ square centimeters per second. We did not need complete formulas for the two sides. The product rule uses only their current values and rates.

#practice[
+ Differentiate $5x^4-2x^(-3)+8$ and state the domain.
+ Find the derivative of $(x^2-1)(x^3+2)$ by the product rule and check by expanding first.
+ At $x=1$, let $f=3$, $f'=-2$, $g=4$, $g'=5$. Compute the derivatives of $f g$ and $f/g$ there.
+ For $y=(2x+1)/(x-3)$, find the slope and tangent at $x=4$. State where the quotient rule is unavailable.
+ A rectangular screen is 10 units wide and 6 high. The width grows at 0.4 units per second. At what rate must the height change for the area to have zero instantaneous rate?
][
+ Apply the integer power rule termwise. The result is $20x^3+6x^(-4)$ for $x!=0$, the domain of the original function.
+ The product rule gives $2x(x^3+2)+(x^2-1)3x^2=5x^4-3x^2+4x$. Expanding first gives $x^5-x^3+2x^2-2$, with the same derivative.
+ The product rate is $(-2)4+3 dot 5=7$. The quotient rate is $((-2)4-3 dot 5)/16=-23/16$. The order in the subtraction matters.
+ The derivative is $(2(x-3)-(2x+1))/(x-3)^2=-7/(x-3)^2$. At 4 the slope is $-7$ and the height is 9, giving $y=9-7(x-4)$. At 3 the original expression is undefined.
+ Let the height rate be $v$. The area rate is $0.4 dot 6+10v$. Setting it to zero gives $v=-0.24$ units per second, so the height must decrease.
]

= A change inside a change

A square screen has side $u=1+t^2$ centimeters after $t$ seconds. Its area is $A=u^2$. Two links connect time and area. At $t=2$, each second changes the side at 4 centimeters per second, and each extra centimeter of side changes area locally at 10 square centimeters per centimeter. The combined rate is $10 dot 4=40$ square centimeters per second.

#plate[
  #image("../art/calculus-chain.svg", width: 96%, alt: "Two rows follow x through g to u and through f to y. The second row adds h, k and delta y at the three successive stages.")
][The same input step $h$ produces a middle step $k$ and a final change $Delta y$. The two local scale factors multiply.]

#idea[Chain rule][
  If $u=g(x)$ is differentiable at $x$ and $y=f(u)$ is differentiable at $u=g(x)$, then
  $ (f(g(x)))'=f'(g(x))g'(x). $
  In rate notation this is $(dif y)/(dif x)=((dif y)/(dif u))((dif u)/(dif x))$. Evaluate each rate at its own input.
]

A tempting proof divides by $k=g(x+h)-g(x)$ and cancels it again. But $k$ might be zero even for nonzero $h$. We can avoid the issue with the local linear description. Write
$ f(u+k)-f(u)=k(f'(u)+r(k)), $
where $r(k)->0$ and $r(0)=0$. Divide by $h$ instead. As $h->0$, continuity of $g$ gives $k->0$, and $k/h->g'(x)$. The two factors therefore tend to the two rates in the rule.

#worked[Peel one layer at a time][
  For $y=sqrt(1+(3x-2)^4)$, read from outside inward. The square root contributes its derivative at the entire inside. The fourth power contributes another factor, then the linear expression contributes 3.
  $ y'=1/(2sqrt(1+(3x-2)^4)) dot 4(3x-2)^3 dot 3. $
  At $x=1$, this is $6/sqrt(2)=3sqrt(2)$. A missing inner factor would change the prediction by a factor of three.
]

== Reading a function backward

Suppose $f$ is continuous and strictly increasing or decreasing on an interval, with inverse $g$. At an interior point $a$ let $b=f(a)$. The inverse is continuous at $b$. Indeed, values at $a-d$ and $a+d$ for small $d>0$ lie on opposite sides of $b$. For outputs sufficiently near $b$, their inverse inputs must lie between $a-d$ and $a+d$.

If $f'(a)!=0$, put $x=g(y)$. As $y->b$, $x->a$. For $y!=b$ the corresponding $x$ differs from $a$, and
$ (g(y)-g(b))/(y-b)=(x-a)/(f(x)-f(a)) ->frac(1,f'(a)). $
The inverse rate is reciprocal at the *corresponding* points. For $f(x)=x^3$ and output 8, the original input is 2. The inverse slope is $1/(3 dot 2^2)=1/12$. At output zero the original slope vanishes and the inverse has a vertical tangent.

== Curves given by an equation

The circle $x^2+y^2=25$ contains two possible $y$ values above many $x$ values. Near $(3,4)$ the positive square-root branch is a differentiable function of $x$. We can differentiate the equation itself, treating $y$ as a changing quantity.

#worked[Implicit differentiation][
  Apply the chain rule to the $y^2$ term.
  $ 2x+2y y'=0, quad y'=-x/y. $
  At $(3,4)$ the slope is $-3/4$, perpendicular to the radius of slope $4/3$. At $(5,0)$ division by $y$ fails. Treating $x$ as a function of $y$ instead gives $(dif x)/(dif y)=-y/x=0$ there, so the tangent is vertical.
]

Implicit differentiation gives a necessary rate on a differentiable branch. Check that your point satisfies the original equation and examine any division by zero before interpreting the result.

== One derivative can lead to another

The second derivative $y''$ is the rate at which the first derivative changes. Along a smooth branch of the circle we found $x+y y'=0$. Differentiate again. This time the second term is a product, giving
$ 1+(y')^2+y y''=0. $
At $(3,4)$ we already know $y'=-3/4$. Therefore $y''=-(1+9/16)/4=-25/64$. The negative sign says that, near the point, moving right makes the slope more negative. On the lower arc at $(3,-4)$ the rate of change of slope has the opposite sign.

#practice[
+ Differentiate $(5x^2-3)^6$. Evaluate at $x=1$.
+ Find the derivative of $1/(1+x^2)^2$ by treating the outer function as a negative power.
+ The function $f(x)=x^3+x$ is strictly increasing. Find the derivative of its inverse at output 10.
+ On $x^2+x y+y^2=7$, find $y'$ at $(1,2)$. Verify that the equation describes a differentiable branch there by solving the quadratic in $y$.
+ Suppose $g(x)=x^2$ and $f(u)=3u+1$. At $x=0$, how do the middle increment and the full difference quotient behave? What step would fail for a constant $g$?
][
+ The outer rate is $6(5x^2-3)^5$ and the inner rate is $10x$, giving $60x(5x^2-3)^5$. At 1 the result is $60 dot 2^5=1920$.
+ Write $(1+x^2)^(-2)$. The rate is $-2(1+x^2)^(-3) dot 2x=-4x/(1+x^2)^3$.
+ Because $f(2)=10$, use $f'(2)=3 dot 4+1=13$. The inverse slope is $1/13$.
+ We have $1+2+4=7$. Differentiate to get $2x+y+x y'+2y y'=0$. Thus $y'=-(2x+y)/(x+2y)=-4/5$. The branch $y=(-x+sqrt(28-3x^2))/2$ has positive radicand nearby and gives 2 at 1.
+ At zero the middle increment is $h^2$. The full quotient is $3h^2/h=3h$, tending to zero. For a constant inner function the middle increment vanishes for all $h$, so dividing by it would be invalid. The local linear proof still gives derivative zero.
]

= Turning angles into rates

A point moves around a unit circle. Its coordinates at angle $x$ are $(cos x,sin x)$. Imagine standing at the rightmost point and taking a very short counterclockwise step along the circle. Almost all of the motion goes upward. The derivative of sine at zero should reflect how the angle measures the length of that step.

== A small angle measured in radians

A radian measures arc length divided by radius. On a unit circle the angle $h$ in radians equals the arc length. A full revolution measures $2pi$. A sector of angle $h$ occupies the fraction $h/(2pi)$ of the disk and therefore has area $h/2$.

#plate[
  #image("../art/calculus-radian.svg", width: 94%, alt: "A unit radius sweeps from A to P through angle h. Chord A P lies inside the arc. The line from A up to Q is tangent at A.")
][For $0<h<pi/2$, the triangle $O A P$ lies inside the sector, which lies inside triangle $O A Q$. The vertical tangent through $A$ meets the ray $O P$ at $Q$.]

All three figures have the same center angle. The inner triangle with base one has height $sin h$. The outer triangle with base one has height $tan h$. Comparing areas and multiplying by two gives
$ sin h <= h <= tan h. $
Since $cos h>0$, we obtain $cos h<= (sin h)/h <=1$. The estimate $abs(sin h)<=abs(h)$ near zero and the identity $1-cos h=2sin^2(h/2)$ show that $cos h->1$. Squeezing now gives
$ lim_(h->0) (sin h)/h = 1. $
The quotient is even, so the negative side agrees. The same identity bounds $abs(1-cos h)$ by $h^2/2$, proving $(cos h-1)/h->0$.

== Move the starting angle

Use the sine addition formula to take a difference quotient from any $x$.
$ (sin(x+h)-sin x)/h $
$ = sin x dot (cos h-1)/h + cos x dot (sin h)/h. $
The first term tends to zero and the second tends to $cos x$. The cosine addition formula gives a similar expression with a minus sign on the sine term.

#idea[Trigonometric derivatives][
  With angles in radians,
  $ (sin x)'=cos x, quad (cos x)'=-sin x. $
  Using $tan x=(sin x)/(cos x)$ in the quotient rule gives $(tan x)'=1/(cos^2 x)$ wherever $cos x!=0$.
]

#worked[What changes if a dial uses degrees?][
  A reading of $t$ degrees corresponds to $(pi t)/180$ radians. The vertical coordinate is $y(t)=sin((pi t)/180)$. The chain rule gives
  $ y'(t)=pi/180 cos((pi t)/180). $
  At zero the vertical rate is about $0.01745$ per degree. Each degree advances a much shorter arc than one radian.
]

== Recover an angle from a measurement

The inverse function $arcsin x$ chooses the angle in $[-pi/2,pi/2]$ whose sine is $x$. For $-1<x<1$, its cosine is positive and equals $sqrt(1-x^2)$. The inverse derivative rule gives
$ (arcsin x)'=1/sqrt(1-x^2). $
For $arctan x$ the chosen angle lies strictly between $-pi/2$ and $pi/2$. Since $1/(cos^2 y)=1+tan^2 y$, the inverse rate is $1/(1+x^2)$ at every real $x$.

#worked[Vertical motion of a wheel marker][
  A marker has height $H(t)=2+1.5sin(4t)$ meters, where $t$ is in seconds. Its vertical velocity is $H'(t)=6cos(4t)$ and its acceleration is $H''(t)=-24sin(4t)$. At $t=pi/8$, the height is 3.5 meters, the vertical velocity is zero, and the acceleration is $-24$ meters per second squared. A zero velocity at the top is compatible with a downward acceleration.
]

== Where does angle recovery become delicate?

A sensor measures the vertical coordinate $u$ of a unit arm on its right-hand semicircle. An operator estimates the angle using $arcsin u$. Near $u=0$, the derivative is 1, so an error of 0.001 in height gives about 0.001 radian in angle. At $u=0.96$ the derivative is $1/0.28$, so the same height error gives about 0.00357 radian.

There is a geometric reason. Near the top, most of a small rotation is horizontal. The measured height changes very little. Recovering the angle from that small change amplifies measurement errors. A sensor that measures the horizontal coordinate there would respond more strongly to the rotation.

#practice[
+ Derive the cosine derivative directly from the angle addition formula.
+ Differentiate $F(x)=x^2 sin(3x)$ and find $F'(pi/3)$.
+ Find $lim_(x->0) (sin(5x))/(sin(2x))$. Explain the scale factor.
+ A dial measures turns, so one unit means one full revolution. What is the derivative of the unit-circle height with respect to turns at a quarter turn? At a half turn?
+ Differentiate $arctan(x^2)$ and $arcsin(2x)$. State where each derivative is finite.
][
+ The cosine difference quotient is $cos x dot (cos h-1)/h - sin x dot (sin h)/h$. The first quotient tends to zero and the second to one, giving $-sin x$.
+ Product and chain rules give $2x sin(3x)+3x^2 cos(3x)$. At $pi/3$ the sine vanishes and the cosine is $-1$, so the result is $-pi^2/3$.
+ For nonzero small $x$, write the quotient as $5/2$ times $((sin(5x))/(5x))/((sin(2x))/(2x))$. Both normalized quotients tend to one. The angular speeds leave their ratio $5/2$.
+ In turns the height is $sin(2pi t)$, with derivative $2pi cos(2pi t)$. At $t=1/4$ it vanishes, and at $t=1/2$ it equals $-2pi$ per turn.
+ The chain rule gives $(2x)/(1+x^4)$ for all real $x$ and $2/sqrt(1-4x^2)$ for $-1/2<x<1/2$. At the endpoints the inverse sine slope is unbounded.
]

= Rates linked by a constraint

A vessel is an inverted cone, six meters deep with an opening of radius three meters. Water flows in at $0.6$ cubic meters per minute. At the instant the depth reaches two meters, how fast is the water level rising? The same flow must cover a wider surface as the vessel fills.

#plate[
  #image("../art/calculus-cone.svg", width: 94%, alt: "A cone with its tip down has full height 6 meters and top radius 3 meters. The water surface at height h has radius r.")
][The shaded cross section is a smaller triangle similar to the full section. Depth $h$ and surface radius $r$ both vary with time.]

== Decide what changes together

The full cone has fixed dimensions. The water forms a cone with $r/h=3/6$, so $r=h/2$ for positive depth. Its volume is
$ V=1/3 pi r^2 h=pi/12 h^3. $
The relation holds throughout filling. Differentiate with respect to time, remembering that $h$ itself depends on time.
$ (dif V)/(dif t)=pi/4 h^2 (dif h)/(dif t). $
Only now put $h=2$. The flow is $0.6=pi (dif h)/(dif t)$, so the level rises at $0.6/pi$ meters per minute, about $0.191$.

#idea[An equation before a snapshot][
  First write a relation that stays true during the motion. Differentiate that relation with respect to the shared variable, usually time. Then use the readings for the requested instant. A changing height replaced too early by the number two would have derivative zero.
]

Notice that $(pi h^2)/4=pi r^2$ is the water surface area. A short rise adds roughly a layer with this area times the height change. The units also work. Volume per time divided by area gives length per time.

== One distance increasing while another falls

#worked[A camera focused on a passing actor][
  An actor walks along a straight line three meters from a fixed camera. Let $x$ be signed distance along the path from the point closest to the camera, and $s$ the distance from the actor to the lens. They satisfy $s^2=x^2+9$.

  The actor moves in the positive direction at $x'=2$ meters per second. Differentiating gives $2s s'=2x x'$, so $s'=(2x)/s$. At $x=-4$, $s=5$ and $s'=-8/5$ meters per second. At $x=4$ the rate is $8/5$. At $x=0$ the distance rate is zero even though the actor keeps walking.
]

A second operator turns the camera to follow the actor. Measure the signed angle $theta$ from the perpendicular to the path. Then $tan theta=x/3$. We can differentiate directly or solve for $theta=arctan(x/3)$. The latter gives
$ theta'= (x'/3)/(1+x^2/9)= (3x')/(9+x^2). $
At closest approach the turn rate reaches $2/3$ radian per second. Just when the focus distance changes least, the pointing angle changes fastest.

== A constraint with two moving inputs

A banner hangs from a straight cable between two points. The horizontal separation $x$ and the vertical separation $y$ both vary. Let $s$ denote the straight-line length. Since $s^2=x^2+y^2$,
$ s'=(x x'+y y')/s quad (s>0). $
At one instant $x=6$, $y=8$, $x'=2$, $y'=-1$ in meters and seconds. Then $s=10$ and $s'=(12-8)/10=0.4$ meter per second. The falling vertical separation offsets part of the growth in horizontal separation. Adding the two signed rates directly would ignore the cable's orientation.

#worked[Check a claimed answer][
  Someone predicts that doubling the depth in the conical vessel halves the rise rate. At fixed inflow the formula gives $h'=(4V')/(pi h^2)$. Doubling $h$ multiplies the surface area by four. The rise rate becomes one quarter of the previous rate. The exponent on the depth is decisive.
]

== Reverse the question

Suppose we want the water depth to rise steadily at $0.1$ meter per minute. The inflow must now vary with depth. Substitution gives $V'=(pi h^2)/40$ cubic meters per minute. At one meter of depth the pump supplies $pi/40$. At three meters it must supply nine times as much. State which quantity the controller holds constant before deciding whether a rate should grow or shrink.

#practice[
+ With inflow fixed at $0.6$ cubic meters per minute, find the water level rate in this vessel at depth 4 meters and compare with the rate at depth 2.
+ A circular patch has radius increasing at 3 centimeters per second. At radius 5 centimeters, find the rates of change of its area and circumference.
+ A 13-meter rigid pole leans against a vertical wall. Its base moves away from the wall at 2 meters per second. Find the rate of the top's height when the base is five meters from the wall.
+ For the moving actor, compute the signed turn rate at $x=-4$ and $x=4$. Explain why the two rates have the same sign while the focus rates have opposite signs.
+ A rectangular frame has fixed area 48 square meters. At width 8 meters its width is increasing at 0.5 meter per second. Find the height rate and the perimeter rate.
][
+ Substitute $h=4$ to get $h'=0.6/(4pi)=0.15/pi$ meters per minute. The area at the surface is four times as large as at depth two, giving a quarter of the rise rate.
+ Differentiate $A=pi r^2$ and $C=2pi r$. We get $A'=2pi dot 5 dot 3=30pi$ square centimeters per second and $C'=6pi$ centimeters per second.
+ If $x$ is the base distance and $y$ the height, $x^2+y^2=169$. At $x=5$, $y=12$. Since $x x'+y y'=0$, the height rate is $-5 dot 2/12=-5/6$ meter per second.
+ The angle rate is $6/(9+x^2)$, giving $6/25$ radian per second at both positions. The actor moves continuously toward larger signed angles. The distance first decreases and then increases.
+ Write $w h=48$. At $w=8$ the height is six. Then $0.5 dot 6+8h'=0$ gives $h'=-3/8$ meter per second. The perimeter rate is $2(0.5-3/8)=1/4$ meter per second.
]

= From local rates to global change

A camera covers eight meters in the positive direction in four seconds. Must its velocity have been exactly two meters per second at some instant? An average rate can be computed from two readings. The question is whether an instantaneous rate must match that average.

#plate[
  #image("../art/calculus-mean.svg", width: 96%, alt: "A straight line joins (0, 1) and (4, 9) on a parabola. A second straight line of the same slope touches the parabola at (2, 3).")
][For $s(x)=1+x^2/2$ on $[0,4]$, the secant has slope 2. The parallel tangent occurs at $x=2$.]

== What happens at a peak?

A local maximum at an interior point $c$ means $f(c)$ is at least as large as every sufficiently nearby value. For small positive $h$, the quotient $(f(c+h)-f(c))/h$ is nonpositive. For negative $h$ it is nonnegative. If both sides have one finite limit, that limit must be zero. The same argument with signs reversed applies to a local minimum.

This observation needs an interior point and differentiability. The graph of $abs(x)$ has a minimum at a corner. The function $x$ on $[0,1]$ has a maximum at the right endpoint. Neither situation forces a horizontal tangent. Conversely, $x^3$ has a horizontal tangent at zero with no extremum there.

#idea[Extreme value theorem][
  A continuous function on a closed, bounded interval $[a,b]$ attains both a largest and a smallest value. The word “attains” supplies actual points in the interval. On $(0,1)$ the function $x$ stays below 1 but has no largest value.
]

Here is a reason the theorem works. Any infinite list of points in $[a,b]$ has a convergent subsequence with limit in the interval. A subsequence selects infinitely many entries in their original order. Repeatedly halve the interval, keeping a closed half containing infinitely many terms. Pick a later term inside each successive half. The widths shrink to zero, trapping the chosen terms at one limiting point.

If $f$ were unbounded above, we could pick $x_n$ with $f(x_n)>n$. A convergent subsequence of inputs would have outputs tending by continuity to a finite value, a contradiction. Now let $M$ be the least upper bound of the outputs. Choose $x_n$ with $f(x_n)>M-1/n$. A convergent subsequence gives a point where continuity forces the value $M$. Apply the argument to $-f$ for the minimum.

== Flatten the secant

#worked[Rolle's theorem][
  Suppose $f$ is continuous on $[a,b]$, differentiable on $(a,b)$, and $f(a)=f(b)$ with $a<b$. If the function is constant, every interior rate is zero. Otherwise some value lies above or below the common endpoint height. The corresponding maximum or minimum must occur inside the interval, where the derivative vanishes.
]

For different endpoint heights, subtract the secant line. Put $m=(f(b)-f(a))/(b-a)$ and let $g(x)=f(x)-f(a)-m(x-a)$. Now $g(a)=g(b)=0$. Rolle's theorem gives $g'(c)=0$ somewhere inside, so $f'(c)=m$.

#idea[Mean value theorem][
  If $f$ is continuous on $[a,b]$ and differentiable on $(a,b)$, with $a<b$, some $c$ strictly between the endpoints satisfies
  $ f(b)-f(a)=f'(c)(b-a). $
]

With these assumptions the answer to the camera question is yes. The argument does not require continuous velocity. A position continuous on the closed interval and differentiable throughout the open interval suffices.

== Put a bound on every possible change

If $abs(f')<=K$ throughout an interval, the theorem yields
$ abs(f(y)-f(x))<=K abs(y-x). $
A derivative bound becomes a guarantee over a finite distance. For example, $abs(cos x)<=1$ gives $abs(sin y-sin x)<=abs(y-x)$ for angles in radians. If $f'>0$ throughout, then $f(y)>f(x)$ whenever $y>x$. If $f'=0$ throughout, every pair of values agrees and $f$ is constant on that interval.

#worked[Can two formulas have the same derivative?][
  Suppose $F'=G'$ on an interval. The derivative of $F-G$ vanishes throughout its interior, so $F-G$ is constant there. If the functions are continuous at included endpoints the same constant extends to them. One common value anywhere then forces equality throughout. On a domain with gaps, constants can differ on separate intervals.
]

#practice[
+ Find all points guaranteed by the mean value theorem for $f(x)=x^2$ on $[1,5]$.
+ Explain which hypothesis fails for $f(x)=abs(x)$ on $[-1,1]$. Does any derivative there equal the secant slope?
+ A differentiable position has velocity between 3 and 5 meters per second during a seven-second interval. Bound its displacement.
+ Prove $abs(sqrt(x)-sqrt(y))<=abs(x-y)/4$ for $x,y>=4$.
+ Construct a function on the nonzero real numbers whose derivative vanishes everywhere on its domain but which has two different values. Explain why this is consistent with the theorem.
][
+ The secant slope is $(25-1)/4=6$. Solve $2c=6$ to get $c=3$, the only solution in the interval.
+ The corner at zero prevents differentiability throughout the open interval. The secant slope is zero and the available derivatives are $-1$ and 1, so none matches it.
+ The displacement is seven times a velocity at an intermediate time. It lies between 21 and 35 meters, including the boundaries.
+ If $x=y$ both sides vanish. Otherwise the derivative $1/(2sqrt(t))$ is at most $1/4$ between the inputs. The mean value bound gives the result.
+ Set $f(x)=-1$ for $x<0$ and $f(x)=1$ for $x>0$. Each point has a neighborhood on which $f$ is constant. Any interval joining a negative input to a positive one includes the missing zero, so the theorem cannot compare across the gap.
]

= Shape and the best possible design

A graphing window can hide an important turn. Start with $f(x)=x^3-3x$. Before plotting any points, predict where the graph should rise, where it should fall, and where it should change its bend.

== Make a sign chart

Factor $f'(x)=3(x-1)(x+1)$. The derivative vanishes at $-1$ and 1. These two values divide the real line into three intervals. On each interval both factors keep their signs. Testing one point in each therefore describes the whole interval.

#plate[
  #table(columns: 4,
    table.header([Interval], [$x< -1$], [$-1<x<1$], [$x>1$]),
    [Sign of $f'$], [$+$], [$-$], [$+$],
    [Motion], [Rising], [Falling], [Rising],
  )
][The mean value theorem turns the derivative signs into comparisons between function values.]

The function reaches a local maximum of 2 at $x=-1$ and a local minimum of $-2$ at $x=1$. Neither is a global extremum on the whole real line. The cubic eventually grows above or falls below any fixed level.

#plate[
  #image("../art/calculus-shape.svg", width: 94%, alt: "The curve rises to a peak at (minus 1, 2), descends through zero to a valley at (1, minus 2), then rises again.")
][The horizontal tangents mark turns. At the origin the graph changes its bend while it is still decreasing.]

== Slope and bend describe different things

When $f'$ increases, the graph is *concave up*. A positive second derivative guarantees this by the mean value theorem applied to $f'$. A negative second derivative gives a decreasing slope and a graph *concave down*. For the cubic, $f''(x)=6x$. At negative inputs the graph bends downward. At positive ones it bends upward. The change at zero gives an inflection point.

The condition $f''(c)=0$ points to a possible inflection. Check whether the bend changes. For $x^4$, the second derivative $12x^2$ is zero at the origin and positive on both sides, with no change in concavity.

#idea[Find an absolute extremum on a closed interval][
  For a continuous function, collect the endpoints and all interior critical points, meaning points where the derivative vanishes or fails to exist. Compare the function values at all candidates. When many candidates occur, use monotonicity to organize the comparison.
]

#worked[Which peak wins?][
  On $[-2,3]$ the cubic has candidate values
  $ f(-2)=-2, quad f(-1)=2, quad f(1)=-2, quad f(3)=18. $
  The largest is 18 at the right endpoint. The smallest is $-2$ at two different points. A local sign change alone would have missed an endpoint winner and a tie.
]

== Design an open box

A sheet is 24 centimeters long and 12 wide. Cut equal squares of side $x$ from the four corners and fold the edges upward. What cut makes the largest volume? Treat the sheet as having negligible thickness.

#plate[
  #image("../art/calculus-box.svg", width: 95%, alt: "Squares of side x are cut from all four corners of a 24 by 12 centimeter sheet. The folded base measures 24 minus 2x by 12 minus 2x.")
][The cuts remove twice their side from each base dimension. The folded height equals one cut side.]

The base measures $24-2x$ by $12-2x$, so
$ V(x)=x(24-2x)(12-2x)=288x-72x^2+4x^3. $
A working box needs $0<x<6$. Include the two collapsed designs with volume zero for the comparison. The function is now continuous on a closed interval.

#worked[Select the admissible root][
  Differentiate and factor out the common 12.
  $ V'(x)=12(x^2-12x+24). $
  Solving the quadratic gives $x=6 plus.minus 2sqrt(3)$. The larger value exceeds 6, so it would give a negative base dimension. The smaller, about 2.536 centimeters, is the only interior candidate.

  Both endpoint volumes are zero, whereas this candidate gives a positive volume. It must be the absolute maximum. Substituting the exact cut gives $192sqrt(3)$ cubic centimeters, about 332.55.
]

If a workshop permits only whole-centimeter cuts, inspect nearby legal choices. The derivative is positive before the continuous optimum and negative after it, so 2 and 3 are the only contenders. The volumes are $2 dot 20 dot 8=320$ and $3 dot 18 dot 6=324$. A three-centimeter cut wins. Comparing legal neighbors is safer than assuming that ordinary rounding maximizes every objective.

#practice[
+ Find the increasing and decreasing intervals of $x^3-12x$. Classify the stationary points.
+ For $f(x)=x^4-6x^2$, find all points where concavity changes. Give their coordinates.
+ Find both absolute extrema of $abs(x-2)$ on $[-1,4]$. Include the point where the derivative fails.
+ A rectangle has perimeter 40 meters. Which dimensions maximize its area? Justify global optimality.
+ For a square sheet of side $a>0$, solve the open-box design problem in terms of $a$. What fraction of the sheet area becomes the base?
][
+ The derivative is $3(x-2)(x+2)$. It is positive for $x< -2$ and $x>2$, negative between. Thus $(-2,16)$ is a local maximum and $(2,-16)$ a local minimum.
+ The second derivative is $12x^2-12$. Its signs are positive, negative, positive across $-1$ and 1. The two inflection points are $(-1,-5)$ and $(1,-5)$.
+ The corner at 2 gives zero. The endpoints give 3 and 2 respectively. The minimum is zero at 2 and the maximum is 3 at $-1$.
+ A width $x$ leaves length $20-x$, so $A=x(20-x)$ for $0<=x<=20$ including the collapsed endpoints. The only stationary point is $x=10$. It gives 100 square meters, while both endpoints give zero. A square of side 10 wins.
+ We have $V=x(a-2x)^2$ and $V'=(a-2x)(a-6x)$. The only interior stationary point is $a/6$, giving positive volume against zero at the endpoints. The base has side $2a/3$, so it occupies $4/9$ of the sheet area.
]

= Using a slope to find a root

A rail system must stop when a sensor reading of $x^2$ reaches 2. Bisection narrows the possible inputs by repeated halving. A derivative gives a second tool. Near a reasonable trial value, replace the graph by its tangent and ask where the tangent would hit the target.

#plate[
  #image("../art/calculus-newton.svg", width: 95%, alt: "The tangent rises from its x-intercept at 1.5 to the point (2, 2). The curve crosses the axis slightly farther left.")
][Subtract the target first. The tangent to $f(x)=x^2-2$ at 2 meets the horizontal axis at 1.5, closer to the positive zero.]

== Newton's method

Let $x_n$ be the current estimate of a zero of $f$. The tangent predicts zero when
$ 0=f(x_n)+f'(x_n)(x-x_n). $
If $f'(x_n)!=0$, solving for $x$ gives the next trial.

#idea[Newton update][
  $ x_(n+1)=x_n-frac(f(x_n),f'(x_n)). $
  A large reading relative to the slope calls for a large correction. The calculation is useful while the tangent is a good local model over the proposed step.
]

#worked[One error estimate without knowing the root][
  For $f(x)=x^2-2$ the new estimate is $(x_n+2/x_n)/2$. Starting at 2 gives $3/2$, then $17/12$, then $577/408$. At the third trial after the start,
  $ (577/408)^2-2=1/166464. $
  Both the true root and this trial lie between 1 and 2, where $f'(x)=2x>=2$. The mean value theorem gives
  $ abs(x_3-sqrt(2))<=abs(f(x_3))/2=1/332928. $
  The residual, the value left over after inserting the estimate, becomes a distance bound because we also control the slope.
]

The error drops especially fast here. Write $s=sqrt(2)$. For a positive trial,
$ x_(n+1)-s=(x_n-s)^2/(2x_n). $
Once the trial lies above $s$, the next one does too and the error is at most the square of the current error divided by $2s$. An error of 0.01 then falls below 0.00004 in one step.

== When an iteration returns to its start

For $f(x)=x^3-2x+2$, starting at zero gives $x_1=0-2/(-2)=1$. At 1 both function and derivative equal one, so the next trial is zero. The method cycles forever. Yet $f(-2)=-2$ and $f(-1)=3$ bracket a root. A useful strategy keeps such a bracket, tests whether a tangent step stays safely inside, and uses a midpoint cut whenever the proposed step is unsuitable.

== Comparing two rates near a common zero

The same idea of turning a difference into a derivative helps with limits. Suppose $f(a)=g(a)=0$, both functions are continuous at $a$ and differentiable on a right-hand interval, and $g'$ never vanishes there. For a nearby $x>a$, the mean value theorem ensures $g(x)!=0$. Consider
$ H(t)=f(t)g(x)-g(t)f(x) $
with $x$ held fixed. Since $H(a)=H(x)=0$, Rolle's theorem gives $c$ between $a$ and $x$ such that $f'(c)g(x)=g'(c)f(x)$. Consequently
$ frac(f(x),g(x))=frac(f'(c),g'(c)). $

#worked[A zero-over-zero rule][
  If $frac(f'(t),g'(t))$ tends to a finite limit as $t->a^+$, the same limit holds for $frac(f(x),g(x))$, since the intermediate $c$ approaches $a$ as well. The left side works in exactly the same way. This is the finite common-zero case of l'Hôpital's rule.

  For $(1-cos x)/x^2$ at zero, both functions vanish there. Off zero the denominator derivative is nonzero. The derivative ratio is $(sin x)/(2x)$, which tends to $1/2$. The original ratio has the same limit.
]

This rule compares two separate derivatives. Applying the quotient rule would answer a different question. Check the common zero before using the comparison. For $(1+x)/(2+x)$ at zero the ratio of derivatives is 1, while direct substitution gives $1/2$.

#practice[
+ Take two Newton steps for $x^2-5=0$ starting at $x_0=2$. Give exact fractions.
+ If a known root $r$ and your trial $x$ lie in an interval with $abs(f')>=0.4$, how small must $abs(f(x))$ be to ensure $abs(x-r)<0.001$?
+ Explain what happens to Newton's formula for $f(x)=x^3-1$ at the trial zero. Find a better start using the interval $[0,2]$.
+ Evaluate $lim_(x->0) (tan x-x)/x^3$ by comparing derivatives once and using a standard trigonometric limit.
+ For $f(x)=(x-3)^2$, show exactly how a Newton step changes the error for a trial different from 3. Compare its behavior with the square-root example.
][
+ The update is $(x_n+5/x_n)/2$. From 2 this gives $9/4$. Next $(9/4+20/9)/2=161/72$.
+ The mean value theorem gives $abs(f(x))>=0.4abs(x-r)$. Thus a residual below $0.0004$ guarantees the desired accuracy.
+ The derivative $3x^2$ vanishes at zero, while the reading is $-1$. The tangent is horizontal and misses the axis. The bracket endpoints give opposite signs and their midpoint 1 is the exact root.
+ Both numerator and denominator vanish. Off zero the derivative ratio is $(1/(cos^2 x)-1)/(3x^2)=(tan x)^2/(3x^2)$. Since $(tan x)/x$ tends to one, the limit is $1/3$.
+ Subtract $(x-3)^2/(2(x-3))=(x-3)/2$ from the trial. The signed error becomes $(x-3)/2$, half its old value. Here the derivative at the root is zero and the error decreases by a fixed factor, unlike the squared-error estimate for $sqrt(2)$.
]

= Rebuilding a total from slices

A cart's velocity is $v(t)=t^2$ meters per second for $0<=t<=1$. Given only the velocity rule, how far does the cart travel? Multiplying the final velocity by the whole second overcounts all the earlier, slower motion. Instead, break the second into short pieces over which one velocity is a useful estimate.

#plate[
  #image("../art/calculus-riemann.svg", width: 96%, alt: "On the time interval from 0 to 1, rectangles touch the rising curve at their upper left corners in one panel and upper right corners in the other.")
][The same increasing velocity curve with four equal time intervals. Left readings underestimate the displacement, and right readings overestimate it.]

== Start with a bracket

Each interval has width $1/4$ second. A velocity reading times that width has units of meters. Using the four left readings gives
$ L_4=1/4 (0^2+(1/4)^2+(2/4)^2+(3/4)^2)=14/64. $
The right sum is $R_4=(1+4+9+16)/64=30/64$. These values are still far apart. What if we use $n$ intervals?

The left and right sums share every interior reading. Their difference is the width times the difference of the two outer readings.
$ R_n-L_n=1/n (1^2-0^2)=1/n. $
For any desired accuracy, enough intervals will trap the displacement between two estimates as close as we like.

#worked[Evaluate the limiting number][
  With right endpoints $k/n$, the sum becomes
  $ R_n=1/n^3 sum_(k=1)^n k^2. $
  To find the square sum, add the identities $(k+1)^3-k^3=3k^2+3k+1$ from 1 to $n$. The left side collapses to $(n+1)^3-1$. Pairing terms gives $sum_(k=1)^n k=n(n+1)/2$. Solving for the square sum yields
  $ sum_(k=1)^n k^2=(n(n+1)(2n+1))/6. $
  Thus $R_n=(1+1/n)(2+1/n)/6 ->1/3$. The left sums have the same limit. The displacement is one third of a meter.
]

== Let the slices vary

Take a partition $a=x_0<x_1<dots.c<x_n=b$. Its $i$th width is $Delta x_i=x_i-x_(i-1)$. Choose a sample $t_i$ anywhere in that subinterval. A *Riemann sum* is
$ sum_(i=1)^n f(t_i) Delta x_i. $
The mesh is the largest width. Increasing the number of slices while leaving one wide slice untouched would not force the mesh toward zero.

#idea[Definite integral][
  If every such sum approaches the same number as the mesh tends to zero, independent of the partitions and samples, that number is written
  $ integral_a^b f(x) dif x. $
  The limits $a,b$ specify the interval. The symbol $dif x$ tells us which variable supplies the widths. We call $f$ the integrand.
]

Continuous functions on a closed interval have this property. Here is the heart of the argument. For any tolerance on the heights, one sufficiently small width works everywhere on the interval. Otherwise there would be pairs of points getting arbitrarily close whose heights stayed apart by at least that tolerance. Extract a convergent subsequence from the first points as in the extreme value theorem. The matching second points approach the same limit, contradicting continuity.

With such a width, sums made from the highest and lowest values in each slice differ by at most the height tolerance times $b-a$. Any two sufficiently fine sums can be compared with a sum over the combined partition. Subdividing a slice changes each sampled height by at most that same tolerance, so all fine sums become arbitrarily close. Completeness of the real numbers supplies their common limit.

== Signed area and physical distance

If $f$ is negative, the corresponding rectangles contribute negative amounts. A definite integral measures signed accumulation. For a velocity $v(t)=t-1$ on $[0,3]$, the triangle below the axis has area $1/2$, and the triangle above has area 2. The net displacement is $2-1/2=3/2$ meters. Distance traveled is $2+1/2=5/2$ meters, obtained by integrating $abs(v)$.

#worked[Does integrating velocity recover position?][
  If $s'(t)=v(t)$ is continuous, apply the mean value theorem on each time slice. For some sample $t_i$ in that slice, the position change equals $v(t_i) Delta t_i$. Adding the changes gives $s(b)-s(a)$ exactly. These sums must tend to the velocity integral as the mesh shrinks. The integral therefore equals the position change.
]

#practice[
+ Use three equal parts to find the left and right sums of $f(x)=2x+1$ on $[0,3]$. Find the exact integral by geometry.
+ For an increasing function on $[a,b]$, prove the difference between the right and left sums with $n$ equal subintervals is $(b-a)(f(b)-f(a))/n$.
+ A velocity is $2-t$ meters per second from $t=0$ to $t=5$. Find displacement and total distance.
+ Describe partitions of $[0,1]$ with more and more pieces but mesh always $1/2$. Show why using the two different endpoints of the wide slice matters for $f(x)=x$.
+ Use right sums and the square-sum identity to compute $integral_0^2 x^2 dif x$. Explain the factor relative to the integral on $[0,1]$.
][
+ Widths are one. Left readings give $1+3+5=9$ and right readings give $3+5+7=15$. The trapezoid has parallel sides 1 and 7 and width 3, so its area is $3(1+7)/2=12$.
+ The common width is $(b-a)/n$. On subtracting the two sums, every interior value cancels. The surviving difference is the width times $f(b)-f(a)$.
+ The graph gives a triangle of area 2 above the axis to $t=2$, followed by one of area $9/2$ below it. Displacement is $2-9/2=-5/2$ meters and distance is $2+9/2=13/2$ meters.
+ Keep $[0,1/2]$ intact and subdivide the other half into $n$ equal pieces. On the first slice the endpoint contributions are zero and $1/4$. Even with identical choices on the remaining slices the sums differ by $1/4$ for every $n$.
+ The width is $2/n$ and the right readings are $(2k/n)^2$. Their sum times the width is $8/n^3 sum_(k=1)^n k^2$, tending to $8/3$. Doubling the interval doubles the widths and quadruples the squared heights.
]

= The fundamental theorem

On a long exposure, a sensor collects light at a changing rate $f(t)$. A display reports the total collected from opening time $a$ up to the current time $x$. How fast is the displayed total changing? The question sounds circular until we notice that the total itself is a new function.

== A moving boundary

Define $A(x)=integral_a^x f(t) dif t$ for continuous $f$. Splitting a sum into adjacent groups gives the additivity of integrals over adjacent intervals. For $h>0$ this means
$ A(x+h)-A(x)=integral_x^(x+h) f(t) dif t. $

#plate[
  #image("../art/calculus-strip.svg", width: 96%, alt: "The area under a rising graph from a to x gains a strip between x and x plus h. Its height lies between the two endpoint readings.")
][Only a strip of width $h$ is added. Dividing its signed area by $h$ gives the average height there.]

The smallest and largest values of $f$ on that narrow interval bound the average height. By continuity, both values become arbitrarily close to $f(x)$ as $h$ tends to zero. For negative $h$ the removed strip and the increment both carry a minus sign. The same bounds hold for the average over the interval to the left.

#idea[Fundamental theorem of calculus][
  For continuous $f$ on $[a,b]$, the accumulation function $A$ satisfies $A'(x)=f(x)$ at every interior point. If $F$ is any antiderivative of $f$, so that $F'=f$ and $F$ is continuous up to the endpoints, then
  $ integral_a^b f(x) dif x=F(b)-F(a). $
]

The moving-strip argument proves the first statement. For the second, $F-A$ has derivative zero throughout the interior. It is constant by the mean value theorem. Both functions extend continuously to the endpoints, since bounded heights give $abs(A(y)-A(x))<=M abs(y-x)$ when $abs(f)<=M$. With $A(a)=0$ the constant equals $F(a)$. Putting $x=b$ yields the evaluation formula.

== Learn the return trip

An *indefinite integral* denotes the whole family of antiderivatives on an interval. For example,
$ integral (3x^2-2x+4) dif x=x^3-x^2+4x+C. $
Differentiation verifies the result. The arbitrary constant $C$ captures all possible starting heights. In a definite integral that constant cancels. We use $[F(x)]_a^b$ as shorthand for $F(b)-F(a)$.

#worked[Reverse a motion record][
  A cart begins at position 7 meters. Its velocity for $0<=t<=3$ is $3t^2-2t+4$ meters per second. Then
  $ s(t)=7+integral_0^t (3u^2-2u+4) dif u $
  $ =7+t^3-t^2+4t. $
  At three seconds its position is $7+27-9+12=37$ meters. Its change in position is 30 meters. The velocity stays positive because $3t^2-2t+4=3(t-1/3)^2+11/3$, so this change is also the distance traveled.
]

The integer power rule gives $integral x^n dif x=x^(n+1)/(n+1)+C$ for integers $n!=-1$ on intervals of definition. For $n=-1$ the proposed denominator vanishes. A special antiderivative will emerge from an area under a hyperbola.

== When both boundaries move

Define the integral with reversed limits by $integral_b^a f=-integral_a^b f$. This makes adjacent-interval addition work in either direction. The derivative of an accumulation with a changing endpoint uses the chain rule.

#worked[An interval that changes length][
  For $B(x)=integral_x^(x^2) cos(t^2) dif t$, let $A(u)=integral_0^u cos(t^2) dif t$. Then $B(x)=A(x^2)-A(x)$, so
  $ B'(x)=2x cos(x^4)-cos(x^2). $
  The first term measures the moving upper boundary. The second subtracts what is lost at the lower boundary. At $x=1$ the interval has zero length, yet $B'(1)=cos 1$.
]

== Average values

Divide total accumulation by interval length to get the average value $f_"avg"=(integral_a^b f(x) dif x)/(b-a)$. For a continuous function this number lies between the minimum and maximum, so the intermediate value theorem guarantees it is attained. On $[0,2]$ the average of $x^2$ is $(8/3)/2=4/3$. The value at the midpoint is only 1. Equal-width sampling motivates the average and explains why the endpoints alone rarely determine it.

#practice[
+ Evaluate $integral_1^3 (2x^3-4x+1) dif x$.
+ Find all functions $F$ with $F'(x)=cos x-2sin x$. Which has $F(0)=5$?
+ Find the derivative of $H(x)=integral_(2x)^(x^3) sqrt(1+t^4) dif t$.
+ Find the average value of $sin x$ on $[0,pi]$. Explain why it lies strictly between zero and one.
+ Sketch the rise and fall of $A(x)=integral_0^x (t-1)(t-3) dif t$ on $[0,4]$. Locate the absolute maximum, checking endpoints.
][
+ An antiderivative is $x^4/2-2x^2+x$. It takes values $51/2$ at 3 and $-1/2$ at 1, giving 26.
+ The family is $sin x+2cos x+C$, verified by differentiation. At zero the value is $2+C$, so $C=3$ fits.
+ The upper boundary contributes $3x^2 sqrt(1+x^12)$ and the lower contributes $-2sqrt(1+16x^4)$. Their sum is $H'(x)$.
+ Integrate $sin x$ with antiderivative $-cos x$ to get 2. The average is $2/pi$, strictly between zero and one since $pi>2$.
+ The derivative is positive on $(0,1)$, negative on $(1,3)$, then positive on $(3,4)$. We have $A=x^3/3-2x^2+3x$. Values at $0,1,3,4$ are $0,4/3,0,4/3$. Both 1 and 4 maximize the accumulation.
]

= A logarithm made from area

What function has derivative $1/x$ for positive $x$? The power rule fails to supply one, but the fundamental theorem gives a direct construction. Define
$ ln x=integral_1^x 1/t dif t, quad x>0. $
Then $ln 1=0$ and $(ln x)'=1/x$. The function is strictly increasing. It is negative between zero and one because the integration direction is reversed.

#plate[
  #image("../art/calculus-log.svg", width: 95%, alt: "The graph of one over t drops through heights 1, one half and one quarter at t equal to 1, 2 and 4. Two adjacent areas are shaded.")
][The height of the right-hand region is compressed while its width is stretched. The areas from 1 to 2 and from 2 to 4 agree.]

== Multiplication becomes addition

Fix $a>0$. Compare $ln(a x)$ with $ln x$ by differentiating their difference.
$ (ln(a x)-ln x)'=a/(a x)-1/x=0. $
The difference is constant on the positive axis. At $x=1$ it equals $ln a$. Thus
$ ln(a x)=ln a+ln x. $
It follows that $ln(1/x)=-ln x$ and, for integers $n$, $ln(x^n)=n ln x$. Every doubling adds $ln 2$, a strictly positive number. The values at $2^n$ therefore grow without bound. At $2^(-n)$ they fall without bound. Continuity now ensures that the logarithm takes every real value exactly once.

#idea[The natural exponential][
  Let $exp x$ be the inverse of $ln x$, and write $e=exp 1$ and $e^x=exp x$. Then $ln(e^x)=x$ for every real $x$, and $e^(ln x)=x$ for $x>0$. The inverse derivative rule gives
  $ (e^x)'=1/(1/e^x)=e^x. $
  Exponentials turn addition into multiplication, since $ln(e^u e^v)=u+v$ implies $e^u e^v=e^(u+v)$.
]

This construction agrees with repeated multiplication for integer exponents. For a general positive base $b$, define $b^x=e^(x ln b)$. Differentiation gives $(b^x)'=b^x ln b$. Holding the exponent fixed instead, for $x>0$ and any real $p$,
$ (x^p)'=(e^(p ln x))'=x^p p/x=p x^(p-1). $
These two rules answer different questions. Which quantity varies in $3^x$? Which varies in $x^3$?

== When both base and exponent change

#worked[Differentiate a moving power][
  For $y=x^x$ on $x>0$, take a logarithm and differentiate $ln y=x ln x$.
  $ y'/y=ln x+1, quad y'=x^x (ln x+1). $
  At $x=1$ the derivative is 1. The rate changes sign from negative to positive at $x=e^(-1)$, giving a minimum there.
]

On an interval where $u(x)!=0$, the derivative of $ln abs(u(x))$ is $frac(u'(x),u(x))$. On a negative branch differentiate $ln(-u(x))$ and cancel both minus signs. Thus
$ integral 1/x dif x=ln abs(x)+C $
on either side of zero. The constants can differ on the two sides. The function $1/x$ remains undefined at zero, so an interval crossing zero needs separate analysis.

== A signal with a half-life

#worked[Reconstruct a decay law][
  A signal is modeled by $S(t)=80e^(-k t)$ for $t>=0$, with $t$ in minutes. It falls to 40 after six minutes. Taking logarithms in $e^(-6k)=1/2$ gives $k=(ln 2)/6$ per minute. The rule can also be written $S(t)=80 dot 2^(-t/6)$.

  Differentiation gives $S'=-k S$. The same fraction of the remaining signal is lost per unit time in the instantaneous sense. For a threshold of 5, solve $80 dot 2^(-t/6)=5$. Four halvings take 24 minutes.
]

If the number in an exponential has units, check your model. In the signal equation the product $k t$ is dimensionless. The logarithm used a ratio $40/80$, also dimensionless, so the numerical answer for the decay constant transforms correctly when the clock units change.

== A familiar limit returns

Apply the derivative of $ln x$ at 1. It gives $lim_(h->0) (ln(1+h))/h=1$. With $h=1/n$ we have $ln((1+1/n)^n)=n ln(1+1/n)->1$. Taking the continuous exponential shows $(1+1/n)^n->e$. The area construction and the limit of repeated small multiplications describe the same number.

#practice[
+ Differentiate $e^(3x^2-1)$, $5^x$, and $x^5$. State the varying input in each power.
+ Differentiate $ln abs(2x-7)$ and state where the derivative exists.
+ Evaluate $integral_2^8 1/x dif x$ and express it as a multiple of $ln 2$.
+ Find the minimum of $e^x-2x$ on the real line. Explain why the stationary point gives a global minimum.
+ A recording fades according to $I(t)=I_0 e^(-k t)$, where $I_0>0$. It retains 70% of its starting intensity after five seconds. Find the time to reach 10% and the instantaneous fractional rate $I'/I$.
][
+ Chain and power rules give $6x e^(3x^2-1)$, $5^x ln 5$, and $5x^4$. The exponents vary in the first two and the base in the last.
+ The derivative is $2/(2x-7)$ wherever $x!=7/2$. On the negative branch both signs introduced by the absolute value cancel.
+ The integral equals $ln 8-ln 2=ln 4=2ln 2$ by the product law.
+ The derivative $e^x-2$ vanishes just at $ln 2$ and changes from negative to positive there. The function decreases then increases over the whole axis, so the minimum is $2-2ln 2$.
+ From $e^(-5k)=0.7$ we get $k=-(ln 0.7)/5$. The threshold time solves $e^(-k t)=0.1$, giving $t=(5ln 0.1)/(ln 0.7)$ seconds, about 32.28. The fractional rate is $I'/I=-k=(ln 0.7)/5 approx -0.0713$ per second.
]

= Choosing a new variable

A wheel's position is recorded every quarter second, but another device records the square of time. Evenly spaced ticks on one scale become unevenly spaced on the other. Replacing the variable in an integral must account for changing widths as well as changing heights.

#plate[
  #image("../art/calculus-substitution.svg", width: 95%, alt: "Five positions at equal intervals from 0 to 1 map to 0, one sixteenth, one quarter, nine sixteenths and 1 on the lower line.")
][For $u=x^2$, the first quarter of the $x$ interval covers just $1/16$ of the $u$ interval. The last covers $7/16$.]

== Reverse the chain rule

Suppose $f$ is continuous and $F'=f$. The chain rule gives
$ (F(g(x)))'=f(g(x))g'(x). $
Integrating both sides between $a$ and $b$ leads directly to the substitution rule.

#idea[Change the variable and the endpoints][
  If $g$ has a continuous derivative on $[a,b]$ and $f$ is continuous on an interval containing the range of $g$, then
  $ integral_a^b f(g(x))g'(x) dif x=integral_(g(a))^(g(b)) f(u) dif u. $
  Both sides equal $F(g(b))-F(g(a))$. The notation $u=g(x)$, $dif u=g'(x) dif x$ keeps track of the factor that converts the widths.
]

#worked[An inner expression and its rate][
  Evaluate $integral_0^1 2x cos(x^2) dif x$. The expression inside the cosine suggests $u=x^2$. Its derivative $2x$ occurs as the remaining factor. The initial value is $u=0$ and the final value is $u=1$.
  $ integral_0^1 2x cos(x^2) dif x=integral_0^1 cos u dif u=sin 1. $
  As a check, the antiderivative $sin(x^2)$ has derivative $2x cos(x^2)$.
]

The same substitution in $integral cos(x^2) dif x$ leaves a missing factor. Simply replacing $x^2$ by $u$ and $dif x$ by $dif u$ would change the problem. Always match the whole differential expression.

== Adjust a constant and check the limits

#worked[The upper endpoint gets smaller][
  Consider $integral_0^2 x sqrt(9-x^2) dif x$. Put $u=9-x^2$, so $dif u=-2x dif x$. The product $x dif x$ becomes $-1/2 dif u$. The limits become 9 and 5.
  $ -1/2 integral_9^5 sqrt(u) dif u=1/2 integral_5^9 u^(1/2) dif u $
  $ =1/3 (27-5sqrt(5)). $
  The result is positive, as the original integrand requires. Reversing the limits already absorbed the negative sign.
]

For an indefinite integral return to the original variable after integrating. For instance, with $u=3x+2$,
$ integral 1/(3x+2) dif x=1/3 ln abs(3x+2)+C. $
The derivative of the inside cancels the factor $1/3$. On an interval containing the point $-2/3$ the original function is undefined there. Work separately on each side.

== A substitution need not move one way

Take $u=x^2$ in $integral_(-1)^1 2x e^(x^2) dif x$. The lower and upper transformed endpoints are both 1. The integral is zero. Over the negative half of the original interval $u$ runs backward from 1 to 0, then runs forward again. The two signed contributions cancel. This is exactly what the chain rule predicts.

#worked[Substitute an angle for a length][
  To integrate $sqrt(1-x^2)$ from 0 to 1, put $x=sin theta$ for $0<=theta<=pi/2$. On this branch $sqrt(1-sin^2 theta)=cos theta$, and $dif x=cos theta dif theta$. Hence
  $ integral_0^1 sqrt(1-x^2) dif x=integral_0^(pi/2) cos^2 theta dif theta. $
  Use $cos^2 theta=(1+cos(2theta))/2$. Integration gives $[theta/2+sin(2theta)/4]_0^(pi/2)=pi/4$. The original graph is a quarter of the unit circle, confirming the area.
]

== Substitute to reveal an inverse function

In $integral 1/sqrt(4-x^2) dif x$ the scale of two keeps the denominator from matching the derivative of $arcsin x$. Set $x=2u$ with $-1<u<1$. Then $dif x=2dif u$ and $sqrt(4-x^2)=2sqrt(1-u^2)$. The two factors of two cancel, leaving the antiderivative $arcsin u+C=arcsin(x/2)+C$. Differentiating checks both the branch and the scaling.

#practice[
+ Evaluate $integral 6x(1+x^2)^4 dif x$ and check by differentiating.
+ Compute $integral_0^1 x/(1+x^2) dif x$ using transformed endpoints.
+ Evaluate $integral_0^(pi/2) sin x e^(cos x) dif x$. Track the sign and direction.
+ A student claims $integral sqrt(1+x^2) dif x=2/3 (1+x^2)^(3/2)+C$. Differentiate the claim and identify which integral it actually solves.
+ Find $integral_0^1 1/(1+4x^2) dif x$ using $u=2x$. Then explain the factor in front of the inverse tangent.
][
+ Put $u=1+x^2$. Then $6x dif x=3dif u$, giving $3u^5/5+C=3/5 (1+x^2)^5+C$. Differentiation multiplies by five and by $2x$, returning the integrand.
+ With $u=1+x^2$, the limits are 1 and 2 and $x dif x=1/2 dif u$. The answer is $1/2 integral_1^2 1/u dif u=(ln 2)/2$.
+ Set $u=cos x$. The limits run from 1 to 0 and $dif u=-sin x dif x$. Thus the integral is $-integral_1^0 e^u dif u=e-1$.
+ The derivative is $2x sqrt(1+x^2)$. The proposed formula integrates that product. The missing $2x$ is the derivative of the inner expression.
+ The limits become zero and two. Since $dif x=1/2 dif u$, we get $1/2 integral_0^2 1/(1+u^2) dif u=1/2 arctan 2$. Doubling the input scale doubles the transformed widths, requiring the compensating half.
]

= Products and fractions under an integral

Consider $integral_0^1 x e^x dif x$. A substitution $u=x$ leaves everything unchanged, while $u=e^x$ turns $x$ into a logarithm. The product rule offers a different way forward. Differentiate the product $x e^x$. One of the resulting terms is the integrand we wanted.

== Transfer a derivative

For continuously differentiable functions $u,v$, integrate $(u v)'=u' v+u v'$ and rearrange.
$ integral_a^b u v' dif x=[u v]_a^b-integral_a^b v u' dif x. $
In differential notation this is *integration by parts*,
$ integral u dif v=u v-integral v dif u. $
Choose $u$ so differentiation helps and $dif v$ so its antiderivative is available. The new integral should be easier to handle.

#plate[
  #image("../art/calculus-parts.svg", width: 96%, alt: "A parabola divides a unit square into a lower region with a sample vertical slice and an upper region with a horizontal slice. The axes use different scales.")
][Along $v=u^2$ from $(0,0)$ to $(1,1)$, vertical slices give $integral v dif u$. Horizontal slices to the left of the curve give $integral u dif v$. Together they fill the square.]

#worked[Remove a polynomial factor][
  For $integral_0^1 x e^x dif x$ take $u=x$, $dif v=e^x dif x$. Then $dif u=dif x$ and $v=e^x$. Hence
  $ integral_0^1 x e^x dif x=[x e^x]_0^1-integral_0^1 e^x dif x $
  $ =e-(e-1)=1. $
  Choosing the other order would integrate $x$ to $x^2/2$ and leave a higher power beside the exponential.
]

Sometimes the missing second factor is just one. For $x>0$ choose $u=ln x$ and $dif v=dif x$. This gives
$ integral ln x dif x=x ln x-integral x dot 1/x dif x $
$ =x ln x-x+C. $
Differentiate to check. The extra one from the product rule cancels the derivative of $-x$.

== A calculation that comes back to itself

#worked[Turn a repeated integral into an equation][
  Let $I(x)=integral_0^x e^t cos t dif t$ and $J(x)=integral_0^x e^t sin t dif t$. Keep the exponential as the factor to integrate. Parts gives
  $ I(x)=e^x cos x-1+J(x), $
  $ J(x)=e^x sin x-I(x). $
  Substitute the second equation into the first. Now $2I(x)=e^x (cos x+sin x)-1$. The answer is half that expression. The lower limit supplies the constant, and the result vanishes at zero as it must.
]

== Split a rational function

A quotient of polynomials sometimes hides a sum of simpler reciprocal terms. To integrate $(3x+1)/((x+1)(x+2))$, seek constants $A,B$ satisfying
$ (3x+1)/((x+1)(x+2))=A/(x+1)+B/(x+2). $
Clear denominators to obtain the polynomial identity $3x+1=A(x+2)+B(x+1)$. We may now substitute $x=-1$ and $x=-2$ into this identity even though the original quotient is undefined there. The values give $A=-2$ and $B=5$. Thus an antiderivative is
$ -2ln abs(x+1)+5ln abs(x+2)+C $
on any interval avoiding the two poles.

#idea[How to set up partial fractions][
  Use polynomial division first if the numerator degree is at least the denominator degree. For a repeated linear factor $(x-a)^m$, include a constant numerator over every power from 1 to $m$. For each power of a repeated irreducible quadratic, use a separate numerator of degree at most one. A single quadratic factor uses the same form. Clear denominators and match coefficients to determine the unknowns.
]

#worked[A quadratic that stays positive][
  Split $(2x+3)/(1+x^2)$ into $(2x)/(1+x^2)+3/(1+x^2)$. The first part matches the logarithmic derivative of $1+x^2$. The second matches an inverse tangent. The integral is $ln(1+x^2)+3arctan x+C$.
]

#practice[
+ Use integration by parts to find $integral x sin x dif x$.
+ Use parts twice to evaluate $integral_0^1 x^2 e^x dif x$.
+ Find $integral_0^1 1/((x+1)(x+3)) dif x$ by partial fractions.
+ Break $1/(x(x+1)^2)$ into partial fractions and integrate on $x>0$. Include both powers of the repeated factor.
+ Integrate $(x^2+3x+4)/(x+1)$ by dividing first. Verify by recombining your integrand.
][
+ Choose $u=x$ and $v=-cos x$, whose derivative is $sin x$. Then the result is $-x cos x+integral cos x dif x=-x cos x+sin x+C$.
+ The first application gives $[x^2 e^x]_0^1-2integral_0^1 x e^x dif x=e-2$. The second integral is one by the calculation with $u=x$ and $v=e^x$.
+ Clearing denominators gives $1=A(x+3)+B(x+1)$, so $A=1/2$ and $B=-1/2$. Evaluate $1/2[ln(x+1)-ln(x+3)]_0^1=1/2 ln(3/2)$.
+ Write $A/x+B/(x+1)+C/(x+1)^2$. Clearing gives $1=A(x+1)^2+B x(x+1)+C x$. At zero $A=1$, at $-1$ we get $C=-1$, and the quadratic coefficient gives $B=-1$. The integral is $ln x-ln(x+1)+1/(x+1)+C_0$.
+ Since $(x+1)(x+2)+2=x^2+3x+4$, the quotient is $x+2+2/(x+1)$. An antiderivative is $x^2/2+2x+2ln abs(x+1)+C$ on either side of $-1$.
]

= Areas and volumes from sections

A designer marks two paths from $(0,0)$ to $(1,1)$, the straight route $y=x$ and the curve $y=x^2$. What area lies between them? Now spin the region about a line. How does the choice of axis change the solid and the way you slice it?

#plate[
  #image("../art/calculus-region.svg", width: 95%, alt: "The line y equals x and the parabola y equals x squared enclose a region between (0, 0) and (1, 1). A slice has height x minus x squared.")
][A vertical slice runs from the lower curve to the upper one. Its length depends on the same $x$ at both ends.]

== Measure one representative strip

Solving $x=x^2$ gives the intersection values 0 and 1. Between them $x-x^2=x(1-x)>=0$. The upper curve is therefore the straight line. A narrow strip of width $Delta x$ has area approximately $(x-x^2)Delta x$. Adding and taking a limit gives
$ A=integral_0^1 (x-x^2) dif x=[x^2/2-x^3/3]_0^1=1/6. $
If the curves exchange positions, split at each crossing or integrate the absolute value of their difference.

We can check with horizontal strips. At height $y$, the left edge is $x=y$ and the right edge is $x=sqrt(y)$. The width is $sqrt(y)-y$. Integrating from 0 to 1 gives $2/3-1/2=1/6$ again. The choice of strip changes the formula and the variable together.

== Stack areas to obtain volume

Let $A(x)$ be the area of the cross section perpendicular to the $x$ axis. A thin slice has volume approximately $A(x)Delta x$. For a solid with continuous section area the limiting sum is
$ V=integral_a^b A(x) dif x. $
The area may come from a rectangle, a triangle, a disk, or any region whose cross section we can describe.

#plate[
  #image("../art/calculus-sections.svg", width: 93%, alt: "A washer has outer radius capital R and inner radius r. A thin hollow cylinder has radius x and height h.")
][A slice perpendicular to a rotation axis can give a washer. A strip parallel to the axis can produce a cylindrical shell.]

#worked[Rotate around the horizontal axis][
  Spinning the region between $x^2$ and $x$ about the $x$ axis makes an annular cross section. Its outer radius is $R=x$ and inner radius $r=x^2$. Subtract disk areas.
  $ V=pi integral_0^1 (x^2-x^4) dif x=pi(1/3-1/5)=(2pi)/15. $
  Squaring the difference $R-r$ would model a disk whose radius is the thickness of the ring. The actual ring area is $pi(R^2-r^2)$.
]

== Change the axis

Rotate the same region around the $y$ axis. A vertical strip at $x$ now sweeps a thin shell of radius $x$ and height $h=x-x^2$. Its circumference is $2pi x$. Multiply circumference by height and thickness to obtain its leading volume.

This approximation has a precise basis. An annulus from radius $x$ to $x+Delta x$ has area
$ pi((x+Delta x)^2-x^2)=2pi x Delta x+pi(Delta x)^2. $
For a bounded height, the sum of the extra squared-width terms is bounded by a constant times the largest width times the total radial interval. It vanishes in the limit. Continuity controls variation in the height within each strip.

#worked[Two descriptions of one solid][
  The shell calculation about the vertical axis gives
  $ V=2pi integral_0^1 x(x-x^2) dif x=2pi(1/3-1/4)=pi/6. $
  Horizontal washers around the same axis have outer radius $sqrt(y)$ and inner radius $y$. They give
  $ V=pi integral_0^1 (y-y^2) dif y=pi/6. $
  The two answers match because each calculation accounts for the whole solid once.
]

When an axis is shifted, measure radii from the actual line of rotation. If a region straddles an axis, strips on opposite sides may sweep out the same material. Sketch a typical cross section to avoid double counting.

== A solid without rotation

A model has a circular base $x^2+y^2<=R^2$. Each cross section perpendicular to the $x$ axis is a square whose side is the chord in the base. At position $x$ the chord length is $2sqrt(R^2-x^2)$, so
$ V=integral_(-R)^R 4(R^2-x^2) dif x=16/3 R^3. $
The units confirm a volume. No factor of $pi$ is needed because the stacked cross sections are squares.

#practice[
+ Find the area enclosed by $y=2x$ and $y=x^2$.
+ Find the total area between $y=x^3$ and $y=x$ on $[-1,1]$. Explain what the signed difference alone would give.
+ A right circular cone has height $H$ and base radius $R$. Derive its volume by slicing at distance $x$ from the tip.
+ Rotate the region between $x^2$ and $x$ on $[0,1]$ around $y=2$. Set up washers and find the volume.
+ Rotate the region below $y=1-x^2$ above the $x$ axis for $0<=x<=1$ about the $y$ axis. Check the result using both shells and disks.
][
+ The curves meet at 0 and 2, with the line above between them. The area is $[x^2-x^3/3]_0^2=4-8/3=4/3$.
+ The signed difference $x-x^3$ is odd, so its integral over the symmetric interval is zero. Each half contributes equal positive area. The total is $2integral_0^1 (x-x^3) dif x=2(1/2-1/4)=1/2$.
+ Similar triangles give section radius $(R x)/H$. Integrating disks yields $pi R^2/H^2 integral_0^H x^2 dif x=(pi R^2 H)/3$.
+ The lower curve lies farther from $y=2$. The radii are $2-x^2$ and $2-x$. The volume is $pi integral_0^1 (4x-5x^2+x^4) dif x=pi(2-5/3+1/5)=(8pi)/15$.
+ Shells give $2pi integral_0^1 x(1-x^2) dif x=2pi(1/2-1/4)=pi/2$. Horizontal disks have radius $sqrt(1-y)$, giving $pi integral_0^1 (1-y) dif y=pi/2$.
]

= Endpoints out of reach

Two skylines, $y=1/x$ and $y=1/x^2$, extend forever to the right from $x=1$. Both sink toward the horizontal axis. If the regions beneath them were printed at full scale, would each require a finite amount of ink at constant coverage per unit area?

#plate[
  #image("../art/calculus-tail.svg", width: 95%, alt: "Starting from (1, 1), one over x squared falls below one over x. Only the area under the steeper curve is shaded.")
][The lower region can fit into a finite area budget. A low height alone gives no bound on the accumulated width.]

== Cut first, then take a limit

#idea[Improper integrals][
  If $f$ is integrable on every finite interval $[a,B]$ with $B>a$, define
  $ integral_a^infinity f(x) dif x=lim_(B->infinity) integral_a^B f(x) dif x $
  when the limit is finite. The improper integral then *converges*. For a singularity at an endpoint take a one-sided limit from inside the interval.
]

For the lower curve,
$ integral_1^B 1/x^2 dif x=[-1/x]_1^B=1-1/B. $
The limit is 1. Truncating at $B$ misses exactly $1/B$ of the total. For the upper curve the same finite cutoff gives $ln B$, which grows without bound. Every doubling adds another $ln 2$ of area, even far to the right.

#worked[Find the dividing power][
  For any real $p!=1$,
  $ integral_1^B x^(-p) dif x=(B^(1-p)-1)/(1-p). $
  When $p>1$, the exponent $1-p$ is negative, and the limit is $1/(p-1)$. When $p<1$, the positive exponent makes the integral grow without bound. The logarithmic case $p=1$ diverges as well. Thus the integral to infinity converges exactly when $p>1$.
]

== At a finite singularity

Near zero the condition reverses. For $p!=1$ and $0<d<1$,
$ integral_d^1 x^(-p) dif x=(1-d^(1-p))/(1-p). $
Letting $d$ decrease to zero gives a finite answer precisely when $p<1$. For $p=1$ the value is $-ln d$, which tends to positive infinity. A tall, narrow spike can have finite area even when its height has no finite upper bound.

#worked[An integrable spike][
  To evaluate $integral_0^1 1/sqrt(x) dif x$, begin at $d>0$. The finite integral is $2-2sqrt(d)$, tending to 2. To make the omitted area smaller than $0.01$ we require $2sqrt(d)<0.01$, or $d<0.000025$.
]

If there are two troublesome endpoints, use separate limits at a safe interior point. If there is an interior singularity, split there and test both sides independently. For $1/x$ on $[-1,1]$, symmetric cutoffs would make the two integrals cancel. But the integral on the positive side grows without bound and the negative side falls without bound. The usual improper integral diverges. A symmetric cutoff is a different limiting procedure.

== Compare before trying to integrate

Assume each integrand is integrable on every finite subinterval of $[A,infinity)$. Suppose $0<=f(x)<=g(x)$ for all $x>=A$. If the integral of $g$ from $A$ to infinity converges, the partial integrals of $f$ are increasing or constant and bounded above by that total. Their least upper bound is a finite limit. Conversely, a divergent smaller nonnegative integral forces divergence of the larger one.

#worked[Control a tail without finding a primitive][
  For $x>=1$, $x^2>=x$, so $0<=e^(-x^2)<=e^(-x)$. The larger tail integrates to $e^(-B)$ from $B>=1$ to infinity. Thus the area under $e^(-x^2)$ from zero to infinity is finite and stopping at $B$ misses at most $e^(-B)$. The interval from zero to one causes no issue because the integrand is continuous there.
]

For a signed integrand, convergence of the integral of its absolute value is sufficient. The absolute value bounds the size of every signed tail integral. Once the remaining absolute area is arbitrarily small, the signed partial integrals are arbitrarily close to one another, so they converge by completeness.

#worked[A moving cutoff can disguise a divergence][
  The integral of $cos x$ from 0 to $B$ is $sin B$. At cutoffs $B=2n pi$ every total is zero. At $B=pi/2+2n pi$ every total is one. Both sequences of cutoffs go to infinity. Their disagreement rules out a limit. Even a bounded collection of partial areas needs a single limiting value.
]

#practice[
+ Evaluate $integral_2^infinity 1/x^3 dif x$. Find the omitted tail after stopping at $B>=2$.
+ Decide whether $integral_0^1 x^(-3/4) dif x$ converges and find its value if it does.
+ Does $integral_0^infinity x^(-p) dif x$ converge for any single real $p$? Split at 1.
+ Without finding an antiderivative, show $integral_1^infinity (sin x)/x^2 dif x$ converges and bound the tail beyond 100 in absolute value.
+ Show that $integral_0^infinity 1/(1+x) dif x$ diverges by comparison for $x>=1$. Then verify with a finite integral.
][
+ The finite antiderivative is $-1/(2x^2)$. The upper endpoint term tends to zero, giving $1/8$. Starting at $B$ instead leaves tail $1/(2B^2)$.
+ With $p=3/4<1$, the near-zero integral converges. The value from $d$ to 1 is $4(1-d^(1/4))$, tending to 4.
+ The part near zero needs $p<1$ while the part at infinity needs $p>1$. No real exponent meets both conditions.
+ Since $abs(sin x)<=1$, the absolute integrand is at most $1/x^2$. Comparison gives absolute convergence. The remaining absolute area is bounded by $integral_100^infinity x^(-2) dif x=1/100$.
+ For $x>=1$, $1+x<=2x$, so $1/(1+x)>=1/(2x)$. The smaller logarithmic integral diverges. Directly, the integral from zero to $B$ equals $ln(1+B)$, tending to infinity.
]

= Measuring area with a few samples

Suppose a sensor lets you choose four moments in the next second to measure the speed of a cart moving forward. Where should you place them to estimate the distance? Four left endpoints favor earlier values. Four midpoints let each reading represent the time immediately before it as well as the time after it.

#plate[
  #image("../art/calculus-quadrature.svg", width: 96%, alt: "Three equal-width rectangles meet a rising curve at their top midpoints. In the second view three chords lie above the curve between four endpoint readings.")
][Both diagrams use three slices. Midpoints need three readings. The trapezoids need four because neighbors share an endpoint.]

== Two estimates and their costs

Split $[a,b]$ into $n$ equal pieces of width $h=(b-a)/n$, with nodes $x_k=a+k h$. Write $m_k=(x_(k-1)+x_k)/2$ for each midpoint. The two rules are
$ M_n=h sum_(k=1)^n f(m_k), $
$ T_n=h( (f(a)+f(b))/2+sum_(k=1)^(n-1) f(x_k)). $
The second formula comes from adding areas of trapezoids. Interior heights occur twice with half weight. The midpoint method needs $n$ readings, while the trapezoid method needs $n+1$.

#worked[An estimate you can test][
  Consider $f(x)=1/(1+x^2)$ on $[0,1]$. Its antiderivative $arctan x$ tells us the integral is $pi/4$. Hide that fact while computing the estimates.

  For $n=4$ the sampled heights are shown below. Use unrounded values in the arithmetic.
  #plate[
    #table(columns: 4,
      table.header([Node], [Height], [Midpoint], [Height]),
      [0], [1.00000], [0.125], [0.98462],
      [0.25], [0.94118], [0.375], [0.87671],
      [0.50], [0.80000], [0.625], [0.71910],
      [0.75], [0.64000], [0.875], [0.56637],
      [1], [0.50000], [], [],
    )
  ][Every listed midpoint sits halfway to the next node.]

  Multiply the sum of the four midpoint heights by $1/4$ to obtain $M_4 approx 0.786700$. Half-weight the two outer node heights to get $T_4 approx 0.782794$. The exact value is about $0.785398$. These estimates happen to fall on opposite sides.
]

== Put a guarantee on a midpoint estimate

Suppose $f$ has a continuous second derivative with $abs(f'')<=K$. On a slice centered at $m$, approximate $f$ by the line $f(m)+f'(m)(x-m)$. Its integral is exactly $h f(m)$ because the linear term has equal and opposite contributions.

By the mean value theorem $abs(f'(t)-f'(m))<=K abs(t-m)$. The difference between the curve and the line at $x$ is the integral of that derivative difference from $m$ to $x$. Thus its magnitude is at most $K(x-m)^2/2$, valid in both directions. Integrating this bound across the slice gives
$ integral_(-h/2)^(h/2) K/2 u^2 dif u=(K h^3)/24. $

#idea[Composite midpoint error][
  Add the bounds for the $n$ slices, using $n h=b-a$. Then
  $ abs(integral_a^b f(x) dif x-M_n) <= (K(b-a)h^2)/24. $
  Halving each width divides this upper bound by four.
]

In the example $f''(x)=(6x^2-2)/(1+x^2)^3$. The inequality $abs(6x^2-2)<=2+6x^2<=2(1+x^2)^3$ gives $K=2$. Our four midpoints guarantee error at most $1/192$, about 0.00521. This bound follows from the sampled function's behavior between the readings. A short table by itself could hide a narrow peak.

== Combine the two methods

On a single interval of width $h$, Simpson's rule gives
$ h/6 (f(a)+4f((a+b)/2)+f(b)). $
This equals one third of the trapezoid estimate plus two thirds of the midpoint estimate. In coordinates centered on the midpoint, both rules integrate constants and odd powers exactly through degree three. For the square $u^2$, Simpson's formula gives $h^3/12$, the exact integral from $-h/2$ to $h/2$. By linearity the rule is exact for every cubic.

Applying it on each of the four original slices uses all nine sampled values. The combination $(T_4+2M_4)/3$ is about $0.78539813$. Agreement to many digits here is a numerical observation. The proven bound above applies specifically to the midpoint rule.

#practice[
+ Estimate $integral_0^2 x^2 dif x$ with two equal slices using midpoint and trapezoid rules. Compare with the exact result.
+ Combine the two estimates in the preceding problem to give Simpson's value. Explain why the agreement is exact.
+ For $f(x)=sin x$ on $[0,pi]$, how many equal midpoint slices guarantee error below 0.001 using $K=1$?
+ A sensor reports heights $2,4,5,3$ at times $0,1,3,4$. Use a trapezoid on each interval. Why would the equal-width weights fail?
+ Construct a continuous nonnegative function on $[0,1]$ that vanishes at $0,1/2,1$ but has positive integral. What single-panel Simpson estimate would it receive?
][
+ The midpoints give $0.5^2+1.5^2=2.5$. The trapezoids give $0/2+1+4/2=3$. The exact integral is $8/3$, between them.
+ The combination is $(3+2 dot 2.5)/3=8/3$. Every quadratic belongs to the class of polynomials of degree at most three, for which the weighted rule is exact.
+ The bound is $pi^3/(24n^2)$. We need $n>sqrt(pi^3/0.024)$, about 35.94. Take 36 slices.
+ The widths are 1, 2, 1, so the sum is $1(2+4)/2+2(4+5)/2+1(5+3)/2=16$. Equal weights would underrepresent the middle interval relative to its neighbors.
+ Take $f(x)=x^2(x-1/2)^2(x-1)^2$. It is positive on open stretches between its three zeros, so a positive rectangle fits beneath it. All three samples are zero and Simpson's estimate is zero.
]

= Polynomials with error bounds

An angle sensor needs $sin(0.2)$ to five decimal places. The tangent at zero suggests 0.2. Is that good enough? A polynomial can match several features of the curve at once, and a bound on the first omitted derivative can certify the result.

#plate[
  #image("../art/calculus-taylor.svg", width: 96%, alt: "The line, sine curve and cubic meet at zero. On the right the line rises above sine and the cubic falls below it. The order reverses on the left.")
][The line $y=x$ and the cubic $y=x-x^3/6$ both fit the slope at zero. The cubic follows the bend of sine farther from the center.]

== Match successive derivatives

Seek $P(x)=c_0+c_1 (x-a)+dots.c+c_n (x-a)^n$ with the same value and first $n$ derivatives as $f$ at $a$. Substitution gives $c_0=f(a)$. Differentiating once gives $c_1=f'(a)$. Twice gives $2c_2=f''(a)$. In general the $k$th derivative at $a$ removes every other term and leaves $k! c_k$, where $k! = 1 dot 2 dot dots.c dot k$ and $0! = 1$.

#idea[Taylor polynomial at $a$][
  Writing $f^((k))$ for the $k$th derivative and $f^((0))=f$, the unique matching polynomial of degree at most $n$ is
  $ P_(n)(x)=sum_(k=0)^n frac(f^((k))(a),k!) (x-a)^k. $
  Centering at $a=0$ gives a Maclaurin polynomial.
]

#worked[Match the derivatives of sine][
  Successive derivatives of $sin x$ cycle through $cos x,-sin x,-cos x,sin x$. At zero, the even derivatives vanish and the odd ones alternate in sign. Thus
  $ P_5(x)=x-x^3/6+x^5/120. $
  At $x=0.2$ the value is about $0.1986693333$. The raw decimal still needs a bound on the difference from the true sine.
]

== Integrate a derivative bound repeatedly

Let $R=f-P_n$. Every derivative of $R$ through order $n$, including $R$ itself, vanishes at $a$. Assume $f$ has a continuous derivative of order $n+1$ on the segment from $a$ to $x$ and that its magnitude is bounded by $M$. Since the corresponding derivative of $P_n$ is zero, $abs(R^((n+1)))<=M$.

Integrate once along the segment. For any intermediate $t$,
$ abs(R^((n))(t))<=M abs(t-a). $
Integrate this bound once more to obtain $abs(R^((n-1))(t))<=M abs(t-a)^2/2$ for $n>=1$. At each step the next lower derivative starts at zero, and integrating a power raises the exponent and divides by the new exponent. After $n+1$ steps we have
$ abs(f(x)-P_(n)(x))<=frac(M abs(x-a)^(n+1),(n+1)!). $
The same estimate works to the left of the center because we bound absolute lengths.

#worked[Certify the sensor reading][
  The sixth derivative of sine has magnitude at most one. The error at 0.2 is at most $0.2^6/720$, less than $0.00000009$. Every value in that tiny interval about $0.1986693333$ rounds to $0.19867$ at five decimal places. The tangent prediction misses by more than a thousandth.
]

== Choose a useful center

To approximate $sqrt(4.2)$, center at 4. The first two derivatives are $1/(2sqrt(x))$ and $-1/(4x^(3/2))$. Thus
$ P_2(4+h)=2+h/4-h^2/64. $
For $h=0.2$ this gives $2.049375$. On $[4,4.2]$ the third derivative $3/(8x^(5/2))$ is at most $3/256$, giving an error bound of $(3/256)(0.2^3)/6=0.000015625$. The nearby perfect square makes all the coefficients simple while keeping the step small.

== When polynomials lead to a series

Every derivative of $e^x$ is $e^x$, so its polynomial at zero is $sum_(k=0)^n x^k/k!$. For any fixed $x$, a derivative bound over the segment is $e^abs(x)$. At $x=0$ every approximation is exact. Otherwise the error bound tends to zero because the ratio of successive powers divided by factorials is $abs(x)/(n+2)$, eventually below $1/2$. This proves that the infinite series represents $e^x$ for every real $x$. Matching more derivatives is useful when the remainder is also controlled.

#practice[
+ Find the third-degree Taylor polynomial of $x^4$ at $a=1$. Identify the exact remainder.
+ Obtain the fourth-degree Maclaurin polynomial of $cos x$. Bound its error at $x=0.1$.
+ Use the quadratic polynomial for $e^x$ at zero to approximate $e^(-0.1)$. Bound the error using the interval $[-0.1,0]$.
+ Find the third-degree polynomial for $ln(1+x)$ at zero. On $[0,0.2]$, use the fourth derivative to bound the error at 0.2.
+ Use a Taylor polynomial with an explicit error estimate to find $lim_(x->0) (sin x-x)/x^3$.
][
+ Write $x=1+h$ and expand. The degree-three part is $1+4h+6h^2+4h^3$, with exact remainder $h^4=(x-1)^4$.
+ The values of cosine and its derivatives at zero give $1-x^2/2+x^4/24$. The fifth derivative has magnitude at most one, so the error is at most $0.1^5/120$, about $8.34 times 10^(-8)$.
+ The polynomial $1+x+x^2/2$ gives 0.905. On the interval all values of the third derivative $e^x$ are at most 1. The error is bounded by $0.1^3/6=1/6000$.
+ The first three derivatives at zero are $1,-1,2$, giving $x-x^2/2+x^3/3$. The fourth derivative is $-6/(1+x)^4$ with magnitude at most six on this interval. The error is at most $6(0.2)^4/24=0.0004$.
+ The cubic is $x-x^3/6$. The fourth derivative is bounded by one, so after subtracting $x$ and dividing by $x^3$ the error relative to $-1/6$ has magnitude at most $abs(x)/24$. This tends to zero.
]

= Equations for rates of change

A studio lamp approaches a target brightness. At every instant its rate of increase equals half the remaining gap to 100 units. It starts at 20. What reading should we expect after four seconds? The rule specifies a slope at every possible brightness. We have to recover the entire function.

#idea[An initial value problem][
  A differential equation relates an unknown function to its derivatives. A first-order equation $y'=F(t,y)$ prescribes the local slope. A condition such as $y(0)=20$ picks a starting point. A solution on an interval must satisfy both the slope equation throughout and the given condition.
]

== Track the gap

The lamp satisfies $y'=(100-y)/2$. Set $z=100-y$. Then $z'=-y'=-z/2$ and $z(0)=80$. This suggests $z(t)=80e^(-t/2)$. Substitution confirms
$ y(t)=100-80e^(-t/2). $
At four seconds it reads about 89.17. To see why this is the only answer, multiply the gap equation by $e^(t/2)$. The product rule makes $(e^(t/2) z)'=0$, so that product must equal its starting value 80.

== Separate a rate into two factors

Suppose $y'=p(t)q(y)$. A constant $y=c$ solves the equation whenever $q(c)=0$. These *equilibrium solutions* can disappear if we divide by $q(y)$ without checking.

On an interval where $q(y)!=0$, choose an antiderivative $Q$ of $1/q$. Then $(Q(y))'=frac(y',q(y))=p(t)$. Integrating gives $Q(y(t))=integral p(t) dif t$. This chain-rule argument explains separation of variables. The integration constant should be chosen to fit the actual starting point.

#worked[When the solution stops existing][
  For $y'=y^2$ and $y(0)=2$, separate on a positive branch. We have $(-1/y)'=y'/y^2=1$, so $-1/y=t-1/2$. Hence
  $ y(t)=2/(1-2t). $
  The interval containing the start is $t<1/2$. The formula also makes algebraic sense after $1/2$, but that separate branch cannot carry the initial solution continuously across the blowup.
]

== Growth that slows as a target approaches

A different lamp follows $y'=y(1-y/100)$. The rate is small at low brightness because it contains a factor $y$. Near 100 the other factor makes the rate small again. Two constant solutions are $y=0$ and $y=100$.

#plate[
  #image("../art/calculus-logistic.svg", width: 96%, alt: "Two solutions approach the horizontal line at 100 from opposite sides. The rising one has an S shape with its steepest slope at height 50.")
][The lower curve begins at 10, the upper at 125. On the rising curve the derivative is greatest at 50, where $y(1-y/100)$ is largest.]

#worked[Recover the rising curve][
  Start at $y(0)=10$. For $0<y<100$, rewrite
  $ 1/(y(1-y/100))=1/y+1/(100-y). $
  Separating and integrating gives $ln y-ln(100-y)=t+C$. The initial ratio $10/90=1/9$ gives $C=-ln 9$. Exponentiating and solving,
  $ y/(100-y)=e^t/9, quad y(t)=100/(1+9e^(-t)). $
  This expression stays in the assumed range for every finite $t$. It reaches 50 when $9e^(-t)=1$, at time $ln 9$.
]

== Follow short tangent steps

When an explicit solution is hard to find, Euler's method approximates the next point using the current slope. For step $h$ it sets
$ t_(n+1)=t_n+h, quad y_(n+1)=y_n+h F(t_n,y_n). $
For the first lamp with a one-second step, the rule becomes $y_(n+1)=y_n+(100-y_n)/2$. The approximations are $20,60,80,90,95$. The last overshoots the true four-second reading by about 5.83. During each second the slope is falling, so keeping its starting value overestimates the rise.

A very large step can even change the qualitative behavior. With $h=5$ the gap is multiplied by $1-h/2=-1.5$ each step. The computed values swing farther and farther from 100 despite the exact solution's steady approach. A numerical trajectory depends on the step size as well as the equation.

#practice[
+ Solve $y'=3y$ with $y(0)=4$ and verify uniqueness by differentiating a product.
+ For the first lamp, when is the gap to 100 first below one unit if readings are taken at whole seconds?
+ Solve $y'=2t(1+y)$ with $y(0)=1$. Identify the constant solution lost by division.
+ For $y'=y(1-y/100)$, verify the upper curve $y(t)=100/(1-0.2e^(-t))$ for $t>=0$. Explain its direction by inspecting the slope.
+ Take two Euler steps of length $1/2$ for the first lamp and compare with one step of length 1 and the exact reading at 1.
][
+ The function $4e^(3t)$ has the required rate and starting value. Any solution has $(e^(-3t)y)'=e^(-3t)(y'-3y)=0$, so the product equals four throughout.
+ The exact gap is $80e^(-t/2)$. It falls below one for $t>2ln 80$, about 8.76. The first whole second is 9.
+ Since $(ln abs(1+y))'=2t$ on the nonconstant branch, $1+y=2e^(t^2)$ by the initial condition. Thus $y=2e^(t^2)-1$. The equilibrium $y=-1$ also solves the equation with its own starting value.
+ Set $d=1-0.2e^(-t)$. Then $y'=-20e^(-t)/d^2$ and $y(1-y/100)=100(d-1)/d^2$, the same value. The initial value is 125. While above 100 the rate is negative and the solution falls toward 100.
+ Each half-second step adds a quarter of the gap, giving $20,40,55$. One full step gives 60. The exact value $100-80e^(-1/2)$ is about 51.48, so both overestimate and the smaller step is closer.
]

= Travel along a curve

A route in the plane may double back, cross itself, or turn through a vertical tangent. Describing it as $y=f(x)$ can lose information about both direction and timing. Instead give two coordinates for each time,
$ x=x(t), quad y=y(t). $
Together these are a *parametric curve*. Read increasing $t$ as the direction of travel.

== Two velocities and one speed

Over a small step $h$, the displacement has components $Delta x,Delta y$. Divide its length by $abs(h)$, use the Pythagorean theorem, and let $h$ tend to zero. The speed is
$ v(t)=sqrt(x'(t)^2+y'(t)^2). $
The velocity components $x'(t),y'(t)$ also determine the tangent direction whenever they do not both vanish. At a point with $x'(t)!=0$, the slope is $frac(y'(t),x'(t))$. This comes from dividing the two coordinate increments by the same time increment.

#worked[The same circle at two speeds][
  For $x=3cos(2t)$ and $y=3sin(2t)$, the velocity is $(-6sin(2t),6cos(2t))$ and the speed is 6. A complete turn takes $pi$ time units. At $t=0$ the velocity points straight up, so the tangent is $x=3$.

  Replace $2t$ by $t$. The points still lie on the same circle, while the speed falls to 3 and a turn now takes $2pi$. In both cases the distance for one turn is $6pi$.
]

If both coordinate rates vanish, the ratio alone gives no tangent. For $x=t^3$ and $y=t^6$, the curve is the parabola $y=x^2$ with a horizontal tangent at zero. The parameter simply slows to a stop there. For $x=t^2$, $y=t^3$ the path has a cusp at zero. Examine the neighboring positions.

== Add short chords

#plate[
  #image("../art/calculus-arc.svg", width: 96%, alt: "Five dashed chords join six samples of a smooth curve. The largest visible gap is near the crest, where a chord cuts beneath it.")
][Connect successive sampled points with straight chords. Finer sampling captures more of the bending between them.]

#idea[Arc length][
  For continuously differentiable coordinate functions on $[a,b]$, the length traveled is
  $ L=integral_a^b sqrt(x'(t)^2+y'(t)^2) dif t. $
  Repeated passages count repeatedly. The path traced by a pen and the total distance the pen travels can be different quantities.
]

To justify the formula, apply the mean value theorem to each component on each small time slice. Its chord length is
$ sqrt(x'(c_i)^2+y'(d_i)^2) Delta t_i $
for possibly different times $c_i,d_i$ in that slice. Since $y'$ is continuous on a closed interval, its values at those two times become uniformly close as the mesh shrinks. Replacing $y'(d_i)$ by $y'(c_i)$ changes the length by at most $abs(y'(d_i)-y'(c_i))Delta t_i$, by the triangle inequality for lengths. The total error tends to zero. The resulting sum is a Riemann sum for speed.

#worked[A path with an exact length][
  Take $x=t^2$ and $y=2t^3/3$ for $0<=t<=1$. The velocity components are $2t$ and $2t^2$. Thus
  $ L=integral_0^1 2t sqrt(1+t^2) dif t. $
  With $u=1+t^2$ this becomes $integral_1^2 sqrt(u) dif u=2/3 (2sqrt(2)-1)$. A straight segment between the endpoints has length $sqrt(1+4/9)$, slightly shorter than the curved route.
]

== A radius that changes with angle

In polar coordinates $x=r(theta) cos theta$, $y=r(theta) sin theta$. Differentiate with respect to $theta$. The two squared components add to $(r')^2+r^2$ because the cross terms cancel. Thus the length integral uses $sqrt((r')^2+r^2) dif theta$.

A region swept once by a nonnegative radius from $alpha$ to $beta$ with $beta-alpha<=2pi$ has area $1/2 integral_alpha^beta r(theta)^2 dif theta$ for continuous $r$. On a narrow angle slice of width $Delta theta$, bound the area by sectors made from the minimum and maximum radii. Their areas are half the corresponding squared radii times the width. As the angular mesh shrinks, the two bounding sums converge to that integral.

#practice[
+ For $x=t^2-1$ and $y=t^3-3t$, find the velocity, speed, and tangent line at $t=1$.
+ A point has $x=2cos t$, $y=2sin t$ for $0<=t<=4pi$. Find its total distance and its net displacement.
+ Derive the usual graph-length formula for $y=f(x)$ by taking $x=t$.
+ Find the length of $y=2/3 x^(3/2)$ on $0<=x<=3$.
+ A polar curve has $r=2cos theta$ for $-pi/2<=theta<=pi/2$. Find its enclosed area and confirm the shape by converting to Cartesian coordinates.
][
+ The velocity is $(2t,3t^2-3)$, giving $(2,0)$ and speed 2 at 1. The point is $(0,-2)$, so its horizontal tangent is $y=-2$.
+ The speed is 2 and the time interval has length $4pi$, giving distance $8pi$. The endpoint equals the starting point $(2,0)$ after two turns, so both components of the displacement vanish.
+ With $x'=1$ and $y'=f'(t)$, integrating speed gives $integral_a^b sqrt(1+f'(x)^2) dif x$ after renaming the variable.
+ The derivative is $sqrt(x)$. The length is $integral_0^3 sqrt(1+x) dif x=2/3 (4^(3/2)-1)=14/3$.
+ The area is $2integral_(-pi/2)^(pi/2) cos^2 theta dif theta=pi$ by the double-angle identity. Multiplying the polar equation by $r$ gives $x^2+y^2=2x$, or $(x-1)^2+y^2=1$. This is a circle of radius one.
]

= Several inputs, one tangent plane

A spotlight's intensity on a floor depends on two coordinates. At $(x,y)$ a simple model gives $I(x,y)=100-x^2-2y^2$ within the lit region. A step east changes the intensity differently from a step north. In which direction will the light grow most rapidly from $(2,1)$?

== Vary one coordinate at a time

Hold $y$ fixed and differentiate in $x$ as usual. This gives the partial derivative $I_x=-2x$. Hold $x$ fixed instead to get $I_y=-4y$. At $(2,1)$ both rates equal $-4$. The two directions each decrease the intensity by about four units per unit of short travel.

#idea[Partial derivatives and the gradient][
  At $(a,b)$ define
  $ f_x (a,b)=lim_(h->0) (f(a+h,b)-f(a,b))/h. $
  For $f_y$ vary the second coordinate instead. We also write $(partial f)/(partial x)$ and $(partial f)/(partial y)$. The gradient $nabla f=(f_x,f_y)$ collects these rates as a vector.
]

Take a short step $(h,k)$ from $(2,1)$. Expanding the actual intensity gives
$ I(2+h,1+k)=94-4h-4k-h^2-2k^2. $
The first-order prediction is $94-4h-4k$. At the point $(2.03,0.99)$ this predicts $93.92$. The exact correction is $-0.0009-0.0002=-0.0011$. The two linear contributions partially cancel because the movement goes east and south.

== Why a plane works

For a general function, the tangent plane predicts
$ f(a+h,b+k) approx f(a,b)+f_x (a,b)h+f_y (a,b)k. $
We call $f$ differentiable at $(a,b)$ when the error divided by $sqrt(h^2+k^2)$ goes to zero as the step shrinks along every possible approach.

Continuous partial derivatives in a neighborhood suffice. Move first horizontally by $h$ and then vertically by $k$. By the one-variable mean value theorem, each change equals its step times the corresponding partial derivative at an intermediate point of that segment. Subtract the predicted change. The slope errors tend to zero by continuity and both step sizes are at most $sqrt(h^2+k^2)$. Dividing by this distance therefore leaves an error tending to zero.

#worked[Two partial derivatives can miss a problem][
  Define $f(x,y)=(x y)/(x^2+y^2)$ off the origin and $f(0,0)=0$. Both coordinate axes have value zero, so both partial derivatives at the origin exist and equal zero. But along $y=x!=0$ the value is $1/2$. The function is discontinuous at the origin and no tangent plane gives the required approximation.
]

== Turn toward the steepest increase

For a differentiable $f$ and a unit direction $u=(u_1,u_2)$, put $(h,k)=t(u_1,u_2)$ into the linear approximation and divide the change by $t$. The directional derivative is
$ D_u f=f_x u_1+f_y u_2=nabla f dot u. $
For vectors $v=(p,q)$ and $u$, this dot product means $p u_1+q u_2$. Since $u_1^2+u_2^2=1$,
$ (p u_1+q u_2)^2+(p u_2-q u_1)^2=p^2+q^2. $
Thus the largest possible directional rate is $sqrt(p^2+q^2)$, attained by taking $u$ in the direction of $v$ when $v$ is nonzero.

#plate[
  #image("../art/calculus-contours.svg", width: 97%, alt: "Ellipses labeled 2, 6 and 12 surround the origin. At (2, 1), a northeast arrow is perpendicular to the tangent of the middle ellipse.")
][Level curves of the loss $L=x^2+2y^2$. Its gradient points across the level curve at a right angle. The intensity $100-L$ increases in the opposite direction.]

For the spotlight the gradient at $(2,1)$ is $(-4,-4)$. The fastest increase is toward $(-1/sqrt(2),-1/sqrt(2))$ at a rate $4sqrt(2)$ per unit distance. Moving in the direction $(1,-1)$ gives zero first-order change. Such directions are tangent to the intensity contour.

== A moving observer

#worked[The chain rule along a path][
  For a differentiable function $f$ along a differentiable path $(x(t),y(t))$, the linear approximation yields
  $ (dif)/(dif t) f(x(t),y(t))=f_x x'(t)+f_y y'(t). $
  Indeed, over a short time the coordinate increments divided by that time tend to the two component rates. The step length divided by elapsed time stays bounded, so the higher-order error divided by elapsed time vanishes.

  If the observer at $(2,1)$ has velocity $(3,-1)$, the intensity rate is $(-4)3+(-4)(-1)=-8$ units per second. This rate incorporates the observer's speed. A directional derivative uses a unit step per unit time.
]

#practice[
+ Find the gradient of $f(x,y)=x^2 y+sin y$ at $(2,0)$.
+ Write the tangent plane for $z=x y$ at $(2,3)$. Estimate $2.02 times 2.97$ and calculate the exact error.
+ At $(2,1)$ in the spotlight model, find the directional derivative along the vector $(3,4)$. Normalize the direction first.
+ An observer follows $(x,y)=(t,t^2)$ through the spotlight. Compute the intensity rate at $t=1$ using both direct substitution and the chain rule.
+ For $f(x,y)=x^2+y^2$, explain geometrically why the gradient is perpendicular to every positive level circle. Verify along $(x,y)=(r cos t,r sin t)$ for constant $r$.
][
+ The partials are $2x y$ and $x^2+cos y$. At $(2,0)$ these give $(0,5)$.
+ The plane is $z=6+3(x-2)+2(y-3)$. The estimate is $6+0.06-0.06=6$. The missed product of increments is $(0.02)(-0.03)=-0.0006$, so the actual product is 5.9994.
+ The unit direction is $(3/5,4/5)$. Its dot product with $(-4,-4)$ gives $-28/5$ intensity units per distance unit.
+ Substitution gives $100-t^2-2t^4$, whose derivative at 1 is $-2-8=-10$. The gradient at $(1,1)$ is $(-2,-4)$ and the velocity is $(1,2)$, giving $-2-8=-10$ again.
+ The gradient $(2x,2y)$ points radially outward and is perpendicular to the circle's tangent. On the parametrization its dot product with $(-r sin t,r cos t)$ is $-2r^2 cos t sin t+2r^2 sin t cos t=0$.
]

= Peaks, passes and constraints

A function of two variables can increase along one route and decrease along another through the very same point. Finding a level tangent plane gives a candidate for an optimum. How do we decide what kind of point it is?

#plate[
  #image("../art/calculus-critical.svg", width: 96%, alt: "Contours around a minimum form circles. Around a saddle, four families of branches curve toward the two diagonal lines through the center.")
][The left contours surround a minimum. On the right the dashed lines have level zero and separate positive levels opening sideways from negative ones opening vertically.]

== Examine directions through the point

At an interior extremum of a differentiable function, both partial derivatives vanish. Hold each coordinate fixed in turn and apply the one-variable result. A point with $nabla f=(0,0)$ is called stationary. For $f=x^2+y^2$ the origin is a global minimum because both squares are nonnegative. For $g=x^2-y^2$, the gradient also vanishes at the origin. Along the horizontal axis $g$ is positive away from zero and along the vertical one it is negative. This point is a saddle.

#worked[Complete two squares][
  Minimize $F(x,y)=2x^2+2x y+y^2-6x-2y$. Its stationarity equations are $4x+2y=6$ and $2x+2y=2$. Subtracting gives $x=2$ and then $y=-1$.

  Write $h=x-2$ and $k=y+1$. Expansion gives
  $ F(2+h,-1+k)=-5+h^2+(h+k)^2. $
  Both squares vanish together only at $h=k=0$. The unique global minimum is $-5$.
]

== A second derivative test

For a stationary point of a function with continuous second partial derivatives, write $A=f_(x x)$, $B=f_(x y)$ and $C=f_(y y)$ there. The mixed derivatives in either order agree under this continuity assumption. Along a step $(h,k)$, the leading quadratic change is half of
$ Q=A h^2+2B h k+C k^2. $
To see this, apply the one-variable second-order calculation to $g(t)=f(a+t h,b+t k)$. The chain rule gives $g'(0)=0$ and $g''(0)=Q$. Continuity keeps the change in each second partial small over the segment. Integrating the change of $g''$ twice shows that the error relative to $h^2+k^2$ tends to zero.

For $A!=0$, completing a square gives
$ Q=A(h+B/A k)^2+((A C-B^2)/A)k^2. $
If $D=A C-B^2>0$, both terms have the sign of $A$. On the unit circle the absolute value of $Q$ then has a positive minimum, so the small error cannot reverse that sign nearby. If $D<0$, two directions give opposite signs. This also holds when $A=0$ and $B!=0$, since with $k=1$ varying $h$ changes the sign of $2B h+C$.

#idea[Use the test at a stationary point][
  For $D>0$, a positive $A$ gives a local minimum and a negative $A$ gives a local maximum. For $D<0$ the point is a saddle. When $D=0$, inspect other terms or use the original function. Both $x^4+y^4$ and $x^4-y^4$ give zero second derivatives at the origin.
]

== A boundary changes the candidates

On a closed, bounded region a continuous function attains its extreme values. The sequence argument from the interval case extends by extracting a convergent subsequence first for the horizontal coordinates, then for the vertical ones. Closedness keeps the limiting point in the region. For an actual calculation, search the interior, each boundary piece, and any corners.

#worked[The closest point inside a disk][
  Minimize $f=(x-2)^2+y^2$ for $x^2+y^2<=1$. The unconstrained stationary point $(2,0)$ lies outside. On the boundary, substitution of $x^2+y^2=1$ gives $f=5-4x$. With $-1<=x<=1$, the minimum value 1 occurs at $(1,0)$ and the maximum value 9 at $(-1,0)$.
]

== Tangent directions and multipliers

Along a smooth constraint $g(x,y)=c$, a tangent velocity $v$ satisfies $nabla g dot v=0$ by the chain rule. At a constrained extremum, $nabla f dot v=0$ as well. In the plane, when $nabla g!=0$ and the constraint is a regular curve, both gradients are perpendicular to the same tangent. Thus
$ nabla f=lambda nabla g, quad g(x,y)=c. $
The number $lambda$ is a Lagrange multiplier. Check corners, endpoints and points where the constraint gradient vanishes separately.

For $f=x y$ on the unit circle these equations are $y=2lambda x$ and $x=2lambda y$. Neither coordinate can vanish at a solution. They imply $4lambda^2=1$, so $y=x$ or $y=-x$. With $x^2+y^2=1$, the extreme products are $1/2$ and $-1/2$. The circle is closed and bounded, so comparing these candidates finishes the problem.

#practice[
+ Find and classify the stationary point of $f=x^2+4y^2-6x+8y$ by completing squares.
+ Classify the origin for $f=x^2+4x y+y^2$ by the second derivative test and then by two lines.
+ For $f=x^4+y^4$ and $g=x^4-y^4$, classify the origin without using the second derivative test.
+ Find the absolute extrema of $x+2y$ on the triangle $x>=0$, $y>=0$, $x+y<=3$. Check every edge.
+ Use Lagrange multipliers to find the extreme values of $3x+4y$ on $x^2+y^2=4$. Check by the geometric meaning of the dot product.
][
+ The expression becomes $(x-3)^2+4(y+1)^2-13$. Its sole stationary point $(3,-1)$ gives the global minimum $-13$.
+ Here $A=C=2$ and $B=4$, so $D=-12<0$. Along $y=x$ the value is $6x^2$ and along $y=-x$ it is $-2x^2$, confirming a saddle.
+ The sum is nonnegative and vanishes only at the origin, giving a strict global minimum. The difference is positive along the horizontal axis away from zero and negative along the vertical, giving a saddle.
+ The gradient $(1,2)$ never vanishes. On $y=0$ the range is $[0,3]$, on $x=0$ it is $[0,6]$, and on $y=3-x$ the function is $6-x$, ranging from 3 to 6. The minimum is zero at $(0,0)$ and maximum 6 at $(0,3)$.
+ From $(3,4)=2lambda(x,y)$, the radius points along or against $(3,4)$. Scaling to length two gives $plus.minus(6/5,8/5)$ and values $plus.minus 10$. These attain the dot-product bound $5 dot 2$.
]

= A sum over a region

A stage floor carries a thin coating. The coating has more mass per square meter near the right-hand edge than near the left. A single area times one density would ignore that variation. We need a sum whose small pieces are patches in the plane.

== Two widths in every term

On a rectangle $R=[a,b] times [c,d]$, cut a grid of tiny rectangles. Choose a point $(x_i,y_j)$ in each cell using a sample in each coordinate interval. With density $rho$, a typical cell contributes approximately
$ rho(x_i,y_j) Delta x_i Delta y_j. $
The units are mass per area times area. Add the contributions and let both maximum widths tend to zero. For continuous density the result is the double integral $integral.double_R rho(x,y) dif A$. Setting the density equal to one gives the area itself.

#idea[Integrate one coordinate at a time][
  For continuous $f$ on a rectangle,
  $ integral.double_R f dif A=integral_a^b (integral_c^d f(x,y) dif y) dif x. $
  Inside, $x$ is held fixed. The resulting function of $x$ is integrated across the remaining interval. The reverse order gives the same answer.
]

To understand why, first sum each column of the grid. The weighted heights in that column form a one-variable sum in $y$. Then add the column totals with weights $Delta x_i$. Uniform continuity on the rectangle makes the error of each inner approximation uniformly small, independently of the column. Multiplying by the column widths and adding bounds the total inner error by that common error times $b-a$. The outer sum then converges as usual. Grouping by rows yields the reverse order.

== Draw the region before choosing limits

A triangular panel occupies $x>=0$, $y>=0$, $x+y<=2$. Each vertical strip starts at $y=0$ and ends at $y=2-x$. The range of $x$ across the whole panel is $[0,2]$. Horizontal strips exchange the coordinates.

#plate[
  #image("../art/calculus-triangle.svg", width: 96%, alt: "The triangle has vertices (0, 0), (2, 0) and (0, 2). A vertical slice ends at y equals 2 minus x. A horizontal slice ends at x equals 2 minus y.")
][Read the inner limits from a single strip. Sweep the strip across the region to obtain the outer limits.]

#worked[Mass of a triangular panel][
  Take coordinates in meters and density $rho(x,y)=1+x$ kilograms per square meter. Along a vertical strip the density stays constant. Its contribution per meter of width is $(1+x)(2-x)$. The total mass is
  $ integral_0^2 (1+x)(2-x) dif x $
  $ = [2x+x^2/2-x^3/3]_0^2=10/3 $
  kilograms. The panel has area 2 square meters, so the mean density is $5/3$ kilograms per square meter, between the minimum 1 and maximum 3.
]

A weighted average locates the mass center. To find its horizontal coordinate, multiply each small mass by its $x$ coordinate, add, and divide by the total mass $M$.
$ overline(x)=1/M integral.double_R x rho(x,y) dif A. $
For the triangle the numerator is $integral_0^2 x(1+x)(2-x) dif x=8/3$. Hence $overline(x)=4/5$. With uniform density the same calculation gives $2/3$. Extra mass on the right shifts the balance point to the right.

== Circular patches

When a region is round, a rectangular grid may hide its symmetry. Use radius $r$ and angle $theta$ with $x=r cos theta$ and $y=r sin theta$. The area of a narrow sector between radii $r$ and $r+Delta r$ is
$ 1/2 ((r+Delta r)^2-r^2) Delta theta. $

#plate[
  #image("../art/calculus-sector.svg", width: 94%, alt: "Two rays separated by a small angle cut a narrow ring. Its inner edge has radius r and its outer edge has radius r plus delta r.")
][The curved patch has radial thickness $Delta r$ and arc length approximately $r Delta theta$.]

The leading term is $r Delta r Delta theta$. The total of the extra squared-width terms vanishes as the maximum radial width shrinks, just as for cylindrical shells. Thus the polar area element is $r dif r dif theta$. The radius factor accounts for longer arcs at larger radii.

#worked[A weighted disk][
  Find the integral of $x^2+y^2$ over a disk of radius $R$ centered at the origin. The height becomes $r^2$. Each angle runs through the full radial interval, so
  $ integral_0^(2pi) integral_0^R r^2 dot r dif r dif theta $
  $ =2pi R^4/4=(pi R^4)/2. $
  Dividing by the disk area gives average squared radius $R^2/2$. Giving equal weight to all radii would ignore the greater area of the outer rings.
]

#practice[
+ Integrate $f(x,y)=x+2y$ on $[0,2] times [0,1]$ in both orders.
+ For the coated triangle, find the vertical mass-center coordinate $overline(y)$. Compare with $overline(x)$.
+ Rewrite $integral_0^1 integral_(x^2)^x f(x,y) dif y dif x$ in the reverse order. Sketch the region first.
+ A half-disk of radius 2 above the $x$ axis has density $rho=1+x^2+y^2$. Find its mass using polar coordinates.
+ On the first-quadrant triangle $x+y<=1$, evaluate the integral of $x y$. Give a reason the answer must lie strictly between zero and $1/8$.
][
+ Integrating first in $y$ gives $integral_0^2 (x+1) dif x=4$. First in $x$ gives $integral_0^1 (2+4y) dif y=4$.
+ The numerator is $integral_0^2 (1+x)(2-x)^2/2 dif x=2$ by expansion. Dividing by $10/3$ gives $3/5$, below $overline(x)=4/5$. The denser right side has shorter strips.
+ The region lies between $y=x^2$ and $y=x$ from zero to one. For fixed $y$ the horizontal range is $y<=x<=sqrt(y)$. Thus use $integral_0^1 integral_y^(sqrt(y)) f(x,y) dif x dif y$.
+ The mass is $integral_0^pi integral_0^2 (1+r^2)r dif r dif theta=pi(2+4)=6pi$. The extra radius comes from the area element.
+ Integrating over $0<=y<=1-x$ gives $1/2 integral_0^1 x(1-x)^2 dif x=1/24$. The area is $1/2$ and $x y<=(x+y)^2/4<=1/4$. The integrand is positive inside and strictly below the maximum there, giving the stated bounds.
]

= A camera move worth keeping

Return to the moving camera. This time the crew specifies a straight six-meter move. The camera waits at the start, travels, then rests at the far mark. Speed may reach 3 meters per second and acceleration magnitude may reach 2 meters per second squared. The controller sets the total duration in tenths of a second. The director wants velocity and acceleration to join continuously to rest at both ends.

We will build one family of motions, then find the shortest legal duration within that family. The construction gives a separate role to each derivative and lets us check every part of the move.

== Build the velocity first

Let $T$ be the travel time and $D$ the distance. Introduce normalized time $u=t/T$, so $u$ runs from 0 to 1. Write position as $s(t)=D p(u)$ during the move. A successful profile satisfies
$ p(0)=0, quad p(1)=1, $
$ p'(0)=p'(1)=0, quad p''(0)=p''(1)=0. $

To make $p'$ and its derivative vanish at both endpoints, build in double zeros. The simplest polynomial rate of this form is
$ p'(u)=C u^2(1-u)^2. $
It is nonnegative for $C>0$, so the camera never reverses. We want the total integral to be one.
$ 1=C integral_0^1 (u^2-2u^3+u^4) dif u $
$ =C(1/3-1/2+1/5)=C/30. $
Thus $C=30$. Integrating from zero yields
$ p(u)=10u^3-15u^4+6u^5. $

#plate[
  #image("../art/calculus-ramp.svg", width: 97%, alt: "The position is halfway at time one half, where the rate peaks. The position has horizontal tangents and the rate is zero at both ends.")
][The progress curve climbs from zero to one. Its derivative is a single symmetric pulse with unit area.]

A check at the endpoints gives $p(1)=10-15+6=1$, and
$ p''(u)=60u(1-u)(1-2u). $
This vanishes at both ends. Use constant position zero before $t=0$ and constant position $D$ after $t=T$. The one-sided velocities and accelerations match at the two joins.

== Translate shape into physical limits

Each time derivative brings down a factor $1/T$ by the chain rule.
$ v(t)=D/T p'(u), quad a(t)=D/T^2 p''(u). $
Stretching the duration by a factor of two halves peak speed and quarters peak acceleration. These predictions have the correct units because $p$ and $u$ are dimensionless.

#worked[Find the peak speed][
  The factor $u(1-u)=1/4-(u-1/2)^2$ has largest value $1/4$ at the midpoint. Hence $p'$ reaches $30/16=15/8$. The speed condition becomes
  $ (15D)/(8T)<=3. $
  For $D=6$, this requires $T>=3.75$ seconds.
]

For peak acceleration, check the endpoints and solve $p'''(u)=0$.
$ p'''(u)=60(1-6u+6u^2), $
$ u=(3 plus.minus sqrt(3))/6. $
At either root $u(1-u)=1/6$ and $abs(1-2u)=1/sqrt(3)$. Thus the maximum of $abs(p'')$ is $10/sqrt(3)$. The endpoints give zero. The two interior peaks have opposite signs.

#worked[Choose a duration the controller can use][
  For $D=6$, the acceleration condition is
  $ 60/(sqrt(3)T^2)<=2, quad T>=sqrt(10sqrt(3)). $
  This lower bound is about 4.162 seconds and exceeds the speed bound. The first allowed tenth is 4.2 seconds. At 4.1 seconds the peak acceleration is approximately 2.061, above the limit. At 4.2 it is about 1.964. The peak speed is about 2.679 meters per second.
]

== Audit the complete command

At $T=4.2$, compute a few timed checks before handing the controller its rule. The quarter-time value $p(1/4)=53/512$ and the midpoint value $p(1/2)=1/2$ follow by substitution. Since $p'(1-u)=p'(u)$, equal time windows at opposite ends cover equal distances. In particular $p(1-u)=1-p(u)$.

#plate[
  #table(columns: 4,
    table.header([Time in s], [Progress], [Position in m], [Speed in m/s]),
    [0], [0], [0], [0],
    [1.05], [$53/512$], [0.6211], [1.5067],
    [2.10], [$1/2$], [3.0000], [2.6786],
    [3.15], [$459/512$], [5.3789], [1.5067],
    [4.20], [1], [6.0000], [0],
  )
][Positions and speeds are rounded for display. The polynomial, evaluated at the actual clock time, specifies the motion between samples.]

The average velocity is $6/4.2$, about 1.429 meters per second. An average below the speed limit would leave open the possibility of a brief excessive peak. The derivative calculation bounded the entire curve. A third derivative would describe how fast acceleration changes. That quantity jumps at the joins for this profile, which is why the smoothness requirement must state exactly which derivatives are to agree.

== A second measure of the move

Suppose the crew compares moves by the score $J=integral_0^T v(t)^2 dif t$. The score penalizes short bursts of high speed. Substituting $u=t/T$ gives
$ J=D^2/T integral_0^1 (p'(u))^2 dif u. $
The integral depends only on the chosen shape. For fixed distance and profile a longer move has a smaller score. You can now evaluate the constant and use the result to compare schedules.

#practice[
+ A programmer proposes the cubic $q(u)=3u^2-2u^3$. Which endpoint conditions does it meet? Identify what would change abruptly at a join to rest.
+ The travel distance becomes four meters. Keep the quintic profile and both original limits. What is the shortest permitted duration in tenths of a second? Check the preceding tenth.
+ A rail runs from $(1,2)$ to $(4.6,6.8)$ meters. Use the six-meter timing. Find the position and the two velocity components at the midpoint of the move.
+ Compute the constant $integral_0^1 (p'(u))^2 dif u$ by expanding $900u^4(1-u)^4$. Compare the score of the 4.2-second move with one taking 5.6 seconds.
+ A new controller requires the third derivative of position to join continuously to rest as well. Construct a nonnegative polynomial rate with the necessary zeros, normalize its integral to one, and give the corresponding position polynomial.
][
+ We get $q(0)=0$, $q(1)=1$ and zero endpoint rates from $q'=6u(1-u)$. Since $q''=6-12u$ gives $plus.minus 6$ at the ends, acceleration jumps.
+ Peak speed gives $T>=15 dot 4/(8 dot 3)=2.5$. Acceleration gives $T>=sqrt(20/sqrt(3))$, about 3.398 seconds. At 3.4 the peak acceleration is $40/(sqrt(3) dot 3.4^2)$, about 1.998. At 3.3 it is about 2.121, too high. The answer is 3.4 seconds.
+ Half of $(3.6,4.8)$ added to $(1,2)$ gives $(2.8,4.4)$. The velocity is $(3.6,4.8)(15/8)/4.2=(45/28,15/7)$ meters per second.
+ The constant is $900(1/5-4/6+6/7-4/8+1/9)=10/7$. Therefore $J=10D^2/(7T)$. Equal distances give score ratio $5.6/4.2=4/3$, shorter move first.
+ Use $p'(u)=C u^3(1-u)^3$. Its first two derivatives vanish along with it at each end. The unscaled area is $1/4-3/5+3/6-1/7=1/140$, so $C=140$. Integrating gives $p(u)=35u^4-84u^5+70u^6-20u^7$. At 1 the terms add to one and the first three position derivatives vanish at both boundaries.
]
