#import "../press.typ": *
#show: course.with("proof", 14, 18, [Two squares are missing from a chessboard. Can a drawing prove that no arrangement of tiles will work?])
#start[Expand brackets, solve simple equations and use fractions. You know the area of a rectangle and the difference between an integer and a real number.][Turn evidence into a precise claim, choose a proof strategy, explain each inference, and test a proposed proof for missing cases.]
#import "../harbor.typ": graphic

#let board(n,holes:(),tint:false,path:false,width:52%)={
 let size=n*26
 let sq(x,y)={
   let empty=(x,y) in holes
   let fill=if empty {"white"}else if tint and calc.even(x+y) {"#598d93"}else{"#eaf3ef"}
   let edge=if empty {"#c5cfd2"} else {"#253d48"}
   let cross=if empty {"<path stroke='#ac4821' d='M6 6L20 20M20 6L6 20' stroke-width='2'/>"}else{""}
   ("<g transform='translate("+str(x*26+2)+" "+str(y*26+2)+")'><rect width='26' height='26' fill='"+fill+"' stroke='"+edge+"' stroke-width='1'/>"+cross+"</g>")
 }
 let cells=range(n).map(y=>range(n).map(x=>sq(x,y)).join("")).join("")
 let walk=""
 if path {
   let turns=range(n).map(y=>"H"+str(if calc.even(y){size - 11}else{41})+(if y < n - 1 {"v26"}else{""})).join("")
   walk="<path d='M15 15"+turns+"H15Z' stroke='#9e3516' stroke-width='3.3'/>"
 }
 graphic(size+4,size+4,cells+walk,"A "+str(n)+" by "+str(n)+" grid, with "+str(holes.len())+" squares removed."+(if path{" A cycle visits every square."}else{""}),width:width)
}

= What would count as a proof?

Cut a domino from squared paper. It covers exactly two squares sharing an edge. You may turn it. Now remove two opposite corners from a four-by-four board.

#plate[#board(4,holes:((0,0),(3,3)),width:40%)][Crossed squares are missing. Cover every other square exactly once, with no part of a domino outside the board.]

Try to place seven dominoes. If you succeed, your arrangement settles the question. If you get stuck, what have you shown? A different first move might lead to a different outcome. Keep the board. We will return to it with a way to consider every arrangement at once.

#idea[First identify the claim][
  An *existence* claim asks for at least one example. A *universal* claim covers every object in a stated domain. To disprove a universal claim, give a counterexample that really belongs to the domain and really violates the proposed conclusion.
]

“Every board with an even number of squares can be tiled” is a conjecture, a claim proposed for investigation. A proof would have to cover boards of every allowed shape. To make the question precise, we must say whether a board can have holes or disconnected pieces.

#pagebreak(weak:true)
== A pattern that eventually fails

Consider $p(n)=n^2+n+11$ for integers $n≥0$. A prime number is an integer greater than one whose only positive divisors are one and itself.

#plate[
 #table(columns:8,[$n$],[0],[1],[2],[3],[4],[5],[6],
 [$p(n)$],[11],[13],[17],[23],[31],[41],[53])
][The first seven results are prime. Does the pattern persist?]

#worked[Look where the expression changes structure][
  The constant is eleven. At $n=11$, every term is a multiple of eleven. We get $121+11+11=143=11·13$. This one input refutes the claim that $p(n)$ is always prime. We need never find the very first failure to disprove “always.”
]

A *proof* is an argument establishing a claim from definitions, stated assumptions and already justified results. A proved result may be called a theorem. A smaller result used on the way is often called a lemma. An immediate consequence of a result is a corollary.

#practice[
+ Refute “every positive integer that ends in 3 is prime.” Make sure your example meets the hypothesis.
+ An even number of squares is necessary for a domino tiling. Give a proof in one sentence.
+ Establish that some rectangle of area 14 can be tiled. Describe a layout someone else can check.
+ A friend checks a rule on every integer from 1 to 20. When could that be a complete proof? When would it leave a gap?
][
+ $33=3·11$ is positive, ends in 3 and has a divisor besides 1 and itself. All the required checks hold.
+ A tiling with $d$ dominoes covers exactly $2d$ squares, an even number, since the pieces cover two each without overlap.
+ Use a $2 × 7$ rectangle. Stand one domino in each of the seven columns. The columns are disjoint and fill the rectangle.
+ It proves the rule on a domain consisting of precisely those twenty integers, if every calculation is justified. A claim about all positive integers still needs a reason covering the remaining inputs.
]

= Write down what the words give you

Suppose two odd integers are added. Why is their sum even? A drawing with dots in pairs suggests an explanation. Each odd collection has a spare dot. The two spare dots form one more pair.

#plate[
 #graphic(340,92,"<g stroke='#126461' fill='#e4f3ef'><rect x='10' y='8' width='46' height='30' rx='15'/><rect x='64' y='8' width='46' height='30' rx='15'/><rect x='10' y='54' width='46' height='30' rx='15'/><rect x='64' y='54' width='46' height='30' rx='15'/><rect x='118' y='54' width='46' height='30' rx='15'/></g><g fill='#126461' stroke='none'><circle cx='23' cy='23' r='6'/><circle cx='43' cy='23' r='6'/><circle cx='77' cy='23' r='6'/><circle cx='97' cy='23' r='6'/><circle cx='23' cy='69' r='6'/><circle cx='43' cy='69' r='6'/><circle cx='77' cy='69' r='6'/><circle cx='97' cy='69' r='6'/><circle cx='131' cy='69' r='6'/><circle cx='151' cy='69' r='6'/></g><rect x='197' y='8' width='30' height='76' rx='15' stroke='#a24423'/><circle cx='212' cy='23' r='6' fill='#a24423' stroke='none'/><circle cx='212' cy='69' r='6' fill='#a24423' stroke='none'/><g fill='#173642' stroke='none' font-size='16' font-family='DM Sans 9pt'><text x='256' y='29'>2 × 2 + 1</text><text x='256' y='75'>2 × 3 + 1</text></g>","Five dots in two pairs with one spare, seven dots in three pairs with one spare. The two spare dots form a vertical pair.",width:85%)
][Five and seven illustrate the argument. Our proof will also include negative odd numbers.]

