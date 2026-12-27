#import "../press.typ": *
#show: course.with("primes", 11, 14, [Why do twelve tiles make several rectangles while thirteen insist on a single row?])
#start[You can multiply positive whole numbers, divide with a remainder, and read a simple equation.][You will recognize primes, prove that every whole number above 1 has one prime factorization, and use it to solve puzzles about divisors and repeated events.]

#let pavement(w, h, side: 11pt, from: 0) = grid(
  columns: w, gutter: 1.6pt, ..range(w * h).map(i => rect(
    width: side, height: side, radius: 1.4pt,
    stroke: if i < from { 1pt + rust } else { 0.55pt + accent },
    fill: if i < from { white } else { accent })))
#let strip(n, k, size: 10pt) = grid(
  columns: 2, column-gutter: 8pt, align: left + bottom,
  pavement(calc.quo(n, k), k, side: size),
  if calc.rem(n, k) > 0 { pavement(calc.rem(n, k), 1, side: size, from: n) } else { [] })
#let sieve(lo, hi, cols, by: (), marked: (), w: 27pt, h: 20pt) = grid(
  columns: cols, gutter: 1.3pt,
  ..range(lo, hi + 1).map(k => {
    let gone = k == 1 or by.any(p => k != p and calc.rem(k, p) == 0)
    let lit = marked.contains(k)
    let t = text(size: 10.8pt, weight: if lit { "bold" } else { "regular" },
      fill: if gone { muted } else if lit { white } else { ink }, str(k))
    rect(width: w, height: h, inset: 0pt, radius: 1pt,
      stroke: if gone { 0.35pt + rulecolor } else { 0.8pt + accent },
      fill: if lit { accent } else if gone { white } else { wash },
      align(center + horizon, if gone { strike(stroke: .9pt + rust, t) } else { t }))
  }))

= The shape of thirteen

Take twelve square tiles. Arrange them in straight rows, all the same length, using every tile. Count a rectangle and its quarter turn as one shape. How many shapes can you make? Add a thirteenth tile and try again.

#plate[
  #grid(columns: 2, align: center + horizon, row-gutter: 9pt, column-gutter: 16pt,
    pavement(12,1), [$1 times 12$],
    pavement(6,2), [$2 times 6$],
    pavement(4,3), [$3 times 4$])
][Pair each height with its width. Count the tiles by multiplying the two side lengths.]

The three shapes above use twelve tiles each. A rectangle with both dimensions at least 4 would need at least 16 tiles. So we have found the full list.

== A row with a spare tile

With thirteen tiles, a single row always works. Try two rows. Six full columns use twelve tiles, leaving one spare. Try three rows and the same thing happens.

#plate[
  #grid(columns: 2, align: center + horizon, row-gutter: 9pt, column-gutter: 15pt,
    strip(13, 2, size: 12pt), [$13=2 times 6+1$],
    strip(13, 3, size: 12pt), [$13=3 times 4+1$])
][An outline tile lies outside each rectangle. A side of length 2 or 3 fails.]

Four by four is already too large. The only possible shape is a strip of one by thirteen. This stubbornness of thirteen has a name.

A positive whole number $d$ is a *factor* or *divisor* of $n$ if $n=d times k$ for a whole number $k$. In this book we list positive divisors.

#idea[Prime and composite][
  A *prime* is a whole number greater than 1 with exactly two positive divisors, 1 and itself. A *composite* number is a whole number greater than 1 with some other positive divisor.
]

The factor pairs of 12 give the divisors 1, 2, 3, 4, 6 and 12. The only divisors of 13 are 1 and 13. So 12 is composite and 13 is prime.

== Two boundary cases

One tile also makes a single row. Why does that fail the prime test? Its pair is 1 and 1. These give just *one* distinct divisor. Zero has the opposite problem. Every positive whole number divides 0, since $d times 0=0$. Neither 0 nor 1 is prime or composite.

#worked[Is a square ever prime?][
  Nine tiles make a three-by-three square. The divisor 3 lies strictly between 1 and 9, so 9 is composite. Notice that the pair 3 and 3 contributes just one divisor to the list $1,3,9$.

  The same reasoning works for every square above 1. Its side length is at least 2 and is smaller than the total. That side length is an extra divisor.
]

Two tiles have exactly the divisors 1 and 2. Every even number greater than 2 has 2 as an extra divisor. This proves that 2 is the only even prime.

#practice[
+ Draw all shapes for 18 tiles, counting a turn only once. List the divisors of 18 in order.
+ Classify 1, 2, 15, 17, 21 and 25 as prime, composite or neither. Give a reason for each choice.
+ A friend says every odd number greater than 1 is prime. Find the smallest counterexample and explain why it is the first.
+ A number has just three positive divisors, 1, 5 and itself. What is it? Explain using factor pairs.
][
+ The pairs are 1 with 18, 2 with 9 and 3 with 6. Four leaves a remainder, and five by five is too large. The divisors are 1, 2, 3, 6, 9 and 18.
+ One has only one divisor, so it is neither. Two is prime. The pairs $3 times 5$, $3 times 7$ and $5 times 5$ show that 15, 21 and 25 are composite. For 17 a short side of 2, 3 or 4 always leaves a spare, and five by five is too large. It is prime.
+ The odd numbers 3, 5 and 7 have no factor pair with both sides greater than 1. Next comes $9=3 times 3$, the first counterexample.
+ The factor paired with 5 cannot be 1 or the whole number, since 5 is an extra divisor. It must be 5 again. The number is 25. Its pairs 1 with 25 and 5 with 5 give exactly those three divisors.
]

= What the digits reveal

A printer has made 1,764 stickers. Can the printer put them into packs of 2, 3, 4, 5 or 9 without a single spare? Look for a way to answer before doing five long divisions.

== Follow the multiples

If $n = d times k$, then $d$ divides $n$, written $d divides n$. Read it backward to say $n$ is a *multiple* of $d$. For example, #box[$4 divides 28$] tells us that 28 is a multiple of 4. This is a claim with a yes or no answer.

#plate[
  #grid(columns: 2, align: left + horizon, column-gutter: 12pt, row-gutter: 9pt,
    pavement(5, 4), [$20 = 4 times 5$],
    pavement(3, 4), [$12 = 4 times 3$],
    pavement(8, 4), [$32 = 4 times (5+3)$])
][Join rectangles of the same height. The new width is the sum of their widths.]

Adding multiples of 4 gives another multiple of 4. So does taking a smaller multiple away from a larger one. The picture works at any positive height $d$. In symbols, $d a + d b = d(a+b)$, and if $a>=b$ then $d a - d b = d(a-b)$.

#idea[Remove a known multiple][
  If $d$ divides a part of a total, then $d$ divides the total exactly when it divides the rest. In one direction we subtract the known multiple. In the other we put it back.
]

== Why the last digit matters

Split 1,764 into 1,760 and 4. The first part consists of whole tens. Every ten is divisible by both 2 and 5. The final 4 is divisible by 2 and leaves a remainder of 4 on division by 5. That settles two of the questions.

To test for 4, strip off groups of a hundred. Each hundred is 25 fours. The last two digits, 64, make 16 fours. So the entire number is divisible by 4.

== Why a digit sum works

A single ten is one more than 9. A hundred is one more than 99, and a thousand is one more than 999. Remove a multiple of 9 from each place, leaving one unit for every copy of that place.

#plate[
  #table(columns: 3, align: center,
    [Place value], [Part divisible by 9], [Rest],
    [$1 times 1000$], [$1 times 999$], [$1$],
    [$7 times 100$], [$7 times 99$], [$7$],
    [$6 times 10$], [$6 times 9$], [$6$],
    [$4 times 1$], [$0$], [$4$])
][Every row adds up. The last column contains the digits of the original number.]

#worked[Finish the packing test][
  The rest adds to $1+7+6+4=18$. That is divisible by 9. The middle column is also divisible by 9. So 1,764 can be packed in nines. Since each nine gives three groups of three, it can be packed in threes too.

  Of our five pack sizes only 5 fails. One check is $1764 = 9 times 196$.
]

This method works for any length of number. A string of nines is a multiple of 9 because it is 9 times a string of ones. Every part removed is also a multiple of 3. So the same digit sum tests for divisibility by 3.

== A different way to group digits

A printer offers packs of 11. Look for a group nearly equal to a familiar power of ten. Nine full packs hold 99 stickers. This gives $100=99+1$. What if we split 1,764 into seventeen hundreds and 64 ones?

