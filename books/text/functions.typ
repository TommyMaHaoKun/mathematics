#import "../press.typ": *
#show: course.with("functions", 13, 16, [If you know one quantity, when can you predict another, and when can you work backward?])
#start[You can plot ordered pairs, solve linear equations and inequalities, expand brackets, and use squares and square roots.][You will build, graph, combine and reverse functions, then use a model to schedule a fountain display.]

= One answer for each input

A theater keeps two lists. One assigns a seat number to each ticket. The other lists all tickets purchased by each family. If you give the usher one ticket, how many seat numbers should you hear? If you give the cashier a family name, how many ticket numbers might you hear?

For a performance with assigned seats, each ticket must lead to exactly one seat. A family might hold several tickets. Before calling something a function, decide what *one output* means. A family could be assigned the single number of tickets it bought, or even a single list containing all its tickets.

#idea[Function][
  A function from a set $A$ to a set $B$ assigns exactly one element of $B$ to every element of $A$. We write $f: A -> B$. The input set $A$ is the *domain*. The target set $B$ is the *codomain*. The set of outputs actually reached is the *range*.
]

#plate[
  #image("../art/functions-arrows.svg", alt: "The input arrows go from −2 to 4, −1 to 1, 0 to 0, 1 to 1, and 2 to 4. The target 9 receives no arrow.", width: 88%)
][Follow one arrow out of each input. Two arrows can arrive at 4. No arrow needs to arrive at 9.]

The diagram shows a function that squares numbers. Its domain consists of the five integers from $-2$ through 2. Its codomain is the set ${0,1,4,9}$ and its range is ${0,1,4}$. To name a set, put its members between braces. The order does not matter and a repeated value counts just once.

== Reading the parentheses

Write $f(x)=x^2$ for this squaring rule. Read $f(-2)$ as “the value of $f$ at negative two.” The notation asks us to apply the rule to the entire input. Here $f(-2)=(-2)^2=4$. The parentheses do a different job from those in $3(-2)$, where the 3 multiplies $-2$.

#worked[Change the input, or change the answer?][
  Compare $f(1+1)$ with $f(1)+1$. The first squares the sum, giving $f(2)=4$. The second squares 1 and then adds 1, giving 2. Also, $f(3)$ is undefined for the function in the diagram. Its input list ends at 2, even though we know how to square 3.
]

== Naming a rule completely

Now define $g$ on all real numbers by $g(u)=u^2$, with real numbers as the target. This larger function allows $g(3)=9$. The choice of the letter $u$ is immaterial. What matters is the rule together with its domain and target. In this book two functions are equal when they have the same domain and codomain and agree at every input.

#practice[
+ For the diagram, find $f(0)$ and list all inputs giving output 1. Does the second request have to give a single answer?
+ A rule sends each student in a class to their birth month. Can three students share a month? Must all twelve months occur for this to be a function?
+ A list contains $(1,5)$, $(2,7)$, $(1,6)$, $(3,7)$. The first coordinate is the input. Which two pairs cause a problem? Give one way to repair the list.
+ For $h(x)=3x-2$ on the real numbers, evaluate $h(-4)$, $h(2a)$ and $2h(a)$. Find the difference between the last two expressions.
+ Two functions have domain ${0,1}$ and real targets. Their rules are $x$ and $x^2$. Are they equal? What changes if both domains become ${0,1,2}$?
][
+ The arrow from 0 ends at 0. Both $-1$ and 1 give 1. The definition gives one output per input. Working backward may yield several inputs.
+ The three students can all point to the same month. As long as every student has one assigned month the rule works, even if some months receive no arrows.
+ The pairs $(1,5)$ and $(1,6)$ assign different outputs to 1. Remove either one. Inputs 2 and 3 may share output 7.
+ Substitution gives $h(-4)=-14$, $h(2a)=6a-2$ and $2h(a)=2(3a-2)=6a-4$. The first of the last two exceeds the other by two.
+ On the smaller domain both rules give 0 at 0 and 1 at 1. They are equal there. At the new input 2 they give 2 and 4, so the enlarged functions differ.
]

= Read a journey from its graph

A hiker walks along a straight trail that extends east from a lodge. A tracker records distance *from the lodge* in kilometers. The graph gives a proposed description of the entire walk. Before reading the numbers, trace its shape. When does the hiker turn back?

#plate[
  #image("../art/functions-trip.svg", alt: "Distance from the lodge in kilometers versus time in hours. Straight segments join (0, 0), (3, 6), (5, 6), (9, 2) and (10, 2). The graph reaches 4 at hours 2 and 7.", width: 90%)
][The dashed guides locate the two times at kilometer four.]

A point $(t,d)$ records the distance $d$ after $t$ hours. The *graph* of a real-valued function on a numerical domain consists of all points $(t,f(t))$ for inputs in that domain. The first coordinate chooses a time, and the second gives the function value.

#worked[Read in both directions][
  At $t=6$ move vertically to the solid graph, then read across to find $f(6)=5$. Now ask when $f(t)=4$. Start on the distance axis at 4 and move horizontally. You meet the graph at $t=2$ and $t=7$. The hiker passes the same place going out and returning.
]

The hiker travels six kilometers in three hours, rests until hour five, returns four kilometers in four hours and rests again. Total distance walked is ten kilometers. Distance from the lodge ends at two.

== One height above each input

Imagine passing a vertical ruler across a drawing. If it meets the graph at two different heights for the same input, the drawing assigns two outputs to that input. This is the *vertical line test*. A graph for a specified domain must also supply a point above every input in that domain.

A circle centered at the origin with radius two has points $(0,2)$ and $(0,-2)$. Its full outline fails the test. Keeping just the upper semicircle gives one height for every horizontal coordinate from $-2$ to 2, endpoints included.

== What does the drawing assume?

Suppose we had only the five observations below. A straight segment between observations would assume a constant rate of change during that part of the trip. The five numbers by themselves leave room for other paths.

#plate[
  #table(columns: 6,
    [Hour], [0], [3], [5], [9], [10],
    [Distance in km], [0], [6], [6], [2], [2],
  )
][A traveler could briefly leave the six-kilometer marker and return between hours three and five.]

If the inputs were numbered stops, we would draw separate dots. A line would assign values to inputs such as stop 2.4. Ask what an intermediate input would mean.

#practice[
+ Use the solid graph to find $f(1)$, $f(4)$ and $f(8)$. State the units.
+ List every time at which the hiker is two kilometers from the lodge. Include whole intervals if needed.
+ Find the domain and range of the journey graph. Does every distance in that range occur exactly once?
+ Sketch two different walks consistent with the table. Give different values at hour four without changing any observation.
+ The sideways curve $x=y^2$ contains $(4,2)$ and $(4,-2)$. Is $y$ a function of $x$ on this curve? Is $x$ a function of $y$? Explain both answers.
][
+ The first segment rises two kilometers per hour, giving $f(1)=2$ km. The first rest gives $f(4)=6$ km. The return loses one kilometer per hour, so $f(8)=3$ km.
+ Going out, the hiker reaches two kilometers at $t=1$. On the way back the hiker reaches that distance at $t=9$ and stays there for $9<=t<=10$.
+ The times satisfy $0<=t<=10$. The distances satisfy $0<=d<=6$. Many are reached twice, and six is held for a whole interval.
+ The displayed walk has $f(4)=6$. A second sketch may join $(3,6)$ to $(4,5)$ and then $(5,6)$ by straight segments, keeping the rest unchanged. It gives five kilometers at hour four.
+ Two heights at $x=4$ rule out $y$ as a function of $x$. For each real $y$, squaring gives exactly one $x$. Thus $x$ is a function of $y$.
]

= Where does a formula work?

Can you take the square root of a negative number on the real number line? Can you divide by zero? A short formula sometimes hides a long list of inputs that have to stay out.

Unless a domain is specified, use the *natural real domain* of a formula in this book. It contains every real input for which all the indicated operations give real numbers. The symbol $RR$ denotes the set of real numbers.

#worked[Two restrictions at once][
  Consider $g(x)=sqrt(5-x)/(x-2)$. The quantity under the root must be nonnegative, so $x<=5$. The divisor must be nonzero, so $x!=2$. Both conditions must hold. In particular $g(5)=0$ works, $g(2)$ would divide by zero and $g(6)$ would require the square root of $-1$.
]

A useful shorthand is *interval notation*. Write $[a,b]$ for $a<=x<=b$, $(a,b)$ for $a<x<b$, and $[a,b)$ when just the left endpoint belongs. The symbol $oo$ marks an unbounded end, which always gets a parenthesis. A union, written $union$, includes everything in either set. Our domain above is
$ (-oo,2) union (2,5]. $

== A hole that cancellation can hide

Consider $h(x)=(x^2-1)/(x-1)$. Its denominator excludes 1. For every other input we can write
$ h(x)=((x-1)(x+1))/(x-1)=x+1. $
At $x=1$ the original quotient is still undefined. Keep track of that missing point when drawing the line.

