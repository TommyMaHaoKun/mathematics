#import "../press.typ": *
#show: course.with("modular-arithmetic", 14, 17, [A dial jumps four places at a time. Which labels can it reach, and when will two dials agree?])
#start[You can use negative integers, divide with remainders, work with prime factors and powers, and solve a linear equation.][You will prove the rules of congruence, solve equations on a cycle, synchronize schedules, and use remainders to prove when an integer equation is impossible.]

#let dial(m, route: (), marked: (), r: 56pt, node: 9.6pt) = {
  let c = r + node + 2pt
  let angle(k) = (360deg * k / m)
  let coord(k) = (c + r * calc.sin(angle(k)), c - r * calc.cos(angle(k)))
  box(width: 2*c, height: 2*c)[
    #place(top + left, dx: c - r, dy: c - r, circle(radius: r, stroke: 1.1pt + rulecolor))
    #for (a,b) in route.slice(0,calc.max(0,route.len()-1)).zip(route.slice(calc.min(1,route.len()))) {
      let (x,y) = coord(a)
      let (z,t) = coord(b)
      let len = calc.sqrt(calc.pow((z - x)/1pt,2) + calc.pow((t - y)/1pt,2)) * 1pt
      let u = (z - x) / len
      let v = (t - y) / len
      let endx = z - u*(node+2.3pt)
      let endy = t - v*(node+2.3pt)
      place(top + left, line(start: (x,y), end: (endx,endy), stroke: 1.25pt + rust))
      for s in (-1,1) {
        place(top + left, line(start: (endx - 5pt*u + s*3pt*v, endy - 5pt*v - s*3pt*u),
          end: (endx,endy), stroke: 1.3pt + rust))
      }
    }
    #for i in range(m) {
      let (x,y) = coord(i)
      let active = marked.contains(i) or route.contains(i)
      place(top + left, dx: x - node, dy: y - node,
        circle(radius: node, inset: 0pt, fill: if active { accent } else { white },
          stroke: if active { .8pt + accent } else { .7pt + muted },
          align(center + horizon, text(size: 10pt, weight: if active { "bold" } else { "regular" },
            fill: if active { white } else { ink }, str(i)))))
    }
  ]
}

= A clock with seven stops

A rehearsal repeats every seven days. Call the opening day 0 and use its weekday as the top of a dial. One day forward turns the hand one stop clockwise. Where is the hand after 17 days? Where was it four days before opening?

#plate[
  #grid(columns: 2, column-gutter: 27pt, row-gutter: 8pt, align: center,
    dial(7, route: (0,1,2,3)), dial(7, route: (0,6,5,4,3)),
    [$17 = 2 times 7 + 3$], [$-4 = (-1) times 7 + 3$])
][On the left, two full turns have been left out. On the right, four counterclockwise steps reach the same label.]

These dates differ by 21 days, exactly three weeks. A dial preserves the position in a cycle and discards the number of complete turns. The same arithmetic describes this clock, the last digit of a sum and the colors on a repeating strip.

== One standard label

Fix an integer $m>=2$, the *modulus*. The dial has labels $0,1,dots,m-1$. Every integer $a$ can be written

$ a = q m + r, quad 0 <= r < m, $

where $q$ and $r$ are integers. To find $r$, locate the multiple of $m$ at or just below $a$ on a number line and count forward. Consecutive multiples are $m$ apart, so the count lies in the required range.

Why is the answer unique? If two different allowed labels described the same position, their difference would be a nonzero multiple of $m$. Their distance is less than $m$, too small for that. The label $r$ is the *least nonnegative residue* of $a$ modulo $m$.

When the input is negative, rounding the quotient toward zero can leave a negative remainder. Use the multiple at or just left of the input. A seven-stop dial calls the stop just before 0 by the name 6.

#worked[One step before a full turn][
  To reduce $-29$ modulo 7, note that $-29$ sits just below $-28$. Go back to $-35$ and count forward six.

  $ -29 = (-5) times 7 + 6 $

  The expression $-29=(-4) times 7-1$ also describes the dial position. It uses a signed step of $-1$ instead of the standard label 6.
]

== A relation between two integers

Write $m divides d$ when $d=m k$ for an integer $k$. This allows zero and negative multiples. In particular, $m divides 0$.

#idea[Congruence][
  We write $a equiv b thin (mod m)$, read “$a$ is congruent to $b$ modulo $m$,” when #box[$m divides (a-b)$]. A full turn has size $m$, so two congruent integers label the same stop.
]

To see exactly how this relates to division, write $a=q m+r$ and $b=s m+t$ with standard remainders. Subtract to obtain

$ a-b=(q-s)m+(r-t). $

If $r=t$, the difference is a multiple of $m$. Conversely, if $m$ divides $a-b$, it also divides $r-t$. As $abs(r-t)<m$, we get $r=t$. Testing the difference and comparing the remainders give the same answer.

== One stop, many names

All the integers at stop 3 on our original dial form a *residue class*. Write it as $[3]_7$. Its members are exactly the integers $3+7k$, with $k$ any integer.

#plate[
  #table(columns: 5, align: center,
    [$k=-2$], [$k=-1$], [$k=0$], [$k=1$], [$k=2$],
    [$-11$], [$-4$], [$3$], [$10$], [$17$])
][Each entry in the lower row is a representative of the same class. The row extends forever in both directions.]

We can say $17 equiv -4 thin (mod 7)$ or $[17]_7=[-4]_7$. The first compares two integers by their positions. The equality in the second compares two sets with exactly the same members. As ordinary integers, 17 and $-4$ differ by 21.

Every integer lies in exactly one standard class. If two classes shared a member, reducing that member would give both labels. The uniqueness of a standard label forces the labels to agree, so the two classes would be identical.

== When does the label recover the date?

A rehearsal sheet says an event was on a day congruent to 3 modulo 7. We also know it fell from day 15 through day 20. The date must be 17. The preceding possible date, 10, is too early. The next, 24, is too late.

#plate[
  #table(columns: 7, align: center,
    [Day], [15], [16], [17], [18], [19], [20],
    [Label], [1], [2], [3], [4], [5], [6])
][Different dates in this window have different labels. Label 0 does not occur in it.]

#worked[How long a window is safe?][
  Two dates in a run of seven consecutive days differ by at most six. If they share a label, their difference must be a multiple of 7. The only such difference is zero.

  Each label therefore occurs at most once. With seven days and seven labels it must occur exactly once. In an eight-day window, the two endpoints already repeat a label.
]

The same argument works for any modulus $m$. Every run of $m$ consecutive integers contains exactly one representative of each class. We can pick whichever run is easiest to work with.

#practice[
+ Find the least nonnegative residues of $38$, $-38$, $-40$ and 0 modulo 8. Give a division equation for each.
+ Which of $-23$, $-9$, 7, 11 and 31 belong to $[3]_7$? Use differences.
+ A calendar starts with Monday at 0. What weekdays are day 100 and day $-100$?
+ Find every modulus $m>=2$ for which $47 equiv 11 thin (mod m)$. Why is the list finite? What changes if both entries are 11?
+ Prove that if $a equiv b thin (mod m)$ and $b equiv c thin (mod m)$, then $a equiv c thin (mod m)$. Give the reason using the differences.
+ Find the unique representative of $[4]_9$ from $-12$ through $-4$. Why do these endpoints give exactly one choice?
][
+ The equations are $38=4 times 8+6$, $-38=(-5) times 8+2$, $-40=(-5) times 8+0$ and $0=0 times 8+0$. The residues are 6, 2, 0 and 0.
+ Subtract 3 to obtain $-26,-12,4,8,28$. Only 28 is a multiple of 7, so only 31 belongs.
+ Since $100=14 times 7+2$, day 100 is Wednesday. We have $-100=(-15) times 7+5$, giving Saturday.
+ The difference is 36. Its divisors above 1 are $2,3,4,6,9,12,18,36$. No larger positive number divides 36. For two copies of 11 the difference is zero, which every allowed modulus divides.
+ Write $a-b=k m$ and $b-c=l m$ for integers $k,l$. Adding gives $a-c=(k+l)m$. The last expression is a multiple of $m$, so the desired congruence holds.
+ Going back nine from 4 gives $-5$, which lies in the window. The nine consecutive integers from $-12$ through $-4$ contain one representative of each class modulo 9.
]

= Which moves respect the dial?

Two people stand by an eight-stop dial. One calls the marked stop 5. The other calls it $-3$. If each adds six steps, do they agree on the destination? What if each triples the starting number instead?

Try both calculations before looking at the table. A useful operation on classes must give the same final class whichever name we choose for the input.

#plate[
  #table(columns: 4, align: center,
    [Input], [Add 6], [Triple], [Square],
    [$5$], [$11$], [$15$], [$25$],
    [$-3$], [$3$], [$-9$], [$9$],
    [Common label], [$3$], [$7$], [$1$])
][Read down each column. The ordinary outputs differ, but in every column the difference is a multiple of 8.]

== Adding turns, subtracting turns

Suppose $a equiv b thin (mod m)$ and $c equiv d thin (mod m)$. Write $a=b+m u$ and $c=d+m v$ for integers $u,v$. Adding gives

$ a+c = b+d + m(u+v). $

The result differs from $b+d$ by whole turns. Thus #box[$a+c equiv b+d thin (mod m)$]. The subtraction proof replaces $u+v$ with $u-v$.

Taking $a$ and $b$ to be the same number also proves that shifting two congruent numbers by an equal amount preserves congruence. The shift is reversible. From $x+9 equiv 4 thin (mod 13)$, subtract 9 to get $x equiv -5 equiv 8 thin (mod 13)$.

== Multiplying two uncertain labels

Changing just one representative is straightforward. If $a-b$ is divisible by $m$, so is $c(a-b)$ for any integer $c$. Therefore we may replace $a c$ by $b c$. Then replace $c$ by $d$. This proves $a c equiv b d thin (mod m)$.

#worked[A second proof of the product rule][
  Compare the products directly by inserting $b c$ and taking it away again.

  $ a c - b d &= a c - b c + b c - b d \
                &= (a-b)c + b(c-d). $

  Each difference in parentheses is a multiple of $m$. So is the sum on the right.
]