#worked[An eleven test][
  From each hundred, set aside 99 for the complete packs. That leaves a single sticker. Seventeen hundreds contribute 17 loose stickers. The last group contributes 64.

  $ 1764 = (17 times 99) + (17+64) $

  The new test number is 81. Seven elevens give 77, leaving four stickers. So 11 fails, and we even know the remainder.
]

The same shortcut works with more places. Write a number in two-digit groups starting from the right. Taking off its last group leaves a count of hundreds. Replace those hundreds by ones for this test. Repeat on the part that counted hundreds.

#plate[
  #grid(columns: 3, column-gutter: 12pt, row-gutter: 6pt, align: center,
    [Hundreds of hundreds], [Hundreds], [Ones],
    [3], [52], [11])
][Read 35,211 as 3 blocks of ten thousand, 52 blocks of one hundred and 11 single units.]

For 35,211 the test gives $3+52+11=66$. Six elevens make 66, so 11 divides the original number. You can check that ten thousand leaves one by writing $10000=99 times 101+1$.

#practice[
+ Which of 2, 3, 4, 5 and 9 divide 2,430? Show a short test for each.
+ Fill the missing digit in the four-digit number $4 square 27$ so that 9 divides it. Explain why there is only one choice.
+ Find a number divisible by 3 but not by 9. Explain why the reverse is impossible.
+ Does a last digit of 4 guarantee that 4 divides the whole number? Give the correct test and a counterexample.
+ Use the idea of removing a known multiple to devise a test for divisibility by 8.
+ Test 91,531 for divisibility by 11. If it fails, find the remainder.
][
+ The last digit 0 gives both 2 and 5. The digit sum is 9, so both 3 and 9 work. The last two digits form 30, which leaves 2 on division by 4. Thus 4 fails.
+ The visible digits total 13. The full sum is between 13 and 22. The only multiple of 9 in that range is 18, so use $18-13=5$. The number is 4,527.
+ For example, $12=3 times 4$ leaves 3 on division by 9. Every multiple $9k$ is also $3 times (3k)$, so all multiples of 9 are divisible by 3.
+ No. The number 14 ends in 4 but leaves 2 on division by 4. Test the last two digits since all the full hundreds are multiples of 4.
+ A thousand is $8 times 125$. Remove all full thousands and test the last three digits as one number. For a shorter number, test the whole number.
+ Group from the right to get $9+15+31=55$. Five elevens make 55, so the number is divisible by 11 and the remainder is zero.
]

= When can we stop testing?

Ninety-one and ninety-seven both escape the quick tests for 2, 3 and 5. Is either one prime? It might seem that answering for 97 requires testing all the numbers from 2 through 96. Rectangles save most of that work.

#plate[
  #grid(columns: 2, column-gutter: 24pt, row-gutter: 8pt, align: center + horizon,
    pavement(13, 7, side: 9pt), pavement(10, 10, side: 9pt),
    [$7 times 13 = 91$], [$10 times 10 = 100$])
][The first rectangle settles 91. The square on the right puts a limit on the short side of any rectangle for 97.]

Any two sides of length at least 10 need at least 100 tiles. If 97 has a rectangle with both sides greater than 1, its shorter side must run from 2 to 9. We could check these eight numbers directly. Can we shorten the list still more?

== The least divisor above one

Suppose the smallest divisor of a number $n$ above 1 were 6. Then 6 would split as $2 times 3$. Every group of six can be packed into pairs, so 2 would divide $n$ too. That conflicts with choosing 6 as the smallest such divisor.

#worked[Why that argument always works][
  Choose the least divisor $d$ of $n$ greater than 1, where $n>1$. At least one choice exists because $n$ divides itself.

  If $d$ were composite, we could write $d=a b$ with $1<a<d$. Since $n=d k$, substitution gives $n=a(b k)$. So $a$ would be a smaller divisor above 1, contradicting the choice of $d$. Therefore $d$ is prime.
]

Every composite has a short side above 1. Its least divisor above 1 can be no larger than that side. Put the two observations together.

#idea[The square bound][
  A composite number $n$ has a prime divisor $p$ with $p times p <= n$. We write $p^2$ for $p times p$. If no prime meeting this bound divides a number $n>1$, then $n$ is prime.
]

The positive length whose square is $n$ is the *square root* $sqrt(n)$. To use the bound you only need neighboring whole-number squares. For 97, we have $9^2 < 97 < 10^2$. So the primes worth checking are 2, 3, 5 and 7.

#worked[A complete test for 97][
  The final digit 7 rules out 2 and 5. The digit sum is 16, which rules out 3. Since $97=7 times 13+6$, the last candidate also fails. This proves that 97 is prime.

  We did not need tests for 4, 6, 8 or 9. Each has a prime factor among our candidates.
]

== The edge counts

Take 121. The tests for 2, 3, 5 and 7 all fail. The next prime is 11. Since $11^2=121$, we must include it. Stopping one step early would mistake a square for a prime.

#practice[
+ Decide whether 53 and 57 are prime. Show where your tests stop.
+ A class tests 143 by dividing by 2, 3, 5 and 7. Is the list complete? Finish the test.
+ A number $n>1$ has least divisor above 1 equal to 13. If $n$ is composite, how small can it be? Explain.
+ Which primes do you need to test to decide whether 199 is prime? Carry out the tests.
+ A friend claims that the least divisor above 1 is always smaller than the number itself. Give the exact case in which equality holds.
][
+ For 53, $7^2<53<8^2$. Its last digit and digit sum rule out 2, 5 and 3. Seven times seven gives 49 and leaves 4. Thus 53 is prime. For 57 the digit sum is 12 and $57=3 times 19$, so we can stop early.
+ The list misses 11 because $11^2=121<143$. In fact $143=11 times 13$, so it is composite.
+ The short side must be at least 13. Both sides are then at least 13, so the minimum is $13^2=169$. The number 169 works. Its digit tests exclude 2, 3 and 5. It is one above $7 times 24$ and four above $11 times 15$.
+ Since $14^2=196$ and $15^2=225$, test 2, 3, 5, 7, 11 and 13. The final digit 9 rules out 2 and 5. The digit sum 19 rules out 3. The products $7 times 28$, $11 times 18$ and $13 times 15$ are 196, 198 and 195. The respective remainders 3, 1 and 4 finish the proof that 199 is prime.
+ For a prime, the only divisor above 1 is the prime itself. Every composite has a divisor strictly between 1 and itself. Equality holds exactly for primes.
]

= A sieve for a whole page

You need all the primes through 100. Instead of checking one candidate at a time, write a square of numbers. A single mark every second space will settle all the even numbers greater than 2.

Copy the first three rows below. Cross out 1. Circle 2, then cross out its larger multiples. Find the next unmarked number, 3. Circle it and cross out its larger multiples too.

#plate[
  #sieve(1, 30, 10, by: (2,3), marked: (2,3))
][Dark squares are circled primes. A line crosses each number already ruled out. The light squares still need attention.]

The first remaining number is 5. If 5 were composite, a smaller prime would divide it and it would already be crossed out. The same logic applies each time we reach a new uncrossed number.

== Where should each pass begin?

The multiples of 5 before 25 are 5, 10, 15 and 20. Keep 5 itself. The others are multiples of 2 or 3, already crossed out. The first new number to cross out is $5^2=25$.

#worked[What happens at 7][
  For a larger multiple $7k$ with $1<k<7$, the factor $k$ has a prime divisor smaller than 7. That earlier prime has already removed $7k$. We can begin with 49 and go on to 56, 63, 70, 77, 84, 91 and 98.

  Some of these already have marks. Only 49, 77 and 91 need fresh ones.
]

For any prime $p$, a multiple $p k$ with $1<k<p$ has a smaller prime factor coming from $k$. So each pass can start at $p^2$.

== A finished sieve

#plate[
  #sieve(1, 100, 10, by: (2,3,5,7), marked: (2,3,5,7))
][The four dark entries did the crossing. Every surviving entry, dark or light, is prime.]

After 7, the next surviving number is 11. Its square is 121, beyond the end of the page. Any composite through 100 had a prime divisor at most 10 and has already been removed. Every crossed number above 1 really is composite, since we crossed only larger multiples. Together these two facts prove the list is exact.

