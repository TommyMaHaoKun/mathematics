#import "../press.typ": *
#show: course.with("optimization", 17, 22, [How could you prove that no rearrangement of a workshop schedule would improve it?])
#start[You can solve linear systems, graph inequalities, differentiate a function of one variable and use dot products.][You will design feasible plans, find optima in continuous and discrete problems, and justify a recommendation with a bound or a proof.]

= What would count as best?

You have 20 meters of edging for three sides of a rectangular garden. A wall supplies the fourth side. Which rectangle has the greatest area? Before using calculus, try a few widths and ask which widths are even possible. Does the wall have to be long enough?

Let $x$ be the length of either edge perpendicular to the wall and let $y$ be the length of the third edge. Assume positive lengths, a long straight wall and no loss at the corners. If spare edging is allowed, the *constraints* are $x>0$, $y>0$ and $2x+y<=20$. Each allowed pair is *feasible*. The area $x y$ is the *objective*, the number we want to maximize.

#worked[Use the constraint before differentiating][
  At any feasible pair with spare edging, keep $x$ fixed and increase $y$. Since $x$ is positive, the area grows. Thus every maximum must use $y=20-2x$. For $0<x<10$,
  $ A(x)=x(20-2x)=50-2(x-5)^2. $
  A square is nonnegative, so the area is at most 50 square meters. Equality occurs at $x=5$ with $y=10$. We have both an upper bound and a feasible design attaining it.
]

An *optimizer* is a choice such as $(5,10)$. The *optimal value* here is 50. Several different choices can attain the same optimal value. Every feasible choice sets a lower bound on the best value in a maximization problem. Proving an upper bound that agrees with one choice settles the problem. For minimization, reverse those roles.

== When there is no winner

#plate[
  #image("../art/optimization-ends.svg", width: 90%, alt: "Two intervals extend from 2 to 8. Both include 8. The upper interval has a closed dot at 2, the lower an open circle there.")
][The function giving each point its own coordinate has a smallest value only on the top interval.]

Minimize $x$ subject to $2<x<=8$. The values are bounded below by 2, yet every feasible $x$ has a better neighbor $(2+x)/2$. The greatest lower bound, or *infimum*, is 2. The feasible set omits the point that would achieve it. This differs from an unbounded problem such as minimizing $-x$ for $x>=0$, where values can fall below every proposed finite bound. An infeasible problem such as $x>=3$ and $x<=1$ has no candidate at all.

A useful existence theorem says that a continuous real function attains its extrema on a nonempty closed, bounded subset of ordinary finite-dimensional space. Closed means it contains limits of convergent sequences of its own points. The garden's original positive constraints leave boundaries out. Our direct argument still proves existence by displaying the maximizing rectangle.

#practice[
+ If the wall allows only $y<=8$, find the best garden. Justify the use of all edging again.
+ Classify these minimizations. Use $x^2$ on $x>0$, $x^2$ on $x>=0$, and $x$ on the whole real line. Include a bound or an improving sequence.
+ Maximize $x+y$ for $x,y>=0$ with $x+y<=6$. Give two different optimizers and all the others.
+ A student has a feasible value of 18 in a minimization problem and a proof that every value is at least 15. What can be stated about optimality and the largest possible improvement?
][
+ If edging remains, increase $x$ by half the spare length while keeping $y$ fixed. Area increases, so use $x=(20-y)/2$. Area $10y-y^2/2$ has positive derivative $10-y$ up to 8. The best pair is $(6,8)$ with area 48.
+ With $x>0$, the sequence $x=1/n$ drives the square to zero without attaining it. Including zero makes the minimum zero there. On the whole line $x=-n$ gives arbitrarily low values of the third objective.
+ The constraint bounds the sum by 6. Both $(6,0)$ and $(0,6)$ attain it. Equality requires $y=6-x$ with $0<=x<=6$, so the entire segment is optimal.
+ The infimum is between 15 and 18. No adjustment can save more than 3. The current choice could already be optimal if 15 is a loose bound. The data also leave open whether the infimum is attained.
]

= Draw the feasible region

A workshop divides its day between two products. Amounts $x$ and $y$ are measured in batches, with fractions allowed for now. The workshop has eight hours of cutting and ten hours of finishing. Assume resource use and output value scale in direct proportion to quantity.

#plate[
  #table(columns: 4, [Resource], [$x$ batch], [$y$ batch], [Available],
    [Cutting hours], [2], [1], [8],
    [Finishing hours], [1], [2], [10],
    [Value], [5], [4], [ ])
][Read across a resource row to form one constraint. Read down a product column to follow one more batch.]

Both the objective and the constraints are linear in the decision variables. This is a *linear program*. Maximize $5x+4y$ subject to
$ 2x+y<=8, quad x+2y<=10, quad x,y>=0. $
The two hour budgets are separate. Adding them into one total could admit a plan with too much cutting and idle finishing capacity.

== Intersect the allowed sides

#plate[
  #image("../art/optimization-feasible.svg", width: 87%, alt: "Two lines meet at (2, 4). The shaded quadrilateral below both lines has corners (0, 0), (4, 0), (2, 4) and (0, 5).")
][Both inequalities include the origin. Shade only points lying on both allowed sides in the first quadrant.]

Plot each boundary using two convenient points. The cutting boundary passes through $(4,0)$ and $(2,4)$. At the origin the cutting use is zero, so keep the side containing the origin. The same side test works for finishing. If your test point lies exactly on the boundary, choose another one.

#worked[Find all corners systematically][
  The axes meet at $(0,0)$. On the $x$ axis the cutting constraint requires $x<=4$ while finishing allows up to 10, so $(4,0)$ is the farthest feasible point. On the $y$ axis the limiting value is 5. For the meeting of the two resource boundaries, double $2x+y=8$ and subtract $x+2y=10$. This gives $3x=6$, so $x=2$ and $y=4$. All four points meet every constraint.
]

Check any proposed plan by computing *slack*. At $(2,3)$ the cutting slack is $8-(4+3)=1$ hour and the finishing slack is $10-(2+6)=2$ hours. A constraint with zero slack is *active* or *binding*. A negative slack signals a violation.

== Why straight boundaries matter

If $P$ and $Q$ are feasible, the mixture $(1-t)P+t Q$ for $0<=t<=1$ uses the same weighted average of their resource amounts. The average stays within each budget and both coordinates remain nonnegative. Such a set is *convex*. This argument relies on being able to mix quantities. When products must come in whole batches, points between two feasible integer plans can be prohibited.

