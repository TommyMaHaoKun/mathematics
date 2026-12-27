#import "../press.typ": *
#show: course.with("number-theory", 16, 19, [Which dots on an endless square grid can you see from the origin, and what fraction of them stay visible?])
#start[You can manipulate fractions and exponents, follow a proof by contradiction, and work with right triangles, trigonometry, logarithms and geometric sums.][You will solve equations in integers, prove representation theorems, approximate irrational numbers, and estimate how often a number-theoretic property occurs.]

#let plane(xmax, ymax, xmin: 0, ymin: 0, unit: 15pt, axes: true, lattice: false,
           paths: (), points: (), notes: (), disks: ()) = {
  let X(x) = 24pt + (x - xmin)*unit
  let Y(y) = 16pt + (ymax - y)*unit
  let pos(p) = (X(p.at(0)), Y(p.at(1)))
  let dot(p, color, r) = place(top + left, dx: X(p.at(0)) - r, dy: Y(p.at(1)) - r, circle(radius: r, fill: color))
  box(width: X(xmax) + 24pt, height: Y(ymin) + 16pt)[
    #if lattice {
      for x in range(xmin, xmax+1) {
        for y in range(ymin, ymax+1) {
          dot((x,y), rulecolor, 1.18pt)
        }
      }
    }
    #if axes {
      place(top + left, line(start: (X(xmin)-5pt,Y(0)), end: (X(xmax)+5pt,Y(0)), stroke: .72pt + muted))
      place(top + left, line(start: (X(0),Y(ymin)+5pt), end: (X(0),Y(ymax)-5pt), stroke: .72pt + muted))
    }
    #for (x,y,r,shade) in disks {
      place(top + left, dx: X(x - r), dy: Y(y + r), circle(radius: r*unit, stroke: 1.25pt + shade))
    }
    #for (color,verts) in paths {
      for i in range(verts.len()-1) {
        place(top + left, line(start: pos(verts.at(i)), end: pos(verts.at(i+1)), stroke: 1.25pt + color))
      }
    }
    #for (color,ps) in points {
      for p in ps { dot(p,color,2.65pt) }
    }
    #for (x,y,t) in notes {
      place(top + left, dx: X(x) - 32pt, dy: Y(y) - 6pt,
        box(width: 64pt, height: 12pt, align(center + horizon, text(size: 10pt,t))))
    }
  ]
}
#let common(a,b) = if b == 0 { a } else { common(b,calc.rem(a,b)) }

= The smallest positive step

Stand at the origin of a square grid. A thin post stands at each point with positive integer coordinates. Which post blocks your view of $(10,6)$? Is there any post in front of $(7,5)$? Try to settle both questions before drawing the diagram.

#plate[
  #plane(11,7,unit:22pt,lattice:true,
    paths: ((accent,((0,0),(10,6))), (rust,((0,0),(7,5)))),
    points: ((accent,((5,3),(10,6))),(rust,((7,5),)),(ink,((0,0),))),
    notes: ((-.45,-.42,[$O$]),(10.45,6.5,[$(10,6)$]),(6.8,5.62,[$(7,5)$]),(5.53,2.5,[$(5,3)$])))
][A point halfway to $(10,6)$ has integer coordinates. The other ray has no such halfway point. Could it have an intervening point at a different fraction of the distance?]

Halving 10 and 6 gives the blocking point $(5,3)$. For $(7,5)$, ruling out a halfway point leaves infinitely many other fractions to consider. We need a property of the two coordinates that handles them all.

== Divisors and combinations

We write $ZZ$ for the integers. For integers $a,b$, write $a divides b$ if $b=a k$ for some $k in ZZ$. A positive integer dividing both $a$ and $b$ is a common divisor. As long as $a,b$ are not both zero, at least 1 is common and the largest common divisor exists. We call it $gcd(a,b)$. When this number is 1 the pair is *coprime*.

A common divisor divides every *integer linear combination* $a x+b y$ with $x,y in ZZ$. Indeed, if $a=d r$ and $b=d s$ then

$ a x+b y=d(r x+s y). $

The reverse question is less obvious. Can we make the greatest common divisor itself as an integer linear combination?

== The first positive value

Collect all positive values of $a x+b y$. This collection is nonempty because one of $a,b$ is nonzero and we can choose its sign. Every nonempty set of positive integers has a least member. Call this one $h=a u+b v$.

#worked[Why $h$ divides $a$ and $b$][
  Divide $a$ by $h$ to write $a=q h+r$ with $0<=r<h$. For a negative $a$, the quotient $q$ still comes from the multiple of $h$ at or just below $a$. The remainder is itself a combination,

  $ r=a-q h=a(1-q u)+b(-q v). $

  A positive $r$ would be a smaller positive value than $h$. Thus $r=0$ and $h divides a$. Repeating the argument with $b$ shows $h divides b$.

  We have a common divisor $h$. Every positive common divisor divides $h$ because it is a combination, so none can be larger. Hence $h=gcd(a,b)$.
]

#idea[Bézout's identity][
  For integers $a,b$ not both zero, there are integers $u,v$ such that

  $ a u+b v=gcd(a,b). $

  The set of *all* integer linear combinations is exactly the set of multiples of this greatest common divisor. Each combination is a multiple, and multiplying the identity produces every multiple.
]

To find coefficients, use repeated division. When $a=b q+r$, the pairs $(a,b)$ and $(b,r)$ share all common divisors. The forward implication uses #box[$r=a-b q$] and the reverse uses #box[$a=b q+r$].

== A calculation to keep

#plate[
  #table(columns: 2, align: center,
    [Euclidean division], [Remainder as a difference],
    [$414=3 times 126+36$], [$36=414-3 times 126$],
    [$126=3 times 36+18$], [$18=126-3 times 36$],
    [$36=2 times 18$], [0])
][The last nonzero remainder is 18. Every division has preserved the common divisors.]

#block(breakable: false)[
  The greatest common divisor is now $gcd(18,0)=18$. Substituting the first difference into the second gives

  $ 18 &=126-3(414-3 times 126) \
       &=10 times 126-3 times 414. $
]

This is *Euclid's algorithm* read backward. Forward division always stops because the nonzero remainders strictly decrease. Backward substitution expresses the last nonzero divisor in terms of the original pair.

== See through the grid

If $gcd(a,b)=d>1$ for positive coordinates, the point $(a/d,b/d)$ is an integer point strictly between the origin and $(a,b)$. Conversely, suppose $gcd(a,b)=1$ and some point $(t a,t b)$ with $0<t<1$ has integer coordinates. Choose $u,v$ with $a u+b v=1$. Multiply by $t$.

$ t=(t a)u+(t b)v $

The right side is an integer, impossible for a number strictly between 0 and 1. A post is therefore visible exactly when its coordinates are coprime. Since $3 times 5-2 times 7=1$, the post at $(7,5)$ is visible.

We have answered an individual question. A larger one remains. As we enlarge a square grid, what fraction of the posts can we see?

#practice[
+ Run Euclid's algorithm on 252 and 105. Express their greatest common divisor as a linear combination of the two numbers.
+ Can a sum $414x+126y$ equal 54? Can it equal 45? Give a construction or an obstruction in each case.
+ Prove $gcd(a,b)=gcd(a,b+k a)$ for every integer $k$ when $a,b$ are not both zero.
+ Which of $(12,35)$, $(14,49)$ and $(21,34)$ are visible? For each hidden point find the first post on its ray.
+ Show that exactly $d-1$ integer points lie strictly between the origin and $(a,b)$ when $a,b$ are positive and $d=gcd(a,b)$.
][
+ The remainders are 42, 21 and 0 since $252=2 times 105+42$, $105=2 times 42+21$ and $42=2 times 21$. Thus $21=105-2(252-2 times 105)=5 times 105-2 times 252$.
+ Triple the identity for 18 to get $54=414(-9)+126(30)$. All such sums are divisible by 18, while 45 is not. This excludes 45.
+ A divisor of $a,b$ divides $b+k a$. A divisor of $a,b+k a$ divides $(b+k a)-k a=b$. The sets of common divisors agree, hence their greatest members agree.
+ The identities $3 times 12-35=1$ and $13 times 21-8 times 34=1$ show that $(12,35)$ and $(21,34)$ are visible. Since $14=2 times 7$ and $49=7 times 7$, their greatest common divisor is 7. Division by 7 gives the visible post $(2,7)$.
+ Write $(a,b)=d(A,B)$ with $gcd(A,B)=1$. Every intervening point is $(s A,s B)$ with $0<s<d$. Bézout's identity for $A,B$ forces $s$ to be an integer when both coordinates are integers. The possible multipliers are therefore exactly $1,2,dots,d-1$.
]

= The integer points on a line

A theater has 155 lanterns to pack into trays of 7 and 11. Both tray sizes are available in unlimited quantities. If every tray used must be full, how many different packing lists are there?

Let $x$ count trays of 7 and $y$ count trays of 11. The equation $7x+11y=155$ describes a line. Our packing lists occupy just the points whose coordinates are nonnegative integers. Equations in which we seek integer solutions are called *Diophantine equations*.

#plate[
  #plane(23,15,unit:12pt,lattice:true,
    paths: ((accent,((0,155/11),(155/7,0))), (rust,((8,9),(19,9),(19,2)))),
    points: ((accent,((8,9),(19,2))),),
    notes: ((8,10.65,[$(8,9)$]),(20.8,3.1,[$(19,2)$]),(13.5,10.15,[$+11$]),(20.5,6,[$-7$]),(23.95,0,[$x$]),(0,15.9,[$y$])))
][The two marked points differ by 11 horizontal steps and 7 downward steps. Both changes exchange exactly 77 lanterns.]

A picture suggests two solutions. To prove this, we must account for every point on the line, including those far beyond the axes. First ignore the nonnegative requirement and use the greatest common divisor.

== One solution opens the line

For positive $a,b$ let $g=gcd(a,b)$. We know exactly which values $a x+b y$ can take as $x,y$ range through the integers. They are all multiples of $g$. Thus $a x+b y=c$ has an integer solution exactly when $g divides c$. If $a u+b v=g$, multiplying by $c/g$ supplies one solution.

#worked[One packing, starting outside the picture][
  The identity $7(-3)+11(2)=1$ gives the solution $x=-465$, $y=310$ after multiplication by 155. This is an integer point, far from any usable packing.

  Adding 11 to $x$ and subtracting 7 from $y$ preserves the total. Repeat that change 43 times. We get $x=-465+473=8$ and $y=310-301=9$. Check $7 times 8+11 times 9=155$.
]

== Why no intermediate step is possible

Suppose $(x_0,y_0)$ and $(x,y)$ both solve $a x+b y=c$. Write $A=a/g$ and $B=b/g$. Subtracting the equations and dividing by $g$ gives

$ A(x-x_0)=-B(y-y_0). $

The integers $A$ and $B$ are coprime. If $B$ divides $A z$, it must divide $z$. To prove this, multiply an identity $A u+B v=1$ by $z$. Both terms of $z=u(A z)+v B z$ are divisible by $B$. Apply this with $z=x-x_0$. Hence $x-x_0=B t$ for an integer $t$. Substitution in the difference equation gives $y-y_0=-A t$.

#idea[All solutions of a linear equation][
  With $a,b>0$, $g=gcd(a,b)$ and one solution $(x_0,y_0)$, all the integer solutions of $a x+b y=c$ are

  $ x=x_0+(b/g)t, quad y=y_0-(a/g)t, quad t in ZZ. $

  We have shown every solution has this form. Substitution shows that every integer $t$ actually gives a solution.
]

For the lanterns, $x=8+11t$ and $y=9-7t$. If $t<0$ then $x<0$. If $t>=2$ then $y<0$. The two remaining choices $t=0,1$ give precisely $(8,9)$ and $(19,2)$.

== The last impossible order

A natural question is how high we must go before *every* order can be filled exactly. If $g>1$ then arbitrarily large orders fail the divisibility test. Suppose instead that $a,b>1$ are coprime.

#plate[
  #table(columns: 3, align: center,
    [Trays of 5], [Starting count], [Add trays of 3],
    [0], [0], [$0,3,6,9,12,dots$],
    [1], [5], [$5,8,11,14,17,dots$],
    [2], [10], [$10,13,16,19,22,dots$])
][For sizes 3 and 5, each row occupies a different remainder on division by 3. The last missing nonnegative total is 7.]

For general sizes there is a sharp answer. The largest integer that cannot be written as $a x+b y$ with $x,y>=0$ is

$ F=a b-a-b. $

#worked[First exclude $F$][
  Suppose $F=a x+b y$ with $x,y>=0$. Add $a+b$ to obtain $a b=a(x+1)+b(y+1)$. Thus $a$ divides $b(y+1)$, so coprimality forces $a$ to divide $y+1$.

  Since $y+1$ is positive it is at least $a$. The term $b(y+1)$ already reaches $a b$, leaving no room for the positive term $a(x+1)$. The supposed packing is impossible.
]

== Now fill every larger order

Take an integer $N>F$. By coprimality there is some integer solution of $a x+b y=N$. Replace $y$ by its remainder on division by $a$. The general solution formula lets us do this while adjusting $x$, since changes in $y$ are multiples of $a$.

We now have $0<=y<=a-1$. If $x<0$, then as an integer it is at most $-1$. But then

$ N=a x+b y <= -a + b(a-1)=F, $

contrary to the choice of $N$. So $x>=0$ too. The proof both excludes the boundary and builds a solution beyond it.

#worked[The theater's guarantee][
  Trays of 7 and 11 have $F=77-7-11=59$. Every order of 60 or more can be filled. For instance, $60=7 times 7+11 times 1$.

  To test 59 itself, an integer solution is $x=-1$, $y=6$. This is the unique solution with $0<=y<7$. Reducing $y$ by 7 would make it negative. Increasing $y$ by 7 would shrink $x$ still further.
]

#pagebreak(weak: true)
== A mirror in the gaps

For sizes 3 and 5 the last gap is 7. Align the orders from 0 through 7 with a second list in reverse order. In each column, the two orders add to 7.

#plate[
  #table(columns: 5, align: center,
    [Small order], [*0*],[1],[2],[*3*],
    [Complement], [7],[*6*],[*5*],[4])
][The bold number in each pair can be packed. Zero uses no trays. Each unmarked partner is impossible.]

No column could contain two successful orders, because joining them would pack 7. More surprisingly, every column contains at least one. Does that pattern hold for any two coprime sizes?

#practice[
+ Find every integer solution to $12x+18y=30$. Which ones are nonnegative in both coordinates?
+ Determine the number of nonnegative solutions to $7x+11y=77$. How many have both coordinates strictly positive?
+ Why can no combination of 8 and 14 with integer coefficients equal 101? Give an arbitrarily large family of impossible orders.
+ For tray sizes 4 and 9, find the largest impossible total and give actual packings for the next four totals.
+ Assume $a,b>1$ are coprime and let $F=a b-a-b$. Prove that for every $0<=N<=F$, exactly one of $N$ and $F-N$ can be packed. Use the solution with $0<=y<a$.
+ Use this pairing to count the impossible nonnegative totals for coprime $a,b>1$. Give the count for 7 and 11.
][
+ Divide by 6 to obtain $2x+3y=5$. One solution is $(1,1)$. The full family is $x=1+3t$, $y=1-2t$. Only $t=0$ keeps both coordinates nonnegative.
+ Start with $(11,0)$. The solutions are $(11+11t,-7t)$. Nonnegative coordinates require $-1<=t<=0$. The two packings are $(0,7)$ and $(11,0)$. Neither uses both sizes.
+ Both coefficients are even, so every linear combination is even. All positive odd numbers, including 101, fail. They grow without bound.
+ The largest impossible total is $36-4-9=23$. The next four totals are $24=6 times 4$, $25=4 times 4+9$, $26=2 times 4+2 times 9$ and $27=3 times 9$.
+ Write $N=a x+b y$ with $0<=y<a$. If $x>=0$, we can pack $N$. If $x<0$, then $F-N=a(-1-x)+b(a-1-y)$ has nonnegative coefficients and packs the other number. They cannot both be packed, since joining the two packings would make $F$.
+ At least one of $a,b$ is odd, so $(a-1)(b-1)=F+1$ is even. The $F+1$ entries pair off with no middle entry. Exactly one per pair fails, and nothing larger than $F$ fails. The count is $frac((a-1)(b-1),2)$, giving $6 times 10 div 2=30$ for 7 and 11.
]

