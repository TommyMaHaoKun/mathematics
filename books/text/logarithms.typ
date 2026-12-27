#import "../press.typ": *
#show: course.with("logarithms", 14, 17, [How many equal steps of growth take you from one size to another?])
#start[You can use integer powers and roots, solve simple equations and inequalities, and read a function graph.][You will solve for unknown exponents, measure ratios on logarithmic scales, and design a keyboard with evenly spaced pitch steps.]

= The missing exponent

A copier doubles the width of a design each time it runs. A strip one centimeter wide becomes 2, 4, 8 and finally 16 centimeters wide. Which calculation answers “How wide after four runs?” Which calculation answers “How many runs to reach 16?”

#plate[
  #image("../art/logarithms-ladder.svg", alt: "Exponents −2, −1, 0, 1, 2, 3, 4 correspond to powers of two 1/4, 1/2, 1, 2, 4, 8, 16.", width: 96%)
][Move one place right to add one to the exponent and multiply the value by two. Going left reverses both actions.]

A power takes an exponent and returns a value. A logarithm starts with a value and asks for the exponent. The statements
$ 2^4=16 quad "and" quad log_2 16=4 $
give the same information. Read the second aloud as “log base two of sixteen is four.” The small 2 tells us which repeated factor to use.

== Zero and negative steps

Moving left from two gives $2^0=1$. Another step gives $2^(-1)=1/2$, then $2^(-2)=1/4$. This keeps each rightward step equal to a doubling. Thus $log_2 1=0$ and $log_2 (1/4)=-2$. A negative answer counts steps backward. The quantity inside the logarithm remains positive.

#worked[Follow a different multiplier][
  Find $log_3 (1/27)$. Begin at one. Dividing by three gives $1/3$, then $1/9$, then $1/27$. That is three steps backward, so the answer is $-3$. Check with $3^(-3)=1/3^3=1/27$.
]

#block(breakable: false)[
== What is half a doubling?

Suppose a second copier can perform two identical smaller enlargements whose combined effect is to double the width. The new multiplier $r$ must be positive and satisfy $r^2=2$. Hence $r=sqrt(2)$. A half step multiplies by $sqrt(2)$, so $log_2 sqrt(2)=1/2$. Multiplication by 1.5 twice would give 2.25, overshooting the intended factor.
]

More generally, for $b>0$ and a positive integer $n$, define $b^(1/n)$ as the positive $n$th root of $b$. For any integer $m$, the power $b^(m/n)$ means $(root(n,b))^m$. This keeps the exponent law $b^u b^v=b^(u+v)$ for rational exponents. To see why, write both exponents with a common denominator. They then count steps using the same root as the multiplier.

#idea[The logarithm][
  For $b>0$ with $b!=1$ and $x>0$,
  $ log_b x=y quad "exactly when" quad b^y=x. $
  The base is $b$ and the argument is $x$. The result is the unique real exponent giving that argument.
]

Where does $log_2 3$ belong? Because $2^1<3<2^2$, the answer lies between one and two. Since $2^(3/2)=sqrt(8)<3$, the required exponent exceeds $1.5$. Keeping smaller and smaller steps lets us locate a real exponent even when no fraction gives the answer exactly.

To see why no fraction works here, suppose $2^(m/n)=3$ for positive integers $m,n$. Raising both sides to $n$ gives $2^m=3^n$. The left side is even and the right side is odd. Thus the exact answer $log_2 3$ is irrational.

#practice[
+ Translate $5^3=125$ into a logarithm. Translate $log_7 49=2$ back into a power.
+ Evaluate $log_2 (1/8)$, $log_9 1$ and $log_10 10000$ by naming the relevant powers.
+ What is $log_4 2$? How about $log_4 8$? Check using square roots.
+ A copier begins with a strip three centimeters wide. How many whole doublings reach 48 centimeters? Which ratio belongs inside the logarithm?
+ Locate $log_3 20$ between consecutive integers. Locate $log_2 (1/5)$ in the same way.
+ Prove that $log_3 2$ is irrational. Why can you assume the numerator and denominator of a proposed fraction are positive?
][
+ The first statement gives $log_5 125=3$. The second gives $7^2=49$. In either direction the base stays the same.
+ The powers are $2^(-3)=1/8$, $9^0=1$ and $10^4=10000$. Thus the answers are $-3$, 0 and 4.
+ Since $4^(1/2)=2$, the first answer is $1/2$. Three half steps give $4^(3/2)=2^3=8$, so the second is $3/2$.
+ The required factor is $48/3=16$. The count is $log_2 16=4$. Using 48 alone would describe a strip that began at one centimeter.
+ Since $3^2=9<20<27=3^3$, the first lies between two and three. Since $2^(-3)=1/8<1/5<1/4=2^(-2)$, the second lies between $-3$ and $-2$.
+ The exponent is positive because three must be raised above its zeroth power to reach two. Write any proposed rational value as $m/n$ with $m,n>0$. Then $3^m=2^n$, impossible because an odd number cannot equal an even number.
]

= Why a logarithm is a function

Try to label a number line with the exponent needed to reach each value. Which numbers get labels? Which numbers would get more than one? The answers depend on the base.

For $b>1$, multiplying by $b$ moves a positive value upward. Positive fractional steps also increase it. For $0<b<1$, every positive step decreases the value. For instance, $(1/2)^x=2^(-x)$ reverses the direction of a base-two journey.

#plate[
  #image("../art/logarithms-graphs.svg", alt: "The base-two curve rises through (1, 0) and (4, 2). The curve with base 1/2 falls through (1, 0) and (4, −2). Both have domain x greater than zero.", width: 93%)
][Both logarithms pass through $(1,0)$. The solid curve rises, while the dashed curve falls. Their heights at each input are opposites.]

== Extend from fractional to real steps

We use a property of real exponentiation. For a positive base different from one, the fractional-power rule extends continuously to every real exponent, keeping the exponent laws. For $b>1$ the function $b^y$ increases strictly from values arbitrarily close to zero to values arbitrarily large. For $0<b<1$ the direction reverses.

#block(breakable: false)[Here is the idea behind filling the gaps. For $b>1$, the factor for a step of length $1/n$ approaches one. If $b^(1/n)$ stayed at least $1+c$ for some fixed $c>0$ and arbitrarily large $n$, we would have
$ b >= (1+c)^n >= 1+n c. $
The last inequality comes from multiplying out and keeping just the constant and linear terms. Its right side eventually exceeds $b$. Thus finer fractional steps can reduce the ratio between neighboring powers as much as we like.]

Continuity supplies an exponent for every positive value. Strict increase or strict decrease prevents two exponents from giving the same value. This is why the logarithm has exactly one output for each positive input.

#idea[Inverse rules][
  With an allowed base $b$, the domain of $log_b$ is $(0,oo)$ and its range is the whole real line. Reversing a power and reversing a logarithm give
  $ log_b (b^y)=y, quad b^(log_b x)=x $
  for real $y$ and positive $x$. Swapping coordinates reflects the graph of $y=b^x$ across the diagonal $y=x$.
]

#worked[Read the direction before the sign][
  Evaluate $log_(1/2) 8$. To reach eight by multiplying repeatedly by one half, go backward three steps. Thus $(1/2)^(-3)=8$, giving $-3$. For a base between zero and one, inputs greater than one give negative logarithms.
]

== Why some bases and inputs are excluded

At base one every power is one. The request $log_1 1$ would have every exponent as an answer, and $log_1 2$ would have none. At base zero a negative exponent would require division by zero. At a negative base, the exponent $1/2$ would have no real value. These bases cannot support the real exponential function we need to reverse.

For any allowed base, a power is always positive. Consequently $log_b 0$ and $log_b (-5)$ are undefined in the reals. For $b>1$ the logarithm becomes arbitrarily negative as its positive input approaches zero. Its graph approaches the vertical line $x=0$ without reaching it.

#block(breakable: false)[
== Move the domain with the graph

For $g(x)=2+log_2 (x-3)$ the logarithm receives $x-3$. Its domain requires $x-3>0$, so the graph lies to the right of the line $x=3$. A known input $u$ for the old rule reappears when $x-3=u$. Thus every old point $(u,v)$ moves to $(u+3,v+2)$.