#idea[Doing arithmetic with classes][
  Add, subtract or multiply representatives, then take the resulting class. These operations are *well defined*, meaning that the output class is independent of all choices of representatives. For example,

  $ [a]_m [b]_m = [a b]_m. $

  The same rules let you reduce intermediate results as soon as they appear.
]

== Choose small representatives

Find the residue of $98 times 103 - 41$ modulo 10. Only the last digit matters. The first factor could be 8 or $-2$, the second is 3 and the final term is 1. The negative representative gives

$ 98 times 103 - 41 equiv (-2) times 3-1 equiv -7 equiv 3 thin (mod 10). $

For a check, $98 times 103=10094$. Subtracting 41 gives 10053, which ends in 3.

Repeated multiplication gives the power rule. If $a equiv b thin (mod m)$ then #box[$a^k equiv b^k thin (mod m)$] for every positive whole number $k$. Replace each of the $k$ copies of $a$ in turn. This reasoning covers any polynomial with integer coefficients, because it is built from sums and products with fixed integer constants.

#worked[A polynomial on a seven-stop dial][
  Suppose $x equiv 6 thin (mod 7)$. Find the residue of $2x^3-5x+4$. Using #box[$x equiv -1 thin (mod 7)$] makes the powers easy.

  $ 2x^3-5x+4 equiv 2(-1)^3-5(-1)+4 equiv 7 equiv 0 thin (mod 7). $

  The polynomial is divisible by 7 whenever $x$ is one below a multiple of 7.
]

== Three moves to question

First, can we reduce the *exponent* modulo the same number? We know #box[$6 equiv 1 thin (mod 5)$], but $2^6=64$ has residue 4 and $2^1$ has residue 2. An exponent counts factors. It plays a different role from a factor.

Second, can a product have label 0 when neither factor has label 0? Yes. On a six-stop dial, $2 times 3 equiv 0 thin (mod 6)$. The two factors together supply the prime factors needed for a full turn.

#plate[
  #table(columns: 7, align: center,
    [$x$], [0],[1],[2],[3],[4],[5],
    [$2x$ modulo 6], [0],[2],[4],[0],[2],[4],
    [$5x$ modulo 6], [0],[5],[4],[3],[2],[1])
][Multiplication by 2 merges input labels. Multiplication by 5 uses each output once.]

Third, can we cancel an equal factor on both sides? The middle row gives #box[$2 times 1 equiv 2 times 4 thin (mod 6)$], yet 1 and 4 are distinct stops. To undo multiplication we must understand exactly when a row repeats.

== Make a row without multiplying

Cover the middle row of the table. Start with 0. To get the next entry, add 2 and return to the standard label. The rule works because $2(x+1)=2x+2$. As you continue, the entries visit $0,2,4$ over and over. The last row uses a step of 5, equivalent to stepping back by one.

#plate[
  #grid(columns: 2, column-gutter: 24pt, row-gutter: 6pt, align: center,
    dial(6, route: (0,2,4,0), r: 41pt), dial(6, route: (0,5,4,3,2,1,0), r: 41pt),
    [Step of 2], [Step of 5])
][A row of products becomes a walk on a dial. The second walk reaches all labels exactly once before returning.]

#practice[
+ Reduce $(-49) times 36+79$ modulo 7 in two small steps.
+ Suppose $a equiv 4$ and $b equiv -2$ modulo 9. Find the least nonnegative residues of $a-b$, $a b$ and $a^2+b^2$.
+ Prove that $x^2+3x+2$ is divisible by 5 whenever $x$ is one less than a multiple of 5. Find a second class with the same property.
+ Give two different labels on an eight-stop dial that become equal after multiplication by 4. Which outputs are possible?
+ A student reasons that $x^2 equiv 1 thin (mod 8)$ forces $x equiv 1 thin (mod 8)$. Square all eight input labels to check the claim.
][
+ The first factor is a multiple of 7, so the product drops out. The remaining 79 is $11 times 7+2$, giving residue 2.
+ Replace the inputs by 4 and $-2$. The difference is 6, the product is $-8$ with residue 1, and the sum of squares is $16+4=20$ with residue 2.
+ At $x equiv -1$ the expression becomes $1-3+2=0$ modulo 5. Also $x^2+3x+2=(x+1)(x+2)$, so every $x equiv -2 thin (mod 5)$ works by making the second factor a multiple of 5.
+ The labels 1 and 3 give 4 and 12, both at stop 4. Every even input gives a multiple of 8 after multiplication by 4. An odd input supplies one extra 4. The only outputs are 0 and 4.
+ Squaring 0 through 7 gives residues $0,1,4,1,0,1,4,1$. Every odd label squares to 1, so the proposed conclusion misses three other classes.
]

= The first return

Place a marker at 0 on a twelve-stop dial. Move it four places clockwise on each beat. How many beats before it first returns to 0? Change the jump to five places and predict what will happen before drawing.

#plate[
  #grid(columns: 2, column-gutter: 19pt, row-gutter: 7pt, align: center,
    dial(12, route: (0,4,8,0), r: 66pt),
    dial(12, route: (0,5,10,3,8,1,6,11,4,9,2,7,0), r: 66pt),
    [Jump of 4], [Jump of 5])
][The first path closes after three moves. The second visits every stop before it closes. The crossings in the center are not stops.]

A jump of four can only give multiples of four because a full turn, twelve, is also a multiple of four. With a jump of five, no factor above 1 is shared with the size of the dial. The difference between the drawings depends on this shared factor.

== A return is an exact division

For a positive jump $s$ and modulus $m$, the position after $t$ beats is $s t$ modulo $m$. We seek the smallest positive $t$ for which $m divides s t$. A choice always exists because $t=m$ works.

Let $g=gcd(s,m)$, the greatest positive integer dividing both. Write $s=g u$ and $m=g v$. Then $u$ and $v$ are *coprime*, meaning their greatest common divisor is 1. Any larger common factor could have been included in $g$.

Now $m divides s t$ means $g v divides g u t$, or equivalently $v divides u t$. We canceled $g$ from an ordinary equality $g u t=k g v$ for some integer $k$. Notice that the modulus changed too.

== The missing factors must come from somewhere

If $v$ and $u$ are coprime and $v divides u t$, every prime copy needed to form $v$ must come from $t$. Indeed, a prime dividing $v$ cannot occur in $u$. By uniqueness of prime factorization, $t$ supplies the whole required count. Thus $v divides t$.

For $v=1$ the conclusion holds automatically. In every case the least positive choice is $t=v$. Conversely $s v=g u v=m u$, a whole number of turns.

#idea[First return rule][
  A jump of size $s>0$ on a dial of size $m$ returns to its start for the first time after

  $ T = m/gcd(s,m) $

  moves. All return times are multiples of $T$. We call $T$ the *period* of the walk.
]

#worked[Jump by eight on a twenty-stop dial][
  Here $gcd(8,20)=4$. Divide the jump and the dial size by 4 to get 2 and 5. The least positive number of jumps needed is 5.

  $ 0 -> 8 -> 16 -> 4 -> 12 -> 0 $

  A jump of eight advances two places among the five accessible labels. Each return covers two full turns of the original dial.
]

== Count the distinct stops

Could the marker revisit some earlier label before it returns to 0? If beats $i$ and $j$, with $0<=i<j<T$, gave the same label, then $m$ would divide $s j-s i=s(j-i)$. A return in $j-i$ beats would be possible. This would be a positive return time smaller than $T$.

Consequently the first $T$ labels are all distinct. Starting at 0, every visited label is a multiple of $g$, since both the jump and the modulus are multiples of $g$. The standard labels contain exactly $m/g=T$ such multiples. We visit all of them.

== What if we start somewhere else?

Start at stop $c$. After $t$ beats the position is $c+s t$ modulo $m$. Compared with the walk from 0, every visited stop has moved by $c$. To return to $c$ we still require $m divides s t$. The shift changes the set of accessible labels when it changes the remainder of $c$ modulo $g$.

#plate[
  #table(columns: 5, align: center,
    [Start], [Beat 1], [Beat 2], [Beat 3], [Remainder on division by 4],
    [0],[4],[8],[0],[0],
    [1],[5],[9],[1],[1],
    [2],[6],[10],[2],[2],
    [3],[7],[11],[3],[3])
][On the twelve-stop dial a jump of four separates the labels into four complete circuits. Each row returns to its start.]

Starting at 5 gives the same circuit as starting at 1, with the entries in a different cyclic order. Starting at 6 gives a different circuit. A jump in the opposite direction runs the same circuit backward. A jump of zero keeps the marker in place and gives period 1.

#practice[
+ Find the period of a jump of 6 on a fifteen-stop dial. List the stops from 0 until the first return.
+ Repeat from stop 2. Can you reach 11? Can you reach 12? Explain without extending the list past one period.
+ On a twelve-stop dial, list every positive jump smaller than 12 that visits every stop. What do these jumps share?
+ A walk on 18 stops has period 3. Find all possible positive jumps below 18. Explain why none are missing.
+ Two markers start together on a 20-stop dial. One jumps forward by 7 each beat and the other by 3. When do they first meet again? Which label do they meet on if they start at 0?
][
+ The greatest common divisor is 3, so the period is $15/3=5$. The route is $0,6,12,3,9,0$.
+ Add 2 to each label of the first route. We obtain $2,8,14,5,11,2$. The accessible labels have remainder 2 on division by 3. Thus 11 works and 12 does not.
+ The period equals 12 precisely when the jump and 12 are coprime. Excluding multiples of 2 and 3 leaves 1, 5, 7 and 11.
+ We need $gcd(s,18)=18/3=6$. Only the positive multiples of 6 below 18 can qualify. Both 6 and 12 have exactly this greatest common divisor with 18.
+ The difference in their positions grows by four per beat. It first returns to zero modulo 20 after $20/4=5$ beats. Their labels are $35$ and $15$ before reduction, so they meet at stop 15.
]

= Undoing multiplication

A dial has eleven stops. A machine replaces an input $x$ by $4x$ modulo 11. The output is 7. Can you tell what went in? Can you find one rule to undo the machine for *every* output?

