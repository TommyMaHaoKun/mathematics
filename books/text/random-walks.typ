#import "../press.typ": *
#show: course.with("random-walks", 16, 20, [A cart moves left or right at random. Where should it start to reach a charging dock before time runs out?])
#start[You can use conditional probability, compute the mean and variance of a discrete variable, count subsets, sum a geometric series, and follow a limit.][You will count paths, solve exit and return problems, justify stopping arguments, and build a model with a random clock or a fixed deadline.]

= The path carries information

Place a coin at 0 on a number line. Toss another coin eight times. On heads move the marker one unit right. On tails move one unit left. Record the new position after every toss. If your final position is 2, can a friend recover your path?

#plate[
  #image("../art/random-walks-path.svg", width: 100%, alt: "Path A visits 0, 1, 2, 1, 2, 3, 2, 1, 2. Path B visits 0, minus 1, minus 2, minus 1, 0, minus 1, 0, 1, 2.")
][The two paths start together and end together. Path A reaches 3. Path B dips below zero. Read from left to right to recover each step.]

== A rule for a whole sequence

Let $X_j$ be the change at step $j$, either $+1$ or $-1$. The position is
$ S_0=0, quad S_n=X_1+X_2+dots+X_n. $
The $X_j$ are called *increments*. The list of random positions over time is a *stochastic process*. A particular record of positions is a *sample path*.

In our simple random walk, the increments are independent. A right step has probability $p$ and a left step has probability $q=1-p$ at every turn. Unless stated otherwise, $0<p<1$. The walk is *symmetric* or fair when $p=q=1/2$. A different starting position $i$ adds $i$ to every entry.

#worked[Decode a path][
  The positions of A are $0,1,2,1,2,3,2,1,2$. Subtract successive entries to get right, right, left, right, right, left, left, right. That particular record has probability $p^5 q^3$. For a fair walk this is $1/256$.

  Path B also has five right and three left steps. Its probability is the same, even for a biased coin. The time at which a level is first visited can still be quite different.
]

== Three questions about level 2

An endpoint question asks whether $S_8=2$. A hitting question asks whether the path has ever reached 2 by step 8. A *first hitting time* records the earliest visit,
$ T_2=min {n>=0 : S_n=2}. $
Use $T_2=infinity$ if the path never reaches 2. On A the first hit is at step 2. On B it is at step 8. A path that reaches 2 and then falls away may count as a hit without ending there.

The distinction matters for a cart. If it stops on contact with a dock, future hypothetical steps after the hit should have no effect on the docking time.

#idea[Reconstruct the record][
  The positions determine each change by $X_j=S_j-S_(j-1)$. Conversely the starting position and the ordered changes determine every position by addition. Keeping only a final total discards the order.
]

#practice[
+ From 0 take the steps left, right, right, right, left, left. List the positions, the highest position, and the first visit to 2.
+ For the two pictured paths find the first time the paths meet again after step 0. Is either at a new personal maximum then?
+ Can a walk from 0 reach 3 in exactly eight steps? What if it starts at 1? Give a reason that applies to every path.
+ If $p=2/3$, find the probability of the particular six-step path in the first exercise. Compare it with the probability of three right steps followed by three left steps. Which of the two reaches 3?
][
+ The positions are $0,-1,0,1,2,1,0$. The maximum 2 first occurs at step 4.
+ They next meet at step 7 at 1. It is B's new maximum. A already reached 3.
+ Every unit step changes parity. After eight steps the position has the same parity as its start, ruling out 3 from 0. From 1, five right and three left steps add 2 and end at 3.
+ The path has three steps each way, with probability $(2/3)^3(1/3)^3=8/729$. The reordered path has the same product. Only the reordered path visits 3, at step 3.
]

= Counting endpoints

To finish eight steps at 2 from the origin, how many right steps must a walk take? Once you know that number, you can count all successful paths without drawing them.

== Separate the count from the weight

Let $R$ be the number of right steps among $n$. Then $S_n=R-(n-R)=2R-n$. An endpoint $x$ requires
$ R=(n+x)/2. $
If this is an integer from 0 through $n$, choose the $R$ right-step positions in $binom(n,R)$ ways. Here $binom(n,r)=n!/(r!(n-r)!)$ counts subsets of size $r$, with $0! = 1$. Each path has probability $p^R q^(n-R)$.

#plate[
  #image("../art/random-walks-lattice.svg", width: 99%, alt: "Path counts branch up or down by one site. Step four has counts 1, 4, 6, 4, 1 at sites minus 4 through 4 in steps of two.")
][Height gives position. Circles count paths. Either highlighted neighbor can send a path to zero at step 4.]

#worked[Two ways to reach the middle][
  At step 3, three paths end at 1 and three at $-1$. Append a left step to the first group or a right step to the second. Six paths now end at 0. Choosing two right-step positions gives the same $binom(4,2)=6$.

  From 0 to 2 in eight steps requires five rights. The probability is $binom(8,5)p^5 q^3=56 p^5 q^3$. With a fair coin this becomes $56/256=7/32$.
]

== Grow an entire row

Write $u_(n)(x)=P(S_n=x)$. Only a right step from $x-1$ or a left step from $x+1$ reaches $x$. These disjoint routes give a recurrence,
$ u_(n+1)(x)=p u_(n)(x-1)+q u_(n)(x+1). $
Start with $u_0(0)=1$ and zeros everywhere else. Each site sends a fraction $p$ of its mass right and a fraction $q$ left. Because $p+q=1$, every row still sums to 1.

#idea[Forward calculation][
  Fix the start and pass mass to all possible destinations. Build the next row using the old row throughout. Replacing one entry too early can let a path take two steps during a single update.
]

The counting formula and the recurrence agree for our uniform rule. The recurrence is easier to modify when the next step depends on position. At a barrier, for example, we can hold the mass already there.

#practice[
+ Give the distribution of $S_3$ when $p=2/3$. Check the total.
+ In a fair walk find $P(abs(S_6)<=2)$. List the possible endpoints before counting.
+ Find the chance that a fair walk ends where it started after ten steps. Conditional on this event, what is the chance that the first step was right?
+ Compare the probabilities of endpoints $x$ and $-x$ for a biased walk from 0. For possible positive $x$, show their ratio is $(p/q)^x$.
][
+ Counts at $-3,-1,1,3$ are $1,3,3,1$. The weighted probabilities are $1/27,6/27,12/27,8/27$, with numerator sum 27.
+ Even parity leaves $-2,0,2$, requiring two, three, or four rights. Thus $(15+20+15)/64=25/32$.
+ Five rights are needed, giving $binom(10,5)/2^10=252/1024$. With the first step fixed right, choose four of the remaining nine positions for rights. This leaves $binom(9,4)=126$ paths out of 252, so the conditional chance is $1/2$.
+ Reversing all signs pairs the paths to opposite endpoints. A path to $x$ has $R$ rights and $n-R$ lefts. Divide its weight by the reflected weight. The ratio is $(p/q)^(2R-n)=(p/q)^x$. This same factor relates the sums.
]