A *direct proof* begins by assuming the hypotheses and works forward. An integer is even if it equals $2k$ for some integer $k$. It is odd if it equals $2k+1$ for some integer $k$. Every integer has exactly one of these forms, according to its remainder upon division by two.

#worked[Theorem. The sum of two odd integers is even.][
  Let $a$ and $b$ be arbitrary odd integers. Write $a=2m+1$ and $b=2n+1$ for integers $m,n$. Then
  $ a+b = 2m+1+2n+1 = 2(m+n+1). $
  Because $m+n+1$ is an integer, this is twice an integer. By definition $a+b$ is even.
]

Notice the two letters $m$ and $n$. Using $2m+1$ for both numbers would quietly require $a=b$. We also gave a reason for the last inference. The factor inside the parentheses must be an integer.

#pagebreak(weak:true)
== A pattern for divisibility

Write $d ∣ a$, read “$d$ divides $a$,” when $a=d k$ for some integer $k$. We will use positive integer divisors. To prove divisibility, produce the integer $k$. To use a divisibility hypothesis, give such an integer a name.

#worked[Build a useful lemma][
  Suppose $d ∣ a$ and $d ∣ b$. For any integers $r,s$, the number $r a+s b$ is divisible by $d$. Indeed, write $a=d u$ and $b=d v$. Then
  $ r a+s b=d(r u+s v). $
  The quantity in parentheses is integral. This proves the lemma.

  A corollary is that a common positive divisor of consecutive integers $n,n+1$ must be 1. The lemma says it divides $(n+1)-n=1$.
]

#practice[
+ Prove that the sum of an even integer and an odd integer is odd. Point to the integer required by the definition.
+ Prove the product of two odd integers is odd.
+ If $6 ∣ a$ and $6 ∣ b$, prove $6 ∣ (5a-2b)$ in two ways, once by expansion and once by citing the lemma.
+ If a positive integer divides both $n$ and $n+4$, which values can it have? Show every candidate actually occurs for some $n$.
][
+ Write the integers as $2u$ and $2v+1$. The sum $2(u+v)+1$ uses the integer $u+v$, so it is odd.
+ Expand $(2u+1)(2v+1)=2(2u v+u+v)+1$. The bracket is an integer, establishing the required form.
+ Write $a=6u$ and $b=6v$, obtaining $5a-2b=6(5u-2v)$. Or use the lemma directly with $d=6$, $r=5$ and $s=-2$.
+ Subtract the two numbers to see that the divisor divides four. Its possible positive values are 1, 2 and 4. Taking $n=4$ makes all three common divisors of 4 and 8.
]

= Work from a failed conclusion

We want to prove that if the square of an integer is even, the integer is even. Beginning with $n^2=2k$ and taking a square root gives $|n|=sqrt(2k)$. That expression has not exposed a factor of two in $n$.

Instead ask what happens when the desired conclusion fails. An integer that fails to be even is odd. We know how to write an odd number. We also know what happens to a product of odd numbers.

#plate[
 #table(columns:3,align:left,
 [Direction],[Given],[Show],
 [Original],[$n^2$ even],[$n$ even],
 [Contrapositive],[$n$ odd],[$n^2$ odd],
 [Converse],[$n$ even],[$n^2$ even])
][The first two claims have the same failure case. The last requires its own proof.]

#worked[The square lemma][
  Assume $n$ is odd. Since a product of two odd numbers is odd, $n dot n$ is odd. Therefore an even square is impossible for odd $n$. Every integer whose square is even must be even.
]

In general, a statement “if $P$, then $Q$” fails exactly when $P$ holds and $Q$ fails. Its *contrapositive*, “if $Q$ fails, then $P$ fails,” has exactly that same forbidden situation. Proving either establishes the other.

#pagebreak(weak:true)
== Keep the direction visible

The *converse* interchanges the premise and the conclusion. Sometimes the converse happens to be true. If $n=2u$, then $n^2=4u^2=2(2u^2)$, so the converse in the table holds. Other converses fail.

#worked[One true direction][
  Suppose $a,b$ are integers and $a b$ is odd. We claim both factors are odd. If either factor were even, say $a=2k$, then $a b=2(k b)$ would be even. The same computation works with $b$ even. This proves the claim by contraposition.

  For comparison, from the evenness of $a b$ it would be too strong to conclude that both factors are even. The product $2·3$ is even.
]

#idea[Negate a compound conclusion carefully][
  “Both are odd” fails when at least one is even. “At least one is odd” fails only when both are even. Before starting a contrapositive proof, write the negation in full.
]

#practice[
+ Write the contrapositive of “If $3 ∣ n$, then $3 ∣ n^2$.” Give a direct proof of the original.
+ Prove that if $a+b$ is odd, at least one of $a,b$ is odd.
+ A student claims that if $4 ∣ n^2$ then $4 ∣ n$. Test the claim and give a correct weaker conclusion.
+ Prove that if $x^2 > 9$ for a real number $x$, then $x>3$ or $x < -3$. State the failed conclusion first.
][
+ If three fails to divide $n^2$, it fails to divide $n$. For the direct proof, $n=3k$ gives $n^2=3(3k^2)$.
+ If neither were odd, both would be even. Write $a=2u$ and $b=2v$. Their sum $2(u+v)$ would be even. This proves the contrapositive.
+ Take $n=2$. Four divides its square but fails to divide two. A correct conclusion is $2 ∣ n$ because the square must be even and the square lemma applies.
+ Failure means $-3 ≤ x ≤ 3$, so $|x|≤3$. Squaring these nonnegative quantities gives $x^2≤9$. The contrapositive proves the claim.
]