= Count one prime at a time

How many zeros end the decimal expansion of $100!$? The factorial $100!$ is the product $1 times 2 times dots times 100$. Only ten factors on the page end in zero, but the product acquires zeros from other meetings of a 2 with a 5. To count them exactly we need to track multiplicity.

== Why prime counts are unambiguous

A prime is a positive integer above 1 whose only positive divisors are 1 and itself. Every integer above 1 has a prime factorization. Otherwise the least integer above 1 without such a factorization would be composite. Splitting it into two smaller factors above 1 would produce two factorizations that join into one for the supposed exception.

The coprime cancellation argument from the preceding lesson implies *Euclid's lemma*. If a prime $p$ divides $a b$, either it divides $a$, or $gcd(p,a)=1$ and it divides $b$. Repeated application shows that a prime dividing a product must divide at least one factor.

#worked[Uniqueness of the list][
  Suppose two lists of primes have equal products. The first entry on one list must divide a prime on the other. A prime above 1 dividing a prime equals that prime. Cancel a matching pair and repeat.

  One list cannot run out while the other still has entries. The empty product is 1 while any remaining prime makes the product at least 2. Thus the lists agree up to order. Together with existence this proves the *fundamental theorem of arithmetic*.
]

#idea[Valuation at a prime][
  For a positive integer $n$, let $v_p (n)$ count the copies of $p$ in its prime factorization. Equivalently, it is the largest $e>=0$ such that $p^e divides n$. We have $v_p (1)=0$ for every prime.
]

Joining the two prime lists adds the counts. Thus $v_p (a b)=v_p (a)+v_p (b)$ and $v_p (a^k)=k v_p (a)$ for every nonnegative integer $k$.

== Read divisibility by columns

A positive integer $a$ divides a positive integer $b$ precisely when $v_p (a)<=v_p (b)$ for every prime $p$. The differences of the counts are the exponents in the quotient. This gives a convenient way to compare several numbers at once.

#plate[
  #table(columns: 5, align: center,
    [Number], [$v_2$], [$v_3$], [$v_5$], [$v_7$],
    [$360$], [3],[2],[1],[0],
    [$504$], [3],[2],[0],[1],
    [GCD], [3],[2],[0],[0],
    [LCM], [3],[2],[1],[1])
][The greatest common divisor takes the minimum in every column. The least common multiple takes the maximum. All other columns are zero.]

Here the greatest common divisor is $2^3 times 3^2=72$. Any common divisor can take only copies available in both rows. The least common multiple is $72 times 5 times 7=2520$. Every common multiple must include at least those copies.

A square has even valuation at every prime, since squaring doubles the counts. Conversely, when all counts are even, halving each gives the prime list of an integer square root. More generally, a positive integer is a perfect $k$th power for $k>=2$ exactly when every valuation is divisible by $k$.

== Counting through a factorial

For a real number $x$, the floor $floor(x)$ is the greatest integer at most $x$. The multiples of a positive $d$ in $1,dots,n$ are $d,2d,dots,floor(n/d)d$. There are $floor(n/d)$ of them. Begin by counting multiples of 5 in the first hundred integers. Each gives at least one factor of 5.

#plate[
  #table(columns: 4, align: center,
    [Layer], [First multiple], [Last multiple], [Count],
    [$5$], [5], [100], [20],
    [$5^2$], [25], [100], [4],
    [$5^3$], [None], [None], [0])
][A multiple of 25 appears once in the first layer and once in the second. Both contributions are needed.]

Every integer divisible by $p^j$ contributes a $j$th copy of $p$. If $v_p (k)=e$, the number $k$ is counted once on each layer from 1 through $e$. It contributes exactly its valuation, including when $e=0$.

#idea[Legendre's formula][
  For a prime $p$ and a positive integer $n$,

  $ v_p (n!)=sum_(j>=1) floor(n/p^j). $

  Here $sum$ means to add one term for each allowed index. All terms vanish once $p^j>n$, so the calculation stops.
]

#worked[The zeros of $100!$][
  We found $v_5 (100!)=20+4=24$. Already the even factors give at least 50 copies of 2, so the supply of fives limits the number of factors of 10. The product ends in exactly 24 zeros.

  If we want the exact count of twos as well, it is $50+25+12+6+3+1=97$. There are 73 twos left after all 24 tens have been removed.
]

== A quotient that counts choices

Write $binom(n,k)$ for the number of $k$-element subsets of an $n$-element set, where $0<=k<=n$. Put $0! = 1$. Legendre's formula still works at $n=0$ because all its terms are zero. An ordered list of $k$ different elements can be chosen in $n(n-1) dots (n-k+1)$ ways. Each subset gives $k!$ orders, so

$ binom(n,k) = frac(n!, k! (n-k)!). $

This quotient is an integer because it counts subsets. To find its valuation, subtract the counts in the two denominator factorials from the count in the numerator.

#worked[Which primes divide the middle entry?][
  For $binom(10,5)$, the exponent of 2 is $v_2 (10!)-2v_2 (5!)$. The layer counts give #box[$8-2 times 3=2$]. The exponent of 3 is $4-2 times 1=2$. For 5 it is $2-2 times 1=0$. The prime 7 contributes one copy.

  There are no primes above 10 in the numerator. Thus $binom(10,5)=2^2 times 3^2 times 7=252$. The middle entry is divisible by 4 but not by 8.
]

== Read the floors as carries

Write $n=k+l$ with $k,l>=0$. At a fixed layer $d=p^j$, the contribution to $v_p (binom(n,k))$ is

$ floor((k+l)/d) - floor(k/d) - floor(l/d). $

Write $k=d A+r$ and $l=d B+s$ with $0<=r,s<d$. The expression becomes $floor((r+s)/d)$. It is either zero or one. It is one precisely when adding the remainders makes a new full group of $d$.

In base $p$, place values from right to left are $1,p,p^2,dots$. The remainder upon division by $p^j$ is the value stored in the lowest $j$ digits. The two remainders add to at least $p^j$ precisely when addition carries a unit into the next place. Counting the layers counts the carries. This is *Kummer's theorem* for a binomial coefficient.

#plate[
  #table(columns: 5, align: center,
    [$d$], [$k$ remainder], [$l$ remainder], [Sum], [Carry],
    [2],[1],[1],[2],[1],
    [4],[1],[1],[2],[0],
    [8],[5],[5],[10],[1])
][In base 2, five is written $101$ since $5=4+1$. Adding $101$ to itself gives $1010$, with carries out of the ones and fours places. This agrees with $v_2 (binom(10,5))=2$.]

One useful consequence needs no digit notation. In each layer, a binomial coefficient can acquire at most one copy of $p$. The number of layers is at most the number of powers of $p$ up to $n$. We will use that bound when counting primes.

#practice[
+ Determine the greatest common divisor and least common multiple of 180 and 168 by prime counts. Check their product.
+ Find the smallest positive integer $b$ for which $540b$ is a perfect cube. Explain the minimality.
+ How many trailing decimal zeros does $250!$ have? Show every contributing layer.
+ Find $v_3 (binom(20,8))$ by subtracting factorial counts.
+ Let $p$ be prime and $0<k<p$. Prove that $p$ divides $binom(p,k)$ but $p^2$ does not.
+ If $v_p (a)<v_p (b)$ for positive $a,b$, prove that $v_p (a+b)=v_p (a)$. Give a counterexample to equality when the two original valuations agree.
][
+ We have $180=2^2 times 3^2 times 5$ and $168=2^3 times 3 times 7$. Column minima give 12. Maxima give $2^3 times 3^2 times 5 times 7=2520$. Their product $30240$ equals $180 times 168$.
+ Since $540=2^2 times 3^3 times 5$, the missing exponents are one 2 and two fives. Thus $b=2 times 5^2=50$ and $540b=30^3$. Every valid multiplier must contain at least these prime copies, so it is a multiple of 50.
+ The fives contribute $50+10+2=62$ from the multiples of 5, 25 and 125. The first layer of twos already gives 125, so the number of tens is 62.
+ The counts are $v_3 (20!)=6+2=8$, $v_3 (8!)=2$ and $v_3 (12!)=4+1=5$. Subtraction gives $8-2-5=1$.
+ Only the final factor of $p!$ contributes a copy of $p$, and it contributes exactly one. Both denominator factorials stop before $p$. Thus the valuation is exactly 1.
+ Write $a=p^e u$, $b=p^e p v$ with $p$ not dividing $u$. Then $a+b=p^e (u+p v)$ and the bracket is still indivisible by $p$. If $p=2$ and $a=b=1$, both original valuations are zero while that of their sum is 1.
]

= What survives division

Can three integer cubes add to 2029? Positive and negative entries are allowed. A direct search has no immediate stopping point. We need a test that covers infinitely many integers in a few lines.

For an integer $m>=2$, write $a equiv b thin (mod m)$ when $m divides (a-b)$. This is a *congruence*. It says that $a$ and $b$ give the same remainder upon division by $m$. Indeed, their standard remainders differ by less than $m$ in absolute value. If that difference is a multiple of $m$, it is zero. All integers with a given remainder form one *residue class*.

== Arithmetic on a finite list

If $a equiv b$ and $c equiv d$ with the same modulus, the sums and differences are congruent by addition and subtraction. The products are congruent since

$ a c-b d=(a-b)c+b(c-d) $

is a sum of multiples of $m$. We can therefore reduce at every intermediate step of a calculation involving sums, differences and products. In particular, a polynomial with integer coefficients takes congruent values at congruent inputs.

#plate[
  #table(columns: 10, align: center,
    [$x$], [0],[1],[2],[3],[4],[5],[6],[7],[8],
    [$x^3$ modulo 9], [0],[1],[8],[0],[1],[8],[0],[1],[8])
][Replace each 8 by $-1$. Every integer cube is congruent to $-1$, 0 or 1 modulo 9.]

A sum of three such representatives lies between $-3$ and 3. It cannot have residue 4 or 5 modulo 9. Now $2029=9 times 225+4$. This answers the opening question. No integer triple can work.

Finding a consistent set of remainders has a different role. It gives a necessary test for a solution. To produce an actual integer solution, something further is usually needed.

== Reversible multiplication

Suppose $gcd(a,m)=1$. Bézout gives $a u+m v=1$ for integers $u,v$. Hence $a u equiv 1 thin (mod m)$. The class of $u$ is the *inverse* of $a$ modulo $m$. Multiplying by it undoes multiplication by $a$. A class with an inverse is a *unit*.

Conversely, if $a u equiv 1$ then $a u-1$ is a multiple of $m$. Every common divisor of $a$ and $m$ must divide 1. So the units are precisely the classes represented by numbers coprime to $m$.

#worked[Cancel only what is reversible][
  Solve $12x equiv 18 thin (mod 30)$. Multiplication by 12 has no inverse here. Write $12x-18=30k$ for some integer $k$ and divide by 6.

  $ 5 divides (2x-3) quad <=> quad 2x equiv 3 thin (mod 5). $

  The inverse of 2 modulo 5 is 3. Thus $x equiv 9 equiv 4 thin (mod 5)$. The original modulus 30 contains six solution labels, $4,9,14,19,24,29$. Canceling 6 while keeping the original modulus would lose solutions.
]

== Combine separate pieces of information

A box contains between 1 and 100 tokens. When counted in sevens, two are left. When counted in thirteens, four are left. Writing $x=2+7t$, the second requirement becomes $7t equiv 2 thin (mod 13)$. Since $7 times 2 equiv 1$, we have $t equiv 4 thin (mod 13)$. Hence

$ x=30+91k, quad k in ZZ. $

The only choice in our range is 30. This method always works for two coprime moduli. Solving $x equiv a thin (mod m)$ and $x equiv b thin (mod n)$ by setting $x=a+m t$ leads to $m t equiv b-a thin (mod n)$. Coprimality makes $m$ reversible modulo $n$.

#idea[Chinese remainder theorem][
  For coprime moduli $m,n$, every pair of residues is attained by exactly one class modulo $m n$.

  We have constructed a solution. If $x,y$ have the same two residues, then $x-y$ is divisible by both moduli. Their prime factors are disjoint, so their product divides $x-y$. Conversely, adding $m n$ preserves both residues.
]

The theorem can be applied repeatedly to pairwise coprime moduli. The product of the first two is coprime to the third, and so on. It also respects arithmetic because we can reduce sums and products separately at each modulus.

#plate[
  #table(columns: 6, align: center,
    [Modulo 3 / modulo 5], [0],[1],[2],[3],[4],
    [0],[0],[6],[12],[3],[9],
    [1],[10],[1],[7],[13],[4],
    [2],[5],[11],[2],[8],[14])
][Choose the row modulo 3 and the column modulo 5. The entry is the unique standard label modulo 15.]

== Two products over a prime

For a prime $p$ every nonzero class is a unit. Multiplying the nonzero classes by any one of them, say $a$, rearranges the list. No product becomes zero, and no two products coincide because we can cancel $a$.

Write $P=1 times 2 times dots times (p-1)=(p-1)!$. Multiplying the rearranged list gives both $P$ and $a^(p-1)P$ modulo $p$. Since $P$ is a unit, cancellation proves *Fermat's little theorem*,

$ a^(p-1) equiv 1 thin (mod p) quad "when" quad p " does not divide " a. $

In particular $a^p equiv a thin (mod p)$ for every integer $a$. For multiples of $p$ both sides are zero. Otherwise use the theorem and multiply by $a$.

What is the residue of $P$ itself? Pair distinct inverse labels. An unpaired label is its own inverse, so $x^2 equiv 1$, equivalently $p divides (x-1)(x+1)$. Euclid's lemma forces $x equiv 1$ or $x equiv -1$. For odd $p$ these two classes are different and their product is $-1$. All other pairs contribute 1. For $p=2$, the product is 1, congruent to $-1$ too. We have proved

$ (p-1)! equiv -1 thin (mod p). $

== Can the label of a square be negative one?

The preceding product formula, the prime direction of Wilson's theorem, solves half the problem. For an odd prime put $h=(p-1)/2$ and pair the entries $k$ and $p-k$ for $1<=k<=h$. The product of a pair is congruent to $-k^2$. Thus

$ -1 equiv (p-1)! equiv (-1)^h (h!)^2 thin (mod p). $

#worked[Two different remainders modulo four][
  If $p=4r+1$, then $h=2r$ is even. The formula gives $(h!)^2 equiv -1 thin (mod p)$. For example, $6! equiv 5 thin (mod 13)$ and $5^2 equiv -1 thin (mod 13)$.

  If $p=4r+3$, suppose $x^2 equiv -1 thin (mod p)$. Raise both sides to the odd power $2r+1$. We obtain $x^(p-1) equiv -1$. Since $x$ is a unit, Fermat's little theorem gives $x^(p-1) equiv 1$. An odd prime cannot divide the difference 2, so no such $x$ exists.
]

#pagebreak(weak: true)
== Infinitely many primes in one class

The distinction between odd primes has an immediate consequence. Start with any finite list of primes leaving remainder 1 on division by 4. Call their product $P$, taking $P=1$ for an empty list. Consider the integer

$ N=(2P)^2+1. $

It is odd and greater than 1, so it has an odd prime divisor $q$. None of the listed primes works because each divides $2P$ and leaves remainder 1 in $N$. The new prime satisfies $(2P)^2 equiv -1 thin (mod q)$. By the preceding argument, $q$ must itself leave remainder 1 modulo 4.

So every finite list of such primes misses a member of the same class. Starting with 5 alone gives $N=101$, already prime. Starting with 17 alone gives $N=1157=13 times 89$. Both prime factors leave remainder 1 on division by 4. A new prime can be smaller than a listed one if the starting list left gaps.

