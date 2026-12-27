#import "../press.typ": *
#show: course.with("induction", 15, 18, [One cell of a square floor is blocked. Can L-shaped tiles cover the rest each time the side length doubles from two?])
#start[Work with powers, factor expressions and read inequalities. You can follow a short direct proof and recognize a counterexample.][Design an induction hypothesis, justify a recursive construction, prove a bound, and decide what the next step of a proof may assume.]
#import "../harbor.typ": graphic

#let chain(rows,cap)=plate[
  #table(columns: rows.first().len(),..rows.flatten())
][#cap]

= One step that works everywhere

A theater puts one chair in the first row, two in the second, and so on. Row $n$ has $n$ chairs. Let $T_n$ count the chairs in the first $n$ rows. Before using a formula, sketch the first four rows. How do you get the next total from the old one?

#chain((([Rows],[1],[2],[3],[4],[5],[6]),
 ([$T_n$],[1],[3],[6],[10],[15],[21]),
 ([Increase],[1],[2],[3],[4],[5],[6])))[Each new row contributes its own number. The initial increase is measured from an empty theater.]

The formula $T_n=n(n+1)/2$ agrees with this table. Here is one way to discover it. Fit a rotated copy of the triangular seating plan into the gaps beside the original. The two copies make a rectangle.

#plate[
 #grid(columns:6,gutter:2pt,..range(5).map(i=>range(6).map(j=>rect(width:19pt,height:19pt,radius:2pt,fill:if j <= i {accent}else{rgb("#e8b299")}))).flatten())
][Five rows of six. Each color occupies fifteen places. Each teal row has one more chair than the row before.]

In row $j$, one copy contributes $j$ chairs and the other $n+1-j$. The $n$ complete rows therefore contain $2T_n=n(n+1)$ chairs. There is another proof that needs just the starting count and the effect of adding one row. This method will work later even when no picture is obvious.

#pagebreak(weak:true)
== Put a name on the claim

Write $P(n)$ for the statement $T_n=n(n+1)/2$. *Mathematical induction* asks for a starting statement and a general implication. Here the start is $P(1)$ and the implication is $P(k) ⇒ P(k+1)$ for every integer $k≥1$.

#worked[The first induction proof][
  *Base case.* There is one chair in the first row. The expression $(1(1+1))/2$ gives one too.

  *Induction step.* Fix any integer $k≥1$. Assume $P(k)$, so $T_k=k(k+1)/2$. Row $k+1$ contributes $k+1$ new chairs. Thus
  $ T_(k+1) &= T_k+(k+1) \
    &= (k(k+1))/2+(k+1) \
    &= ((k+1)(k+2))/2. $
  This is exactly $P(k+1)$. By induction the formula holds for every positive integer $n$.
]

Why does this finish the proof? If the formula ever failed there would be a first failing row. It cannot be row one. But then the preceding row works and the step forces the supposed failure to work too.

#practice[
+ Which line uses the *induction hypothesis* $P(k)$? Which line uses the seating rule?
+ Find $T_(20)$ and $T_(21)$ by the formula. Use their difference to check your work.
+ Start with zero rows. Write the base case and say how much of the step needs changing.
+ A student proves $P(1)$ and $P(2) ⇒ P(3)$. Show the missing link by inventing a statement that passes these two checks but fails somewhere.
][
+ The first line adds the next row by the seating rule. The next substitutes the assumed expression for $T_k$. The last puts the terms over two and factors out $k+1$.
+ $(20·21)/2=210$ and $(21·22)/2=231$. The increase is 21, exactly the length of the new row.
+ $T_0=0=(0(0+1))/2$. Let $k≥0$ in the step. The same equations still work. Row one adds one chair to the empty room.
+ Let $P(n)$ mean $n$ is odd. Then $P(1)$ is true. The implication from 2 to 3 holds because its conclusion is true. But $P(2)$ fails. We need every link, including the one from 1 to 2.
]

= Look for the missing piece

An induction proof can go wrong before it begins if we have not written the target carefully. Consider
$ 1+2+4+…+2^(n-1)=2^n-1, quad n≥1. $
There are $n$ terms here, even though the last exponent is $n-1$. Exponents begin at zero. Make two copies of the statement before doing algebra.

#plate[
 #table(columns:3,[Index],[Final term],[Claimed total],
 [$k$],[$2^(k-1)$],[$2^k-1$],
 [$k+1$],[$2^k$],[$2^(k+1)-1$])
][The new term has the same exponent as the leading power in the old total.]

#plate[
  #image("../art/induction-doubling.svg", width: 90%, alt: "One, two, four and eight filled places occupy fifteen of the sixteen spaces.")
][Fill the dotted space. How does one extra dot turn the sum of the first four powers into the next power?]

#worked[Sum of powers of two][
  At $n=1$ there is one term $2^0=1$ and the formula gives $2^1-1=1$. For an arbitrary $k≥1$, assume the formula for the first $k$ terms. Adding the next term gives
  $ (2^k-1)+2^k=2 dot 2^k-1=2^(k+1)-1. $
  This is the formula with $n=k+1$. Induction completes the proof.
]

We never assumed a formula for the longer sum. Writing it on a separate line as the goal lets us compare the expressions without using the goal as a premise. A useful check is to cover the right-hand target and see whether each move is justified by the lines already proved.

#pagebreak(weak:true)
== Summation notation

The symbol $sum_(j=1)^n a_j$ means $a_1+…+a_n$. The moving letter $j$ is a local index. The upper bound $n$ tells us where to stop. In any step from $k$ to $k+1$ with the same starting point, peel off the last term.
$ sum_(j=1)^(k+1) a_j = sum_(j=1)^k a_j+a_(k+1). $

#worked[A sum of squares][
  To prove $sum_(j=1)^n j^2=(n(n+1)(2n+1))/6$, check $(1·2·3)/6=1$. Suppose the formula holds for $k≥1$. Adding $(k+1)^2$ gives
  $ & (k(k+1)(2k+1))/6+(k+1)^2 \
    &= (k+1)/6 (2k^2+7k+6) \
    &= ((k+1)(k+2)(2k+3))/6. $
  The last factor is $2(k+1)+1$. We have reached the required next case.
]