#practice[
+ Test $(1,4)$, $(3,3)$ and $(4,0)$ against both budgets. Find both slacks at each.
+ Explain why $3x+3y<=18$ alone loses information. Exhibit one nonnegative plan passing that test but exceeding cutting hours.
+ Reduce the finishing budget to 7. Find all corners, retaining 8 hours of cutting.
+ Add a minimum order $x>=3$ to the original program. Find the new corners. Which original resource constraint becomes redundant in this smaller region?
][
+ The two slacks are $(2,1)$ at $(1,4)$, $(-1,1)$ at $(3,3)$ and $(0,6)$ at $(4,0)$. Only the middle plan violates a budget, and the negative entry identifies cutting.
+ Adding the two budgets allows unused finishing hours to compensate for extra cutting. For instance $(6,0)$ satisfies the combined test with equality but needs 12 cutting hours.
+ The axis ends are $(4,0)$ and $(0,7/2)$. At the intersection subtraction gives $3x=16-7=9$, so $x=3,y=2$. These points and the origin give the polygon.
+ At $x=3$ the cutting limit is $y<=2$. The remaining corners are $(3,0)$ and $(4,0)$. For $3<=x<=4$ and $y<=8-2x$, finishing use is at most $x+2(8-2x)=16-3x<=7$. Thus the finishing budget can be omitted.
]

= A certificate for a maximum

For the workshop, draw the line $5x+4y=k$. Every point on it gives the same output value $k$. Raising $k$ shifts the line in the direction $(5,4)$. The new line is parallel to the original one. How far can it move while still touching the feasible polygon?

#plate[
  #image("../art/optimization-support.svg", width: 92%, alt: "Parallel lines of equal objective value cross the feasible region. Moving toward greater x and y leaves a last contact at (2, 4), on the line of value 26.")
][The dashed lines represent values 13, 20 and 26. The arrow points toward increasing value.]

== Why corners suffice here

A linear objective evaluated at a mixture of two plans gives the corresponding mixture of their objective values. Along a segment the objective stays between its endpoint values. Equal endpoint values give a tie along the whole segment. In a bounded convex polygon, draw a line through any interior point. Its two endpoints lie on edges. Each endpoint in turn lies between two corners. Twice applying the segment argument proves that some corner does at least as well as the interior point. Points already on edges need just the second step.

Thus a corner wins for a nonempty bounded polygon, though several may tie. The workshop's corner values are 0 at the origin, 20 at $(4,0)$, 20 at $(0,5)$ and 26 at $(2,4)$. A graph suggests where to look. We can also establish an exact bound without listing corners.

#pagebreak()
#worked[Price the two resources][
  Multiply the cutting inequality by 2 and the finishing inequality by 1. Add them.
  $ 2(2x+y)+(x+2y)<=2(8)+10. $
  The left side is exactly $5x+4y$, so every feasible plan is worth at most 26. The plan $(2,4)$ uses both budgets and is worth 26. This pair of facts is a *certificate of optimality*. The positive multipliers also prove uniqueness here. Losing even a little of either budget makes the bound strict, so every optimal plan must solve the two boundary equations.
]

== Where did the multipliers come from?

Suppose we assign a price $u$ to each cutting hour and $v$ to each finishing hour. Choose them so that buying enough hours for a batch costs at least its output value. Then $2u+v>=5$ and $u+2v>=4$. Require $u,v>=0$ so unused resources never increase the bound. For any feasible production and prices,
$ 5x+4y<=u(2x+y)+v(x+2y)<=8u+10v. $

Minimizing $8u+10v$ under those price restrictions is the *dual* linear program. The inequality for every feasible pair of plans and prices is *weak duality*. To get equality while both products are made, solve both price inequalities as equations. They give $u=2,v=1$ and the matching certificate above. In larger problems a good dual bound can quantify how much room for improvement remains even before equality has been found.

#practice[
+ Test the proposed prices $(3,0)$ and $(1,3)$. For each valid pair, compute the value bound.
+ Change the objective to $4x+2y$. Use one resource alone to certify the maximum and describe every optimal plan.
+ For the original objective, restore the original budgets except for an extra half hour of cutting. Find a feasible plan worth 27 and prove optimality.
+ Prove that if a feasible plan and feasible prices have equal objectives, a positive price forces that resource to be fully used. Does a zero price force spare capacity?
][
+ The first pair prices a $y$ batch at 3, below 4, so it fails. The second pair prices batches at 5 and 7, meeting both conditions. It yields $8+30=38$, a valid but loose upper bound.
+ Twice the cutting inequality gives $4x+2y<=16$. On $y=8-2x$, finishing use is $16-3x$, at most 10 for $x>=2$. Nonnegativity gives $x<=4$. Every point of this segment is optimal.
+ Solving $2x+y=8.5$ and $x+2y=10$ gives $x=7/3,y=23/6$. Both are positive. The original prices still satisfy the batch tests and yield $2(8.5)+10=27$, attained by the new plan.
+ The last gap in the weak duality chain is the sum of each price times its nonnegative slack. Equality makes that sum zero. A positive price therefore requires zero slack. A zero price allows either case. At $(2,4)$ in the previous cutting-only objective, finishing binds even though its price is zero.
]

= Whole batches

A packing rule now requires whole batches. The cutting budget rises to 9 hours, the finishing budget stays 10 and the values stay 5 and 4. Ignoring the whole-batch rule gives the *continuous relaxation*. Every integer plan remains feasible there, so its maximum is an upper bound on the integer maximum.

Using both hours in full gives $(8/3,11/3)$ with value 28. Prices $(2,1)$ still prove this upper bound. Rounding to the nearest integers gives $(3,4)$, which uses 10 cutting and 11 finishing hours. Rounding both down gives $(2,3)$ with value 22. Is that the best whole-batch plan?

#plate[
  #image("../art/optimization-integer.svg", width: 94%, alt: "The two constraint lines now meet at (8/3, 11/3), between grid points. Feasible grid points lie below both lines. The point (3, 3) is circled.")
][Dark grid points are feasible whole-batch choices. The circled choice uses the entire cutting budget.]

== Divide and bound

#worked[One split is enough][
  A feasible alternative is $(3,3)$, worth 27. The continuous bound still allows a possible improvement of one. Since $x$ is an integer, either $x<=2$ or $x>=3$. Bound each part separately.

  In the first part use finishing and the new upper bound on $x$.
  $ 5x+4y=2(x+2y)+3x<=20+6=26. $
  In the second part use cutting and the new lower bound on $x$.
  $ 5x+4y=4(2x+y)-3x<=36-9=27. $
  The two parts exhaust the whole-batch plans. Neither beats 27, which proves optimality.
]

This is *branch and bound*. Branching divides the remaining feasible plans into smaller cases. Bounding tells you which cases can be set aside. A feasible plan with the best value found so far is the *incumbent*. In a maximization, discard a case if it has no feasible choices or if its upper bound cannot beat the incumbent. If you want every optimum, keep cases that could tie.

== Encode an either-or choice

Suppose a special $y$ setup costs three value units if any $y$ is produced. Introduce a binary variable $z$ taking the value 0 or 1. Since finishing already gives $y<=5$, the constraint $y<=5z$ forces $z=1$ whenever $y>0$. Maximize $5x+4y-3z$. At zero production the penalty favors $z=0$. To make the logical equivalence hold even in a feasible plan that is deliberately wasteful, add $y>=z$ for integer batches.

Choose the factor 5 using an actual bound. An arbitrary smaller value might rule out a good plan. A much larger value allows tiny fractional $z$ in the relaxation to pay very little of the cost, weakening its bound.