#plate[
  #image("../art/functions-hole.svg", alt: "The line y = x + 1 has an open circle where x = 1 and y = 2. Dotted guides project that missing point to both axes.", width: 84%)
][An open circle keeps $(1,2)$ out of the graph. Every other point on the line belongs, including those beyond the window.]

The range of $h$ also has a gap. To produce an output $y$, solve $y=x+1$ to get $x=y-1$. Every real $y$ works except 2, whose only possible input would be the excluded 1.

== How to prove a range

Showing that an output must lie in an interval is half the work. To prove that the interval is the whole range, show how to reach every claimed value.

#worked[Every height above a floor][
  Let $p(x)=(x-3)^2+2$ for all real $x$. A square is nonnegative, so $p(x)>=2$. Conversely take any $y>=2$. The input $x=3+sqrt(y-2)$ is real and gives
  $ p(x)=(sqrt(y-2))^2+2=y. $
  Thus the range is $[2,oo)$. The input we constructed is enough. Another input may give the same height.
]

A story can narrow the natural domain. A square with side length $s$ has area $s^2$. The formula accepts negative numbers, but a positive side length calls for $s>0$. In that model the range excludes zero as well.

== A restricted input can change the range

Restrict the rule $p(x)=(x-3)^2+2$ to $[0,4]$. It is tempting to evaluate just the endpoints. They give 11 and 3. Yet the input $x=3$ gives 2, below both endpoint values. The distance from 3 controls the output, so we should look for the closest and farthest points in the interval.

#plate[
  #table(columns: 6,
    [Input $x$], [0], [1], [2], [3], [4],
    [Distance from 3], [3], [2], [1], [0], [1],
    [Output], [11], [6], [3], [2], [3],
  )
][The closest input is in the interior. The farthest is the left endpoint.]

For any allowed input the distance from 3 is between 0 and 3. Squaring and adding two puts every output in $[2,11]$. To reach a height $y$ in this interval, take $x=3-sqrt(y-2)$. This input lies between zero and three and returns $y$. The plus sign used earlier would miss some heights because the proposed input could now exceed four.

#practice[
+ Write $-3<x<=4$ as an interval. Describe $[0,2) union (2,7]$ in words.
+ Find the natural domains of $sqrt(2x-6)$ and $1/sqrt(2x-6)$. Explain the difference.
+ A student cancels $x+4$ in $(x^2-16)/(x+4)$ and draws the entire line $y=x-4$. Which point should be removed? What output is missing?
+ Find the range of $f(x)=7-(x+1)^2$ for real inputs. Show how to reach an arbitrary permitted height.
+ Let $k(x)=sqrt(x+1)$ on $[-1,8)$. Find its range, giving a reason for each endpoint.
+ Use the rule $p(x)=(x-3)^2+2$ on the new domain $(3,5]$. Which heights occur?
][
+ The first interval is $(-3,4]$. The second description includes all numbers from zero through seven except two, with zero and seven included.
+ The first requires $2x-6>=0$, hence $[3,oo)$. The second also needs the root to be nonzero, so it requires $(3,oo)$.
+ At $x=-4$ the original denominator vanishes. The simplified line would give $-8$, so remove $(-4,-8)$. No other input gives $-8$ on that line.
+ The square forces $f(x)<=7$. For each $y<=7$, set $x=-1+sqrt(7-y)$. Then $f(x)=7-(7-y)=y$. The full range is $(-oo,7]$.
+ The input condition gives $0<=x+1<9$, so the outputs satisfy $0<=k(x)<3$. Every such output $y$ is reached by $x=y^2-1$. Zero occurs at $-1$ and three would require the excluded input 8.
+ The distance $x-3$ is positive and at most two, giving the range $(2,6]$. For each $y$ in that range, $x=3+sqrt(y-2)$ lies in $(3,5]$ and produces $y$.
]

= How fast does the output change?

A test pump starts slowly. During its first six minutes, the volume of water delivered after $t$ minutes is $V(t)=t^2/2$ liters. From minute one to minute five it delivers twelve liters. What constant rate would deliver the same amount over those four minutes?

#plate[
  #image("../art/functions-secant.svg", alt: "The pump’s volume curve bends upward. A straight secant joins 0.5 liter at one minute to 12.5 liters at five minutes.", width: 96%)
][The dashed segment joins two points of the curve. Its rise is twelve liters and its run is four minutes.]

The answer is $12/4=3$ liters per minute. Imagine a second pump that starts the interval with the same total as the first pump but continues at this constant rate. Its volume follows the dashed line, reaching the same final total even though it leads the first pump between the endpoints.

#idea[Average rate of change][
  For inputs $a<b$ in the domain, calculate
  $ (f(b)-f(a))/(b-a). $
  This is the slope of the line through the two graph points, called a *secant line*. The units are output units per input unit.
]

Order matters in the subtraction. Taking both differences in the opposite order gives the same quotient because both signs change. Reversing just one would change the sign of the rate.

== Look inside the interval

#worked[Did the pump always run at the average?][
  From minute one to minute three the volume rises from 0.5 to 4.5 liters, giving an average of $4/2=2$ liters per minute. From minute three to minute five it rises from 4.5 to 12.5 liters, giving $8/2=4$ liters per minute. A single constant rate of three does not describe either smaller interval.
]

For equally long intervals, averaging the two rates gives the overall rate. For unequal intervals, first find the total change. Spending one minute at two liters per minute and three minutes at six liters per minute gives $2+18=20$ liters in four minutes. The average is five liters per minute. The longer interval has more influence.

== Increasing, decreasing and constant

A function is *strictly increasing* on an interval if every pair $a<b$ there satisfies $f(a)<f(b)$. It is *strictly decreasing* if every such pair satisfies $f(a)>f(b)$. A constant function gives the same output throughout. A positive average over one pair of endpoints still allows a dip between the endpoints.

For our pump we can check *every* pair $0<=a<b<=6$ at once. Factor the difference of two squares.
$ (V(b)-V(a))/(b-a)=(b^2-a^2)/(2(b-a))=(b+a)/2 $
The canceled factor is nonzero since $a<b$. The final expression is positive, so the delivered volume increases strictly on the whole interval.

#pagebreak(weak: true)
== Narrow the time window

How close can we get to the pumping rate right at minute two? Use the same calculation, keeping the left endpoint fixed and moving the other one toward it.

#plate[
  #table(columns: 3,
    [Start], [End], [Average in liters per minute],
    [2], [3], [2.5],
    [2], [2.1], [2.05],
    [2], [2.01], [2.005],
    [2], [2.001], [2.0005],
  )
][Every time the interval shrinks by a factor of ten, the excess above two shrinks by the same factor.]

For a positive width $h$ with $h<=4$, the rate is $(2+2+h)/2=2+h/2$. Over an interval of width $0<h<=2$ ending at minute two it is $2-h/2$. Both approach two as the width shrinks. Substituting identical times into the original quotient would give $0/0$. The approach through nearby times lets us study a rate at one instant without dividing by zero.

#practice[
+ Find the pump's average rate between minutes two and six. Check it using the simplified expression.
+ A tank holds 24 liters at minute three and 15 liters at minute nine. What is the average rate of change of its contents? What does the sign mean?
+ A train travels 30 miles in the first half hour and 30 more in the next hour. Find its overall average speed. Explain why averaging the two hourly speeds would fail.
+ Give three points of a continuous broken line whose average rate from $x=0$ to $x=4$ is positive but which decreases somewhere.
+ For $f(x)=x^2$, simplify $(f(x+h)-f(x))/h$ for $h!=0$. Why does the average depend on more than the width $h$?
+ Find a positive interval width starting at minute two for which the pump's average rate differs from two by less than 0.01 liter per minute. Give the whole range of such widths.
][
+ $V(6)=18$ and $V(2)=2$. The rate is $16/4=4$ liters per minute, also $(6+2)/2=4$.
+ The change is $15-24=-9$ liters over six minutes. The rate is $-1.5$ liters per minute. The tank lost water overall.
+ The total is 60 miles in 1.5 hours, giving 40 miles per hour. The speeds 60 and 30 apply for different lengths of time, so their simple average of 45 gives too much weight to the faster part.
+ Join $(0,0)$, $(2,5)$ and $(4,2)$ by segments. The overall slope is $2/4=1/2$, but the second segment drops by three.
+ Expand $(x+h)^2-x^2=2x h+h^2$. Division by $h$ gives $2x+h$. Even at a fixed width, changing the starting input $x$ changes the slope.
+ The excess is $h/2$. Requiring $h/2<0.01$ gives $0<h<0.02$ minute. For example, $h=0.01$ gives a rate of 2.005.
]

= Build a line from two readings

A tank drains at a constant rate. There are twelve liters at minute two and six liters at minute six. How much water was present at the start? When does the tank empty?

#plate[
  #image("../art/functions-linear.svg", alt: "A straight line descends from 15 liters at time zero to none at minute ten. From the point (2, 12), moving four minutes right and six liters down reaches (6, 6).", width: 94%)
][While the tank drains, its volume drops by six liters in every four-minute interval.]