#practice[
+ Expand $sum_(j=0)^3 3^j$. How many terms are there? What gets added when the upper bound becomes four?
+ Prove $sum_(j=1)^n 2j=n(n+1)$ for $n≥1$ by induction.
+ Prove $sum_(j=0)^(n-1) 3^j=(3^n-1)/2$ for $n≥1$.
+ In the square-sum proof, show the intermediate algebra that produces $2k^2+7k+6$. Check the resulting formula at $n=4$.
][
+ $1+3+9+27=40$ has four terms. Raising the bound adds $3^4=81$, giving 121.
+ At one, both sides give two. Assuming $k(k+1)$, add $2(k+1)$ to obtain $(k+1)(k+2)$. This is the next case.
+ One term gives $1=(3-1)/2$. Assume the formula for $k$ terms. The next sum is $(3^k-1)/2+3^k=(3·3^k-1)/2=(3^(k+1)-1)/2$. Induction proves the claim.
+ Factoring $(k+1)/6$ leaves $k(2k+1)+6(k+1)=2k^2+7k+6$. At four the expression is $(4·5·9)/6=30$, matching $1+4+9+16$.
]

= Where does the chain begin?

Suppose the only available tickets come in strips of three or five. How many tickets can a group buy without breaking a strip? Zero strips of either kind are allowed. Try building every total from one to fifteen.

#chain((([Total],[5],[6],[7],[8],[9],[10],[11],[12]),
 ([Threes],[0],[2],[—],[1],[3],[0],[2],[4]),
 ([Fives],[1],[0],[—],[1],[0],[2],[1],[0])))[A dash indicates no representation. At seven there can be zero or one five, leaving seven or two to make with threes.]

Once a total works, adding a strip of three gives another possible total. That proves $P(k) ⇒ P(k+3)$. If we began at eight and used only this step, we would cover 8, 11, 14 and so on. Where would 9 and 10 come from?

#plate[
 #table(columns:5,
 [8],[$→ 11$],[$→ 14$],[$→ 17$],[$→ …$],
 [9],[$→ 12$],[$→ 15$],[$→ 18$],[$→ …$],
 [10],[$→ 13$],[$→ 16$],[$→ 19$],[$→ …$])
][Three interleaved chains together reach every integer from eight onward.]

#idea[Cover every starting point][
  A step of size $d$ starting at $m$ preserves the remainder on division by $d$. Check $d$ consecutive base cases from $m$ through $m+d-1$ to cover every remainder.
]

#pagebreak(weak:true)
== Justify the coverage

#worked[The ticket theorem][
  We claim every integer $n≥8$ can be written $3a+5b$ with $a,b$ nonnegative integers.

  Base cases are $8=3+5$, $9=3·3$ and $10=2·5$. If $k=3a+5b$, then $k+3=3(a+1)+5b$ is also attainable.

  For any $n≥8$, divide $n-8$ by three, writing it as $3q+r$ with $q≥0$ and $r$ equal to 0, 1 or 2. Begin at $8+r$ and take $q$ steps. This reaches $n$. Since seven fails, eight is the earliest possible start for an unbroken run.
]

One way to put this into ordinary induction is to let $Q(k)$ say all of $k,k+1,k+2$ are possible. Given $Q(k)$, the last two already work. Adding three to $k$ supplies $k+3$. Together they establish $Q(k+1)$.

#practice[
+ Obtain a representation of 31 by following one of the three chains. How many steps do you take?
+ If the step is $P(k) ⇒ P(k+4)$ and the goal covers $n≥13$, which consecutive bases suffice?
+ Prove every integer $n≥12$ is a sum of fours and fives. Is 12 the earliest possible start?
+ Could $P(1)$ and $P(k) ⇒ P(2k)$ alone establish $P(n)$ for all positive $n$? Give a precise counterexample.
][
+ We have $31-8=23=3·7+2$. Start at 10 and add seven threes. Thus $31=2·5+7·3$.
+ Check 13, 14, 15 and 16. Every later integer lies on one of those four chains by its remainder after subtracting 13.
+ The bases are $12=4+4+4$, $13=4+4+5$, $14=4+5+5$, $15=5+5+5$. Add four to advance each chain. Eleven fails because taking zero, one or two fives leaves 11, 6 or 1, none divisible by four.
+ Let $P(n)$ mean $n$ is a power of two, allowing $2^0=1$. Doubling preserves that property. The number three fails, so the information is insufficient.
]

= Carry a factor forward

Check the first few values of $7^n-1$. The results $6,48,342$ are all divisible by six. How can we get hold of the factor in a general step?

Let $P(n)$ assert that $7^n-1$ is divisible by six. A positive integer $d$ divides an integer $m$ if $m=d t$ for some integer $t$. Our induction hypothesis can be written $7^k-1=6t$. We want to use it inside $7^(k+1)-1$.

#worked[Expose an old expression][
  The base case $7^1-1=6$ holds. For $k≥1$, assume $7^k-1=6t$ with integer $t$. Multiply the old expression by seven. The constant term is now $-7$, so add six to repair it.
  $ 7^(k+1)-1 &= 7(7^k-1)+6 \
   &= 7(6t)+6 \
   &= 6(7t+1). $
  The bracket is an integer, so the next case follows. This proves divisibility for every positive $n$.
]

#idea[Find a useful difference][
  Let $u_n$ be the expression to be divided by $d$. Try forming $u_(k+1)-c u_k$ with a convenient integer $c$. If the difference is a multiple of $d$, adding back $c u_k$ preserves divisibility.
]

#pagebreak(weak:true)
== Two bases raised to the same power

For $u_n=5^n-2^n$, try $c=5$. Compute before trying to write final prose.
$ u_(k+1)-5u_k &= 5^(k+1)-2^(k+1)-5(5^k-2^k) \
   &= 3 dot 2^k. $
Now the factor three is visible. Since $u_1=3$, the difference argument proves that $3 ∣ u_n$ for every positive $n$.