#plate[
  #table(columns: 3,
    [Input to the log], [New $x$], [New height],
    [$1/2$], [3.5], [1],
    [1], [4], [2],
    [2], [5], [3],
    [4], [7], [4],
  )
][The line $x=3$ is the new vertical asymptote. Adding two changes every height but leaves the allowed inputs alone.]
]

#practice[
+ Sketch $y=log_3 x$ using $x=1/9,1/3,1,3,9$. Which three corresponding points would you mark on $y=3^x$?
+ Find $log_(1/3) 27$ and $log_(1/3) (1/9)$. Explain the opposite signs.
+ Simplify $log_7 (7^(-4))$ and $5^(log_5 11)$. Which inverse rule did you use each time?
+ Find the domain of $f(x)=log_2 (5-2x)$. What happens to the graph as $x$ approaches the excluded boundary from within the domain?
+ Decide whether $log_b 9$ can equal zero for any allowed base. Find an allowed base for which it equals $-2$.
+ Explain why the equation $log_b x=log_b y$ implies $x=y$, even when $b<1$.
+ Find the horizontal intercept of $g(x)=2+log_2 (x-3)$. Verify that the input belongs to the domain.
][
+ The heights are $-2,-1,0,1,2$ in order. The exponential graph reverses the coordinates. Three examples are $(-1,1/3)$, $(0,1)$ and $(2,9)$.
+ Since $(1/3)^(-3)=27$ and $(1/3)^2=1/9$, the answers are $-3$ and 2. Positive steps shrink a power of a base below one.
+ Taking a logarithm after a matching power returns $-4$. Taking a power after a matching logarithm returns the positive argument 11.
+ Require $5-2x>0$, so $x<5/2$. As $x$ increases toward $5/2$, the argument tends to zero from above and the logarithm becomes arbitrarily negative.
+ A zero exponent gives $b^0=1$ for every allowed base. To get $-2$ require $b^(-2)=9$, hence $b=1/3$ since the base must be positive.
+ Raise $b$ to the common value on both sides. The inverse rule gives $x=y$. The direction of change affects inequalities, while equal exponents still produce equal powers.
+ Set $log_2 (x-3)=-2$, so $x-3=1/4$. Thus the intercept is $(13/4,0)$. The input exceeds three, so the logarithm is defined.
]

= Products turn into sums

A design is enlarged by a factor of eight and then by a factor of four. How many doublings would have the same effect? The first operation takes three doublings, the second takes two. Together they take five. The overall multiplier is $8 dot 4=32$.

#plate[
  #image("../art/logarithms-product.svg", alt: "Multiplying 1 first by 8 and then by 4 produces 32. On the base-two logarithmic scale, adding 3 and then 2 to 0 gives 5.", width: 96%)
][The upper row records sizes relative to the starting size. The lower row records the accumulated number of doublings.]

This is a numerical instance of $log_2 (8 dot 4)=log_2 8+log_2 4$. The reason is the law of exponents. Multiplying powers with the same base adds their exponents.

#worked[Derive the product rule][
  Let $u=log_b x$ and $v=log_b y$, with $x,y>0$ and an allowed base $b$. Then $x=b^u$ and $y=b^v$. Their product is $b^(u+v)$, so the unique exponent for $x y$ is $u+v$. We have proved
  $ log_b (x y)=log_b x+log_b y. $
]

Dividing the two powers gives $b^(u-v)$. Raising $x=b^u$ to the power $r$ gives $b^(r u)$. Reversing these equalities gives the other two basic rules.

#idea[Quotients and powers][
  For positive $x,y$, real $r$ and an allowed base,
  $ log_b (x/y) &= log_b x-log_b y, \
    log_b (x^r) &= r log_b x. $
  The square-root case has $r=1/2$. A reciprocal has $r=-1$. Setting $x=1$ in the quotient rule gives the same reciprocal identity.
]

== Expand and collect in either direction

#worked[Keep the denominator together][
  For positive $x$ and $y$ expand
  $ log_2 ((8x^3)/(sqrt(y))). $
  The fraction becomes a difference. The product in the numerator becomes a sum. Taking out the exponents gives
  $ 3+3log_2 x-1/2 log_2 y. $
  As a numerical check take $x=2$ and $y=16$. The argument is $64/4=16$ and the expanded calculation gives $3+3-2=4$.
]

Conversely, collect $2log_5 m+log_5 n-log_5 3$ by moving the coefficient two back into the exponent. The first two terms give $log_5 (m^2 n)$ and subtracting the last gives $log_5 (frac(m^2 n,3))$. The original expression requires both $m$ and $n$ to be positive. Keep those restrictions.

== A hidden absolute value

For $x!=0$ the expression $log_b (x^2)$ is defined even when $x<0$. The expression $2log_b x$ is defined only for $x>0$. Since $x^2=abs(x)^2$, an identity covering the full real domain is
$ log_b (x^2)=2log_b abs(x). $
For instance, $log_2 ((-4)^2)=4$ and $2log_2 abs(-4)=4$. The absolute value gives a positive number to square before applying the power rule.

#worked[Why addition inside is different][
  Test the proposed identity $log_2 (x+y)=log_2 x+log_2 y$ at $x=y=1$. The left side is one and the right side is zero. Addition of logarithms describes a product of arguments. A sum inside a logarithm may still simplify if you can factor it first. For $x>0$, $log_2 (x+3x)=log_2 (4x)=2+log_2 x$.
]

#block(breakable: false)[
== Many changes, one total

A set designer rescales a drawing in stages. The original width is 12 centimeters. The intermediate widths are 18 and 15, and the final width is 24. The first and last changes enlarge the drawing. The middle change shrinks it. What is the net number of doublings?

$ log_2 (18/12)+log_2 (15/18)+log_2 (24/15)
  = log_2 (24/12)=1 $

Each intermediate width occurs once in a numerator and once in a denominator. Multiplying the ratios cancels all intermediate measurements. We could also expand each quotient into a difference of logarithms and watch the terms cancel in pairs. A sum of this kind is called *telescoping*.
]

#practice[
+ Evaluate $log_3 45-log_3 5$ without approximating either logarithm.
+ For positive $a,b$, expand $log_5 (frac(25a^2,b^3))$. Keep track of the sign on each term.
+ Combine $3log_2 x-2log_2 y+1$ into one logarithm and state the original restrictions.
+ Let $L=log_2 3$. Express $log_2 72$ and $log_2 (3/16)$ in terms of $L$.
+ Explain precisely when $log_7 (x y)=log_7 x+log_7 y$ makes sense. Give an example where only the left side is defined.
+ Simplify $log_4 ((x-1)^2)$ on its full real domain. Check at $x=-1$.
][
+ Combine the terms into $log_3 (45/5)=log_3 9=2$, since $3^2=9$.
+ The numerator gives $log_5 25+2log_5 a$. Subtract the denominator term to obtain $2+2log_5 a-3log_5 b$.
+ Write one as $log_2 2$. The combined form is $log_2 (frac(2x^3,y^2))$ on $x>0$ and $y>0$, as required by the original terms.
+ Since $72=2^3 dot 3^2$, the first is $3+2L$. The second is $L-4$ because $16=2^4$.
+ Both individual logarithms require $x>0$ and $y>0$. At $x=-1$ and $y=-7$ the product is seven and the left side equals one, but neither separate logarithm is defined.
+ The argument is positive for $x!=1$. On that whole domain the expression becomes $2log_4 abs(x-1)$. At $x=-1$ this is $2log_4 2=1$, equal to $log_4 4$.
]

= Change the unit of a logarithm

A scale marked in doublings and a scale marked in triplings describe the same ratio. How many doublings make one tripling? The conversion factor is $log_2 3$. If a total growth factor takes $y$ triplings, it should take $y log_2 3$ doublings.

#plate[
  #image("../art/logarithms-bases.svg", alt: "The graphs of the base-two and base-three logarithms cross at (1, 0). At x = 3 their heights are about 1.585 and exactly 1, respectively.", width: 88%)
][At argument three the dashed graph has height one. The solid graph has height $log_2 3$. The same vertical scale factor connects the two curves at every input.]

#worked[Prove the conversion][
  Suppose $y=log_b x$. Then $b^y=x$. Take a logarithm in an allowed base $a$ on each side and apply the power rule.
  $ y log_a b=log_a x $
  Since $b!=1$, the factor $log_a b$ is nonzero. Dividing gives the *change of base formula*
  $ log_b x=(log_a x)/(log_a b). $
  This works whether either base is greater than or less than one.
]