We will soon use the same distinction to control which positive integers can be written as sums of two squares.

#practice[
+ Which residues modulo 9 can be sums of three cubes? Show that every residue on your list occurs. What happens for 2030?
+ Solve $18x equiv 12 thin (mod 42)$. Give every standard label modulo 42. Explain why replacing 12 by 13 makes it impossible.
+ Find all labels $x$ modulo 15 for which $x^2 equiv x$. Use the two-coordinate table to justify completeness.
+ A pair of conditions is $x equiv 3 thin (mod 8)$ and $x equiv 5 thin (mod 12)$. Show why the coprime hypothesis matters by testing this system.
+ Find $3^103$ modulo 11. Give a reason for reducing the exponent as you do.
+ Prove the other direction of Wilson's theorem. If $n>1$ is composite, show that $(n-1)!$ cannot have residue $-1$ modulo $n$.
][
+ The possible sums of representatives are the seven integers from $-3$ through 3. Each can be formed from three entries in $-1,0,1$, themselves cubes. Thus the residues are 6, 7, 8, 0, 1, 2, 3. The number 2030 leaves 5 and is impossible.
+ Divide by 6, including the modulus, to obtain $3x equiv 2 thin (mod 7)$. The inverse of 3 is 5, so $x equiv 3 thin (mod 7)$. The labels are $3,10,17,24,31,38$. The expression $18x-42k$ is a multiple of 6 and cannot equal 13.
+ Each of 3 and 5 must divide $x(x-1)$. Being prime, each divides $x$ or $x-1$. Independently choose residues 0 or 1 in each coordinate. The four table entries are 0, 6, 10 and 1, and they all work.
+ The first condition gives residue 3 modulo 4 while the second gives residue 1. They cannot describe the same integer. Here the shared divisor 4 imposes a compatibility condition.
+ The number 3 is a unit modulo 11, so $3^10 equiv 1$ by Fermat's theorem. Since $103=10 times 10+3$, only $3^3=27$ remains. Its residue is 5.
+ Choose $1<d<n$ with $d divides n$. Then $d$ occurs in $(n-1)!$. If $n$ divided $(n-1)!+1$, so would $d$. This would make $d$ a divisor of two consecutive integers, hence of 1, a contradiction.
]

= Rational points on a circle

A post at $(3,4)$ is exactly 5 units from the origin. A post at $(5,12)$ is exactly 13 units away. How can we find every visible post in the first quadrant whose distance from the origin is an integer?

A *Pythagorean triple* consists of positive integers $a,b,c$ with $a^2+b^2=c^2$. It is *primitive* when the three have no common divisor above 1. Any prime dividing two entries divides the square of the third, hence the third too. So in a primitive triple the entries are pairwise coprime. In particular, $(a,b)$ is visible.

== Scale to a common circle

Divide the equation by $c^2$ and write $x=a/c$, $y=b/c$. Then $x^2+y^2=1$. Our search becomes a question about points with rational coordinates on the unit circle. The point $(-1,0)$ is already rational. Draw a line through it with rational slope $t$.

#plate[
  #plane(1.22,1.2,xmin:-1.24,ymin:-1.15,unit:78pt,
    disks: ((0,0,1,accent),),
    paths: ((rust,((-1,0),(1,1))), (muted,((.6,0),(.6,.8)))),
    points: ((rust,((-1,0),(.6,.8))), (ink,((0,0),))),
    notes: ((-1.25,.14,[$(-1,0)$]),(1.04,.73,[$(3/5,4/5)$]),(.67,-.17,[$3/5$]),(.13,-.14,[$O$]),(-.48,.48,[$t=1/2$])))
][The colored line has slope equal to rise divided by horizontal run. At $(3/5,4/5)$ the run from $(-1,0)$ is $8/5$.]

The line has equation $y=t(x+1)$. Its intersection with the circle satisfies

$ x^2-1+t^2 (x+1)^2=0. $

One root is already known. Remove its factor by writing the equation as

$ (x+1)((x-1)+t^2 (x+1))=0. $

#block(breakable: false)[
  The other intersection therefore has coordinates

  $ x=frac(1-t^2,1+t^2), quad y=frac(2t,1+t^2). $
]

A rational $t$ gives rational coordinates. Conversely, every rational point with $x != -1$ determines the rational slope $t=y/(x+1)$. Choosing $0<t<1$ puts the new point in the first quadrant.

#worked[A slope becomes a triple][
  Choose $t=2/5$. Substitute and multiply both fractions above by $25/25$ to remove the smaller denominators. We obtain

  $ x=frac(25-4,25+4)=21/29, quad y=frac(20,29). $

  The resulting triple is $(21,20,29)$. The calculation guarantees the identity, and $441+400=841$ checks it. Since 21 and 20 are coprime, the post is visible.
]

== Which choices give primitive triples?

Write $t=v/u$ in lowest terms with $u>v>0$. Clearing denominators yields

$ a=u^2-v^2, quad b=2u v, quad c=u^2+v^2. $

Coprimality of $u,v$ alone does not ensure these three numbers are primitive. Take $u=3$ and $v=1$. The formula gives $(8,6,10)$, twice $(4,3,5)$. Both inputs were odd, so every output was even.

#idea[The primitive triple theorem][
  Up to exchanging the two legs, every primitive Pythagorean triple has the displayed form for a unique pair of coprime integers $u>v>0$ of opposite parity. The convention is that $a$ is the odd leg.
]

To see first that the construction works, expand $(u^2-v^2)^2+(2u v)^2$ to obtain $(u^2+v^2)^2$. Opposite parity makes $a$ and $c$ odd. A prime dividing all entries would be odd and divide both $c+a=2u^2$ and $c-a=2v^2$. It would divide $u$ and $v$, contradicting coprimality.

== Recover the parameters from the triple

In a primitive triple the legs cannot both be even. If both were odd, the sum of their squares would be 2 modulo 4, impossible for a square. Thus one leg is odd and one is even, and $c$ is odd. Name the odd leg $a$.

The even leg suggests looking at $b/2$. Both $c+a$ and $c-a$ are even, so the product $(c+a)(c-a)$ includes a 2 from each side. Taking those two factors out first is what makes the pieces coprime.

#worked[Split a square into coprime factors][
  From $b^2=(c+a)(c-a)$ we get

  $ (b/2)^2 = frac(c+a,2) dot frac(c-a,2). $

  The two factors on the right are positive integers. A shared divisor would divide their sum $c$ and their difference $a$. Since $gcd(a,c)=1$, they are coprime.

  Every prime count in the product is even. Each prime belongs to just one factor. Therefore each factor is itself a square, say $u^2=(c+a)/2$ and $v^2=(c-a)/2$.
]

Their sum gives $c=u^2+v^2$, their difference $a=u^2-v^2$, and $b=2u v$ since the lengths are positive. The parameters are coprime because their squares are. Their parity differs since $c$ is odd. The positive square roots are determined uniquely, completing the proof.

#plate[
  #table(columns: 5, align: center,
    [$u$], [$v$], [Odd leg], [Even leg], [Hypotenuse],
    [2],[1],[3],[4],[5],
    [3],[2],[5],[12],[13],
    [4],[1],[15],[8],[17],
    [4],[3],[7],[24],[25],
    [5],[2],[21],[20],[29])
][A search by parameters replaces three unknown lengths with two coprime numbers. A bound on the hypotenuse gives $u^2<c$.]

== Make the search complete

List every primitive triple with hypotenuse at most 30. The bound gives $u<=5$. We can inspect the allowed $v$ values for $u=2,3,4,5$. The table contains all the possibilities except one pair with opposite parity and no common factor, $(5,4)$. That pair has $c=41$, too large. Thus the five rows are the entire list.

For all triples we must also allow common multiples. If the three entries have greatest common divisor $d$, dividing each by $d$ preserves the Pythagorean equation and produces a primitive triple. Conversely, scaling a primitive triple by any positive integer gives a triple.

== Back to the posts

Look at the ray through $(4,3)$. The first three positive integer points on it have distances 5, 10 and 15 from the origin. Joining each point to the horizontal axis gives three similar right triangles.

#plate[
  #plane(13,10,unit:15pt,lattice:true,
    paths: ((accent,((0,0),(12,9))), (muted,((4,0),(4,3))), (muted,((8,0),(8,6))), (muted,((12,0),(12,9)))),
    points: ((rust,((4,3),(8,6),(12,9))),),
    notes: ((2.7,3.8,[$(4,3)$]),(6.7,6.8,[$(8,6)$]),(10.7,9.8,[$(12,9)$]),(4,-.62,[4]),(8,-.62,[8]),(12,-.62,[12])))
][Only the first of these points is visible. All three scale to the same point on the unit circle.]

That captures the difference between the two descriptions. The circle records the direction of a ray. The primitive triple identifies its first post and the positive multiples identify the remaining posts.

#practice[
+ Use slope $3/4$ to recover a point on the unit circle and a primitive triple. Check the slope from the point.
+ Recover the unique parameters for $(33,56,65)$, assigning the legs as in the theorem.
+ What does slope $1/3$ produce? Reduce the triple and explain why the odd leg moved to the other position.
+ List every primitive triple with hypotenuse below 50 that is absent from the table. Explain where the search stops.
+ Show that the even leg of a primitive triple is divisible by 4. Prove that one leg of every Pythagorean triple is divisible by 3.
+ A post at $(9,12)$ has integer distance from the origin. Which integer-distance posts block it? Explain how scaling controls the count.
][
+ With $u=4,v=3$ the triple is $(7,24,25)$, giving $(7/25,24/25)$. The slope from $(-1,0)$ is $(24/25)/(32/25)=3/4$.
+ The two half-sums are $(65+33)/2=49$ and $(65-33)/2=16$. Their roots are 7 and 4. The even leg checks as $2 times 7 times 4=56$.
+ The parameters 3 and 1 produce $(8,6,10)$. Divide by 2 to obtain $(4,3,5)$. Both parameters were odd, so the formula before reduction had two even legs. Here halving $2u v$ leaves the odd product $u v=3$.
+ Since $u^2<50$, we have $u<=7$. The missing pair $(5,4)$ gives $(9,40,41)$. For $u=6$, odd $v$ must be coprime to 6. Only 1 keeps the sum of squares below 50, giving $(35,12,37)$. For $u=7$ even the smallest positive $v$ gives at least 50. Thus there are two new triples.
+ One of $u,v$ is even, so $2u v$ contains a factor 4. For the second claim, squares modulo 3 are 0 or 1. If neither leg were divisible by 3, the sum of their squares would be 2 modulo 3, impossible.
+ Divide by the common factor 3 to reach $(3,4)$, at distance 5. Along the ray the only intervening integer multiples are 1 and 2 times that visible vector. Thus $(3,4)$ and $(6,8)$ block the post. Their distances are 5 and 10.
]

= Downward from a smallest solution

The triple $(3,4,5)$ contains a square leg. Could both legs of an integer right triangle be positive squares? Equivalently, can positive integers satisfy

$ x^4+y^4=z^2? $

Try to rule this out modulo 16. An even fourth power is 0 and an odd fourth power is 1. Two odd inputs would give the impossible square label 2. But with one even input the sum has label 1, which is possible. A parity check has narrowed our search without finishing it.

== A proof with a direction

An argument by *infinite descent* takes an alleged solution and builds another solution of the same kind with a strictly smaller positive integer measure. Such a construction contradicts the existence of a least possible measure. Two things deserve special attention. The new object must satisfy every condition of the original problem. The quantity that decreases must be able to take only positive integer values.

#idea[Choose the measure before starting][
  Suppose a solution exists and choose one with the least possible $z$. If a prime $p$ divides both $x$ and $y$, then $p^4$ divides $z^2$, so $p^2$ divides $z$. Dividing the three entries by $p,p,p^2$ respectively gives a smaller solution.

  Thus $x$ and $y$ are coprime, and $(x^2,y^2,z)$ is a primitive Pythagorean triple. Name the odd leg $x^2$ and the even leg $y^2$.
]

By the primitive triple theorem we have coprime $u>v>0$ of opposite parity such that

$ x^2=u^2-v^2, quad y^2=2u v, quad z=u^2+v^2. $

We need to know which parameter is even. If $u$ were even and $v$ odd, then $x^2$ would have residue $-1$ modulo 4. That is impossible. Thus $u$ is odd and $v$ is even.

== The first square split

Write $v=2w$. Then $y^2=4u w$ and $(y/2)^2=u w$. The factors $u,w$ are coprime because $w$ divides $v$. Each prime occurs on just one side of this product, and its total exponent is even. Thus $u=r^2$ and $w=s^2$ for positive integers $r,s$.

The original odd leg now gives

$ x^2+v^2=u^2, quad u=r^2, quad v=2s^2. $

Here is a *second* right triangle. Its legs are $x$ and $v$, its hypotenuse is $u$, and the hypotenuse has become a square.

#plate[
  #table(columns: 4, align: center,
    [Triangle], [Odd leg], [Even leg], [Hypotenuse],
    [Original], [$x^2$], [$y^2$], [$z$],
    [Second], [$x$], [$v=2s^2$], [$u=r^2$])
][The first triangle has two square legs. In the second, the square is on the hypotenuse and the even leg is twice a square.]

The second triangle is primitive. Indeed, a prime dividing $x$ and $v$ would divide $u^2$, hence $u$, contradicting $gcd(u,v)=1$. So we may use the primitive triple theorem again.

#worked[The second square split][
  Write $x=m^2-n^2$, $v=2m n$ and $u=m^2+n^2$, where $m>n>0$ are coprime. We know $v=2s^2$, so $m n=s^2$.

  Coprimality again separates the prime counts. We must have $m=a^2$ and $n=b^2$. Substitution into $u=m^2+n^2$ gives

  $ a^4+b^4=r^2. $

  We have returned to the original equation, with positive entries. Since $r<=r^2=u<u^2+v^2=z$, the new last entry $r$ is strictly smaller. This contradicts the choice of $z$.
]

Therefore no positive integer right triangle has two square legs. In particular, $x^4+y^4=w^4$ has no solution in positive integers, since $z=w^2$ would solve the stronger equation.

== A second descent, this time using area

A different question uses the same triangle classification. Can a right triangle with positive integer sides have square area? The smallest familiar example, $(3,4,5)$, has area 6. Scaling every side by an integer $d$ multiplies the area by $d^2$. Could that turn a nonsquare into a square?

A prime with odd valuation in the original area still has odd valuation after scaling. The area of any integer right triangle is an integer because at least one leg is even. Thus scaling cannot create a square area from a nonsquare one.

#plate[
  #plane(8,6,unit:15pt,axes:false,
    paths: ((muted,((0,0),(0,6),(8,6),(8,0),(0,0))), (rust,((0,6),(8,0))),(accent,((0,.6),(.6,.6),(.6,0)))),
    notes: ((4,-.65,[$2u v$]),(-1.34,3,[$u^2-v^2$]),(4.9,3.5,[$u^2+v^2$])))
][Two copies of an ordinary primitive triangle make a rectangle. With $u=2,v=1$ the legs are 3 and 4, so half the rectangle has area 6.]

Assume a triangle of square area exists and choose one with least hypotenuse. It must be primitive by the scaling argument. Using the parameters $u,v$ again, its area is

$ frac((u^2-v^2) dot 2u v,2)=u v(u+v)(u-v). $

All four factors are pairwise coprime. A divisor shared by $u$ or $v$ and either sum or difference would divide both $u$ and $v$. A common divisor of $u+v$ and $u-v$ divides $2u$ and $2v$, so it divides 2. The sum and difference are odd, leaving only 1.

#plate[
  #table(columns: 4, align: center,
    [$u$], [$v$], [$u+v$], [$u-v$],
    [$a^2$], [$b^2$], [$c^2$], [$d^2$])
][A product of pairwise coprime positive integers is a square only if each factor is a square. We have named their positive roots.]