This procedure is called the *sieve of Eratosthenes*. If you write a longer page, use the square bound for the new endpoint before deciding which passes to make.

== Count by rows

Start with the first row. There are four primes, 2, 3, 5 and 7. The second row gives 11, 13, 17 and 19. Continue counting. The row counts make it easy to audit a list without losing your place.

#plate[
  #table(columns: 6, align: center,
    [Row ending], [10], [20], [30], [40], [50],
    [Primes in row], [4], [4], [2], [2], [3],
    [Row ending], [60], [70], [80], [90], [100],
    [Primes in row], [2], [2], [3], [2], [1])
][Adding the counts gives 25 primes at or below 100. The last row contributes 97 alone.]

== Keep a running count

Write $pi(x)$ for the count of primes less than or equal to $x$. Here the Greek letter names a counting rule. For example, $pi(50)=15$ and $pi(100)=25$. To count the primes above 50 and at most 100, remove the first 15 from all 25. The answer is 10.

What happens when you move the endpoint from 96 to 97? The count rises from 24 to 25. For the next three steps, it stays at 25. A rise of one records a prime exactly where the rise occurs.

#practice[
+ Which numbers from 31 through 50 are crossed for the first time in the pass for 5? Which are crossed first in the pass for 7?
+ Draw a sieve for 1 through 60. Which prime begins the last necessary pass? How many primes survive?
+ You extend the page from 100 through 120. Show why no new crossing prime is needed. List the new primes.
+ Now extend through 130. What changes? Give the new primes from 121 through 130.
+ A student starts each pass at the prime itself and crosses every multiple including that prime. What goes wrong? Would starting at twice the prime work?
][
+ The multiples of 5 in this interval are 35, 40, 45 and 50. Only 35 has escaped 2 and 3. Of the multiples of 7, the earlier passes leave only 49.
+ Use 2, 3, 5 and 7 since $7^2<=60$ and $11^2>60$. The row counts $4+4+2+2+3+2$ give 17 surviving primes.
+ The square of 11 is 121, so the earlier four primes still suffice. Remove evens and numbers ending in 5. Of the remaining odd numbers, 111 and 117 are divisible by 3, and 119 by 7. The new primes are 101, 103, 107, 109 and 113.
+ We need a pass for 11, beginning at 121. Among the odds, 123 and 129 are multiples of 3, and 125 is a multiple of 5. Only 127 survives.
+ Starting at the prime would cross off a number we want to keep. Starting at twice the prime works because every later multiple is composite. It repeats some work that starting at the square avoids.
]

= Two ways down a factor tree

Two builders get the same 84 tiles. One lays out a rectangle six by fourteen. The other makes four rows of twenty-one. They each keep splitting their side lengths into smaller factors. Do they end with the same pieces?

#let tree(first, second, leaves) = {
  let node(n, x, y, leaf: false) = place(top + left, dx: x - 14pt, dy: y - 10pt,
    rect(width: 28pt, height: 20pt, radius: 4pt, inset: 0pt,
      fill: if leaf { accent } else { wash }, stroke: 0.75pt + accent,
      align(center + horizon, text(fill: if leaf { white } else { ink }, size: 11.5pt, str(n)))))
  let twig(x, y, z, t) = place(top + left, line(start: (x,y), end: (z,t), stroke: .9pt + muted))
  box(width: 148pt, height: 113pt)[
    #for (j, v) in (first, second).enumerate() {
      let x = 38pt + 72pt * j
      twig(74pt, 11pt, x, 56pt)
      for k in (0,1) {
        let z = x - 18pt + k * 36pt
        twig(x, 56pt, z, 101pt)
        node(leaves.at(2*j+k), z, 101pt, leaf: true)
      }
      node(v, x, 56pt)
    }
    #node(84, 74pt, 11pt)
  ]
}
#plate[
  #grid(columns: 2, column-gutter: 21pt,
    tree(6,14,(2,3,2,7)), tree(4,21,(2,2,3,7)))
][At every fork the numbers below multiply to give the number above. A dark leaf has no further split into two factors above 1.]

The first tree gives $2 times 3 times 2 times 7$. The second gives $2 times 2 times 3 times 7$. The order differs, but both lists contain two copies of 2, one 3 and one 7. Sorting the leaves lets us compare them quickly.

== What the branches mean

At a fork, replace a composite by any two factors greater than 1. Each replacement preserves the product. Repeat on every new composite. Stop each branch when it reaches a prime.

Splitting 84 as $1 times 84$ would leave the whole problem where we started. Requiring both factors to exceed 1 makes them both smaller than their parent. No branch can descend forever through positive whole numbers.

#idea[Prime factorization][
  A *prime factorization* expresses a whole number above 1 as a product of primes. A prime by itself counts as a product with one factor. The leaves of a completed factor tree give such a product.
]

Try a tree that is taller on one side. Split 40 as $5 times 8$. The 5 is already finished. Split 8 into 2 and 4, then 4 into 2 and 2. The leaves are the numbers at every branch tip, including the 5 high up on the page.

== What if some number never worked?

Our two trees settle 84. Here is a proof that every whole number above 1 has at least one prime factorization.

#worked[The first failure would split][
  Suppose there is a smallest whole number $n>1$ with no prime factorization. We can choose a smallest failure if there is any failure, since whole numbers start at 0 and advance one step at a time.

  The number $n$ cannot be prime, as it would be its own single factor. It must be composite. Write $n=a b$ with both factors above 1 and below $n$.

  By the choice of $n$, both smaller numbers have prime factorizations. Joining their two lists gives a prime factorization of $n$. This contradicts the supposed failure. Therefore there is no failure.
]

== Store repeated factors in an exponent

Write $2^3$ for three copies of 2 multiplied together. The raised 3 is the *exponent*. Keep the base separate from the count. The product is 8, while $2 times 3$ is 6.

#plate[
  #table(columns: 3, align: center,
    [Number], [Prime leaves], [Short form],
    [36], [$2 times 2 times 3 times 3$], [$2^2 times 3^2$],
    [72], [$2 times 2 times 2 times 3 times 3$], [$2^3 times 3^2$],
    [84], [$2 times 2 times 3 times 7$], [$2^2 times 3 times 7$])
][A single copy needs no raised count. A prime that is absent contributes no factor.]

#worked[One more copy of a prime][
  To find a prime factorization of $72 times 5$, keep all the leaves for 72 and add 5. This gives $2^3 times 3^2 times 5$. Check by multiplying $8 times 9 times 5=360$.

  For $72 times 3$ we add another copy of a prime already present. Now the 3 count rises from two to three, giving $2^3 times 3^3$.
]

Sometimes a table needs an exponent even for an absent prime. Use $p^0=1$ for a prime $p$. With no copies of $p$, there is nothing to multiply into the list. Multiplying by 1 has exactly that effect. Thus $36=2^2 times 3^2 times 5^0$.

== Combine two whole trees

If you multiply 36 by 72, how many copies of 2 will the combined tree have? The first tree contributes two and the second contributes three. The product contains five copies in all. The same reasoning adds two threes to two threes.

#plate[
  #table(columns: 3, align: center,
    [Product], [Copies of 2], [Copies of 3],
    [$36$], [2], [2],
    [$72$], [3], [2],
    [$36 times 72$], [5], [4])
][Multiply the values by joining the lists. Add the counts in each prime column.]

So $36 times 72 = 2^5 times 3^4$. Check by multiplying $32 times 81$ and comparing with $36 times 72$. Both give 2,592.

Two different questions are hiding in the trees. Does every number above 1 have *some* list of prime leaves? We proved that it does. Does it always have the *same* list after sorting? To prove that, we need to know what happens when a prime divides a product.

#practice[
+ Make two factor trees for 60. Begin one with $6 times 10$ and the other with $4 times 15$. Compare the leaves.
+ Write $2 times 3 times 5 times 2 times 3 times 2$ with exponents and find its value.
+ A student stops at $150=6 times 5^2$. Is the calculation true? Is it a prime factorization? Finish the tree.
+ Starting with the leaves of 84, write a prime factorization of $84 times 14$. Explain both changed exponents.
+ Why would allowing 1 as a prime make it impossible to have one fixed list of leaves for 7?
][
+ Split 6 into 2 and 3, and 10 into 2 and 5. In the second tree, 4 gives 2 and 2, and 15 gives 3 and 5. Sorting both lists gives $2,2,3,5$ and the short form $2^2 times 3 times 5$.
+ There are three twos, two threes and one five. The value is $2^3 times 3^2 times 5 = 8 times 9 times 5=360$.
+ The equality holds since $6 times 25=150$. The factor 6 still splits into 2 and 3. The prime factorization is $2 times 3 times 5^2$.
+ The factor $14=2 times 7$ adds one 2 and one 7. The new product is $2^3 times 3 times 7^2$.
+ We could write 7 alone, $1 times 7$, $1 times 1 times 7$ and so on. Adding extra ones would change the list without changing the value.
]