The rate of change of the volume is
$ m=(6-12)/(6-2)=-1.5 $
liters per minute. Going *back* two minutes adds three liters. The starting volume must have been 15 liters.

#worked[Use a point where you know the value][
  Relative to minute two, $t-2$ minutes have passed. Multiply by the rate to find the change from the known volume.
  $ V(t)=12-1.5(t-2)=15-1.5t $
  The input $t=0$ gives the vertical intercept $(0,15)$. The output zero gives the horizontal intercept. Solve $15-1.5t=0$ to obtain $t=10$. The tank empties after ten minutes.
]

== Why a constant rate gives a line

Suppose every pair of distinct inputs has the same average rate $m$. Fix a known point $(a,f(a))$. For any other input we have
$ (f(x)-f(a))/(x-a)=m. $
Multiply by $x-a$ to get the *point-slope form*
$ f(x)=f(a)+m(x-a). $
At $x=a$ this equation also holds by direct substitution. Expanding gives $f(x)=m x+b$ with $b=f(a)-m a$. Conversely, subtracting the outputs at two inputs cancels $b$ and leaves $m$ times the input difference. The resulting slope is always $m$.

On the full real line this graph is a straight line. In school algebra we call the rule *linear*. The term *affine* is also used for $m x+b$, particularly in courses where linear maps must send zero to zero. When $b=0$, the output is directly proportional to the input.

== How far can a line be trusted?

Calculating a value between measurements is *interpolation*. Going beyond them is *extrapolation*. Our starting volume and emptying time are extrapolations based on constant drainage from the start. After minute ten the formula would predict negative water. A model that includes later times needs another rule once the tank empties.

== The same line with a different clock

If a second observer starts a clock at the first reading, the new time $s$ starts at zero when the old time $t$ is two. Substituting $t=s+2$ gives
$ V(s+2)=15-1.5(s+2)=12-1.5s. $
The vertical intercept has changed because time zero has changed. The slope is still $-1.5$ liters per minute. Moving the time origin leaves every time difference unchanged.

#block(breakable: false)[
#worked[Convert the rate as well as the readings][
  Let $r$ measure seconds since draining began. Since $t=r/60$, the volume is
  $ V(r/60)=15-1.5(r/60)=15-0.025r. $
  The slope is now $-0.025$ liter per second. A smaller number here describes exactly the same draining speed. At $r=120$ the model still gives twelve liters.
]
]

When comparing graphs from two sources, read both scale labels. A steeper-looking line can come from using a shorter page for the same time interval. The quotient of the labeled changes gives a rate you can compare after converting units.

#practice[
+ Use the tank model to find the volume at minute four and at minute eight. Which prediction is interpolation using the two original readings?
+ Find a line through $(-1,7)$ and $(3,-1)$. Give both intercepts.
+ A line passes through $(4,5)$ and has slope zero. What is its equation? Explain why a vertical line through the same point fails to give a function of $x$.
+ Compare $A(x)=4x$ and $B(x)=4x+3$. Which doubles its output whenever you double the input? Prove your answer for all real inputs.
+ At inputs 0, 2 and 5 a sensor reads 3, 7 and 13. Are the readings consistent with a constant rate? Construct a different function with those readings by changing what happens between 0 and 2.
+ A third observer starts a clock at minute six and records seconds. Write the volume as a function of this clock and give the time at which the tank empties.
][
+ The model gives $15-6=9$ liters and $15-12=3$ liters. Minute four lies between minutes two and six. Minute eight requires extrapolation.
+ The slope is $(-1-7)/(3+1)=-2$. Thus $y=7-2(x+1)=5-2x$. At $x=0$ the height is five. At $y=0$ the input is $5/2$. The intercepts are $(0,5)$ and $(5/2,0)$.
+ Zero slope keeps the output fixed at five, so $y=5$. A vertical line $x=4$ gives every possible height at the same input.
+ $A(2x)=8x=2A(x)$. But $B(2x)=8x+3$ differs from $2B(x)=8x+6$ for every input. The fixed three is added only once.
+ Both slopes are two, so $y=2x+3$ fits. An alternative joins $(0,3)$ to $(1,8)$ to $(2,7)$ with straight segments, then follows the original line. It agrees at all three recorded inputs but rises and falls on the first interval.
+ At minute six there are six liters. The rate is $-0.025$ liter per second. For $s$ seconds on the new clock the volume is $6-0.025s$ liters until $s=6/0.025=240$. This is four minutes after the new start.
]

= Change the rule at a boundary

A rehearsal room rents for four dollars for the first hour or part of an hour. Each additional hour or part costs two dollars. A booking lasts at most four hours. Canceling before the start costs nothing. What happens to the bill one minute after the first hour?

#plate[
  #image("../art/functions-step.svg", alt: "Charge in dollars versus hours. There is a solid point at the origin. Levels 4, 6, 8 and 10 span one hour each, with open left ends and included right ends.", width: 90%)
][One hour costs four dollars. Just after that the price jumps to six.]

We need one rule for each interval. This is a *piecewise function*. Let $t$ be the time in hours and $C(t)$ the charge in dollars.

$ C(t)=cases(
  0 & quad "if" thick t=0,
  4 & quad "if" thick 0<t<=1,
  6 & quad "if" thick 1<t<=2,
  8 & quad "if" thick 2<t<=3,
  10 & quad "if" thick 3<t<=4,
) $

Choose a row by testing the input against the condition on the right. The function has a whole interval of possible times but just five possible output values.

#pagebreak(weak: true)
== A rate change without a jump

A second room charges for exact time. The rate is two dollars per hour for three hours, then one dollar per additional hour.

#worked[Keep the cost already incurred][
  For $0<=t<=3$ the bill is $2t$. For $t>3$, add the extra time charge to the first six dollars. The result is $6+(t-3)=t+3$. The price for 3.5 hours is 6.50 dollars. Charging $t$ dollars for the entire booking after hour three would make a longer booking suddenly cheaper.
]

The two expressions $2t$ and $t+3$ agree at $t=3$. Their line segments meet with no gap. This is a *continuous* join, even though the slope changes. The first room's graph has jumps. At a jump the values on the two sides approach different heights.

== An absolute value hides two rules

Absolute value measures distance from zero. For inputs below zero the distance is the opposite of the input. For inputs at least zero it is the input itself. For instance,
$ abs(x-2)=cases(2-x & quad "if" thick x<2, x-2 & quad "if" thick x>=2). $
The first line has slope $-1$ and the second has slope 1. They meet at $(2,0)$ to make a V. Check which side contains your input before choosing the sign.

#practice[
+ Find $C(0)$, $C(2)$ and $C(2.01)$. Which bookings cost eight dollars?
+ A student changes $1<t<=2$ in the first room's rule to $1<=t<=2$ and leaves all other rows unchanged. Explain what happens at $t=1$.
+ Write a piecewise rule for the draining tank from the preceding lesson. It starts with 15 liters, loses 1.5 liters per minute until empty and stays empty. Evaluate the rule at minutes nine, ten and twelve.
+ A price is $3t+1$ through $t=2$ and $t+k$ above two. Find $k$ so that the two pieces meet.
+ Express $abs(3x+6)$ with two linear rules. Give the point where their graphs meet.
][
+ Cancellation costs zero. Two hours costs six dollars. The extra 0.01 hour starts the next step, so $C(2.01)=8$. Eight dollars applies on $(2,3]$.
+ The first paid row already includes one. The changed row assigns six dollars there as well as four. A single time now has two bills, so the rule fails the function test.
+ Use $V(t)=15-1.5t$ for $0<=t<=10$ and $V(t)=0$ for $t>10$. The three values are 1.5, 0 and 0 liters. The expressions agree at ten.
+ The first expression gives seven at two. For agreement set $2+k=7$, so $k=5$.
+ The inside changes sign at $x=-2$. Below $-2$ use $-3x-6$. At or above $-2$ use $3x+6$. They meet at $(-2,0)$.
]

= Move a graph point by point

Suppose the highest point of a graph is $A=(-1,3)$. What becomes of it when we replace $f(x)$ by $g(x)=1-2f(x-4)$? Deciding which way to move the point is easier if we keep track of the input that $f$ actually receives.

#plate[
  #image("../art/functions-shape.svg", alt: "The vertices of f are (−2, 1), (−1, 3), (1, 2) and (2, 0). The corresponding vertices of g are (2, −1), (3, −5), (5, −3) and (6, 1).", width: 96%)
][The left graph gives $f$. The right one gives $g$. The highest point $A$ of the first becomes the lowest point $B$ of the second.]

#worked[Find the new place for an old value][
  The old rule gives $f(-1)=3$. For $g$ to use that information, its inner input $x-4$ must equal $-1$. Solve to get $x=3$. The new height is $1-2 dot 3=-5$. Thus $B=(3,-5)$.
]

The minus four *inside* the parentheses shifts the graph right. The new input must be four larger to compensate for the subtraction. Outside, multiplying by $-2$ reflects the heights across the horizontal axis and doubles their distances from it. Adding one then raises every result by one.