= Make two facts collide

To prove a statement by *contradiction*, assume its negation and use justified steps to obtain an impossibility. A contradiction can be two statements that directly oppose each other or a single impossible result, such as $0=1$. The temporary assumption is then rejected.

#worked[There is no greatest integer][
  Suppose a greatest integer $g$ exists. Then every integer is at most $g$. But $g+1$ is an integer, so $g+1≤g$. Subtracting $g$ gives $1≤0$. This is impossible. Hence no greatest integer exists.
]

== A length without a fraction

A square with sides of length one has diagonal $sqrt(2)$ by the Pythagorean theorem. Can the diagonal be written as a ratio of integers? A real number is *rational* if it equals $p/q$ with integers $p,q$ and $q≠0$. We may take $q>0$ by changing both signs if necessary.

#plate[
  #image("../art/proof-length.svg", width: 82%, alt: "An arc centered at zero rotates the diagonal of the unit square onto the number line between one and two.")
][The dashed arc has radius $sqrt(2)$. Its endpoint gives an exact length even before we ask about fractions.]

If a fraction exists, one exists in lowest terms. Start with any representation and divide out a common factor greater than one whenever possible. Each division reduces the positive denominator. It can decrease only finitely many times.

#idea[Make the contradiction possible][
  Choosing lowest terms gives us something definite to contradict. Showing that some fraction can be simplified would be entirely ordinary. Showing that a fraction already in lowest terms has a common factor is impossible.
]

#pagebreak(weak:true)
== Why the square root of two is irrational

#worked[Proof][
  Assume $sqrt(2)=p/q$ in lowest terms with $q>0$. Squaring and multiplying by $q^2$ gives $p^2=2q^2$. Thus $p^2$ is even. By the square lemma $p$ is even, so $p=2k$ for an integer $k$.

  Substitute and simplify.
  $ 4k^2=2q^2, quad q^2=2k^2. $
  The square lemma now makes $q$ even too. Both $p$ and $q$ have the common factor two, contradicting lowest terms. Thus $sqrt(2)$ is irrational.
]

Our conclusion did not come from inspecting the digits of an approximation. The assumption of an exact fraction supplied the two integers to which the earlier lemma applied.

#practice[
+ Show by contradiction that there is no smallest positive rational number. Check that the smaller number you produce is rational.
+ In the square-root proof, why would choosing $p=2k$ before establishing evenness be a gap?
+ Prove that $3+sqrt(2)$ is irrational. You may use the fact just proved.
+ Try the same calculation for $sqrt(4)$. At what stage does the contradiction disappear?
+ A proof assumes $x$ is the largest real number below one, then offers $x+1$ as a larger example. Repair it.
][
+ Suppose $r=p/q>0$ is smallest. Then $r/2=p/(2q)$ is a positive rational smaller than $r$, which contradicts minimality.
+ The form $2k$ with integer $k$ is precisely the assertion that $p$ is even. The equality $p^2=2q^2$ first establishes evenness of its square. The lemma connects the two.
+ If $3+sqrt(2)=p/q$, subtracting three would give $sqrt(2)=(p-3q)/q$, a rational number. That contradicts the theorem.
+ We obtain $p^2=4q^2$ and may write $p=2k$. Substitution gives $k^2=q^2$, which leaves $q$ free to be odd. The fraction $2/1$ works.
+ The new number must still be below one. Take $(x+1)/2$. It exceeds $x$ by $(1-x)/2>0$ and is below one by the same amount, contradicting maximality.
]

= Divide the possibilities

When a hypothesis comes in several forms, a proof by cases lets each form have its own argument. The important work is to establish that the cases cover every possibility. Overlap is harmless for deduction, though it needs care when counting.

#worked[The product of neighbors][
  For any integer $n$, the product $n(n+1)$ is even.

  *Case 1.* If $n=2k$, then $n(n+1)=2(k(n+1))$.

  *Case 2.* If $n=2k+1$, then $n+1=2(k+1)$, so $n(n+1)=2(n(k+1))$.

  Both bracketed factors are integers. Every integer is even or odd, so the two cases finish the proof.
]

== Choose cases to suit the target

To understand the possible remainders of a square upon division by three, classify the input by its own remainder. Every integer can be written $3k+r$ with $r=0,1$ or $2$. This includes negatives, for example $-1=3(-1)+2$.

#plate[
 #table(columns:3,[$n$],[$n^2$],[Remainder],
 [$3k$],[$9k^2$],[0],
 [$3k+1$],[$9k^2+6k+1$],[1],
 [$3k+2$],[$9k^2+12k+4$],[1])
][The last 4 contributes one multiple of three and a remainder of one. A square never leaves remainder two.]

#pagebreak(weak:true)
== Use an earlier case split as a lemma

Any equation $x^2=3y+2$ is impossible in integers by the table. We can now cite this conclusion without opening all three cases again. This frees us to put the new reasoning in the foreground.

#worked[An irrational length revisited][
  If $3 ∣ n^2$, the table forces $3 ∣ n$. Assume $sqrt(3)=p/q$ in lowest terms, $q>0$. Then $p^2=3q^2$. By the table $p=3k$ for an integer $k$. Substitution gives $q^2=3k^2$, so the table gives $3 ∣ q$ as well. This contradicts lowest terms.
]

#idea[Where did the case go?][
  When dividing a real-number problem into $x>0$ and $x<0$, remember zero. A case is safe to omit only if a stated assumption or proved fact excludes it.
]