= A common measuring stick

Two strips of wood are 84 cm and 30 cm long. You want one measuring stick, a whole number of centimeters long, that fits exactly along each strip. What is the longest stick that works?

The length must be a *common divisor*. The largest such length is the *greatest common divisor*, written $gcd(84,30)$. There is always at least one common divisor for two positive lengths, since 1 works.

#let sections(widths, scale: 3.5pt) = grid(
  columns: widths.len(), column-gutter: 0pt, align: center + horizon,
  ..widths.enumerate().map(pair => {
    let (i, n) = pair
    let last = i == widths.len() - 1 and n < widths.first()
    rect(width: scale * n, height: 21pt, radius: 1pt, inset: 0pt, stroke: 0.8pt + if last { rust } else { accent },
      fill: if last { white } else { wash }, align(center + horizon, text(size: 11pt, str(n))))
  }))
#plate[
  #grid(columns: 2, align: left + horizon, row-gutter: 7pt, column-gutter: 10pt,
    [84], sections((30,30,24)),
    [30], sections((24,6)),
    [24], sections((6,6,6,6)))
][Lay the shorter strip along the longer. The leftover length becomes a new measuring problem.]

The first row tells us $84=2 times 30+24$. A stick that fits both 84 and 30 must fit the leftover 24 too. A stick fitting 30 and 24 will also fit the original 84 by joining two copies of 30 to one of 24. So the two problems have *exactly* the same possible sticks.

== Keep the remainder

Now $30=1 times 24+6$. Replace 30 and 24 by 24 and 6. Finally, $24=4 times 6$, with nothing left over. The greatest common divisor is 6. Check that $84=14 times 6$ and $30=5 times 6$.

Why is 6 the greatest? Every stick that fits the original pair has to fit the 6 cm remainder. A longer one cannot.

#idea[Euclid's algorithm][
  For positive integers $a>=b$, divide to get $a=b q+r$ with $0<=r<b$. If $r=0$, the greatest common divisor is $b$. Otherwise repeat with the pair $b,r$.

]

Each nonzero remainder is smaller than the last divisor. A strictly decreasing list of positive whole numbers must stop, so a final exact division is certain.

== A way to make one

Two numbers with greatest common divisor 1 are *coprime*. Each may still be composite. Try 35 and 22.

#plate[
  #table(columns: 2, align: center,
    [Division], [The leftover],
    [$35 = 22 + 13$], [$13 = 35 - 22$],
    [$22 = 13 + 9$], [$9 = 22 - 13$],
    [$13 = 9 + 4$], [$4 = 13 - 9$],
    [$9 = 2 times 4 + 1$], [$1 = 9 - 2 times 4$],
    [$4 = 4 times 1$], [0])
][Read down the left to find the greatest common divisor. Read back up the right to write 1 using 35 and 22.]

The remainder 1 means that $gcd(35,22)=1$. Can we actually measure a gap of 1 cm with copies of the two original lengths? Start with the row that produced 1. Replace the 4 by $13-9$. Two copies of the difference subtract two 13s and restore two 9s.

#worked[Read the divisions backward][
  $ 1 &= 9 - 2 times (13 - 9) \
      &= 3 times 9 - 2 times 13 \
      &= 3 times (22-13)-2 times 13 \
      &= 3 times 22 - 5 times 13 \
      &= 3 times 22 - 5 times (35-22) \
      &= 8 times 22 - 5 times 35. $

  Check with the lengths. Eight copies of 22 cm reach 176 cm. Five copies of 35 cm reach 175 cm. Their endpoints are exactly 1 cm apart.
]

== Keep the original lengths in view

Each new remainder comes from subtracting copies of an earlier length from another earlier length. That is why substitution eventually replaces every remainder by a calculation with just the original two lengths.

The *integers* are the whole numbers and their negatives. Think of a negative coefficient as a count of copies to subtract. Adding $(-5) times 35$ means subtracting five copies of 35. We now allow integer multiples, including negative ones. For instance, $-70$ is a multiple of 35 because $-70=(-2) times 35$.

#idea[Bézout's identity][
  For positive integers $a$ and $b$, there are integers $u,v$ for which $gcd(a,b) = u a + v b$.

  The original lengths already have this form, using counts 1 and 0. Subtracting whole copies of one expression of this form from another keeps the form. So the last divisor has this form, even if the very first division is exact.
]

There is a short way to prove two numbers coprime when you already have a way to make 1. Any common divisor divides a sum or difference of their multiples. If that sum or difference is 1, the only possible common divisor is 1.

#practice[
+ A tile edge must divide both 65 cm and 40 cm. Find the greatest possible length. Show the remainder sequence.
+ Find $gcd(91,26)$. Why is the last nonzero remainder the answer?
+ Show that 14 and 25 are coprime by Euclid's algorithm. Work backward to make 1 from multiples of 14 and 25.
+ A friend writes $1=5 times 17 - 4 times 21$. What does this tell you about 17 and 21? Check the arithmetic first.
+ A measuring stick fits 48 cm and 18 cm. Explain why it fits 6 cm without listing the divisors. Does every stick that fits 6 cm fit both original lengths?
][
+ The divisions give $65=40+25$, $40=25+15$, $25=15+10$, $15=10+5$ and $10=2 times 5$. The last nonzero remainder is 5, so the longest edge is 5 cm.
+ We have $91=3 times 26+13$ and $26=2 times 13$. Every common divisor must divide 13, and 13 divides both original numbers. Thus the greatest common divisor is 13.
+ The divisions are $25=14+11$, $14=11+3$, $11=3 times 3+2$ and $3=2+1$. Thus the numbers are coprime. Backward, $1=3-2=4 times 3-11$. Replace 3 by $14-11$ to get $4 times 14-5 times 11$. Replace 11 by $25-14$ to get $9 times 14-5 times 25=1$.
+ The right side is $85-84=1$. A common divisor must divide that difference, so 17 and 21 are coprime.
+ Take two 18s from 48 to leave 12. Take 12 from 18 to leave 6. The stick fits each remainder. Conversely, 48 and 18 are eight and three copies of 6, so every stick that fits 6 fits both.
]

= Why the leaves must agree

A box holds $8 times 15$ beads. The total divides into groups of 6 even though neither 8 nor 15 is divisible by 6. The factor 2 in 6 can come from one side and the factor 3 from the other.

Could a *prime* split its work across two factors that way? If 7 divides a product, must 7 divide at least one of the numbers being multiplied?

== See the argument with actual numbers

Suppose $7 divides 20b$ for some positive whole number $b$. We know $7$ does not divide 20. A useful fact about 20 and 7 is that three sevens exceed 20 by exactly 1. Multiply that difference by $b$.

$ b = 21b-20b = 7(3b) - 20b $

The first term on the right is a multiple of 7. The second is a multiple of 7 by our assumption. Their difference must be a multiple of 7. So $7 divides b$.

#plate[
  #grid(columns: 2, row-gutter: 7pt, column-gutter: 11pt, align: left + horizon,
    [$21b$], sections((7,7,7), scale: 10pt),
    [$20b+b$], sections((20,1), scale: 10pt))
][Measure lengths in units of $b$. Removing $20b$ from $21b$ leaves a single $b$.]

For another prime and another factor there may be no exact one-step gap of this kind. Try 7 and 11. No single multiple of 7 is one above 11. But two elevens and three sevens differ by one. This is precisely the job of Bézout's identity.

#idea[Euclid's lemma][
  Let $p$ be prime and $a,b$ be positive whole numbers. If $p divides a b$, then $p divides a$ or $p divides b$, possibly both.
]

The word “or” allows both factors to be multiples of the prime. For example, $7 divides 14 times 21$ and each factor contains a 7. The claim rules out just the case where both factors escape the prime and their product somehow acquires it.