#worked[A polynomial version][
  For $v_n=n^3-n$, start with $v_1=0$, which is divisible by six. A one-step difference gives
  $ v_(k+1)-v_k=3k^2+3k=3k(k+1). $
  Two consecutive integers include an even one, so this difference is divisible by six. If $v_k$ is divisible by six, so is its sum with the difference. That sum is $v_(k+1)$.
]

#practice[
+ Prove $4 ∣ (5^n-1)$ for every whole number $n$, including zero.
+ Use a difference to show $7 ∣ (10^n-3^n)$ for positive integers $n$.
+ Let $u_n=2^(2n)-1$. What is a useful multiplier $c$? Prove divisibility by three for every $n≥1$.
+ Generalize the two-base proof. For integers $a>b>0$ prove $a-b$ divides $a^n-b^n$ for all positive $n$.
][
+ At zero, $5^0-1=0=4·0$. The next expression is $5(5^k-1)+4$, a multiple of four whenever the previous one is.
+ At one the difference is seven. Set $u_n=10^n-3^n$. Then $u_(k+1)=10u_k+7 dot 3^k$. Both terms are divisible by seven under the hypothesis.
+ Raising the index increases the exponent by two, so take $c=4$. We have $u_1=3$ and $u_(k+1)=4u_k+3$. Multiples of three stay multiples of three.
+ The case $n=1$ is immediate. Assuming $a^k-b^k=(a-b)t$, expand $a^(k+1)-b^(k+1)=a(a^k-b^k)+(a-b)b^k=(a-b)(a t+b^k)$. This proves the step.
]

= Preserve an inequality

Sooner or later repeated doubling overtakes a square. Can we prove $2^n≥n^2$ for every integer $n≥4$? Check what happens just before the proposed start. At $n=3$ we have $8<9$. At $n=4$ the two quantities are equal.

Assume $2^k≥k^2$. Multiplication by two preserves the direction, so $2^(k+1)≥2k^2$. The target is $(k+1)^2$. Pause here. We have a proved lower bound, but is it strong enough?

#plate[
  #image("../art/induction-growth.svg", width: 88%, alt: "For n from three through six, the squares are 9, 16, 25, 36 and the powers of two are 8, 16, 32, 64.")
][The bars meet at four. To justify the comparison forever, check how the two heights grow.]

#worked[Bridge the remaining gap][
  Subtract the desired bound from the one we have.
  $ 2k^2-(k+1)^2=k^2-2k-1=k(k-2)-1. $
  Since $k≥4$ and $k-2≥2$, we have $k(k-2)-1≥7$. In particular $2k^2≥(k+1)^2$.

  We checked equality at four. If the result holds at any $k≥4$, then
  $ 2^(k+1)=2 dot 2^k≥2k^2≥(k+1)^2. $
  This proves the claim for all $n≥4$.
]

#idea[Keep track of the comparison][
  For a lower bound, show the new quantity is at least the estimate delivered by the hypothesis and then that this estimate is at least the target. A true inequality pointing the wrong way cannot bridge the gap.
]

#pagebreak(weak:true)
== Bernoulli’s inequality

For real $x≥-1$ and positive integers $n$, the bound $(1+x)^n ≥ 1+n x$ compares repeated growth or decay with a linear expression. It can be useful even when computing the entire power is inconvenient.

#worked[Proof and equality][
  Fix $x≥-1$. At $n=1$ we have equality. Assume $(1+x)^k≥1+k x$. Since $1+x≥0$, multiplication by this factor gives
  $ (1+x)^(k+1)&≥(1+k x)(1+x) \
    &=1+(k+1)x+k x^2 \
    &≥1+(k+1)x. $
  The last step uses $k x^2≥0$. When $x≠0$ the last term is strictly positive for $k≥1$. Equality therefore holds exactly when $n=1$ or $x=0$.
]

#practice[
+ Prove $3^n ≥ 2n+1$ for $n≥0$ without using the named inequality. Then prove the positive cases by choosing $x$ in that inequality.
+ Give a lower bound for $1.02^20$ using Bernoulli’s inequality. Is equality attained?
+ Check $2^n≥n^2$ for $n=0,1,2,3$. Why is starting at a smaller successful case dangerous?
+ Prove $n!≥2^(n-1)$ for $n≥1$, where $n!$ is the product of integers from 1 through $n$. When is equality attained?
][
+ At zero both sides are one. From the hypothesis, $3^(k+1)≥3(2k+1)=6k+3≥2(k+1)+1$ since $4k≥0$. Alternatively take $x=2$ in Bernoulli’s inequality.
+ Put $x=0.02$ and $n=20$. The bound is $1+20·0.02=1.4$. The inequality is strict because the exponent exceeds one and $x$ is nonzero.
+ The comparisons are $1≥0$, $2≥1$, $4≥4$ and $8<9$. A true starting case cannot compensate for the broken link from 2 to 3. We need an interval on which the step always holds.
+ At one, $1! = 1$. Assume $k! ≥ 2^(k-1)$ with $k≥1$. As $k+1≥2$, we have
  $ (k+1)! = (k+1)k! ≥ 2 dot 2^(k-1)=2^k. $
  Equality holds at one and two. From $k≥2$, the factor $k+1$ is strictly larger than two and the factorial is positive.
]

= Definitions that call themselves

A light sculpture begins with one lamp. At every round each lamp gives way to two new lamps and the maker adds three extra lamps. If $a_n$ counts lamps after $n$ rounds, then
$ a_0=1, quad a_(n+1)=2a_n+3. $

This is a *recursive definition*. It says where to begin and how to get the next value from an earlier one. Repeated substitution computes any particular entry. A formula depending on $n$ alone, with no reference to earlier entries, is a *closed form*.

#chain((([Round],[0],[1],[2],[3],[4]),
 ([$a_n$],[1],[5],[13],[29],[61]),
 ([$a_n+3$],[4],[8],[16],[32],[64])))[Adding three to every entry reveals a sequence that doubles.]

== Discover a formula

We look for a constant $c$ so that $a_(n+1)+c=2(a_n+c)$. Substitute the recurrence. We need $2a_n+3+c=2a_n+2c$, so $c=3$. The adjusted sequence starts at four and doubles. This suggests
$ a_n=4 dot 2^n-3. $