= Drift and spread

After a hundred fair steps, how far from the start would you expect the walker to be? One answer is zero. Another is ten. To settle the disagreement we need to decide what “how far” means.

#plate[
  #image("../art/random-walks-spread.svg", width: 100%, alt: "Three walks fluctuate across the curves plus and minus the square root of the step number, reaching both positive and negative positions.")
][Three simulated fair walks, each with 100 steps. The two curved guides show one standard deviation on either side of zero. A path can cross them repeatedly.]

== Add independent steps

The mean step is $d=p-q=2p-1$, the *drift*. Because $X_j^2=1$, its variance is $1-d^2=4p q$. Linearity of expectation gives $E(S_n)=n d$ for a walk from 0.

To compute the variance, subtract $d$ from each step and square their sum. Every cross product of two different centered steps has mean zero by independence. Only the $n$ squares remain. Hence
$ "Var"(S_n)=4n p q, quad "sd"(S_n)=2sqrt(n p q). $

#worked[What the numbers zero and ten measure][
  At $p=1/2$ the mean signed position is zero because equally likely mirror paths cancel. The mean square position is $E(S_n^2)=n$, giving a *root mean square distance* of $sqrt(n)$. With $n=100$ it is ten.

  The mean absolute distance is a third quantity. After two fair steps the endpoints $-2,0,2$ have masses $1/4,1/2,1/4$. The mean absolute distance is 1, while the root mean square distance is $sqrt(2)$.
]

== Why positions remember each other

Even with independent steps, the positions $S_4$ and $S_7$ share four increments. For a fair walk write $S_7=S_4+D$ where $D$ is the independent sum of the next three steps. The average product is
$ E(S_4 S_7)=E(S_4^2)+E(S_4)E(D)=4. $
If the positions were independent, their average product would equal the product of their means, zero. Learning a current position says a great deal about nearby positions even when it says nothing about the sign of the next step.

#idea[Change the scale][
  In a fair walk, quadrupling the number of steps doubles the standard deviation. With nonzero drift, the mean moves in proportion to time while the standard deviation grows like its square root.
]

#practice[
+ For $p=0.6$, find the mean, variance, and standard deviation after 100 steps. Repeat for 400 steps.
+ A fair step has length 3 centimeters. How many steps give a root mean square distance of 60 centimeters?
+ For a fair walk and $0<=m<=n$, prove $E(S_m S_n)=m$. Compute $E((S_n-S_m)^2)$.
+ A walker makes a fresh fair choice every two steps and repeats that choice once. Each individual step is fair. Find the variance of the position after 100 steps and explain why it differs from 100.
][
+ The drift is 0.2 and the step variance is $4(0.6)(0.4)=0.96$. After 100 steps the mean is 20, variance 96, and standard deviation $sqrt(96) approx 9.80$. After 400 they are 80, 384, and $sqrt(384) approx 19.60$.
+ The distance scale is $3 sqrt(n)$ centimeters. Solving $3 sqrt(n)=60$ gives $n=20^2=400$.
+ Write $S_n=S_m+D$ using the $n-m$ fresh steps. The product term $E(S_m D)$ is zero, leaving $E(S_m^2)=m$. The difference is $D$ itself, with mean zero and variance $n-m$, so its second moment is $n-m$.
+ Group the steps into 50 independent blocks, each worth $+2$ or $-2$ with equal chances. Every block has variance 4, so the total variance is 200. Within each block the two steps have identical signs, giving a positive cross term.
]

= Remember just enough

A cart travels along three stops A, B, C. At B it chooses a neighbor by a fresh fair toss. At either end it has one neighbor and must return to B. If you see the cart at B, would a film of its previous ten moves improve your prediction of the next one?

#plate[
  #image("../art/random-walks-chain.svg", width: 94%, alt: "Both A and C send all probability to B. B sends half to A and half to C.")
][Read the outgoing arrows at the current stop. At B the two outgoing probabilities add to 1. At A and C the next stop is certain.]

== A Markov chain

A *state* describes the information we keep at the current time. A process is a *Markov chain* when the conditional distribution of the next state, given the entire history, depends only on the present state. Here the stop alone is enough. We also use the same rule at every time.

Write $P_(i j)$ for the probability of stepping from $i$ to $j$. Arrange these in a *transition matrix*, with current states down the left and destinations along the top.

#plate[
  #table(columns: 4,
    [From], [A], [B], [C],
    [A], [0], [1], [0],
    [B], [$1/2$], [0], [$1/2$],
    [C], [0], [1], [0])
][Each row is a probability distribution. Column sums need not equal 1. Both end stops send all their mass to B.]

#worked[Follow a population of possible carts][
  Suppose the present probabilities at A, B, C are $0.2,0.6,0.2$. The next A mass is half of B's, or 0.3. Both ends feed B, giving 0.4. The remaining 0.3 goes to C. After another step the original distribution returns.

]

In general, if $v_i$ is the current mass at $i$, the next mass at $j$ is $sum_i v_i P_(i j)$. Every route has a source mass and a transition probability. Multiply along a route and add over sources.

== A state can be too small

Now imagine a longer rail. At an interior stop the cart repeats its last direction with chance $3/4$ and reverses with chance $1/4$. Two paths can reach the same position from opposite directions. At that position their chances of moving right are $3/4$ and $1/4$. Keeping only position loses information.

Enlarge the state to the pair (position, last direction). With a rule for the first step and for the ends, the enlarged process is Markov. Its transition probabilities know enough to predict the next pair.

#idea[Memory of a position][
  The Markov property permits strong dependence between successive positions. It says that once the present state is known, earlier details add no further predictive information about the next state.
]