#practice[
+ Use even and odd cases to show that the square of any integer leaves remainder zero or one after division by four.
+ Prove that among three consecutive integers at least one is divisible by three. Then explain why their product is divisible by six.
+ A student thinks $|x|>x$ for every real $x$. Give the exact cases of equality and strict inequality.
+ Show there are no integers $x,y$ for which $x^2+y^2=4k+3$ for some integer $k$.
][
+ For $n=2u$ the square is $4u^2$. For $n=2u+1$ it is $4(u^2+u)+1$. These forms cover all integers.
+ If the first integer has remainder 0, 1 or 2, then respectively the first, third or second is divisible by three. There is also an even number. If these factors are different, their product has a factor six. If the multiple of three is itself even, write it as $3k$. Then $k$ must be even, since odd times odd is odd. Thus $3k$ is a multiple of six.
+ For $x≥0$, $|x|=x$. For $x<0$, $|x|=-x$ and the difference from $x$ is $-2x>0$. Equality includes zero.
+ Each square has remainder zero or one modulo four. The sum of two such remainders is 0, 1 or 2. None gives the required 3.
]

= Two directions, two jobs

Consider this claim about integers $a,b$.

#idea[The parity test][
  The sum $a+b$ is even if and only if $a$ and $b$ have the same parity. “Same parity” means that both are even or both are odd.
]

The words *if and only if* connect two claims. Write the two directions separately, using full sentences. Starting each proof by naming its own assumption helps to prevent an argument from silently using the conclusion.

#worked[From the sum to the addends’ parities][
  Assume the sum is even. If the two integers had different parity, we could write them as $2u$ and $2v+1$ in some order. Their sum $2(u+v)+1$ would be odd, a contradiction. They must have the same parity.
]

#worked[From parity to the sum][
  Assume the integers have the same parity. If they are both even, $a+b=2u+2v=2(u+v)$. If both are odd, the lemma from Lesson 2 gives an even sum. These are all the cases.
]

Sometimes the two directions call for different tools. Here we used contradiction in the first and a case split in the second. A symmetrical sentence can hide quite different amounts of work.

#pagebreak(weak:true)
== When a chain runs both ways

A chain of reversible steps can prove both directions at once. For real $x$,
$ 3x+2=11 ⇔ 3x=9 ⇔ x=3. $
We can subtract two or add it back. We can divide by three or multiply by it. Each arrow can be read in either direction.

#worked[Why a candidate can be spurious][
  Solve $sqrt(x+2)=x$. An answer must satisfy $x≥0$. Squaring gives $x+2=x^2$, or $(x-2)(x+1)=0$. The candidates are 2 and $-1$.

  Since the square root is nonnegative, the second candidate is impossible. For $x=2$, the left side is $sqrt(4)=2$. We have proved both that any solution must be two and that two is a solution.
]

#plate[
  #image("../art/proof-candidates.svg", width: 98%, alt: "The line y equals x meets the upper square-root graph at (2,2). The point (−1,−1) lies on the added lower branch.")
][Squaring admits the dashed branch. Its intersection with the line accounts for the extra candidate.]

#practice[
+ For real $x$, prove $x^2=1$ if and only if $x=1$ or $x=-1$.
+ Show that an integer $n$ is odd exactly when $n^2$ is odd. Identify the result you need in each direction.
+ Find every real solution of $sqrt(2x+3)=x$. Identify a candidate lost on the return check.
+ A proposed equivalence is $a b=a c ⇔ b=c$. For real numbers, identify the valid direction and repair the other.
][
+ Subtract one and factor to obtain $(x-1)(x+1)=0$. In the reals a product vanishes only if a factor vanishes, giving the two candidates. Conversely, squaring either candidate gives one.
+ Odd times odd is odd, so odd $n$ gives an odd square. Conversely, even $n$ gives an even square by writing $n=2u$. Its contrapositive gives the reverse direction.
+ Squaring gives $x^2-2x-3=(x-3)(x+1)=0$. The candidates are 3 and $-1$. Three works since $sqrt(9)=3$, while $sqrt(1)=1$ excludes $-1$.
+ Equal $b,c$ give equal products for any $a$. When $a=0$, equal products hold even for $b≠c$. Require $a≠0$ to cancel it in the other direction.
]

= Find the equality case

We want to know how large a rectangle can be with a fixed boundary length. Before optimizing, let us prove a statement about two real numbers. Squares are always nonnegative. What square will tell us something about $a b$ and $a^2+b^2$?

#worked[Discover an inequality by subtraction][
  We suspect $a^2+b^2≥2a b$. Compare the proposed larger quantity with the smaller by subtraction.
  $ (a^2+b^2)-2a b=(a-b)^2≥0. $
  This proves the claim. We can say more. Equality requires $(a-b)^2=0$, which happens exactly when $a=b$.
]

The equality case is often the answer to the original question. For side lengths $a,b>0$, we can rearrange the same square into
$ (a+b)^2-4a b=(a-b)^2≥0. $
Thus the area $a b$ is at most $(a+b)^2/4$.

#plate[
 #table(columns:4,[Sides],[Perimeter],[Area],[Gap from 25],
 [1 and 9],[20],[9],[16],
 [3 and 7],[20],[21],[4],
 [5 and 5],[20],[25],[0])
][The table suggests a maximum. The square identity proves the upper bound for every pair of positive real side lengths.]

#pagebreak(weak:true)
== A bound and a construction

#worked[The biggest rectangle with perimeter 20][
  A rectangle with perimeter 20 has $2(a+b)=20$, so $a+b=10$. The area bound gives $a b ≤ 10^2/4=25$. The square with side 5 satisfies the constraint and has area 25, so the bound is attained. Equality demands $a=b$, hence there are no other side lengths achieving it.
]

#plate[
  #image("../art/proof-perimeter.svg", width: 89%, alt: "A one by nine strip, a three by seven rectangle and a five by five square have equal perimeter.")
][Trace the same twenty boundary units on each grid, then compare the numbers of unit squares inside.]

An upper bound alone may be too large. Every such area is also at most 30, but there is no example with area 30. A maximum proof needs an admissible example and an argument that nothing exceeds it.