In particular $c$ and $d$ are odd. Put $A=(c+d)/2$ and $B=(c-d)/2$. Since $u+v>u-v>0$, both are positive integers. Check what their squares and product do.

#worked[Build a smaller triangle of square area][
  $ A^2+B^2 &= frac(c^2+d^2,2)=u=a^2, \
    A B &= frac(c^2-d^2,4)=v/2=b^2/2. $

  So the sides $A,B,a$ form an integer right triangle. Its area is $(A B)/2=b^2/4$. The integer product $A B=b^2/2$ forces $b$ to be even, so this is the integer square $(b/2)^2$.

  Finally $a<=a^2=u<u^2+v^2$, the previous hypotenuse. We have contradicted the minimal choice. No such triangle exists.
]

== When the method transfers

Suppose a right triangle with rational sides had area 1. Choose a positive integer $D$ divisible by all three denominators. Scaling each side by $D$ gives an integer triangle with area $D^2$. The result we just proved excludes it.

The two descents begin with distinct conditions and use different constructions. In both, the moment of proof is the return to the starting problem. A smaller right triangle alone would not establish either result. Its new legs or area must obey the same square condition.

#practice[
+ Find all residues of squares and fourth powers modulo 16. Explain why two odd fourth powers cannot sum to a square.
+ In the first descent, why would $y^2=2u v$ alone fail to force $u$ and $v$ to be squares? Give a small numerical example.
+ Suppose $a,b$ are positive integers with $a b$ a square. Give an example with neither $a$ nor $b$ square, and state the extra condition used in the descents.
+ Prove that no two positive rational numbers have fourth powers summing to 1. Give the precise integer equation obtained by clearing denominators.
+ Three positive integer squares stand in arithmetic progression with a positive square common difference. Show that they would give a right triangle of square area. Use the two outer square roots to form the legs.
][
+ The square residues are $0,1,4,9$. This follows by squaring 0 through 7, since adding 8 leaves the square unchanged modulo 16. Squaring those four residues gives 0 or 1. Two odd inputs yield $1+1=2$, absent from the square list.
+ For $u=9,v=2$, we have $2u v=36$ while $v$ is not a square. The extra 2 matters. After finding which factor is even, remove the square factor 4 to get a product of coprime factors.
+ For instance, $2 times 8=16$. The shared prime 2 allows odd counts in the separate factors to combine into an even total. Coprimality prevents this transfer.
+ Write the numbers as $a/D$ and $b/D$ with a common positive denominator. The equation becomes $a^4+b^4=D^4$, which is impossible by the first descent.
+ Write the squares as $r^2,s^2,t^2$ in increasing order, with difference $k^2$. Then $r^2+t^2=2s^2$. The legs $t+r$ and $t-r$ have squares summing to $2(t^2+r^2)=4s^2$, so the hypotenuse is $2s$. The area is $(t^2-r^2)/2=k^2$, contradicting the second descent.
]

= Which circles hit a grid point?

The circle $x^2+y^2=65$ passes through $(1,8)$ and $(4,7)$. Move its squared radius up one unit to 66. Will the larger circle still pass through an integer point? We allow either coordinate to be zero.

#plate[
  #plane(9,9,unit:18pt,lattice:true,
    paths: ((accent,range(91).map(j=>(calc.sqrt(65)*calc.cos(j*1deg),calc.sqrt(65)*calc.sin(j*1deg)))),),
    points: ((rust,((1,8),(4,7),(7,4),(8,1))),),
    notes: ((2.1,8.65,[$(1,8)$]),(5.2,7.55,[$(4,7)$]),(8.3,4.35,[$(7,4)$]),(8.55,1.82,[$(8,1)$])))
][The first-quadrant arc for 65. Swapping two coordinates reflects a point across the line $y=x$.]

The issue is whether a positive integer $N$ is a sum of two squares. A complete answer will involve the prime factors of $N$, with special attention to the primes that are three above a multiple of four.

== A prime that cannot appear alone

Suppose $p equiv 3 thin (mod 4)$ is prime and $p divides x^2+y^2$. If $p$ does not divide $y$, multiply $x^2 equiv -y^2$ by the square of the inverse $u$ of $y$ modulo $p$. We get $(x u)^2 equiv -1$, impossible for this kind of prime.

Thus $p$ divides $y$. It must divide $x$ too, as $p divides x^2$. Write $x=p X$ and $y=p Y$. Then $N=p^2 (X^2+Y^2)$. Repeat on the smaller sum if $p$ still divides it. Each step removes two copies of $p$. The process must terminate, so $v_p (N)$ is even.

This excludes $66=2 times 3 times 11$ twice over. The primes 3 and 11 both leave remainder 3 modulo 4 and both appear just once.

== From a modular square to an actual square

We need a converse. The hard part is to show that every prime $p equiv 1 thin (mod 4)$ is itself a sum of two squares. We proved using factorials that some integer $r$ satisfies $r^2 equiv -1 thin (mod p)$. A congruence can tell us that $p$ divides a sum of squares. What would force that sum to *equal* $p$?

The answer is a size bound. A positive multiple of $p$ strictly below $2p$ must equal $p$. We will use the pigeonhole principle to make two small coordinates whose squares add to such a multiple.

#worked[The case $p=13$][
  Choose $r=5$ since $25 equiv -1 thin (mod 13)$. For $0<=a,b<=3$ write the residue of $a+5b$ in the table.

  #align(center, table(columns: 5, align: center,
    [$b$ / $a$], [0],[1],[2],[3],
    [0],[*0*],[1],[2],[3],
    [1],[5],[6],[7],[8],
    [2],[10],[11],[12],[*0*],
    [3],[2],[3],[4],[5]))

  There are sixteen cells and thirteen possible labels. Some label must repeat. The two marked zeros occur at $(0,0)$ and $(3,2)$. Their coordinate differences 3 and 2 satisfy $3+5 times 2 equiv 0$. Squaring $3 equiv -5 times 2$ gives $3^2 equiv -2^2$. Thus #box[$3^2+2^2$] is a positive multiple of 13. It is indeed 13.
]

== Why two small coordinates always exist

Let $h=floor(sqrt(p))$. Since a prime cannot be a perfect square, we have $h^2<p<(h+1)^2$. Consider all $(h+1)^2$ pairs $0<=a,b<=h$. Assign each pair the residue of $a+r b$ modulo $p$. There are only $p$ available labels, so two different pairs have a common label.

Subtract their coordinates, getting integers $x,y$ not both zero. We have $abs(x),abs(y)<=h$ and $x equiv -r y thin (mod p)$. Consequently

$ x^2+y^2 equiv (r^2+1)y^2 equiv 0 thin (mod p), $
$ 0 < x^2+y^2 <= 2h^2 < 2p. $

The two lines together imply $x^2+y^2=p$. Each part of the bound matters. Distinct pairs exclude zero, and the side length $h$ excludes every larger multiple of $p$.

#idea[The two-square theorem][
  A positive integer $N$ can be written $N=x^2+y^2$ with integers $x,y$ if and only if every prime congruent to 3 modulo 4 has even exponent in $N$.
]

== Put the factors back together

We proved necessity at the start. To finish sufficiency, assume all those exponents are even. Group the prime factors as follows.

#plate[
  #table(columns: 3, align: center,
    [Factor], [How it occurs], [Representation],
    [2], [Any number of copies], [$1^2+1^2$],
    [$p equiv 1 thin (mod 4)$], [Each copy], [Small-pair proof],
    [$q equiv 3 thin (mod 4)$], [Pairs $q^2$], [$q^2+0^2$])
][Each row supplies a sum of two squares. The integer 1 has representation $1^2+0^2$ and needs no prime factors.]

Two representations combine by the identity

$ (a^2+b^2)(c^2+d^2)=(a c-b d)^2+(a d+b c)^2. $

Expanding the two squares on the right cancels their mixed terms. Repeated use of the identity combines the representations for every factor in the table, proving sufficiency.

== More than one representation

Take $65=5 times 13$. Use $(2,1)$ for 5 and $(3,2)$ for 13. The product identity gives $(4,7)$, since $2 times 3-1 times 2=4$ and $2 times 2+1 times 3=7$. Change the sign of the second coordinate for 13. Now $(3,-2)$ gives $(8,-1)$. Both outcomes appear in the opening picture after taking absolute values.

#worked[Build a point at squared distance 325][
  First combine $(2,1)$ with itself to get $(3,4)$ representing 25. Combine this with $(3,2)$ representing 13. The result is

  $ (3 times 3-4 times 2, 3 times 2+4 times 3)=(1,18). $

  The check is $1^2+18^2=325$. Scaling $(3,2)$ by 5 would have given another point, $(15,10)$. Only the first of these two posts is visible from the origin.
]

== A geometric explanation

The product identity has a picture. Start with perpendicular arrows $(a,b)$ and $(-b,a)$. The second arrow comes from turning the first through a right angle. Each has length $sqrt(a^2+b^2)$. Walk $c$ copies of the first arrow and $d$ copies of the second, reversing direction for negative copies.

#plate[
  #plane(7,7,xmin:-1,unit:16pt,lattice:true,
    paths: ((accent,((0,0),(6,3))), (rust,((6,3),(4,7))), (ink,((0,0),(4,7)))),
    points: ((accent,((2,1),(4,2),(6,3))), (rust,((5,5),(4,7)))),
    notes: ((7,3,[$(6,3)$]),(5.25,7.1,[$(4,7)$]),(1.7,4.6,[$sqrt(65)$])))
][Here $(a,b)=(2,1)$. Three copies and a quarter turn followed by two copies give the first representation of 65.]

The end is $(a c-b d,b c+a d)$. The two legs have lengths $abs(c) sqrt(a^2+b^2)$ and $abs(d) sqrt(a^2+b^2)$. By Pythagoras the squared length of the direct route is $(a^2+b^2)(c^2+d^2)$.

#practice[
+ Decide whether each of 45, 70, 90 and 245 is a sum of two squares. Give coordinates whenever possible.
+ For $p=17$, use $r=4$. Give two distinct pairs from the prescribed square with equal labels $a+4b$ modulo 17. Recover a representation of 17.
+ In the general small-pair argument, what could go wrong if we used only $0<=a,b<h$? What could go wrong with a much larger square?
+ Find a point at squared distance $2 times 5 times 13$ using the product identity. Find another by starting from a different point for 65.
+ If $N=x^2+y^2$ with $gcd(x,y)=1$, prove that no prime congruent to 3 modulo 4 divides $N$. Show also that 4 cannot divide $N$.
+ Suppose a positive integer is the sum of two *rational* squares. Show that it is the sum of two integer squares as well.
][
+ We have $45=3^2 times 5=3^2+6^2$, $90=2 times 3^2 times 5=3^2+9^2$ and $245=5 times 7^2=7^2+14^2$. But $70=2 times 5 times 7$ contains the prime 7 to odd exponent, so it fails.
+ Here $h=4$. The pairs $(4,0)$ and $(0,1)$ both give label 4. Subtract to obtain $(4,-1)$ and the sum $16+1=17$.
+ The smaller square has $h^2<p$ pairs. Counting alone would no longer force a repeated label. A much larger square may give differences with $x^2+y^2>=2p$, so the congruence would allow larger multiples.
+ Combine $(1,1)$ with $(4,7)$ to get $(-3,11)$, giving $9+121=130$. Combining it with $(8,1)$ gives $(7,9)$, giving $49+81=130$.
+ Any such prime dividing $N$ divides both coordinates by the first argument of the lesson. This contradicts coprimality. If 4 divided the sum, each square would have to be 0 modulo 4, so both coordinates would be even.
+ Clear denominators to get $D^2 N=A^2+B^2$ for integers $A,B$ and a positive $D$. For each prime $q$ leaving remainder 3 modulo 4, the exponent $2v_q (D)+v_q (N)$ is even. Thus $v_q (N)$ is even. Apply the sufficiency direction to $N$.
]

= Fractions that home in on a target

A square has side 12 cm. Someone marks off 17 cm as its diagonal. Why is that close? The squared lengths differ by only $17^2-2 times 12^2=1$. For a larger drawing could we choose two new integers and make an even closer match in length?

Approximating $sqrt(2)$ by fractions answers the question. Rounding a decimal gives denominators 10, 100, 1,000 and so on. We would like the number itself to suggest useful denominators.

== Read the quotients

Begin with a rational target, $43/19$. Write down the integer part, then invert the fraction left over. Keep going until a whole number appears.

#plate[
  #table(columns: 3,align:center,
    [Division], [Current number], [Integer part],
    [$43=2 times 19+5$], [$43/19=2+5/19$],[2],
    [$19=3 times 5+4$], [$19/5=3+4/5$],[3],
    [$5=1 times 4+1$], [$5/4=1+1/4$],[1],
    [$4=4 times 1$], [$4/1=4$],[4])
][This is the Euclidean algorithm. Strictly decreasing positive remainders force it to stop for rational inputs.]

Putting each new number back into the previous line gives the *continued fraction*

$ 43/19 = 2+1/(3+1/(1+1/4)) = [2,3,1,4]. $

Here square brackets list the successive integer parts. To read them from the right, start with 4, take its reciprocal and add 1, take the reciprocal of that number and add 3, and so on.

#worked[Stop early][
  The successive truncations, or *convergents*, are $2/1$, $7/3$, $9/4$ and $43/19$. The third is just $1/76$ below the target because $4 times 43-9 times 19=1$. The second lies above it. Truncating a continued fraction can err in either direction.
]

== An irrational input

If $sqrt(2)=a/b$ in lowest terms, then $a^2=2b^2$ gives opposite parities for the exponents of 2. So $sqrt(2)$ is irrational. Its integer part is 1. Inverting its fractional part gives a surprise,

$ 1/(sqrt(2)-1) = sqrt(2)+1 = 2+(sqrt(2)-1). $

The fractional part has returned. Every later integer part is 2. The expansion starts $[1,2,2,2,dots]$. The dots record what the algorithm will do at every later step. We still owe a proof that finite truncations approach the target.

== Build the next numerator and denominator

For a positive target let $a_0,a_1,dots$ be the integer parts. All except possibly the first are positive. Write the $n$th convergent as $p_n/q_n$, starting with index 0. The following initial values make the same rule work at every step.

#idea[Two running columns][
  Start with $(p_(-2),q_(-2))=(0,1)$ and $(p_(-1),q_(-1))=(1,0)$. For $n>=0$ set

  $ p_n=a_n p_(n-1)+p_(n-2), $
  $ q_n=a_n q_(n-1)+q_(n-2). $

  The initial pairs are instructions for the calculation. The first actual fraction is $a_0/1$.
]

#plate[
  #table(columns: 5,align:center,
    [$n$],[$a_n$],[$p_n$],[$q_n$],[$p_n/q_n$],
    [0],[1],[1],[1],[1],
    [1],[2],[3],[2],[$1.50000$],
    [2],[2],[7],[5],[$1.40000$],
    [3],[2],[17],[12],[$1.41667$],
    [4],[2],[41],[29],[$1.41379$],
    [5],[2],[99],[70],[$1.41429$])
][Convergents for $sqrt(2)$, with decimal values rounded. For example, $41=2 times 17+7$ and $29=2 times 12+5$.]

#pagebreak(weak: true)
== Prove the instructions

Suppose the expansion has been read through $a_n$. Leave the next complete number as a variable $t>0$. We claim that

$ [a_0,dots,a_n,t] = (p_n t+p_(n-1))/(q_n t+q_(n-1)). $

For $n=0$ this says $a_0+1/t=(a_0 t+1)/t$. To extend a known formula by one level, replace $t$ by $a_(n+1)+1/u$. Multiply top and bottom by $u$. The new numerator becomes

$ (a_(n+1) p_n+p_(n-1))u + p_n = p_(n+1) u +p_n, $

and the denominator changes in exactly the same way. This proves the claim by induction. Setting $t=a_(n+1)$ also verifies the rule for the finite convergent ending there.

== Why the signs alternate