== Write a rule for moving any point

Let $(u,v)$ belong to the graph of $f$, so $v=f(u)$. For the example above we get $g(u+4)=1-2f(u)=1-2v$. We can obtain the entire new graph by replacing each point $(u,v)$ with $(u+4,1-2v)$.

#plate[
  #table(columns: 3,
    [Old point], [New input], [New point],
    [$(-2,1)$], [$-2+4$], [$(2,-1)$],
    [$(-1,3)$], [$-1+4$], [$(3,-5)$],
    [$(1,2)$], [$1+4$], [$(5,-3)$],
    [$(2,0)$], [$2+4$], [$(6,1)$],
  )
][The domain moves from $[-2,2]$ to $[2,6]$. The old heights from 0 to 3 become heights from $-5$ to 1.]

== Stretching the input scale

Now consider $k(x)=f(2x)$. The old point with input $u$ reappears where $2x=u$, hence at $x=u/2$. Every horizontal distance from the vertical axis is halved. The heights are unchanged. If the inner factor were $-2$, we would also reverse the horizontal direction.

#idea[The coordinate method][
  For constants $a,b,h,k$ with $b!=0$ in $g(x)=a f(b(x-h))+k$, set the inner expression equal to the old input $u$. The old point $(u,v)$ moves to
  $ (h+u/b, a v+k). $
  This rule follows by substitution, so you can reconstruct it whenever you need it.
]

#worked[The order changes the picture][
  Compare $f(2x-6)$ and $f(2(x-6))$. The input $u=0$ is used at $x=3$ in the first and $x=6$ in the second. Factoring the first inside expression as $2(x-3)$ shows the shift of three. Both graphs are compressed horizontally by a factor of two.
]

== Transform a familiar shape

The graph $y=abs(x)$ has its corner at $(0,0)$ and passes through $(1,1)$ and $(-1,1)$. To sketch $y=3-2abs(x+1)$, move each old input left one and change each old height $v$ to $3-2v$. The corner becomes $(-1,3)$. The other points become $(0,1)$ and $(-2,1)$. Draw two rays from the new corner through the other two points. The graph opens downward, so its range is $(-oo,3]$.

#practice[
+ Suppose $p(2)=7$. Give one point on the graph of $y=p(x+5)-3$.
+ For the graph at the start, find the domain and range of $k(x)=f(2x)$. What are the coordinates of its highest point?
+ The point $(-3,4)$ lies on the graph of $p$. Where does it go on $y=2p(1-x)-5$? Explain the reflection.
+ Sketch $y=abs(x-2)+1$ using three points. Find the minimum and solve $abs(x-2)+1=4$ using the graph.
+ A friend applies “up three, then double every height” to draw $y=2f(x)+3$. Give the formula they actually drew. Can it agree with the required graph anywhere?
+ The domain of $r$ is $[1,5)$ and its range is $[-2,4]$. Find the domain and range of $q(x)=5-r(3-2x)$. Pay attention to which endpoint stays open.
][
+ Set $x+5=2$ to obtain $x=-3$. The output is $7-3=4$, so $(-3,4)$ is on the graph.
+ The old domain $[-2,2]$ compresses to $[-1,1]$. All old heights still occur, giving $[0,3]$. Point $A$ moves to $(-1/2,3)$.
+ Solve $1-x=-3$ to obtain $x=4$. The new height is $2 dot 4-5=3$, giving $(4,3)$. The input change $u mapsto 1-u$ reverses left and right by reflecting across $x=1/2$.
+ The corner is $(2,1)$, with points $(1,2)$ and $(3,2)$ on the rays. The minimum is one. Height four lies three units above the corner, so the inputs are $2-3=-1$ and $2+3=5$.
+ Their formula is $2(f(x)+3)=2f(x)+6$. At every common input its height exceeds the requested one by three, so the graphs never meet.
+ Solve $1<=3-2x<5$. Subtract three and divide by $-2$, reversing both comparisons, to get $-1<x<=1$. Thus the domain is $(-1,1]$. The heights $5-v$ for $-2<=v<=4$ fill $[1,7]$.
]

= A quadratic has a turning point

A stage designer models the underside of a decorative arch by
$ h(x)=8-1/2 (x-4)^2, quad 0<=x<=8. $
Both coordinates are measured in meters. A rectangular backdrop must stand on the ground under the arch. How wide can it be if its height is six meters?

#plate[
  #image("../art/functions-arch.svg", alt: "A parabolic arch rises from ground level to (4, 8) and descends to (8, 0), in meters. A six-meter-high rectangle extends from x = 2 to x = 6.", width: 88%)
][The two upper corners of the widest six-meter backdrop touch the arch. Both heights in the sketch are measured from the ground.]

#worked[Find every position with enough clearance][
  Require $h(x)>=6$. Subtract eight and multiply by $-2$, reversing the comparison.
  $ (x-4)^2<=4 $
  This says that $x$ is at most two units from 4. Hence $2<=x<=6$. Throughout this interval the clearance is at least six meters. The greatest width is $6-2=4$ meters.
]

#block(breakable: false)[
== Extract the shape from the formula

The graph of a quadratic is called a *parabola*. In the form $y=a(x-h)^2+k$ with $a!=0$, its turning point, or *vertex*, is $(h,k)$. At inputs $h-d$ and $h+d$ the squared term is $d^2$ in either case. That proves symmetry across the line $x=h$.
]

On the full real domain, positive $a$ gives a minimum because $a(x-h)^2>=0$. Negative $a$ gives a maximum. For the arch the highest point has coordinates $(4,8)$. On a restricted domain check that the proposed vertex belongs to it.

== Recover the vertex from an expanded rule

Suppose we are given $p(x)=2x^2-12x+13$. First factor two out of the terms involving $x$. Next complete the square using $(x-3)^2=x^2-6x+9$.
$ p(x) &= 2(x^2-6x)+13 \
      &= 2((x-3)^2-9)+13 \
      &= 2(x-3)^2-5 $
We subtracted the nine *inside* the parentheses, so it contributes $-18$ after multiplication. The vertex is $(3,-5)$. The range on the full real line is $[-5,oo)$. The graph decreases as $x$ approaches 3 from the left and increases as $x$ moves right from 3.

#idea[Choose a useful form][
  Vertex form displays the turning point and symmetry. Expanded form makes the vertical intercept visible. Factored form shows where the height is zero. A single graph may have all three descriptions.
]

For the arch, expanding gives $h(x)=-x^2/2+4x$. Factoring gives $h(x)=x(8-x)/2$. The two feet of the arch at 0 and 8 are equally far from the symmetry line.

#block(breakable: false)[
== A maximum without a graphing tool

#worked[Three sides of a pen][
  A straight wall forms one side of a rectangular pen. The other three sides use 24 meters of fence. Let $w$ be the length of each side perpendicular to the wall. The remaining fence has length $24-2w$, so $0<w<12$.
  $ A(w) &= w(24-2w) \
       &= -2(w-6)^2+72 $
  The square vanishes at the allowed width six. Every other width subtracts a positive amount from 72. Thus six by twelve meters gives the largest area of 72 square meters.
]
]

If the fence came in whole panels, the best mathematical width might fall between allowed widths. In that case compare the nearest allowed choices on both sides of the vertex. The squared distance from the vertex tells you how much area each choice loses.

#practice[
+ For $f(x)=-3(x+1)^2+12$, find the vertex, symmetry line and range. Find both horizontal intercepts.
+ Rewrite $g(x)=x^2+8x+10$ in vertex form and identify its minimum.
+ What is the greatest width of a backdrop of height 3.5 meters under the opening arch? Find a general expression for the width at height $H$ between 0 and 8.
+ On $0<=x<=2$, find the largest and smallest values of $p(x)=2(x-3)^2-5$. Why does using the vertex alone fail?
+ A pen uses 22 meters of fencing against a wall as above. The width must be a whole number of meters. Find every best width and the area it gives.
][
+ The vertex is $(-1,12)$ and the symmetry line is $x=-1$. The negative coefficient gives range $(-oo,12]$. Setting the height to zero gives $(x+1)^2=4$, so the intercepts are $(-3,0)$ and $(1,0)$.
+ Since $(x+4)^2=x^2+8x+16$, the expression is $(x+4)^2-6$. Its minimum is $-6$, reached at $x=-4$.
+ At height 3.5 the allowed positions satisfy $(x-4)^2<=9$, so they run from 1 to 7. The width is six meters. In general $abs(x-4)<=sqrt(16-2H)$, giving width $2sqrt(16-2H)$.
+ The vertex input 3 is outside the interval. Of the allowed inputs, 2 is closest to 3 and 0 is farthest. The smallest value is $p(2)=-3$ and the largest is $p(0)=13$.
+ The area is $w(22-2w)=-2(w-5.5)^2+60.5$. Both 5 and 6 are half a meter from 5.5. They each give 60 square meters, and every other whole width is farther away.
]