#worked[Proof of the lemma][
  If $p$ divides $a$, we already have the first conclusion. Otherwise, the only positive divisor of $p$ that can also divide $a$ is 1. Thus $gcd(p,a)=1$.

  By Bézout's identity there are integers $u,v$ with $u p + v a = 1$. Multiply every term by $b$.

  $ b = u p b + v a b $

  Both terms on the right are multiples of $p$. The first contains $p$ itself, and the second contains $a b$, which we assumed divisible by $p$. Subtracting copies is allowed because a difference of multiples is a multiple. Therefore $p$ divides $b$.
]

== Follow one prime through a long list

If a prime divides $a b c d$, first regard the product as $a$ times $(b c d)$. The lemma says the prime divides $a$ or it divides the shorter list. Repeat until it divides a single factor. When the factors are themselves prime, the only one it can divide is a copy of itself.

#plate[
  #grid(columns: 5, align: center + horizon, column-gutter: 10pt, row-gutter: 6pt,
    [$2$], [$2$], [$3$], [$5$], [$7$],
    [$7$], [$3$], [$2$], [$5$], [$2$])
][Start at the left of the first list. Locate a matching entry anywhere in the second and remove both. Repeat for the next entry.]

== The fundamental theorem of arithmetic

Every whole number greater than 1 has a prime factorization, and its prime factors are unique apart from their order. Repeated copies count separately.

We already proved existence by considering the first possible failure. For uniqueness, suppose two lists of primes have the same product. Choose the first prime on the first list. It divides the product of the second list. Our long-list argument guarantees a matching prime on that list.

Cancel the matching pair by dividing the two equal products by that prime. The remaining products are equal again. Continue. If one list ended before the other, the leftover primes would have product 1. Even a single prime is at least 2, so that is impossible. The lists must end together.

== What a square root would require

Suppose a fraction of positive whole numbers $a/b$ had square 2. Clearing its denominator would give $a^2 = 2 b^2$. Consider the number of copies of 2 in each prime list.

#worked[A count that cannot match][
  Every prime in $a$ appears twice as often in $a^2$. In particular, the count of twos is even. If $a=1$ the count is zero, still even.

  The count in $b^2$ is also even. The extra 2 in front of $b^2$ makes the right side's count odd. Equal products must have equal prime counts, so the equation is impossible.

  The positive number $sqrt(2)$ therefore has no expression as a fraction of whole numbers. Such a number is called *irrational*.
]

#practice[
+ Give two numbers whose product is divisible by 10 even though neither number is. Which assumption of Euclid's lemma fails?
+ Suppose $11 divides 7b$. Use $1=2 times 11 - 3 times 7$ to show that 11 divides $b$.
+ A prime $p$ divides $a^2$. Explain why $p$ divides $a$. Does the same reasoning work for 4 in place of $p$?
+ Two lists of primes have equal products. The first has exactly three copies of 5. Could the second have four? Explain what happens after three cancellations.
+ Show that the square root of every prime is irrational. Identify the prime whose copies you count.
][
+ Take 2 and 5. Their product is 10 and neither is a multiple of 10. The proposed divisor 10 is composite, so the prime assumption fails.
+ Multiply the given identity by $b$ to get $b=2 times 11b-3 times 7b$. Both terms are multiples of 11, the second by assumption. Their difference is a multiple of 11.
+ Since $a^2=a times a$, both possibilities in the lemma say $p divides a$. For 4 this fails. The square $2^2$ is divisible by 4 while 2 is not.
+ Cancel three matching fives. The second list would still have a 5, so its product would be divisible by 5. The first list now has no 5. By the lemma, 5 cannot divide its remaining product. If the list is empty, its product is 1 and the same conclusion holds. Four copies are impossible.
+ If $sqrt(p)=a/b$ with positive whole numbers $a,b$, then $a^2=p b^2$. Count the copies of $p$. The left count is twice the count in $a$. The right count is one plus twice the count in $b$. An even and an odd count cannot agree.
]

= A map of all the divisors

The number 72 has prime list $2,2,2,3,3$. Take some of its entries and multiply them. The result divides 72 because the unused entries supply a partner. Take no entries and the product is 1. Take every entry and the product is 72 itself.

Try to make a divisor that this method misses. You might try 5, or a fourth copy of 2. What would the prime list of the partner need to do?

== Read a divisor by its coordinates

Every divisor $d$ has a partner $e$ with $d e=72$. The lists of $d$ and $e$ must join to make the unique list of 72. So each divisor can contain from zero to three twos and from zero to two threes. No other prime is available.

#plate[
  #table(columns: 5, align: center,
    [Power of 3], [$2^0$], [$2^1$], [$2^2$], [$2^3$],
    [$3^0$], [1], [2], [4], [8],
    [$3^1$], [3], [6], [12], [24],
    [$3^2$], [9], [18], [36], [72])
][Move right to double. Move down to triple. Every number in the grid is one divisor, with row and column headers giving its prime powers.]

There are four choices for the number of twos. For each choice there are three choices for the number of threes. That gives $4 times 3=12$ divisors. Each grid position gives a different number because different lists of primes cannot have equal products.

#worked[Find the partner of 12][
  The entry 12 uses two twos and one three. That leaves one two and one three, giving 6. Check that $12 times 6=72$.

  Notice that the two cells are opposite each other across the middle of the grid. Rotating the grid half a turn takes any entry to its partner.
]

== A third prime

Take $360=2^3 times 3^2 times 5$. For each divisor of 72, either leave it alone or multiply by 5. This gives two layers of the same grid.

#plate[
  #grid(columns: 2, column-gutter: 15pt, row-gutter: 7pt, align: center,
    [No copy of 5], [One copy of 5],
    table(columns: 4, [1],[2],[4],[8],[3],[6],[12],[24],[9],[18],[36],[72]),
    table(columns: 4, [5],[10],[20],[40],[15],[30],[60],[120],[45],[90],[180],[360]))
][Read corresponding positions across the two grids. For instance, 18 on the left produces 90 on the right.]

There are $4 times 3 times 2=24$ divisors of 360. If the 5 had exponent 2, we would need three layers. Remember the choice of zero copies.

#idea[The divisor count][
  Write the number as a product of powers of distinct primes. Add 1 to each exponent and multiply the results. For example, with three distinct primes $p,q,r$, the number $p^a q^b r^c$ has

  $ (a+1)(b+1)(c+1) $

  positive divisors. Each factor counts the possible exponents for one prime.
]

== When the count is odd

List all factor pairs of 36. The pair containing 6 has something special about it.

#plate[
  #table(columns: 5, align: center,
    [1], [2], [3], [4], [6],
    [36], [18], [12], [9], [6])
][Each column multiplies to 36. There are ten slots, but only nine distinct divisors.]

A divisor normally travels with a different partner. The only way a divisor can be its own partner is when its square is the whole number. A positive square has just one such positive divisor, its square root. The other divisors still come in pairs.

So the numbers with an odd divisor count are exactly the positive squares. This includes 1, which has only one positive divisor.

#worked[A second proof with exponents][
  A square has even exponents because its prime factors occur in two copies of the same list. Conversely, even counts can be split into two identical lists, making a square.

  When every exponent is even, adding 1 makes every choice count odd, so their product is odd. If even one exponent is odd, its choice count is even, giving an even product. This gives the same test.
]

== Work backward from a count

Which numbers have exactly six divisors? For each prime that actually appears, the choice count is at least 2. We must make 6 as a product of numbers at least 2. There are only two ways apart from order.

A single 6 means an exponent of 5, giving $p^5$. A 3 and a 2 mean exponents of 2 and 1, giving $p^2 q$ for distinct primes $p,q$. The numbers 32 and 12 illustrate the two shapes.

#practice[
+ Count the divisors of $108=2^2 times 3^3$. Draw the grid and find the partner of 18.
+ How many divisors does $2^4 times 3^2 times 7$ have? How many of them are odd?
+ Find the smallest positive number with exactly six divisors. Explain why a smaller choice cannot work.
+ A number has exactly five divisors. Describe all possible prime factorizations and give two examples.
+ What is the smallest positive whole number you can multiply 72 by to obtain a square? Show why no smaller multiplier works.
][
+ Three choices for twos and four for threes give 12 divisors. In rows the grid reads $1,2,4$ then $3,6,12$ then $9,18,36$ then $27,54,108$. The partner of 18 is 6.
+ The count is $5 times 3 times 2=30$. An odd divisor uses no 2, so the two remaining prime counts allow $3 times 2=6$ odd choices.
+ The smallest fifth power of a prime is $2^5=32$. For $p^2 q$, the smallest two primes are 2 and 3. Squaring the smaller gives $2^2 times 3=12$. Squaring the larger gives 18, and any larger prime increases the minimum. So 12 wins.
+ The count 5 is prime, so it cannot split into two choice counts above 1. One prime with exponent 4 is required. Examples are $2^4=16$ and $3^4=81$.
+ The list $2^3 times 3^2$ has an odd count of twos. One more 2 gives $2^4 times 3^2 = 12^2$. The only smaller positive whole number is 1, which leaves the odd count.
]