Define $D_n=p_n q_(n-1)-p_(n-1) q_n$. Its first value is $D_0=-1$. Substitution gives

$ D_n &= (a_n p_(n-1)+p_(n-2))q_(n-1) \
      &quad - p_(n-1)(a_n q_(n-1)+q_(n-2)) \
      &= p_(n-2)q_(n-1)-p_(n-1)q_(n-2) = -D_(n-1). $

Thus $D_n=(-1)^(n+1)$. Every convergent is in lowest terms because a common divisor would divide $D_n$. Consecutive ones are exactly $1/(q_n q_(n-1))$ apart for $n>=1$.

#worked[How close is one truncation?][
  For an irrational target $alpha$, the actual next complete number $t$ always exceeds 1. Subtract $p_n/q_n$ from the formula above to get

  $ alpha - p_n/q_n = (-D_n)/(q_n (q_n t+q_(n-1))). $

  The error changes sign at each step. Its magnitude is strictly less than $1/q_n^2$. The denominators tend to infinity since $q_0=1$, $q_1>=1$ and each later denominator is at least the sum of the previous two. Hence these fractions really approach $alpha$.
]

#pagebreak(weak: true)
== Return to the drawing

For side length $q_n$, the diagonal $q_n sqrt(2)$ differs from $p_n$ by less than $1/q_n$. For some pairs the difference of the squared lengths gives a sharper bound. For 29 and 41 we have $41^2-2 times 29^2=-1$, so

$ 29 sqrt(2)-41 = 1/(29 sqrt(2)+41) < 1/82. $

By comparison, $17-12 sqrt(2)=1/(17+12 sqrt(2))>1/34$. The larger square gives a *smaller absolute gap* between the two marked lengths. How can we keep producing such pairs? The signs $+1,-1$ in the differences of squares will guide the next lesson.

#practice[
+ Run the algorithm on $31/13$. Verify your expansion by calculating the convergents from left to right.
+ Explain why $[2,3,1,4]$ and $[2,3,1,3,1]$ have the same value. Which one would the quotient algorithm produce?
+ For $sqrt(2)$ find the convergent after $99/70$. Use the general bound to guarantee a maximum error in the corresponding diagonal length.
+ Let $alpha=(1+sqrt(5))/2$. Show that $alpha=1+1/alpha$. Find its first six convergents and name the recursion you see in the denominators.
+ Use $t>a_(n+1)$ in the error formula to prove the sharper bound #box[$abs(alpha-p_n/q_n)<1/(q_n q_(n+1))$] for irrational $alpha$. How does this explain the value of a large next integer part?
+ Let $a,b,c,d,u,v$ be integers with $b,d,v>0$ and $b c-a d=1$. Prove that #box[$a/b<u/v<c/d$] forces $v>=b+d$. Which fraction attains this denominator? Apply your result to $7/5$ and $17/12$.
][
+ Division gives successive remainders $5,3,2,1,0$ and quotients $2,2,1,1,2$. Starting with $2/1$ the rule gives $5/2$, $7/3$, $12/5$ and $(2 times 12+7)/(2 times 5+3)=31/13$.
+ The last part $[3,1]$ equals $3+1/1=4$. Both expressions agree. A final complete number 4 has no fractional part, so the algorithm ends there with $[2,3,1,4]$.
+ Double and add the preceding column to get $(2 times 99+41)/(2 times 70+29)=239/169$. The error in the ratio is below $1/169^2$. The diagonal differs from 239 by less than $1/169$ length unit.
+ Squaring gives $alpha^2=alpha+1$ and division by $alpha$ gives the relation. Since $1<alpha<2$ the same complete number returns, so every entry is 1. We get $1,2,3/2,5/3,8/5,13/8$. The denominators obey the Fibonacci recursion with initial terms 1 and 1.
+ Since $q_n t+q_(n-1)>a_(n+1)q_n+q_(n-1)=q_(n+1)$, the new bound follows. For fixed previous terms, a larger next integer part increases this denominator, improving the guarantee for the preceding approximation.
+ Both $b u-a v$ and $c v-d u$ are positive integers. Multiply them by $d$ and $b$ respectively and add to get $(b c-a d)v=v>=d+b$. The fraction $(a+c)/(b+d)$ lies between the two by cross-multiplication. For $5 times 17-7 times 12=1$, the minimum denominator is 17 and $24/17$ attains it.
]

= When a triangular number is a square

Draw dots in rows of lengths $1,2,dots,n$. For $n=8$ the total is 36, a perfect square. Is there another such triangular arrangement with more than 100 rows? Can we describe all row counts that work?

#plate[
  #plane(17,8,unit:15pt, axes:false,
    points:(
      (accent,range(1,9).map(j=>range(j).map(i=>(i,8-j))).flatten().chunks(2)),
      (rust,range(6).map(j=>range(6).map(i=>(i+11,j+1))).flatten().chunks(2))),
    notes: ((9,3.5,[$=$]),(3.5,-.85,[$1+2+dots+8$]),(13.5,-.85,[$6^2$])))
][Move each dot exactly once. Both piles have 36 dots.]

== Find the equation

Pairing the row lengths of one triangle with the reversed lengths of another gives $n$ pairs of sum $n+1$. A triangular number is therefore $n(n+1)/2$. For this to equal $m^2$, multiply by 8 and complete the square,

$ (2n+1)^2 - 2(2m)^2=1. $

Write $x=2n+1$ and $y=2m$. We need solutions of $x^2-2y^2=1$, an example of *Pell's equation* $x^2-D y^2=1$ with positive nonsquare integer $D$.

Will every positive solution give a triangular square? Since $x^2=2y^2+1$ is odd, $x$ is odd. Then $x^2 equiv 1 thin (mod 4)$ forces $y$ even. Thus we can recover $n=(x-1)/2$ and $m=y/2$ in every case.

== Multiply a pair by a pair

The expression $x^2-2y^2$ factors over the real numbers,

$ (x+y sqrt(2))(x-y sqrt(2))=x^2-2y^2. $

Call the second factor the *conjugate* of the first. Their product is the *norm*, written $N(x+y sqrt(2))$. The word norm here allows negative values. Irrationality of $sqrt(2)$ ensures that the integer coefficients of each number are unique.

Multiply two expressions and collect terms,

$ (x+y sqrt(2))(u+v sqrt(2)) = (x u+2y v)+(x v+y u)sqrt(2). $

Changing the sign of $sqrt(2)$ in both factors gives the conjugate of the product. Thus if $z,w$ are numbers of this form, rearranging the four factors shows $N(z w)=N(z)N(w)$.

#worked[Generate the first large square][
  The pair $(3,2)$ has norm 1. Its square is $17+12 sqrt(2)$, which gives the eight-row triangle. Multiply again by $3+2 sqrt(2)$. The result is $99+70 sqrt(2)$ and gives $n=49$, $m=35$. One more multiplication gives

  $ (3 times 99+4 times 70) + (2 times 99+3 times 70)sqrt(2) $
  $ = 577 +408 sqrt(2). $

  Thus $n=288$ and $m=204$. Indeed, $288 times 289/2=41,616=204^2$.
]

== A smaller step with alternating signs

We have $3+2 sqrt(2)=(1+sqrt(2))^2$. Set $u=1+sqrt(2)$, a number of norm $-1$. Multiplication by $u$ transforms a pair as follows,

$ (x,y) arrow.r (x+2y,x+y). $

Its norm changes sign every time. Beginning at $(1,0)$ generates the table.

#plate[
  #table(columns: 5,align:center,
    [$k$],[$x$ in $u^k$],[$y$ in $u^k$],[Norm],[Rows $n$],
    [0],[1],[0],[1],[0],
    [1],[1],[1],[$-1$],[—],
    [2],[3],[2],[1],[1],
    [3],[7],[5],[$-1$],[—],
    [4],[17],[12],[1],[8],
    [5],[41],[29],[$-1$],[—],
    [6],[99],[70],[1],[49],
    [7],[239],[169],[$-1$],[—],
    [8],[577],[408],[1],[288])
][Both columns agree with the numerators and denominators of the convergents to $sqrt(2)$ after the initial row.]

To explain that agreement, observe that $u^2=2u+1$. Multiply by $u^k$ and compare coefficients. Both coordinates follow the same recursion as the convergents with repeated entry 2. The pairs at exponents 1 and 2 are $(1,1)$ and $(3,2)$, so all later pairs agree as well.

== The difficult direction runs backward

Producing an unending list leaves open whether another solution lies between two listed pairs. Given any solution with $x,y>0$ of $x^2-2y^2=plus.minus 1$, try to undo the last step. Since $u^(-1)=sqrt(2)-1$, division by $u$ gives

$ (x+y sqrt(2))(sqrt(2)-1)=(2y-x)+(x-y)sqrt(2). $

The coefficients stay integral. We need the first one positive and the second both nonnegative and smaller than $y$.

#idea[Bounds for descent][
  For $y>=1$,

  $ y^2 <= 2y^2-1 <= x^2 <= 2y^2+1 < 4y^2. $

  Therefore $y<=x<2y$. This gives $2y-x>0$ and $0<=x-y<y$.
]

The new pair still has norm $plus.minus 1$ by multiplication. Its second coordinate decreases until it is zero. There the first coordinate must be 1. Reversing every step expresses the original number as $u^k$ for some $k>=1$. Norm 1 occurs precisely at even exponents.

#worked[The first solution beyond 100 rows][
  Every positive solution arises from some positive power of $3+2 sqrt(2)$. Both coordinates strictly increase as we multiply by this number. Hence the table rules out every row count between 49 and 288. The 288-row example is the first beyond 100.
]

Changing $D$ changes the argument. The descent used a particular multiplier with an integral inverse and strong inequalities for the smaller pair. For example, $1+sqrt(3)$ has norm $-2$. Its inverse already introduces halves. A different multiplier is needed there.

== Does every nonsquare $D$ work?

Now use $N(x+y sqrt(D))=x^2-D y^2$. The same multiplication proof applies. For any positive nonsquare integer $D$, the number $sqrt(D)$ is irrational since $D$ has a prime factor of odd exponent. Take its convergents $p/q$. There are infinitely many, with $abs(p-q sqrt(D))<1/q$. Hence

$ 0<abs(p^2-D q^2)<(p+q sqrt(D))/q < 2sqrt(D)+1. $

Only finitely many nonzero integers fit this bound. Some signed norm $m$ occurs infinitely often. Choose two distinct pairs $(p,q)$ and $(r,s)$ with both coordinate differences divisible by $abs(m)$. There are only $m^2$ pairs of remainders, even when $abs(m)=1$, and the convergent denominators grow without bound. Irrationality makes $p+q sqrt(D)$ and $r+s sqrt(D)$ distinct. Order them so their quotient exceeds 1.

$ z = (p+q sqrt(D))/(r+s sqrt(D))
    = ((p r-D q s)+(q r-p s)sqrt(D))/m. $

The coefficients are integers. The first numerator is congruent to $r^2-D s^2=m$ and the second to zero. Both norms in the quotient equal $m$, so $N(z)=1$. Its conjugate is $1/z$. Writing $z=x+y sqrt(D)$ gives $2x=z+1/z>0$ and #box[$2y sqrt(D)=z-1/z>0$]. This proves existence. Finding the smallest solution for a particular $D$ takes more work.

#practice[
+ Find the triangular square after the one with 288 rows. Give both $n$ and $m$, then check by multiplication.
+ Run the backward step repeatedly from $(41,29)$. Which power of $1+sqrt(2)$ does the pair represent?
+ Explain why no triangular square with a positive number of rows can use an odd $y$ in the transformed equation. Would the same argument work for $x^2-2y^2=-1$?
+ Write $x_k+y_k sqrt(2)=(3+2 sqrt(2))^k$. Prove $x_(k+2)=6x_(k+1)-x_k$. Deduce a rule using only row counts to generate successive $n_k$.
+ Show that $x^2-3y^2=-1$ has no integer solution. Produce three positive solutions to $x^2-3y^2=1$ by multiplication.
+ Prove that your list for $D=3$ continues to give *all* positive solutions. For $y>=1$, compare $x$ with $(3/2)y$ and $2y$, then multiply by $2-sqrt(3)$.
][
+ Multiplication by $3+2 sqrt(2)$ sends $(577,408)$ to $(3363,2378)$. Thus $n=1681$ and $m=1189$. The check is $1681 times 841=1,413,721=1189^2$.
+ The backward pairs are $(17,12)$, $(7,5)$, $(3,2)$, $(1,1)$ and $(1,0)$. Five divisions leave 1, so the original number is the fifth power.
+ The definition $y=2m$ already requires an even number. Conversely for norm 1, odd $x$ has square 1 modulo 4 so $2y^2$ is 0 modulo 4. For norm $-1$ the same calculation gives $2y^2 equiv 2 thin (mod 4)$, so $y$ must be odd.
+ Put $w=3+2 sqrt(2)$. Its inverse is $3-2 sqrt(2)$ and $w+w^(-1)=6$. Multiply by $w^(k+1)$ and compare rational parts. Substituting $x_k=2n_k+1$ gives #box[$n_(k+2)=6n_(k+1)-n_k+2$] with $n_0=0$ and $n_1=1$.
+ The negative equation would give $x^2 equiv 2 thin (mod 3)$, impossible. The first three powers of $2+sqrt(3)$ have pairs $(2,1)$, $(7,4)$ and $(26,15)$, each with norm 1.
+ For positive $x,y$, the equation gives $(9/4)y^2<3y^2+1=x^2<=4y^2$. Thus #box[$(3y)/2<x<=2y$]. Multiplication by $2-sqrt(3)$ gives $(2x-3y,2y-x)$ with positive first entry and $0<=2y-x<y$. Norm stays 1. Descend to $(1,0)$ and reverse using $2+sqrt(3)$.
]

= How a function sees the primes

Put the proper positive divisors of 28 in a row. Their sum is $1+2+4+7+14=28$. The number 6 also equals the sum of its proper divisors. How could we recognize large numbers with this property without listing every divisor?

An *arithmetic function* assigns a value to each positive integer. Let $tau(n)$ count the positive divisors and $sigma(n)$ add them, including $n$ itself. A number such as 28 is called *perfect*. In symbols, perfection means $sigma(n)=2n$.

== Separate the choices

For $n=72=2^3 times 3^2$ each positive divisor has form $2^i 3^j$ with $0<=i<=3$ and $0<=j<=2$. Every such choice works. Uniqueness of prime factorization prevents any duplication.

#plate[
  #table(columns:5,align:center,
    [Multiply], [$2^0$],[$2^1$],[$2^2$],[$2^3$],
    [$3^0$],[1],[2],[4],[8],
    [$3^1$],[3],[6],[12],[24],
    [$3^2$],[9],[18],[36],[72])
][The table counts twelve divisors. Sum across each row to find $15$, $3 times 15$ and $9 times 15$.]

Thus $tau(72)=4 times 3$ and $sigma(72)=(1+2+4+8)(1+3+9)=195$. The two functions answer different questions about the same rectangle.

What happens for $n=2^3 times 3^2 times 5$? Imagine a second copy of the rectangle with every entry multiplied by 5. We get $tau(n)=12 times 2=24$ and $sigma(n)=195(1+5)=1170$.

== Multiplication on coprime inputs

If $gcd(a,b)=1$, each divisor of $a b$ has a unique description $u v$ with $u divides a$ and $v divides b$. Send the prime powers to whichever side contains their prime. Consequently

$ tau(a b)=tau(a) tau(b), $
$ sigma(a b)=sum_(u divides a) sum_(v divides b) u v =sigma(a) sigma(b). $

Here and below, a sum over divisors uses only *positive* divisors. The double sum runs over every pair once.

#idea[Multiplicative functions][
  A function $f$ with $f(1)=1$ is *multiplicative* if $f(a b)=f(a) f(b)$ whenever $gcd(a,b)=1$. Given its values on prime powers, we know it everywhere. Simply multiply those values over the different prime factors of the input.
]

For prime powers, the divisors of $p^e$ are $1,p,dots,p^e$. Hence