#practice[
+ Starting from A in the three-stop walk, find the distribution after one, two, and three moves.
+ Starting at B, find the chance of being at C after 101 moves. What happens after 100?
+ Find a probability vector that stays unchanged for one step. Explain why this does not force the distribution from A to settle down.
+ On the longer rail, compare the histories $0,1,2$ and $0,1,0,1,2$. Do they demonstrate the need for direction? Supply two equally long histories that do. Assume the positions used are interior.
][
+ After one move the cart is at B. After two it is at A or C with probabilities $1/2,1/2$. Both routes return to B on the third move.
+ Every even time puts the cart at B. A fresh toss sends half the probability to C at every odd time. The answers are $1/2$ at 101 and zero at 100.
+ Try $(1/4,1/2,1/4)$. Half of the middle mass goes to each end, and the two ends feed the middle with $1/2$ in total. This distribution is stationary. A start at A alternates between the middle and the ends forever.
+ Both histories arrive at 2 from the left, so their next right chances agree. Instead take $0,1,2,1$ and $0,1,0,1$. They start in the same direction and end at the same time and position with opposite last steps. The next right chances are $1/4$ and $3/4$.
]

= Which end comes first?

The cart starts at an integer $i$ between 0 and $N$. At each interior site it moves right with probability $p$ or left with probability $q=1-p$, using independent choices. It stops at the first endpoint it reaches. Endpoint $N$ is a charging dock. What is the chance of reaching it before 0?

== Work backward from the goal

Let $T$ be the first hit of either end. From $i$, write $h_i=P_(i)(S_T=N)$. The subscript on $P$ indicates the starting site. A start at 0 has already failed and a start at $N$ has already succeeded. Thus $h_0=0$ and $h_N=1$.

From any interior site, condition on the first move. Once that move is made, the remaining walk starts afresh at its new position.
$ h_i=p h_(i+1)+q h_(i-1), quad 1<=i<=N-1. $
The unknown at each site equals a weighted average of its neighbors. Such a function is called *harmonic* in the interior.

#plate[
  #image("../art/random-walks-chance.svg", width: 100%, alt: "The fair line joins zero and one. Right probability two thirds raises every interior point. One third lowers every interior point.")
][Docking probabilities for $N=5$. The diagonal is the fair walk. A rightward bias lifts the interior points. A leftward bias lowers them.]

== Solve for the gaps

Rearrange the equation using $p+q=1$ to get
$ p(h_(i+1)-h_i)=q(h_i-h_(i-1)). $
Successive gaps form a geometric sequence with ratio $r=q/p$. Their sum from 0 to $N$ is exactly 1, fixing the first gap and therefore every value.

#worked[The exit formula][
  For $p=q$, all $N$ gaps equal $1/N$, so $h_i=i/N$. Otherwise sum the first $i$ gaps and divide by the sum of all $N$.
  $ h_i=(1+r+dots+r^(i-1))/(1+r+dots+r^(N-1))=(1-r^i)/(1-r^N). $
  With $N=5$, $i=2$, and $p=2/3$, the ratio is $1/2$. The answer is $(1-1/4)/(1-1/32)=24/31$, about 0.774. Under a fair rule it would be $2/5$.
]

== Why does the game end?

Imagine preparing all future steps even if we later stop early. A block of $N$ consecutive right steps forces exit from anywhere inside. Each disjoint block has chance $p^N$ to do this independently of earlier blocks. Surviving $k$ whole blocks has probability at most
$ P_(i)(T>k N)<=(1-p^N)^k. $
This tends to zero. The walk exits with probability 1. The same comparison bounds its mean duration by $N/p^N$, since the number of blocks through the first all-right block is geometric with mean $1/p^N$.

#practice[
+ A fair walk starts at 3 with boundaries 0 and 8. Find the chance of hitting each end first.
+ Shift the boundaries to $-4$ and 6 and start at 0. For a fair walk, which end is more likely and by how much?
+ With $N=5$ and $p=1/3$, find $h_2$. Why would $1-h_2$ for the rightward bias at the same start give the wrong answer?
+ Check that the two endpoints and the averaging equation force a unique answer without using geometric sums. Consider the largest difference between two proposed solutions.
][
+ The upper chance is $3/8$. Exit is certain, so the lower chance is $1-3/8=5/8$.
+ Add 4 to every position. The new start is 4 in a length-10 interval. The upper chance is $4/10$ and the lower is $6/10$. The lower end leads by $2/10=0.2$.
+ Here $r=2$, so $h_2=(1-4)/(1-32)=3/31$. Reflecting the rail changes both the bias and the start, mapping 2 to 3. The complementary rightward probability must use start 3.
+ Subtract two solutions. Their difference is zero at both ends and harmonic inside. A positive maximum inside forces both neighbors to attain it because both weights are positive. Repeating reaches a boundary, a contradiction. Apply the same reasoning with solutions exchanged to exclude a negative minimum.
]

= The time to leave

A fair cart on a rail from 0 to 8 starts at 4. Four steps would take it straight to an end. Would eight steps be a generous allowance? To find the *average* duration, count the time spent on each detour as well.

== Every interior start pays for a step

Use $m_i=E_(i)(T)$ for the mean number of steps until exit. The block argument gives a finite upper bound. At the ends $m_0=m_N=0$. From inside, spend one step and restart from the new position.
$ m_i=1+p m_(i+1)+q m_(i-1). $
Notice the added 1. The probability equation charged no time for making a move.

#worked[Curvature of the mean][
  For $p=q=1/2$, move the terms to obtain
  $ m_(i+1)-2m_i+m_(i-1)=-2. $
  This says the successive gaps decrease by 2. The function $-i^2$ has exactly this second difference, and any straight line has second difference zero. Try $m_i=-i^2+A i+B$. The left boundary gives $B=0$, the right gives $A=N$. Hence
  $ m_i=i(N-i). $
  Any two answers differ by a harmonic function vanishing at both boundaries, so this solution is unique.
]

#plate[
  #image("../art/random-walks-duration.svg", width: 98%, alt: "From starting sites 0 through 8 the expected times are 0, 7, 12, 15, 16, 15, 12, 7, 0.")
][For a fair walk between 0 and 8, the longest mean duration is 16 steps. Only the points at integer starts are physical states.]

== A biased rail

When $d=p-q$ is nonzero, the exit location itself helps measure time. We already know the chance $h_i$ of ending at $N$. Try
$ m_i=(N h_i-i)/d. $
The boundary values are both zero. To check the interior, the weighted average of the neighboring $h$ values is $h_i$, while the weighted average of their positions is $i+d$. Thus
$ p m_(i+1)+q m_(i-1)=(N h_i-i-d)/d=m_i-1. $
The formula satisfies the equation and is unique by the same subtraction argument.