= When the product stays fixed

Twenty-four liters of water must be delivered. If a pump runs at a constant six liters per minute it takes four minutes. Doubling the rate halves the time. The product of rate $r$ and time $t$ stays at 24, so $t=24/r$ for $r>0$.

This is *inverse variation*. In general $y=k/x$ with a fixed nonzero $k$. Multiplying the input by a nonzero factor divides the output by the same factor, whenever both inputs are allowed.

#plate[
  #image("../art/functions-reciprocal.svg", alt: "Two separate branches of y = 4/x approach the axes. The upper right branch contains (1, 4) and (4, 1). The lower left contains (−2, −2).", width: 87%)
][For the rule $y=4/x$ the product $x y$ equals four at every point. The two branches lie on opposite sides of both axes.]

For $y=4/x$, the graph at positive inputs falls as the input increases, but it never reaches height zero. For negative inputs the output is negative and the graph also falls as $x$ increases toward zero. On either branch, $a<b$ gives $frac(4,a)-frac(4,b)=frac(4(b-a),a b)>0$ because $a b>0$. Taking one input on each branch reverses the comparison. For instance, $-1<1$ yet $-4<4$.

#pagebreak(weak: true)
== Approach a line

A horizontal line is a *horizontal asymptote* if the graph approaches its height as the input grows without bound in one direction. The line $y=0$ is a horizontal asymptote for $4/x$. We can say precisely how close the graph gets.

#worked[Meet any tolerance][
  To be within 0.01 of zero, require $abs(4/x)<0.01$. For nonzero $x$ this is equivalent to $abs(x)>400$. For any positive tolerance $e$, we can make $abs(4/x)<e$ by taking $abs(x)>4/e$. This works however small $e$ is.
]

Near zero something different happens. For $0<x<0.004$ we have $4/x>1000$. We can force the output above any positive height $M$ by taking $0<x<4/M$. The line $x=0$ is a *vertical asymptote*. As the input approaches zero from the left, the output becomes arbitrarily negative.

A missing input need not give a vertical asymptote. The earlier rule $(x^2-1)/(x-1)$ has a hole at one and nearby outputs stay near two.

== Move both asymptotes

Let $q(x)=3+4/(x-2)$. This moves the earlier graph two units right and three up. The vertical asymptote is $x=2$ and the horizontal one is $y=3$. To discover the range, try solving for an input with output $y$.
$ y-3=4/(x-2), quad x=2+4/(y-3) $
Every real $y!=3$ supplies a legal input. The height three itself would require a zero quotient with numerator four. Thus the range excludes exactly three.

#worked[Recover a rule from a point][
  Suppose $p(x)=b+k/(x-a)$ has asymptotes $x=-1$ and $y=2$ and passes through $(3,5)$. The asymptotes give $a=-1$ and $b=2$. Substitute the point to get $5=2+k/4$, so $k=12$. Check that $p(3)=2+12/4=5$.
]

#pagebreak(weak: true)
== Why an average price may fall

A group pays 30 dollars to reserve a studio and four dollars per person for materials. With $n$ people the average price per person is
$ A(n)=(30+4n)/n=4+30/n. $
The fixed fee is spread over more people as the group grows. The average approaches four dollars from above. Only positive whole numbers belong to this domain, so the graph consists of separate dots on one branch.

== Can a graph cross an asymptote?

Yes. Our examples stay to one side of their horizontal asymptotes on each branch because their numerators are fixed nonzero numbers. The definition itself concerns behavior far away.

#worked[Meet a line and approach it again][
  Consider $s(x)=x/(x^2+1)$. It crosses $y=0$ at $x=0$ because its sign changes there. Still, for $x!=0$,
  $ abs(s(x))=abs(x)/(x^2+1)<abs(x)/x^2=1/abs(x). $
  The last expression can be made smaller than any positive tolerance by taking $abs(x)$ large enough. Hence $y=0$ is a horizontal asymptote.
]

#practice[
+ How long does the first pump take at eight liters per minute? Find the rate required for a time of 1.5 minutes.
+ For $p(x)=1-6/(x+4)$, find the two asymptotes, the domain and the range.
+ Solve $3+4/(x-2)=1$ and check the result. On which side of the vertical asymptote is the solution?
+ For $y=4/x$, how large must $abs(x)$ be to make $abs(y)<0.002$? How close to zero on the positive side forces $y>200$?
+ Find the smallest studio group that pays at most 6.50 dollars per person. Could any group pay exactly four?
+ Explain why multiplying $4/x<2$ by $x$ without checking its sign can lose solutions. Find the full solution set.
][
+ At rate eight the time is $24/8=3$ minutes. To finish in 1.5 minutes requires $24/1.5=16$ liters per minute.
+ The vertical asymptote is $x=-4$ and the horizontal one is $y=1$. The domain excludes $-4$. Solving for the input gives $x=-4-6/(y-1)$, so every real height except one occurs.
+ Subtract three to get $4/(x-2)=-2$. Hence $x-2=-2$ and $x=0$. The original gives $3+4/(-2)=1$. Zero is left of two.
+ Require $abs(x)>4/0.002=2000$. For positive $x$, the inequality $4/x>200$ is equivalent to $0<x<0.02$.
+ We need $30/n<=2.50$. Multiply by positive $n$ to obtain $n>=12$. Twelve people pay exactly 6.50 dollars each. Every finite group still pays a positive share of the fee.
+ All negative inputs give a negative output, hence a value below two. At positive inputs we may multiply by $x$ to obtain $4<2x$, or $x>2$. Zero is excluded. The solution set is $(-oo,0) union (2,oo)$.
]

= Add a fixed amount or multiply?

Two score counters start with different totals. Counter A starts at 45 points and adds 15 at the end of every round. Counter B starts at 15 and doubles at the end of every round. Which would you choose if there were two rounds? What about four?

#plate[
  #image("../art/functions-points.svg", alt: "In rounds zero to four, the square markers for A give 45, 60, 75, 90 and 105 points. The dots for B give 15, 30, 60, 120 and 240.", width: 94%)
][Read the squares for A and dots for B at whole numbers of rounds. The dashed line helps the eye follow A.]

After $n$ rounds, A has added 15 exactly $n$ times. B has multiplied by two exactly $n$ times. This gives
$ A(n)=45+15n, quad B(n)=15 dot 2^n. $
At $n=0$, the convention $2^0=1$ returns the original 15 points. At two rounds the scores are 75 and 60. At four rounds they are 105 and 240. B first leads after the third round.

== When the input is the exponent

In the rule $P(n)=P_0 b^n$ with $P_0>0$ and $b>0$, each extra step multiplies the previous value by the same factor $b$. We call it an *exponential* model when $b!=1$. Compare consecutive values.
$ P(n+1)=P_0 b^(n+1)=b P(n) $
For $b>1$ the values grow. For $0<b<1$ they decay. With equal input steps, a constant *difference* suggests a line and a constant *ratio* suggests an exponential. Check several steps before proposing a model.

#worked[A fading light][
  A theater effect starts at 200 units of brightness. Each second it loses 20 percent of its current brightness. It keeps 80 percent, so the factor is 0.8. After three seconds the model gives
  $ 200 dot 0.8^3=102.4. $
  The first loss is 40 units. The second is $0.20 dot 160=32$ units. Subtracting 40 every second would describe a different effect.
]

== What about part of a step?

An end-of-round score has no reason to change halfway through a round. For light fading smoothly, we might want a model at any time. Suppose the factor over each half-second is the same positive number $r$. Two half-seconds must multiply brightness by 0.8. Then $r^2=0.8$ and $r=sqrt(0.8)$.

This explains the notation $b^(1/2)=sqrt(b)$. In general, to divide a step into $q$ equal parts with a common factor, take the positive $q$th root of $b$. For $p$ such parts use $b^(p/q)=(root(q,b))^p$. A step backward divides by the factor, giving $b^(-1)=1/b$.

#idea[What the intermediate values assume][
  An exponential model for continuous time extends equal multiplication factors to equal time intervals, however short. Whole-step observations alone also fit many other curves. Use the setting to decide what happens between them.
]

== Find a threshold by comparison

#worked[The first whole second below 100][
  The light has brightness 102.4 after three seconds. One more step gives $0.8 dot 102.4=81.92$. Every step decreases brightness. Therefore four seconds is the first whole-second reading below 100. In a continuous exponential model the crossing occurs between seconds three and four.
]

#block(breakable: false)[With a longer search, first try times 1, 2, 4, 8 and so on until the threshold lies between two tested times. Then try times inside that bracket, discarding the half that cannot hold the first crossing. This works when the outputs consistently move in one direction.]