#practice[
+ Enumerate integer $x=0,1,2,3,4$ for the nine-hour problem. Find the largest feasible integer $y$ at each, and check the winning value.
+ Explain why an upper bound of 27.8 would already certify an incumbent of 27 for this objective.
+ Add the three-unit setup penalty for $y$ and solve by adapting the enumeration. Check the zero-production option for $y$.
+ A shop must make either no $x$ batches or at least two. Encode this with one binary variable using the tightest integer upper bound from cutting. Does the old optimum remain feasible?
][
+ At each $x$ take the smaller of $9-2x$ and $(10-x)/2$, then round down. The maxima for $y$ are $5,4,4,3,1$. Values are $20,21,26,27,24$. The largest is 27 at $(3,3)$.
+ Both coefficients and both batch counts are integers, so every feasible objective is an integer. No integer exceeds 27 while staying at most 27.8.
+ All plans with positive $y$ lose exactly 3, so the best among them remains $(3,3)$, now worth 24. With zero $y$ at most four $x$ batches fit, worth 20. The mixed plan wins.
+ Cutting gives $x<=4$ for integer batches. For binary $b$, impose $2b<=x<=4b$. At zero it forces zero and at one it allows two through four. Choosing $b=1$ keeps $(3,3)$ feasible, so its previous optimality bound still applies.
]

= Candidates on a curve

Suppose the loss from a setting $x$ is $f(x)=(x^2-1)^2$. A controller tests the slope at zero, finds no slope, and stops. Looking just a little to either side shows its mistake.

#plate[
  #image("../art/optimization-well.svg", width: 90%, alt: "A W-shaped curve has minima at minus one and one, and a local maximum between them at zero. Each of these three points has a horizontal tangent.")
][Both low points and the central peak have zero slope. The loss at either low point is zero.]

A *local minimum* at $a$ means some neighborhood of $a$ contains no feasible point with smaller value. A *global minimum* beats or ties every feasible point. At a differentiable interior local minimum, take small positive and negative changes $h$. The numerator of
$ (f(a+h)-f(a))/h $
is nonnegative. The right-hand quotients are nonnegative while the left-hand ones are nonpositive. A common derivative can therefore only be zero. This argument needs a neighborhood on both sides. It gives a necessary condition.

== Build the full candidate list

#worked[The double well on a restricted interval][
  On $[-1/2,2]$, differentiate to obtain $f'(x)=4x(x-1)(x+1)$. Of the three roots only 0 and 1 lie inside. Include both endpoints.
  #plate[
    #table(columns: 5, [$x$], [$-1/2$], [0], [1], [2],
      [$f(x)$], [$9/16$], [1], [0], [9])
  ][An interval restriction can remove a minimum and still leave a stationary maximum.]
  The function is continuous on this closed interval and differentiable inside. An extremum occurs at an endpoint or a stationary point, so the table proves the minimum is zero and the maximum nine.
]

If a derivative fails to exist at an interior point, include that point as well. For $f(x)=abs(x-3)$, the kink at 3 is its global minimum. No horizontal tangent marks it. If the interval is open or unbounded, examine limiting behavior separately.

== Read the sign of the derivative

A change from negative derivative to positive means the graph decreases toward the point and increases away, proving a local minimum. Positive then negative gives a local maximum. If a function is twice continuously differentiable near a stationary point and $f''(a)>0$, its derivative is increasing nearby through zero. Hence the point is a local minimum. A negative second derivative reverses the conclusion.

When $f''(a)=0$, try the sign test or an exact comparison. At zero, $x^4$, $-x^4$ and $x^3$ all have first and second derivatives zero. They exhibit a minimum, a maximum and neither, in that order.

#practice[
+ Find the extrema of $f(x)=x^3-3x$ on $[-2,3]$. Include all locations attaining them.
+ Minimize $abs(x+1)+abs(x-2)$ over the real line. Explain the shape of the minimizing set.
+ A length $x>0$ sets a cost of $x+16/x$. Prove global minimality by a derivative sign change and then by writing the difference from the minimum as a square divided by $x$.
+ A smooth function has a positive second derivative at $x=2$. Does that make 2 a local minimum? Give a counterexample if needed.
][
+ The derivative is $3(x^2-1)$ with roots $-1,1$. At $-2,-1,1,3$ the values are $-2,2,-2,18$. The minimum $-2$ occurs at both $-2$ and 1. The maximum 18 occurs at 3.
+ For $-1<=x<=2$ the sum is $(x+1)+(2-x)=3$. Outside this segment, moving away adds equal extra lengths to both terms. Thus the entire segment minimizes the sum of the two distances.
+ The derivative $1-16/x^2$ is negative before 4 and positive after 4 on this domain. The minimum is 8. Also $x+16/x-8=(x-4)^2/x>=0$, with equality only at 4.
+ A positive second derivative describes the change in slope. For $x^2$, it equals 2 everywhere, but the slope is 4 at 2. A small move left decreases the value, so 2 fails the minimum test.
]

= When local means global

The double well makes a local search hard to trust. Can the shape of an objective make every local minimum safe? Consider two feasible choices. Join their points on the graph with a straight segment. If the graph never rises above that segment for any pair, the function is *convex*.

#plate[
  #image("../art/optimization-chord.svg", width: 92%, alt: "A straight segment joins two points on a convex graph. At an input six tenths of the way from a to b the curve lies below that segment.")
][At the intermediate input, the graph lies below the weighted average of the two endpoint heights.]

On a convex set, for every pair $a,b$ and every $0<=t<=1$, the test reads
$ f((1-t)a+t b)<=(1-t)f(a)+t f(b). $
The inputs can be numbers or vectors. Strict convexity means strict inequality whenever the inputs differ and $0<t<1$. The feasible set matters too. A straight connection through forbidden points cannot support the next proof.

#worked[The short path to a better point][
  Suppose a local minimum $a$ has a feasible competitor $b$ with $f(b)<f(a)$. For every $0<t<1$ the convex inequality gives
  $ f(a+t(b-a))<=f(a)+t(f(b)-f(a))<f(a). $
  These feasible improvements approach $a$ as $t$ approaches zero, contradicting local minimality. Thus a local minimum of a convex function on a convex set is global. If two distinct global minima existed for a strictly convex function, their midpoint would improve on both. Hence at most one can exist.
]

#pagebreak()
== A lower bound from the tangent

Let $f$ also be differentiable on an open interval. Subtract $f(a)$ in the displayed inequality and divide by positive $t$. Let $t$ decrease to zero. The left-hand quotient tends to $f'(a)(b-a)$ by the chain rule. We obtain
$ f(b)>=f(a)+f'(a)(b-a). $
In particular a flat tangent gives a global lower bound attained at its point.

Conversely, if every tangent lies below the graph, apply that bound from an intermediate point to both endpoints. Weight by $1-t$ and $t$ and add. The linear terms cancel, proving convexity. This gives a convenient test. If $f''>=0$ everywhere on the interval, $f'$ is nondecreasing. The mean value theorem places the slope between two points between their respective derivative values, which puts each tangent below the graph.