#worked[Time and direction][
  On a length-5 rail with $p=2/3$, start 2 gives $h_2=24/31$ and $d=1/3$. Therefore $m_2=3(120/31-2)=174/31$, about 5.61 steps. A fair walk there takes 6 in expectation.

  A mean is useful for scheduling many runs. A strict deadline needs the distribution of $T$. A finite mean still allows rare runs with many reversals.
]

#practice[
+ For a fair walk between 0 and 10, compare starts 1, 5, and 9. Explain the symmetry.
+ Double the length of a fair rail and the starting position. How do the chance of reaching the upper end and the expected duration change?
+ On a length-5 rail with $p=1/3$ and start 2, compute $m_2$. Explain why the signs in the formula make sense.
+ Starting at 4 on the fair length-8 rail, find the chance of leaving within four steps. Can the walk leave on step five? Give an example of a six-step exit.
][
+ The means are $1(9)=9$, $5(5)=25$, and $9(1)=9$. Reflection swaps the ends and the outer two starts, preserving every path weight.
+ The chance $(2i)/(2N)=i/N$ stays fixed. The time becomes $(2i)(2N-2i)=4i(N-i)$, four times as long.
+ The upper chance is $3/31$, so $m_2=(15/31-2)/(-1/3)=141/31$, about 4.55. The expected displacement is negative because the lower end is favored. Dividing by the negative drift gives a positive time.
+ Only four successive steps in one direction reach a boundary that soon, giving $2/16=1/8$. Both boundaries are even, so an odd exit time is impossible. The sequence right, left, right, right, right, right first hits 8 on move six.
]

= Can stopping improve a fair walk?

A walker starts at zero and takes independent fair unit steps. You may freeze the score whenever you wish, but you must decide before seeing the next step. Could a clever rule produce a positive average score by a fixed deadline?

#plate[
  #image("../art/random-walks-stop.svg", width: 100%, alt: "A walk first reaches 2 at step four. Its stopped version stays horizontal at 2 while the original path continues.")
][This rule freezes the walk at its first visit to 2. The dashed continuation shows what would have happened without stopping. Both records agree through step 4.]

== A fair forecast

A *martingale* $M_n$ is a process with finite absolute means whose current value is known from the history, with
$ E(M_(n+1) | "history through " n)=M_n. $
Here a history consists of the steps seen so far. For a fair walk $S_n$, the next step has conditional mean zero, so the current position is a martingale. For a biased walk with drift $d$, subtract the accumulated drift to get the martingale $S_n-n d$.

#worked[A second fair forecast][
  For a fair walk, square the next position,
  $ S_(n+1)^2=S_n^2+2 S_n X_(n+1)+1. $
  Given the history, $S_n$ is fixed and the next sign averages to zero. The conditional mean of the new square is $S_n^2+1$. Subtract the time index to obtain another martingale, $M_n=S_n^2-n$.
]

== What can be known in time?

A *stopping time* $T$ lets you tell by time $n$ whether you have stopped by then. A first visit to 2 qualifies. The last visit to 2 before a future deadline generally fails, since you would have to know what happens next.

Suppose $T<=b$ for a fixed integer $b$. Let $I_j$ be the indicator that step $j$ will be taken, meaning $T>=j$. By the end of step $j-1$ this decision is known. On every path,
$ M_T=M_0+sum_(j=1)^b I_j (M_j-M_(j-1)). $
Average each summand over the next step given the history through $j-1$. The indicator is fixed and the martingale difference has mean zero. Averaging again over histories leaves zero. This proves the *bounded stopping rule* $E(M_T)=E(M_0)$.

#worked[Remove a deadline carefully][
  Let $T$ be exit from $[0,N]$ by hitting either end, starting at $i$ with fair steps. Stop first at $T_n=min(T,n)$. The bounded rule gives $E(S_(T_n))=i$ and $E(S_(T_n)^2)=i^2+E(T_n)$.

  As $n$ grows the stopped square differs from the final square on at most the event $T>n$, by at most $N^2$. The mean difference tends to zero. The same holds for position. Also $E(T_n)$ rises to $E(T)$ by adding the first $n$ survival probabilities. Thus $N h_i=i$ and $E(T)=N^2 h_i-i^2=i(N-i)$.
]

#practice[
+ From 0 stop a fair walk on its first visit to 1 or at step 2. List the stopped positions and their probabilities. Check both martingale identities.
+ A rule freezes at the highest value attained in the first ten moves, using its first occurrence. Is this a stopping time? Exhibit an ambiguous history.
+ A biased walk with $p=0.6$ stops at a bounded stopping time with $E(T)=7$. Find its expected displacement.
+ Why does the proof for a finite rail need another argument when the only boundary is $+1$? Identify the estimate that breaks.
][
+ A first right stops at 1 with chance $1/2$. Left-right ends at 0 and left-left at $-2$, each with chance $1/4$. The mean is zero. The mean square is $1/2+4/4=1.5$, equal to the mean time $1/2+2/2=1.5$.
+ A first right followed by nine lefts makes time 1 the first maximum. A first right followed by another right rules it out. At time 1 we see the same history in both cases, so the rule requires future information.
+ The drift is $0.6-0.4=0.2$. Apply bounded stopping to $S_n-0.2n$. The expected position change is $0.2 E(T)=1.4$.
+ On the finite rail the square is bounded by $N^2$ even on paths still running. With only an upper boundary the walk can go arbitrarily far left. A small probability of still running may be multiplied by a large size, so the old bound is lost.
]

= Reflect a path at its first hit

An inspector sees only the position at time 8. A fair walk that ends at 2 may already have visited 3. How many hidden crossings are there? A reflection turns those paths into paths that can be counted by endpoint alone.

== Pair paths without changing their weights

Start at 0. Let $a$ be a positive integer. Keep a path unchanged until the first visit to $a$. Then reverse every later step. In a time-position plot the remaining part reflects across the horizontal line at $a$.

#plate[
  #image("../art/random-walks-reflection.svg", width: 100%, alt: "Two paths agree to their first hit of 3 at step five. Their remaining steps are mirror images, ending at 4 and 2.")
][A path ending at 2 after visiting 3 is paired with one ending at 4. Reflecting the new path at its first visit to 3 restores the original.]

A path ending below $a$ at $x$ after a hit now ends at $2a-x>a$. Conversely every path ending above $a$ must have visited $a$ because the steps have size one. Reflecting it gives a path ending below $a$ after a hit. For a fair walk every length-$n$ path has the same probability $2^(-n)$.