#practice[
+ Two rows begin $12,18,24,30$ and $12,18,27,40.5$. Give a linear or exponential rule fitting each row, starting at $n=0$. Predict the next value.
+ Another light loses 12 percent per minute. Write its brightness after $n$ minutes if it starts at 500. Find the value at two minutes.
+ A display triples in size every two seconds. Assuming a constant factor each second, find that factor. If it starts at ten, what is the predicted size at three seconds?
+ Find the first whole round at which counter B exceeds 1,000 points. Explain how you know it is the first.
+ A quantity rises by 25 percent and then falls by 25 percent of its new value. Has it returned to the start? Find the factor needed to undo the increase exactly.
+ Prove that counter B stays ahead once it has completed three rounds. Compare the gains in each later round.
][
+ The first row adds six each time, so $12+6n$ fits and gives 36 next. The second multiplies by 1.5 each time, so $12 dot 1.5^n$ fits and gives 60.75 next.
+ A loss of 12 percent leaves factor 0.88. The rule $500 dot 0.88^n$ gives $500 dot 0.7744=387.2$ at two minutes.
+ The positive factor $r$ must satisfy $r^2=3$, giving $r=sqrt(3)$. At three seconds the model gives $10(sqrt(3))^3=30sqrt(3)$.
+ At round six the total is $15 dot 64=960$. At seven it is $15 dot 128=1920$. The score increases every round, so seven is the first.
+ The combined factor is $1.25 dot 0.75=0.9375$. The result is 6.25 percent below the start. The inverse factor is $1/1.25=0.8$, a 20 percent decrease.
+ At round three B has 120 against A's 90. Every later doubling adds at least 120 points to B while A gains 15. The lead therefore increases at each step.
]

= Feed one answer into another rule

A store lets you use both a ten-dollar coupon and a 20 percent discount. For a 50-dollar item each separate offer would bring the price to 40 dollars. Does the order matter if you use both?

#plate[
  #image("../art/functions-coupon.svg", alt: "Starting at 50 dollars, subtracting 10 then multiplying by 0.80 gives 32. Multiplying first and then subtracting gives 30.", width: 92%)
][The same first result leads to two different final prices because the remaining operations differ.]

Use $C(p)=p-10$ for the coupon and $D(p)=0.80p$ for the discount. For now take starting prices of at least 12.50 dollars, so neither order of operations can give a negative bill.

#worked[Explain the two-dollar gap][
  Coupon first gives $D(C(p))=0.80(p-10)=0.80p-8$. Discount first gives $C(D(p))=0.80p-10$. The second order always saves two dollars more. In the first order the percentage discount also scales down the value of the coupon.
]

== Composition is a sequence of instructions

When the output of $g$ becomes the input of $f$, we call the resulting rule a *composition*. We write
$ (f ∘ g)(x)=f(g(x)). $
Read from the inside out. First apply $g$ to the old input, then apply $f$ to the result. This differs from multiplying the two outputs, $(f g)(x)=f(x)g(x)$.

#plate[
  #table(columns: 3,
    [Operation], [Using $f(x)=x^2$, $g(x)=x+1$], [At $x=2$],
    [Sum], [$x^2+x+1$], [7],
    [Product], [$x^2(x+1)$], [12],
    [$f ∘ g$], [$(x+1)^2$], [9],
    [$g ∘ f$], [$x^2+1$], [5],
  )
][For the sum and product each function receives 2. In either composition the second function receives a new number.]

Sums, differences and products require both functions to be defined at the chosen input. A quotient also requires a nonzero denominator. For composition, the inner rule must accept the original input and the outer rule must accept the intermediate answer.

#worked[Build the domain before simplifying][
  Let $r(x)=sqrt(x)$ and $s(x)=x-5$. Then $(r ∘ s)(x)=sqrt(x-5)$ needs $x>=5$. In the reverse order $(s ∘ r)(x)=sqrt(x)-5$ needs only $x>=0$. A negative final answer is allowed. It is a negative input to the root that causes trouble.
]

#idea[Guard the intermediate value][
  If $(f ∘ g)(x)$ simplifies to a familiar expression, keep all domain restrictions from the original chain. Squaring after taking a root gives $(sqrt(x))^2=x$ on $[0,oo)$. Taking the root after squaring gives $sqrt(x^2)=abs(x)$ on the whole real line.
]

== Check the units at the join

A square projection grows as a shutter opens. Its side length after $t$ seconds is $L(t)=3t+2$ centimeters. The area for a side $s$ centimeters is $A(s)=s^2$ square centimeters. To find area after three seconds, use
$ A(L(3))=A(11)=121. $
The inner result is a length, exactly the input the area rule expects. Substituting a numerical area into the clock input of $L$ would mix square centimeters with seconds.

#block(breakable: false)[
== Group three operations

If each square centimeter needs two units of paint in a scale drawing, set $P(a)=2a$. The complete rule is $P(A(L(t)))$. We can first combine the length and area rules to get $A(L(t))=(3t+2)^2$ and then double the result. Or combine the paint and area rules into $P(A(s))=2s^2$ and then substitute the length. The order of the three actions stays the same. For any three compatible functions,
$ P ∘ (A ∘ L)=(P ∘ A) ∘ L. $
This grouping property is called *associativity*. It follows because both sides apply $L$, then $A$, then $P$ to each input.
]

#practice[
+ An item costs 80 dollars. Apply the coupon and discount in both orders. Check the predicted gap.
+ With $f(x)=2x+1$ and $g(x)=x^2$, find $f(g(-3))$, $g(f(-3))$ and $(f g)(-3)$.
+ Find both compositions of $p(x)=1/x$ and $q(x)=x+2$. Give their domains.
+ Write $H(x)=sqrt(5-2x)$ as the composition of two simpler rules. State its domain.
+ With $u(x)=sqrt(x+4)$ and $v(x)=x-1$, find the domain of $u(x)/v(x)$ and the domain of $u(v(x))$. Why are they different?
+ A drawing is enlarged by a factor of three in every length. Compare tripling the original area with finding the area after tripling a side. Write both rules for a square of side $s$.
][
+ Coupon first gives $0.8(80-10)=56$ dollars. Discount first gives $0.8 dot 80-10=54$ dollars. The gap is two dollars.
+ $g(-3)=9$, so $f(g(-3))=19$. Also $f(-3)=-5$, so $g(f(-3))=25$. The product is $(-5) dot 9=-45$.
+ $p(q(x))=1/(x+2)$ excludes $-2$. The reverse order gives $q(p(x))=1/x+2$ and excludes zero. The excluded input is the one that would send zero to $p$.
+ Take the inner rule $g(x)=5-2x$ and the outer rule $f(y)=sqrt(y)$. The input to $f$ must be nonnegative, so $x<=5/2$.
+ The quotient requires $x>=-4$ and $x!=1$. The composition is $sqrt(x+3)$ and requires $x>=-3$. In the composition the value of $v$ becomes an input, so $v(x)=0$ is allowed.
+ Tripling area gives $3s^2$. Tripling a side first gives $(3s)^2=9s^2$ because both dimensions scale by three. The enlarged drawing uses the second rule.
]

= Can the rule be reversed?

A machine prints the square of the number you enter. The slip says 9. What was the input? The slip alone leaves a choice between 3 and $-3$. Suppose there is a sign above the machine saying that only nonnegative inputs are accepted. Now the answer is unique.

#plate[
  #image("../art/functions-inverse.svg", alt: "The part of the parabola y = x² from (0, 0) to (2, 4) reflects across the diagonal y = x onto the square root graph ending at (4, 2).", width: 64%)
][Swapping the coordinates of every point reflects a graph across $y=x$. The point $(2,4)$ becomes $(4,2)$.]

A function is *one-to-one* or *injective* if different inputs always give different outputs. A function is *onto* or *surjective* if every member of its codomain occurs as an output. A function with both properties is a *bijection*.

== Why both conditions matter

To reverse $f: A -> B$ on all of $B$, take a number $y$ in $B$ and look for the input that produced it. Being onto ensures that some input exists. Being one-to-one ensures that only one exists. These two facts give a function from $B$ back to $A$.

#idea[Inverse function][
  For a bijection $f: A -> B$, its inverse $f^(-1): B -> A$ sends $y$ to the unique $x$ for which $f(x)=y$. In particular,
  $ f^(-1)(f(x))=x, quad f(f^(-1)(y))=y $
  for $x$ in $A$ and $y$ in $B$. The notation $f^(-1)$ denotes reversal. The reciprocal value would be $1/f(x)$.
]

If a function is one-to-one but misses some of its codomain, we can still reverse it on its range. For a numerical graph, each horizontal line must meet it at most once for the function to be one-to-one. A single horizontal line with two intersections gives a counterexample.

#worked[Undo a linear conversion][
  Suppose a sensor sends a depth $d$ in centimeters to the reading $s=4+3d$ for $0<=d<=10$. Each extra centimeter adds three units, so readings increase strictly and never repeat. The possible readings run from 4 through 34. Solve for the depth to get
  $ d=(s-4)/3. $
  On $[4,34]$ this gives exactly one depth in $[0,10]$. Substituting back yields $4+3((s-4)/3)=s$. Reading 25 corresponds to seven centimeters.
]

== Restrict a rule to one side