== A penalty with corners

Absolute value is convex by the triangle inequality. Summing convex inequalities with nonnegative weights gives another convex inequality. Thus $abs(x-1)+2abs(x-4)$ is convex even though it has corners. It drops until 4 and rises afterward. Convexity is particularly useful when a familiar derivative shortcut fails.

#practice[
+ Show that $x^2$ is strictly convex by subtracting the square of the weighted input from the weighted squares.
+ Use a tangent at 1 to prove $x^2>=2x-1$. Identify the equality case.
+ Minimize $x^2$ over the union $[-3,-2] union [1,3]$. Find a local minimum that is worse than the global one. Identify the failed hypothesis in the local-to-global proof.
+ Is a positive weighted sum of two strictly convex functions strictly convex? Could an affine function on an interval have many global minima?
][
+ Expanding the difference gives $(1-t)a^2+t b^2-((1-t)a+t b)^2=t(1-t)(a-b)^2$. It is positive for distinct inputs and interior weights, as required.
+ The tangent has height 1 and slope 2 at 1, so $x^2>=1+2(x-1)$. The gap is $(x-1)^2$ and vanishes only at 1.
+ The point $-2$ is best on the negative interval with value 4, hence a local minimum relative to the feasible set. The global minimum is 1 at $x=1$. The feasible set omits the points immediately to the right of $-2$ needed by the proof.
+ Multiply each strict chord inequality by its positive weight and add. The strict gap survives. A constant affine function has equality in every chord test and every point minimizes it, so strictness matters.
]

= Slopes in several directions

A calibration panel has two controls, $x$ and $y$. The loss is $f(x,y)=x^2+4y^2$. At $(2,1)$ either reducing $x$ or reducing $y$ helps. Which direction of motion gives the fastest initial drop per unit distance?

The *partial derivative* with respect to $x$ differentiates with $y$ held fixed. Here $(partial f)/(partial x)=2x$ and $(partial f)/(partial y)=8y$. Stack these rates to form the *gradient* $nabla f=(2x,8y)$. Evaluate it at $(2,1)$ to obtain $(4,8)$.

#plate[
  #image("../art/optimization-gradient.svg", width: 90%, alt: "Nested ellipses are centered on the minimum. From P at (2, 1) the gradient points up and right in direction (4, 8). The tangent through P slopes downward.")
][Each ellipse joins points of equal loss. At $P=(2,1)$ the gradient is perpendicular to the tangent to the ellipse through P.]

== Compare equal distances

Take a unit direction $d=(a,b)$, so $a^2+b^2=1$. The path through $(2,1)$ at signed distance $s$ is $(2+s a,1+s b)$. Direct expansion gives
$ f(2+s a,1+s b)=8+s(4a+8b)+s^2(a^2+4b^2). $
The derivative at zero is $4a+8b=nabla f dot d$. More generally, the chain rule gives this directional derivative for any differentiable function at the point under study.

#pagebreak()
#worked[Steepest decrease][
  For a nonzero gradient, write the dot product as $norm(nabla f) cos theta$ with $theta$ the angle from the gradient to the unit direction. Its smallest value is $-norm(nabla f)$, when the direction is opposite the gradient. Here the unit choice is
  $ d=((-4,-8))/sqrt(80)=((-1,-2))/sqrt(5). $
  This decreases loss initially at rate $4sqrt(5)$ per distance, faster than changing either coordinate alone. Letting directions have arbitrary length would spoil the comparison. Doubling the speed along a path doubles the rate per time.
]

Along a smooth curve of constant value the derivative of the loss is zero. Its tangent therefore has zero dot product with the gradient, explaining the picture. At a zero gradient every directional derivative is zero, so this explanation picks out no normal direction.

== Classify a stationary point

A minimum in the interior has zero partial derivative along each axis, hence zero gradient. To see the limitation, consider $g(x,y)=x^2-y^2$. The origin is stationary. Moving along the horizontal axis increases the value, while moving vertically decreases it. This is a *saddle point*. Checking the signs of pure square coefficients may even miss a descending diagonal. For $x^2+4x y+y^2$, both coordinate axes look like bowls, yet along $(t,-t)$ the value is $-2t^2$.

#practice[
+ For $f(x,y)=(x-2)^2+3(y+1)^2$, find the gradient at $(0,0)$ and the unit direction of fastest initial descent.
+ At $(2,1)$ in the panel example, find a unit tangent to the level ellipse. If you walk straight along that tangent for a nonzero distance, does the loss stay fixed?
+ Find the stationary point of $g(x,y)=x^2+2x y+2y^2-4y$. Prove global minimality by completing squares.
+ An operator measures $x$ in meters, then switches to centimeters $u=100x$ while leaving $y$ unchanged. Express the panel loss in the new variables. Explain why the phrase “unit step” needs a physical convention.
][
+ The gradient is $(2(x-2),6(y+1))$, giving $(-4,6)$ at the origin. Reverse it and divide by $sqrt(52)$ to get $((2,-3))/sqrt(13)$.
+ Take $((2,-1))/sqrt(5)$. Its dot product with $(4,8)$ is zero, but the quadratic term in the expansion is $s^2(4/5+4/5)>0$ when $s$ is nonzero. A straight tangent leaves the curved ellipse.
+ The equations $2x+2y=0$ and $2x+4y-4=0$ give $(-2,2)$. Writing $g=(x+y)^2+(y-2)^2-4$ proves a lower bound of $-4$, achieved only there.
+ The new loss is $u^2/10000+4y^2$. A change of one in $u$ moves the first control only one hundredth as far as a change of one in $x$. Equal numerical steps in the new coordinates compare different physical changes. Choose a meaningful cost of moving each knob.
]

= Choosing a step size

The negative gradient suggests where to move at the current point. It gives no automatic distance. On the calibration loss $f(x,y)=x^2+4y^2$, use a positive step size $eta$ and repeat the *gradient descent* rule
$ p_(j+1)=p_j-eta nabla f(p_j). $
With $p_j=(x_j,y_j)$ this is particularly transparent.
$ x_(j+1)=(1-2eta)x_j, quad y_(j+1)=(1-8eta)y_j. $

#plate[
  #image("../art/optimization-steps.svg", width: 91%, alt: "Positive errors shrink at each step on the left. On the right the error shrinks more slowly and changes sign after every step.")
][The error at each step is the previous error times a fixed number. The left sequence uses 0.55 and the right uses $-0.75$. Each horizontal line marks zero.]

== Which steps work from every start?

For each coordinate to approach zero from every starting value, its multiplier must have magnitude less than one. Thus $-1<1-2eta<1$ gives $0<eta<1$, and $-1<1-8eta<1$ gives $0<eta<1/4$. The second restriction determines the shared step. At exactly $1/4$, the second coordinate reverses forever unless it starts at zero.