#idea[Protect the sign][
  If you multiply an inequality by a positive number, its direction stays the same. A negative multiplier reverses the direction. A zero multiplier erases the distinction. When the sign is unknown, first establish it or split into cases.
]

#practice[
+ Prove $x^2+6x+11≥2$ for all real $x$. When is equality possible?
+ A rectangle has perimeter 36. Give its greatest possible area and all side lengths that attain it.
+ For $t>0$, prove $t+1/t≥2$. Why do we need the hypothesis?
+ A rectangle has positive integer sides and perimeter 22. The area bound gives $30.25$. Find the true maximum and justify it.
][
+ Subtract two to obtain $(x+3)^2≥0$. Equality holds only at $x=-3$, and substitution confirms the value two.
+ The side sum is 18, so the area is at most $18^2/4=81$. The square with sides 9 and 9 attains it, and equality in the square identity forces equal lengths.
+ Subtract two to get $(t-1)^2/t$. This is nonnegative because the denominator is positive. At $t=-1$ the proposed inequality fails, and at zero the expression is undefined. Equality occurs at one.
+ Integer side lengths give integer area, so an upper bound of 30.25 forces area at most 30. The sides 5 and 6 sum to 11 and achieve area 30.
]

= When a picture carries a proof

A drawing can show how to rearrange pieces. To make it a proof we need to say why the pieces fit, why they cover the claimed region, and which parts of the argument work when we change the dimensions.

Take a right triangle with positive legs $a,b$ and hypotenuse $c$. Arrange four identical copies in a square of side $a+b$. Each outside corner gets the right angle of one triangle. On each outer edge one length $a$ meets one length $b$.

#plate[
 #graphic(254,237,"<rect x='24' y='15' width='200' height='200' fill='#d8eee8'/><path d='M99 15L224 90 149 215 24 140Z' fill='#fff'/><path d='M99 15l-5 8 8 5 5-8' stroke='#a24423'/><g stroke='none' fill='#173642' font-size='13.5' font-family='DM Sans 9pt'><text x='58' y='12'>a</text><text x='158' y='12'>b</text><text x='230' y='56'>a</text><text x='230' y='159'>b</text><text x='183' y='231'>a</text><text x='83' y='231'>b</text><text x='9' y='178'>a</text><text x='9' y='79'>b</text><text x='154' y='68'>c</text><text x='117' y='122'>c²</text></g>","Four identical right triangles in the corners of a larger square leave a central tilted square of side c.",width:56%)
][The four sloping sides are hypotenuses. An angle check is still needed.]

The two acute angles of a right triangle add to $90°$. At each meeting point on an outer edge, the two adjacent acute angles occupy $90°$ together. The rest of the straight angle is also $90°$. Thus the central quadrilateral has four right angles as well as four sides of length $c$. It really is a square.

#pagebreak(weak:true)
== Account for every piece

#worked[The Pythagorean theorem][
  The large square is partitioned into four triangles with disjoint interiors and the middle square. The areas must add, giving
  $ (a+b)^2=4(a b)/2+c^2. $
  Expanding the left side and simplifying the right gives
  $ a^2+2a b+b^2=2a b+c^2. $
  Canceling the same term on both sides yields $a^2+b^2=c^2$.
]

The illustration shows one particular shape. The proof used the right angle, the equal copies and the lengths of the sides. Those facts are true for any right triangle. If the original triangle were tilted or stretched to different positive leg lengths, the same construction with the new copies would work.

#idea[Check the logical order][
  We used the triangle area formula and the angle sum of a triangle. Derive those independently if proving this theorem from earlier geometry. Using the Pythagorean theorem itself to establish the middle area would make the reasoning circular.
]

#practice[
+ Use the construction with $a=3$, $b=4$. Give the three areas involved and recover the hypotenuse.
+ Why is “all four sides have length $c$” alone insufficient to establish the middle area is $c^2$?
+ If $a=b=1$, what does the picture prove about the diagonal of a unit square?
+ A student draws just two of the four triangles and claims the uncovered area still equals $c^2$. Calculate the excess.
][
+ The outside area is 49. Four triangles together use $4·6=24$. The central area is 25, so the positive hypotenuse is five.
+ A rhombus has four equal sides but may have a height smaller than its side. Its area is base times height. The right-angle check makes the height exactly $c$.
+ The hypotenuse joins opposite corners of a unit square. Its square is $1^2+1^2=2$, so its positive length is $sqrt(2)$.
+ The uncovered part now includes the two missing triangles. Together their area is $2(a b)/2=a b$. The uncovered area is $c^2+a b$.
]

= Prove something exists

Thirteen people choose a month for their birthday party. Each person chooses exactly one of the twelve months. Can we be certain two people choose the same month without knowing any choices?

#worked[The pigeonhole principle][
  If every month were chosen by at most one person, the twelve months would account for at most twelve people. We have thirteen, a contradiction. Some month is chosen at least twice.
]

The same reasoning says that if $N$ objects are placed into $k$ boxes, where $k≥1$, and $N>k r$ for a nonnegative integer $r$, some box holds at least $r+1$. If every box held at most $r$, all the boxes together could accommodate only $k r$.

#plate[
 #table(columns:6,[Box],[A],[B],[C],[D],[Total],
 [At most 3 each],[3],[3],[3],[3],[12],
 [One example],[3],[4],[2],[4],[13])
][Thirteen objects in four boxes force a box with at least four. The bottom row describes one possible placement.]

This *existence proof* gives a guarantee without pointing to a particular person or month. A *constructive* solution can instead give an example or a procedure for finding one. Given a list of names and months, read it in order, keeping the first name for each month. At the first repetition, report the new name and the recorded one. Within thirteen entries this must work.

#pagebreak(weak:true)
== The boxes can be invisible