The function $f(x)=(x-2)^2$ is not one-to-one on the whole line. Inputs 1 and 3 both give 1. On $[2,oo)$, however, $x-2$ is nonnegative and increases with $x$. For a target $y>=0$ the single allowed answer is
$ x=2+sqrt(y). $
If instead we restrict the original inputs to $(-oo,2]$, the inverse is $x=2-sqrt(y)$. Both inverse rules use the same domain $[0,oo)$. The choice of original inputs decides which branch belongs.

#block(breakable: false)[
#worked[Check both directions][
  Take $g(y)=2+sqrt(y)$. For $y>=0$, $f(g(y))=(sqrt(y))^2=y$. For an old input $x>=2$ we get
  $ g(f(x))=2+abs(x-2)=x. $
  The last equality uses the restriction. At $x=1$ without that restriction, the expression would give three.
]
]

#practice[
+ A function sends the three inputs $a,b,c$ to the numbers $2,3,2$ respectively, with target ${2,3,4}$. Which inverse conditions fail? Give a witness for each failure.
+ Let $f(x)=5-2x$ on $RR$ with target $RR$. Find its inverse. Check it at the output $-7$.
+ For $g(x)=x^2+1$ on $[0,3]$, give its range and its inverse on that range.
+ Restrict $h(x)=abs(x+2)$ in two different ways so that each restriction is a bijection onto $[0,oo)$. Give the two inverse formulas.
+ If $(4,-3)$ is on the graph of an invertible $f$, what point belongs to the graph of its inverse? Which point belongs to the graph of $1/f(x)$?
+ Show that $r(x)=1/x$ on the nonzero reals, with the same target, is its own inverse. Give a second example of a function that is its own inverse and explain it geometrically.
][
+ Both $a$ and $c$ give two, so the function fails to be one-to-one. Four has no input, so the function fails to be onto.
+ Solve $y=5-2x$ to get $x=(5-y)/2$. This works uniquely for every real $y$. The inverse sends $-7$ to 6, and $5-2 dot 6=-7$.
+ The square increases from 0 to 9, so the range is $[1,10]$. Solving $y=x^2+1$ with $x>=0$ gives $x=sqrt(y-1)$ for each such $y$.
+ On $[-2,oo)$ the rule is $x+2$ and its inverse is $y-2$. On $(-oo,-2]$ the rule is $-x-2$ and its inverse is $-y-2$. Each output has one input on each chosen branch.
+ The inverse swaps coordinates to give $(-3,4)$. The reciprocal keeps the input and inverts the height, giving $(4,-1/3)$.
+ For nonzero $x$, $r(r(x))=1/(1/x)=x$, so it undoes itself. Another example is $s(x)=6-x$ on $RR$. It reflects the number line about 3. Two reflections return every point to its start.
]

= Where do two rules agree?

A line $g(x)=x+2$ crosses the parabola $f(x)=x^2$. On which inputs is the line at least as high as the curve? Look for equality first. Then consider the intervals between and beyond the crossings.

#plate[
  #image("../art/functions-intersections.svg", alt: "The line y = x + 2 meets the parabola y = x² at (−1, 1) and (2, 4). Shading shows the gap between them from x = −1 to 2.", width: 94%)
][The line forms the upper edge of the shaded region. At either end the line and the curve have equal heights.]

To find the crossings solve $x^2=x+2$. Rearrangement gives
$ x^2-x-2=(x+1)(x-2)=0. $
The inputs are $-1$ and 2. Substitution into either function gives heights 1 and 4. A request for *points* needs both coordinates.

== Replace two heights by one difference

Set $d(x)=f(x)-g(x)$. Where $d$ is negative, the line lies higher. Where $d$ is positive, the parabola lies higher. A sign table for the product lets us prove which description holds without depending on the accuracy of a graph.

#plate[
  #table(columns: 4,
    [Interval], [$x+1$], [$x-2$], [Product],
    [$x < -1$], [negative], [negative], [positive],
    [$-1<x<2$], [positive], [negative], [negative],
    [$x>2$], [positive], [positive], [positive],
  )
][Between the zeros each linear factor keeps its sign, so the sign of their product stays fixed.]

Thus $f(x)<=g(x)$ precisely when $-1<=x<=2$. Include both endpoints since equality was permitted. In a quotient, an excluded input can also separate sign intervals. Keep exclusions out even when the comparison allows equality.

#worked[An intersection without a crossing][
  Compare $x^2$ and $2x-1$. Their difference is $x^2-2x+1=(x-1)^2$. The graphs touch at $(1,1)$, but the square is positive on both sides. The line never rises above the curve. Finding an intersection and assuming a sign change would give a wrong answer.
]

== When there is no easy factorization

Try solving $x^3=1-x$ on $[0,1]$. The difference $d(x)=x^3+x-1$ is negative at zero and positive at one. It is continuous on the interval, so it must take the value zero somewhere in between. This use of continuity is called the *intermediate value theorem*. Each term $x^3$ and $x$ increases strictly there, so their sum can cross zero only once.

Keep an interval with opposite signs at its ends. Test its midpoint. If the value is zero we are done. Otherwise keep the half whose endpoints still have opposite signs. Repeating the operation is called *bisection*.

#plate[
  #table(columns: 3,
    [Midpoint], [Sign of $d$], [New interval],
    [0.5], [negative], [$[0.5,1]$],
    [0.75], [positive], [$[0.5,0.75]$],
    [0.625], [negative], [$[0.625,0.75]$],
    [0.6875], [positive], [$[0.625,0.6875]$],
  )
][Each test halves the length of the interval known to contain the solution.]

#worked[Turn an interval into an accuracy statement][
  After four tests the interval is $1/16$ wide. Its midpoint, 0.65625, is at most $1/32$ from the true root. After ten tests the width would be $1/1024$, giving midpoint error at most $1/2048$. These bounds use the interval length, without assuming the curve is close to a straight line.
]

The sign test relies on continuity. On the two ends of $[-1,1]$, the rule $1/x$ has opposite signs but never equals zero. It breaks at the very point where a first midpoint test would be attempted.

#practice[
+ Solve $x^2>x+2$ using the sign table. Explain why both boundary inputs are excluded.
+ Compare $f(x)=x^2-4$ and $g(x)=x+2$. Find all intersections and the interval where $f$ is below $g$.
+ Solve $(x-1)/(x+2)>=0$ by making a sign table. Distinguish the two special inputs.
+ Continue the bisection table by one test. Record the new interval and a bound on the error of its midpoint.
+ A continuous function is positive at both ends of an interval. Must it stay positive between them? Give examples with zero, one and two distinct roots in $[-2,2]$.
][
+ The product $(x+1)(x-2)$ is positive outside the two zeros. Thus $x < -1$ or $x>2$. Equality at either endpoint fails the strict comparison.
+ Subtract to get $x^2-x-6=(x-3)(x+2)$. The inputs $-2$ and 3 give points $(-2,0)$ and $(3,5)$. The factors have opposite signs on $(-2,3)$, where $f<g$.
+ Below $-2$ both numerator and denominator are negative. Between $-2$ and 1 the signs differ. Above one both are positive. At 1 the quotient is zero, while $-2$ gives division by zero. The solution is $(-oo,-2) union [1,oo)$.
+ At 0.65625 the value of $x^3+x-1$ is negative, approximately $-0.0611$. Keep $[0.65625,0.6875]$. Its width is $1/32$, so its midpoint has error at most $1/64$.
+ No. The functions $x^2+1$, $x^2$ and $x^2-1$ all have positive endpoint values. The first has no real zeros, the second only zero, and the third has zeros at $-1$ and 1.
]

= Use the output as the next input

A fountain tank starts empty. Each cycle removes half of the current water and then adds twelve liters. How much water is present after many cycles? The added amount never changes, but the amount removed depends on the current state.

Write $x_0=0$ for the starting volume and $x_n$ for the volume after $n$ cycles. The update is
$ x_(n+1)=F(x_n), quad F(x)=x/2+12. $
Applying the same rule repeatedly is called *iteration*. It is composition with the same function again and again.

#plate[
  #image("../art/functions-feedback.svg", alt: "A staircase starts at the origin, rises to the update line and moves across to the diagonal repeatedly. The steps shrink toward (24, 24).", width: 68%)
][Move vertically to $y=F(x)$, then horizontally to $y=x$. On the diagonal the new height becomes the next input.]

The first four volumes are 12, 18, 21 and 22.5 liters. The increases get smaller. The drawing suggests that the steps approach the intersection of the two lines.

== A volume that reproduces itself

A *fixed point* of a rule is a value $c$ with $F(c)=c$. At such a volume one update leaves the amount unchanged. Here the tank loses exactly as much as it gains.

#worked[Find the balance and track the error][
  Solve $c=c/2+12$. Subtract half of $c$ to get $c/2=12$, so $c=24$. Now compare the next volume with this balance.
  $ x_(n+1)-24 &= x_n/2+12-24 \
               &= (x_n-24)/2 $
  Each update halves the signed difference from 24. Starting at zero, the difference after $n$ steps is $-24/2^n$. Hence
  $ x_n=24-24/2^n. $
]