#plate[
  #image("../art/induction-lamps.svg", width: 86%, alt: "Rows of one, five and thirteen filled dots become rows of four, eight and sixteen after three empty circles are appended.")
][Treat each open circle as a spare place. Filled and spare places together double at every round.]

Finding the pattern and proving it are different jobs. Our adjustment is a reason for proposing the formula. An induction proof lets someone check the answer without having to rediscover the adjustment.

#pagebreak(weak:true)
== Verify the proposed formula

#worked[Substitute the hypothesis where the recursion asks for it][
  At $n=0$, $4 dot 2^0-3=1=a_0$. Suppose $a_k=4 dot 2^k-3$ for an arbitrary $k≥0$. Then
  $ a_(k+1)&=2a_k+3 \
    &=2(4 dot 2^k-3)+3 \
    &=4 dot 2^(k+1)-3. $
  This is the formula at $k+1$. It holds at every whole-number index.
]

Why does one starting value suffice? Suppose two sequences satisfy this rule and start together. If their entries at $k$ are equal, applying the same operation produces equal entries at $k+1$. Induction proves equality at every index. Without a starting value, the rule permits many different sequences.

#idea[Three questions for a recursive definition][
  Which inputs have direct answers? Which smaller inputs supply the others? Does repeated descent always reach an input with a direct answer? A circle of uncomputed values leaves the definition in trouble.
]

#practice[
+ Find a closed form for $b_0=3$ and $b_(n+1)=2b_n+1$. Verify it.
+ If $c_1=5$ and $c_(n+1)=c_n+4$, prove $c_n=4n+1$. What changes if the same starting value is at index zero?
+ Give two distinct sequences satisfying $d_(n+1)=3d_n$ for $n≥0$.
+ A proposed rule sets $u_0=1$ and $u_(n+2)=u_n+2$ for $n≥0$. Which entries are determined? What else would fix the whole sequence?
][
+ Adding one gives a sequence starting at four and doubling. The formula $b_n=4 dot 2^n-1$ gives three at zero. Substitution yields $2(4 dot 2^k-1)+1=4 dot 2^(k+1)-1$.
+ At one the expression gives five. Adding four to $4k+1$ gives $4(k+1)+1$, the required next value. Starting at zero with five instead yields $4n+5$ by the same step.
+ Both $d_n=0$ and $d_n=3^n$ obey the rule. Their starting values differ. A common starting value would force agreement by induction.
+ The even entries follow from $u_0$. We get $u_(2k)=1+2k$. Specifying $u_1$ fixes the odd chain as well, with $u_(2k+1)=u_1+2k$.
]

= Use every smaller case

A strip of length $n$ is to be covered using tiles of lengths one and two. Place the last tile. If it has length one, what remains is a strip of length $n-1$. If it has length two, we need a strip of length $n-2$. The preceding case alone does not describe both possibilities.

#plate[
 #grid(columns:1,row-gutter:5pt,
  ..((1,1,1,1),(2,1,1),(1,2,1),(1,1,2),(2,2)).map(parts=>grid(columns:parts.len(),gutter:0pt,..parts.map(n=>rect(width:46pt*n,height:16pt,stroke:white+1pt,fill:if n==1{accent}else{rust})))))
][All five tilings of a strip of length four. Cover the final tile in each row to see a shorter tiling.]

Let $t_n$ count the tilings. There is one empty tiling, so $t_0=1$. Also $t_1=1$. For $n≥2$, the last-tile cases are disjoint and cover every tiling, giving $t_n=t_(n-1)+t_(n-2)$. Every shorter tiling extends in exactly one way within its case.

#idea[Strong induction][
  To establish $P(n)$, suppose you know $P(j)$ for every allowed $j<n$. Use whichever of those facts the problem needs. The smallest case has no smaller facts available. It must be proved directly, and other small inputs may require direct checks too.
]

#pagebreak(weak:true)
== A bound on the tiling count

#worked[Prove $t_n≤2^n$ for all $n≥0$][
  At zero and one we have $1≤1$ and $1≤2$. For $n≥2$, suppose $t_j≤2^j$ for all whole numbers $j<n$. Both $n-1$ and $n-2$ qualify. Then
  $ t_n&=t_(n-1)+t_(n-2) \
    &≤2^(n-1)+2^(n-2) \
    &=3 dot 2^(n-2)≤4 dot 2^(n-2)=2^n. $
  This proves the bound by strong induction.
]

The strong form is justified by the first-failure argument too. If $n$ were the first failed case, all earlier ones would hold. The proof at $n$ would then force it to hold after all.

#practice[
+ Calculate $t_2$ through $t_6$. Which two counts contribute to $t_6$?
+ Prove every integer $n≥2$ is prime or a product of primes. Use a factorization into two smaller numbers when $n$ is composite. A prime has precisely two positive divisors.
+ Show every positive integer is a sum of distinct powers of two. Subtract the largest power no greater than your number and treat remainder zero separately.
+ Explain how to express strong induction as ordinary induction on one longer statement.
][
+ The counts are 2, 3, 5, 8 and 13. The final eight tilings ending in a unit tile and five ending in a double tile give thirteen.
+ Two is prime. For $n>2$, assume the result for integers from 2 to $n-1$. A prime needs no more work. A composite has $n=a b$ with $2≤a,b<n$. Each factor is prime or a product of primes by the hypothesis. Putting those factors together gives the required product. This argument establishes existence only.
+ One is $2^0$. For any $n$ choose $2^r≤n<2^(r+1)$. Such an $r$ exists since repeated doubling eventually exceeds $n$, for instance $2^n≥n+1$. Then $0≤n-2^r<2^r$. If the remainder is zero we are done. Otherwise the hypothesis represents that smaller number, using only smaller powers. Append $2^r$.
+ Define $Q(k)$ to assert every $P(j)$ from the first index through $k$. The first $Q$ is the first $P$. In the step, $Q(k)$ provides all smaller results for proving $P(k+1)$. Keep them and add the new one to obtain $Q(k+1)$.
]

= Prove a stronger statement

Sometimes a statement is true, but an obvious induction hypothesis forgets the information needed for the next case. Suppose a robot begins facing north. Each command turns it one quarter-turn to the right. We want to prove it faces north after every multiple of four commands.