#worked[Two numbers with a useful difference][
  Pick six different integers. Prove that two have a difference divisible by five. Divide each number by five and use the remainders $0,1,2,3,4$ as boxes. Two of the six have the same remainder $r$, so we can write them as $5a+r$ and $5b+r$. Subtracting cancels $r$ and leaves $5(a-b)$.

  The bound matters. With just five integers, choose 0 through 4. Each box then has exactly one entry, so no pair works.
]

#plate[
  #image("../art/proof-remainders.svg", width: 90%, alt: "Ten, six, negative three, seventeen, thirteen and nine go into five boxes. Negative three and seventeen both have remainder two.")
][Since $-3=5(-1)+2$, it shares a box with $17$. The difference is $20$.]

#idea[Tight bounds][
  A guarantee of “at least four” is sharp when there is also a placement in which every box holds at most four. Prove the guarantee and build the example separately.
]

#practice[
+ A teacher splits 31 books among five shelves. Prove one shelf receives at least seven. Show seven is the strongest general guarantee.
+ Pick eleven integers from 1 through 20, without repetition. Prove two are consecutive by pairing the possible choices.
+ How many socks drawn from a drawer with four colors guarantee three socks of one color? Assume each color is plentiful.
+ Five points lie inside a square of side two. Prove two of the points are at distance at most $sqrt(2)$ from each other. Decide how to handle points on dividing lines.
][
+ Five shelves holding at most six would hold only 30. A distribution of 7, 6, 6, 6, 6 accounts for all 31 with at most seven per shelf.
+ Use the ten boxes ${1,2},{3,4},…,{19,20}$. Eleven distinct choices put two in one box. Those two are consecutive.
+ Eight may be two of each color. The ninth forces a third of some color since four pairs use only eight socks.
+ Divide the square into four unit squares, assigning points on boundaries to one of the neighboring squares by a fixed rule. Two points share a unit square. Their coordinate differences are each at most one in absolute value. The Pythagorean theorem bounds their distance by $sqrt(1+1)$.
]

= Count one thing twice

At a club meeting, a handshake involves two different people. Count how many times each person shakes hands. Repeated handshakes count again. Can the total reported by all the people be odd?

#plate[
 #table(columns:5,[Handshake],[Al],[Bo],[Cy],[Di],
 [Al and Bo],[1],[1],[0],[0],
 [Al and Cy],[1],[0],[1],[0],
 [Bo and Di],[0],[1],[0],[1],
 [Al and Di],[1],[0],[0],[1],
 ..([Total],[3],[2],[1],[2]).map(c => table.cell(fill:wash,c)))
][Each 1 above the shaded row records one person in one handshake. Count those 1s by rows and by columns. Use the totals to check.]

#plate[
  #image("../art/proof-handshakes.svg", width: 82%, alt: "Al meets Bo, Cy and Di. Bo also meets Di. Four line segments have eight endpoints counting repeated names.")
][Each segment touches two people. Al and Cy are the two people with odd counts.]

#worked[The handshake lemma][
  For any list of handshakes, let $H$ be their number. Write $d_i$ for the number reported by person $i$, with $n$ people in total. Every handshake row has exactly two marks. Column $i$ has $d_i$ marks. Counting the same marks gives
  $ d_1+d_2+…+d_n = 2H. $
  The total is even. This proof needs no assumption about whether every pair meets.
]

As a corollary, an even number of people report odd totals. The even reports contribute an even sum. For each odd report separate off one extra unit. The remaining parts are even, and the extras must also have an even total.

#pagebreak(weak:true)
== Count a group with a special member

A club of $n≥2$ people wants a two-person team with a captain. One plan chooses the captain first, then a partner. A second plan chooses a pair first, then its captain.

#worked[Derive the pair count][
  There are $n$ possible captains and $n-1$ partners for each. That gives $n(n-1)$ arrangements. If the number of unordered pairs is $P$, the other plan makes $2P$ arrangements. These are the same teams with the same captain choices. Hence
  $ P=(n(n-1))/2. $
  When everyone at the club shakes hands exactly once with every other person, this is also the handshake count.
]

#idea[Specify the object before counting][
  Ask whether the two counts describe exactly the same thing. A pair and a pair with one member labeled are different. The extra label explains the factor of two.
]

#practice[
+ Can five people each report three handshakes? Give a reason independent of the order of events.
+ Nine people each shake hands once with every other person. Count the handshakes by degrees and by pairs.
+ Ten students each join exactly three clubs. Every club has exactly five students. How many clubs are there?
+ A group of seven chooses a committee of three with one chair. Count these in two ways and deduce the number of three-person committees without chairs.
][
+ The reports total fifteen, which is odd. Every handshake adds two to the total, so such a record is impossible.
+ Each reports eight, giving $(9·8)/2=36$. The pair formula gives the same $(9(9-1))/2=36$, with one event for each unordered pair.
+ Count memberships. There are $10·3=30$ by student and five per club, so there must be six clubs.
+ Choose the chair in seven ways, then an unordered pair from the other six in $(6·5)/2=15$ ways. That gives 105. Each unmarked committee appears three times, once per possible chair. There are $105/3=35$ committees.
]

= Something that stays fixed

Return to the board with two missing corners. The area test passed. Now color the original board in alternating dark and light squares.

#plate[#board(4,holes:((0,0),(3,3)),tint:true,width:40%)][The removed corners were both dark. Identify the colors of any two squares sharing an edge.]

Every domino placed covers exactly one dark square and one light square, whether horizontal or vertical. If $D$ and $L$ are the numbers of uncovered dark and light squares, a move changes them to $D-1$ and $L-1$. Their difference stays fixed. A quantity preserved by every allowed move is an *invariant*.

#worked[The obstruction][
  Initially the board had eight squares of each color. Removing two dark ones leaves $D=6$ and $L=8$, so $D-L=-2$. A complete tiling would finish at $D=L=0$, with difference zero. The invariant forbids this. No arrangement of dominoes works.
]