#plate[
  #table(columns: 7, align: center,
    [Input], [0],[1],[2],[3],[4],[5],
    [Output], [0],[4],[8],[1],[5],[9],
    [Input], [6],[7],[8],[9],[10],[],
    [Output], [2],[6],[10],[3],[7],[])
][The output 7 sits under input 10. More useful is the input giving output 1. It tells us how to undo every multiplication by 4.]

The entry $4 times 3 equiv 1 thin (mod 11)$ lets us reverse the machine by multiplying by 3. If $y equiv 4x$, then $3y equiv 12x equiv x$ modulo 11. For $y=7$, we get $x equiv 21 equiv 10$ as the table predicted.

#idea[Multiplicative inverse][
  An integer $u$ is an *inverse* of $a$ modulo $m$ if $a u equiv 1 thin (mod m)$. We call the class of $a$ a *unit* when such a $u$ exists. Its inverse class is often written $a^(-1)$ when the modulus is understood.
]

Two possible inverse labels must coincide. If $a u equiv 1$ and $a v equiv 1$, multiply out $u(a v)$ and $(u a)v$. These are the same product. The first is congruent to $u$ and the second to $v$, so $u equiv v$ modulo $m$.

== Exactly when is there an inverse?

An inverse is an input that reaches stop 1 in the multiplication row for $a$. For a positive $a$, the return-time argument showed that this row reaches exactly the multiples of $gcd(a,m)$. For a negative $a$, set $gcd(a,m)=gcd(abs(a),m)$ and reduce $a$ to its standard label. Adding a multiple of $m$ to $a$ preserves every common divisor of the pair. For $a=0$ the greatest common divisor is $m$, and a row of zeros misses 1.

Hence an inverse exists precisely when $a$ and $m$ are coprime. In particular, when the modulus is prime, every nonzero class has an inverse. For a composite modulus we need to test the shared factors.

== How to find one with remainders

A product $a u$ congruent to 1 has the form $1+k m$. Move the multiple to the left to get $a u - k m=1$. This asks for a way of making 1 by adding or subtracting integer multiples of $a$ and $m$.

Consider the inverse of 17 modulo 43. Begin by dividing 43 by 17 and keep dividing the previous divisor by the new remainder.

#plate[
  #table(columns: 2, align: center,
    [Divide], [Keep the remainder],
    [$43=2 times 17+9$], [$9=43-2 times 17$],
    [$17=1 times 9+8$], [$8=17-9$],
    [$9=1 times 8+1$], [$1=9-8$],
    [$8=8 times 1$], [0])
][Each right-hand expression uses earlier entries. Substitute upward from 1 until only 17 and 43 remain.]

#worked[Back to the two original numbers][
  $ 1 &= 9-8 \
      &= 9-(17-9) \
      &= 2 times 9-17 \
      &= 2 times (43-2 times 17)-17 \
      &= 2 times 43-5 times 17. $

  Reducing modulo 43 removes the first term. Thus $(-5) times 17 equiv 1 thin (mod 43)$. The standard inverse label is $43-5=38$. Check with #box[$17 times 38=646=15 times 43+1$].
]

Why does the procedure reach 1 for coprime inputs? In a division $A=B q+r$, any divisor shared by $A$ and $B$ divides $r=A-B q$. Conversely, any divisor shared by $B$ and $r$ divides $A$. Each step preserves the common divisors. The positive remainders strictly decrease, so division eventually ends at zero. The last nonzero divisor is the greatest common divisor.

Reading the steps of *Euclid's algorithm* backward gives Bézout's identity. For any two positive integers $a,m$ we can write $gcd(a,m)=u a + v m$ for integer coefficients $u,v$. This gives a second proof of the inverse rule when the greatest common divisor is 1.

== What survives a cancellation?

If $a$ has an inverse, multiplying both sides of $a x equiv a y thin (mod m)$ by it gives #box[$x equiv y thin (mod m)$]. Suppose $a$ has no inverse. The multiplication row repeats, so some different inputs have the same output. Exactly which ones?

#worked[Canceling with a smaller modulus][
  Suppose $6x equiv 6y thin (mod 15)$. Then $6(x-y)=15k$ for some integer $k$. Divide by 3 to get $2(x-y)=5k$. Since 2 and 5 share no prime, 5 must divide $x-y$.

  Thus $x equiv y thin (mod 5)$. We cannot strengthen 5 back to 15 in general. For example, inputs 1 and 6 give outputs 6 and 36, equal modulo 15.
]

#idea[Cancellation rule][
  Let $g=gcd(a,m)$ for $a>0$. Then

  $ a x equiv a y thin (mod m) quad <=> quad x equiv y thin (mod m/g). $

  Divide the ordinary divisibility statement $m divides a(x-y)$ by $g$ and use the fact that $a/g$ and $m/g$ are coprime. The reverse follows by multiplying back. If $g=m$, the reduced modulus 1 means every pair of integers agrees.
]

#practice[
+ List the units modulo 12. Find an inverse for each and check the products.
+ Find the inverse of 9 modulo 26 by working backward through Euclid's algorithm. Use it to solve $9x equiv 7 thin (mod 26)$.
+ Does 15 have an inverse modulo 35? Explain by using both the shared divisor and the equation $15u+35v=1$.
+ Find the strongest conclusion from $18x equiv 18y thin (mod 24)$. Give two unequal labels modulo 24 with the same output.
+ Show that if $a$ is its own inverse modulo a prime $p$, then $a equiv 1$ or $a equiv -1$ modulo $p$. Test the conclusion modulo 8.
][
+ The labels coprime to 12 are 1, 5, 7 and 11. Their squares are 1, 25, 49 and 121. Each leaves 1 modulo 12, so each unit here is its own inverse.
+ The divisions give $26=2 times 9+8$ and $9=8+1$. Thus $1=9-8=3 times 9-26$. The inverse is 3. Multiply the equation by 3 to get $x equiv 21 thin (mod 26)$. Indeed $9 times 21=189=7 times 26+7$.
+ The greatest common divisor is 5, so no inverse exists. Every expression $15u+35v$ is a multiple of 5 and hence cannot equal 1.
+ The greatest common divisor is 6. Cancel to obtain $x equiv y thin (mod 4)$. This is exact because the implication works both ways. For example, 0 and 4 give outputs 0 and 72, congruent modulo 24.
+ From $a^2 equiv 1$ we get $p divides (a-1)(a+1)$. A prime dividing a product divides one of its factors by prime factorization. Thus one of $a-1,a+1$ is zero modulo $p$. Modulo 8 the label 3 squares to 1 yet differs from both 1 and 7.
]

= One equation, several answers

A painter numbers twelve marks around the rim of a wheel. The pointer starts at 0 and advances eight marks at each push. How many pushes put mark 4 at the pointer? What about mark 5?

#plate[
  #grid(columns: 2, column-gutter: 16pt, align: center + horizon,
    dial(12, route: (0,8,4,0), r: 62pt),
    table(columns: 2, align: center,
      [Pushes], [Mark],
      [0, 3, 6, 9], [0],
      [1, 4, 7, 10], [8],
      [2, 5, 8, 11], [4]))
][Among twelve input labels, four reach each marked stop. Nine of the stops never meet the pointer.]

The equation $8x equiv 4 thin (mod 12)$ has four solutions among the standard labels. The equation $8x equiv 5 thin (mod 12)$ has none. Both outcomes come from the same greatest common divisor, 4.

== Check reachability first

Consider a *linear congruence*

$ a x equiv b thin (mod m). $

The coefficients $a,b$ are given integers. We want every possible integer $x$. Reduce $a$ to a standard label. If this gives zero, the left side is always zero. Either every input works or none do, according as $b$ is or is not divisible by $m$.

For a positive $a$, let $g=gcd(a,m)$. Any solution satisfies $a x - b = k m$ for some integer $k$. Rearrange to get $b=a x-k m$. Both terms are divisible by $g$. A necessary condition is therefore $g divides b$. Thus mark 5 is out of reach.

== Divide the entire equation

If $g$ divides $b$, write $a=g A$, $b=g B$ and $m=g M$. The ordinary equation $a x-b=k m$ becomes

$ g(A x-B)=k g M. $

Divide both sides by $g$ to obtain $A x-B=k M$. Equivalently, #box[$A x equiv B thin (mod M)$]. By construction $A$ and $M$ are coprime. The inverse of $A$ gives exactly one solution class modulo $M$.

#worked[Recover every original label][
  Solve $14x equiv 21 thin (mod 35)$. The greatest common divisor is 7, which divides 21. Divide 14, 21 and 35 by 7 to obtain

  $ 2x equiv 3 thin (mod 5). $

  An inverse of 2 is 3. Multiplying by 3 gives $x equiv 9 equiv 4 thin (mod 5)$. The full answer in integers is $x=4+5k$, with $k$ any integer.

  To give the labels modulo 35, begin at 4 and step by 5 until the next step would leave the standard range. The seven answers are $4,9,14,19,24,29,34$.
]

#plate[
  #table(columns: 4, align: center,
    [Input $x$], [$14x$], [Multiple removed], [Residue],
    [4],[56],[35],[21],
    [9],[126],[105],[21],
    [14],[196],[175],[21])
][Increasing $x$ by 5 adds 70 to the product. That is two whole turns, so the residue stays fixed.]

The smaller modulus describes the spacing of the answers. Keeping just the first answer would lose six of the original labels. Dividing the two coefficients while leaving the modulus at 35 would silently change the problem.

#idea[The count of solutions][
  Let $0<a<m$ and $g=gcd(a,m)$. If $g$ fails to divide $b$, there are no solutions. Otherwise, solve the reduced equation modulo $M=m/g$. Let $x_0$ be its standard solution.

  The solutions modulo $m$ are $x_0,x_0+M,dots,x_0+(g-1)M$. They increase by $M$ each time and all lie in the standard range $0$ through $m-1$, so they give distinct classes. The next step adds a complete turn to $x_0$. Thus there are exactly $g$ solutions.
]

== A window on the integer answers

A light starts at mark 5 on an eighteen-stop dial. It moves eight places per second. The camera is active at whole seconds from 20 through 35. At which of these seconds will it see the light at mark 17?