== Use a calculator without losing the meaning

A key marked “log” often gives base ten. A key marked “ln” gives the natural logarithm, whose base we will construct from an area. For a change-of-base calculation, choose either and use the same key for the numerator and denominator. Enter the argument on top and the original base underneath.

For example, $log_3 70$ must lie between three and four since $27<70<81$. Computing $(log_10 70)/(log_10 3)$ gives approximately $3.867147$. Reversing the two entries would give an answer below one, which the initial bounds rule out immediately.

#idea[Two useful consequences][
  Changing $log_b a$ to base $a$ gives $log_b a=1/(log_a b)$. Changing $log_b c$ to base $a$ gives
  $ (log_a b)(log_b c)=log_a c. $
  For the first identity $a,b$ must both be allowed bases. For the second, $c$ may be any positive number.
]

== Estimate by trapping an exponent

To find $z=log_2 3$, start with $1<z<2$. At the midpoint $3/2$ the power is $sqrt(8)<3$. At the midpoint of the remaining interval, $7/4$, compare $2^7$ with $3^4$. Since $128>81$, the power $2^(7/4)$ is above three. This gives $3/2<z<7/4$.

Each test halves the interval, a procedure called *bisection*. We can make every comparison at a rational trial $m/n$ with $n>0$ by comparing the integers $2^m$ and $3^n$ when $m$ is nonnegative. Raising positive values to the same positive power preserves order.

#plate[
  #table(columns: 3,
    [Trial exponent], [Integer comparison], [Conclusion],
    [$3/2$], [$8<9$], [$z>3/2$],
    [$7/4$], [$128>81$], [$z<7/4$],
    [$13/8$], [$8192>6561$], [$z<13/8$],
    [$25/16$], [$33554432<43046721$], [$z>25/16$],
  )
][The last two bounds put $z$ between 1.5625 and 1.625. The exact comparisons avoid rounding the powers.]

#block(breakable: false)[
== What rounding can conceal

Suppose you replace $log_2 3$ by 1.585 and use the result to find the number of doublings equivalent to 100 triplings. An error of 0.0005 in the original logarithm could turn into an error of 0.05 in the final exponent. Rounding once at the end usually protects more useful digits.

#worked[Certify a rounded value][
  A calculator suggests $z approx 1.5849625$. To check the rounding to three decimal places, it is enough to trap $z$ strictly between 1.5845 and 1.5855. Repeated multiplication gives $2^84<3^53$ and $3^41<2^65$. Hence
  $ 1.5845<84/53<z<65/41<1.5855. $
  The rounded result is 1.585. The two trial fractions can be checked with integer arithmetic. For example, $2^65=36893488147419103232$ while $3^41=36472996377170786403$, establishing the upper bound.
]
]

#practice[
+ Evaluate $log_4 32$ by changing to base two. Check using a power of four.
+ Estimate $log_5 18$ to three decimal places. Give consecutive integer bounds first.
+ Simplify $(log_2 7)(log_7 11)(log_11 8)$ without evaluating the separate factors.
+ A student writes $log_3 5=(log_10 3)/(log_10 5)$. Use sizes to expose the mistake, then correct it.
+ Show that $log_4 x$ is half of $log_2 x$ for every positive $x$. Describe what happens to graph points below the horizontal axis.
+ Starting with $1<log_3 5<2$, use two midpoint tests to narrow the interval. Check each rational test by using integers.
][
+ The quotient is $5/2$ because $32=2^5$ and $4=2^2$. Checking, $4^(5/2)=2^5=32$.
+ Since $5<18<25$, the answer lies between one and two. Computing $(log_10 18)/(log_10 5)$ gives about 1.795889, hence 1.796.
+ The first two factors combine to $log_2 11$, and the last then gives $log_2 8=3$.
+ The left side is above one because $5>3$. The proposed right side is below one. The correct formula is $(log_10 5)/(log_10 3)$.
+ Change to base two. The denominator is $log_2 4=2$. Negative heights are also halved, so they move upward toward zero while staying negative.
+ At $3/2$, compare $3^3=27$ with $5^2=25$. Thus the exponent is below $3/2$. At $5/4$, compare $3^5=243$ with $5^4=625$, so the exponent is above $5/4$. The interval is $(5/4,3/2)$.
]

= Solve equations in both directions

An unknown can hide in the exponent, in the argument of a logarithm or in the base itself. Look first for the operation that would expose it. For $7^x=20$ take a logarithm. For $log_7 x=2$ raise seven to a power. For $log_b 8=3$ find a base whose cube is eight.

#worked[An exponent with two terms][
  Solve $5^(2t-1)=18$. The exponent itself is $log_5 18$. Thus
  $ 2t-1=log_5 18, quad t=(1+log_5 18)/2. $
  Since the exponent lies between one and two, $t$ lies between one and 1.5. The decimal value is about 1.398.
]

== Record the allowed inputs first

Consider
$ log_2 (x-1)+log_2 (x+2)=2. $
The first logarithm needs $x>1$ and the second needs $x > -2$. Together they require $x>1$. Now the sum can be collected into a single logarithm, giving
$ (x-1)(x+2)=2^2=4. $
Rearrange to $x^2+x-6=(x-2)(x+3)=0$. The candidates are 2 and $-3$.

#plate[
  #image("../art/logarithms-domain.svg", alt: "The parabola y = (x − 1)(x + 2) meets y = 4 at −3 and 2. Only x = 2 is in the shaded domain x greater than one.", width: 91%)
][The product equals four at two points. Only the shaded side of $x=1$ belongs to the original logarithm equation.]

At 2 the arguments are one and four. Their logarithms give $0+2=2$. At $-3$ the two arguments are negative. Their product is positive, but neither logarithm exists. Combining the terms without preserving the domain would have introduced a second candidate.

#worked[The same exponent on both sides][
  Solve $3^(x+1)=2^(2x)$. Write the right side as $4^x$ and the left as $3 dot 3^x$. Divide by the positive quantity $3^x$.
  $ (4/3)^x=3, quad x=(log_10 3)/(log_10 (4/3)). $
  The exponent is about 3.819. Indeed $(4/3)^3<3<(4/3)^4$, so the answer belongs between three and four.
]

== Turn a repeated expression into a variable

When an equation contains $4^x$ and $2^x$, the identity $4^x=(2^x)^2$ may turn it into a quadratic. This can avoid taking the logarithm of a sum.

#worked[Two possible exponents][
  Solve $4^x-5 dot 2^x+4=0$. Put $u=2^x$, with $u>0$. The equation becomes
  $ u^2-5u+4=(u-1)(u-4)=0. $
  Both candidates are positive. The equations $2^x=1$ and $2^x=4$ give $x=0$ and $x=2$, respectively. Substitution verifies both.
]

For a quadratic in $log_2 x$ the new variable can be any real number, including a negative one. The argument $x$ must be positive. For example, $(log_2 x)^2=9$ gives $log_2 x=3$ or $-3$, so $x=8$ or $1/8$.

#block(breakable: false)[
== A base as the unknown

In $log_b 9=2$, exponentiation gives $b^2=9$. Only the positive candidate $b=3$ is an allowed base. A different issue appears in $log_b 1=0$. Every positive $b!=1$ works because the zeroth power is always one.

#worked[When the base appears twice][
  Solve $log_x 16=log_2 x$. We need $x>0$ and $x!=1$. Let $u=log_2 x$, so $u!=0$. By change of base the equation becomes $4/u=u$. Thus $u^2=4$ and $u=2$ or $u=-2$. Converting back gives $x=4$ and $x=1/4$. Check the second candidate by raising one quarter to the power $-2$. The result is 16, just as required.
]

If an equation uses several variable bases, changing them to a single fixed base turns the condition “base different from one” into an ordinary denominator restriction. For example, $log_x 3+log_3 x$ becomes $1/u+u$ with $u=log_3 x$. Choosing $u=0$ would produce division by zero because the original base would be one.
]