#idea[Reflection principle][
  A hit by time $n$ can finish at or above $a$, or finish below after touching $a$. The second group has the same total probability as paths finishing strictly above $a$. Hence
  $ P(T_a<=n)=P(S_n>=a)+P(S_n>a). $
  Paths ending exactly at $a$ appear only once.
]

#worked[Reach level 3 by step 8][
  All endpoints are even. Finishing at least at 3 means ending at 4, 6, or 8, with 6, 7, or 8 right steps. The count is $28+8+1=37$. Finishing strictly above 3 gives the same count. The probability of a hit is $74/256=37/128$.
]

== A first hit at an exact step

To hit $a$ for the first time on step $n$, arrive at $a-1$ on step $n-1$ without a previous hit, then step up. Write $r=(n+a)/2$ for the required number of right steps. Of the $binom(n-1,r-1)$ prefixes ending at $a-1$, those already touching $a$ correspond by reflection to prefixes ending at $a+1$. There are $binom(n-1,r)$ of these.

The difference equals $(a/n)binom(n,r)$ because the two terms are $(r/n)binom(n,r)$ and $((n-r)/n)binom(n,r)$. Interpret an impossible choice as zero. All full paths ending at $a$ share the same probability even under a bias, so for $n>=1$,
$ P(T_a=n)=a/n P(S_n=a). $
Both sides vanish when the endpoint is impossible.

#practice[
+ For a fair walk find $P(T_2<=4)$. What mistake would doubling $P(S_4>=2)$ make?
+ Among eight-step paths that end at 2, what fraction ever visited 3?
+ Find the probability of a first hit of 3 at time 5 when the right chance is $2/3$.
+ Explain why the unweighted reflection formula for a hit by a deadline can fail under bias. Use $a=1$ and $n=2$.
+ Return to the fair rail with endpoints 0, 8 and starting site 4. What fraction of paths leave within eight steps? Can an unrestricted path visit both ends that soon?
][
+ At least 2 has 5 paths and strictly above 2 has 1. The chance is $6/16=3/8$. Doubling the first count would count the four paths ending at 2 twice.
+ Reflect after the first hit of 3. The qualifying paths correspond to endpoints 4, requiring six rights in eight steps. There are 28 among the 56 paths to 2, giving $1/2$.
+ Ending at 3 requires four rights. Multiply $5(2/3)^4(1/3)$ by $3/5$ to obtain $16/81$. Reflection counted paths before the common endpoint weight was applied.
+ A hit by step 2 occurs just when step 1 goes right, with chance $p$. The unweighted formula would give $2p^2$. The paired paths right-left and right-right have probabilities $p q$ and $p^2$, unequal for a biased walk.
+ Shift the start to zero. Hitting 4 by step 8 has probability $(37+9)/256$ because 37 paths end at or above 4 and 9 strictly above 4. The same holds for $-4$. Visiting both would need at least $4+8=12$ steps, so add the two probabilities. Only $92/256=23/64$ exit that soon.
]

= Certain to return, slow to return

A fair walker leaves 0. If we watch indefinitely, will it ever come back? And how many steps should we expect to wait? These questions have strikingly different answers.

== Put a temporary boundary far away

After a first move to 1, add an upper barrier at $N>1$. The chance of hitting 0 before $N$ is $1-1/N$. Any path returning before that barrier certainly returns on the unbounded line. So the unrestricted return probability is at least $1-1/N$ for *every* $N$.

#plate[
  #image("../art/random-walks-return.svg", width: 95%, alt: "From 1, the chance of reaching 0 first is two thirds for a barrier at 3, five sixths at 6, and nine tenths at 10.")
][Start at the dark point 1. The green target is 0. Pushing the temporary barrier farther right enlarges the collection of paths that reach 0 first.]

Let $N$ increase. A probability at least as large as all these bounds must be 1. Reflection gives the same answer after a first move to $-1$. Thus a fair walk returns with probability 1. We call the starting state *recurrent*.

#worked[The mean tells a different story][
  Starting from 1, the time to hit 0 is at least the time to hit either 0 or $N$. The mean of the latter is $1(N-1)=N-1$. So the mean time to 0 is at least $N-1$ for every $N$ and must be infinite.

  Starting at 0, add the first step and use symmetry. The mean first return time is also infinite. Every finite deadline excludes some paths, and the contribution of long excursions never settles to a finite total.
]

#pagebreak()
== Start again at a return

After a return, future increments have the same independent law as at the start. To justify this, split according to the exact return time $k$. The event of first return at $k$ uses only the first $k$ steps. The later steps are independent of that history. Summing over the possible $k$ gives a fresh start whenever the return occurs.

The fair walk therefore completes each finite number of returns with probability 1. The event of only finitely many returns is a countable union of events of probability zero, so it has probability zero.

== A push to the right

Take $p>q$ and $r=q/p<1$. From 1 the chance of returning to 0 before reaching $N$ is
$ 1-(1-r)/(1-r^N) -> r. $
These events increase to the event of ever hitting 0. Any finite returning path has a finite maximum and therefore fits under some barrier. From $-1$, reflecting the walk gives a ratio greater than 1, and the chance of reaching 0 tends to 1.

Including the first step, the chance of a return from 0 is $p r+q=2q<1$. Such a state is *transient*. By symmetry the general return probability is $2min(p,q)$.

#practice[
+ In a fair walk starting at 1, how far out must an integer barrier be placed to make the chance of returning to 0 before it at least 99%?
+ With $p=0.7$, find the chance of a return from 0. Find the chance of at least three returns.
+ For return probability $f<1$, find the expected total number of visits to 0, counting time zero. Use a sum of reach probabilities.
+ A fair walk from 0 stops on its first visit to 1. Explain why it reaches 1 with probability 1 yet has expected final position 1 instead of 0. Which assumption of the bounded stopping rule fails?
][
+ Require $1-1/N>=0.99$. This says $N>=100$, with equality sufficient.
+ Here $f=2(0.3)=0.6$. Each return restarts the walk. At least three returns have chance $f^3=0.216$.
+ Visit one is certain. The next has chance $f$, the next $f^2$, and so on. Adding the probabilities gives $1+f+f^2+dots=1/(1-f)$. This counts the initial visit once.
+ Reflect and shift the walk to start at 1 with target 0. The fair hitting result gives probability 1 and infinite mean duration. The stopped position is exactly 1. There is no fixed deadline, and paths still running at a late time can be very far left. Bounded stopping does not apply.
]