#worked[Keep the starting position][
  Write $5+8t equiv 17 thin (mod 18)$. Subtracting 5 gives $8t equiv 12 thin (mod 18)$. The greatest common divisor is 2. Divide through by 2.

  $ 4t equiv 6 thin (mod 9) $

  Since $4 times 7=28 equiv 1 thin (mod 9)$, we obtain $t equiv 42 equiv 6 thin (mod 9)$. The nonnegative times begin $6,15,24,33,42$. Only #box[24 and 33] fall in the window.
]

The same answer survives a direct check. At $t=24$ the unreduced position is $5+8 times 24=197$, which is 17 above 180. Nine more seconds add 72, exactly four turns.

#practice[
+ Solve $8x equiv 4 thin (mod 12)$ by division and an inverse. Compare with the opening dial.
+ Solve $12x equiv 15 thin (mod 18)$ or explain why no solution exists.
+ Give all standard solutions of $15x equiv 10 thin (mod 25)$. Check the spacing by considering a single step between solutions.
+ Solve $-6x+7 equiv 1 thin (mod 15)$. List the solutions between $-10$ and 10, including endpoints.
+ What happens to $18x equiv b thin (mod 9)$ when $b=0$? When $b=3$? Give the numbers of standard solutions.
+ A wheel has 16 marks. A pointer starts at 3 and advances 6 per beat. A visitor watches from beat 10 through beat 30. When will it show 13?
][
+ Divide by 4 to get $2x equiv 1 thin (mod 3)$. The inverse of 2 is 2, so $x equiv 2 thin (mod 3)$. The original labels are 2, 5, 8 and 11, just as in the table.
+ The greatest common divisor of 12 and 18 is 6. Since 6 fails to divide 15, no solution exists. Every difference $12x-18k$ is a multiple of 6.
+ Divide all three numbers by 5 to get $3x equiv 2 thin (mod 5)$. Multiply by 2 to get $x equiv 4 thin (mod 5)$. The labels are $4,9,14,19,24$. A step of 5 adds 75 to the product, which is three full turns.
+ Subtract 7 and reverse both signs to get $6x equiv 6 thin (mod 15)$. Divide by 3 to get $2x equiv 2 thin (mod 5)$, hence $x equiv 1 thin (mod 5)$. In the stated range the solutions are $-9,-4,1,6$.
+ The left side is always 0 modulo 9. All nine standard labels work when $b=0$. None works when $b=3$.
+ Subtract 3 to get $6t equiv 10 thin (mod 16)$. Reducing gives $3t equiv 5 thin (mod 8)$. Since 3 is its own inverse, $t equiv 15 equiv 7 thin (mod 8)$. The times are 7, 15, 23, 31 and so on. Only 15 and 23 fall in the visit.
]

= When two schedules agree

A pottery studio opens its kiln every five days, beginning on day 2. A photographer comes every seven days, beginning on day 4. What is the first day the photograph can catch an opening? How far apart are all later opportunities?

#plate[
  #table(columns: 8, align: center,
    [Kiln day], [2],[7],[12],[17],[22],[27],[32],
    [Modulo 7], [2],[0],[5],[3],[1],[6],[4])
][Read the kiln days in steps of five. Look for the photographer's label, 4, in the second row.]

Day 32 works. To see why the pattern repeats and what happens for longer cycles, turn the two schedules into a system of congruences.

$ x equiv 2 thin (mod 5), quad x equiv 4 thin (mod 7). $

== Substitute one complete answer

The first condition says exactly that $x=2+5t$ for an integer $t$. Substitute this into the second condition. We get $2+5t equiv 4 thin (mod 7)$, so $5t equiv 2 thin (mod 7)$. Multiplication by 3 is the inverse of multiplication by 5 here. Thus $t equiv 6 thin (mod 7)$.

The variable $t$ counts five-day intervals since the first kiln opening. It is easy to stop at 6 and report the wrong unit. Convert it back to a date.

#worked[The first date and the next][
  At $t=6$ we get $x=2+5 times 6=32$. This is also $4+7 times 4$, so both schedules agree.

  Substituting $t=6+7k$ gives $x=32+35k$. The preceding solution is day $-3$, before either schedule begins. All later meetings are 35 days apart.
]

== Why all pairs of labels occur

Every step down the list of kiln dates adds 5 modulo 7. Since $gcd(5,7)=1$, the list visits every label on the seven-stop dial before repeating. Whatever the photographer's starting day, a meeting is possible.

#idea[Chinese remainder theorem for two moduli][
  Suppose $m,n>=2$ are coprime. Given any two integers $a,b$, the system

  $ x equiv a thin (mod m), quad x equiv b thin (mod n) $

  has exactly one solution class modulo $m n$.
]

For existence, put $x=a+m t$. It remains to solve $m t equiv b-a thin (mod n)$. Coprimality gives an inverse for $m$ modulo $n$, so a solution exists. If $x$ and $y$ both work, their difference is divisible by $m$ and $n$. These share no prime. The prime factors of both, with all their multiplicities, occur in $x-y$ if the difference is nonzero. Thus $m n$ divides $x-y$, also true when the difference is zero. This is uniqueness modulo the product.

== A two-coordinate view

Every label modulo 15 can be recorded as a pair, its residues modulo 3 and modulo 5. Find 8 in the table below. The row records 2 modulo 3 and the column records 3 modulo 5.

#plate[
  #table(columns: 6, align: center,
    [Row / column], [0],[1],[2],[3],[4],
    [0],[0],[6],[12],[3],[9],
    [1],[10],[1],[7],[13],[4],
    [2],[5],[11],[2],[8],[14])
][Every pair of coordinates names one label from 0 through 14. Read the row modulo 3 and the column modulo 5.]

We can add or multiply two labels by doing the same operation separately on their coordinates. Take $8 times 11$. The entries are $(2,3)$ and $(2,1)$. Multiply the first coordinates modulo 3 to get 1. Multiply the second coordinates modulo 5 to get 3. The cell $(1,3)$ gives 13. Indeed $88=5 times 15+13$.

#worked[A formula for the table][
  The entry 10 has coordinates $(1,0)$. The entry 6 has coordinates $(0,1)$. To reach $(a,b)$, use $10a+6b$ and reduce modulo 15.

  For $(2,3)$ the formula gives $20+18=38$, with residue 8. The factor 10 carries the row without changing the column. The factor 6 carries the column without changing the row.
]

== When the periods share a factor

Consider $x equiv 3 thin (mod 8)$ and $x equiv 7 thin (mod 12)$. The moduli have greatest common divisor 4. The target labels 3 and 7 are congruent modulo 4. That agreement is necessary because a single $x$ must have the same residue whichever route we use to reduce it to a four-stop dial.

Put $x=3+8t$. The second equation gives $8t equiv 4 thin (mod 12)$, so $2t equiv 1 thin (mod 3)$. Hence $t equiv 2 thin (mod 3)$ and $x=19+24k$. The spacing is 24, the least common multiple of 8 and 12.

#idea[The precise compatibility test][
  For $g=gcd(m,n)$, substitution always gives $m t equiv b-a thin (mod n)$. The linear equation has a solution exactly when $g divides (b-a)$. If it does, the values of $t$ are spaced $n/g$ apart. The values of $x$ are therefore spaced $(m n)/g$ apart, the least common multiple of the moduli.
]

== Three or more schedules

Combine two schedules into one and carry its full repeat length forward. For instance, add a third condition $x equiv 1 thin (mod 3)$ to the kiln problem. Since $x=32+35k$, reduce modulo 3 to get $2+2k equiv 1$. This gives $2k equiv 2$ and hence $k equiv 1 thin (mod 3)$. Thus $x=67+105j$ for any integer $j$. A direct check gives residues 2, 4 and 1 for the three original moduli.

#practice[
+ Solve $x equiv 1 thin (mod 4)$ and $x equiv 2 thin (mod 5)$. Give the full solution and its first nonnegative member.
+ Use the two-coordinate table to find the residue of $7 times 14$ modulo 15. Verify directly.
+ Find numbers playing the roles of 10 and 6 for a table with rows modulo 4 and columns modulo 7. Use them to find the label with coordinates $(3,5)$.
+ Determine which of the two systems $x equiv 2 thin (mod 6)$, $x equiv b thin (mod 9)$ are solvable for $b=4$ and $b=5$. Solve every compatible one.
+ A train departs at minutes congruent to 3 modulo 8. A bus arrives at minutes congruent to 7 modulo 12. List all simultaneous events in the first hour, starting with minute 0.
+ A bell rings whenever the kiln opens and the photographer comes on a day that is also a multiple of 4. Find the first such day after day 100.
][
+ Write $x=1+4t$. Then $4t equiv 1 thin (mod 5)$, so $t equiv 4$. Substitution gives $x=17+20k$. The preceding value is $-3$, so 17 is the first nonnegative solution.
+ The coordinates are $(1,2)$ and $(2,4)$. Their product is $(2,3)$ after reduction, so the answer is 8. Check that $98=6 times 15+8$.
+ The entry 21 is 1 modulo 4 and 0 modulo 7. The entry 8 is 0 modulo 4 and 1 modulo 7. Use $3 times 21+5 times 8=103$, which leaves 19 modulo 28. It has the requested two residues.
+ The greatest common divisor is 3. For 4 the difference $4-2=2$ fails. For 5 write $x=2+6t$. Then $6t equiv 3 thin (mod 9)$ reduces to $2t equiv 1 thin (mod 3)$, so $t equiv 2$ and $x=14+18k$.
+ The system is the worked pair with moduli 8 and 12. Its solutions are $19+24k$. Within minutes 0 through 59 we have 19 and 43.
+ Use $x=32+35k$. Reducing modulo 4 gives $3k equiv 0$, hence $k equiv 0 thin (mod 4)$. The sequence is $32+140j$. The first term above 100 is 172.
]

= The rhythm of powers

A display begins at 1. At each tick it triples the current reading and shows the residue modulo 7. What will the screen show at tick 2,027? You can answer with six small multiplications.