The proof uses a property shared by every placement, so it settles all the possibilities at once. Even after six dominoes cover all six dark squares, the two remaining light squares cannot share an edge.

#pagebreak(weak:true)
== What an invariant can settle

Equal color counts pass this test. They need not guarantee that an arbitrary shape can be tiled. Consider four separated cells, two dark and two light, none sharing an edge with another. The count balances but there is nowhere to put a first domino.

#worked[Another board, another invariant][
  A row has six coins, each heads up. One move flips exactly two coins. The number of tails may increase by two, decrease by two or stay fixed. Its parity is invariant. Exactly three tails can never appear. Exactly four can appear by flipping two disjoint pairs.
]

#idea[Look at a single move][
  List all ways in which a move changes a useful count. When every change is a multiple of the same integer, the remainder on division by that integer stays fixed. Compare the initial and target remainders.
]

#practice[
+ Show why two opposite corners of an eight-by-eight board have the same color. Can you tile what remains when both are removed?
+ With six coins as above, is every even number of tails attainable? Give constructions.
+ A token begins at 2. A move adds six or subtracts nine. Can the token reach 100? Can it reach 101? Allow negative intermediate values.
+ On a five-by-five checkerboard the corners are dark. If you remove one light square, what does the color count tell you? What if you remove one dark square?
][
+ From one corner to the opposite you can move seven steps horizontally and seven vertically. Fourteen changes return to the first color. Removing both gives a difference of two in absolute value, excluding a tiling.
+ Zero needs no move. For two, four or six tails, flip one, two or three disjoint pairs respectively. These are all possible even counts.
+ The remainder modulo three is always two. Since 100 leaves remainder one it is impossible. To reach 101, add six eighteen times and subtract nine once. This gives $2+108-9=101$.
+ The original board has thirteen dark and twelve light squares. Removing a light one leaves thirteen and eleven, excluding a tiling. Removing a dark one leaves twelve and twelve, so the invariant permits a tiling without settling existence.
]

= Proof along a sequence

Consider the proposed identity
$ 1+3+5+…+(2n-1)=n^2 $
for each positive integer $n$. Adding an odd number of tiles to a square can form the next square. Can we turn this observation into a reason covering every positive integer?

#plate[
 #graphic(232,128,"<path d='M4 22h80v80H4Z' fill='#a8d5ce'/><path d='M126 6h100v100H126Z' fill='#f2b08e'/><path d='M126 6h80v80H126Z' fill='#a8d5ce'/><path d='M24 22v80M44 22v80M64 22v80M4 42h80M4 62h80M4 82h80M146 6v100M166 6v100M186 6v100M206 6v100M126 26h100M126 46h100M126 66h100M126 86h100' stroke-width='1.1'/><path d='M93 61h23m-6-6 6 6-6 6'/>","A four by four square becomes a five by five square after adding nine squares along its bottom and right edges.",width:68%)
][A square of side four gains four tiles along its right edge and five across the bottom. The corner is counted once.]

#worked[Induction][
  *Start.* For $n=1$ the sum is $1=1^2$.

  *Step.* Suppose for an arbitrary positive integer $k$ that the first $k$ odd numbers sum to $k^2$. The next odd number is $2(k+1)-1=2k+1$. The new sum is
  $ k^2+2k+1=(k+1)^2. $
  So whenever the statement holds at $k$, it holds at $k+1$. Mathematical induction proves it for all positive $n$.
]

#pagebreak(weak:true)
== Why no counterexample can hide

The *well-ordering principle* for positive integers says that every nonempty set of them has a least member. Suppose some positive integer failed our identity. The failing indices would have a smallest one, say $m$.

The start excludes $m=1$. Therefore $m-1$ is a positive integer. By minimality the identity holds there. The step forces it at $m$, contradicting our choice. This is the *least counterexample* argument behind induction.

#idea[What the temporary hypothesis permits][
  In the step we assume the result at a particular, arbitrary $k$ to prove a conditional. We have still to prove the starting case. If a step advances by two, a single starting case might cover only one parity.
]

#practice[
+ Prove $1+2+…+n=n(n+1)/2$ by induction for positive integers. Show the simplification in the step.
+ Someone proves $P(2)$ and $P(k) ⇒ P(k+2)$ for every $k≥2$. Which cases are guaranteed? What extra fact covers every $k≥2$?
+ Prove $2^n≥n+1$ for every whole number $n$, starting at zero.
+ Why would the least-counterexample paragraph need a new idea for claims about all positive real numbers?
][
+ At one both sides are one. Assuming the formula at $k$, add $k+1$ to get
  $ (k(k+1))/2+(k+1)=(k(k+1)+2(k+1))/2=((k+1)(k+2))/2. $ This is the statement at $k+1$.
+ Starting at two reaches all even integers from two onward. Also establish $P(3)$, and its chain reaches the odd cases from three onward.
+ At zero, $2^0=1$. If $2^k≥k+1$, then $2^(k+1)≥2k+2≥k+2$, since $k≥0$. The step closes.
+ A nonempty set of positive real numbers may have no least element, as the entire positive half-line shows. Also a positive real need not have an immediate predecessor. Both features of the integer argument can fail.
]

= Find the first unjustified line

When reading a proof, try to rebuild each line from what came before. If the conclusion looks absurd, there may be a single illegal operation inside several correct ones. If the conclusion looks familiar and true, the same danger remains.

#plate[
 #table(columns:3,align:left,
 [Line],[Claim],[Proposed reason],
 [1],[$a=b=1$],[Start],
 [2],[$a^2=a b$],[Multiply by $a$],
 [3],[$a^2-b^2=a b-b^2$],[Subtract $b^2$],
 [4],[$(a-b)(a+b)=b(a-b)$],[Factor],
 [5],[$a+b=b$],[Cancel $a-b$],
 [6],[$2=1$],[Substitute])
][Try to find the earliest problem before reading the diagnosis.]