= A walk on a network

Four platforms are connected by footbridges. At each platform, choose uniformly among its neighbors and move across the chosen bridge. Over many moves, should the expected share of visits be a quarter for each platform?

#plate[
  #image("../art/random-walks-platforms.svg", width: 98%, alt: "A, B and C form a triangle. D has one edge, to C. Stationary weights in eighths are 2, 2, 3 and 1.")
][Four bridges give eight directed crossings. The labels show the share of crossings ending at each platform if all eight directions are equally likely.]

== Find a distribution that stays put

Use a finite connected undirected graph with $m>0$ edges, no loops and no repeated edges. The *degree* $d(v)$ counts neighbors. Here the degrees are 2, 2, 3 and 1. Each edge contributes two to the total.

Imagine choosing a directed edge uniformly. Its starting vertex is $v$ with probability $d(v)/(2m)$. Given this starting vertex, the chosen edge leads uniformly to one of its neighbors. This is exactly a step of our walk. The endpoint has the same distribution because every vertex has as many incoming directions as outgoing directions.

#idea[Stationary weights][
  The distribution $pi(v)=d(v)/(2m)$ is *stationary*. Starting with these probabilities gives the same probabilities after every move. Indeed the flow from $u$ to a neighbor $v$ is
  $ pi(u) dot 1/(d(u))=1/(2m), $
  the same as the flow back. This pairwise equality is called *detailed balance*.
]

The three-stop rail showed how a stationary distribution can coexist with oscillation from a particular start. On a network split into two groups with every edge crossing between groups, every step switches sides. A stationary calculation alone leaves that timing information out.

== What if the walk starts at A?

Let $a,b,c,d$ be the expected fractions of visits at the four platforms over times 0 through $n-1$. For example, by adding indicators we get $c$ by averaging the probabilities of being at C at these $n$ times. Those probabilities can vary with the time and starting platform.

Now shift the observation times to 1 through $n$. Only the first observation leaves and the last enters. For any one platform the fraction changes by at most $1/n$, so its expectation changes by at most $1/n$ too.

Every visit to A comes from B with transition probability $1/2$ or C with transition probability $1/3$. Averaging across the $n$ moves, the shifted expected share of A is exactly $b/2+c/3$. Compare it with the old share and do the same for B and D,
$ a=b/2+c/3+u, quad b=a/2+c/3+v, quad d=c/3+w, $
where $abs(u),abs(v),abs(w)$ are each at most $1/n$. Subtract the first two equations and then add them to find
$ a-b=2/3(u-v), quad a+b=(4c)/3+2u+2v. $
Substitute into $1=a+b+c+d$ to get
$ 1=(8c)/3+2u+2v+w. $
The last three terms together have absolute value at most $5/n$. Thus $c$ approaches $3/8$, $d$ approaches $1/8$, and $a,b$ both approach $1/4$. The argument works from any start. We have proved a limit for the *expected share* over a long record. A particular record still fluctuates.

#pagebreak()
== How long until D?

Write $t_v$ for the mean time to first reach D from $v$. In a finite connected network a path to D exists from every vertex. Pick one such path per start. Their maximum length is finite and their minimum path probability is positive. The same block bound used on the rail makes the mean finite.

#worked[Exploit the symmetry][
  We have $t_D=0$. A and B play interchangeable roles. Write $a=t_A=t_B$ and $c=t_C$. From A we go to B or C. From C we go to A, B, or D. Thus
  $ a=1+(a+c)/2, quad c=1+(2a)/3. $
  The first equation gives $a=c+2$. Substitute into the second to find $c=7$ and $a=9$. A first return to D from D takes one step to C and then seven more in expectation, giving 8.
]

#practice[
+ Starting from A, find the probability of being at D after exactly two steps. Find the probability of being back at A then.
+ A star graph has one center and five leaves. Find the stationary weights. Starting at the center, does the probability of being at the center approach its stationary weight?
+ Find the mean time to reach A from D on the pictured network. Compare with the mean time from A to D.
+ Modify the rule to stay put with probability $1/2$ and otherwise make an ordinary move. Show that the old stationary distribution still works. What changes in the star graph after one step from the center?
+ Bound the difference between the expected share of C in the first 100 observations and $3/8$. Does your bound also apply to every individual record?
][
+ Only A–C–D reaches D in two moves, with probability $(1/2)(1/3)=1/6$. Returning to A can go through B or C, giving $(1/2)(1/2)+(1/2)(1/3)=5/12$.
+ The degrees sum to 10. The center gets $5/10=1/2$ and each leaf $1/10$. From the center the center probability alternates between 1 and 0, so it does not approach $1/2$.
+ Set the target A to zero. Write $b,c,d$ for the other means. Then $b=1+c/2$, $d=1+c$, and $c=1+(b+d)/3$. Substituting gives $c=10/3$ and $d=13/3$. This is less than 9. Reversing a trip can change its expected duration.
+ Starting with stationary weights, the stay branch preserves them and the ordinary branch also preserves them. Their half-and-half mixture does too. From the star center we now get $1/2$ at the center and $1/10$ at each leaf in one step. That is already stationary.
+ From $abs(1-(8c)/3)<=5/100$ multiply by $3/8$ to obtain $abs(c-3/8)<=15/800=0.01875$. The estimate concerns the expectation. A path alternating between A and B throughout the record is possible and has no visits to C.
]

= A clock that jumps

The cart moves only when a signal arrives. A minute may pass with no signal, or several signals may arrive close together. The number of moves by a deadline has become random. Separate the signal clock from the directions.

== A Poisson clock

Let $N(t)$ be the number of signals by time $t$, starting at zero. A *Poisson process* with rate $lambda>0$ has independent counts on disjoint intervals. The count in any interval of length $t>0$ has probabilities
$ P(N(t)=k)=e^(-lambda t)(lambda t)^k/(k!), quad k=0,1,2,dots $
with mean and variance $lambda t$. The zero probability gives the chance that the first signal takes longer than $t$. It is $e^(-lambda t)$, the survival function of an exponential waiting time.

#plate[
  #image("../art/random-walks-clock.svg", width: 100%, alt: "Six unit jumps over a ten-minute window. Each horizontal segment shows a constant position between signals.")
][An illustrative path. The short ticks mark six signals. The position is constant between signals, and the filled point gives the position just after a move.]

Choose independent fair unit steps, independent of the entire clock. Define $Y(t)=S_(N(t))$. This *continuous-time random walk* changes only at signal times. If we know the count is $k$, the position has the ordinary $k$-step law. Thus a position distribution is a mixture of endpoint distributions.