This expression explains a subtle feature of the tank. Any finite number of cycles leaves a positive gap below 24, yet the volume eventually lies as close to 24 as we wish. To get within 0.1 liter, require $24/2^n<0.1$. Eight cycles work because $2^8=256>240$. Seven cycles leave a larger gap.

== A fixed point need not attract

Consider $G(x)=2x-10$. Its fixed point is ten, but starting at eleven produces twelve, fourteen, eighteen and twenty-six. Subtracting the fixed point gives $G(x)-10=2(x-10)$. Each step doubles the gap. An intersection alone tells us which starting state would stay fixed.

#idea[The slope decides the fate of a gap][
  For $F(x)=a x+b$ with fixed point $c$, subtract $F(c)=c$ to get $F(x)-c=a(x-c)$. When $x!=c$, each step shrinks the distance to $c$ if $abs(a)<1$ and increases it if $abs(a)>1$. A negative $a$ also moves the point to the opposite side of $c$.
]

#worked[Alternate above and below][
  The rule $H(x)=12-x/2$ has fixed point eight. It sends zero to 12, then six, then nine. The signed differences from eight are $-8$, 4, $-2$ and 1. Every gap has half the previous size and the opposite sign.
]

#worked[Why the gap can become as small as we want][
  Write $r=abs(a)$. For $0<r<1$ the gap after $n$ updates is $r^n$ times the original gap. Write $1/r=1+u$ with $u>0$. In the product of $n$ copies of $1+u$, the constant term is one and choosing $u$ from one copy contributes $n u$ in all. All remaining terms are positive. Thus
  $ 0<r^n=frac(1,(1+u)^n)<=frac(1,1+n u). $
  The right side eventually falls below any chosen positive number. When $r=0$ the very first step reaches $c$.
]

When $a=-1$, a start away from $c$ gives two alternating values equally far from $c$. When $a=1$, the rule adds $b$ on every step. If $b=0$ all points are fixed. Otherwise none are.

#practice[
+ A tank uses the original update but starts with 40 liters. Compute the first three updates and give an expression for $x_n$.
+ Starting from zero, find the first cycle when the original tank is within 0.01 liter of 24. Check the preceding cycle.
+ A different tank keeps three quarters of its water before adding five liters. Find the fixed point and explain why any nonnegative starting volume approaches it.
+ Iterate $F(x)=10-x$ beginning with 2. Find the fixed point. Does this starting value approach it?
+ Two crews disagree about the original cycle order. One adds twelve liters *before* removing half. Write its update and determine what repeated measurements would distinguish the two rules.
][
+ The first volumes are 32, 28 and 26 liters. The initial gap above 24 is 16, and each step halves it. Thus $x_n=24+16/2^n$.
+ We need $2^n>2400$. Since $2^11=2048$ and $2^12=4096$, cycle twelve is first. The gaps are about 0.01172 and 0.00586 liter.
+ The fixed point satisfies $c=0.75c+5$, so $c=20$. Each update multiplies the difference from 20 by 0.75, so the gap tends to zero.
+ We get $2,8,2,8,dots$. Solving $c=10-c$ gives five. The gap stays at three, so the iterates never approach five.
+ The new rule is $(x+12)/2=x/2+6$. From zero the first two volumes are six and nine, compared with twelve and eighteen. The long-run balance solves $c=c/2+6$ and equals twelve liters, half the original balance.
]

= Schedule a fountain display

A theater plans a twelve-minute display. Water enters a clear tank. As the level rises a strip of light turns on, stays lit during the high part of the display and turns off as the tank empties. Your job is to choose a sensor threshold that makes the light match the music.

The controller begins with an empty tank. Let $t$ count minutes from the start and $V(t)$ give liters in the tank. A rehearsal produced this plan.

- During the first three minutes the pump starts slowly, giving $V(t)=2t^2$.
- From minute three through minute seven the pump adds twelve liters per minute.
- From minute seven through minute nine the volume stays constant.
- From minute nine the tank drains at 22 liters per minute until empty.

#plate[
  #image("../art/functions-fountain.svg", alt: "Tank volume in liters versus minutes. A curved segment reaches (3, 18). Straight segments continue to (7, 66), (9, 66) and (12, 0). The dashed threshold marks 42 liters.", width: 96%)
][The rehearsal used a threshold equivalent to 42 liters. Check the times by calculation before setting the controller.]

== Build the volume rule

At minute three the volume is $2 dot 3^2=18$ liters. The next stage adds water for four minutes, reaching $18+12 dot 4=66$ liters. The drain takes $66/22=3$ minutes. These checks place all the joins at the planned times.

#worked[Match each new rate to its starting value][
  $ V(t)=cases(
    2t^2 & quad "if" thick 0<=t<=3,
    18+12(t-3) & quad "if" thick 3<t<=7,
    66 & quad "if" thick 7<t<=9,
    66-22(t-9) & quad "if" thick 9<t<=12,
  ) $
  The expressions on both sides of each join agree at the joining time. For example, substituting seven in the second row gives 66, the level held in the third row. The time differences $t-3$ and $t-9$ measure the duration of their own stages.
]

== Convert volume to a sensor reading

The tank has a constant cross section. Each nine liters raises the depth by one centimeter, so $d(v)=v/9$. The sensor uses the earlier calibration $s(d)=4+3d$. Combining the two gives
$ S(v)=s(d(v))=4+v/3. $
The reading at time $t$ is therefore $S(V(t))$. The light is on whenever the reading is *at least* the chosen threshold $T$. Solving $4+v/3>=T$ gives $v>=3(T-4)$. This converts any proposed reading back into the necessary volume.

#idea[Reverse one stage at a time][
  The horizontal part of the graph makes a single inverse for the whole show impossible. For a volume strictly between 0 and 66 liters, there is one arrival while filling and one while draining. Solve on each relevant interval separately.
]

#worked[A light that starts during the slow fill][
  For $T=7$, the required volume is nine liters. This lies below the first join at 18, so solve $2t^2=9$ during the opening stage. The starting time is $sqrt(9/2)$ minutes. The negative square root lies outside the show. During draining solve $66-22(t-9)=9$ to find the final lit instant $9+57/22$.
]

#pagebreak(weak: true)
== Work from a desired duration

For a volume $18<=q<=66$ liters, solve the two constant-rate rules.
$ t_"first" &= 3+(q-18)/12 \
  t_"last" &= 9+(66-q)/22 $
Raising the threshold delays the first arrival and brings the last one forward. Both changes shorten the lit duration.

At $q=18$ the light stays on from minute three to $9+48/22$, over eight minutes. Lower thresholds give even longer durations.

The designer wants six minutes and fifteen seconds of light. Can a whole-number threshold from 4 through 26 do this? Prepare a timing check.

#practice[
+ Find the volume, depth and sensor reading at minute five. What are the highest and lowest sensor readings during the show?
+ For the rehearsal threshold of 42 liters, find $T$ and both boundary times. Give the lit duration in minutes and seconds, rounding to the nearest second.
+ Derive a simplified expression for the lit duration $D(q)$ when $18<=q<=66$. Use it to find the threshold for the designer's requested six minutes and fifteen seconds. Verify both boundary times directly.
+ If $T=26$, list *all* the times when the light is on. Explain how the flat segment changes the answer.
+ A technician uses the constant filling rate all the way back to time zero. What incorrect starting time does this give for $T=7$? Compare with the worked example and identify the violated condition.
+ The final display has been set to the designer's requested threshold. The drain now removes only 20 liters per minute, starting at minute nine. Assuming the tank can finish draining after the music, by how many seconds will the light stay on too long? How much water is left at minute twelve?
][
+ At minute five the volume is $18+12(5-3)=42$ liters. The depth is $42/9=14/3$ centimeters and the reading is $4+42/3=18$. Volumes from zero to 66 give readings from 4 to 26.
+ At 42 liters the threshold is 18. The first time is $3+24/12=5$. The last is $9+24/22=10+1/11$. Their difference is $5+1/11$ minutes, or five minutes and about five seconds.
+ Subtract to get $D(q)=10.5-(1/22+1/12)q=10.5-frac(17q,132)$. Set $D=6+15/60=6.25$, so $frac(17q,132)=4.25$ and $q=33$. This lies in $[18,66]$ and gives $T=4+33/3=15$. Check $V(4.25)=18+12 dot 1.25=33$ and $V(10.5)=66-22 dot 1.5=33$. Between these times the volume stays at least 33 liters, for exactly 6.25 minutes.
+ Threshold 26 requires 66 liters. The tank holds exactly that volume throughout $[7,9]$ and less at every other time.
+ Using $18+12(t-3)=9$ gives $t=2.25$. The correct value $sqrt(9/2)$ is about 2.12 minutes. The constant-rate formula applies only from minute three onward. Its earlier prediction lies outside that stage.
+ With $q=33$, the last time is now $9+(66-33)/20=10.65$. The extra $0.15$ minute equals nine seconds. At minute twelve $66-3 dot 20=6$ liters remain.
]