#worked[Balance the two rates][
  To shrink the slowest component as fast as possible with a constant step, minimize
  $ q(eta)=max(abs(1-2eta),abs(1-8eta)). $
  In the allowed range the first multiplier is positive. Up to $eta=1/8$ both are nonnegative and the first dominates. Beyond that point the second magnitude rises as $8eta-1$. Equating it to the falling first magnitude gives $eta=1/5$. On either side the larger magnitude increases. At this step both magnitudes equal $3/5$. Hence both coordinates shrink in magnitude by this factor every step.
]

From $(2,1)$ the step $1/5$ produces $(1.2,-0.6)$ and then $(0.72,0.36)$. The loss multiplies by $(3/5)^2=9/25$ on each update. An oscillation in a single coordinate can coexist with a steadily falling objective.

== When the formula is less friendly

A practical *backtracking* test starts with a trial step and halves it until
$ f(p-eta g)<=f(p)-eta norm(g)^2/2, quad g=nabla f(p). $
For nonzero $g$ at a differentiable interior point, the directional rate at zero along $-g$ equals $-norm(g)^2$. By the definition of the derivative, sufficiently short positive steps deliver at least half this initial rate of decrease. This justifies termination of the halving test in exact arithmetic. A successful step gives descent. Global optimality still needs evidence about the objective.

Stopping because two positions barely differ can mislead when the step size is tiny. For this panel the explicit recurrence bounds the remaining error. In other problems check the gradient, feasibility and any independent objective bound.

#practice[
+ From $(2,1)$ take two steps with $eta=1/8$. Give both new positions and losses.
+ Use $eta=0.3$. Explain how some starts can still reach the optimum in the limit, even though many fail.
+ With $eta=1/5$ and starting loss 8, find the least number of updates that guarantees loss below $0.01$.
+ At $(0,1)$ start backtracking at $eta=1/2$ for the panel loss. Which step first passes? Compare the loss to the target in the test.
][
+ The multipliers are $3/4$ and zero. Positions become $(1.5,0)$ and $(1.125,0)$, with losses 2.25 and 1.265625. The second coordinate is removed in one step.
+ The multipliers are 0.4 and $-1.4$. Every start with $y=0$ remains on the horizontal axis and approaches zero. Any nonzero $y$ grows in magnitude and eventually dominates the loss.
+ The exact loss is $8(0.36)^j$. After six steps it is about 0.0174, and after seven about 0.00627. Since it decreases at every step, seven is the first passing count.
+ The gradient is $(0,8)$ and the test target is $4-32eta$. At $1/2$ and $1/4$ this is negative, impossible for the loss. At $1/8$ the update reaches the origin and gives zero, matching the zero target. This is the first success.
]

= Staying on a constraint

Suppose two actuators share a target movement of six units. Their signed adjustments $x$ and $y$ must satisfy $x+y=6$. A simple measure of total effort is $f=x^2+y^2$. The unconstrained optimum $(0,0)$ does no work and misses the target. Which feasible point comes closest to it?

#plate[
  #image("../art/optimization-normal.svg", width: 90%, alt: "A circle centered at the origin touches a descending line at P. The radius OP meets the line at a right angle.")
][Increase the radius of a circle around O until it touches the line at P. There the radius is normal to the line.]

Eliminate $y$ to obtain $x^2+(6-x)^2=2(x-3)^2+18$. The best split is $(3,3)$. The gradient $(6,6)$ there is nonzero. Decreasing both variables would help the objective but would violate the target.

== A constraint removes directions

Every feasible line movement is a multiple of $(1,-1)$. At an optimum the derivative along this two-way direction vanishes. Thus $nabla f dot (1,-1)=0$, which requires the gradient to be parallel to $(1,1)$, the normal to the constraint.

For a smooth equality $g(x,y)=c$ at a regular point where $nabla g$ is nonzero, nearby feasible points form a smooth curve. Along that curve $g$ stays constant, so the tangent is perpendicular to $nabla g$. At a constrained local extremum the objective also has zero tangential derivative, making its gradient parallel to $nabla g$. This gives the *Lagrange multiplier* equations
$ nabla f=lambda nabla g, quad g=c. $
The real number $lambda$ may have either sign here. The equations locate candidates. Check feasibility and supply a separate reason that a candidate solves the problem.

#worked[Different costs and a changing target][
  Take $f=x^2+4y^2$ and $x+y=c$. The equations read $2x=lambda$, $8y=lambda$. Thus $x=4y$, giving $x=4c/5$, $y=c/5$ and $lambda=8c/5$. Substitution provides a global certificate.
  $ x^2+4(c-x)^2=5(x-4c/5)^2+4c^2/5. $
  The best effort as a function of the target is $V(c)=4c^2/5$. Its derivative $8c/5$ equals our multiplier. In this model the multiplier measures the marginal effort of raising the target. The exact finite increase includes a quadratic correction.
]

== Watch for singular points

Minimize $x$ subject to $x^2+y^2=0$. The only feasible point is the origin, hence it is optimal. Yet $(1,0)=lambda(0,0)$ has no solution. Here the constraint gradient vanished, and there was no smooth feasible curve to supply a tangent. Also check endpoints when an extra inequality cuts the curve short.

#practice[
+ Minimize $3x^2+y^2$ with $x+y=8$. Find the multiplier using the stated sign convention. Check by substitution.
+ Maximize and minimize $2x+y$ on $x^2+y^2=5$. Use multipliers or a dot product bound and prove both conclusions.
+ For $V(c)=4c^2/5$, compare the multiplier prediction for raising the target from 5 to 5.1 with the exact increase.
+ Restrict the initial problem $x+y=6$ to $x>=4$. Find the new minimum and explain why a zero tangent derivative on the full line misses it.
][
+ The gradient $(6x,2y)$ must equal $(lambda,lambda)$, so $y=3x$ and $(x,y)=(2,6)$, with $lambda=12$. Substitution gives $3x^2+(8-x)^2=4(x-2)^2+48$, confirming the minimum 48.
+ By the dot product angle formula the value lies between $-sqrt(5)sqrt(5)$ and $sqrt(5)sqrt(5)$. The point $(2,1)$ gives 5 and its negative gives $-5$. Both lie on the circle.
+ At 5 the multiplier is 8, predicting an extra $8(0.1)=0.8$. The actual increase is $(4(5.1^2-25))/5=0.808$. The extra $0.008$ comes from the square of the target change.
+ On $x>=4$, $2(x-3)^2+18$ increases with $x$, so choose $x=4,y=2$ for value 20. The improving side of the line is infeasible. The endpoint needs a one-sided check.
]

= Inequalities and active boundaries

A machine prefers the setting $(3,2)$. Its feasible settings have $x>=0$, $y>=0$ and $x+y<=3$. Minimize half the squared distance to the preferred point.
$ f(x,y)=1/2 ((x-3)^2+(y-2)^2). $
The factor one half simplifies the derivative and preserves the minimizing location.

#plate[
  #image("../art/optimization-triangle.svg", width: 94%, alt: "A triangular feasible region is bounded by the coordinate axes and the line x plus y equals three. The perpendicular from the target (3, 2) meets the sloping edge at (2, 1).")
][The closest feasible setting is on the sloping edge. The arrow to the target points along an outward normal.]