We could take steps of four. Alternatively, describe its direction after every command. The remainder on division by four tells us the state that one more command will change.

#chain((([Remainder],[0],[1],[2],[3]),
 ([Facing],[North],[East],[South],[West]),
 ([After one turn],[East],[South],[West],[North])))[The last column handles the return from remainder three to remainder zero.]

#plate[
  #image("../art/induction-turns.svg", width: 87%, alt: "With zero turns the robot faces north. After one, two, three and four turns it faces east, south, west and north.")
][The count beneath each compass gives the total turns so far. After four turns, the direction starts repeating.]

#worked[Strengthen the claim][
  Claim that the middle row gives the direction for every whole number of commands. It works at zero because the robot begins facing north. Suppose the table is correct after $k$ commands.

  Remainders zero, one and two each advance to the next column. Remainder three advances to zero. In each case the actual turn shown on the bottom row gives the required middle entry for the new remainder. The table therefore holds by induction. Its first column gives the original claim.
]

A stronger theorem can have an easier step because the stronger hypothesis describes what happens between the original milestones.

#pagebreak(weak:true)
== Two facts traveling together

Define the Fibonacci numbers by $F_0=0$, $F_1=1$ and $F_(n+2)=F_(n+1)+F_n$. We want a formula for a running sum. Instead of using the last entry alone, notice the two adjacent entries in the recursion.

#worked[An identity with a shifted index][
  Claim $sum_(j=0)^n F_j=F_(n+2)-1$. At zero this gives $0=F_2-1$. Assume the claim at $k$. Add the next term.
  $ sum_(j=0)^(k+1) F_j &= (F_(k+2)-1)+F_(k+1) \
    &= F_(k+3)-1. $
  Choosing an index two ahead allowed the next term to fit the recurrence exactly.
]

For a bound on individual Fibonacci numbers we can carry two statements at once. Let $Q(k)$ mean both $F_k≤2^k$ and $F_(k+1)≤2^(k+1)$. For $Q(k+1)$ the first half is already available. The second follows by adding the two old inequalities and comparing with $2^(k+2)$.

#practice[
+ Finish the two-part bound. Include the base case and the comparison left out above.
+ Prove that $F_n$ is even precisely when $n$ is a multiple of three. Track the pair of parities of $F_n$ and $F_(n+1)$.
+ For integers $n≥1$ prove $sum_(j=1)^n F_j^2=F_n F_(n+1)$. Factor after adding the new term.
+ A robot instead turns left each time. Give a strengthened four-state claim and prove the step at the wraparound.
][
+ At zero $F_0=0≤1$ and $F_1=1≤2$. The old second inequality supplies the new first. Adding yields $F_(k+2)≤2^k+2^(k+1)=3 dot 2^k≤4 dot 2^k=2^(k+2)$. Thus both claims persist.
+ Starting with (even, odd), the pair becomes (odd, odd), then (odd, even), then (even, odd). Addition determines the next parity, so these three transitions prove by induction that the state is determined by the remainder of $n$ modulo three. Only remainder zero starts with even.
+ At one, $F_1^2=1=F_1 F_2$. The next sum is $F_k F_(k+1)+F_(k+1)^2=F_(k+1)(F_k+F_(k+1))=F_(k+1)F_(k+2)$. This is the next case.
+ For remainders 0, 1, 2 and 3 the directions are north, west, south and east. At remainder three the robot faces east. A left turn brings it north as the remainder returns to zero. The first three transitions are the other successive left turns, and the starting direction gives the base.
]

= Choose the smallest failure

Imagine a stack of cards labeled with the positive integers that fail a theorem. If the stack has a card, the labels have a minimum. One powerful plan is to show how any supposed failure would produce a smaller one.

The *well-ordering principle* for whole numbers states that every nonempty subset of ${0,1,2,…}$ has a least element. It applies to infinite collections too. The positive even numbers have no last member, yet they have a first one.

#worked[Existence of a quotient and remainder][
  Let $a≥0$ be an integer and let $d$ be a positive integer. Consider every possible remainder after subtracting whole multiples of $d$ without going below zero.
  $ S={a-d q mid(|) q ∈ NN, a-d q ≥0}, quad NN={0,1,2,…}. $
  The choice $q=0$ puts $a$ in $S$, so $S$ has a least element $r$. Write $r=a-d q$ for a corresponding $q$.

  If $r≥d$, then $r-d=a-d(q+1)$ is still nonnegative and is smaller than $r$. This contradicts minimality. Thus $a=d q+r$ and $0≤r<d$.
]

#plate[
 #table(columns:6,[$q$],[0],[1],[2],[3],[4],
 [$23-6q$],[23],[17],[11],[5],[$-1$])
][For $a=23$ and $d=6$, the last entry is excluded. Five is the least allowed value.]

#pagebreak(weak:true)
== Descent as a method

In *infinite descent*, begin with a hypothetical object of some positive integer size. If the same rules always produce a smaller object of that kind, we have a contradiction. There is no infinite strictly decreasing sequence of whole numbers. Its set of values would have a least element followed by a smaller one.

#worked[No positive integer solution to $a^2=2b^2$][
  Suppose a solution exists. Choose one with $b$ least. The equation forces $a$ even, since an odd square is odd. Write $a=2c$ and divide by two to get $b^2=2c^2$. This gives another positive solution $(b,c)$. Also $c^2=b^2/2<b^2$, so $0<c<b$. This contradicts the minimality of $b$.
]

#practice[
+ Use well-ordering to divide 52 by seven. Identify the least element in the construction.
+ Prove the remainder is unique. If $a=d q+r=d q'+r'$ and both remainders are allowed, consider $|r-r'|$.
+ A supposed descent sends a positive real $x$ to $x/2$. Why does this give no contradiction?
+ Show every whole number has a representation as a sum of distinct powers of two by assuming a least exception. Use the empty sum for zero.
][
+ Subtract seven until the last nonnegative value, $52-7·7=3$. Another seven gives $-4$, and all larger multiples give still smaller values. The least allowed element is three.
+ Subtraction gives $r-r'=d(q'-q)$. Its absolute value is less than $d$, so the only possible multiple is zero. Thus $r=r'$, and $d>0$ also gives $q=q'$.
+ Positive reals permit $1,1/2,1/4,…$ forever. Strict decrease alone needs a domain in which some value must be minimal.
+ A least exception $m$ must be positive. Take the largest $2^r≤m$. Then $m-2^r$ is nonnegative, smaller than $m$ and smaller than $2^r$. Its representation by minimality uses only smaller powers. Adjoining $2^r$ gives a representation of $m$, a contradiction.
]