$ tau(p^e)=e+1, quad sigma(p^e)=(p^(e+1)-1)/(p-1). $

For overlapping factors multiplication can fail. For instance, $tau(2)tau(4)=6$ while $tau(8)=4$. The proposed table would list the divisor 2 twice, once as $1 times 2$ and once as $2 times 1$.

== A function that counts visible posts

Let $phi(n)$ count the integers $k$ from 1 to $n$ with $gcd(k,n)=1$. This *Euler totient function* gives the visible posts on the column at $x=n$ up to height $n$. By convention $phi(1)=1$, consistent with counting the single point $(1,1)$.

#plate[
  #plane(12,4,unit:21pt,axes:false,
    points: (
      (accent,range(1,13).filter(k=>common(k,12)==1).map(k=>(k,2))),
      (muted,range(1,13).filter(k=>common(k,12)!=1).map(k=>(k,2)))),
    notes: range(1,13).map(k=>(k,1.26,[#k])) +
           range(1,13).map(k=>(k,2.77,[#common(k,12)])))
][For $n=12$, the top row gives each greatest common divisor. The coprime positions are 1, 5, 7 and 11.]

For a prime power $p^e$ with $e>=1$ we exclude exactly the $p^(e-1)$ multiples of $p$. So $phi(p^e)=p^e-p^(e-1)$. We still need a reason to multiply when the input has different prime factors.

#worked[Count invertible residue classes][
  For coprime $a,b>1$, the Chinese remainder theorem pairs classes modulo $a b$ with pairs of classes modulo $a$ and $b$. An integer is coprime to $a b$ exactly when it is coprime to both factors.

  Count the allowed pairs to get $phi(a b)=phi(a)phi(b)$. A factor 1 contributes #box[$phi(1)=1$]. For example, #box[$phi(72)=phi(8)phi(9)=4 times 6=24$].
]

#pagebreak(weak: true)
Writing $phi(p^e)=p^e (1-1/p)$ and multiplying gives

$ phi(n)=n product_(p divides n) (1-1/p), $

where the product runs over the distinct primes dividing $n$. An empty product equals 1. Each distinct prime contributes its correction factor exactly once.

== Construct an even perfect number

Take an integer $k>=2$ for which $M=2^k-1$ is prime. The number $N=2^(k-1)M$ has coprime factors. The divisor sum becomes

$ sigma(N) &= (2^k-1)(1+M) \
           &= M times 2^k = 2N. $

For $k=2,3,5$, the primes $3,7,31$ give the perfect numbers $6,28,496$. When $k=4$ the number 15 is composite. Its divisor sum is $1+3+5+15=24$, so replacing $sigma(15)$ with 16 would miss two divisors.

== Recover the prime from perfection

Now take an arbitrary even perfect number $N=2^(k-1)m$ with $k>=2$ and $m$ odd. The equation $sigma(N)=2N$ gives

$ (2^k-1)sigma(m)=2^k m. $

The consecutive integers $2^k-1$ and $2^k$ are coprime, so $2^k-1$ divides $m$. Write $m=(2^k-1)t$. Substitution and cancellation lead to a short equation,

$ sigma(m)=2^k t = m+t. $

But $t$ and $m$ are already two distinct positive divisors of $m$, since $2^k-1>=3$. Their sum accounts for *all* of $sigma(m)$. The divisor 1 must therefore be $t$, and $m$ has exactly two divisors. Hence $m=2^k-1$ is prime.

#idea[Euclid–Euler theorem][
  The even perfect numbers are precisely $2^(k-1)(2^k-1)$ with $2^k-1$ prime. The forward proof uses evenness to secure two distinct divisors in its last step.
]

== One more way to find a sum over divisors

The visible posts on a column account for the hidden ones as well. On the column $x=12$, choose the posts $(12,k)$ with $1<=k<=12$ and sort them by the common divisor $g=gcd(12,k)$. Divide both coordinates by $g$ to reach the nearest post on each ray.

#plate[
  #table(columns:4,align:center,
    [$g$],[Values of $k$],[New column $12/g$],[Count],
    [1],[1, 5, 7, 11],[12],[4],
    [2],[2, 10],[6],[2],
    [3],[3, 9],[4],[2],
    [4],[4, 8],[3],[2],
    [6],[6],[2],[1],
    [12],[12],[1],[1])
][The count in each row equals the totient of the new column. The sum is 12 because every original post occurs in one row.]

In general, the row for a divisor $g$ of $n$ consists of $k=g j$ where $1<=j<=n/g$ and $gcd(j,n/g)=1$. This row has $phi(n/g)$ entries. As $g$ runs through the divisors, $d=n/g$ does too. Thus $sum_(d divides n) phi(d)=n$. How can we undo this summation?

#practice[
+ Compute $tau$, $sigma$ and $phi$ at 84. Explain which factors can be separated.
+ Draw a divisor table for $2^2 times 5^2$. Describe which cell pairs with itself when we match $d$ with $100/d$.
+ Prove that $tau(n)$ is odd exactly when $n$ is a square. Give one argument with prime powers and another by pairing divisors.
+ A student claims that $phi(n)/n$ strictly decreases as $n$ increases. Give a counterexample, then describe all $n$ whose only prime factors are 2 and 3 and for which the ratio is $1/3$.
+ Prove that if $2^k-1$ is prime then $k$ is prime. Show that taking a prime exponent alone does not guarantee success by examining $k=11$.
+ Prove that $sigma(n)$ is odd exactly when $n$ is a square or twice a square.
][
+ The factors $4,3,7$ are pairwise coprime. Thus $tau(84)=3 times 2 times 2=12$, $sigma(84)=7 times 4 times 8=224$ and $phi(84)=2 times 2 times 6=24$.
+ The rows are $1,2,4$, then $5,10,20$, then $25,50,100$. Dividing 100 by an entry gives the entry opposite across the center. The middle entry 10 pairs with itself because $10^2=100$.
+ The product of the factors $e+1$ is odd precisely when all the exponents $e$ are even. These are the squares. Alternatively, every pair $d,n/d$ contributes two unless $d^2=n$, which occurs exactly once for a square.
+ We have $phi(6)/6=1/3$ while $phi(7)/7=6/7$. In the stated family both prime factors must occur to give $(1-1/2)(1-1/3)=1/3$. Thus $n=2^a 3^b$ with $a,b>=1$. Using just one prime gives $1/2$ or $2/3$, and $n=1$ gives 1.
+ For $k=a b$ with $a,b>1$, $2^k-1=(2^a-1)(1+2^a+dots+2^((b-1)a))$ has two nontrivial factors. The exponent 1 gives 1, so only primes remain possible. Yet $2^11-1=2047=23 times 89$.
+ For odd $p$, $sigma(p^e)$ adds $e+1$ odd numbers, giving an odd sum exactly when $e$ is even. For $p=2$ the sum is always odd. Hence the exponent of each odd prime must be even. An even exponent of 2 gives a square, and an odd exponent gives twice a square.
]

= Undo a sum over divisors

A workshop records a pattern count $f(n)$ for every positive length $n$. Its catalog lists only totals $F(n)=sum_(d divides n) f(d)$ that include designs of each shorter dividing length. Can we recover $f(12)$ directly from a few totals?

== Subtract two overlapping lists

Every proper divisor of 12 divides 6 or 4. Subtract $F(6)$ and $F(4)$ from $F(12)$. The resulting list looks wrong until we examine the overlap.

#plate[
  #table(columns: 7,align:center,
    [Input of $f$], [1],[2],[3],[4],[6],[12],
    [$F(12)$], [1],[1],[1],[1],[1],[1],
    [$-F(6)$], [$-1$],[$-1$],[$-1$],[0],[$-1$],[0],
    [$-F(4)$], [$-1$],[$-1$],[0],[$-1$],[0],[0],
    [$+F(2)$], [1],[1],[0],[0],[0],[0],
    [Sum],[0],[0],[0],[0],[0],[*1*])
][Each column records the coefficient of one unknown value. The last correction restores the entries that were subtracted twice.]

Thus $f(12)=F(12)-F(6)-F(4)+F(2)$. The denominators by which we divided 12 are $1,2,3,6$. Choose any subset of the distinct prime factors 2 and 3, divide by their product and use the sign determined by the size of the subset.

#worked[Read the totient from a sum][
  We know $sum_(d divides n) phi(d)=n$. Here $F(n)=n$, so the four terms give $phi(12)=12-6-4+2=4$. The middle terms remove multiples of 2 and of 3. The last corrects for the multiples of 6.
]

== Record the signs once

A positive integer is *squarefree* if no square of a prime divides it. Define the *Möbius function* $mu$ by these rules.

#idea[Weights for inclusion and exclusion][
  Start with $mu(1)=1$. For a product of $r$ distinct primes use $(-1)^r$. If any prime repeats, use 0. Thus $mu(6)=1$, $mu(30)=-1$ and $mu(12)=0$.
]

For a positive integer $m$ put $S(m)=sum_(d divides m) mu(d)$. We have $S(1)=1$. For $m>1$ choose just one prime $p$ dividing $m$. Pair each squarefree divisor missing $p$ with the divisor obtained by multiplying it by $p$. Each pair cancels, and all other divisors have zero weight.

#plate[
  #table(columns:4,align:center,
    [Without 2], [Weight], [With 2], [Weight],
    [1],[$+1$],[2],[$-1$],
    [3],[$-1$],[6],[$+1$],
    [5],[$-1$],[10],[$+1$],
    [15],[$+1$],[30],[$-1$])
][All squarefree divisors of 60 appear. Divisors such as 4 and 20 contribute zero.]

We have made a test for $m=1$ using only a divisor sum,

$ sum_(d divides m) mu(d)=cases(1 & "if" m=1, 0 & "if" m>1). $

This is precisely the test we need. Our catalog problem asks for one coefficient to survive and all the others to vanish.

== Prove the inversion formula

Suppose $F(n)=sum_(e divides n) f(e)$ for all positive integers. Form the weighted sum of totals and expand,

$ sum_(d divides n) mu(d) F(n/d)
  = sum_(d divides n) mu(d) sum_(e divides (n/d)) f(e). $

Fix the term $f(e)$. It appears once for each $d$ satisfying $d e divides n$. For $e divides n$, these are exactly the divisors $d$ of $n/e$. Its coefficient is therefore $S(n/e)$. The only surviving coefficient belongs to $e=n$, where it equals 1.

#idea[Möbius inversion][
  If $F(n)=sum_(d divides n)f(d)$, then

  $ f(n)=sum_(d divides n) mu(d)F(n/d). $

  All sums in this proof are finite. We changed which factor we chose first in the same list of products.
]

== Multiplication by collecting factor pairs

The expression used above has a useful symmetry. Define the *Dirichlet convolution* of two arithmetic functions by

$ (f ast g)(n)=sum_(a b=n) f(a) g(b). $

Use ordered positive pairs. Swapping them shows $f ast g=g ast f$. Either way of grouping three functions gives the same sum of $f(a)g(b)h(c)$ over $a b c=n$. This proves associativity.

Write $U(n)=1$ for every $n$, and let $E$ have value 1 at 1 and 0 elsewhere. We get $f ast E=f$ because only $b=1$ survives. The cancellation identity says $mu ast U=E$. Thus convolution by $mu$ undoes convolution by $U$ in *either* order.

#worked[The divisor functions revisited][
  Write $I(n)=n$. Counting the pairs $a b=n$ gives $U ast U=tau$. Adding their first entries gives $I ast U=sigma$. Inverting the totient sum gives $phi=I ast mu$. For $n=18$ this last identity gives $18-9-6+3=6$.
]

== How many patterns really need six beats?

A strip of six positions has a dot or a blank in each slot. Its starting position is marked, so shifting a dot to the right can change the design. Some strips consist of a shorter block repeated. We want the number whose *shortest repeating block* has length six.

#plate[
  #let strip(bits) = table(columns:6,align:center,inset:4pt,
    ..bits.map(b=>if b==1 { circle(radius:3.6pt, fill:accent) }
                         else { circle(radius:3.6pt, stroke:.8pt+muted) }))
  #grid(columns:(auto,auto),gutter:6pt,
    strip((1,0,1,0,1,0)),[Length 2],
    strip((1,1,0,1,1,0)),[Length 3],
    strip((1,1,0,0,1,0)),[Length 6])
][A block fills the strip by exact repetition from its marked start. The third strip fails each shorter possible length 1, 2 and 3.]

For a length $n$ strip repeat it indefinitely in both directions. Shifts that leave this pattern unchanged are closed under subtraction and include $n$. Let $d$ be the smallest positive such shift. Divide $n$ by $d$. The remainder is also a preserving shift and must be zero. Thus $d$ divides $n$, and the length $d$ block at the marked start determines the whole strip.

Let $f(d)$ count length $d$ strips having shortest shift $d$. Repeating one of these to fill length $n$ preserves that shortest shift. Hence every strip is counted exactly once in

$ 2^n=sum_(d divides n) f(d). $

Inversion gives $f(6)=2^6-2^3-2^2+2=54$. The last addition puts back the all-dot and all-blank strips, excluded twice in the subtraction.

#practice[
+ Compute $mu(1)$, $mu(18)$, $mu(42)$, $mu(210)$ and $mu(231)$. Verify the cancellation sum for $m=18$.
+ If $F(n)=sum_(d divides n) f(d)$, express $f(20)$ using four values of $F$. Use your formula when $F(n)=n^2$.
+ Find the number of length 12 dot-and-blank strips with shortest shift 12. How many such length 6 strips exist if each slot can instead take one of three colors?
+ Show that $mu$ is multiplicative. Find $mu(4)$ and explain why the stronger rule allowing arbitrary inputs fails.
+ Let $A,B$ be positive integers. Prove that $sum_(d divides A, d divides B) mu(d)$ is 1 for coprime inputs and 0 otherwise. Use it to count the integers $k$ from 1 to 50 with $gcd(k,12)=1$.
+ Suppose $f$ and $g$ are multiplicative. Prove that $f ast g$ is multiplicative by choosing divisors independently on two coprime inputs.
][
+ The values are $1,0,-1,1,-1$. Indeed, 18 contains $3^2$, while $42=2 times 3 times 7$, $210=2 times 3 times 5 times 7$ and $231=3 times 7 times 11$. On the divisors $1,2,3,6,9,18$ the weights $1,-1,-1,1,0,0$ sum to zero.
+ The squarefree divisors are $1,2,5,10$. Thus $f(20)=F(20)-F(10)-F(4)+F(2)$. Squaring gives $400-100-16+4=288$.
+ For length 12, $2^12-2^6-2^4+2^2=4020$. With three colors replace $2^n$ by $3^n$. Length 6 gives $729-27-9+3=696$.
+ For coprime $a,b$, a repeated prime in $a b$ occurs in one input and makes both sides zero. Otherwise their prime lists are disjoint and their lengths add, giving the product of signs. But $mu(4)=0$ while $mu(2)^2=1$.
+ The sum is $S(gcd(A,B))$ since common divisors are the divisors of the gcd. Sum this test over $k$ from 1 to 50. For each $d divides 12$ there are $floor(50/d)$ multiples of $d$, so the answer is $50-25-16+8=17$.
+ For coprime $m,n$ each divisor of $m n$ is uniquely $a b$ with $a divides m$ and $b divides n$. Its partner is $(m/a)(n/b)$. Both pairs of factors are coprime across the two inputs. Thus the summand splits as $f(a)g(m/a) f(b)g(n/b)$. Summing the independent choices gives $(f ast g)(m)(f ast g)(n)$, and the value at 1 is 1.
]

= Count beneath a hyperbola

For one integer, the number of divisors can be unpredictable. The consecutive values $tau(11),tau(12),tau(13)$ jump from 2 to 6 and back to 2. What should we expect *on average* among the integers from 1 through $N$?

Put $D(N)=sum_(n=1)^N tau(n)$. Each divisor $a$ of $n$ comes with one partner $b=n/a$. Instead of sorting by $n$, count all ordered pairs $(a,b)$ of positive integers with $a b<=N$.