At $(2,1)$ the gradient is $(-1,-1)$. Its negative points out through the active edge. Every feasible step from that point has components whose sum is at most zero, giving a nonnegative dot product with the gradient. Convexity turns this into a global guarantee.

== A certificate using active normals

Suppose the constraints are $g_(i)(p)=a_i dot p-b_i<=0$, where $a_i$ points outward. Assume $f$ is differentiable and convex. At a feasible candidate $p$ find numbers $mu_i$ satisfying
$ mu_i>=0, quad mu_i g_(i)(p)=0, $
$ nabla f(p)+sum_i mu_i a_i=0. $
These are the inequality multiplier conditions for this linear-constraint problem. The product condition is called *complementary slackness*. Only active boundaries can have positive multipliers.

#worked[Why the certificate proves global minimality][
  For any feasible competitor $q$, the tangent inequality applied on the segment from $p$ to $q$ gives
  $ f(q)-f(p)>=nabla f(p) dot (q-p). $
  Replace the gradient by the negative weighted sum of normals. Each active constraint gives $a_i dot (q-p)<=0$ by feasibility of $q$ and equality at $p$. Each inactive constraint has zero weight. Therefore the negative weighted sum dotted with $q-p$ is nonnegative. The competitor cannot improve the objective.
]

For the machine, the sloping edge has outward normal $(1,1)$. Weight it by 1 and the other two normals by 0. This cancels the gradient exactly. The proof certifies $(2,1)$, with objective 1. Along a segment between distinct points, at least one coordinate changes. Its squared gap is strictly convex along that segment, and the other squared gap is convex. This makes the sum strictly convex, proving uniqueness.

== Search by testing active sets

First test the unconstrained optimum. When it is infeasible, try an edge by setting its constraint to equality and solving a multiplier equation. Check every remaining constraint and the sign of the multiplier. If the best point on the extended line lies beyond an edge, test a vertex with two active constraints. For many variables this direct enumeration becomes expensive, but the certificate itself stays short.

#practice[
+ Change the preferred point to $(1,1)$. Which multipliers suffice and why?
+ Change it to $(4,3)$. Test the sloping boundary alone and find the nearest point and multiplier.
+ Change it to $(5,0)$. Show why using only the sloping edge fails. Certify the vertex $(3,0)$ with two active normals.
+ For minimization of $-x^2$ on $[-1,1]$, the origin has zero gradient and all multipliers can vanish. Why does the certificate proof fail? Find the actual minima.
][
+ The preferred point lies strictly inside every boundary. Its gradient vanishes and all multipliers can be zero. The distance objective is already zero.
+ Subtract a multiple $mu(1,1)$ from $(4,3)$ to reach the edge. Then $7-2mu=3$, giving $mu=2$ and point $(2,1)$. Both coordinates are positive and the multiplier cancels the gradient $(-2,-2)$.
+ Projecting onto $x+y=3$ gives $(4,-1)$, violating $y>=0$. At $(3,0)$ the gradient is $(-2,0)$. The weighted normals $2(1,1)+2(0,-1)=(2,0)$ cancel it. Both weights are positive and both boundaries active.
+ The objective is concave. Its tangent at zero gives zero, which lies above the negative values elsewhere, so the initial lower bound fails. Since $x^2<=1$, the minimum of $-x^2$ is $-1$ at both endpoints.
]

= Spend a limited budget in stages

A crew can carry six units of weight. Three indivisible tools offer different values. Only one of each is available. Tool A weighs 2 and is worth 4, B weighs 3 and is worth 5, and C weighs 4 and is worth 7. A locally attractive rule is to take the highest remaining value per unit of weight. Try it here, then try changing C's value to 8 and B's to 6. Would you want to depend on the order of a tie?

== A state that remembers enough

Let $V(i,w)$ be the greatest value possible using only the first $i$ tools and a capacity of at most $w$. For this example weights and capacities are nonnegative integers and every tool has positive weight. We have $V(0,w)=0$. For tool $i$ with weight $a_i$ and value $v_i$, either omit it or include it once.
$ V(i,w)=max(V(i-1,w),v_i+V(i-1,w-a_i)) $
when $w>=a_i$. Otherwise the first term alone is allowed.

Why can we trust the smaller subproblem? In any winning plan containing the last tool, the rest must be optimal at the remaining capacity among earlier tools. If a better remainder existed, swapping it in would improve the whole plan. The same replacement argument covers omission. Starting from the empty row, induction now proves each row correct. This is *dynamic programming*.

#plate[
  #table(columns: 8, [Tools], [0], [1], [2], [3], [4], [5], [6],
    [None], [0], [0], [0], [0], [0], [0], [0],
    [A], [0], [0], [4], [4], [4], [4], [4],
    [A, B], [0], [0], [4], [5], [5], [9], [9],
    [A, B, C], [0], [0], [4], [5], [7], [9], [11])
][Column labels give remaining capacity. Each new row reads only entries in the preceding row.]

#pagebreak()
#worked[Recover a plan from the numbers][
  At the last cell compare omitting C for 9 with taking C for $7+V(2,2)=11$. Take C and move to the preceding row at capacity 2. B cannot fit there, so step up again. A gives 4 and fits. The recovered tools A and C weigh 6 and yield 11. Ties in a cell can be recorded to recover several plans.
]

== What if value per unit weight ties?

With the original values the greedy rule selects A and then C, which happens to work. With values 4, 6 and 8, each tool gives two units of value per unit of weight. Taking B first leaves room only for A, yielding 10. Taking C first leaves room for A and yields 12. The table would compare both possibilities.

== When the state needs to grow

The table has $(n+1)(W+1)$ entries for $n$ tools and capacity $W$. This can be much smaller than listing all $2^n$ subsets, yet a huge capacity can make it impractical. Use consistent weight units. Dividing every weight and capacity by a common factor can save columns without changing the choices.

If two tools need a shared accessory whenever both travel, value and feasibility depend on which earlier tool was chosen. A state retaining only capacity can lose a valuable option. Add a flag recording whether the earlier member is present, and charge for the accessory when its partner enters.

#practice[
+ At capacity 5, explain the last row's value by comparing both choices about C. Which tools win?
+ Use the original values and capacity 7. Calculate the new last-column entries and recover a plan.
+ Give a counterexample to always taking the highest value per unit of weight first, using two distinct tools and capacity 4.
+ Suppose you calculate $v_i+V(i,w-a_i)$ instead of reading the previous row. What problem does that solve? Show the change using only tool A and capacity 6.
][
+ Without C the earlier row gives 9 from A and B. With C the remaining capacity is 1, so the value is just 7. A and B win.
+ At 7 the empty, A and A-with-B rows give 0, 4 and 9. Taking C permits capacity 3 from the previous row, worth 5, giving 12. Thus B and C win over 9.
+ Let the first tool weigh 1 and be worth 3. Let the second weigh 4 and be worth 8. The first has density 3 versus 2. Taking it leaves capacity 3, blocking the second and yielding only 3 instead of 8.
+ The current row still permits tool $i$, so repeated use becomes legal. With only A, the recurrence gives 4 at weight 2, 8 at weight 4 and 12 at weight 6 by selecting three copies. The original problem allowed only one.
]