#practice[
+ Solve $2^(3x+1)=7$. Give an exact answer and a decimal to three places.
+ Solve $log_3 (2x-1)=2$ and verify the argument condition.
+ Find all real solutions of $log_2 (x+3)-log_2 (x-1)=2$. State the domain before combining.
+ Solve $9^x-2 dot 3^x-3=0$. Why can one quadratic root be discarded?
+ Find both solutions of $(log_5 x)^2-log_5 x-2=0$.
+ Find every allowed base satisfying $log_b 16=-2$. Explain why a base above one could not work.
][
+ Taking a base-two logarithm gives $3x+1=log_2 7$. Thus $x=(log_2 7-1)/3 approx 0.602$. Substitution restores exponent $log_2 7$.
+ The argument must equal nine, so $2x-1=9$ gives $x=5$. It satisfies $x>1/2$ and the argument is positive.
+ Require $x>1$. The combined equation gives $(x+3)/(x-1)=4$. Thus $x+3=4x-4$, so $x=7/3$. It lies in the domain, and the two arguments have ratio four.
+ Set $u=3^x>0$. Factoring gives $(u-3)(u+1)=0$. The root $-1$ is impossible for a positive power value. The remaining equation $3^x=3$ gives $x=1$.
+ Put $u=log_5 x$ and factor $(u-2)(u+1)=0$. Both 2 and $-1$ are legal logarithm values. Their arguments are $5^2=25$ and $5^(-1)=1/5$.
+ The base must satisfy $b^(-2)=16$, so $b^2=1/16$ and $b=1/4$. A negative power of a base above one would be smaller than one.
]

= The base decides the direction

A quantity is halved each hour. If the amount is at least one eighth of the starting amount, could four hours have passed? Each extra hour makes the ratio smaller. At three hours it is exactly one eighth, and after that it falls below the threshold.

This example asks when $(1/2)^t>=1/8=(1/2)^3$. The answer is $t<=3$, restricted to $t>=0$ for elapsed time. Larger outputs correspond to *smaller* exponents because the base lies between zero and one.

#idea[Compare powers or logarithms][
  If $b>1$, the functions $b^x$ and $log_b x$ both preserve order on their domains. If $0<b<1$, both reverse order. For example, for positive $u,v$ and $0<b<1$,
  $ log_b u>log_b v quad "exactly when" quad u<v. $
  The same direction rule holds when equality is allowed.
]

== Keep the boundary of the domain

Solve $log_(1/2) (x-1)>=-2$. The argument condition is $x>1$. The base is below one, so applying its exponential reverses the comparison. We get
$ x-1<=(1/2)^(-2)=4. $
Combining the requirements gives $1<x<=5$.

#plate[
  #image("../art/logarithms-inequality.svg", alt: "The graph of the base-one-half logarithm of x − 1 falls from above the panel just right of 1 to the point (5, −2). The solution interval excludes 1 and includes 5.", width: 90%)
][The graph lies on or above the dashed level $-2$ over the marked interval. The open endpoint at one is the edge of the domain.]

Test $x=2$ to check the side you kept. The log of one is zero, which is at least $-2$. At $x=1$ the logarithm would have argument zero. At five the height is exactly $-2$, so five belongs.

== A threshold measured in whole steps

#worked[The difference between reaching and passing][
  A zoom setting multiplies each length by 1.08 per step. Find the first whole step that makes lengths at least twice as large. We require
  $ 1.08^n>=2, quad n>=(log_10 2)/(log_10 1.08) approx 9.00647. $
  Nine gives $1.08^9 approx 1.99900$, just short. Ten gives $1.08^10 approx 2.15892$. Rounding the logarithm to nine would choose a setting below the target.
]

If the boundary were exactly an integer, the words “at least” would include it and “more than” would exclude it. When a displayed result is close to an integer, check the neighboring powers in the original inequality before deciding.

#block(breakable: false)[
== Compare a mean of logs with a log of a mean

For positive $x,y$ the two quantities
$ (log_2 x+log_2 y)/2 quad "and" quad log_2 ((x+y)/2) $
look similar. The first corresponds to the *geometric mean* $sqrt(x y)$ because of the product and power rules. The second uses the arithmetic mean. Which is larger?

#worked[Begin with a square][
  Since $(sqrt(x)-sqrt(y))^2>=0$, expansion gives $x+y>=2sqrt(x y)$. Divide by two and use the increasing base-two logarithm to obtain
  $ (log_2 x+log_2 y)/2<=log_2 ((x+y)/2). $
  Equality requires $sqrt(x)=sqrt(y)$, or $x=y$. For the base $1/2$, taking the logarithm reverses this inequality.
]
]

At $x=1$ and $y=9$ the means are 3 and 5. A scale where equal ratios have equal spacing places 3 halfway between 1 and 9. The arithmetic midpoint five describes an ordinary linear scale. We will use both kinds of scale later.

#practice[
+ Solve $log_3 (2x+1)<2$. Give the answer as an interval and test one point.
+ Solve $log_(1/3) (2x-1)<1$. State the argument condition even if it is automatic in the final answer.
+ Compare $log_(1/4) 7$ and $log_(1/4) 9$ without using a calculator. Which is larger?
+ Find the least whole $n>=0$ satisfying $2^n>64$. What changes if the sign is $>=$?
+ For positive $x$, solve $log_2 x+log_2 (x+2)<=3$. Factor the quadratic and intersect with the domain.
+ Find the number halfway between 4 and 25 on a logarithmic scale. Show that changing the base does not change this midpoint.
][
+ The argument requires $x > -1/2$. Since $log_3 x$ increases, $2x+1<9$, giving $x<4$. The interval is $(-1/2,4)$. At zero the log is zero, below two.
+ Require $x>1/2$. Reversing the comparison yields $2x-1>1/3$, hence $x>2/3$. These inputs already satisfy the argument condition.
+ Because $7<9$ and the base lies below one, $log_(1/4) 7>log_(1/4) 9$. Both values are negative.
+ Six doublings give exactly 64. A strict excess first occurs at seven. Allowing equality gives six instead.
+ Combining gives $x(x+2)<=8$. Thus $(x+4)(x-2)<=0$, which holds from $-4$ through 2. Intersecting with $x>0$ leaves $(0,2]$.
+ The geometric mean is $sqrt(4 dot 25)=10$. For any allowed base $b$, $log_b 10=(log_b 4+log_b 25)/2$, so the middle position is independent of the choice of scale unit.
]

= Measure growth and decay

A stage light begins at 300 brightness units. Each second it keeps 85 percent of its current brightness. The operator wants to know when the light falls below 50 units. Is the first whole-second reading below 50 at 11 seconds or at 12?

#plate[
  #image("../art/logarithms-decay.svg", alt: "Brightness over t seconds decreases from 300 to 150 at about 4.27 seconds. Readings at seconds 11 and 12 sit just above and below 50.", width: 94%)
][The two points near the dashed line show readings at 11 and 12 seconds. The first is so close to the threshold that we need a numerical check.]

Assume brightness varies continuously and that equal time intervals give equal factors, even over fractions of a second. Then
$ B(t)=300 dot 0.85^t $
for $t>=0$. Dividing the target by the initial value leaves the required ratio $50/300=1/6$.

#worked[Calculate a crossing time][
  At equality $0.85^t=1/6$, so
  $ t=(log_10 (1/6))/(log_10 0.85) approx 11.02493. $
  Both logarithms are negative, which gives a positive time. The model is decreasing, so the light is below 50 after that time. At eleven seconds it gives about 50.203. At twelve it gives about 42.673. Twelve is the first whole-second reading below 50.
]

== Separate the starting size from the factor

For a positive quantity modeled by $A(t)=A_0 b^t$, $A_0$ is the value at time zero. A growth of $r$ per unit time, as a fraction of the current value, gives $b=1+r$. A decrease by a fraction $r$ gives $b=1-r$. For this model the factor must be positive.

The ratio between observations depends only on the elapsed time.
$ A(t+h)/A(t)=(A_0 b^(t+h))/(A_0 b^t)=b^h $
For any target factor $c>0$ and $b!=1$, the signed time difference is $h=log_b c$. A negative $h$ points to an earlier time in the model. The initial amount has canceled. This is why two lights using the same decay factor take the same time to halve even when they begin at different brightness levels.