#pagebreak()
#worked[Distance after ten minutes][
  Conditional on $N(t)=k$, the mean is zero and the mean square is $k$. Average over the clock to get
  $ E(Y(t))=0, quad E(Y(t)^2)=E(N(t))=lambda t. $
  At three signals per minute, after ten minutes the root mean square distance is $sqrt(30)$ sites, about 5.48. This calculation uses every possible count with its probability.
]

== Biased jumps and an extra source of variation

Give each step mean $d=p-q$ and variance $1-d^2$. At count $k$ the position has mean $k d$ and mean square $k(1-d^2)+k^2 d^2$. Averaging the mean gives $lambda t d$. For the variance, average the mean square and subtract the square of that overall mean.
$ "Var"(Y(t)) = (1-d^2) E(N(t)) + d^2 "Var"(N(t))
  = lambda t. $
Even if every step went right, the random count would still produce variance $lambda t$. With a fixed number of all-right steps there would be no variance at all.

#practice[
+ At three signals per minute find the chance of no movement at all during the first 20 seconds. Could the cart be at its start after 20 seconds despite moving?
+ Suppose $p=3/4$ and $lambda=2$ per second. Find the mean and variance of the displacement after eight seconds.
+ For the fair walk compute the probability of exactly two signals and a final return to zero by time $t$. Express it in terms of $lambda t$.
+ From 0 a unit-step walk ends at an even site exactly when it takes an even number of steps. Show that the Poisson clock gives even-site probability $(1+e^(-2lambda t))/2$. Use the series $e^x=sum_(k=0)^infinity x^k/(k!)$.
][
+ Twenty seconds is $1/3$ minute. No signal has probability $e^(-1) approx 0.368$. Two signals with opposite steps would also leave the cart at its start, despite movement.
+ The drift is $1/2$ per signal and the mean count is 16, giving mean 8. The variance is 16, with 12 from the directions and 4 from variation in the count.
+ The two-signal mass is $e^(-lambda t)(lambda t)^2/2$. Opposite signs have conditional probability $1/2$. Multiply to get $e^(-lambda t)(lambda t)^2/4$.
+ Write $a=lambda t$. Add the series for $e^a$ and $e^(-a)$ to cancel odd powers, then divide by two. Multiplying by $e^(-a)$ gives the even Poisson mass $(1+e^(-2a))/2$. This approaches $1/2$ as time grows.
]

= Shrink the step, speed up the clock

Film a fair walk for one second. Now halve every step length. If you want the same root mean square displacement at the end of the second, should the new film contain twice as many steps or four times as many?

== Keep variance per second fixed

Let the step length be $h$ and the time between steps $tau$. Over time $t$ we make $floor(t/tau)$ moves. The physical displacement is $h S_(floor(t/tau))$, with variance $h^2 floor(t/tau)$. For a nonzero finite limiting variance, set $tau=h^2$. Halving $h$ now requires four times as many steps.

Take $h=1/sqrt(n)$ and $tau=1/n$ in chosen distance and time units. At time 1 the displacement is $S_n/sqrt(n)$. Its mean is zero and variance one for every $n$.

#plate[
  #image("../art/random-walks-diffusion.svg", width: 100%, alt: "The heights of the rescaled probability bars follow the bell curve, with the tallest bar centered at zero.")
][For 100 steps, reachable positions are 0.2 units apart. Each bar has width 0.2 and area equal to its exact probability. The curve is the standard normal density.]

== A normal endpoint

We use the central limit theorem. A sum of $n$ independent, identically distributed, mean-zero, variance-one steps, divided by $sqrt(n)$, approaches the standard normal distribution. That means the probability of any fixed interval approaches the area under the density $e^(-x^2/2)/sqrt(2pi)$ over the interval.

#pagebreak()
#worked[At a different time][
  At fixed $t>0$ put $m=floor(n t)$. Write the displacement as
  $ S_m/sqrt(n)=sqrt(m/n) dot S_m/sqrt(m). $
  The first factor tends to $sqrt(t)$ and the second has a standard normal limit. Hence the limiting position is normal with mean zero and variance $t$. At time 4 its standard deviation is 2.
]

== From snapshots to Brownian motion

Over disjoint time intervals, the rescaled walk uses disjoint blocks of independent signs. Apply the same argument to each block. Its limiting displacement is normal with variance equal to the interval length. Independence gives the joint limits for any fixed finite set of observation times.

*Standard Brownian motion*, also called a *Wiener process*, starts at zero, has independent increments on disjoint intervals, has these normal displacement laws, and has continuous paths with probability 1. The stronger result that the whole linearly interpolated walk converges in distribution to Brownian motion is the invariance principle. A proof also controls rapid fluctuations between the chosen times. Our calculation established the snapshot limits.

#practice[
+ With $h=0.05$ and $tau=h^2$, how many steps occur in three time units? Find the variance and root mean square displacement.
+ Suppose you choose $tau=h$ instead. What happens to displacement variance at a fixed positive time as $h$ tends to zero?
+ Let $B(t)$ be standard Brownian motion. Find the mean and variance of $B(5)-B(2)$. Compute $E(B(2) B(5))$.
+ Divide $[0,1]$ into $n$ equal subintervals. Find the expected sum of the squares of the $n$ Brownian increments. Compare it with the corresponding sum for the straight path $x(t)=t$.
][
+ One step takes 0.0025 time unit, so there are 1,200. Variance is $1200(0.05)^2=3$ and root mean square displacement is $sqrt(3)$.
+ The variance $h^2 floor(t/h)$ is at most $h t$, tending to zero. The clock runs too slowly to preserve a nonzero spread.
+ The increment has mean zero and variance $5-2=3$. It is independent of $B(2)$. In the product only the $B(2)^2$ term contributes to the mean, giving 2.
+ Each Brownian increment has mean zero and variance $1/n$, so its expected square is $1/n$. Summing yields 1 at every scale. A straight path has $n$ equal increments of size $1/n$, giving $n(1/n)^2=1/n$, which vanishes. Squared increments reveal a difference hidden by continuity alone.
]

= The ten-tick docking test

The camera cart stops at buffer 0 or charging dock 5. Carrying it farther takes extra work. Among sites 1 through 4, find the *smallest launch site* that gives a docking probability of at least 0.70 by tick 10.