#plate[
  #grid(columns: 2, align: center + horizon, column-gutter: 19pt,
    dial(7, route: (1,3,2,6,4,5,1), r: 59pt),
    table(columns: 2, align: center,
      [Tick $k$], [$3^k$ modulo 7],
      [0],[1], [1],[3], [2],[2], [3],[6],
      [4],[4], [5],[5], [6],[1]))
][Each arrow multiplies the current reading by 3. At the sixth tick the state is exactly the starting state.]

The display has no memory of how many ticks have passed. From the same current value, multiplication by 3 always gives the same next value. Once the reading 1 returns, the entire block starting there repeats.

#worked[The faraway tick][
  Divide the tick number by 6 to get $2027=6 times 337+5$. There are 337 complete blocks and five more steps. At tick 5 the display reads 5, so tick 2,027 also reads 5.

  In symbols, $3^2027 = (3^6)^337 times 3^5$. The first factor is congruent to 1 and the second to 5 modulo 7.
]

The modulus of the readings is 7. The repeat length of the exponents is 6. We found the second number by waiting for the powers to return to 1.

== Why a repeat must occur

Take any positive integer $a$ and modulus $m>=2$. Start with $a^0=1$ and repeatedly multiply by $a$, reducing each time. The first $m+1$ readings occupy at most $m$ different labels. Some label must occur at least twice. This counting argument is called the *pigeonhole principle*.

If the same label occurs at ticks $i$ and $j$ with $i<j$, then the next readings also agree. Multiplying both sides of $a^i equiv a^j$ by $a^k$ proves agreement at $i+k$ and $j+k$ for all $k>=0$.

== A cycle with a tail

Does the repeating block always include the starting 1? Look at powers of 2 modulo 12.

#plate[
  #table(columns: 9, align: center,
    [Tick], [0],[1],[2],[3],[4],[5],[6],[7],
    [Label], [1],[2],[4],[8],[4],[8],[4],[8])
][The values 1 and 2 occur only once. The cycle alternates 4 and 8 from tick 2 onward.]

For a large even exponent we can use the 4 in this cycle. For a large odd exponent we use the 8. Treating the entire table as a cycle of length two starting at tick 0 would give the wrong answer. For example, $2^100$ has label 4, although $2^0$ has label 1.

Why can 1 never return here? Every positive power is even, and reduction by multiples of 12 preserves parity.

#idea[Multiplicative order][
  If $a$ is a unit modulo $m$, the first positive exponent $h$ with $a^h equiv 1 thin (mod m)$ is its *order* modulo $m$.

  Such an $h$ exists. Choose a repeated pair $a^i equiv a^j$ with $i<j$. Since $a$ has an inverse, cancel $i$ copies of $a$ to get $1 equiv a^(j-i)$. A unit's powers repeat from tick zero.
]

In the other direction, any return $a^h equiv 1$ makes $a^(h-1)$ an inverse of $a$. A nonunit can repeat, but it can never come back to 1 after a positive number of multiplications.

== Every return time is a multiple

Suppose the order of $a$ is $h$. Then $a^(2h)$, $a^(3h)$ and all powers with exponent a positive multiple of $h$ return to 1. Could another return slip between two consecutive multiples of $h$?

For example, with a first return at tick 6, a return at tick 16 would be strange. Removing two complete blocks would leave four steps from 1 to itself. That would put the first return at or before tick 4. Division with a remainder turns the observation into a proof.

#worked[Divide an exponent by the first return][
  Suppose $a^k equiv 1 thin (mod m)$ with $k>0$. Write $k=q h+r$, where $0<=r<h$. Then

  $ 1 equiv a^k equiv (a^h)^q a^r equiv a^r thin (mod m). $

  If $r$ were positive, it would be a smaller return than $h$. This contradicts the definition of $h$. Therefore $r=0$ and $h divides k$.
]

In fact two nonnegative exponents $i,j$ of a unit give the same label exactly when they are congruent modulo $h$. If $i<j$, cancel $a^i$ and use the return-time result on $j-i$. For the converse, inserting any number of complete blocks leaves the label unchanged.

== Two ways to use a short calculation

To find $4^85$ modulo 13, notice that $4^2=16 equiv 3$ and $4^3 equiv 12 equiv -1$. Squaring that result gives $4^6 equiv 1$. Since $85=6 times 14+1$, the answer is 4.

We used a return length of 6. To show it is the *first* one, use the proof above. The order must divide 6. Its smaller positive divisors are 1, 2 and 3. None of those powers had label 1. Thus the order really is 6.

#practice[
+ List the powers of 2 modulo 7 from exponent 0 until 1 returns. Use the order to find $2^101$ modulo 7.
+ List the powers of 3 modulo 8. How does the answer to $3^k$ depend on the parity of $k$?
+ Find the first repeating block for powers of 2 modulo 10. Use it to determine the last digit of $2^100$. Explain why exponent 0 needs separate treatment.
+ A unit has order 8. Are its powers at exponents 15 and 39 equal modulo the given modulus? What about 15 and 40?
+ Suppose $a^12 equiv 1 thin (mod m)$ and $a^8 equiv 1 thin (mod m)$. Prove $a^4 equiv 1 thin (mod m)$. Must its order equal 4?
][
+ The labels are $1,2,4,1$, so the order is 3. Since $101=3 times 33+2$, the requested label is $2^2=4$.
+ The labels start $1,3,1$ since $9 equiv 1 thin (mod 8)$. Even exponents give 1 and odd exponents give 3.
+ From tick zero the first six labels are $1,2,4,8,6,2$. The block $2,4,8,6$ starts at tick 1 and has length four. Tick 100 is the last place of a complete block, so the digit is 6. The starting value 1 never repeats because every positive power ends in an even digit.
+ The gap $39-15=24$ is three whole periods, so those labels agree. The gap $40-15=25$ is one more than three periods. The labels differ since 8 does not divide 25.
+ A return makes $a$ a unit. Its order divides 12 and 8, hence divides their greatest common divisor, 4. Thus $a^4 equiv 1$. The order could be smaller. Taking $a=1$ gives order 1.
]

= A product that rearranges itself

Take six cards numbered 1 through 6. Replace each label by its triple, reduced modulo 7. Look at the second row below. Every original card is still present, but its position may have changed.

#plate[
  #table(columns: 7, align: center,
    [Card], [1],[2],[3],[4],[5],[6],
    [Triple], [3],[6],[2],[5],[1],[4])
][Read the bottom row as a rearrangement of the top. Each label from 1 through 6 occurs exactly once.]

Why did no two cards turn into the same label? Multiplication by 3 has an inverse modulo 7. If two outputs were equal, using the inverse would make their two inputs equal too. The same reasoning rules out output zero for a nonzero input.

== Multiply a whole row

Write $P=1 times 2 times 3 times 4 times 5 times 6$. Since the rows are rearrangements, their products are equal. Each entry in the second row is congruent to 3 times the entry above. Multiplying all six comparisons gives

$ P equiv 3^6 P thin (mod 7). $

The number $P$ has an inverse modulo 7. Its factors are all units, and multiplying their inverses gives an inverse of the product. Cancel $P$ to get $3^6 equiv 1 thin (mod 7)$. We just predicted a return of the powers without listing a single power.

== Fermat's little theorem

Let $p$ be a prime and $a$ an integer with $p$ not dividing $a$. Every nonzero residue modulo $p$ has an inverse. Multiplication by $a$ rearranges the $p-1$ nonzero labels. The same product argument gives

$ a^(p-1) equiv 1 thin (mod p). $

This is *Fermat's little theorem*. A rearrangement of a finite set with each item appearing once is called a *permutation*. The number of items in this permutation explains the exponent $p-1$.

What if $p$ divides $a$? Then every positive power of $a$ is 0 modulo $p$. There is a version that works in both cases. When $a$ is a unit, multiply Fermat's congruence by $a$. When $a$ is a multiple of $p$, both sides below are zero.

#idea[All integer inputs][
  For every prime $p$ and integer $a$,

  $ a^p equiv a thin (mod p). $

  We can cancel the factor $a$ precisely when its label is nonzero modulo $p$.
]

#worked[Use a known return length][
  Find $7^123$ modulo 13. Fermat's theorem gives $7^12 equiv 1$. The exponent is #box[$12 times 10+3$], so it remains to compute $7^3$.

  $ 7^2 equiv 49 equiv -3, quad 7^3 equiv -21 equiv 5 thin (mod 13). $

  Any return length works for this reduction.
]

== What changes on a composite dial?

On a twelve-stop dial, multiplication by 5 still rearranges all twelve labels. But canceling the product of the labels 1 through 11 is impossible. The product contains 3 and 4 among its factors and is zero modulo 12. We need a collection whose product remains a unit.

#plate[
  #table(columns: 5, align: center,
    [Unit modulo 12], [1],[5],[7],[11],
    [Multiply by 5], [5],[1],[11],[7])
][Restrict the cards to the units. Each survives multiplication by 5 as another unit.]

The product of two units is a unit. If $a u equiv 1$ and $b v equiv 1$, then #box[$(a b)(u v) equiv 1$]. A fixed unit therefore takes every unit to another unit, and cancellation prevents collisions. Every unit occurs once.

== Euler's theorem

Let $phi(m)$ count the unit labels modulo $m$. This is *Euler's totient function*. For example, $phi(12)=4$. For a prime $p$, every label except zero is a unit, so #box[$phi(p)=p-1$].

#worked[The permutation proof for any modulus][
  Assume $gcd(a,m)=1$ and let $P$ be the product of all unit labels modulo $m$. Multiplying every unit by $a$ permutes the unit list. Comparing products gives

  $ P equiv a^(phi(m)) P thin (mod m). $

  This time $P$ is a unit by construction. Cancel it to obtain *Euler's theorem*,

  $ a^(phi(m)) equiv 1 thin (mod m). $

  In particular, the order of a unit divides $phi(m)$ because the order divides every return time.
]

The order can be smaller than the guaranteed return. Modulo 12, $5^2 equiv 1$ already, so 5 has order 2 while $phi(12)=4$.

== Count units without writing a full table

For a power $p^k$ of a prime with $k>=1$, exclude the multiples of $p$ from the $p^k$ labels. They are $j p$ with $0<=j<p^(k-1)$, exactly $p^(k-1)$ labels. Thus