#idea[Doubling time and half-life][
  For $b>1$, the doubling time is $D=log_b 2$. Equivalently $A(t)=A_0 dot 2^(t/D)$. For $0<b<1$, the half-life is $H=log_b (1/2)$ and $A(t)=A_0 dot 2^(-t/H)$. Each expression counts elapsed doubling or halving intervals.
]

For the stage light, $H=log_(0.85) (1/2) approx 4.265$ seconds. Two such intervals reduce 300 to 75. Three reduce it to 37.5. This independently places the 50-unit crossing between 8.53 and 12.80 seconds.

#block(breakable: false)[
== Recover a model from two observations

#worked[Infer a factor, then predict a value][
  A different display has brightness 160 at second two and 20 at second eleven. Under an exponential model with a positive factor $b$ per second,
  $ b^9=20/160=1/8. $
  Therefore $b=(1/8)^(1/9)=2^(-1/3)$. Every three seconds the brightness halves. We can start the clock at the first reading.
  $ A(t)=160 dot 2^(-(t-2)/3) $
  At second eight, two half-lives have passed since second two, giving 40 units.
]

The two measurements determine an exponential model if that model is assumed. They do not decide which kind of function the display follows. To test the assumption, compare a third observation with a prediction. If the display measured 90 at second five while the model predicted 80, we would have a specific discrepancy to investigate.

If the clock is changed to minutes, every new step contains sixty of the old steps. The new factor is $b^60$, and the numerical half-life becomes $H/60$. The physical time needed to halve the brightness stays the same.
]

#practice[
+ A light starts at 640 units and halves every eight seconds. Write a function of time and calculate its value at 20 seconds.
+ A pattern expands by five percent per step from 40 units. How many whole steps first give at least 120? Show the threshold calculation.
+ A display keeps 90 percent of its brightness per minute. When does it reach 30 percent of the initial brightness? At what whole minute is it first below that level?
+ In the opening model, find the time needed to go from 200 units down to 100. Explain why the starting time is unnecessary.
+ A positive exponential curve passes through $(2,12)$ and $(6,192)$. Find the factor per unit input and the value at zero.
+ A stage lamp has a constant background of 20 units. Its total reading is $20+160 dot 2^(-t/4)$. Find when the total reaches 60. Why does halving the total every four seconds give a different answer?
][
+ The model is $640 dot 2^(-t/8)$. At 20 seconds this gives $640 dot 2^(-5/2)=160/sqrt(2)=80sqrt(2)$, about 113.14 units.
+ Divide by 40 to require $1.05^n>=3$. Hence $n>=log_(1.05) 3 approx 22.517$, making 23 the first qualifying step.
+ Solve $0.9^t=0.3$ to get $t=log_(0.9) 0.3 approx 11.427$. Since the model decreases, the first whole minute below that level is twelve.
+ The ratio is $100/200=1/2$, so the time is the half-life $log_(0.85) (1/2) approx 4.265$ seconds. The ratio depends only on elapsed time.
+ Four steps multiply by $192/12=16$, so $b^4=16$ and $b=2$. Two steps backward from 12 divide by four, giving $A_0=3$.
+ Remove the background first. The changing part must reach $60-20=40$, a quarter of 160. Two half-lives take eight seconds. The fixed 20 stays present through every step, so the total itself never follows a halving rule.
]

= A logarithm drawn as an area

Draw the curve $y=1/t$ for $t>0$. Compare the area underneath from 1 to 2 with the area from 2 to 4. The second region is twice as wide. Its heights are smaller. Is the trade exact?

#plate[
  #image("../art/logarithms-area.svg", alt: "Plot of the reciprocal of t. Region A lies under the curve from 1 to 2 and region B from 2 to 4. The curve passes through (2, 1/2) and (4, 1/4).", width: 93%)
][Region A begins at one and ends at two. Doubling every horizontal coordinate and halving each height carries A exactly onto B.]

Match the point $(t,1/t)$ to $(2t,1/(2t))$. Under this transformation a little rectangle of width $w$ and height $h$ becomes one of width $2w$ and height $h/2$. The area is unchanged. Approximating each region by thinner and thinner rectangles proves the areas agree.

The same argument works for every positive factor $a$. Stretch horizontally by $a$ and scale heights by $1/a$. Each area under the curve between two positive endpoints is preserved when both endpoints are multiplied by $a$.

== Turn an area into a function

Let $L(x)$ be the area under $1/t$ from one to $x$ when $x>=1$. For $0<x<1$, use the negative of the area from $x$ to one. The sign convention means that going forward and back across the same strip cancels its contribution. Thus joining consecutive trips adds their signed areas, even when a trip goes left.

#worked[Prove a logarithm law geometrically][
  To travel from 1 to $a b$, stop at $a$. The first part has signed area $L(a)$. The second part goes from $a$ to $a b$. It is the scaled image of the trip from 1 to $b$, so its signed area is $L(b)$. Thus
  $ L(a b)=L(a)+L(b) $
  for all positive $a,b$. In particular, $L(1)=0$ and $L(1/a)=-L(a)$.
]

The function is strictly increasing because moving the endpoint to the right adds a positive area. It is continuous because moving the endpoint by a tiny distance near a fixed positive $x$ adds at most that distance times a bounded height. Also $L(2^n)=n L(2)$ for positive integers $n$, so the area can grow without bound. Reciprocals give arbitrarily large negative values.

== A distinguished base

Since $L$ rises continuously through every height, there is a unique positive number $e$ with $L(e)=1$. This definition picks a base directly from the geometry of the reciprocal curve.

#idea[Natural logarithm][
  The *natural logarithm* is $ln x=L(x)$. The base satisfying $ln e=1$ is approximately $2.718281828$. Its logarithm counts signed area in ordinary square units. A logarithm in base $b$ measures the same area in units of $ln b$ whenever $b>1$.
]

Why is $ln x$ really $log_e x$? For integers $m$ the product rule gives $L(e^m)=m$, including negative $m$ by reciprocals. For a rational exponent $m/n$ with $n>0$, taking the $n$th power multiplies the area value by $n$. Thus $n L(e^(m/n))=m$. Finally, approximate any real exponent by rationals. Continuity of $L$ and of the exponential function gives $L(e^y)=y$ for all real $y$. This proves the identification.

#block(breakable: false)[
== Bracket an area without a formula

#worked[Four rectangles on each side of the curve][
  Split $[1,2]$ into four equal pieces. The height $1/t$ decreases, so left endpoints give overestimates and right endpoints give underestimates. The lower sum is
  $ 1/4 (4/5+2/3+4/7+1/2) approx 0.63452. $
  The upper sum replaces the final $1/2$ by 1 and is about 0.75952. The actual value $ln 2 approx 0.69315$ lies between. Most terms in the two sums cancel when we subtract.

Halving the width of the rectangles halves this particular gap. A rectangle using the height at the midpoint of each interval might estimate the area more closely, but a new argument would be needed to guarantee an upper or lower bound.
]
]

#practice[
+ Express the signed area from 3 to 12 in terms of $ln 2$. Explain why doubling twice gives the same result.
+ If the signed area from 1 to $a$ is 2.5, what is the signed area from 1 to $1/a$? From $a$ to $a^3$?
+ Show directly from the picture of $1/t$ that $1/2<ln 2<1$.
+ With $n$ equal rectangles on $[1,2]$, show that the upper sum minus the lower sum is $1/(2n)$. How many are needed for a gap of at most 0.005?
+ Prove $2<e<4$ using bounds on $ln 2$ and the product rule.
+ Show that $ln(sqrt(e)/e^3)=-5/2$ by two different routes.
][
+ The area is $ln 12-ln 3=ln 4=2ln 2$. The intervals from three to six and six to twelve are each scaled copies of the trip from one to two.
+ A reciprocal gives $-2.5$. The area from $a$ to $a^3$ is $3ln a-ln a=2ln a=5$.
+ The region has width one. Its heights are strictly between $1/2$ and one except at the endpoints, so its area lies strictly between the corresponding rectangle areas.
+ The common width is $1/n$. Every interior endpoint height occurs once in each sum. The remaining difference is $(1-1/2)/n=1/(2n)$. Require $1/(2n)<=0.005$, so 100 rectangles suffice and fewer give a larger gap.
+ We have $ln 2<1$ and $ln 4=2ln 2>1$. Since the area function increases and $ln e=1$, its input lies strictly between two and four.
+ Combine the powers first to get $ln(e^(1/2-3))=-5/2$. Or subtract the logarithms to get $(1/2)ln e-3ln e=1/2-3=-5/2$.
]