#worked[Check the side condition][
  Lines 1 to 4 are correct. Line 4 says zero equals zero. Line 5 divides by $a-b$, which is zero by line 1. The cancellation rule requires a nonzero factor. Once that condition fails, line 5 has no support.
]

An effective repair would be to make a different claim. If $(a-b)(a+b)=b(a-b)$ and $a≠b$, then $a=0$. Under these revised assumptions we really can divide by $a-b$, leaving $a+b=b$ and hence $a=0$. The original choice $a=b=1$ no longer fits.

#pagebreak(weak:true)
== A true result can have a bad proof

Consider the claim “If $a,b$ are odd integers then $a+b$ is even.” The proposed proof says, “Let $a=2k+1$ and $b=2k+1$. Then $a+b=4k+2$, an even number.”

This covers equal odd numbers. It misses the pair 3 and 7 because their half-counts are different. Replacing one $k$ with a fresh integer $m$ repairs the proof, just as in Lesson 2.

#idea[Make the dependencies visible][
  Mark where each assumption enters. Check that each new letter has a domain and purpose. Flag every cancellation, square root, inequality and change of direction. If a rule has conditions, show exactly where they were met.
]

#practice[
+ A student writes “$x^2=16$ gives $x=4$.” Supply a counterexample to the implication and repair the conclusion.
+ A proof of “the sum of two multiples of five is a multiple of five” writes the sum as $5k+5k$. Explain the gap and fix it.
+ “If a real number $x<2$, multiply by $x$ to get $x^2<2x$.” Which inputs break the argument? State a correct version.
+ A student proves $P ⇒ Q$ by proving $Q ⇒ P$ and citing the original claim as its converse. What would a valid contrapositive proof need instead?
][
+ The choice $x=-4$ satisfies the hypothesis but fails the conclusion. Factoring $x^2-16$ gives $(x-4)(x+4)=0$, so write $x=4$ or $x=-4$.
+ A shared letter assumes equal inputs. Write $5k+5m=5(k+m)$ with arbitrary integers $k,m$. The bracket is an integer, as required.
+ For $x=0$ strict inequality becomes equality. For $x<0$ multiplication reverses the direction. The displayed inference is valid when $0<x<2$.
+ The statement to prove is “if $Q$ fails, then $P$ fails.” This forbids precisely $P$ true with $Q$ false. The converse instead forbids $Q$ true with $P$ false, so proving it alone misses the goal.
]

= Two holes, one complete answer

Here is a stronger question. On an eight-by-eight checkerboard, remove any two different squares. Prove the remaining 62 squares admit a domino tiling *if and only if* the removed squares have different colors.

The invariant from Lesson 11 proves necessity. A tiling would cover 31 dark and 31 light squares. The original board had 32 of each, so exactly one of each color must have been removed. Sufficiency requires an actual method of placing dominoes.

#plate[#board(8,tint:true,path:true,width:58%)][Trace the closed route in the centers of the squares. Start at the top left. The first column supplies the return path.]

== Visit every square exactly once

Travel across the top row, down one, and back as far as column two. Weave through columns two through eight, reversing direction each row. Since there are eight rows, the weave ends in column two on the bottom row. Step left once, then travel up the first column to the start. Each square appears once before the return. Each consecutive pair shares an edge.

#pagebreak(weak:true)
== Cut the route at the holes

Suppose one dark and one light square are removed. Walking along the closed route from one missing square to the other changes color at each step. To finish on the other color takes an odd number of steps, say $2k+1$. Excluding the two missing endpoints leaves $2k$ squares strictly between them on this part of the route.

The route going the other way has the same property. It too has an even number of surviving squares. If the missing squares are consecutive, one part is empty, which is allowed.

#plate[
  #image("../art/proof-tiling.svg", width: 89%, alt: "An example on a four-by-four board. The route breaks into paths of eight and six cells, forming four and three dominoes.")
][Try the construction on a smaller board. The crosses cut the route into parts of lengths eight and six, counted in surviving cells.]

#worked[Finish the construction][
  On each surviving part, pair the first square with the second, the third with the fourth, and continue. Even length ensures there is no leftover square. Every pair shares an edge along the route, so it accepts a domino. The two parts are disjoint and cover every surviving square. This proves sufficiency and completes the theorem.
]

#practice[
+ On a four-by-four board, follow the same weave and number the squares from 1 to 16 in visiting order. Write the four rows of numbers.
+ Remove squares numbered 3 and 10 on that route. List all seven pairs in a tiling.
+ What fails in the route argument if numbers 3 and 11 are removed? Can another route rescue that board?
+ Extend the theorem to a rectangle with at least two rows, at least two columns and an even number of rows. What if only the column count is even?
+ Why did we need an explicit closed route instead of a path visiting all squares without closing up?
][
+ The rows are $(1,2,3,4)$, $(16,7,6,5)$, $(15,8,9,10)$ and $(14,13,12,11)$. The first column carries the return to 1.
+ The first arc contains 4 through 9, giving $(4,5),(6,7),(8,9)$. The second gives $(11,12),(13,14),(15,16),(1,2)$. Check adjacency using the numbered board.
+ The two arcs now have seven surviving squares each. Numbers 3 and 11 have the same color since they are eight steps apart. The color invariant excludes every possible tiling, whatever route we choose.
+ Reserve the first column. Weave across all remaining columns, ending next to the reserved column because the number of rows is even. Return up that column. The route and color proof work unchanged, including when only one column remains to weave through. Rotate the board if the even dimension counts columns.
+ On a path, removing two interior squares can leave three parts. For example, in the open path $1,2,…,16$, removing 4 and 11 leaves runs of lengths 3, 6 and 5. The two odd runs each leave a square unpaired. A closed route joins those two outer parts into a single even part. This ensures the construction always works.
]