#plate[
  #plane(12,12,unit:15pt,lattice:true,
    paths: ((ink,range(111).map(i=>(1+i/10,12/(1+i/10)))), (muted,((.5,3.5),(3.5,3.5),(3.5,.5)))),
    points: ((accent,range(1,4).map(i=>range(1,4).map(j=>(i,j))).flatten().chunks(2)),
             (rust,range(1,4).map(i=>range(4,calc.floor(12/i)+1).map(j=>(i,j))).flatten().chunks(2)),
             (rust,range(1,4).map(i=>range(4,calc.floor(12/i)+1).map(j=>(j,i))).flatten().chunks(2))),
    notes: ((2,-.75,[2]),(6,-.75,[6]),(12,-.75,[12]),(-.8,2,[2]),(-.8,6,[6]),(-.8,12,[12]),(6.7,5.8,[$a b=12$])))
][Pairs for $N=12$ include points exactly on the curve. Reflecting across $a=b$ exchanges the two long arms. The square contains nine points.]

In column $a$ there are $floor(N/a)$ choices of $b$. Thus

$ D(N) = sum_(a=1)^N floor(N/a). $

For 12 the column counts are $12,6,4,3,2,2$ followed by six ones. They sum to 35. The mean number of divisors is $35/12$, a little below three.

== Cut the work at the square root

Set $h=floor(sqrt(N))$. Any pair in the picture has $a<=h$ or $b<=h$, since $(h+1)^2>N$. Count the first $h$ columns and the first $h$ rows. Their intersection is the whole $h$ by $h$ square because $h^2<=N$.

#idea[Dirichlet's hyperbola method][
  Each arm occurs once and the square occurs twice. Correct the overlap to get

  $ D(N)=2sum_(a=1)^h floor(N/a) - h^2. $
]

#worked[Average through 100][
  The first ten column counts are

  $ 100,50,33,25,20,16,14,12,11,10. $

  Their sum is 291, so $D(100)=2 times 291-100=482$. Dividing by 100 gives a mean of 4.82 divisors.
]

Why worry about the number of terms? For a rough estimate replace $floor(N/a)$ by $N/a$. Each replacement introduces an error of less than 1. Adding these error bounds for the original formula gives a bound of $N$. In the shorter formula the total error is less than $2h$.

== Reading error estimates

We will write $A(N)=O(B(N))$ for a positive comparison function $B$ if there are constants $C$ and $N_0$ such that $abs(A(N))<=C B(N)$ whenever $N>=N_0$. This notation bounds size in either direction. For example, $7-3sqrt(N)=O(sqrt(N))$ because for $N>=1$ its magnitude is at most $10sqrt(N)$.

Write $H_h=1+1/2+dots+1/h$, the *harmonic sum*. Our estimate reads

$ D(N)=2N H_h-h^2+O(sqrt(N)). $

The last term stands for an unknown error of the stated size. Here we even know the error is nonpositive and has magnitude below $2sqrt(N)$.

== Compare a sum with an area

Use the area under $y=1/x$ from 1 to $t>=1$ as a picture of the natural logarithm $ln t$. One way to define $ln$ is by this area. For example, the area from $a$ to $a b$ equals the area from 1 to $b$. Stretching all widths by $a$ and shrinking all heights by $a$ preserves area and carries the curve to itself. Splitting the area at $a$ gives $ln(a b)=ln a+ln b$ for $a,b>=1$.

#plate[
  #box(width:260pt,height:132pt)[
    #let X(x)=20pt+35pt*x
    #let Y(y)=110pt-91pt*y
    #for i in range(1,6) {
      place(top+left, dx:X(i),dy:Y(1/i),rect(width:35pt,height:91pt/i, fill:wash,stroke:.65pt+accent))
      place(top+left, line(start:(X(i),Y(1/(i+1))),end:(X(i+1),Y(1/(i+1))),stroke:1.2pt+rust))
    }
    #place(top+left,line(start:(X(.5),Y(0)),end:(X(6.44),Y(0)),stroke:.8pt+ink))
    #for i in range(1,7) {
      place(top+left,dx:X(i)-4pt,dy:Y(0)+6pt,text(size:10pt,str(i)))
    }
    #for i in range(100) {
      let t = 1 + i/20
      place(top+left,line(start:(X(t),Y(1/t)),end:(X(t+.05),Y(1/(t+.05))),stroke:1.35pt+ink))
    }
    #place(top+left,dx:130pt,dy:29pt,[$y=1/x$])
  ]
][On the interval from $k$ to $k+1$ the taller rectangle has height $1/k$. The short horizontal mark gives the lower height $1/(k+1)$.]

On each interval the curve is trapped between those two heights. Since the width is one, adding the area bounds gives

$ H_(h+1)-1 <= ln(h+1) <= H_h. $

In particular $ln h <= H_h <= 1+ln h$. The lower bound uses $ln h<=ln(h+1)$ and the upper bound uses the first inequality one step earlier. Thus $H_h$ grows without bound, although the individual terms shrink to zero.

== Find the constant left over

Let $c_h=H_h-ln h$. The same area comparison gives

$ 0<=c_h-c_(h+1)<=1/h - 1/(h+1). $

Indeed, the difference is the area from $h$ to $h+1$ minus the shorter rectangle there. The sequence decreases and stays above zero. It has a limit $gamma$, Euler's constant, because a decreasing bounded real sequence approaches its greatest lower bound.

Add the inequalities up to index $k-1$. The middle and right expressions telescope, yielding $0<=c_h-c_k<=1/h-1/k$. Let $k$ tend to infinity. We have proved

$ H_h = ln h + gamma + O(1/h). $

Now $0<=sqrt(N)-h<1$, so $0<=ln(sqrt(N))-ln h<=1/h$ by the same upper rectangle. Also $N-h^2<2h+1$. Substituting in the hyperbola estimate gives

$ D(N)=N ln N + (2gamma-1)N + O(sqrt(N)), $

since $2 ln(sqrt(N))=ln N$ and $N/h=O(sqrt(N))$.

== Two meanings of a close estimate

The mean $D(N)/N$ therefore differs from $ln N + 2gamma-1$ by $O(1/sqrt(N))$. This gives an error tending to zero. In particular, dividing the mean by $ln N$ gives a ratio tending to 1. We write $D(N)/N tilde.op ln N$ for that last, less precise, statement.

#worked[Ratio or difference?][
  The quantities $ln N$ and $ln N+5$ have ratio tending to 1 because $5/(ln N)$ tends to zero. Their difference stays at five. Thus the ratio statement alone could never tell us which constant to add. The separate study of $H_h-ln h$ recovered that information.
]

Both estimates describe an average. A prime input still has just two divisors.

#practice[
+ Use the hyperbola method to find $D(20)$. Check the result independently by listing all twenty divisor counts.
+ At $N=48$ and $N=49$ what changes in $h$? Compute the difference $D(49)-D(48)$ both from the formulas and by counting divisors.
+ Explain the error made by doubling the first $h$ column counts and subtracting just $h$ for the diagonal.
+ Prove $N/h<=2sqrt(N)$ for $h=floor(sqrt(N))$, $N>=1$. Why does the harmonic error $O(1/h)$ become $O(sqrt(N))$ when multiplied by $2N$?
+ Show $H_N/(ln N)$ tends to 1. Does $H_N-ln N$ tend to zero? Use a finite bound from $h=2$ to decide.
+ Count ordered pairs $1<=a<b$ with $a b<=100$. Explain why the diagonal must now be treated separately.
][
+ With $h=4$ we get $2(20+10+6+5)-16=66$. The counts are $1,2,2,3,2,4,2,4,3,4$ and $2,6,2,4,4,5,2,6,2,6$. The two rows total 27 and 39.
+ At 48, $h=6$, so $D(48)=2(48+24+16+12+9+8)-36=198$. At 49, $h=7$ and $D(49)=2(49+24+16+12+9+8+7)-49=201$. The difference is 3, matching the divisors $1,7,49$.
+ Both the rows and columns include *every* pair in the $h$ by $h$ square. Subtracting only $h$ leaves $h^2-h$ extra copies. For example, $(1,2)$ and $(2,1)$ each occur twice when $h>=2$.
+ We have $sqrt(N)<h+1<=2h$. Thus $N/h=sqrt(N) times sqrt(N)/h<=2sqrt(N)$. An error of magnitude at most $C/h$ becomes at most $4C sqrt(N)$.
+ The ratio lies between 1 and $1+1/(ln N)$ for $N>1$. But $gamma>=c_2-1/2=1-ln 2>0$ since the area from 1 to 2 is smaller than the unit square. Hence the difference tends to a positive constant.
+ There are 482 ordered pairs and 10 with equal entries. The other 472 split evenly under swapping. Thus 236 have $a<b$.
]

= How fast does the prime count grow?

Write $pi(N)$ for the number of primes at most $N$. The letter with an argument denotes a counting function. The number $pi$ without an argument will still mean the usual circle constant.

#plate[
  #table(columns:4,align:center,
    [$N$],[$pi(N)$],[$pi(N)/N$],[$N/(ln N)$],
    [10],[4],[0.400],[4.34],
    [20],[8],[0.400],[6.68],
    [50],[15],[0.300],[12.78],
    [100],[25],[0.250],[21.71],
    [200],[46],[0.230],[37.75])
][A list of primes gives the middle columns. The last column is rounded to two decimal places. We will find a reason for the logarithm.]

We aim to prove there are positive constants $c,C$ such that, for all sufficiently large $N$,

$ c N/(ln N) <= pi(N) <= C N/(ln N). $

The lower bound demands many primes. The upper bound says the proportion of primes tends to zero. We can reach both conclusions using one large integer with carefully controlled prime factors.

== A large integer in a small space

Take $B_n=binom(2n,n)$ with $n>=1$. All subsets of a set of $2n$ elements number $2^(2n)=4^n$, since each element can be in or out. Group these subsets by size. The resulting $2n+1$ binomial coefficients add to $4^n$ and the middle one is largest.

Indeed, the ratio of entry $k+1$ to entry $k$ is $(2n-k)/(k+1)$. This exceeds 1 up to $k=n-1$ and falls below 1 for $k>=n$. The largest term lies between the average and the total,

$ 4^n/(2n+1) <= B_n <= 4^n. $

== Each prime has a limited share

All prime factors of $B_n$ are at most $2n$. From the factorial layers, $v_p (B_n)$ is bounded by the number of positive powers of $p$ at most $2n$. If this count is $e$, then $p^e<=2n$. Thus

$ p^(v_p (B_n)) <= 2n. $

For each prime, all its copies together contribute a factor of at most $2n$. The estimate works even if some primes contribute the factor 1. Multiplying over all $pi(2n)$ possible primes gives

$ 4^n/(2n+1) <= B_n <= (2n)^(pi(2n)). $

Taking logarithms turns that upper exponent into the quantity we want. Since $ln(2n)>0$,

$ pi(2n) >= (2n ln 2-ln(2n+1))/(ln(2n)). $

#worked[Through 100][
  Take $n=50$. The right side is about $14.049$. Since a count must be an integer, at least 15 primes lie at or below 100. The table records 25. We have room to improve the constant, but the denominator $ln(2n)$ has emerged directly from the limit on each prime's contribution.
]

To pass from even inputs to all large integers, use $n=floor(N/2)$. Then $2n>=N-1$, $pi(N)>=pi(2n)$ and $ln(2n)<=ln N$. For large $N$ the numerator is positive, giving

$ pi(N) >= ((N-1)ln 2-ln(N+1))/(ln N). $

The numerator divided by $N$ tends to $ln 2$. To see that the logarithm contributes zero in this limit, the area bound $ln t<=t-1$ gives $ln t=2ln(sqrt(t))<=2sqrt(t)$ for $t>=1$. Consequently we can use $c=(ln 2)/2$ for all sufficiently large $N$.

== Each large prime must occur

If $n<p<=2n$, then $p$ occurs in $(2n)!$ and is absent from both copies of $n!$. Every prime in this interval divides $B_n$. Thus the product of all these primes is at most $4^n$.

It helps to count a prime with weight $ln p$. Define

$ theta(N)=sum_(p<=N) ln p, $

where $p$ runs over primes. Our product bound becomes

$ theta(2n)-theta(n)<=2n ln 2. $

#plate[
  #table(columns:3,align:center,
    [Interval], [Primes], [Bound on added weight],
    [$(1,2]$], [2], [$2 ln 2$],
    [$(2,4]$], [3], [$4 ln 2$],
    [$(4,8]$], [5, 7], [$8 ln 2$],
    [$(8,16]$], [11, 13], [$16 ln 2$],
    [$(16,32]$], [17, 19, 23, 29, 31], [$32 ln 2$])
][The intervals include the right endpoint. Every prime up to 32 occurs once. The bounds add as a geometric sum.]

Adding through $2^k$ gives $theta(2^k)<2^(k+1)ln 2$. For any integer $N>=2$, take the least power of two at least $N$. It is less than $2N$, so $theta(N)<4N ln 2$.

There are at most $sqrt(N)$ primes up to $sqrt(N)$. Each prime above that threshold adds more than $(ln N)/2$ to $theta(N)$. Thus

$ pi(N) <= sqrt(N)+2theta(N)/(ln N)
          <= sqrt(N)+8 ln 2 dot N/(ln N). $

Since $ln N<=2sqrt(N)$, we have $sqrt(N)<=2N/(ln N)$. This proves the desired upper bound with $C=2+8 ln 2$. The two constant bounds leave open the finer question of whether the ratio to $N/(ln N)$ has a limit.

== Can sparse terms still have an infinite sum?

Although $pi(N)/N$ tends to zero, the sum of reciprocal primes diverges. There is a short independent argument using the harmonic sum.

For each prime $p<=N$, take $1+1/p+dots+1/p^N$. Multiply these finite sums. For every $n<=N$, unique prime factorization provides a choice of exponents producing $1/n$ exactly once. All remaining terms are positive. Replacing each factor by its full geometric sum only increases it. Thus

$ H_N <= product_(p<=N) 1/(1-1/p). $

Taking logarithms and using $ln t<=t-1$ for $t=p/(p-1)$ gives

$ ln H_N <= sum_(p<=N) ln (p/(p-1))
          <= sum_(p<=N) 1/(p-1) <= 2sum_(p<=N) 1/p. $

Because $H_N$ grows without bound, so does $ln H_N$. The sum on the right must grow without bound too. The contrast with squares is striking. For $n>=2$, $1/n^2 <= 1/(n-1)-1/n$, so the sum of reciprocal squares is at most 2.

#practice[
+ Calculate $B_6$ and factor it. Confirm the bounds on $p^(v_p (B_6))$ and identify the primes forced by $6<p<=12$.
+ In proving the lower bound, why would the assertion $B_n<=product_(p<=2n) p$ fail? Give a numerical example.
+ Bound $theta(64)$ by adding the six interval estimates. Then use the next power of two to bound $theta(50)$.
+ Prove that $pi(N)/N$ tends to zero. What does the lower bound say about $pi(N)$ itself?
+ Show that $sum_(p<=N)1/p >= (ln ln(N+1))/2$ for $N>=2$. State exactly which harmonic estimate you need.
+ A student proposes that the $k$th prime is at least $k^2$ for all large $k$. Disprove the proposal using the reciprocal sum.
][
+ We have $B_6=924=2^2 times 3 times 7 times 11$. The factors $4,3,7,11$ are each at most 12. Prime 5 gives factor 1. The forced primes are 7 and 11.
+ The proposed product uses a prime only once, although several factorial layers can contribute. For $n=5$, $B_5=252>2 times 3 times 5 times 7=210$.
+ Add $(2+4+8+16+32+64)ln 2=126 ln 2$. Thus $theta(50)<=theta(64)<=126 ln 2$ by monotonicity.
+ Divide the upper bound by $N$ to get at most $C/(ln N)$, tending to zero. The lower bound tends to infinity because $N/(ln N)>=sqrt(N)/2$. Thus the count grows while the proportion vanishes.
+ Use $H_N>=ln(N+1)$ from the taller rectangles. Then $2sum_(p<=N)1/p>=ln H_N>=ln ln(N+1)$ since the logarithm increases.
+ If the $k$th prime $p_k$ satisfied that estimate from some point on, then $1/p_k<=1/k^2$ there. The finitely many initial terms plus a bounded tail would give a bounded sum, contradicting divergence.
]