= A rate that updates continuously

A graphics program enlarges an image for one second. One possible instruction adds 100 percent of the starting width at the end, doubling it. Another adds 50 percent of the *current* width at the end of each half second. That gives a factor of $1.5^2=2.25$. What happens when updates become extremely frequent?

With $n$ equal updates, each adds a fraction $1/n$ of the current width. The total factor is $(1+1/n)^n$. The updates get smaller while their number increases.

#plate[
  #table(columns: 3,
    [Updates], [Factor per update], [Total factor],
    [1], [2], [2],
    [2], [1.5], [2.25],
    [4], [1.25], [2.441406],
    [100], [1.01], [2.704814],
    [1000], [1.001], [2.716924],
  )
][Each row covers the same one second. The final column appears to approach the base $e$ from the area construction.]

== Bound a small logarithm

The area under $1/t$ from 1 to $1+h$ for $h>0$ fits between two rectangles. Both have width $h$. Their heights are the endpoint heights $1/(1+h)$ and 1.

#plate[
  #image("../art/logarithms-squeeze.svg", alt: "On the interval from 1 to 2, the area under the reciprocal curve is between the areas of rectangles of heights one half and one.", width: 82%)
][Shown for $h=1$. The lower rectangle fits inside the shaded region, which fits inside the upper rectangle.]

The two endpoint heights give $h/(1+h)<=ln(1+h)<=h$.

#block(breakable: false)[This inequality also holds for $-1<h<0$. The positive area from $1+h$ to 1 lies between $(-h) dot 1$ and $(-h)/(1+h)$. Negating that area reverses the comparisons and returns the same bounds on $ln(1+h)$.]

#worked[Prove the limiting factor][
  Use $h=1/n$ and multiply both bounds by $n$.
  $ n/(n+1)<=ln((1+1/n)^n)<=1. $
  The lower bound approaches one and the upper bound stays at one. Hence the middle expression approaches one. Applying the continuous exponential gives $(1+1/n)^n -> e$ as $n$ increases without bound.
]

The arrow means that we can eventually make the difference from the stated limit as small as we choose. The two bounds give a reason to trust what the table suggested.

== Choose a continuous rate

For a continuous proportional rate $k$ per unit time and elapsed time $t>=0$, replacing the update fraction by $frac(k t,n)$ gives the factor $(1+frac(k t,n))^n$. Take $n$ large enough that the factor per step is positive. The same calculation bounds the natural logarithm of the total factor between
$ (k t)/(1+frac(k t,n)) quad "and" quad k t. $
Both approach $k t$, so the total factor approaches $e^(k t)$. This works for negative $k$ too.

#idea[Continuous exponential model][
  $ A(t)=A_0 e^(k t) $
  Here $A_0>0$ is the initial value. The factor in one time unit is $e^k$, and conversely a factor $b>0$ per unit gives $k=ln b$. The fractional increase actually observed over one whole unit is $e^k-1$.
]

#block(breakable: false)[
#worked[Two meanings of ten percent][
  An image that grows by exactly ten percent in one second has factor 1.1 and continuous rate $ln(1.1) approx 0.09531$ per second. An image with continuous rate 0.1 per second has factor $e^(0.1) approx 1.10517$, a one-second increase of about 10.517 percent.
]
]

== A special slope

Put $z=e^h-1$ in the small-logarithm bounds. Then $ln(1+z)=h$. For $h>0$ the bounds imply
$ 1<=(e^h-1)/h<=e^h. $
For $h<0$, the bounds read $z/(1+z)<=h<=z$. Dividing by the negative number $h$ reverses both signs, giving $z/((1+z)h)>=1>=z/h$. Hence $e^h<=z/h<=1$ since $1+z=e^h$ is positive. As $h$ approaches zero, the quotient therefore approaches one. It is the slope of the secant through $(0,1)$ and $(h,e^h)$.

At a different starting input $x$, the secant slope is
$ (e^(x+h)-e^x)/h=e^x (e^h-1)/h. $
As the interval shrinks, the slope approaches $e^x$. The exponential in base $e$ has the remarkable property that its tangent slope equals its height at every input.

#practice[
+ A program updates eight times using a fraction $1/8$ per step. Find the total factor and compare it with the four-step value.
+ Use the rectangle bounds to enclose $ln(1.02)$ between two rational numbers. Explain why 0.02 is a slight overestimate.
+ A signal has continuous rate $-0.2$ per second. Find its factor after five seconds and its half-life.
+ What continuous rate doubles a size in twelve seconds? What factor does it give in three seconds?
+ Use the bound $n/(n+1)<=ln((1+1/n)^n)<=1$ to find an $n$ guaranteeing that the *logarithm* of the factor is within 0.001 of one.
+ Starting at input $x=ln 4$, what is the limiting slope of the graph $y=e^x$? What would the slope be for $y=3e^x$ there?
][
+ The factor is $(9/8)^8 approx 2.565785$, above $2.441406$ for four steps. Each update begins from a more recently enlarged width.
+ Here $h=1/50$, so $1/51<=ln(1.02)<=1/50$. The curve falls below height one on the interior, so the upper rectangle has strictly more area.
+ The five-second factor is $e^(-0.2 dot 5)=e^(-1) approx 0.36788$. Solving $e^(-0.2H)=1/2$ gives $H=ln(2)/0.2 approx 3.466$ seconds.
+ Require $e^(12k)=2$, so $k=ln(2)/12$ per second. In three seconds the factor is $e^(ln(2)/4)=2^(1/4)$, the positive fourth root of two.
+ The gap from one is at most $1/(n+1)$. Taking $n=1000$ gives a gap below 0.001 since $1/1001<0.001$.
+ The slope equals the height $e^(ln 4)=4$. Tripling the heights triples all secant slopes, so the second limiting slope is twelve.
]

= Read a scale built from ratios

Five observations at times $0,1,2,3,4$ give values $2,4,8,16,32$. On ordinary paper the early changes seem small compared with the later ones. Is there a way to draw this record so that the equal doublings are visible as equal steps?

#plate[
  #image("../art/logarithms-scales.svg", alt: "Five values double from 2 to 32 at evenly spaced times. Their graph bends upward on linear axes and forms a straight line on a logarithmic vertical axis.", width: 100%)
][The two panels show the same observations. On the right, each equal vertical step doubles the number on the scale.]

A *logarithmic axis* places a positive number $y$ at a position proportional to $log_b y$, possibly offset by a fixed distance. The printed labels still give the original values. For a base above one, an upward shift by one logarithmic unit multiplies the value by $b$.

The signed displacement between two marks depends on a ratio, since $log_b y_2-log_b y_1=log_b (y_2/y_1)$. Thus a rise from 2 to 8 takes the same distance as one from 5 to 20. Each multiplies the original value by four.

== Straighten an exponential

For $y=A b^x$ with $A,b>0$, taking base-ten logarithms gives
$ log_10 y=log_10 A+x log_10 b. $
On a graph with ordinary horizontal spacing and base-ten logarithmic vertical spacing, the right side is a line of slope $log_10 b$ and intercept $log_10 A$. Such a graph is called a *semilog plot*.

#worked[Use two points on the line][
  At $x=2$ an exponential model gives 30. At $x=5$ it gives 240. The ratio across three horizontal units is eight, so $b^3=8$ and $b=2$. Therefore $A=30/2^2=7.5$. On a base-ten semilog plot the slope is
  $ (log_10 240-log_10 30)/(5-2)
    =(log_10 8)/3=log_10 2. $
  Doubling in one unit corresponds to a rise of about 0.301 base-ten units.
]

Zero cannot be plotted on an ordinary logarithmic axis. Negative values cannot be plotted there either. A data table with zeros needs another representation or an explicit account of what those entries mean. The bottom tick on a logarithmic axis is some positive number chosen for that drawing.

== Two logarithmic axes

A power law $y=A x^p$ on $x>0$ with $A>0$ gives
$ log_10 y=log_10 A+p log_10 x. $
It becomes a line on a *log-log plot*, with slope $p$. Compare this with the exponential formula. The horizontal variable here is itself a logarithm.