$ phi(p^k)=p^k-p^(k-1). $

What if $m$ and $n$ are coprime? Our two-coordinate table identifies each label modulo $m n$ with one pair of labels modulo $m$ and $n$. A number is coprime to $m n$ exactly when it is coprime to both $m$ and $n$. So the unit pairs fill a rectangle of size $phi(m)$ by $phi(n)$, giving $phi(m n)=phi(m) phi(n)$.

#worked[Count the units modulo 72][
  Since $72=8 times 9$ and 8 and 9 are coprime, use the prime-power counts separately.

  $ phi(8)=8-4=4, quad phi(9)=9-3=6 $

  The product gives $phi(72)=24$. As a direct check, among the first 72 labels exclude the 36 multiples of 2 and 24 multiples of 3. The 12 multiples of 6 were excluded twice. Restoring them gives $72-36-24+12=24$.
]

#practice[
+ On the dial modulo 11, explain why the product of the nonzero labels can be canceled. Use the theorem to find $2^103$ modulo 11.
+ List the units modulo 15 and count them. Check the count using the coprime factors 3 and 5.
+ Compute $phi(45)$ and $phi(100)$. Explain why simply multiplying $phi(10)$ by itself would give the wrong result for 100.
+ Find $5^79$ modulo 18 using Euler's theorem. State the hypothesis allowing you to use it.
+ A student uses $phi(8)=4$ to claim $2^4 equiv 1 thin (mod 8)$. Identify the failed hypothesis and calculate the actual residue.
+ Let $p$ be a prime. Prove that $p$ divides $a^p-a$ even when $a$ is a multiple of $p$. Why can the rule $a^(p-1) equiv 1$ fail in this case?
][
+ The product contains only units. Its inverse is the product of their inverses. Fermat's theorem gives $2^10 equiv 1$, and $103=10 times 10+3$, so the answer is $2^3=8$ modulo 11.
+ Excluding multiples of 3 and 5 leaves $1,2,4,7,8,11,13,14$. These eight choices agree with $phi(3) phi(5)=2 times 4$.
+ For $45=9 times 5$ the count is $6 times 4=24$. For $100=4 times 25$ it is $2 times 20=40$. The two factors in $10 times 10$ share primes, so the coprime product rule does not apply. It would give only $4 times 4=16$.
+ We have $gcd(5,18)=1$ and $phi(18)=phi(2) phi(9)=6$. Write $79=13 times 6+1$ and replace each block of six by 1. The residue is 5.
+ The base 2 and modulus 8 share the factor 2. The base is a nonunit, so Euler's conclusion is unavailable. In fact $2^4=16$ has residue 0.
+ If $p$ divides $a$, both $a^p$ and $a$ are multiples of $p$, hence so is their difference. A positive power $a^(p-1)$ is then zero modulo $p$. If $p$ does not divide $a$, multiply Fermat's congruence by $a$ to obtain the result.
]

= Pair each label with its inverse

Place the ten nonzero labels modulo 11 on a table. Pick a label whose multiplicative inverse is a different label. Remove the pair. Keep going until each remaining label is its own inverse. Which labels are left?

#plate[
  #table(columns: 5, align: center,
    [First label], [2],[3],[5],[7],
    [Its inverse], [6],[4],[9],[8],
    [Product], [12],[12],[45],[56])
][Each column contributes 1 modulo 11. Labels 1 and 10 are left on the table.]

The product $1 times 2 times dots times 10$ is written $10!$, read “ten factorial.” Four inverse pairs contribute 1 each. The two remaining labels contribute $1 times 10 equiv -1$. Thus $10! equiv -1 thin (mod 11)$, without multiplying out all ten factors.

== Which labels are their own inverses?

For an odd prime $p$, all nonzero labels have inverses. A label $a$ is its own inverse exactly when $a^2 equiv 1 thin (mod p)$. Factor the difference.

$ a^2-1=(a-1)(a+1) $

If $p$ divides the product, prime factorization forces it to divide one of the two factors. So $a equiv 1$ or $a equiv -1$ modulo $p$. Both work. The two classes are distinct for odd $p$, since an odd prime cannot divide their difference 2.

Every other label pairs with exactly one different label. If $a b equiv 1$, the inverse of $b$ is $a$, so we can remove the pair together without disturbing any other pair. This proves the prime part of the next theorem.

#idea[Wilson's theorem][
  For an integer $n>=2$,

  $ (n-1)! equiv -1 thin (mod n) quad <=> quad n " is prime". $

  For odd primes the inverse pairs leave just 1 and $-1$. For $n=2$, the product is $1! = 1$, and $1 equiv -1 thin (mod 2)$.
]

== The other direction

Why must an integer passing this test be prime? Suppose $n$ is composite and choose a divisor $d$ with $1<d<n$. The number $d$ appears among the factors of $(n-1)!$, so $d$ divides that factorial. It also divides $n$.

If $(n-1)! equiv -1 thin (mod n)$, then $n$ divides $(n-1)!+1$. This forces $d$ to divide two consecutive integers, $(n-1)!$ and $(n-1)!+1$. It would divide their difference 1, an impossibility. This finishes both directions of Wilson's theorem.

#worked[Why 4 deserves a check][
  For $n=4$ the factorial is $3! = 6$, with residue 2. Wilson's test fails because the required residue is 3.

  A tempting shortcut would be to say that a composite $n=a b$ contributes both $a$ and $b$ to the factorial, so the residue must be zero. If the two factors coincide, that reasoning counts the same entry twice. For $4=2 times 2$, the list 1, 2, 3 contains just one 2. The divisor proof avoids that problem.
]

== Pair the same list in a different way

For $p=13$, instead of pairing each label with its multiplicative inverse, pair it with its *additive* opposite. Every pair has the form $k$ with $13-k$. Its product is congruent to $-k^2$ modulo 13.

#plate[
  #table(columns: 7, align: center,
    [$k$], [1],[2],[3],[4],[5],[6],
    [$13-k$], [12],[11],[10],[9],[8],[7],
    [Product modulo 13], [12],[9],[4],[10],[1],[3])
][There are six pairs. The six minus signs cancel when we multiply every column.]

This gives $12! equiv (6!)^2 thin (mod 13)$. By Wilson's theorem, the left side is $-1$. So the residue of $6!$ is a square root of $-1$ on this dial. Indeed $6! = 720$ leaves 5, and $5^2=25 equiv -1 thin (mod 13)$.

== When can a square have label minus one?

Let $p$ be any odd prime, and put $h=(p-1)/2$. Pair $k$ with $p-k$ for $1<=k<=h$. Multiplying the pair products gives

$ -1 equiv (p-1)! equiv (-1)^h (h!)^2 thin (mod p). $

If $p$ leaves remainder 1 on division by 4, then $h$ is even. The sign disappears, and $h!$ gives a square root of $-1$ modulo $p$.

#worked[Why primes one below a multiple of four differ][
  Suppose $p=4k+3$ is prime and $x^2 equiv -1 thin (mod p)$. The label $x$ must be nonzero. Raise the congruence to the odd power $2k+1$.

  $ x^(4k+2) equiv (-1)^(2k+1) equiv -1 thin (mod p). $

  But $4k+2=p-1$, so Fermat's little theorem gives $x^(4k+2) equiv 1$. The labels 1 and $-1$ are distinct modulo an odd prime. We have a contradiction.
]

#idea[A square equal to minus one][
  For an odd prime $p$, the congruence $x^2 equiv -1 thin (mod p)$ has a solution precisely when $p equiv 1 thin (mod 4)$. The small prime 2 has its own behavior because 1 and $-1$ share a label.
]

== How many roots can a square have?

If $r$ and $s$ have the same square modulo $p$, then $p$ divides #box[$r^2-s^2=(r-s)(r+s)$]. As $p$ is prime, it divides $r-s$ or $r+s$. Thus every square root of a fixed label must be congruent to one chosen root or to its opposite. For an odd prime and a nonzero square the two labels are distinct.

#plate[
  #table(columns: 4, align: center,
    [Prime], [Remainder modulo 4], [One root of $-1$], [Opposite],
    [3],[3],[None],[None],
    [11],[3],[None],[None],
    [13],[1],[5],[8],
    [29],[1],[12],[17])
][The two labels on a successful row add to the modulus. For example, #box[$12^2=144=5 times 29-1$].]

#practice[
+ Pair the nonzero labels modulo 7 with their inverses. Use them to find $6!$ modulo 7.
+ Use Wilson's theorem to find $9!$ modulo 11 without multiplying nine factors. Then prove the corresponding result for $(p-2)!$ for every odd prime $p$.
+ Check directly whether $x^2 equiv -1$ is possible modulo 5 and modulo 7. Compare with the classification.
+ For $p=17$, reduce $8!$ modulo 17 and square the result. Explain why the outcome was predictable.
+ Explain why the converse proof for Wilson's theorem needs only one proper divisor of $n$, even if its partner is equal to it.
][
+ The pairs are 2 with 4 and 3 with 5, giving products 8 and 15. The self-inverse labels are 1 and 6. The whole product has residue 6.
+ Since $10 times 9! equiv -1 thin (mod 11)$ and $10 equiv -1$, we get $9! equiv 1$. In general, $(p-1)(p-2)! equiv -1$, and $p-1 equiv -1 thin (mod p)$. Cancel $-1$ to obtain $(p-2)! equiv 1$.
+ Modulo 5 the squares of 0, 1 and 2 are 0, 1 and 4, giving $-1$ at 2. Modulo 7 the squares of 0 through 3 give 0, 1, 4 and 2. The remaining labels are their opposites, so label 6 never occurs. The primes have remainders 1 and 3 modulo 4 respectively.
+ The product $8! = 40320$ leaves 13 modulo 17. Then $13^2=169$ leaves 16, or $-1$. The exponent $h=8$ is even, so the opposite pairs and Wilson's theorem force this value.
+ A proper divisor $d>1$ occurs at least once in $(n-1)!$. Passing the test would force this same $d$ to divide the factorial plus one. That alone is impossible. No second copy is needed.
]