= Two kinds of common

A red lamp flashes every 24 seconds and a blue lamp flashes every 36 seconds. They flash together now. When will they next flash together?

A filmmaker wants one steady beat to mark off both intervals. Each flash must fall on a beat. How long can the beat be if its length is a whole number of seconds?

#plate[
  #grid(columns: 2, column-gutter: 12pt, row-gutter: 8pt, align: left + horizon,
    [Seconds], grid(columns: 7, column-gutter: 4pt,
      ..range(7).map(i => box(width: 31pt, align(center, str(12*i))))),
    [Red], grid(columns: 7, column-gutter: 4pt,
      ..range(7).map(i => box(width: 31pt, align(center,
        if calc.rem(i,2)==0 { circle(radius: 5pt, fill: rust) } else { circle(radius: 1.5pt, fill: muted) })))),
    [Blue], grid(columns: 7, column-gutter: 4pt,
      ..range(7).map(i => box(width: 31pt, align(center,
        if calc.rem(i,3)==0 { rect(width: 10pt, height: 10pt, fill: rgb("#205681")) } else { circle(radius: 1.5pt, fill: muted) })))))
][Each column is a beat of 12 seconds. A large circle marks a red flash. A square marks a blue flash.]

For the next shared flash we need a time that both intervals divide. For the longest beat we need a length that divides both intervals. The direction of divisibility switches.

#idea[Two questions][
  The *greatest common divisor* of two positive whole numbers is the largest positive number dividing both. The *least common multiple* is the smallest positive number divisible by both. We abbreviate these as GCD and LCM.
]

The red lamp flashes at 24, 48, 72 and so on. The blue flashes at 36, 72 and so on. Their first shared time after the start is 72. The longest beat is 12 since both intervals are multiples of 12 and any common beat must divide their difference, 12.

== Which prime copies do we need?

Compare the prime lists of 24 and 36. Write one column for each different prime appearing in either number. Fill in the number of copies.

#plate[
  #table(columns: 4, align: center,
    [Number], [Twos], [Threes], [Product],
    [24], [3], [1], [$2^3 times 3$],
    [36], [2], [2], [$2^2 times 3^2$],
    [GCD], [2], [1], [$2^2 times 3=12$],
    [LCM], [3], [2], [$2^3 times 3^2=72$])
][Choose the smaller count in each column for the GCD, the larger for the LCM.]

A common divisor can take only as many copies as *both* numbers supply. It cannot contain a prime missing from either number. Take the smaller count in each column. The resulting number divides both, and every other common divisor divides it. That proves it is greatest.

A common multiple must contain enough copies to cover *either* list. Take the larger count in each column. The result is divisible by both, and every common multiple contains at least these copies. That proves it is least among the positive ones.

#worked[A third lamp][
  A green lamp flashes every 30 seconds, starting with the other two. Its interval is $2 times 3 times 5$. The first two lamps already require a common flash time divisible by $72=2^3 times 3^2$. Add the missing prime 5 to cover the green lamp.

  The earliest shared time is $72 times 5=360$ seconds. Check that 360 is 15 red intervals, 10 blue intervals and 12 green intervals.
]

== A useful product check

In a pair of prime counts, the smaller count plus the larger count is just the sum of the original counts. For 24 and 36 the twos contribute $3+2=5$ copies altogether, and the threes contribute $1+2=3$ copies.

#plate[
  #table(columns: 3, align: center,
    [Product], [Twos], [Threes],
    [$24 times 36$], [$3+2$], [$1+2$],
    [$12 times 72$], [$2+3$], [$1+2$])
][The GCD and LCM between them use the very same prime copies as the original pair.]

This proves that the GCD times the LCM equals the product of the two original numbers. If the numbers are coprime, their GCD is 1, so their LCM is their product.

#worked[Why multiplying can make you wait too long][
  For bells every 8 and 12 minutes, the product 96 gives a time when both ring again if they start together. Their GCD is 4. Divide 96 by 4 to get the LCM, 24. The first common ring comes after just three intervals of 8 and two intervals of 12.
]

== Check the start

Suppose the red lamp starts at time 0 and the blue lamp first flashes at time 6. Every red flash still falls on a multiple of 12. Every blue flash now comes six seconds after a multiple of 12. The two schedules never meet. The LCM measures a repeat length. We must still check where each schedule begins.

#practice[
+ Find the GCD and LCM of 18 and 60 using prime counts. Include zero counts when a prime is missing.
+ Two ribbons measure 45 cm and 75 cm. What is the longest equal piece length that leaves no scrap? How many pieces result?
+ Bells ring every 9 and 14 minutes. They ring together at noon. When is the next shared ring?
+ A pair of positive numbers has product 540 and GCD 6. Find the LCM. Give one possible pair.
+ Test the product check on three numbers, 2, 4 and 8. Why does the proof for two numbers fail?
][
+ The lists are $18=2 times 3^2 times 5^0$ and $60=2^2 times 3 times 5$. Taking smaller counts gives $2 times 3=6$. Taking larger counts gives $2^2 times 3^2 times 5=180$.
+ The GCD is 15 since $45=3^2 times 5$ and $75=3 times 5^2$. Cut three pieces from the first ribbon and five from the second for eight total.
+ The numbers 9 and 14 share no prime, so their LCM is $9 times 14 =126$ minutes. Two hours and six minutes after noon is 2:06 p.m.
+ The LCM must be $540 div 6=90$. A possible pair is 18 and 30. They multiply to 540 and their shared prime factors give $2 times 3=6$.
+ The GCD is 2 and the LCM is 8. Their product is 16 while $2 times 4 times 8=64$. The smallest and largest counts of twos are 1 and 3. They omit the middle count of 2, which also appears in the original product.
]

= Beyond the end of a list

Suppose someone gives you a list of primes and insists that it contains every prime. How could you find a prime outside the list without crossing off page after page of numbers?

Start with a small list, 2, 3, 5 and 7. A number divisible by all four is easy to make. Multiply them to get $2 times 3 times 5 times 7=210$. To escape every one of those divisors at once, take one more step.

#plate[
  #table(columns: 3, align: center,
    [Listed prime], [Make 210], [Divide 211],
    [2], [$2 times 105$], [$2 times 105+1$],
    [3], [$3 times 70$], [$3 times 70+1$],
    [5], [$5 times 42$], [$5 times 42+1$],
    [7], [$7 times 30$], [$7 times 30+1$])
][Each listed prime leaves remainder 1 on division of the new number.]

We know 211 has a prime divisor since it is greater than 1. The table tells us that this divisor lies outside the list. That already settles the challenge. We can postpone the separate question of whether 211 itself is prime.

== A proof for every finite list

#worked[Euclid's argument][
  Take any nonempty finite list of primes. Call their product $P$ and form $N=P+1$. Choose a prime divisor $q$ of $N$.

  If $q$ were on the list, it would divide $P$ as well as $N$. It would then divide their difference $N-P=1$. No prime divides 1. Thus $q$ is a prime missing from the list.

  Every finite list misses a prime. Therefore there are infinitely many primes.
]

To find a prime larger than a chosen number $n>=2$, list *all* primes up to $n$. The missing prime must then be larger. Leaving gaps in the starting list might produce an overlooked smaller prime.

== The new number might split

Try all the primes through 13. Their product is 30,030. One step later we have

$ 30031 = 59 times 509. $

Both factors are above 1. The new number is composite. Yet the argument still works. Even one prime divisor of either factor is outside the starting list. The construction promises a new prime *factor*.

#idea[A careful conclusion][
  Showing that none of some listed primes divides $N$ rules out exactly those primes. To conclude that $N$ itself is prime by the square bound, the tested list must cover every prime $p$ with $p^2 <= N$.
]