= Induction on a shape

Consider expressions made from a single symbol $x$ by two rules. The symbol by itself is allowed. If $A$ and $B$ are allowed, then $(A+B)$ is allowed. Every expression is built in finitely many steps using these rules. For example, $((x+x)+x)$ has three copies of $x$ and two plus signs.

#plate[
 #graphic(318,146,"<path d='M158 20L83 73 39 125M83 73L128 125M158 20L236 73 193 125M236 73L280 125'/><g fill='#a2d9ca'><circle cx='158' cy='20' r='16'/><circle cx='83' cy='73' r='16'/><circle cx='236' cy='73' r='16'/></g><g fill='#f6c298'><circle cx='39' cy='125' r='16'/><circle cx='128' cy='125' r='16'/><circle cx='193' cy='125' r='16'/><circle cx='280' cy='125' r='16'/></g><g text-anchor='middle' stroke='none' fill='#163b42' font-size='19' font-family='DM Sans 9pt'><text x='158' y='26'>+</text><text x='83' y='79'>+</text><text x='236' y='79'>+</text><text x='39' y='131'>x</text><text x='128' y='131'>x</text><text x='193' y='131'>x</text><text x='280' y='131'>x</text></g>","The expression (x+x)+(x+x) has a root plus sign joining two smaller addition trees. Four leaves are x.",width:79%)
][The tree for $((x+x)+(x+x))$. A leaf carries a symbol. An internal node joins its two children.]

The number of copies of $x$ seems to exceed the number of plus signs by one. There is a natural way to prove this without arranging all expression shapes in a list. Follow the rules that build them.

#idea[Structural induction][
  Prove the property for each starting object. For each way to build a larger object, assume the property for its direct components and prove it for the result. Every allowed object has a finite construction, so none are missed.
]

#pagebreak(weak:true)
== Count leaves and joins

#worked[Proof of the expression count][
  Let $L(E)$ count copies of $x$ and $J(E)$ count joins. At a leaf $L(x)=1$ and $J(x)=0$, so $L(x)=J(x)+1$.

  Suppose the formula holds for expressions $A$ and $B$. Their new expression $E=(A+B)$ keeps all the leaves and adds one join. Hence
  $ L(E)&=L(A)+L(B) \
   &=J(A)+1+J(B)+1 \
   &=(J(A)+J(B)+1)+1=J(E)+1. $
  This covers the two construction rules, proving the formula for every expression.
]

We could also index by the total number of joins and use strong induction. Both subexpressions have fewer joins, even when their sizes are very unequal. Structural induction brings those two smaller inputs directly into the proof.

#practice[
+ Count leaves and joins in $(x+(x+(x+x)))$. Draw the tree. Does its different shape change the identity?
+ Add a rule allowing $(A times B)$. Prove the leaf formula when $J$ counts both operation signs.
+ Add instead a one-child rule $(-A)$. Explain why counting every operation spoils the old formula. Repair the theorem.
+ Define the height of a leaf as zero. A join has height one more than the larger of its child heights. Prove an expression of height $h$ has at most $2^h$ leaves.
][
+ #grid(columns:(1fr,114pt),column-gutter:10pt,align:left+top,[There are four leaves and three joins. Each successive join takes one new leaf on the left and the previous tree on the right. The longer branch leaves the counts unchanged.], graphic(166,125,"<path d='M40 14L15 46M40 14L82 46 56 78M82 46L123 78 98 110M123 78L151 110'/><g fill='#a2d9ca'><circle cx='40' cy='14' r='12'/><circle cx='82' cy='46' r='12'/><circle cx='123' cy='78' r='12'/></g><g fill='#f6c298'><circle cx='15' cy='46' r='12'/><circle cx='56' cy='78' r='12'/><circle cx='98' cy='110' r='12'/><circle cx='151' cy='110' r='12'/></g><g stroke='none' fill='#163b42' font-family='DM Sans 9pt' text-anchor='middle' font-size='17'><text x='40' y='19'>+</text><text x='82' y='51'>+</text><text x='123' y='83'>+</text><text x='15' y='51'>x</text><text x='56' y='83'>x</text><text x='98' y='115'>x</text><text x='151' y='115'>x</text></g>","Three addition nodes along the right branch. Each has a left leaf x, and the last one also has a right leaf x.",width:100%))
+ The leaf case is unchanged. Either kind of join takes the sum of the leaf counts and adds one operation to the sum of the operation counts. The same algebra applies separately to both constructors.
+ The expression $(-x)$ has one operation and one leaf. The corrected formula counts only two-child joins. A one-child step changes neither the number of leaves nor the number of two-child joins, so it preserves the corrected identity.
+ A leaf gives $1=2^0$. At a join of height $h$, each child has height at most $h-1$. By the hypotheses each has at most $2^(h-1)$ leaves. Adding gives at most $2^h$.
]

= A procedure that always finishes

A procedure needs two kinds of proof. Show that whenever it returns a result, that result is right. Also show that it will return a result. A recursive call to a smaller input can help with both.

Suppose we have a list of $n≥1$ real numbers. We want to find a largest one using comparisons. Here is a divide-and-combine method.

+ If the list has one entry, return that entry.
+ Otherwise split the list into two nonempty shorter lists without losing or duplicating any entry.
+ Use the method on both parts. Compare the two returned numbers and return the larger, choosing either if equal.

#plate[
 #table(columns:3,align:left,[List],[Two parts],[Result],
 [4, 1],[4 and 1],[4],
 [8, 5],[8 and 5],[8],
 [4, 1, 8, 5],[(4, 1) and (8, 5)],[8])
][Read upward for the splitting and downward for the returned values.]