= What squares rule out

An artist wants two square panels of tiles, each with a whole number of tiles along a side. Can the two panels together use exactly 2,027 tiles? A search through all side lengths would take time. Try a dial with just four labels.

#plate[
  #table(columns: 5, align: center,
    [$x$ modulo 4], [0],[1],[2],[3],
    [$x^2$ modulo 4], [0],[1],[0],[1])
][Every integer has one of these four labels. A square can have only two.]

Adding two square labels gives only 0, 1 or 2 modulo 4. Since #box[$2027=4 times 506+3$], the panels are impossible. Even allowing one side length to be zero would not help.

== Why a small table can settle infinitely many cases

If $x$ has label $r$, then $x^2$ has the same label as $r^2$. Thus the four entries above cover every possible integer side. An actual equality between integers must remain true after reduction modulo any chosen positive modulus. If no label choice works on one dial, no integer choice works at all.

#worked[Three squares with an extra restriction][
  What about $x^2+y^2+z^2=2023$? Modulo 4 the label 3 is possible, as #box[$1+1+1=3$]. Use a finer dial.

  #align(center, table(columns: 9, align: center, inset: 4pt,
    [$x$], [0],[1],[2],[3],[4],[5],[6],[7],
    [$x^2$ modulo 8], [0],[1],[4],[1],[0],[1],[4],[1]))

  Without a 4, the sum is at most 3. With one 4, the other labels are 0 or 1 and the sum is at most 6. Two 4s cancel modulo 8 and leave a single square label. This includes the case of three 4s. The label 7 never occurs. Since #box[$2023=8 times 252+7$], there is no solution.
]

== Passing a test

The number 21 has remainder 1 modulo 4, which looks possible for two squares. It also passes the test modulo 8 because $21 equiv 5 equiv 1+4$. Can we actually find two squares adding to 21?

Try the prime 3. Squares modulo 3 are 0 or 1. If their sum is 0 modulo 3, both must be 0. So both side lengths would be divisible by 3. Squaring makes both terms divisible by 9. Their sum must then be divisible by 9, yet 21 leaves remainder 3. The equation fails.

#idea[What a remainder test establishes][
  A failed test proves impossibility. A successful test gives possible residue classes for the unknowns. To prove an actual solution exists we can exhibit one, or use a separate argument showing how to build one.
]

For comparison, 29 also leaves remainder 1 modulo 4 and remainder 5 modulo 8. It does have a solution, $29=5^2+2^2$. The same small tests allowed two different outcomes.

== A prime that forces both sides to shrink

The argument for 3 has a useful extension. Let $p$ be a prime with $p equiv 3 thin (mod 4)$. Suppose $p$ divides $x^2+y^2$. If $y$ has a nonzero label modulo $p$, it has an inverse $u$. Multiply $x^2 equiv -y^2$ by $u^2$.

$ (x u)^2 equiv -(y u)^2 equiv -1 thin (mod p) $

Our work with factorials showed that $-1$ has no square root on this dial. Therefore $p$ must divide $y$. It follows that $x^2 equiv 0$, forcing $p$ to divide $x$ too.

Now write $x=p X$ and $y=p Y$. Pulling out $p^2$ gives

$ x^2+y^2=p^2 (X^2+Y^2). $

The new expression in parentheses is another sum of two integer squares. If $p$ still divides this smaller sum, we can repeat.

#worked[An odd prime count blocks a design][
  Can we build two square panels from $189=3^3 times 7$ tiles? Since 3 divides the sum, it divides both side lengths. Divide both side lengths by 3, reducing the tile count by a factor of 9.

  We would have two smaller panels with a combined area of $189/9=21$. We already proved that impossible. The first reduction used two copies of 3 and left one behind.
]

#idea[A necessary prime count][
  In a positive sum of two integer squares, every prime leaving remainder 3 modulo 4 occurs with even exponent in the prime factorization. Each successful reduction removes two copies. An odd count would eventually leave one copy where two are required.
]

== Combining designs

There is also a constructive trick. The product of two sums of two squares is again a sum of two squares. Expand the right side below. Its two mixed terms cancel.

$ (a^2+b^2)(c^2+d^2) = (a c-b d)^2+(a d+b c)^2. $

For example, $5=2^2+1^2$ and $13=3^2+2^2$. Their product is

$ 65=(2 times 3-1 times 2)^2+(2 times 2+1 times 3)^2=4^2+7^2. $

The prime count can rule out a proposed design. The identity can construct new designs from ones we already know. If an expression gives a negative side, take its absolute value before cutting the panel.

#practice[
+ Find all square labels modulo 5. Which labels can be sums of two squares on that dial?
+ Use a small modulus to show that $x^2+y^2=999$ has no integer solution.
+ Show that $x^2+y^2+z^2=4 times 31$ has no integer solution. First consider the equation modulo 4, then use the smaller equation modulo 8.
+ Explain why 45 can be a sum of two squares even though 3 divides it. Give one representation.
+ Use the product identity to write $5 times 17$ as a sum of two squares. Find a second representation by changing the sign of one input.
+ Show that if $p$ is an odd prime and $p=x^2+y^2$ for positive integers $x,y$, then $p equiv 1 thin (mod 4)$.
][
+ The squares of 0 through 4 have labels $0,1,4,4,1$. The sums $0+0$, $0+1$, $1+1$, $4+4$ and $0+4$ yield 0, 1, 2, 3 and 4 respectively. No label is excluded.
+ We have $999=4 times 249+3$. Two squares have sum congruent only to 0, 1 or 2 modulo 4. This rules out the equation.
+ The sum is zero modulo 4. Of three entries each 0 or 1, all must be 0 for that total. Thus $x,y,z$ are even. Halve each of them to obtain a sum of three squares equal to 31. Its residue 7 modulo 8 is impossible.
+ The exponent of 3 in $45=3^2 times 5$ is even. Starting from $5=1^2+2^2$ and multiplying both lengths by 3 gives $45=3^2+6^2$.
+ Use $5=2^2+1^2$ and $17=4^2+1^2$. The identity gives $(8-1)^2+(2+4)^2=7^2+6^2$. Replacing the last 1 by $-1$ gives $(8+1)^2+(-2+4)^2=9^2+2^2$.
+ An odd sum needs one even and one odd square. Their labels modulo 4 are 0 and 1, so $p$ has label 1. The same argument works for any odd sum of two squares.
]

= A digit that notices a slip

A theater stores seat labels as four digits, including leading zeros. A clerk copies 3174 as 3714. Summing the digits gives 15 either way. Can we attach one extra symbol that will signal this swap when the copied label is checked?

== Why an ordinary sum misses a swap

Write the number 3174 in place values.

$ 3174=3 times 10^3+1 times 10^2+7 times 10+4 $

Modulo 9 the number 10 has label 1. Every power of 10 therefore has label 1, so the residue is the sum of the digits modulo 9. The result is unchanged by *any* rearrangement of those digits. This makes an excellent test for divisibility by 9, but it overlooks every swap.

Modulo 11 the situation changes. Now $10 equiv -1 thin (mod 11)$. The powers alternate between 1 and $-1$. Digits in neighboring places have opposite weights.

#plate[
  #table(columns: 6, align: center,
    [Place], [1000],[100],[10],[1],[Total],
    [Weight modulo 11], [$-1$], [$+1$], [$-1$], [$+1$], [],
    [3174 contribution], [$-3$], [$1$], [$-7$], [$4$], [$-5$],
    [3714 contribution], [$-3$], [$7$], [$-1$], [$4$], [$7$])
][The alternating totals differ by 12. Since 12 is one above 11, the swapped number has a different label modulo 11.]

A swap between the thousands and tens places would still escape this test because their weights are equal. Give all four positions different weights to catch a swap between any two unequal digits.

== A rule for our tickets

Use weights 2, 3, 4 and 5 from left to right. Let the extra symbol have weight 1. Call it the *check symbol* $c$. It can be any residue modulo 11. Use the symbols 0 through 9 and write X for the value 10, only in the final position.

#idea[The ticket rule][
  For data digits $a,b,d,e$, choose the unique standard residue $c$ satisfying

  $ 2a+3b+4d+5e+c equiv 0 thin (mod 11). $

]

A reader multiplies each symbol value by its weight and adds. A nonzero remainder means the recorded ticket fails the check.

#worked[Prepare a ticket for 3174][
  The weighted sum of the four data digits is

  $ 2 times 3 + 3 times 1 + 4 times 7 + 5 times 4 = 57. $

  Its remainder is 2. The opposite of 2 has standard label 9. Print 31749, with the 9 in the check position. The full sum is 66.

  If a clerk writes 37149, the weighted sum becomes $6+21+4+20+9=60$. The remainder is 5, so the slip is detected.
]

== A proof for one changed symbol

Suppose one entry changes from $x$ to $y$ in a position with weight $w$. The weighted total changes by $w(y-x)$. We assume the two symbol values are different and each lies between 0 and 10. Thus $y-x$ is a nonzero integer of absolute value at most 10.

None of the weights is divisible by 11. Since 11 is prime, neither factor can supply a factor 11 to the product. The change is nonzero modulo 11. Every single allowed symbol substitution therefore breaks the check.

A misplaced X in a data position is already outside the ticket format and can be rejected immediately.

== A proof for a swap

Suppose two positions have weights $u,v$ and contain $x,y$. Before a swap they contribute $u x+v y$. After the swap their contribution is $u y+v x$. Subtract.

$ (u y+v x)-(u x+v y)=(u-v)(y-x). $

The weights are distinct, so $u-v$ is nonzero and has absolute value at most 4. If the symbols differ, $y-x$ is nonzero and has absolute value at most 10. Their product cannot be divisible by the prime 11. Every swap of different symbols either breaks the arithmetic check or puts X in a forbidden position.

== A torn ticket

#plate[
  #table(columns: 6, align: center,
    [Position], [First],[Second],[Third],[Fourth],[Check],
    [Weight], [2],[3],[4],[5],[1],
    [Ticket], [3],[1],[?],[4],[9])
][The missing place has weight 4. Its location is known, so the problem has just one unknown.]