== Could there be a long desert?

Infinitely many primes can coexist with long stretches containing none. In fact we can build a stretch of consecutive composites as long as we please.

For four consecutive composites, make a number divisible by 2, 3, 4 and 5. Their product is 120. What if we add 2 instead of 1? The result still has a factor 2. Add 3 to 120 and a factor 3 survives. Continue the idea.

#plate[
  #table(columns: 4, align: center,
    [122], [123], [124], [125],
    [$2 times 61$], [$3 times 41$], [$4 times 31$], [$5 times 25$])
][Each increase shares a factor with the starting number 120. The entries in the first row are consecutive.]

For a run of ten, take the product of the numbers 1 through 11. This product is written $11!$ and read “eleven factorial.” Add each of the numbers 2 through 11 to it. That gives ten consecutive composites, even without writing the large product out.

#worked[A run of any chosen length][
  Let $m$ be the positive length you want. Form $M=(m+1)!$. For every $k$ from 2 through $m+1$, the number $k$ divides $M$ and hence divides $M+k$. Also $1<k<M+k$, so this is a proper factor.

  The numbers from $M+2$ through $M+(m+1)$ are consecutive. Counting both ends gives exactly $m$ of them.
]

== Could the starting point be smaller?

Our run of four used 120 because the product was easy to write. To keep the same proof, all we need is a common multiple of 2, 3, 4 and 5. The least one is $2^2 times 3 times 5 = 60$. Starting there gives a shorter calculation.

#plate[
  #table(columns: 4, align: center,
    [62], [63], [64], [65],
    [$2 times 31$], [$3 times 21$], [$4 times 16$], [$5 times 13$])
][The same offsets work after the smaller common multiple.]

Even that choice need not give the first possible run. Look at 24, 25, 26, 27. They are composite for different reasons. A construction gives one example, while a claim about the first example would require checking all earlier starts.

The two arguments use opposite features of a multiple. One step past a shared multiple breaks all its listed prime divisibilities. Taking a step whose length is a divisor keeps that particular divisibility.

#practice[
+ Begin with the list 2, 3 and 5. Form the product plus one. Is the result itself prime? Justify your answer.
+ Begin with the list 2, 5 and 7. Find a prime divisor of the product plus one. Then find a different list in which the new prime divisor is *smaller* than some listed prime.
+ Test whether 211 is prime. Which extra primes, beyond those in the opening table, need attention?
+ Use $6!$ to exhibit five consecutive composite numbers. Give a divisor for each.
+ A friend proposes replacing $P+1$ by $P-1$ in Euclid's proof. Explain when this works and how to handle the smallest case.
][
+ The result is $2 times 3 times 5+1=31$. Its only possible small prime divisors are 2, 3 and 5 because $6^2>31$. All leave remainder 1, so 31 is prime.
+ The result is 71. The primes through its square root are 2, 3, 5 and 7, and none divides it. Its prime divisor is 71. For the list 2 and 7, the result is 15. It has a prime divisor 3 smaller than 7.
+ Since $14^2=196$ and $15^2=225$, the other primes to check are 11 and 13. The products $11 times 19=209$ and $13 times 16=208$ leave remainders 2 and 3. Thus 211 is prime.
+ We have $6! = 720$. The run is 722, 723, 724, 725, 726. The respective divisors 2, 3, 4, 5 and 6 divide 720 as well as the amounts added.
+ When $P>2$, the number $P-1$ is above 1 and has a prime divisor. A listed divisor would divide $P$ and $P-1$, hence 1. If the entire list is just 2, then $P-1=1$ has no prime divisor. Use $P+1=3$ in that case.
]

= The two columns that survive

Write the positive numbers in rows of six. Highlight the primes. After the first row, every highlighted number seems to hug one of just two columns. Can you prove the rest of the page will follow the rule?

#plate[
  #sieve(1,48,6,marked:(2,3,5,7,11,13,17,19,23,29,31,37,41,43,47), w: 36pt, h: 21pt)
][The second, fourth and sixth columns contain even numbers. The third column counts odd multiples of 3.]

Each row consists of the six numbers just after a multiple of 6. Call that multiple $6k$, starting with $k=0$. The entries are $6k+1$ through $6k+6$.

Everything in columns 2, 4 and 6 is divisible by 2. Everything in column 3 is divisible by 3. Above 3, a prime can lie only in the first or fifth column. The fifth entry is one less than the next multiple of 6.

#idea[Two possible forms][
  Every prime greater than 3 is either one more or one less than a multiple of 6. In symbols its form is $6k+1$ or $6k-1$ for a positive whole number $k$.
]

Try to reverse the rule. The number $25=6 times 4+1$ has the right form, but $25=5^2$. The two columns contain possible primes. They also contain composites built from larger primes.

== When do both neighbors work?

A pair of primes two apart is called a *twin prime pair*. Examples are 5 and 7, 11 and 13, and 17 and 19. Their middle numbers are 6, 12 and 18. What about the pair 3 and 5?

#worked[The center of a twin pair][
  Take a pair of primes $p,p+2$ with $p>3$. Both are odd, so the center $p+1$ is even. Among three consecutive numbers exactly one is divisible by 3. Neither endpoint can be, because both are primes above 3.

  The center is divisible by 2 and 3. Its prime list contains both, so it is divisible by 6. The pair 3 and 5 escapes the argument because the first endpoint itself is divisible by 3.
]

There is a second pattern you can prove this way. Among $p,p+2,p+4$, exactly one number is divisible by 3. To see it, start with any possible remainder on division by 3 and add 2 twice.

#plate[
  #table(columns: 3, align: center,
    [$p$ remainder], [$p+2$ remainder], [$p+4$ remainder],
    [0],[2],[1],
    [1],[0],[2],
    [2],[1],[0])
][The number 0 appears once in every row. The only possible prime divisible by 3 is 3 itself.]

Hence three primes in this pattern can start no later than 3. Starting at 2 gives 2, 4 and 6, which fails. Starting at 3 gives 3, 5 and 7, which works. Those are the only three primes spaced in steps of two.

== A column that never runs out

Now write rows of four. Every odd prime lies in the first or third column. Can we show that the third column, the one containing $3,7,11,15,19,dots$, contains infinitely many primes?

We need a fact about products. If two numbers are each one above a multiple of 4, their product is too.

$ (4a+1)(4b+1)=4(4a b+a+b)+1 $

Keep multiplying numbers of this kind and the product always leaves remainder 1. For instance, $5 times 13 = 65$, one above 64.

An odd number leaving remainder 3 must therefore have a prime factor leaving remainder 3. None of its factors is 2, and if all its prime factors left remainder 1, so would their product.

#worked[Escape a list of third-column primes][
  Start with any nonempty finite list of primes that leave remainder 3 on division by 4. Call their product $P$. Form $N=4P-1$.

  This number is odd and can be written $4(P-1)+3$. The product argument gives a prime divisor $q$ of $N$ that leaves remainder 3 on division by 4.

  A listed prime divides $4P$. It cannot also divide $4P-1$, since the difference is 1. Thus $q$ belongs in the third column but lies outside our list. No finite list fills that column.
]

Try the starting list 3 and 7. We get $4 times 21-1=83$. The new number is prime because 2, 3, 5 and 7 all fail the square-bound test. The proof also covers a composite new number by following one of its prime divisors.

#practice[
+ Use the six-column pattern to narrow the possible primes from 49 through 60. Which candidates are actually prime?
+ Give a composite of the form $6k-1$. Explain how your example differs from the claim about all primes above 3.
+ List the twin prime pairs with both members from 20 through 50. Check every possible center.
+ Multiply a number of the form $4a+1$ by one of the form $4b+3$. What remainder does the product leave on division by 4?
+ Why would trying $4P+1$ give trouble in a proof that there are infinitely many primes in the first column? Find a product of two third-column primes leaving remainder 1.
][
+ The candidates are 49, 53, 55 and 59. Remove $49=7^2$ and $55=5 times 11$. For 53 and 59 the primes through the square bound are 2, 3, 5 and 7. None divides either, so both are prime.
+ The number $35=6 times 6-1$ is $5 times 7$. Every prime above 3 must fit one of the two forms. Here a composite fits one too.
+ The possible centers are 24, 30, 36, 42 and 48. They give the pairs 23 and 25, 29 and 31, 35 and 37, 41 and 43, 47 and 49. The sieve confirms that only 29 with 31 and 41 with 43 work.
+ Expanding gives $16a b+12a+4b+3$. Every term except the final 3 is divisible by 4, so the remainder is 3.
+ A product leaving remainder 1 might have only third-column prime factors. For instance, $3 times 7 = 21 = 4 times 5+1$. A number of this form alone gives no guarantee of a first-column prime factor.
]