Each call on a list of size at least two has two child calls on strictly smaller positive sizes. Consider a hypothetical smallest size with a call that never finishes. It exceeds one. Both smaller calls finish by minimality, so the comparison and return also finish. This rules out nontermination.

#pagebreak(weak:true)
== Specify what “largest” means

A proposed answer must be an entry of the list and at least as large as every entry. Without the membership requirement, a number above all the entries could pass.

#worked[Correctness by strong induction][
  For a singleton the only entry meets both conditions. Suppose the claim holds for all sizes below $n$, where $n≥2$. Let the two returned entries be $a,b$. By the hypotheses each belongs to its half and bounds every number in that half.

  If $a≥b$, return $a$. It is in the original list. It bounds the first half directly and the second because each entry there is at most $b≤a$. The case $b>a$ works with roles exchanged. Thus the result is a largest entry.
]

#plate[
  #image("../art/induction-maximum.svg", width: 92%, alt: "On the left, compare four to one and eight to five before comparing the winners. On the right, compare the current winner to each successive entry.")
][Read down from the four inputs. The two comparison trees return the same entry, even though one has more levels.]

A split need not be balanced. Any two nonempty parts work. The proof used only that their sizes are smaller and their contents account for the full list.

#practice[
+ Trace the procedure on $[3,9,1,9,7]$, splitting after the first two entries. What happens when the final comparison ties?
+ Why might allowing an empty half lead to a call that never finishes?
+ Count comparisons, with zero for a singleton. Prove every permitted split plan uses exactly $n-1$ comparisons.
+ To return the first occurrence of a maximum, split only into consecutive left and right blocks. What extra rule is needed? Explain by induction.
][
+ The left block returns 9. The right can split into $[1]$ and $[9,7]$, giving 9 as well. Either final choice has value 9. The present specification asks only for the value.
+ The other half could be the entire original list, so the size might never decrease. The procedure also has no answer specified for an empty list.
+ For one entry, zero works. If the parts have sizes $a,b≥1$ with $a+b=n$, their comparison counts by induction are $a-1$ and $b-1$. Add one to compare their results, obtaining $a+b-1=n-1$.
+ Carry the original position along with the value and choose the left result on equal values. Each part supplies its own first maximum by the hypothesis. In a tie the left one precedes all positions in the right part. Unequal values force the winning part. A singleton starts the argument.
]

= Two changing indices

A grid of numbers has an infinite row for each whole number $m$. An entry is also labeled by a column $n≥0$. To define a new entry we might use one earlier in its row or one from the row above. Moving up can send us to a much later column.

#plate[
 #table(columns:6,[Row],[0],[1],[2],[3],[$…$],
 [0],[0],[1],[2],[3],[$…$],
 [1],[2],[3],[4],[5],[$…$],
 [2],[6],[7],[8],[9],[$…$],
 [3],[12],[13],[14],[15],[$…$])
][Start row zero with $A(0,n)=n$. To start row $m+1$, read column $2m+2$ of row $m$. Within each new row, add one at every step.]

The rules in symbols are
$ A(0,n)&=n, \
  A(m+1,0)&=A(m,2m+2), \
  A(m+1,n+1)&=A(m+1,n)+1. $
The sum of the coordinates can grow when going back to a previous row. For example, $A(3,0)$ needs $A(2,6)$. Comparing first by row, then by column, always leads to an earlier pair.

#idea[Lexicographic order][
  A pair $(a,b)$ comes before $(m,n)$ when $a<m$, or when $a=m$ and $b<n$. Any nonempty set of whole-number pairs has a first pair in this order. Take the smallest first coordinate present and then the smallest second coordinate in that row.
]

#pagebreak(weak:true)
== One induction inside another

The first column suggests $A(m,0)=m(m+1)$. The other columns then suggest $A(m,n)=m(m+1)+n$. Let the outer claim $P(m)$ be this identity for *every* column in row $m$.

#plate[
  #image("../art/induction-grid.svg", width: 90%, alt: "Row two contains six through twelve. Its value in column six is twelve. Row three begins at twelve and continues to thirteen and fourteen.")
][The long arrow starts the new row. The short arrows keep the row going.]

#worked[Prove the whole grid][
  At row zero the rule gives $A(0,n)=n$, as required. Suppose $P(m)$ holds. At the start of the next row,
  $ A(m+1,0)&=A(m,2m+2) \
    &=m(m+1)+2m+2=(m+1)(m+2). $
  Now use induction on $n$ within this row. We have the base at zero. If $A(m+1,n)=(m+1)(m+2)+n$, adding one gives the formula for column $n+1$. Thus the entire new row is correct.

  The outer induction now gives every row and column.
]

#practice[
+ Evaluate $A(4,0)$ by going back a row and check it against the formula.
+ Why would knowing only the first entry of row $m$ leave a gap in the displayed step if we did not also analyze how the row grows?
+ Replace the start rule by $B(m+1,0)=B(m,3)$, keeping row zero and the within-row rule. Derive and prove a closed form.
+ On pairs of integers that may be negative, is the lexicographic order still a well-order? Give a counterexample if needed.
][
+ The start uses $A(3,8)=12+8=20$. The formula at $(4,0)$ gives $4·5=20$.
+ The construction asks for column $2m+2$ in the earlier row. The first entry by itself does not state its value. The stronger outer statement covers that column immediately.
+ The answer is $B(m,n)=3m+n$. Row zero holds by definition. If the formula holds throughout row $m$, the next start is $3m+3$. Each within-row move adds one, giving $3(m+1)+n$ by induction on $n$. This proves the next row.
+ No. The set of all pairs $(0,n)$ for integer $n$ has no first pair. Decreasing $n$ by one always produces an earlier member.
]

= Past every finite step

Imagine a line of positions labeled first by all the whole numbers, then by a new position $ω$, then by $ω+1$, $ω+2$, and so on. The symbol $ω$ marks the first place after the entire first block. There is no last whole number just before it.

#plate[
  #table(columns:2,align:left,
  [Positions],[Earlier positions available],
  [$0$],[None],
  [$n+1$],[$0,…,n$],
  [$ω$],[All whole numbers],
  [$ω+1$],[All whole numbers and $ω$])
][The first position of the second block is new. Repeating a finite move from zero never arrives there.]