Let the missing value be $d$. The known contributions add to #box[$6+3+20+9=38$]. We need #box[$4d equiv -38 equiv 6 thin (mod 11)$]. Multiplying by the inverse 3 gives #box[$d equiv 18 equiv 7$]. There is exactly one possible digit, and it restores our original label.

If a missing data position worked out to 10, the ticket would require another error as well. The data alphabet runs only from 0 to 9.

== When two slips cancel

One change can offset another. In 31749, increase the first digit by 1 and decrease the check digit by 2. The first edit adds 2 to the total and the second removes 2. The ticket 41747 also passes. A correct total is evidence for a specific arithmetic condition. The proof tells us just which slips it catches.

#practice[
+ Compute the check symbol for 1002 and for 0047. Include any leading zeros in the printed tickets.
+ Decide whether 58276 passes. Show the weighted total and its residue.
+ Restore the missing digit in the ticket $2,6,square,1,4$. If no legal digit works, explain what the result means.
+ Someone proposes weights 2, 3, 4, 2, 1. Give a swap of different data digits that this scheme would miss.
+ With our original weights, find a pair of different legal tickets having the same check symbol and differing in exactly two data places. Explain the cancellation.
+ If the modulus were 10 with the same weights, find a change to one data digit that would leave the total unchanged modulo 10. Which step of the proof would fail?
][
+ For 1002 the sum is $2+10=12$. The opposite of its remainder 1 is 10, so print 1002X. For 0047 the sum is $16+35=51$. Its remainder is 7, so print 00474.
+ The total is $10+24+8+35+6=83$. It leaves remainder 6 on division by 11, so the ticket fails.
+ The known entries give $4+18+5+4=31$. We need $4d equiv -31 equiv 2 thin (mod 11)$. Multiply by 3 to get $d equiv 6$. The ticket 26614 has total 55.
+ Swap the first and fourth data digits, for example changing 1234 to 4231. Their equal weights make $u-v=0$, so their joint contribution remains 10. The check symbol can stay the same.
+ The tickets 31749 and 03749 work. Changing the first digit from 3 to 0 removes 6. Changing the second from 1 to 3 adds 6. Both totals are 66.
+ In the first position change 0 to 5. Its weight 2 changes the total by 10, invisible modulo 10. Two nonzero labels, 2 and 5, can multiply to zero because 10 is composite.
]

= Opening night

The theater has built a light sculpture with two rotating rings and a color panel. A camera should take a picture at an integer tick $t$ when all three parts match a design. A rehearsal runs from tick 0 through tick 999. Each photograph needs a four-digit tick number and the check symbol from the previous lesson.

Ring A has 18 positions. It begins at 5 and advances 8 places per tick. Ring B has 24 positions. It begins at 3 and advances 10 places per tick. The panel starts at 1. Every tick, it doubles its current number and takes the residue modulo 11.

#plate[
  #grid(columns: 2, column-gutter: 15pt, row-gutter: 7pt, align: center,
    dial(18, route: (5,13,3), r: 68pt, node: 8.1pt),
    dial(24, route: (3,13,23), r: 68pt, node: 8.1pt),
    [A, first two moves], [B, first two moves])
][The two rings briefly agree on the number 13. Their labels measure different fractions of a turn.]

The desired picture has A at 17, B at 9 and the panel at 8. Before solving, decide whether all three requirements are the same kind of congruence.

#plate[
  #table(columns: 4, align: center,
    [Part], [Reading at tick $t$], [Modulus], [Target],
    [A], [$5+8t$], [18], [17],
    [B], [$3+10t$], [24], [9],
    [Panel], [$2^t$], [11], [8])
][The first two readings grow by addition. The panel grows by multiplication. We want one tick count shared by all three.]

== The rings alone

#worked[Find every alignment][
  Ring A requires $8t equiv 12 thin (mod 18)$. Divide by 2 and use the inverse of 4 modulo 9. This gives $t equiv 6 thin (mod 9)$.

  Ring B requires $10t equiv 6 thin (mod 24)$. Divide by 2 to obtain $5t equiv 3 thin (mod 12)$. Since $5^2 equiv 1 thin (mod 12)$, multiply by 5 to get $t equiv 3 thin (mod 12)$.

  These periods share the factor 3. The two target labels, 6 and 3, agree modulo 3. We can combine them.
]

Substitute $t=6+9u$ into the second condition. Then $9u equiv -3 thin (mod 12)$, which reduces to $3u equiv -1 thin (mod 4)$. The coefficient 3 has label $-1$ here, so $u equiv 1 thin (mod 4)$. Hence the joint ring times are

$ t=15+36k, quad k=0,1,2,dots $

A direct check at tick 15 gives $5+8 times 15=125$ and $3+10 times 15=153$. Removing whole turns gives 17 and 9 as desired.

== How the panel behaves between alignments

The powers of 2 modulo 11 return to 1 after ten ticks. The table confirms that no earlier positive power has returned.

#plate[
  #table(columns: 7, align: center,
    [Tick], [0],[1],[2],[3],[4],[5],
    [Panel], [1],[2],[4],[8],[5],[10],
    [Tick], [6],[7],[8],[9],[10],[],
    [Panel], [9],[7],[3],[6],[1],[])
][Reduce the exponent modulo 10 and find the corresponding tick in the table. The panel label itself is modulo 11.]

At the first ring alignment, tick 15 has exponent label 5 and panel value 10. We cannot simply repeat the first picture every 36 ticks. Moving from one ring alignment to the next changes the exponent label by $36 equiv 6 thin (mod 10)$.

== A smaller dial for the camera

We can record just the exponent labels at ring alignments. The first is 5. On this ten-stop dial take jumps of 6. The return period is $10/gcd(6,10)=5$ alignments. Those five visits cover every odd label exactly once.

#plate[
  #grid(columns: 2, column-gutter: 20pt, align: center + horizon,
    dial(10, route: (5,1,7,3,9,5), r: 60pt),
    table(columns: 3, align: center,
      [$k$], [Tick], [Exponent label],
      [0],[15],[5],
      [1],[51],[1],
      [2],[87],[7],
      [3],[123],[3],
      [4],[159],[9]))
][Five consecutive opportunities for a photograph. Find the label that yields panel value 8.]

The sculpture has an overall repeat length. Ring A has period 9, ring B has period 12 and the panel has period 10. Every exact repeat of the entire state must respect all three periods. Their least common multiple is 180. We also get 180 from five ring alignments of 36 ticks each.

== How many designs can appear?

Individually the rings can visit 9 and 12 labels, and the panel can visit 10. If the three parts had independent controls, choosing one accessible label on each would give $9 times 12 times 10 = 1080$ designs.

With one common clock, exactly 180 different designs appear. If two ticks in the first 180 gave the same triple, their positive difference would be a multiple of 9, 12 and 10. It would be at least 180, too large to fit between those ticks. After those 180, the same states repeat.

#plate[
  #table(columns: 3, align: center,
    [Parts used], [Independent choices], [Common clock],
    [A], [9], [9],
    [A and B], [$9 times 12=108$], [36],
    [A, B and panel], [$108 times 10=1080$], [180])
][The panel multiplies the repeat length by $10 div 2=5$ because the periods 10 and 36 have greatest common divisor 2.]

Thus the shared clock realizes one in six of the designs that could be set by independent controls. The counting argument is also a quick way to see the effect of changing a period. A new period coprime to 180 would contribute its entire length as a new factor.

== Test the plan before the performance

A camera operator should be able to check the proposed schedule without watching a thousand ticks. A useful response records the first matching tick, the repeat length and a direct substitution into each reading. It also explains why there are no earlier matches.

For a change of design, begin by separating the conditions into individual time classes. A target that each mechanism can reach on its own may still fail to occur while the other parts are in place.

#practice[
+ Which exponent label gives panel value 8? Find the first complete photograph and check all three readings by substitution.
+ Recover that first photograph algebraically. Substitute $t=15+36k$ into the required exponent congruence and solve for $k$.
+ List all the photograph ticks in the rehearsal, including any possible endpoints. How many pictures are taken? Give the full printed ticket for the first one.
+ The director keeps the two ring targets but asks for panel value 1. Explain why the request fails. List all the panel values actually possible at ring alignments.
+ The director changes just ring B's target from 9 to 11. Can the rings meet their targets on the same tick? Show how a common factor decides the answer.
+ Restore both original ring targets and the target panel value 8. The operator may choose a new nonzero starting panel value. What starting value makes the very first alignment at tick 15 work? When is the next complete picture?
][
+ Panel value 8 corresponds to exponent label 3. The first occurrence in the alignment list is at tick 123. For A, $5+8 times 123=989=54 times 18+17$. For B, $3+10 times 123=1233=51 times 24+9$. For the panel, $123=12 times 10+3$, so $2^123 equiv 8 thin (mod 11)$.
+ Require $15+36k equiv 3 thin (mod 10)$. Then $6k equiv 8 thin (mod 10)$, or $3k equiv 4 thin (mod 5)$. Multiply by 2 to get $k equiv 3 thin (mod 5)$. Thus $t=123+180j$. The preceding value is negative, so tick 123 is first.
+ Add 180 repeatedly to obtain 123, 303, 483, 663 and 843. The next time is 1,023, outside the rehearsal. There are five pictures. For 0123 the weighted sum is $0+3+8+15=26$. Its residue is 4, so the check symbol is 7 and the ticket reads 01237.
+ Value 1 requires exponent label 0. Every label at an alignment is odd. In order, labels 5, 1, 7, 3 and 9 give panel values 10, 2, 7, 8 and 6. The five-step circuit proves the list is complete.
+ The new B equation is $10t equiv 8 thin (mod 24)$. It reduces to $5t equiv 4 thin (mod 12)$ and then $t equiv 8 thin (mod 12)$. The A target still requires $t equiv 6 thin (mod 9)$. Their labels disagree modulo 3, so a common time is impossible.
+ If the starting value is $c$, the panel reads $c times 2^15 equiv -c thin (mod 11)$ at tick 15. We need $-c equiv 8$, giving $c=3$. Multiplication by 3 is reversible here, so the panel repeats with the same period of ten. The full state repeats after 180 ticks and the next matching picture is at 195.
]