#worked[Infer a power from a ratio][
  A model predicts that when a length is multiplied by four, a certain volume is multiplied by 64. Under the power law the ratios satisfy $4^p=64$, so $p=3$. Check using logs. On axes with any common base, the ratio of vertical change to horizontal change is
  $ frac(log_b 64,log_b 4)=frac(log_b (4^3),log_b 4)=3. $
]

#block(breakable: false)[
== Count decimal digits

For a positive integer $N$, having exactly $d$ decimal digits means $10^(d-1)<=N<10^d$. Take base-ten logs to find $d-1<=log_10 N<d$. Thus
$ d=floor(log_10 N)+1, $
where $floor(z)$ is the greatest integer at most $z$. For example, $log_10 (2^1000)=1000log_10 2 approx 301.030$, so $2^1000$ has 302 digits. Near an integer boundary, check the comparison with powers of ten directly or keep enough precision to distinguish the two adjacent intervals.

#worked[Recover the first digits as well][
  Carry more digits to obtain $1000log_10 2 approx 301.029995664$. Separate the integer part of the logarithm from the remaining fraction. Raising ten to those powers gives
  $ 2^1000 approx 10^301 dot 10^0.029995664 approx 1.07151 dot 10^301. $
  The leading digits come from the fractional part of the logarithm. The integer part locates the decimal point.
]
]

#practice[
+ Find the halfway mark between 10 and 1000 on a logarithmic axis. What about the halfway mark on a linear axis?
+ On a semilog plot with base-ten vertical units, a straight line rises two such units for every four horizontal units. What factor multiplies the original output per unit increase in $x$?
+ A positive function has a straight log-log plot of slope $-2$ and passes through $(1,12)$ in the original coordinates. Write the rule and evaluate it at 3.
+ A cube has edge length $s$ and surface area $6s^2$. What slope and intercept appear if you graph $log_2 A$ against $log_2 s$?
+ How many digits does $7^50$ have? Give a logarithmic estimate that settles the floor.
+ Two measured series each give three points on a straight semilog line. Must later observations lie on that same line? Explain with a numerical example.
][
+ The logarithmic midpoint is $sqrt(10 dot 1000)=100$, because both adjacent ratios are ten. The arithmetic midpoint is $1010/2=505$.
+ The slope is $2/4=1/2$, which is the base-ten log of the factor. The factor is $10^(1/2)=sqrt(10)$.
+ A log-log slope of $-2$ gives $y=A x^(-2)$. At $x=1$ the value forces $A=12$. Thus $y=12/x^2$ and $y(3)=4/3$.
+ Taking logs gives $log_2 A=log_2 6+2log_2 s$. The slope is two and the intercept in log coordinates is $log_2 6$.
+ Since $50log_10 7 approx 42.2549$, its floor is 42. The integer has 43 digits.
+ No. At times $0,1,2$ the readings $3,6,12$ fall on a straight semilog line. One series may continue to 24 while another becomes constant at 12. More information is needed to choose a model beyond the measured times.
]

= Multiply by sliding a ruler

Imagine a ruler of length 30 centimeters whose left end is labeled 1 and whose right end is labeled 10. Put each number $x$ between them at distance
$ d(x)=30log_10 x $
centimeters from the left end. Copy this ruler onto another strip. What does sliding one ruler relative to the other calculate?

#plate[
  #image("../art/logarithms-slide.svg", alt: "Two logarithmic scales from 1 to 10 slide alongside each other. Vertical guides pair the upper 1 with the lower 2 and the upper 3 with the lower 6.", width: 100%)
][Place 1 on the sliding ruler above 2 on the fixed ruler. The sliding 3 now lines up with 6 on the fixed ruler.]

The distance to the upper 3 from the lower left end is $d(2)+d(3)$. This equals $30log_10 (2 dot 3)=d(6)$. Placing two lengths end to end has carried out a multiplication.

== Make a scale on paper

Mark two strips using the table. A ruler with millimeter marks is enough to see the effect. Keep the 1 and 10 positions exact. A small error in aligning the two scales will move every reading.

#plate[
  #table(columns: 5,
    [Label], [1], [2], [3], [4],
    [Distance in cm], [0], [9.03], [14.31], [18.06],
    [Label], [5], [6], [8], [10],
    [Distance in cm], [20.97], [23.34], [27.09], [30],
  )
][The gap between 1 and 2 equals the gap between 5 and 10. Both gaps represent multiplication by two.]

#worked[Run the action backward][
  To divide 8 by 2, put the sliding 2 above the fixed 8. Read the fixed number aligned with the sliding 1. Its distance from the left is
  $ d(8)-d(2)=30log_10 (8/2)=d(4). $
  The alignment gives four. You can also read $8/4$ from the same setup by looking at which numbers line up.
]

== A product beyond the right edge

For $4 dot 6=24$, putting the sliding 1 above the fixed 4 sends the sliding 6 beyond the scale. We can subtract one ruler length by aligning the sliding *10* above the fixed 4 instead. This puts the sliding 6 at
$ d(4)+d(6)-30=30log_10 (24/10)=d(2.4). $
The reading is 2.4. We shifted by one factor of ten, so restore it to get 24.

For numbers outside the range from 1 to 10, separate out powers of ten. For example, $(0.04)(600)=(4 dot 10^(-2))(6 dot 10^2)=4 dot 6$. A rough estimate tells you whether to use 2.4, 24 or 240 for the final result. The ruler handles the significant digits while you track the powers of ten.

== What accuracy does a millimeter buy?

Suppose a fixed position should be $d(x)$ but a reading is one millimeter farther right. Let $y$ be the number at the new mark. Then
$ 30log_10 (y/x)=0.1, quad y/x=10^(1/300). $
This is approximately 1.0077, an overestimate of about 0.77 percent. A fixed positional error gives a fixed multiplicative error throughout the scale. Near the right end, neighboring numbers crowd together because a change of one unit represents a smaller fraction of the starting number.

#block(breakable: false)[
#idea[Half a distance takes a root][
  The mark halfway from the left end to $x$ is $sqrt(x)$ because $d(sqrt(x))=d(x)/2$. More generally, the midpoint of marks $a$ and $b$ is the mark for $sqrt(a b)$.
]

#worked[Read a square root outside the scale][
  To estimate $sqrt(45)$, choose marks 5 and 9 because their product is 45. Find the midpoint of their positions on the paper strip. It lies near 24.80 centimeters and should read about 6.71. The estimate is plausible because $6^2<45<7^2$. The scale can give a root even when the original number lies outside its labels.
]
]

#practice[
+ Calculate the positions of 7 and 9 on the 30-centimeter ruler, to the nearest millimeter.
+ Align the sliding 1 with the fixed 1.5. Which sliding mark lies above the fixed 9? Explain by distances.
+ How would you use the two strips to calculate $8 dot 7$ without going beyond the right edge? What reading must be rescaled?
+ Align the sliding 4 with the fixed 3. The sliding 1 falls off the left edge. What can you read under the sliding 10, and how do you recover the quotient?
+ A mark is one third of the way from 1 to 8. Which number is it? Explain without a calculator.
+ For a ruler twice as long, find the multiplicative effect of reading one millimeter too far right. Compare it with the original ruler's error.
][
+ The distances are $30log_10 7 approx 25.353$ cm and $30log_10 9 approx 28.627$ cm. To the nearest millimeter these are 25.4 and 28.6 cm.
+ The sliding mark must satisfy $d(1.5)+d(x)=d(9)$, so $1.5x=9$. It is 6.
+ Align the sliding 10 over the fixed 8 and look under the sliding 7. The reading is $56/10=5.6$. Multiplying by ten restores 56.
+ The sliding 1 would correspond to $3/4=0.75$, which is outside the fixed scale. Read under the sliding 10 instead. It gives $10 dot 3/4=7.5$. Divide by ten to recover 0.75.
+ The mark is $8^(1/3)=2$. Three equal logarithmic steps with factor two carry 1 to 8.
+ A 60-centimeter ruler gives factor $10^(0.1/60)=10^(1/600) approx 1.00385$. The excess is about 0.385 percent, roughly half the former percentage error. The new factor is the square root of the old one.
]

= Choose a tuning for a keyboard

You are designing a small electronic keyboard for a duet. Two players want to transpose a melody by sliding every note the same number of keys. They also want important pairs of notes to have frequency ratios close to $3/2$ and $5/4$. Can one equally spaced keyboard do both jobs?