= The festival switchboard

A wall of 120 lamps is numbered 1 through 120. All begin off. The operator runs 120 rounds. On round $d$ the switchboard flips the state of every lamp whose number is a multiple of $d$. An off lamp turns on. An on lamp turns off.

Predict the state of lamp 12 at the end. Try to reason it out without drawing 120 rows. Then predict lamp 13 and lamp 16. What makes one of them different?

#let bulbs(n, stage: 1, columns: none, missed: ()) = grid(
  columns: if columns == none { n } else { columns }, gutter: 3pt,
  ..range(1, n + 1).map(k => {
    let flips = range(1, stage + 1).filter(d=>calc.rem(k,d)==0 and not missed.contains(d)).len()
    let bright = calc.rem(flips,2)==1
    circle(radius: 10pt, inset: 0pt,
      stroke: if bright { 1pt + accent } else { .6pt + muted },
      fill: if bright { accent } else { white },
      align(center + horizon, text(size: 10pt, fill: if bright { white } else { ink }, str(k))))
  }))
#plate[
  #grid(columns: 2, align: left + horizon, row-gutter: 6pt, column-gutter: 9pt,
    [Round 1], bulbs(12),
    [Round 2], bulbs(12, stage: 2),
    [Round 3], bulbs(12, stage: 3),
    [Round 4], bulbs(12, stage: 4),
    [Round 12], bulbs(12, stage: 12))
][Follow the first twelve lamps. A filled circle is on. An empty circle is off. Later rounds cannot reach these lamps.]

== Read down a single column

Lamp 12 changes on rounds 1, 2, 3, 4, 6 and 12. These are exactly its divisors. Six flips take it back to off. Lamp 13 changes only twice, on rounds 1 and 13, so it also ends off. Lamp 16 changes on rounds 1, 2, 4, 8 and 16. Its fifth flip leaves it on.

Each lamp changes once for every positive divisor of its number. A lamp ends on exactly when its divisor count is odd. We know how to recognize those numbers without listing their divisors.

#worked[The intended display][
  Positive squares have odd divisor counts. The first ten positive squares are

  $ 1,4,9,16,25,36,49,64,81,100. $

  The next one, $11^2=121$, is outside the wall. So exactly these ten lamps should be lit. The first picture already checks the pattern through 12.
]

== A second show, using only prime rounds

Reset every lamp to off. The operator runs round 2, round 3, round 5 and so on, through all the prime rounds up to 120. Which lamps turn on this time?

A lamp flips once for each *different* prime divisor. For example, lamp 72 has prime list $2^3 times 3^2$. Round 2 flips the lamp once, however many copies of 2 appear. Round 3 flips it once more. It ends off.

#plate[
  #table(columns: 4, align: center,
    [Lamp], [Prime list], [Rounds that flip it], [End],
    [1], [Empty], [None], [Off],
    [8], [$2^3$], [2], [On],
    [18], [$2 times 3^2$], [2, 3], [Off],
    [30], [$2 times 3 times 5$], [2, 3, 5], [On])
][Count the distinct primes to predict the second show. There is no round 1 this time.]

A prime number on the wall always lights in this second show. So does every positive power of a single prime. A number with three different prime factors also lights up. Four different primes would need a number at least #box[$2 times 3 times 5 times 7=210$], so these cases settle the wall.

== A fault in the first show

Return to the original plan with every round from 1 through 120. Suppose a single round fails to run. How could we tell which one by looking at the final display?

#worked[One missing round][
  Suppose round 8 fails. Exactly the multiples of 8 miss one flip, so exactly those lamps disagree with the intended display.

  Lamp 8 should have been off. It now ends on. Lamp 16 should have been on. It now ends off. Both changes are useful evidence.

  The smallest lamp that changes is 8 itself. More generally, when just round $d$ is missing, the first disagreement occurs at lamp $d$.
]

Now suppose two different rounds fail. A lamp touched by both missed rounds loses two flips. That lamp still agrees with the intended display. It might hide both failures.

#plate[
  #table(columns: 4, align: center,
    [Lamp], [Round 4], [Round 6], [If both fail],
    [4], [Flip], [Skip], [Changed],
    [6], [Skip], [Flip], [Changed],
    [12], [Flip], [Flip], [Unchanged],
    [14], [Skip], [Skip], [Unchanged])
][Two missed flips cancel. For rounds 4 and 6 the overlap repeats at every multiple of 12.]

Even with two missing rounds, the first disagreement gives the smaller one. The larger round cannot reach that lamp. Put the smaller round back by flipping all its multiples on the final display. The first disagreement left identifies the other round.

Why can the repair wait until the end? Each lamp cares only about how many times it has been flipped. The order cannot affect the parity of that count.

== What if the second error is invisible?

Try missing rounds 3 and 9. The smallest wrong lamp is 3. The next wrong lamp is 6. Guessing rounds 3 and 6 from just those two lamps would give the wrong repair. Check the multiples of 3 through 18.

#plate[
  #table(columns: 7, align: center,
    [Lamp], [3], [6], [9], [12], [15], [18],
    [Missed flips], [1], [1], [2], [1], [1], [2],
    [After repair of 3], [0], [0], [1], [0], [0], [1])
][Before the repair, lamps 9 and 18 look correct. Restoring round 3 makes those two errors visible.]

When you keep a written list of disagreements, a repair removes every listed multiple of the restored round. It also adds every previously unlisted multiple of that round. Checking only what disappears would miss the new evidence.

== Your investigation

The operator knows that exactly two different rounds failed. On the first thirty lamps, the only disagreements with the intended display occur at

$ 6,10,12,18,20,24. $

#plate[
  #bulbs(30, stage: 120, columns: 10, missed: (6,10))
][This is the actual display. Compare it to the square numbers. A disagreement may be an unexpected light or an unexpected dark spot.]

The operator wants the two missing rounds, a prediction for the far end of the wall and the total number of lights now on. Explain your reasoning so someone checking the display can test it against individual lamps.

#practice[
+ First check the normal shows. For lamps 36, 64, 90 and 105, give the final state in the original show and in the prime-only show.
+ Identify the two missing rounds in the investigation. Show how your repair changes the disagreement list through lamp 30.
+ Name the first positive lamp touched by both missing rounds. Explain why it is absent from the list even though both rounds failed.
+ Predict the faulty display at lamps 96, 100, 110 and 120. For each, start with its intended state and count its missed flips.
+ How many lamps on the whole wall disagree with the intended display? Count the two sets of multiples and handle their overlap carefully.
+ How many lamps are now on? Explain why adding the number of disagreements to ten would give the wrong result.
][
+ In the first show 36 and 64 are squares and light up. The other two are off. In the prime-only show, $36=2^2 times 3^2$ has two distinct primes and is off. The number $64=2^6$ has one and is on. Both $90=2 times 3^2 times 5$ and $105=3 times 5 times 7$ have three and are on.
+ The first disagreement gives round 6. Repairing it changes the status of 6, 12, 18, 24 and 30 in the list. The first four disappear and 30 joins. The new list is 10, 20, 30. Thus the other missed round is 10.
+ The LCM of $6=2 times 3$ and $10=2 times 5$ is $2 times 3 times 5=30$. Lamp 30 misses two flips. Its intended and actual states therefore agree.
+ Lamp 96 is a nonsquare divisible by 6 alone of these two, so it changes from off to on. Lamp 100 is a square divisible by 10 alone and goes from on to off. Lamp 110 is a nonsquare divisible by 10 alone and goes from off to on. Lamp 120 is a nonsquare divisible by both, so it stays off.
+ There are 20 multiples of 6 and 12 multiples of 10. Their overlap consists of 30, 60, 90 and 120. Each was counted twice and should contribute zero. The number of disagreements is $20+12-2 times 4=24$.
+ Among the ten squares only 36 and 100 miss exactly one flip. Those two go dark. The other 22 disagreements are nonsquares turning on. The final count is $10-2+22=30$. Adding all 24 to ten would treat the two lamps going dark as if each lit up.
]