= Routes and bottlenecks

In a distribution puzzle units enter a network at a source S and leave at a sink T. A directed edge label gives its greatest allowed flow per round. At any internal junction the amount entering must equal the amount leaving. Assume units can be divided, and every flow is nonnegative. Maximize the net amount sent from S to T in one round.

#plate[
  #image("../art/optimization-flow.svg", width: 96%, alt: "Five arrows have the following capacities. S to A carries up to 3, S to B up to 2, A to B up to 2, A to T up to 2 and B to T up to 3. A cut crosses the two outgoing arrows from S.")
][Capacities limit each directed edge. The dashed cut separates the source from the other three vertices.]

== Cut the network to get a bound

A *cut* divides vertices into two sets with S on one side and T on the other. Add all flow balances on the S side. Internal transfers cancel in pairs. The outgoing flow across the cut minus incoming flow equals the source's net supply. That net amount is at most the sum of capacities directed out across the cut.

In the drawing, cutting immediately after S bounds every feasible flow by $3+2=5$. A feasible flow of 5 would prove optimality, just as a resource price gave an upper bound for the workshop.

#worked[Repair an early routing decision][
  First send 2 along S to A to B to T. Then send 1 directly through A and 1 directly through B. The value is 4. Edge S to A is full, and B to T is full. A forward-only search finds no further path.

  Cancel one unit of the transfer A to B. Replace it by sending one extra unit from S to B, preserving the input at B. Direct the freed unit from A to T. The outgoing flows from S now equal 3 and 2. A sends 2 to T and 1 to B. B sends 3 to T. Every edge respects capacity and both junctions balance. The value is 5, matching the cut.
]

== Make cancellation systematic

For an original edge from A to B of capacity $c$ carrying $f$, a *residual network* offers $c-f$ more forward and $f$ backward. Traveling backward means canceling existing flow. On a path from S to T in this network, add the smallest residual capacity on the path. Each intermediate vertex gains equal net input and output, so conservation survives.

If no residual path exists, let $U$ be the vertices reachable from S using positive residual capacities. T lies outside. Every original edge leaving $U$ is full, otherwise it would reach one more vertex. Every original edge entering $U$ has zero flow, otherwise its backward edge would reach one more. Thus this cut's capacity equals the current flow, proving global optimality. For integer capacities, starting at zero and using whole bottleneck increments terminates because each improvement adds at least one to a bounded total.

#practice[
+ For the illustrated network, find the outgoing cut capacity when the source side is S and A. Which edges count?
+ Describe the residual path that repairs the four-unit flow. Give its bottleneck.
+ Remove the edge from A to B. Prove the new maximum with a flow and a cut.
+ Increase only the capacity from A to T to 20 in the original network. How much does the maximum increase? Explain why a busy edge can have little value for expansion.
][
+ Edges leaving the pair are S to B of capacity 2, A to B of capacity 2 and A to T of capacity 2. The sum is 6. S to A stays inside and contributes nothing.
+ Travel S to B with one free unit, backward B to A with two units available for cancellation, then A to T with one free unit. The minimum is one, exactly the needed adjustment.
+ Send 2 directly through each of A and B. The cut with source side S and A now has only S to B and A to T leaving, of total capacity 4. Thus the four-unit flow is optimal.
+ The original five-unit flow remains feasible. The cut immediately after S still limits output to five. Expanding A to T therefore adds zero. Other bottlenecks can already fix the total.
]

= What is one more hour worth?

Return to the continuous workshop problem. A contractor can supply extra cutting time. You have a dual price of 2 units of value per cutting hour at the original optimum. Would ten extra hours gain 20? Would twenty extra hours gain 40? A useful price comes with a range over which it applies.

Let $A>=0$ be the cutting budget. Keep the finishing budget at 10 and maximize $5x+4y$. The constraints are $2x+y<=A$, $x+2y<=10$ and $x,y>=0$. Write $V(A)$ for the greatest value available.

== Find where the active constraints change

#worked[Follow the intersection][
  Solve both resource equalities with the varying budget to get
  $ x=(2A-10)/3, quad y=(20-A)/3. $
  Both are nonnegative exactly when $5<=A<=20$. Throughout this interval the feasible intersection attains $2A+10$, the upper bound certified by prices $(2,1)$. The slope of the optimal value is 2 inside the interval, so each additional hour is worth two units until cutting reaches 20.
]

For $0<=A<=5$, assign all cutting to $y$ and take $(0,A)$. This fits finishing because $2A<=10$. Every feasible plan has $5x+4y<=4(2x+y)<=4A$, proving the choice optimal. For $A>=20$ take $(10,0)$, which uses exactly 20 cutting hours. The finishing bound alone gives $5x+4y<=5(x+2y)<=50$. More cutting has no effect.

#plate[
  #image("../art/optimization-value.svg", width: 93%, alt: "A piecewise linear graph rises from the origin to (5, 20), then to (20, 50) through (8, 26). Beyond 20 cutting hours the best value stays at 50.")
][The slope of the best attainable value falls from 4 to 2 to zero as cutting capacity increases.]

== Interpret a shadow price

A *shadow price* is a marginal change in optimal value per unit relaxation of a resource bound. At $A=8$, ten more cutting hours lead to $V(18)=46$, a gain of 20. Twenty more hours lead to $V(28)=50$, a gain of 24. The last eight of those extra hours are idle. At a corner of this value graph the price for buying an hour can differ from the loss for giving one up.

Suppose the contractor charges 1.5 value units per extra cutting hour and hours can be bought continuously. Starting at eight hours, each of the next twelve gains $2-1.5=0.5$ net. Beyond that the added value is zero while the price continues. Buy exactly twelve. A fixed setup fee would require one more comparison with buying none.

#practice[
+ Starting with $A=4$, find the gain from buying three cutting hours. Explain why using one price for all three misleads.
+ At $A=5$, find the gains and losses for changes of $+0.1$ and $-0.1$. Is there a single derivative there?
+ Starting at eight hours, pay 1.5 per additional hour and a fixed fee of 7 for any positive purchase. Find the best purchase and justify all alternatives.
+ If only whole batches are allowed, compare the gain from increasing $A$ from 8 to 9 with the continuous price. Why can the results differ?
][
+ The value goes from $4(4)=16$ to $2(7)+10=24$, a gain of 8. The first extra hour gains 4, and the next two each gain 2 because finishing now binds.
+ Raising the budget to 5.1 gives 20.2, a gain of 0.2. Reducing it to 4.9 gives 19.6, a loss of 0.4. The two one-sided slopes differ, so the ordinary derivative does not exist.
+ Before the fee the greatest improvement is $12(0.5)=6$. Any smaller purchase earns less, and any larger one pays for idle hours. The fixed fee exceeds 6, so the best purchase is zero.
+ The original integer plan $(2,4)$ attains 26 and the nine-hour integer optimum $(3,3)$ attains 27. The gain of one is smaller than the continuous gain of two. The new continuous intersection needs fractional batches.
]