#plate[
  #image("../art/random-walks-gate.svg", width: 100%, alt: "Integer sites from buffer 0 to dock 5. Every interior site sends a quarter left, a half right and a quarter back to itself.")
][At an interior site, each fresh tick moves right with chance $1/2$, left with chance $1/4$, or waits with chance $1/4$. The loop uses time even when the cart stays put.]

These invented probabilities let us compare two questions. Will the cart dock eventually? Will it dock in time?

== Ignore pauses for eventual docking

The probability that the next actual move is right is
$ 1/2 + 1/4 dot 1/2 + (1/4)^2 dot 1/2 + dots = (1/2)/(1-1/4)=2/3. $
Each term allows one more pause. The probability that no move ever happens is zero. At each actual move the direction probabilities are therefore $2/3$ and $1/3$, regardless of the previous moves.

#worked[The tempting launch][
  Use the exit formula with $r=1/2$ and $N=5$. From site 2 the chance of eventual docking is
  $ h_2=(1-(1/2)^2)/(1-(1/2)^5)=24/31 approx 0.774. $
  This exceeds 0.70, but our calculation has removed every pause.
]

== Keep pauses for a deadline

Define $f_(n)(i)$ as the probability of docking in at most $n$ more ticks from site $i$. Start with $f_0(5)=1$ and all other entries zero. At every later row keep $f_(n)(0)=0$ and $f_(n)(5)=1$ because a stopped cart stays stopped.

Use the first tick and leave $n$ ticks for the rest. At an interior site,
$ f_(n+1)(i)=1/4 f_(n)(i-1)+1/4 f_(n)(i)+1/2 f_(n)(i+1). $
This backward calculation holds a destination fixed and compares all possible starts. Use the previous row for each of the three terms.

#worked[Build the corner of the table][
  Only site 4 can dock in one tick, with probability $1/2$. Site 3 can dock in two ticks by moving right twice, giving $1/4$. Site 4 can dock within two ticks by moving right immediately or waiting once and moving right. Its value is $1/2+(1/4)(1/2)=5/8$.
]

#plate[
  #table(columns: 5,
    [Ticks $n$], [Start 1], [Start 2], [Start 3], [Start 4],
    [0], [0], [0], [0], [0],
    [1], [0], [0], [0], [0.5000],
    [2], [0], [0], [0.2500], [0.6250],
    [3], [0], [0.1250], [0.3750], [0.7188],
    [4], [0.0625], [0.2188], [0.4844], [0.7734],
    [5], [0.1250], [0.3125], [0.5625], [0.8145],
    [6], [0.1875], [0.3906], [0.6260], [0.8442],
    [7], [0.2422], [0.4575], [0.6763], [0.8676],
    [8], [0.2893], [0.5131], [0.7172], [0.8860],
    [9], [0.3289], [0.5592], [0.7505], [0.9008])
][Rows are rounded to four decimals after calculation. Use row 9 to complete the final row. Include the two fixed boundary entries in your work.]

#pagebreak()
== Check a change of conditions

A low-power setting makes the cart wait with probability $1/2$, move right with probability $1/3$, and move left with probability $1/6$. The conditional split among actual moves stays the same. For a fresh deadline calculation under this setting, the crew has computed three entries in row 9,
$ f_9(2) approx 0.37909, quad f_9(3) approx 0.61224, quad f_9(4) approx 0.83645. $
Check whether the original launch recommendation survives. To check the mean time separately, write one equation per site for the expected ticks to either end. Remember to charge a tick even on a pause. These means are finite. Preparing five right moves in a row would guarantee an exit from every interior site. Such a block has probability $(1/2)^5$ under the ordinary rule and $(1/3)^5$ under low power, so the geometric block bound still applies.

#practice[
+ Reconstruct $f_3(3)$ for the ordinary setting from row 2. Explain why a left move contributes zero to this entry.
+ Compute all four ordinary row-10 entries to within 0.001. Which launch site meets the crew's goal with the least carrying?
+ From site 2 under the ordinary setting, how likely is eventual docking *after* tick 10? Conditional on docking eventually, what fraction of those runs dock by tick 10?
+ Show that the mean time $m_i$ to either end under the ordinary setting satisfies $m_i=(5 h_i-i)/(1/4)$. Find $m_2$ and $m_3$. Compare a conclusion based only on the mean with the deadline test.
+ Compute the low-power row-10 probabilities from starts 3 and 4. Choose the smallest qualifying site. Explain why starts 1 and 2 cannot improve on 3 without calculating their rows.
+ Plan a physical check of the model. Name an observation that would call for a larger Markov state and explain how to change the state.
][
+ From site 3 a left step leaves site 2 with two ticks. The remaining distance is three, so this route cannot dock in time. The other terms give $(1/4)(1/4)+(1/2)(5/8)=3/8=0.375$.
+ Use neighboring entries from row 9 with weights $1/4,1/4,1/2$. For example, from 2 we obtain $(0.3289+0.5592)/4+0.7505/2 approx 0.5973$. The four entries are about $0.362,0.597,0.778,0.913$. Start 3 is the first to reach 0.70.
+ Docking by tick 10 is a subset of eventual docking. Subtract to get $24/31-0.59729 approx 0.177$. Divide instead to obtain the conditional fraction $0.59729/(24/31) approx 0.7715$. A run can miss the deadline by hitting the buffer or by remaining in transit.
+ The time equation is $m_i=1+m_(i-1)/4+m_i/4+m_(i+1)/2$. The dock function $h$ averages to itself under the same three transitions. The next position averages to $i+1/4$. Thus $(5h_i-i)/(1/4)$ averages to its current value minus 1 and vanishes at both ends. Uniqueness follows by the maximum argument, since both neighbors have positive weights. The two means are $232/31 approx 7.48$ and $188/31 approx 6.06$ ticks, using $h_3=28/31$. Both means lie below ten even though site 2 fails the docking target.
+ Under low power, multiply the three row-9 entries by $1/6,1/2,1/3$ to obtain $0.6481$ for site 3. For site 4 use $0.61224/6+0.83645/2+1/3 approx 0.8536$. Launch at 4. Imagine using the same tick choices for two carts started in order. They remain ordered, even after either stops. Whenever the lower cart docks by the deadline, the higher one already has. Its success probability is therefore at least as large.
+ A crew could repeat launches at each site in shuffled order, recording the position, battery reading, and result of every tick. Compare right, left, and pause frequencies at the same site after a pause and after a move. A persistent difference suggests keeping the previous move type along with position. If battery level predicts the next tick, include its level too and estimate transitions separately in the new states.
]