= A circle hidden in a sum of squares

The sum of reciprocal squares is bounded by 2. Its partial sums increase, so they approach a finite number. We write

$ S_n=sum_(k=1)^n 1/k^2, quad S=lim_(n arrow.r infinity) S_n. $

If every $d$th column and every $d$th row of a grid are marked, a fraction close to $1/d^2$ of all the points have both marks. This makes $S$ a natural quantity to understand before returning to our problem about visible posts.

#plate[
  #table(columns: 4,align:center,
    [$n$], [$S_n$], [Lower bound on $S$], [Upper bound on $S$],
    [5], [1.46361], [1.63027], [1.66362],
    [10], [1.54977], [1.64067], [1.64977],
    [20], [1.59616], [1.64378], [1.64617],
    [50], [1.62513], [1.64474], [1.64514])
][Each partial sum is rounded to five places. Bounds are rounded outward using the tail estimate below.]

The terms beyond $n$ are trapped between two telescoping sums. For $k>=2$,

$ 1/k-1/(k+1) < 1/k^2 < 1/(k-1)-1/k. $

Summing from $n+1$ onward gives $1/(n+1)<S-S_n<1/n$. This arithmetic narrows the answer quickly. But what could give the exact value?

== An angle that acts like a reciprocal

Write $t$ for an acute angle in radians. Recall that radians measure arc length on a circle of radius 1. The full circle has angle $2pi$ and area $pi$, so a sector of angle $t$ has area $t/2$.

#plate[
  #let u=50deg
  #let b=(calc.cos(u),calc.sin(u))
  #let z=(1,calc.tan(u))
  #plane(1.18,1.3,unit:119pt,axes:false,
    paths: ((muted,((0,0),(1,0),z,(0,0))),(rust,((1,0),b)),
            (accent,range(51).map(j=>(calc.cos(j*1deg),calc.sin(j*1deg)))),
            (ink,range(51).map(j=>(.22*calc.cos(j*1deg),.22*calc.sin(j*1deg))))),
    points: ((ink,((0,0),(1,0),b,z)),),
    notes: ((-.08,-.04,[$O$]),(1.06,-.05,[$A$]),(.55,.80,[$B$]),(1,1.29,[$T$]),(.32,.14,[$t$])))
][The triangle $O A B$ lies inside the sector from $A$ to $B$. The tangent at $A$ meets the extended radius $O B$ at $T$. Triangle $O A T$ contains the sector.]

Both triangles have base $O A=1$. Their heights are $sin t$ and $tan t$, so comparing areas and doubling gives $sin t<t<tan t$. Reciprocal squares reverse this order. Writing $cot t=frac(cos t,sin t)$, we obtain

$ cot^2 t < 1/t^2 < 1/(sin^2 t) = cot^2 t+1. $

This is useful because the two bounds differ by just 1. Choose $m=2n+1$ and $t_k=k pi/m$ for $k=1,dots,n$. The angles are all acute. Add the bounds and multiply by $pi^2/m^2$ to get

$ pi^2/m^2 C_n < S_n < pi^2/m^2 (C_n+n), $

where $C_n=sum_(k=1)^n cot^2 t_k$. The gap tends to zero because $n/m^2$ does. Our task has turned into an exact finite trigonometric sum.

== Why a polynomial helps

Suppose the $n$ distinct numbers $r_k=cot^2 t_k$ are roots of a polynomial with leading terms $a X^n+b X^(n-1)$ and $a!=0$. Then

$ a product_(k=1)^n (X-r_k) $

is that polynomial. Indeed, division by $X-r_k$ leaves the value at $r_k$ as remainder, so we can remove each distinct factor in turn. The coefficient of $X^(n-1)$ comes from selecting one $-r_k$ and the other $n-1$ terms $X$. Hence $C_n=-b/a$. We need just the top two coefficients.

The angles were chosen so that $sin(m t_k)=sin(k pi)=0$. To turn this into a polynomial, introduce a symbol $i$ with $i^2=-1$. Write $z(t)=cos t+i sin t$. The sine and cosine addition formulas give

$ z(t)z(u)=cos(t+u)+i sin(t+u)=z(t+u). $

Thus $z(t)^m=z(m t)$. In particular, the coefficient of $i$ in $(cos t+i sin t)^m$ is $sin(m t)$.

#worked[Try five equal steps][
  For $m=5$, put $c=cos t$ and $s=sin t$. To get a term with $i$ choose $i s$ from one, three or five factors. The signs alternate because $i^3=-i$ and $i^5=i$.

  $ sin(5t)=5c^4 s-10 c^2 s^3+s^5. $

  For $t=pi/5$ or $2pi/5$ the left side vanishes. Divide by $s^5$ to see that $X=cot^2 t$ solves $5X^2-10X+1=0$. Their sum is #box[$10/5=2$] since the two roots are distinct.
]

== Sum the roots in general

For odd $m=2n+1$, choosing $i sin t$ from $2j+1$ of the $m$ factors gives sign $(-1)^j$ in the imaginary part. Divide by $sin^m t$ at each angle $t_k$. The remaining power of $cot t$ is $m-(2j+1)=2(n-j)$. Thus our polynomial is

$ P(X)=sum_(j=0)^n (-1)^j binom(m,2j+1) X^(n-j). $

The values $cot^2 t_k$ are distinct because cotangent is positive and strictly decreasing on the acute angles. The leading coefficient is $m$, and the next is $-binom(m,3)$. It follows that

$ C_n = binom(m,3)/m = ((m-1)(m-2))/6. $

#idea[The sum of reciprocal squares][
  In the lower bound for $S_n$ we now have

  $ pi^2/m^2 C_n = pi^2/6 (1-1/m)(1-2/m). $

  This tends to $pi^2/6$. The upper bound differs by $n pi^2/m^2$, which tends to zero. Thus $S=pi^2/6$.
]

Only a finite polynomial was factored at each stage. The limit came after the two finite bounds were established.

#practice[
+ Derive the tail estimate by summing the inequalities through a finite $K$ before letting $K$ tend to infinity.
+ At $n=2$, compute both trigonometric bounds for $S_2$ in terms of $pi$ and check them numerically against $1+1/4$.
+ For $m=7$, write down $P(X)$. Use it to find the sum and product of the three squared cotangents.
+ Why choose $2n+1$ instead of $2n$? Inspect the last angle and the powers of cotangent for the even choice.
+ Find the sum of the reciprocals of the odd squares by removing the even terms. Then evaluate $1-1/2^2+1/3^2-1/4^2+dots$.
][
+ The lower sum is $1/(n+1)-1/(K+1)$ and the upper is $1/n-1/K$. Both last terms tend to zero. The gaps remain strict because even the first comparison at $k=n+1$ has a fixed positive gap on each side.
+ We have $m=5$ and $C_2=2$, so the bounds are $2pi^2/25$ and $4pi^2/25$, about 0.790 and 1.579. They enclose 1.25.
+ The polynomial is $7X^3-35X^2+21X-1$. The sum of roots is $35/7=5$. The constant term in $7 product_(k=1)^3 (X-r_k)$ is $-7r_1 r_2 r_3$, so the product is $1/7$.
+ For $m=2n$ the last angle reaches $pi/2$, where tangent is undefined. The exponents $m-(2j+1)$ are odd, so the expansion has an extra factor of cotangent. The odd choice keeps the angles acute and produces a polynomial directly in squared cotangents.
+ Even denominators contribute $S/4$. Hence the odd terms give $3S/4=pi^2/8$. Subtracting the even terms once more gives $S/2=pi^2/12$. These operations follow by first separating a finite sum through $2n$, then passing to the limit.
]

= How many posts can you see?

Stand again at the origin. A square plot contains one post at every integer point $(a,b)$ with $1<=a,b<=N$. Call the number visible from the origin $V(N)$. As the square expands, does the proportion $V(N)/N^2$ settle down?

#plate[
  #let posts(n)= {
    let grid=range(1,n+1).map(j=>range(1,n+1).map(i=>(i,j))).flatten().chunks(2)
    plane(n,n,unit:11pt,lattice:false,
      points: ((rulecolor,grid.filter(p=>common(..p)>1)),(accent,grid.filter(p=>common(..p)==1))),
      notes: ((n/2,-1.1,[$N=#n$]),))
  }
  #posts(8) #h(10pt) #posts(12)
][The dark points are visible. Each starts a ray of integer multiples. The pale points stand behind other posts.]

A post is visible precisely when $gcd(a,b)=1$. For one ray the proof used Bézout's identity. For many rays we can use the Möbius function to test this condition all at once.

== Exact counting by a change of order

Assign each post the weight $sum_(d divides gcd(a,b)) mu(d)$. The cancellation identity makes this weight 1 or 0 according to visibility. Add over all posts. Instead of fixing the post first, fix the divisor $d$. Both coordinates must be multiples of $d$, giving $floor(N/d)$ choices for each. Thus

$ V(N)=sum_(d=1)^N mu(d) floor(N/d)^2. $

#pagebreak(weak: true)
#worked[A square of side ten][
  Only squarefree $d$ contribute. Each row of the calculation accounts for all posts whose two coordinates are divisible by $d$.

  #align(center,table(columns:4,align:center,
    [$d$],[$mu(d)$],[$floor(10/d)^2$],[Contribution],
    [1],[1],[100],[100],
    [2],[$-1$],[25],[$-25$],
    [3],[$-1$],[9],[$-9$],
    [5],[$-1$],[4],[$-4$],
    [6],[1],[1],[1],
    [7],[$-1$],[1],[$-1$],
    [10],[1],[1],[1]))

  The total is 63. In particular, $(6,6)$ receives contributions $1-1-1+1=0$. A correction for the common divisor 6 is essential.
]

== Remove the floors with a price

Replacing $floor(N/d)^2$ by $(N/d)^2$ suggests the limit

$ T=sum_(d=1)^infinity mu(d)/d^2. $

This sum converges absolutely since $abs(mu(d))<=1$ and the reciprocal squares have finite sum. The difference between $T$ and its first $N$ terms has magnitude at most $1/N$ by the tail bound.

For any $u>=0$,

$ 0<=u^2-floor(u)^2=(u-floor(u))(u+floor(u))<=2u. $

Use this with $u=N/d$. Multiplying by $mu(d)$ can change signs. Add *magnitudes* to keep an upper bound. The total rounding error in $V(N)$ is at most #box[$sum_(d=1)^N (2N)/d=2N H_N$]. Divide by $N^2$ and include the tail to obtain

$ abs(V(N)/N^2-T)<= (2H_N+1)/N <= (3+2 ln N)/N. $

The right side tends to zero. We have proved a limit with an explicit error. Its value still contains infinitely many signs.

#pagebreak(weak: true)
== Evaluate the signed sum

Pair $T$ with $S=sum_(b>=1)1/b^2=pi^2/6$. If a product of sums could be sorted by $a b$, then all terms with the same product $m$ would contribute

$ sum_(a b=m) mu(a)/(a^2 b^2) = 1/m^2 sum_(a divides m) mu(a). $

This is 1 at $m=1$ and zero otherwise. To justify the sorting, first work in a finite square.

#plate[
  #plane(8,8,unit:16pt,
    paths: ((muted,((.5,2.5),(2.5,2.5),(2.5,.5))),
            (ink,range(71).map(j=>(1+j/10,8/(1+j/10))))),
    points: ((accent,range(1,9).map(i=>range(1,calc.floor(8/i)+1).map(j=>(i,j))).flatten().chunks(2)),
             (rust,range(1,9).map(i=>range(calc.floor(8/i)+1,9).map(j=>(i,j))).flatten().chunks(2))),
    notes: ((-.75,8,[8]),(8,-.75,[8]),(4,-.75,[4]),(-.75,4,[4])))
][In a square of side 8, group the points with $a b<=8$ by product. The remaining points have at least one coordinate greater than $sqrt(8)$.]

Multiply the first $M$ terms of $T$ and of $S$. The pairs with $a b<=M$ give exactly 1 by the finite calculation above. For every remaining pair, $a>h$ or $b>h$ where $h=floor(sqrt(M))$. The sum of their magnitudes is bounded by

$ 2 (sum_(a>h) 1/a^2)(sum_(b>=1) 1/b^2) <= 2S/h. $

This tends to zero. Since each finite sum approaches its own limit, the product approaches $T S$. We have therefore proved $T S=1$.

#idea[The visible proportion][
  In a growing square of positive integer coordinates,

  $ lim_(N arrow.r infinity) V(N)/N^2 = 1/S = 6/pi^2. $

  About 60.79% of the posts are visible. This fraction belongs to the limiting procedure of counting inside larger and larger squares.
]

#pagebreak(weak: true)
== What can we promise on a real plot?

For $N=10,000$, the explicit error is less than 0.00215. The predicted fraction $6/pi^2$ is about 0.60793. The bounds alone guarantee that between 60.5% and 61.1% of the hundred million posts are visible. An exact count would still use the formula with floors.

The circle constant entered through the reciprocal squares. Coprimality supplied signs that canceled against those squares. The first calculation on a single ray and the last calculation over a whole square express the same question about common divisors.

#practice[
+ Verify the two pictures by finding $V(8)$ and $V(12)$ from the signed formula. Which square has the larger visible fraction?
+ Count visible posts in the rectangle $1<=a<=8$, $1<=b<=12$. Explain why the calculation stops at $d=8$.
+ Prove the independent identity $V(N)=2sum_(n=1)^N phi(n)-1$ by dividing the plot along the diagonal. Use it to find $sum_(n=1)^12 phi(n)$.
+ Find a side length for which the error bound guarantees the visible proportion is within 0.001 of $6/pi^2$. You may choose a convenient power of ten.
+ How many posts in a square of side $N$ have greatest common divisor exactly $k$ for fixed $k>=1$ and $N>=k$? Find their limiting proportion as $N$ increases.
+ A number is squarefree if no prime square divides it. Show that its indicator is $sum_(d^2 divides n) mu(d)$. Count squarefree numbers through 100, then prove that their limiting proportion also equals $6/pi^2$.
][
+ At 8 the count is $64-16-4-1+1-1=43$. At 12 it is $144-36-16-4+4-1+1-1=91$. The smaller plot has the larger visible fraction since $43/64>91/144$.
+ Each divisor contributes $mu(d)floor(8/d)floor(12/d)$. Above 8 no first coordinate is available. We get $96-24-8-2+2-1=63$ visible posts.
+ For $b<=a$ the count at each $a$ is $phi(a)$. Reflection counts the other half including the diagonal. Only $(1,1)$ is visible on the diagonal, so subtract its duplicate. Thus the sum through 12 is $(91+1)/2=46$.
+ Take $N=100,000$. Then $(3+2ln N)/N<frac(27,10^5)=0.00027$, which is smaller than 0.001. This gives a sufficient side length without claiming it is smallest.
+ Divide both coordinates by $k$. We obtain exactly the visible posts in the square of side $m=floor(N/k)$, so the count is $V(m)$. The proportion equals $(V(m)/m^2)(m/N)^2$. The limits are $6/pi^2$ and $1/k^2$, giving $6/(pi^2 k^2)$.
+ Let $r$ be the product of the primes whose squares divide $n$, using 1 for an empty product. The nonzero terms in the indicator are the divisors of $r$. Their weights sum to 1 precisely when $r=1$. Summing through $N$ gives $sum_(d<=sqrt(N)) mu(d)floor(N/d^2)$. At 100 this is $100-25-11-4+2-2+1=61$. After division by $N$ the total floor error is at most $sqrt(N)/N$, and the sum without floors tends to $T=6/pi^2$.
]