= Plan before demand is known

A workshop has returned to eight cutting and ten finishing hours. It must prepare both products before learning which of two markets will open. The manager wants a plan that does well even in the less favorable market. A colleague argues for limiting how much the workshop could regret its decision after seeing the market. These aims sound similar. They lead to different calculations.

#plate[
  #table(columns: 3, [Per batch], [Product $x$], [Product $y$],
    [Cutting hours], [2], [1],
    [Finishing hours], [1], [2],
    [Value in market P], [5], [4],
    [Value in market Q], [7], [2])
][The inputs are unchanged. The choice of market changes only the output values.]

Write $P=5x+4y$, $Q=7x+2y$. Use fractional batches first. Retain both resource constraints and nonnegativity. Before reading further, try $(2,4)$ and $(4,0)$. For each plan compare the smaller value with the larger one. Can a plan somewhere between those points improve the smaller value?

== Maximize a guaranteed result

We want to maximize $min(P,Q)$. Introduce a variable $z$ constrained by $z<=P$ and $z<=Q$, and maximize $z$. At any fixed plan the best choice for $z$ equals the smaller value. This formulation lets a linear program represent a minimum of two linear functions.

#worked[Construct a bound from a mixture][
  The lesser value never exceeds the average. In this example that average is a multiple of one resource use.
  $ min(P,Q)<=(P+Q)/2=3(2x+y)<=24. $
  To attain 24 the two markets must pay equally and the cutting budget must bind. Solve $5x+4y=7x+2y$ to get $x=y$. Then $2x+y=8$ gives $x=y=8/3$. Finishing use is 8, within budget. Both markets pay 24, completing the proof.
]

Now insist on whole batches. The equality conditions force a fractional point. An integer plan has integer market values, so its guaranteed value is at most 23. At $(3,2)$ the resources used are 8 and 7, and the market values are 23 and 25. This attains the new bound. Rounding the continuous point to $(3,3)$ would require nine cutting hours.

== Minimize the worst regret

Define the *regret* in a market as the loss relative to the best plan one could have chosen with advance knowledge of that market. In P the best value is 26 by the original workshop proof. In Q, $7x+2y<=3.5(2x+y)<=28$, and $(4,0)$ attains 28. Both benchmarks hold with or without the whole-batch restriction.

The two regrets are $26-P$ and $28-Q$. The larger is at least the average, so
$ max(26-P,28-Q)>=27-(P+Q)/2>=3. $
At $(3,2)$ the regrets are $26-23=3$ and $28-25=3$. Thus this choice minimizes worst regret even among continuous plans. At the equal-output plan the regrets are 2 and 4. A smaller spread of market values can come at the cost of a larger missed opportunity.

== Choose what to report

#plate[
  #table(columns: 5, [Plan], [P], [Q], [Floor], [Worst regret],
    [$(2,4)$], [26], [22], [22], [6],
    [$(4,0)$], [20], [28], [20], [6],
    [$(8/3,8/3)$], [24], [24], [24], [4],
    [$(3,2)$], [23], [25], [23], [3])
][The floor is the smaller payout. Regret compares each payout with its own market's best value.]

An optimization report needs the timing of the decision, the units and available choices, the objective, and a reason no feasible competitor beats the recommendation. Say what could change the answer. Here market probabilities would support another objective, and a requirement for whole batches changes which plans can be made. Both matter more than another decimal place in a fractional recommendation.

#practice[
+ Suppose P has probability $3/4$ and Q probability $1/4$. Find the plan giving the highest expected value among fractional batches. Test every corner and compare its guaranteed value with the best guarantee.
+ Let the probability of P vary from zero to one. For what probability do all feasible plans on the cutting edge from $(2,4)$ to $(4,0)$ tie for best expected value? Explain what happens on either side.
+ The manager promises a guaranteed value of at least 23 but prefers the highest possible P value subject to that promise. Find a continuous optimum. Prove a bound using $P+Q<=48$ and test feasibility.
+ A repair brings cutting capacity to nine hours while finishing stays at ten. Find the new best guaranteed result for whole batches. Rebuild the certificate, including the resource check.
+ A scheduler claims that if the market is revealed before production, its guaranteed value must still be 24. Test the claim by supplying a plan for each market and proving what can be guaranteed. Explain the role of timing.
+ Only whole batches are allowed. You may randomize between $(2,4)$ and $(4,0)$. The market is chosen without seeing your random draw. Can you guarantee an expected value of 24 in each market? Prove whether a better expected guarantee is possible, and compare with a guarantee on every single draw.
+ The probability of P is believed to lie between 0.4 and 0.7. With continuous batches, maximize the lowest expected value over this entire interval. Explain whether the maximizing production plan is unique.
][
+ Expected value is $0.75P+0.25Q=5.5x+3.5y$. At $(0,0),(4,0),(2,4),(0,5)$ it gives $0,22,25,17.5$. The best is $(2,4)$. Its guarantee is only 22, two below the best continuous guarantee.
+ For probability $p$ the coefficients are $7-2p$ and $2+2p$. Matching the cutting ratio gives $7-2p=2(2+2p)$, hence $p=1/2$. The objective then equals three times cutting use. At the two cutting endpoints expected values are $22+4p$ and $28-8p$, so the former wins above one half and the latter below. The other corners yield at most 20, below the winning value throughout.
+ Since $Q>=23$, the sum bound gives $P<=25$. Set $2x+y=8$ and $7x+2y=23$. This gives $x=7/3,y=10/3$. Finishing use is $9$, and $P=25$ meets its own floor, proving optimality.
+ The lesser market value is at most $3(2x+y)<=27$. Equal payouts require $x=y$, and $(3,3)$ now uses 9 hours of both resources. Each market pays 27, so this whole-batch plan attains the bound.
+ After disclosure choose $(2,4)$ in P for 26 and $(4,0)$ in Q for 28. The guaranteed value is 26, and no policy can exceed it because P itself has maximum 26. A single advance plan must balance markets. A policy allowed to respond can optimize each separately.
+ Let the first plan have probability $r$. Its market values are 26 and 22, while the second gives 20 and 28. The two expected returns are $20+6r$ and $28-6r$. To make both at least 24 requires $r>=2/3$ and $r<=2/3$, so choose $r=2/3$. No lottery over feasible plans can improve on 24. Every plan obeys $P+Q<=48$, so the probability-weighted sum of the two returns obeys the same bound. On a single draw in P the second plan might earn only 20. The lottery improves the expected floor to 24. The fixed plan $(3,2)$ gives a higher floor on individual outcomes, 23 compared with 20.
+ The interval includes probability $1/2$, where expected return is at most 24 by the cutting bound. The equal-output plan $(8/3,8/3)$ earns 24 at every probability, so it is optimal. For uniqueness, a winning plan must hit 24 at $1/2$. If $P$ and $Q$ differ, the linear expression $Q+p(P-Q)$ slopes up or down, falling below 24 on one side of this interior point. Thus $P=Q$ and cutting binds, forcing exactly the equal-output plan.
]