This order is a *well-order*, a linear order in which each nonempty subset has a least element. If a subset contains a whole number, take the least such number. Otherwise all its members are in the second block. Take $ω+j$ with the least available $j$. This covers both possibilities.

#idea[Transfinite induction][
  Let a claim $P(x)$ be given at every position of a well-order. For each $x$, show that if $P(y)$ holds for every $y$ earlier than $x$, then $P(x)$ holds. The claim follows everywhere. A first failure would have every earlier case true and so could not fail.
]

There is no exception at the very first position. Since it has no earlier positions, the step there requires us to prove the first claim outright. At a *limit position* such as $ω$, earlier positions exist but there is no immediate predecessor.

#pagebreak(weak:true)
== Watch the limit rule

Let real values $b$ be assigned along the two blocks. Put $b_0=0$. At each successor take half the sum of the preceding value and one. At $ω$, set $b_ω$ equal to the least upper bound of all earlier values. A least upper bound is the smallest real number at least as large as all the numbers in question.

#worked[Prove $0≤b_x≤1$ throughout][
  The first value lies in the interval. At a successor, the average of a value in the interval with one remains in the interval. At $ω$ every earlier value is at most one by hypothesis. Thus one is an upper bound, so the least upper bound is at most one. It exists by completeness of the real numbers, since the earlier values form a nonempty bounded set. It is at least $b_0=0$. These cases cover every position.
]

Induction is a rule of proof. Specifying a sequence at a limit also requires a *definition*. The successor instruction could leave several possible values at $ω$ if we omitted the least-upper-bound rule.

#practice[
+ Give a property of these positions that holds at zero and passes from each position to its immediate successor but fails at $ω$.
+ Compute $b_1,b_2,b_3$. Prove $b_n=1-2^(-n)$ for every finite $n$.
+ Show $b_ω=1$. You may use that for every $ε>0$ some positive integer exceeds $1/ε$.
+ Is the usual order on the positive fractions a well-order? How does this affect the first-failure proof?
][
+ “The position lies in the first block” works. A successor of any whole number is another whole number. The condition fails at the start of the second block.
+ The values are $1/2,3/4,7/8$. At zero the formula gives zero. If it holds at $k$, the new average is $(1-2^(-k)+1)/2=1-2^(-(k+1))$. This covers all finite indices.
+ One bounds the sequence. For any smaller candidate $u$, take $ε=1-u$ and choose $n>1/ε$. Since $2^n≥n+1>1/ε$, we have $b_n=1-2^(-n)>u$. Therefore no smaller value is an upper bound.
+ No. Each positive fraction $q$ has the smaller positive fraction $q/2$. A nonempty set of failures might have no first member, so well-order induction in this order is unavailable.
]

= The missing square

Return to a floor of square cells. One cell is occupied by a post and must remain uncovered. Our only tile is an L made of three cells, a two-by-two square with one corner missing. We can rotate the tile. A legal repair covers every available cell exactly once without crossing the edge of the floor.

#plate[
 #image("../art/induction-repair.svg",width:53%,alt:"An eight by eight floor with the cell in row three and column two missing. Twenty-one L tiles cover every remaining cell. The central tile covers one inner corner in each quadrant except the upper left.")
][An eight-by-eight repair. The cross marks the post. Trace the orange L touching the center, then inspect the four smaller squares.]

Try a two-by-two floor and then a four-by-four floor. The pattern suggests the theorem that every square of side $2^n$ with one cell unavailable admits a repair, for every positive integer $n$.

== Strengthen before splitting

A repair for a post at the top left can be rotated to handle any corner. What about the post in the drawing? Even after cutting the floor into quarters, it lies inside its quarter, away from every corner. Our induction hypothesis must let the post occupy any cell.

#pagebreak(weak:true)
== Turn one missing cell into four

#worked[Proof and construction][
  The claim $P(n)$ covers *every* possible missing cell in a square of side $2^n$. For $n=1$ one L fits around any post.

  Assume $P(k)$ and take a square of side $2^(k+1)$ with one unavailable cell anywhere. Divide it into four squares of side $2^k$. Exactly one contains the post.

  The four central cells form a two-by-two square, with one in each quarter. Place an L over the three central cells in the quarters without the post. Each quarter now has exactly one unavailable cell, either the original post or a cell occupied by this central L.

  Apply $P(k)$ to each quarter. The new tilings use only available cells, lie in disjoint quarters and avoid the central tile. They fill everything except the post. This establishes $P(k+1)$.
]

The construction gives a second proof of its own tile count. At every split there is one new tile and four smaller repairs. We can compare the count with an area calculation to catch an omitted piece.

#practice[
+ Use area to predict the number of L tiles at sides 2, 4, 8 and 16. Give the formula for side $2^n$.
+ Verify the formula by induction from $T_1=1$ and $T_(n+1)=4T_n+1$.
+ For a four-by-four square with post at row 2, column 3, list the three cells of the central L. Describe the remaining work.
+ Why is an induction step that assumes only a post at a corner poorly suited to a post at an arbitrary position in the larger floor?
+ Suppose a different square has side six. Use area to decide whether this method could be extended to cover every size.
][
+ The floor contains $(2^n)^2=4^n$ cells. Leave one and divide by three cells per tile. This gives $T_n=(4^n-1)/3$, hence 1, 5, 21 and 85.
+ At one $(4-1)/3=1$. Assuming the formula at $k$, the recurrence gives
  $ T_(k+1)=(4(4^k-1))/3+1=(4^(k+1)-1)/3. $
  This proves the formula for the recursive tilings.
+ The missing cell is in the upper right quarter. Place the L at $(2,2),(3,2),(3,3)$ in row-column order. Each smaller two-by-two square has three cells left. Fit one L in each, for five in total.
+ The old post might lie anywhere inside its quarter, even away from every corner. The restricted hypothesis would have no conclusion for that quarter. The universal location in $P(k)$ solves exactly this problem.
+ Six squared minus one gives 35 cells, which is not divisible by three. Every L covers three, so no repair exists for that size. The powers-of-two theorem has a genuine restriction.
]