Measure frequency in hertz, or cycles per second. An *octave* means a doubling of frequency. Use 240 Hz as the first note and 480 Hz as the note one octave higher. Let $N$ denote the number of equal steps between them. There are $N+1$ notes if we include both endpoints.

#plate[
  #image("../art/logarithms-tuning.svg", alt: "A scale with twelve equal steps. Ratios 1 and 2 mark the endpoints. The ratio 5/4 is just short of step four, and 3/2 is just beyond step seven.", width: 96%)
][A twelve-step octave. The arrows show target positions on a scale where equal distances represent equal ratios. The targets lie near steps four and seven.]

== Make equal steps behave alike

The transposition condition calls for the same frequency multiplier $r$ at every step. After $N$ steps we want $r^N=2$. Thus the frequency of note $j$ is
$ f_j=240 dot 2^(j/N). $
A move by $k$ steps from any note multiplies its frequency by $2^(k/N)$, since $f_(j+k)/f_j=2^(k/N)$. The starting note cancels. This is why using a fixed addition of hertz would fail the transposition test.

A convenient logarithmic unit for an interval is the *cent*. Define one octave to be 1200 cents. For frequencies $f_1,f_2>0$, the signed interval is
$ C=1200log_2 (f_2/f_1). $
The interval changes sign when the notes are reversed. Intervals add when ratios multiply. Every step on the proposed keyboard spans $1200/N$ cents.

#worked[Choose the nearest key][
  To represent a frequency ratio $1<=R<=2$ from the starting note, an ideal step number $j$ would solve $2^(j/N)=R$. Therefore
  $ j=N log_2 R. $
  For $N=12$ and $R=3/2$, the ideal number is about 7.01955. Choose the nearest integer, 7. Its interval is 700 cents, while the target is about 701.955 cents. The signed error is about $-1.955$ cents. A negative error puts the note lower than the target.
]

For fixed $N$, choosing the nearest integer minimizes the absolute error in cents because
$ abs(1200(j/N-log_2 R))=1200/N abs(j-N log_2 R). $
The positive scale factor is the same for every candidate key. A tie between neighboring keys would give two equally good choices in this measure.

== Set a tolerance and search systematically

The keyboard has room for at most 31 steps per octave. Each of the two target ratios must be within six cents of an available interval. Treat this as a design requirement. We want the smallest positive integer $N$ that works, so one successful trial will need a reason why all smaller values fail.

#plate[
  #image("../art/logarithms-divisions.svg", alt: "Three rows divide 1200 cents into 12, 19 and 31 equal steps. Long ticks indicate the steps closest to 5/4 and 3/2. Vertical guides mark both exact targets.", width: 96%)
][Longer ticks mark the nearest steps in three possible divisions. The dashed lines show the exact targets. Use calculations to judge the small errors.]

#block(breakable: false)[
== Narrow the search with one ratio

Start with $R=5/4$ and put $a=log_2 (5/4) approx 0.321928095$. Suppose key $k$ is within six cents. Since $6/1200=0.005$, we must have
$ a-0.005<=k/N<=a+0.005. $
Both bounds are positive. Solving the two inequalities for the positive integer $N$ gives
$ k/(a+0.005)<=N<=k/(a-0.005). $
At $N<=31$, $k$ must be at most ten because $31(a+0.005)<11$. Instead of testing 31 keyboards, we may check just ten short intervals for integer values.
]

#plate[
  #table(columns: 4,
    [$k$], [Lower bound], [Upper bound], [Allowed $N$],
    [1], [3.059], [3.155], [none],
    [2], [6.118], [6.311], [none],
    [3], [9.176], [9.466], [none],
    [4], [12.235], [12.621], [none],
    [5], [15.294], [15.776], [none],
    [6], [18.353], [18.932], [none],
    [7], [21.411], [22.087], [22],
    [8], [24.470], [25.242], [25],
    [9], [27.529], [28.398], [28],
    [10], [30.588], [31.553], [31],
  )
][Bounds are displayed to three decimal places. No endpoint lies within a rounding unit of an integer. Keep the unrounded logarithm for the final tests.]

#block(breakable: false)[
== Check a candidate against both targets

We have restricted the search to four keyboards using only the $5/4$ condition. The remaining task is to apply the $3/2$ test to each and check the winning frequencies. A calculator with logarithms is useful here. Keep exact expressions until you compare the errors with the tolerance.

#worked[A trial with nineteen steps][
  The second ratio $3/2$ alone would require $19log_2 (3/2) approx 11.1143$ steps. The nearest key, 11, spans $1200 dot 11/19 approx 694.737$ cents. Subtract the target of 701.955 cents to get about $-7.218$ cents. Its magnitude exceeds the six-cent tolerance. This trial illustrates the calculation to repeat for the four survivors.
]
]

#block(breakable: false)[
== A check using whole powers

When an error is near the cutoff, how could we decide without rounding a logarithm? The six-cent test is

$ -1/200<=k/N-log_2 R<=1/200. $

Multiply by $200N$ and rearrange.

$ 200k-N<=200N log_2 R<=200k+N $

Raising two to each power gives an exact comparison.

$ 2^(200k-N)<=R^(200N)<=2^(200k+N) $

#worked[Exclude three steps by hand][
  For $N=3$, $k=1$ and $R=5/4$, the lower bound would require $2^197<=(5/4)^600$. Compare these powers directly.

  $ frac(2^200,(5/4)^600)=(128/125)^200
    >=(1+100 dot 3/125)^2>8. $

  We used $(1+c)^100>=1+100c$ for $c>0$, keeping just two terms in the expansion. Dividing the numerator by eight still leaves a ratio above one, so the lower bound fails.
]
]

#practice[
+ On a twelve-step keyboard, find the nearest key to the ratio $5/4$ and the signed error in cents. Does this keyboard meet both conditions?
+ Verify the row $k=7$ in the table. Why would a test restricted to $N=12,19,31$ miss part of the required argument?
+ For each of $N=22,25,28,31$, find the nearest key to the ratio $3/2$ and the signed error in cents. Identify the smallest acceptable keyboard and explain why the search is complete.
+ On the winning keyboard find both target key numbers and their actual frequencies above 240 Hz. Compare with the exact targets in hertz. Check the $5/4$ error independently in cents.
+ The players also request the ratio $4/3$. Without another search, find a key for it on the winning keyboard and show that it meets the same six-cent requirement.
+ Could any finite equally divided octave contain an exact $3/2$ interval? Prove your answer using whole powers. What if the starting note is changed to 300 Hz?
][
+ The ideal key is $12log_2 (5/4) approx 3.86314$, so use key four. The signed error is $400-1200log_2 (5/4) approx 13.686$ cents. The $3/2$ error meets the tolerance but the $5/4$ error exceeds it.
+ With $a=log_2 (5/4)$, the bounds are $7/(a+0.005) approx 21.411$ and $7/(a-0.005) approx 22.087$. Only 22 is an integer in that range. Testing three proposed divisions would skip 22 and other candidates, leaving the smallest-size question open.
+ Round $N log_2 (3/2)$ to get $j$. Compute $frac(1200j,N)-1200log_2 (3/2)$ in cents. For $N=22,25,28,31$ the nearest keys are $13,15,16,18$ with errors about $+7.136,+18.045,-16.241,-5.181$. Only 31 passes. Every smaller division fails this test or the table's $5/4$ test.
+ Use keys 10 and 18. Their frequencies are $240 dot 2^(10/31) approx 300.136$ Hz and $240 dot 2^(18/31) approx 358.924$ Hz. The targets are 300 and 360 Hz, so the first is about 0.136 Hz high and the second about 1.076 Hz low. For the first key, $1200(10/31-log_2 (5/4)) approx 0.783$ cent, within six.
+ The product $(3/2)(4/3)=2$ fills an octave. Take the complementary key $31-18=13$. The target and actual intervals are both obtained by subtracting their $3/2$ counterparts from 1200. The error therefore reverses sign and is about $+5.181$ cents.
+ Exact agreement requires $2^(j/N)=3/2$, implying $2^(j+N)=3^N$. This equates an even integer to an odd one. Changing to 300 Hz leaves the ratio unchanged, so exact agreement remains impossible.
]
