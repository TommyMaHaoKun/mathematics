#import "../press.typ": *
#show: course.with("polynomials", 14, 17, [How much can a few coefficients, roots or measured points tell us about an entire curve?])
#start[You can expand products, solve linear equations, plot functions, and calculate with fractions, integer powers and square roots.][You will factor and divide polynomials, count their roots, reconstruct them from data and design a smooth motion for a stage lift.]

= The box hidden in a sheet

Start with a sheet of card 16 centimeters wide and 10 centimeters high. Cut an identical square from each corner. Fold up the four edges to make an open box. Would a two-centimeter cut or a three-centimeter cut hold more?

#plate[
  #image("../art/polynomials-net.svg", alt: "Corner squares of side x leave a rectangular base of width 16 − 2x and depth 10 − 2x, with a flap on each side.", width: 76%)
][Remove the four shaded corner squares and fold along the dashed lines. Each flap has width $x$ centimeters.]

A two-centimeter cut leaves a base 12 by 6 and a height of 2, so the volume is 144 cubic centimeters. With three-centimeter cuts the dimensions are 10, 4 and 3. Their product is 120. A taller box can hold less because its base shrinks.

Let $x$ denote the cut length in centimeters. We can record the volume of every such box at once.
$ V(x)=x(16-2x)(10-2x). $
The height must be positive, and cutting away five centimeters from each end of the shorter side would leave no base. The physical domain is $0<x<5$.

== Read the dimensions or read the powers

Multiplying the two base dimensions gives
$ (16-2x)(10-2x)=160-52x+4x^2. $
The middle coefficient comes from $-32x-20x$. Multiply each term by the height and write the powers from largest to smallest.
$ V(x)=4x^3-52x^2+160x $
The factored form shows the three dimensions. The expanded form lists the contributions of the different powers. Each has advantages.

#idea[Polynomial in one variable][
  A polynomial is a finite sum of terms $a_k x^k$, where $k$ is a nonnegative integer and $a_k$ is a coefficient independent of $x$. We begin with real coefficients. The term for $k=0$ is the constant $a_0$. A missing power has coefficient zero.
]

Examples include $7$, $sqrt(2)x^4-3x$ and $1/2 x^2+1$. A square root inside a *coefficient* is just a number. By contrast, $sqrt(x)$ uses an exponent of $1/2$ on the variable. The expression $1/x$ uses exponent $-1$. Neither is a polynomial in $x$.

== The degree can change after simplification

The *degree* of a nonzero polynomial is the largest exponent whose coefficient remains nonzero after combining like terms. The term carrying it is the *leading term*. For $V$ the leading term is $4x^3$, its leading coefficient is 4, and its degree is three. A degree-three polynomial is called a cubic.

A nonzero constant has degree zero. The zero polynomial has every coefficient zero and no leading term. We leave its degree undefined. This convention keeps it distinct from a nonzero constant.

#worked[Read a coefficient list with gaps][
  From highest power to constant, $p(x)=2x^4-3x+7$ has list $(2,0,0,-3,7)$. At $x=-2$ we get
  $ p(-2)=2(-2)^4-3(-2)+7=32+6+7=45. $
  The parentheses matter. The fourth power of the input is positive, and subtracting three times a negative input adds six.
]

The polynomial formula for the box has values on the whole real line. Its value at six is $6 dot 4 dot (-2)=-48$. The calculation is valid, but a negative side length has no place in the box model. Keep the mathematical rule and the allowed measurements in view together.

#block(breakable: false)[
== Three revealing inputs

Some inputs let us read useful information without computing any large powers. In an expanded polynomial, $p(0)$ gives the constant term and $p(1)$ gives the sum of the coefficients. The value $p(-1)$ keeps the signs on even powers and reverses them on odd powers.

#plate[
  #table(columns: 4,
    [$x$], [$2x^4$], [$-3x$], [$2x^4-3x+7$],
    [0], [0], [0], [7],
    [1], [2], [$-3$], [6],
    [$-1$], [2], [3], [12],
  )
][Add the last two values in the final column. The contributions from the odd power cancel.]

Let $E$ be the sum of coefficients on even powers, including the constant, and $O$ the sum on odd powers. We have $E+O=p(1)$ and $E-O=p(-1)$. Adding gives $2E=p(1)+p(-1)$. For the table, $E=9$ and $O=-3$. These quick checks can reveal a missed sign in an expansion.
]

#practice[
+ Calculate the volume for a one-centimeter cut in two forms. Compare it with the opening volumes.
+ Give the degree, leading coefficient and constant term of $3-7x^4+2x^2$. List all five coefficients in descending order of power.
+ Decide which expressions are polynomials in $x$. Consider $x^2/5$, $5/x^2$, $sqrt(5)x$, $(x+1)^3$ and $x+sqrt(x)$. Explain each exclusion.
+ Simplify $(x^3+2x^2)-(x^3-x)+7$ before stating its degree. What caused the degree to drop?
+ A second sheet measures $a$ by $b$ centimeters with $a>=b>0$. Give the volume polynomial in $x$ for the same cuts, first factored and then expanded. State its physical domain.
+ A polynomial has $p(1)=11$ and $p(-1)=3$. Find the sums on even and odd powers. Give two different polynomials that match both clues.
][
+ The dimensions give $1 dot 14 dot 8=112$ cubic centimeters. The expanded expression gives $4-52+160=112$. This is less than both 144 and 120.
+ In descending order the list is $(-7,0,2,0,3)$. The highest nonzero power is four, its coefficient is $-7$, and the constant is three.
+ The first, third and fourth are polynomials. Dividing $x^2$ by five gives a real coefficient. The cube expands into nonnegative integer powers. The second uses $x^(-2)$ and the last uses $x^(1/2)$.
+ Distribute the subtraction to get $x^3+2x^2-x^3+x+7=2x^2+x+7$. The cubic coefficients cancel, leaving degree two.
+ The volume is $x(a-2x)(b-2x)=4x^3-2(a+b)x^2+a b x$. Each dimension must be positive. Since $b$ is the shorter side, $0<x<b/2$ is exactly the required condition.
+ Adding the two equations gives $2E=14$, hence $E=7$. Subtracting gives $2O=8$, hence $O=4$. Both $7+4x$ and $7x^2+4x^3$ have those sums and therefore those values.
]

= How coefficients combine

A row of coefficients records which powers are present. When adding rows, align equal powers. When multiplying rows, the exponents tell us where each product belongs. Try predicting the coefficient of $x^2$ in $(2x^2-3x+1)(x+4)$ before expanding everything.

== Add in matching columns

Let $p=2x^2-3x+1$ and $q=x^3+4x-2$. We write $p$ for a polynomial and $p(x)$ for its value at $x$. In a calculation with powers, both notations will appear.

#plate[
  #table(columns: 5,
    [Rule], [$x^3$], [$x^2$], [$x$], [Constant],
    [$p$], [0], [2], [$-3$], [1],
    [$q$], [1], [0], [4], [$-2$],
    [$p-q$], [$-1$], [2], [$-7$], [3],
  )
][The final column uses $1-(-2)=3$. Subtracting a polynomial changes every sign in that row.]

If two nonzero polynomials have different degrees, their sum keeps the larger degree. The smaller polynomial has no term that could cancel the leading one. If the degrees match, cancellation can lower the degree or even give zero.

== Products collect along diagonals

#plate[
  #image("../art/polynomials-array.svg", alt: "The rows for x and 4 contain the products 2x³, −3x², x and 8x², −12x, 4. Corresponding diagonals have equal powers.", width: 92%)
][Multiply each row label by each column label. Cells on the same rising diagonal contribute to the same power.]

The terms of degree two come from $(-3x)x$ and $(2x^2)4$. Together they give $5x^2$. Reading the other diagonals gives
$ (2x^2-3x+1)(x+4)=2x^3+5x^2-11x+4. $
A quick test at $x=1$ gives zero on both sides. This catches some mistakes, but agreement at a single point does not justify every coefficient. The full grid accounts for every product.

#worked[Find just one coefficient][
  In $(3+2x-x^3)(1-4x+5x^2)$, the $x^3$ terms can arise only from powers whose exponents add to three. The possible pairs are $(0,3)$, $(1,2)$, $(2,1)$ and $(3,0)$. The first and third involve missing powers, leaving
  $ 2 dot 5+(-1) dot 1=9. $
  Thus the cubic term is $9x^3$, even though the whole product has higher degree.
]

== Why degrees add under multiplication

Let $p$ and $q$ be nonzero, with leading terms $a_m x^m$ and $b_n x^n$. Every product has exponent at most $m+n$. To reach that exponent we must take the highest power from both factors. Choosing a smaller power in either factor would require an unavailable larger power in the other.

#idea[Degree of a product][
  The coefficient of $x^(m+n)$ is exactly $a_m b_n$. It is nonzero because two nonzero real numbers have nonzero product. Hence $deg(p q)=m+n$. In particular, the product of two nonzero real polynomials cannot be the zero polynomial.
]

For the general coefficient of $x^k$, take $a_0 b_k+a_1 b_(k-1)$ and continue through $a_k b_0$, using zero for any missing coefficient. This same calculation counts choices. If one booth offers one way to buy zero objects and two ways to buy one, encode its counts by $1+2x$. If another offers $1+3x$, buying one item from each gives $2 dot 3=6$ ways to buy two items. That is the coefficient of $x^2$ in the product.

#block(breakable: false)[
== A coefficient counts a total

#worked[A pair of numbered spinners][
  Each of two spinners has three possible results, 1, 2 and 3. To count ordered pairs by their sum, give each spinner the polynomial $x+x^2+x^3$. Its square is
  $ x^2+2x^3+3x^4+2x^5+x^6. $
  The coefficient three on $x^4$ counts $(1,3)$, $(2,2)$ and $(3,1)$. Each ordered pair appears once in the product. Evaluating at one gives nine, the total number of ordered pairs.
]

Here $x$ serves as a way to record a count. The exponent tracks a total, and the coefficient counts how many choices give that total. An absent term records an impossible total. A constant term would represent a total of zero.
]

#practice[
+ For $p$ and $q$ in the first table, find $p+q$ and $2p-q$. Test the constant terms using $x=0$.
+ Multiply $(x^2+2)(x^2-x+3)$ using a grid or a list. Explain the coefficient of $x^2$.
+ Without expanding the entire product, find the coefficient of $x^4$ in $(2-x+3x^2)(5+x^2-2x^3)$.
+ Can two degree-five polynomials have sum of degree two? Can their product have degree nine? Give reasons.
+ Two booths have choice counts $1+3x+2x^2$ and $1+4x$. How many ways can a customer buy exactly two items across the booths? Explain each contribution.
+ Let $p$ have degree three and leading coefficient $-2$. Find the degree and leading coefficient of $5p^2+p$. Explain why the last term cannot affect them.
+ A third spinner has outcomes 0 and 2. How many ordered triples from all three spinners have sum five? Use the polynomial for the first pair.
][
+ Addition gives $x^3+2x^2+x-1$. Doubling the first row before subtracting gives $-x^3+4x^2-10x+4$. At zero the checks are $1+(-2)=-1$ and $2 dot 1-(-2)=4$.
+ Multiplication gives $x^4-x^3+5x^2-2x+6$. The quadratic terms come from $3x^2$ and $2x^2$. The first factor has no linear term.
+ The useful exponent pairs are $(1,3)$ and $(2,2)$. Their products give $(-1)(-2)+3 dot 1=5$.
+ The sum of $x^5+x^2$ and $-x^5$ is $x^2$. The leading terms cancel in this sum. Any two degree-five polynomials have product of degree ten because their leading coefficients multiply to a nonzero number.
+ Buy two items at the first booth and none at the second in two ways. Buying one at each gives $3 dot 4=12$ ways. The second booth offers no two-item choice. The total is 14.
+ Squaring gives degree six and leading coefficient four. Multiplication by five gives leading coefficient 20. Adding a cubic cannot cancel a sixth-degree term, so both results stand.
+ Multiply the displayed square by $1+x^2$. The coefficient of $x^5$ receives two from the pair sum five with last outcome zero and two from the pair sum three with last outcome two. There are four triples.
]

= Count the choices in a power

Write $(u+v)^4$ as four identical factors. To make $u^2v^2$ when distributing, choose $v$ from exactly two factors and $u$ from the other two. Give the factors labels 1 through 4. Which pairs of labels could supply the two copies of $v$?

The pairs are $12,13,14,23,24,34$, where $13$ means positions 1 and 3. There are six choices, so the coefficient is six. The full expansion is
$ (u+v)^4=u^4+4u^3 v+6u^2 v^2+4u v^3+v^4. $

#plate[
  #image("../art/polynomials-pascal.svg", alt: "Pascal’s triangle from row zero to row five. The middle pair of threes in row three feeds the six in row four. Row five reads 1, 5, 10, 10, 5, 1.", width: 86%)
][Rows give coefficients in descending powers of $u$. The two entries marked 3 add to the central 6 in the next row.]

== Build Pascal's triangle

Each new row comes from multiplying the preceding power by $u+v$. To make the term with $k$ copies of $v$, choose either $u$ after an old term with $k$ copies, or $v$ after one with $k-1$ copies. The two choices are disjoint. They explain why the entries immediately above a position are added. At either edge there is a single choice.

The number of ways to choose $k$ positions among $n$ is written $binom(n,k)$. To calculate it, first order the chosen positions. There are $n$ choices for the first, $n-1$ for the next and so on for $k$ selections. Each unordered selection occurs in $k!$ orders. Here $k! = k(k-1) dots 2 dot 1$ is a factorial, with $0! = 1$ by convention.

#idea[Binomial theorem][
  For a nonnegative integer $n$ and $0<=k<=n$,
  $ binom(n,k)=(n!)/(k!(n-k)!). $
  In expanding the product of $n$ copies of $u+v$, every choice contributes once. Grouping by the number of chosen $v$ terms gives
  $ (u+v)^n=sum_(k=0)^n binom(n,k) u^(n-k) v^k. $
  The summation sign asks you to add one term for each integer $k$ from zero through $n$.
]

#worked[Track the sign and the scale][
  Find the coefficient of $x^3$ in $(2x-1)^5$. We need three factors contributing $2x$ and two contributing $-1$. There are $binom(5,3)=10$ choices for the three positions. Each contributes $2^3(-1)^2=8$ to the coefficient. Thus the answer is 80. The coefficient of $x^2$ has the opposite sign because it uses three negative factors.
]

== Use values to check a whole row

Setting $u=v=1$ shows that the sum of the entries in row $n$ is $2^n$. The count also follows because each of $n$ positions can be chosen or left out. Setting $u=1$ and $v=-1$ shows that the alternating sum is zero for positive $n$. Consequently the coefficients in even positions, beginning with position zero, add up to the same total as those in odd positions.

#worked[Why the triangle is symmetric][
  Choosing $k$ positions determines the $n-k$ positions left out, and choosing those left out recovers the original choice. This pairing gives $binom(n,k)=binom(n,n-k)$. It also explains why the powers of $u$ and $v$ can trade roles without changing the expansion.
]

#block(breakable: false)[
== Estimate a power and bound the error

A projector enlarges a length by two percent on each of four passes. The final scale factor is $(1+0.02)^4$. Use row four to separate the terms that matter most.
$ (1+h)^4=1+4h+6h^2+4h^3+h^4 $
With $h=0.02$, the first three terms give $1+0.08+0.0024=1.0824$. The remaining two are positive and have sum $h^3(4+h)$. Since $0<h<1$ this is less than $5h^3=0.00004$. We have proved the final factor lies between 1.0824 and 1.08244 without adding every decimal place.

The same reasoning explains why keeping just $1+4h$ can work when $h$ is tiny. It drops terms containing at least two small factors. For a large $h$, always check their size before discarding them.
]

#practice[
+ Build row six using the displayed triangle. Check its sum by another method.
+ Expand $(x-2)^4$ in descending powers. Check at $x=0$ and $x=2$.
+ Find the coefficient of $x^5$ in $(3x+2)^7$. Explain the choice of positions.
+ Find the coefficient of $x^6$ in $(1-2x^2)^5$. Why is every odd power missing?
+ In $(1+x)^8$, what is the sum of the coefficients of the even powers? Avoid expanding.
+ Explain why the coefficient of $x^3$ in $(1+x)^5(1+x)^4$ equals both $binom(9,3)$ and a sum of four products of smaller binomial coefficients. Evaluate both descriptions.
][
+ The new row is $1,6,15,20,15,6,1$. Adjacent sums from row five give the interior entries. Their total including the two edges is $64=2^6$.
+ Using row four gives $x^4-8x^3+24x^2-32x+16$. At zero the value is 16. At two it is $16-64+96-64+16=0$, as the original predicts.
+ Five of seven positions must supply $3x$. The other two supply 2. Thus $binom(7,5)3^5 2^2=21 dot 243 dot 4=20412$.
+ Choose three factors supplying $-2x^2$. The coefficient is $binom(5,3)(-2)^3=-80$. Every exponent is twice the number of selected factors, so all are even.
+ The sum of all coefficients is $2^8=256$. The alternating sum is zero, so the even and odd powers each account for 128.
+ Combining powers gives $(1+x)^9$, hence $binom(9,3)=84$. Or take zero, one, two or three copies of $x$ from the first power. The four contributions are $1 dot 4$, $5 dot 6$, $10 dot 4$ and $10 dot 1$. Their sum is 84.
]

= Find the factors

A rectangle is divided into four pieces. Three labels are easy to remember, but someone adds the two long strips together and records just $2x^2+11x+12$. How can we recover possible side lengths from this shorter label?

#plate[
  #image("../art/polynomials-group.svg", alt: "The rectangle has column widths 2x and 3, row heights x and 4, and areas 2x², 3x, 8x and 12.", width: 75%)
][The two strips contribute $3x$ and $8x$. Their positions show how the dimensions fit together. Use the labels for lengths, since the drawing is schematic.]

We want a product $(a x+b)(c x+d)$. Multiplication shows that the outside terms come from $a c$ and $b d$. The middle term is $(a d+b c)x$. The two numbers that split the middle coefficient have product $(a d)(b c)=(a c)(b d)$. That observation gives us a search strategy.

#worked[Split the middle term][
  For $2x^2+11x+12$ look for two integers with sum 11 and product $2 dot 12=24$. Three and eight fit.
  $ 2x^2+11x+12 &= 2x^2+3x+8x+12 \
                  &= x(2x+3)+4(2x+3) \
                  &= (x+4)(2x+3) $
  The last step treats $2x+3$ as a single shared factor. Multiplication checks every coefficient.
]

#block(breakable: false)[
== Look for a common factor first

Before trying to split a middle term, check whether all terms share a number or a power of the variable. In $6x^4-18x^3+12x^2$ every term contains $6x^2$. Dividing each term by that common factor in the written expansion gives
$ 6x^2(x^2-3x+2)=6x^2(x-1)(x-2). $
If this expression is set equal to zero, the factor $x^2$ contributes the root zero. A *root* or *zero* of a polynomial $p$ is a number $r$ with $p(r)=0$.
]

== Patterns that explain a shortcut

The products $(u-v)(u+v)$ and $(u-v)(u^2+u v+v^2)$ each have canceling interior terms. Distributing gives
$ u^2-v^2 &= (u-v)(u+v), \
  u^3-v^3 &= (u-v)(u^2+u v+v^2). $
For a sum of cubes replace $v$ by $-v$ in the second equality.
$ u^3+v^3=(u+v)(u^2-u v+v^2) $
There is no matching real linear factorization for $x^2+1$. A product of real linear factors would have a real zero, whereas $x^2+1>=1$ for every real $x$.

#worked[Make the missing square][
  Factor $x^4+4$. Treating this as the sum of two squares offers little help. Instead notice that adding $4x^2$ would complete $(x^2+2)^2$. Add and subtract that term.
  $ x^4+4 &= (x^2+2)^2-(2x)^2 \
          &= (x^2-2x+2)(x^2+2x+2) $
  Each factor is a square plus one, $(x-1)^2+1$ or $(x+1)^2+1$. The product has no real roots, yet it has two real quadratic factors.
]

#block(breakable: false)[
== State which coefficients are allowed

A *nontrivial factorization* of a nonconstant polynomial writes it as a product of two polynomials of positive degree. A nonconstant polynomial is *irreducible* over a chosen number system if no such factorization with coefficients there is possible.

For example, $x^2-2$ factors over the reals as $(x-sqrt(2))(x+sqrt(2))$. Over the rationals it is irreducible. A nontrivial factorization of a quadratic over the rationals would use two rational linear factors and supply a rational root. To check that no rational square equals two, suppose $(m/n)^2=2$ with the fraction in lowest terms. Then $m^2=2n^2$, forcing $m$ even. Writing $m=2k$ gives $n^2=2k^2$, forcing $n$ even too. This contradicts lowest terms.
]

#worked[Factor a sixth power in two stages][
  Consider $x^6-1$. First treat it as a difference of squares in $x^3$. One factor is a difference of cubes and the other is a sum of cubes.
  $ x^6-1 &= (x^3-1)(x^3+1) \
          &= (x-1)(x^2+x+1)(x+1)(x^2-x+1) $
  Both quadratics are positive on the real line. Completing either square leaves an extra $3/4$. This is a complete real factorization.
]

#practice[
+ Factor $8x^3-18x$ as far as possible over the rationals. Explain both steps.
+ Factor $6x^2+x-2$ by splitting the middle coefficient. Explain how you selected the split.
+ Factor $27x^3+8$ and verify by expanding the two factors.
+ A student writes $x^4-16=(x^2-4)(x^2+4)$. Complete the factorization over the reals and explain why it stops there.
+ Find every real root of $x^4-5x^2+4$ by regarding it as a quadratic in $x^2$.
+ Does the absence of real roots guarantee irreducibility over the reals? Answer for a quadratic, then give a counterexample in higher degree.
][
+ The common factor is $2x$, giving $2x(4x^2-9)$. A difference of squares gives $2x(2x-3)(2x+3)$.
+ The product must be $6(-2)=-12$ and the sum one. Use 4 and $-3$. Then $6x^2+4x-3x-2=2x(3x+2)-(3x+2)=(2x-1)(3x+2)$.
+ Use $u=3x$ and $v=2$ to obtain $(3x+2)(9x^2-6x+4)$. Expanding gives $27x^3-18x^2+12x+18x^2-12x+8$. The middle terms cancel.
+ The first factor splits again to give $(x-2)(x+2)(x^2+4)$. The last quadratic is positive for every real input and therefore has no real linear factor.
+ Set $u=x^2$. Then $(u-1)(u-4)=0$, so $x^2=1$ or $x^2=4$. The four roots are $-2,-1,1,2$.
+ A reducible quadratic would have a linear factor and hence a real root. In degree four, $(x^2+1)(x^2+4)$ has no real zero but already exhibits a nontrivial factorization.
]

= A quadratic from its roots

Suppose an upward-opening parabola crosses the horizontal axis at 1 and 5. Must its lowest point have height $-4$? Try multiplying the whole curve's heights by two. The intercepts stay fixed. What changes, and what can the intercepts still tell us?

#plate[
  #image("../art/polynomials-roots.svg", alt: "An upward parabola meets the horizontal axis at 1 and 5. Its vertex at (3, −4) lies on the dashed symmetry line x = 3.", width: 88%)
][The curve shown is $y=(x-1)(x-5)$. The turning point lies directly below the midpoint of the two intercepts.]

A polynomial is *monic* if its leading coefficient is one. For a monic quadratic, these roots suggest
$ (x-1)(x-5)=x^2-6x+5. $
The sum of the roots is six and their product is five. Both numbers have appeared in the expansion.

== Read two symmetric quantities

If a quadratic factors as $a(x-r)(x-s)$ with $a!=0$, multiply to get
$ a x^2-a(r+s)x+a r s. $
Comparing with $a x^2+b x+c$ gives the quadratic case of Vieta's formulas.

#block(breakable: false)[
#idea[Sum and product of roots][
  For a quadratic with roots $r,s$ counted with repetition,
  $ r+s=-b/a, quad r s=c/a. $
  The leading coefficient matters. Divide by it before reading the sum and product from a nonmonic polynomial.
]
]

#worked[Calculate without finding either root][
  For $3x^2-7x+1=0$ the sum of the roots is $7/3$ and their product is $1/3$. To find the sum of their squares, expand $(r+s)^2$ and remove the cross term.
  $ r^2+s^2=(r+s)^2-2r s=49/9-2/3=43/9. $
  Neither individual root is needed.
]

== Locate the roots by completing a square

How do we know when such a factorization exists over the reals? Divide the quadratic by $a$ and complete the square.
$ x^2+b/a x+c/a
  = (x+b/(2a))^2-(b^2-4a c)/(4a^2) $
Write $D=b^2-4a c$ for the *discriminant*. A root must satisfy $(2a x+b)^2=D$. If $D<0$ there are no real roots. At $D=0$ the two factors coincide, giving a repeated root. If $D>0$ we get two different real roots
$ x=(-b plus.minus sqrt(D))/(2a). $

For $D>=0$ the completed square is a difference of squares, so it also supplies the factorization used to derive the sum and product. The midpoint of the two roots is $-b/(2a)$, exactly the axis of symmetry in the completed form.

#worked[Recover a scale factor][
  Find the quadratic with roots 1 and 5 that passes through $(0,15)$. Write $p(x)=a(x-1)(x-5)$. At zero $p(0)=5a$, so $a=3$. The lowest height is now $p(3)=3 dot 2 dot (-2)=-12$. The symmetry line remains $x=3$.
]

#block(breakable: false)[
== Build a new equation from an old one

If $r$ and $s$ are nonzero and their sum and product are known, their reciprocals have sum $(r+s)/(r s)$ and product $1/(r s)$. These determine a new monic quadratic. A second route starts from $a x^2+b x+c=0$. Put $x=1/y$ and multiply by $y^2$ to get
$ c y^2+b y+a=0. $
When $a c!=0$ both steps are reversible for the roots. Reversing the coefficients sends the roots to their reciprocals.
]

#practice[
+ Find the sum and product of the roots of $2x^2+5x-3$. Factor it to check your answers.
+ Construct a monic quadratic whose roots are $-4$ and 3. Give another quadratic with the same roots and vertical intercept 24.
+ For the roots $r,s$ of $x^2-6x+2$, find $r^2+s^2$ and $(r-s)^2$ without finding $r$ or $s$.
+ Determine the real values of $k$ for which $x^2+k x+9$ has a repeated root. Find the root in each case.
+ Find a polynomial with integer coefficients whose roots are the reciprocals of the roots of $2x^2-7x+3$. Verify with the original factorization.
+ If $p(x)$ has roots $r,s$, explain why $p(x-4)$ has roots $r+4,s+4$. Apply this to $p(x)=x^2-3x+1$ and check the new root sum.
][
+ The sum is $-5/2$ and the product is $-3/2$. Factoring gives $(2x-1)(x+3)$ with roots $1/2$ and $-3$, which agree with both.
+ The monic polynomial is $(x+4)(x-3)=x^2+x-12$. To change the constant $-12$ to 24 multiply by $-2$, giving $-2x^2-2x+24$.
+ The sum is six and the product two. Thus $r^2+s^2=36-4=32$. Subtract another $2r s$ to get $(r-s)^2=28$.
+ Require $D=k^2-36=0$, so $k=6$ or $k=-6$. The repeated root $-k/2$ is $-3$ or 3, respectively.
+ Reverse coefficients to obtain $3x^2-7x+2$. The original is $(2x-1)(x-3)$ with roots $1/2$ and 3. The new polynomial is $(3x-1)(x-2)$ with roots $1/3$ and 2.
+ At $x=r+4$, the old input is $r$, so the output vanishes. The same holds for $s+4$. Expanding gives $(x-4)^2-3(x-4)+1=x^2-11x+29$. The new sum is 11, which is the original three increased by eight.
]

= Divide by canceling the highest power

The integer equation $43=5 dot 8+3$ separates a quotient from a remainder smaller than the divisor. Polynomials also admit division with remainder. The size that matters here is degree. Try dividing $p(x)=2x^3-3x^2-5x+9$ by $x-2$. Which term could produce the leading $2x^3$?

#worked[Long division as repeated subtraction][
  First take $2x^2$. Subtract its product with the divisor.
  $ p(x)-2x^2(x-2)=x^2-5x+9 $
  Next take $x$ to cancel $x^2$.
  $ (x^2-5x+9)-x(x-2)=-3x+9 $
  Finally take $-3$ and subtract $-3(x-2)$. This leaves 3. We have proved
  $ p(x)=(x-2)(2x^2+x-3)+3. $
  The quotient is $2x^2+x-3$. The remainder has degree zero, below that of the divisor, so we stop.
]

== Why the process always finishes

Let $d$ be any nonzero real polynomial. If the current dividend has leading term $a x^m$ and the divisor has leading term $b x^n$ with $m>=n$, subtract $(a/b)x^(m-n)d(x)$. The highest term cancels. The result either vanishes or has strictly lower degree. No endless sequence of decreasing nonnegative integer degrees is possible.

#idea[Division algorithm][
  There are unique polynomials $q$ and $r$ with
  $ p=d q+r, $
  where $r=0$ or $deg(r)<deg(d)$. If the dividend already has lower degree than the divisor, take $q=0$ and $r=p$.
]

To prove uniqueness, suppose $d q+r=d Q+R$ are two such decompositions. Subtract to get $d(q-Q)=R-r$. If $q-Q$ is nonzero, the left side has degree at least $deg(d)$. The right side either vanishes or has smaller degree. This is impossible. Hence $q=Q$, and the equality then forces $r=R$.

== A short record for a linear divisor

For $x-2$ the leading coefficient of the divisor is one. Each time we subtract a multiple of $x-2$, the leading term disappears and twice its coefficient is added to the next column. We can record just the coefficients. This is called *synthetic division*.

#plate[
  #image("../art/polynomials-synthetic.svg", alt: "Synthetic division at 2. Starting with 2, −3, −5, 9 and adding the successive products 4, 2, −6 gives 2, 1, −3 and a remainder of 3.", width: 92%)
][Bring down the first 2. Multiply by the number on the left and add to the next top entry. Repeat until the last column.]

The row reads $2,-3,-5,9$. Bring down two. Twice two is four, and $-3+4=1$. Twice one is two, so $-5+2=-3$. Twice negative three gives $-6$, and $9-6=3$. The first three results give the quotient, and the last gives the remainder.

#worked[Keep a place for every power][
  Divide $x^3-4x+1$ by $x+2$. Use $-2$ because the divisor is $x-(-2)$. Start with $(1,0,-4,1)$, including the zero for $x^2$. The bottom row is
  $ 1, quad 0-2=-2, quad -4+4=0, quad 1+0=1. $
  Hence the quotient is $x^2-2x$ and the remainder is one. Multiplication gives $(x+2)(x^2-2x)+1=x^3-4x+1$.
]

#block(breakable: false)[
== The same arithmetic evaluates the polynomial

Horner's method groups the original expression as
$ p(x)=((2x-3)x-5)x+9. $
Starting from 2, each pair of actions multiplies by $x$ and adds the next coefficient. At $x=2$ the successive values are $2,1,-3,3$, precisely the synthetic division row. We will use the connection between evaluation and division to recognize factors in the next lesson.

The nested form uses just three multiplications and three additions at any input. It never builds $x^2$ or $x^3$ separately. A degree-$n$ polynomial can always be evaluated by $n$ such pairs of operations, including steps where a coefficient is zero.
]

#practice[
+ Divide $x^2+5x+7$ by $x+2$. Check by multiplying back and adding the remainder.
+ Divide $3x^3-2x+4$ by $x-1$ using synthetic division. Show the zero entry required.
+ Find quotient and remainder when $x^4+2x+1$ is divided by $x^2+1$. Explain why the answer can have a linear remainder.
+ Use Horner's method to evaluate $2x^4-x^3+5x-7$ at $x=-2$. Record the intermediate values.
+ A student divides by $x^2+1$ and writes $x^3+1=(x^2+1)x+(1-x)$. Is this a valid completed division? What if the proposed quotient is zero and the proposed remainder is $x^3+1$?
+ For division by $2x-4$, use the result of the opening example to find the quotient and remainder. Why does doubling the divisor change only the quotient?
][
+ Subtract $x(x+2)$ to leave $3x+7$, then subtract $3(x+2)$ to leave one. Indeed $(x+2)(x+3)+1=x^2+5x+7$.
+ The top row is $(3,0,-2,4)$. Multiplying by one and adding gives $(3,3,1,5)$. The quotient is $3x^2+3x+1$ and the remainder five.
+ Subtract $x^2(x^2+1)$ to get $-x^2+2x+1$. Subtract $-(x^2+1)$ to obtain $2x+2$. The quotient is $x^2-1$. A linear remainder has degree one, below the divisor's degree two.
+ The coefficients are $2,-1,0,5,-7$. At $-2$ the intermediate values are $2,-5,10,-15,23$. For example, the zero coefficient gives $(-2)(-5)+0=10$. The final value is 23.
+ The first expression expands correctly and $1-x$ has degree below two, so the division is complete. The proposed zero quotient would leave a degree-three remainder, which still permits cancellation by the divisor.
+ Since $2x-4=2(x-2)$, halve the quotient to get $x^2+x/2-3/2$. The product with the new divisor equals the old product, so the same remainder three works and has the required degree.
]

= Turn a zero into a factor

At $x=1$, the expression $p(x)=x^3-2x^2-5x+6$ becomes $1-2-5+6=0$. That single calculation tells us that a whole linear expression divides the cubic exactly. How can one value contain information about all the coefficients?

#plate[
  #image("../art/polynomials-peel.svg", alt: "A cubic crosses the horizontal axis near −2, 1 and 3 and the vertical axis at 6.", width: 91%)
][The graph suggests three horizontal intercepts. Exact division will identify them without having to estimate coordinates from the picture.]

Divide any polynomial $p$ by $x-a$. The divisor has degree one, so the remainder is a constant, possibly zero. Write
$ p(x)=(x-a)q(x)+r. $
At the input $x=a$ the product disappears, leaving $p(a)=r$. This proves the *remainder theorem*. It explains why the last column of synthetic division evaluates the polynomial.

#idea[Factor theorem][
  A number $a$ is a root of $p$ exactly when $x-a$ is a factor. A zero value gives zero remainder by the remainder theorem. Conversely, if $p(x)=(x-a)q(x)$ then substituting $a$ makes the product zero.
]

#block(breakable: false)[
#worked[Remove a known root][
  Divide the opening cubic by $x-1$. Starting from $(1,-2,-5,6)$, synthetic division gives $(1,-1,-6,0)$. Thus
  $ p(x) &= (x-1)(x^2-x-6) \
        &= (x-1)(x-3)(x+2). $
  The roots are $1,3,-2$. The constant terms multiply to $(-1)(-3)2=6$, agreeing with the vertical intercept in the graph.
]
]

== Count how many roots are possible

If $p$ has another root $b!=a$, substitute $b$ in $p(x)=(x-a)q(x)$. We get $0=(b-a)q(b)$. Because $b-a$ is nonzero, $q(b)=0$. Removing one linear factor leaves *all other distinct roots* in the quotient.

This gives a proof by repeated removal. Each distinct root of a nonzero polynomial lets us remove one degree without losing the other distinct roots. If a degree-$n$ polynomial had $n+1$ different roots, after $n$ removals we would have a nonzero constant with a root. That is impossible. Therefore a nonzero degree-$n$ polynomial has at most $n$ distinct roots. The zero polynomial needs separate treatment because every number is a root.

#worked[Too many agreements force an identity][
  Suppose $f$ and $g$ have degrees at most three and agree at four distinct inputs. Consider $d=f-g$. If nonzero, $d$ has degree at most three but at least four distinct roots. This contradicts the bound. Therefore $d$ is the zero polynomial and the coefficients of $f$ and $g$ agree throughout.
]

#block(breakable: false)[
== A way to verify a formula

For a positive integer $n$, both sides of
$ 1+2+ dots +n=(n(n+1))/2 $
give the same numerical answer. Could testing three positive integers prove the formula just because the right side is quadratic? To use the root bound we must know a degree bound on *both* sides. The sum on the left is given by a varying number of terms. We have yet to establish such a bound for it. In contrast, an expansion formed by multiplying two linear polynomials is known in advance to have degree two.

#worked[Three checks that really suffice][
  Test whether $(2x+1)(x-3)$ equals $2x^2-5x-3$. The degrees are at most two. At $x=0$ both give $-3$. At $x=3$ both give zero. At $x=1$ both give $-6$. The difference has three distinct zeros and degree at most two unless it vanishes. Therefore the equality holds for every input.
]
]

#practice[
+ Find the remainder when $2x^4-3x+5$ is divided by $x+1$. Avoid long division.
+ Find $k$ so that $x-2$ divides $x^3+k x^2-3x+2$. Give the quotient.
+ A nonzero cubic has roots $-1$, 2 and 4 and takes value 16 at zero. Reconstruct it in factored form.
+ Show that $x^n-a^n$ has a factor $x-a$ for every positive integer $n$. Find the quotient explicitly by multiplying out a proposed sum.
+ Two degree-four polynomials agree at four points. Must they agree everywhere? Construct a counterexample if possible.
+ A polynomial $p$ has degree at most two and satisfies $p(0)=1$, $p(1)=4$, $p(2)=9$. Predict $p(6)$ and justify uniqueness.
][
+ The divisor is $x-(-1)$, so the remainder is $p(-1)=2+3+5=10$.
+ Evaluate at two to obtain $8+4k-6+2=0$, so $k=-1$. Synthetic division of $(1,-1,-3,2)$ by the root 2 gives $(1,1,-1,0)$. The quotient is $x^2+x-1$.
+ Factor removal gives $p(x)=c(x+1)(x-2)(x-4)$. Substituting zero yields $8c=16$, so $c=2$.
+ Substitution of $a$ gives zero. The quotient is $sum_(j=0)^(n-1) x^(n-1-j) a^j$. Multiplication by $x$ and by $-a$ produces canceling interior terms, leaving $x^n-a^n$. At $n=1$ the quotient is one.
+ Take $f(x)=x^4$ and $g(x)=x^4+x(x-1)(x-2)(x-3)$. Both have degree four. They agree at $0,1,2,3$, but their values differ at four because the added product there is 24.
+ The quadratic $(x+1)^2$ fits all three values. Its difference from $p$ has three distinct roots, forcing the difference to vanish by the degree bound. Hence $p(6)=49$.
]

= Search for rational roots

Guessing integer roots one by one can take a long time. Worse, an easy factor may come from a fraction. For $p(x)=2x^3+x^2-7x+3$, the numbers 1 and $-1$ give $-1$ and 9. Which fractions are worth trying?

== The constant and leading terms set limits

Suppose that a root equals $m/n$ in lowest terms, with $n>0$. Substitution and multiplication by $n^3$ give
$ 2m^3+m^2 n-7m n^2+3n^3=0. $
Move the last term to the right. Every term on the left now contains $m$, so $m$ divides $3n^3$. Since $m$ and $n$ share no prime factor, every prime power in $abs(m)$ must divide 3. Similarly, moving only $2m^3$ to one side shows that $n$ divides 2.

#idea[Rational root theorem][
  For a polynomial with integer coefficients and nonzero constant term, any rational root in lowest terms has numerator dividing the constant term and denominator dividing the leading coefficient. For degree $d$, multiply the root equation by $n^d$ and repeat the two divisibility arguments above.
]

If the constant term is zero, first remove the factor $x$, recording the root zero. If the coefficients are rational, multiply the polynomial by a common denominator before applying the theorem. A nonzero constant multiplier preserves every root.

#plate[
  #table(columns: 3,
    [Possible $abs(m)$], [Possible $n$], [Candidates],
    [1], [1], [$plus.minus 1$],
    [3], [1], [$plus.minus 3$],
    [1], [2], [$plus.minus 1/2$],
    [3], [2], [$plus.minus 3/2$],
  )
][The eight candidates are a complete list of possibilities for rational roots. Testing decides which ones actually work.]

#block(breakable: false)[
#worked[Find one root, then change methods][
  Trying $1/2$ gives $1/4+1/4-7/2+3=0$. Synthetic division yields the quotient $2x^2+2x-6$, so
  $ p(x)=(2x-1)(x^2+x-3). $
  The remaining roots come from $(2x+1)^2=13$ and equal $(-1 plus.minus sqrt(13))/2$. The irrational pair illustrates why the candidate list concerns rational roots only.
]
]

== When a missing rational root settles the matter

A monic polynomial with integer coefficients can have only integers as rational roots, because the denominator must divide one. This gives a short irreducibility test over the rationals in degrees two and three.

A nontrivial factorization of a cubic over the rationals must have factor degrees one and two. A rational linear factor $a x+b$ supplies the rational root $-b/a$. If every rational candidate fails, there is no such factor. Conversely, a rational root gives a rational linear factor by division. The same argument applies to degree two.

#worked[A cubic with no rational factorization][
  For $x^3+x+1$ the only rational candidates are 1 and $-1$. Their outputs are 3 and $-1$, both nonzero. The polynomial is irreducible over the rationals. It still has a real root between $-1$ and 0, since its value changes from $-1$ to 1 and a polynomial graph is continuous.
]

A quartic may split into two quadratics. For example, $x^4-5x^2+6=(x^2-2)(x^2-3)$ is reducible over the rationals, although none of its four roots is rational. The degree argument tells us exactly where the test stops working.

#block(breakable: false)[
== Rule out many candidates together

Consider $x^3+101x+315$. A long list of divisors of 315 might suggest long arithmetic. The leading coefficient one tells us to consider only integers. For any integer $x$, the numbers $x^3$ and $101x$ have the same parity as $x$. Their sum is even. Adding the odd number 315 always produces an odd integer. It can never be zero.

Thus this cubic is irreducible over the rationals. The parity shortcut saved work because the rational root theorem first reduced the entire problem to integer inputs. For a nonmonic polynomial the same shortcut might rule out integer roots while leaving fractional candidates. Always ask which candidates an argument actually tests.
]

#practice[
+ List all rational candidates for $6x^3-x^2+x-2$. Remove duplicates. Which positive candidate gives zero?
+ Factor $2x^3+3x^2-8x-12$ completely over the rationals. Use division after finding a first root.
+ Prove that $x^3-2$ is irreducible over the rationals. How does this show that $root(3,2)$ is irrational?
+ For $p(x)=x^3/2+x-3/2$, clear denominators, identify a root and factor as far as possible over the rationals.
+ Why must the fraction be in lowest terms? Use the polynomial $2x-1$ and write its root in two forms.
+ A friend argues that $x^4+5x^2+4$ is irreducible over the rationals because it has no real roots. Find a factorization and identify the missing possibility in their reasoning.
][
+ The possible absolute values reduce to $1,2,1/2,1/3,1/6,2/3$, with both signs allowed. At $x=2/3$ the value is $16/9-4/9+2/3-2=0$. The factorization $(3x-2)(2x^2+x+1)$ confirms it. The quadratic has negative discriminant, so no other real candidate works.
+ At $x=2$ the value is $16+12-16-12=0$. Dividing by $x-2$ gives $2x^2+7x+6=(2x+3)(x+2)$. The full product is $(x-2)(2x+3)(x+2)$.
+ The possible rational roots are $plus.minus 1$ and $plus.minus 2$. Their cubes are $plus.minus 1$ and $plus.minus 8$, never two. Thus the cubic has no rational linear factor and is irreducible. Its real root $root(3,2)$ cannot be rational.
+ Multiply by two to get $x^3+2x-3$. Evaluating at one gives zero, and division gives $x^2+x+3$. The discriminant $1-12$ is negative, so the original factors as $1/2 (x-1)(x^2+x+3)$ over the rationals.
+ The root $1/2=3/6$ has reduced denominator two dividing the leading coefficient. In the second form six fails to divide two because common factors have been inserted. The coprimality argument needs the reduced form.
+ As a quadratic in $x^2$ the polynomial factors into $(x^2+1)(x^2+4)$. A quartic can have two quadratic factors with no real linear factors.
]

= Sketch from factors and signs

Two zeros can look very different. Plot a few values of
$ p(x)=(x+2)^2(x-1)^3. $
Predict what happens near each root by asking which factors can change sign as you pass through it.

#plate[
  #image("../art/polynomials-multiplicity.svg", alt: "The curve reaches zero at −2 and drops back below the axis. It flattens again at 1, this time passing above the axis.", width: 91%)
][At $-2$ the graph touches the axis from below. At one it crosses, even though it becomes very flat there.]

A root $a$ of a nonzero polynomial has *multiplicity* $m$ if
$ p(x)=(x-a)^m q(x), quad q(a)!=0. $
In other words, $m$ is the number of times we can remove $x-a$ before it stops dividing. In the example, $-2$ has multiplicity two and 1 has multiplicity three. Together these consume the entire degree five.

== Why an even power touches

Near $a$, the factor $q(x)$ keeps the sign of $q(a)$. This follows from continuity. A polynomial is built from sums and products of continuous powers, and a continuous quantity starting away from zero stays on the same side of zero for sufficiently small changes in its input.

#block(breakable: false)[If $m$ is even, $(x-a)^m$ is positive on both sides of the root. If $m$ is odd, it is negative on the left and positive on the right. The remaining factor keeps its sign nearby, so the graph crosses the axis precisely at roots of odd multiplicity. A repeated root can therefore be a crossing.]

#worked[Read the sign between consecutive roots][
  For $p(x)=(x+2)^2(x-1)^3$, the squared factor is positive away from $-2$. The cubed factor is negative to the left of one and positive to the right. Thus $p(x)<0$ on $(-oo,-2)$ and $(-2,1)$, while $p(x)>0$ on $(1,oo)$. At the two boundary roots the value is zero.
]

== What determines the far ends?

For very large $abs(x)$, the leading power eventually dominates all lower powers combined. We can quantify “very large.” Suppose
$ p(x)=a_n x^n+a_(n-1)x^(n-1)+dots+a_0 $
with $n>=1$ and $a_n!=0$. Let $C$ be the sum of the absolute values of all coefficients below the leading one. When $abs(x)>=1$, every lower power has magnitude at most $abs(x)^(n-1)$. Adding absolute values gives
$ abs(p(x)-a_n x^n)<=C abs(x)^(n-1). $
If we also have $abs(x)>C/abs(a_n)$, the right side is smaller than $abs(a_n x^n)$. The lower terms cannot reverse the leading term's sign. With $abs(x)>=1$, taking $abs(x)>2C/abs(a_n)$ even ensures that the magnitude of $p(x)$ is at least half the leading magnitude.

#idea[End behavior][
  At the right end the leading coefficient decides the sign. At the left end the sign is the same for even degree and opposite for odd degree. A nonconstant polynomial grows without bound in magnitude in both directions.
]

This proves that every real polynomial of odd degree has at least one real root. Take a sufficiently large positive input and its negative. The two values have opposite signs. Continuity gives a zero between them.

#block(breakable: false)[
== Return to the box

The volume polynomial from the first lesson factors as $4x(x-5)(x-8)$. Its simple zeros are 0, 5 and 8. Because it is a positive-leading cubic, it is negative far to the left and positive far to the right. Its sign changes at every listed root. Thus it is positive on $(0,5)$ and again on $(8,oo)$. Only the first interval describes a box. For $x>8$, both proposed base dimensions are negative.

A sign sketch records crossings and which parts of the curve are above the axis. To estimate the heights of turns, calculate additional values. The roots and end signs alone leave many possible vertical scales and shapes.
]

#practice[
+ For $f(x)=-2(x+1)^3(x-4)^2$, give the degree, the leading coefficient, the root multiplicities and the signs at both ends.
+ Solve $(x-2)^2(x+3)<=0$. Remember any isolated solution.
+ Construct a monic polynomial of least degree that touches the axis at zero and crosses at 2 and 5. Explain the least-degree condition.
+ For $p(x)=2x^3-7x+5$, use the coefficient bound to find a region where the leading term certainly determines the sign.
+ A degree-five polynomial has a double root at one and a simple root at $-2$. Can it have exactly those two distinct real roots? Give an example or a proof.
+ A student sees the curve $y=x^3$ go flat near the origin and decides it must touch without crossing. Give algebraic evidence resolving the question.
][
+ The exponents add to five, and the leading coefficient is $-2$. The triple root $-1$ is a crossing. The double root 4 is a touch. The left end is positive and the right end is negative.
+ The product is negative for $x < -3$ and zero at $-3$ and 2. Everywhere else it is positive. The solution is $(-oo,-3] union lr({2})$.
+ Take $x^2(x-2)(x-5)$. Touching requires at least multiplicity two, and each crossing needs at least one factor. Four is therefore the least possible degree.
+ The lower coefficient sum is $C=7+5=12$. When $abs(x)>6$, we have $12 abs(x)^2<2abs(x)^3$. The polynomial is positive for $x>6$ and negative for $x < -6$.
+ Yes. Use $(x-1)^2(x+2)(x^2+1)$. Its remaining quadratic is always positive on the real line and adds no real root.
+ For any $h>0$, $(-h)^3=-h^3<0$ while $h^3>0$. The sign changes across a triple root, however small $h$ is.
]

= Roots beyond the real line

We have found quadratics such as $x^2+1$ with no real root. What kind of number would make the familiar difference of squares useful here? Introduce a number $i$ satisfying $i^2=-1$. Then
$ x^2+1=x^2-i^2=(x-i)(x+i). $
The two new roots are $i$ and $-i$.

== Arithmetic with a new unit

A *complex number* has the form $a+b i$ with real $a,b$. Its real part is $a$ and its imaginary part is $b$. Two such numbers are equal when their two parts agree separately. We add corresponding parts. To multiply, distribute as usual and replace $i^2$ by $-1$.
$ (a+b i)(c+d i)=(a c-b d)+(a d+b c)i $
Plot $a+b i$ as the point $(a,b)$. Real numbers lie on the horizontal axis. The *conjugate* of $z=a+b i$ is $overline(z)=a-b i$, its reflection across that axis.

#plate[
  #image("../art/polynomials-conjugates.svg", alt: "The points (1, 2) and (1, −2) are mirror images in the real axis. The point (−2, 0) stays fixed.", width: 66%)
][The conjugate pair $1+2i$ and $1-2i$ lies above and below the same real coordinate. The number $-2$ is its own conjugate.]

Conjugates multiply to $z overline(z)=a^2+b^2$. For nonzero $z$ this is a positive real number. In particular $1/z=overline(z)/(a^2+b^2)$. We can therefore divide by nonzero complex numbers, and polynomial division with complex coefficients works exactly as before.

#worked[Factor a positive quadratic][
  Write $x^2-2x+5=(x-1)^2+4$. A zero requires $(x-1)^2=-4$. Since $(2i)^2=-4$, the roots are $1+2i$ and $1-2i$. Multiplying the factors gives
  $ (x-1-2i)(x-1+2i)=(x-1)^2+4. $
  Including the real root $-2$ from the diagram gives the cubic $(x+2)(x^2-2x+5)=x^3+x+10$.
]

== Why nonreal roots come in pairs

For complex numbers $z,w$, conjugating a sum gives $overline(z+w)=overline(z)+overline(w)$. Using the multiplication formula shows likewise that $overline(z w)=overline(z) overline(w)$. Repeating these identities over an entire polynomial with *real* coefficients gives
$ p(overline(z))=overline(p(z)), $
since conjugation fixes every real coefficient. If $p(z)=0$, conjugating gives $p(overline(z))=0$. Thus the reflection of any nonreal root is another root.

Multiplicity is preserved too. If $p(x)=(x-z)^m q(x)$ with $q(z)!=0$, conjugate all coefficients. The left side stays the same. The right side becomes $(x-overline(z))^m$ times a polynomial whose value at $overline(z)$ is $overline(q(z))!=0$.

== Counting all the roots

#idea[Fundamental theorem of algebra][
  Every nonconstant polynomial with complex coefficients has a complex root. We use this existence theorem here. The division argument below explains why a degree-$n$ polynomial then splits into exactly $n$ linear factors, counting repetitions and leaving a constant multiplier.
]

Indeed, remove one factor $x-z$ using the factor theorem. If the remaining degree is positive, apply the existence theorem again. Each removal lowers the degree by one. After $n$ steps only the leading coefficient remains.

#block(breakable: false)[For a polynomial with real coefficients, group every nonreal conjugate pair. The corresponding product
$ (x-a-b i)(x-a+b i)=(x-a)^2+b^2 $
is a real quadratic with no real roots for $b!=0$. Consequently every nonconstant real polynomial is a product of a real constant, real linear factors and irreducible real quadratics, allowing either kind of factor to be absent.]

#practice[
+ Multiply $(2+3i)(1-2i)$. Find the reciprocal of $2+3i$ and verify the product is one.
+ Solve $x^2+4x+13=0$ by completing the square. Multiply your factors to check.
+ Find the monic real cubic with roots 4 and $2+i$. Explain why the third root is forced.
+ Factor $x^4-1$ into linear factors over the complex numbers. Sketch the roots in the complex plane.
+ A real polynomial of degree six has $1+i$ as a double root and 3 as a simple root. What must be true about the remaining roots, counted with multiplicity?
+ Does the pairing argument apply to $p(x)=x-i$? Identify exactly which step would fail.
][
+ Distributing gives $2-4i+3i-6i^2=8-i$. The reciprocal is $(2-3i)/13$, since the conjugate product is $4+9=13$.
+ The equation is $(x+2)^2=-9$, so the roots are $-2 plus.minus 3i$. The product $(x+2-3i)(x+2+3i)$ gives $(x+2)^2+9=x^2+4x+13$.
+ Real coefficients force $2-i$ as a root. The product is $(x-4)((x-2)^2+1)=(x-4)(x^2-4x+5)$. These three linear factors account for the full degree.
+ First factor $(x^2-1)(x^2+1)$, then $(x-1)(x+1)(x-i)(x+i)$. The roots are the four points one unit from the origin on the two coordinate axes.
+ The conjugate $1-i$ must also be double. Those four factors and the simple real factor leave one degree. The final root is real, since a further nonreal root would require its conjugate too. It must differ from 3 to keep 3 simple.
+ The coefficient $-i$ changes under conjugation. Conjugating the polynomial produces $x+i$, so the root $-i$ belongs to that new polynomial. In the original, $p(-i)=-2i$.
]

= Differences reveal the degree

A pattern maker records five successive heights at equally spaced marks. The heights are 4, 3, 8, 25 and 60. Could a quadratic produce them? Instead of solving for three coefficients immediately, subtract each entry from the one to its right. Do this until a simple pattern appears.

#plate[
  #image("../art/polynomials-differences.svg", alt: "Successive rows of differences are −1, 5, 17, 35 then 6, 12, 18 then 6, 6.", width: 93%)
][Each arrow pair leads to the right entry minus the left entry. For instance, $5-(-1)=6$. The third differences agree.]

The first differences change. The second differences are 6, 12 and 18, so they also change. The third differences agree at six. We will show why this rules out a quadratic and suggests a cubic.

== A subtraction that removes one degree

For a polynomial $p$ and a nonzero step $h$, define the *forward difference*
$ Delta_h p(x)=p(x+h)-p(x). $
Taking another difference of this new function gives $Delta_h^2 p$. This superscript means repeated application of the difference operation. It does not square the values.

#block(breakable: false)[
#worked[Watch a cubic become a constant][
  For $p(x)=x^3$ and step one, expand the cube.
  $ Delta_1 p(x) &= (x+1)^3-x^3=3x^2+3x+1 \
    Delta_1^2 p(x) &= 3((x+1)^2-x^2)+3=6x+6 \
    Delta_1^3 p(x) &= 6 $
  The fourth difference is zero. Adding any quadratic, linear or constant terms to the original cubic would leave the same third differences, because three subtractions would remove those terms completely.
]
]

Suppose the leading term of $p$ is $a x^n$ with $n>=1$. The binomial expansion of $a(x+h)^n$ begins with $a x^n+a n h x^(n-1)$. Subtracting $a x^n$ leaves leading term $a n h x^(n-1)$. Each lower power undergoes the same cancellation and contributes only terms of smaller degree.

#idea[Constant differences][
  Each difference lowers the degree by one until a constant remains. Repeating $n$ times gives
  $ Delta_h^n p(x)=n! a h^n. $
  The factors $n,n-1,dots,1$ come from the successive degrees, and each step contributes one factor of $h$.
]

The equal spacing is essential. The same line measured at input positions $0,1,3$ may give unequal changes because the second interval is twice as long.

== Recover the polynomial one value at a time

Take the mark positions to be $0,1,2,3,4$. If these values fit a cubic, the third difference of six forces its leading coefficient to be $6/(3!) = 1$. We can also construct the entire polynomial by correcting one prediction at a time while preserving all earlier ones.

#block(breakable: false)[
#worked[Corrections that vanish at old inputs][
  Begin with 4 to match position zero. To match position one, subtract $x$. The expression $4-x$ keeps its value at zero and now gives 3 at one.

  At position two this line gives 2. We need six more. The product $x(x-1)$ vanishes at zero and one and gives two at two. Add $3x(x-1)$.

  At position three we now have $4-3+18=19$. Add $x(x-1)(x-2)$, which gives six there and zero at all earlier marks. Our candidate is
  $ 4-x+3x(x-1)+x(x-1)(x-2)=x^3-2x+4. $
  It predicts $64-8+4=60$ at the fifth mark, which we saved for a check.
]
]

If the cubic pattern continues, the next height is $125-10+4=119$. The difference table agrees. Continue its bottom row with six, making the next second difference 24, first difference 59 and height 119. The agreement comes from the polynomial model. A finite table on its own allows other continuations.

#practice[
+ Values at $x=0,1,2,3$ are $2,7,16,29$. Make a difference table, find a quadratic that fits and predict the next value under that model.
+ A quadratic measured every three units has constant second difference 36. Determine its leading coefficient.
+ Find $Delta_h (x^2)$ and $Delta_h^2(x^2)$ by expanding directly. Check against the general formula.
+ The input positions are $0,1,3,6$ and the outputs are $4,7,13,22$. The successive differences in output grow. Find a line that fits and explain why there is no contradiction.
+ Build a polynomial of degree at most two that takes values $2,5,12$ at $0,1,2$ by adding corrections that vanish at earlier inputs.
+ Modify the opening formula to get a polynomial that keeps all five measured values but predicts 120 at $x=5$. What does this say about continuation?
][
+ The first differences are $5,9,13$ and the second differences are $4,4$. A quadratic has leading coefficient two. Its constant is two, and $2+b+2=7$ gives $b=3$. Thus $2x^2+3x+2$ fits and predicts 46 at four.
+ Use $2! a dot 3^2=36$. Since $18a=36$, the leading coefficient is two.
+ One subtraction gives $(x+h)^2-x^2=2h x+h^2$. The next gives $2h(x+h)+h^2-(2h x+h^2)=2h^2$, as predicted.
+ The input gaps are one, two and three. The output gaps $3,6,9$ are three times those gaps. The line is $3x+4$. The equal-step assumption does not hold here.
+ Start with 2. Add $3x$ for the second value. This gives eight at two, so add $2x(x-1)$ for the missing four. The polynomial is $2x^2+x+2$.
+ Add $frac(x(x-1)(x-2)(x-3)(x-4),120)$ to the cubic. It vanishes at every old position and adds one at five. The new degree-five rule makes a different prediction while matching all existing values.
]

= Interpolate at uneven positions

Three measurements give $(0,2)$, $(1,4)$ and $(3,2)$. The gaps in the inputs are unequal, so a table of successive output differences will not reveal the degree in the same way. Can we build a polynomial directly from the positions?

#plate[
  #image("../art/polynomials-fit.svg", alt: "The solid quadratic and dashed cubic meet at (0, 2), (1, 4) and (3, 2). They predict different values in the gaps.", width: 91%)
][A quadratic $p$ and a cubic $q$ pass through the same three marked points. The degree limit matters for uniqueness.]

An *interpolating polynomial* matches specified values at specified inputs, called nodes. The task is to build a rule matching the data exactly. If the data are measurements with errors, a separate modeling question is whether exact agreement is desirable.

== One polynomial per node

Start with a smaller task. Construct a polynomial that equals one at zero and vanishes at one and three. The two desired roots suggest $(x-1)(x-3)$. At zero this gives three, so divide by three to obtain
$ L_0(x)=((x-1)(x-3))/3. $
The same approach gives the other two polynomials. We use their node positions as subscripts here.
$ L_1(x)=x(x-3)/(-2), quad L_3(x)=x(x-1)/6. $

#plate[
  #table(columns: 5,
    [$x$], [$L_0$], [$L_1$], [$L_3$], [$2L_0+4L_1+2L_3$],
    [0], [1], [0], [0], [2],
    [1], [0], [1], [0], [4],
    [3], [0], [0], [1], [2],
  )
][At any node just one basis polynomial contributes. Its multiplier supplies the value we want there.]

#worked[Evaluate before expanding][
  The required polynomial is $p=2L_0+4L_1+2L_3$. At input two, the three basis values are $-1/3,1,1/3$. Thus
  $ p(2)=2(-1/3)+4+2(1/3)=4. $
  Expanding and combining terms gives $p(x)=2+3x-x^2$, which confirms the calculation.
]

== The general construction

Label $n+1$ distinct inputs $x_0,dots,x_n$ and their desired values $y_0,dots,y_n$. For a chosen index $j$, multiply all factors $x-x_i$ except the one with $i=j$. Divide by the same product evaluated at $x_j$. The denominator is nonzero because the nodes are distinct.

#idea[Lagrange interpolation][
  The product sign means to multiply one factor for every indicated index. Define
  $ L_j (x)=product_(i!=j) (x-x_i)/(x_j-x_i), quad p(x)=sum_(j=0)^n y_j L_j (x). $
  The indices in each product run from zero to $n$ with $j$ omitted. Each $L_j$ has degree $n$ and satisfies $L_j (x_j)=1$ and $L_j (x_i)=0$ for all $i!=j$. Therefore $p$ has degree at most $n$ and matches every prescribed value.
]

For uniqueness suppose another polynomial of degree at most $n$ matches the same values. The difference would have $n+1$ distinct zeros. The root bound forces it to vanish identically. The interpolant might have degree smaller than $n$, for example when three data points are collinear.

#block(breakable: false)[
== How much freedom remains?

In the drawing the cubic is
$ q(x)=p(x)+1/2 x(x-1)(x-3). $
The added term vanishes at every node. Conversely, if *any* polynomial $q$ agrees with $p$ at the three nodes, then $q-p$ has those three roots. Removing their factors in turn shows that $q-p$ is divisible by $x(x-1)(x-3)$. This describes every polynomial that fits the data, even without a degree limit.

A new node can narrow the choice. Among polynomials of degree at most three that fit the first three values, a fourth value at a distinct input fixes the remaining constant multiplier. This is the same idea as successive corrections in the difference table, now with unequal input gaps.
]

#practice[
+ Find the polynomial of degree at most one through $(2,7)$ and $(5,1)$ using the two basis polynomials. Check by finding the slope directly.
+ For the original three nodes, calculate $L_0(-1)$, $L_1(-1)$ and $L_3(-1)$. What is their sum?
+ Prove that $sum_(j=0)^n L_j (x)=1$ for all $x$ in the general construction. Explain why checking the nodes suffices.
+ Find the polynomial of degree at most two matching $(-1,0)$, $(2,0)$ and $(4,10)$. Use its two known zeros.
+ For the opening data, find the unique polynomial of degree at most three with value 8 at input two. Give it in correction form.
+ Why is there no polynomial through both $(2,3)$ and $(2,4)$? What happens if a node and its value are repeated exactly?
][
+ The basis functions are $(x-5)/(2-5)$ and $(x-2)/(5-2)$. Their weighted sum $7(x-5)/(-3)+(x-2)/3$ simplifies to $11-2x$. The direct slope is $(1-7)/(5-2)=-2$.
+ Substituting gives $8/3$, $-2$ and $1/3$. The sum is $9/3-2=1$, even though some terms lie outside the interval from zero to one.
+ At each of the $n+1$ nodes exactly one basis value equals one and all others vanish. The sum and the constant polynomial one have degree at most $n$. Their difference has too many distinct roots to be nonzero.
+ The roots force the form $a(x+1)(x-2)$. At four this gives $10a=10$, so $a=1$ and the polynomial is $(x+1)(x-2)$.
+ Use $p(x)+c x(x-1)(x-3)$. At two we need $4-2c=8$, so $c=-2$. The four distinct nodes determine this cubic uniquely.
+ A function assigns one output to each input, so two different outputs at 2 conflict. Repeating the same value adds no new requirement. Remove duplicates before using the formula to avoid a zero denominator.
]

= A line with extra contact

A line through $(2,4)$ can meet $y=x^2$ again or touch it just there. We want an algebraic description of a tangent that still works when a curve crosses its tangent, as $y=x^3$ crosses the horizontal axis at the origin.

#plate[
  #image("../art/polynomials-tangent.svg", alt: "The secant through (1, 1) and (2, 4) has slope 3. The tangent at (2, 4) has slope 4 and stays below the parabola elsewhere.", width: 94%)
][The dashed secant joins two points of the parabola. The solid tangent agrees with the curve at $(2,4)$ and also matches its local slope.]

Write a line of slope $m$ through $(2,4)$ as $L(x)=4+m(x-2)$. Subtract it from the parabola.
$ x^2-L(x) &= (x-2)(x+2)-m(x-2) \
            &= (x-2)(x+2-m) $
The factor $x-2$ records their shared point. We want a *second* copy of that factor. This requires $2+2-m=0$, so $m=4$. The tangent is $L(x)=4x-4$ and the remaining gap is $(x-2)^2$.

== Read the slope from a difference quotient

For a polynomial $p$ and a chosen input $a$, the expression $p(x)-p(a)$ vanishes at $a$. By the factor theorem there is a polynomial $Q$ with
$ p(x)-p(a)=(x-a)Q(x). $
When $x!=a$, the quotient $Q(x)$ gives the slope of the secant through $(a,p(a))$ and $(x,p(x))$. As $x$ approaches $a$ the polynomial $Q(x)$ approaches $Q(a)$. This number is called the *derivative* at $a$ and is written $p'(a)$.

#idea[Polynomial tangent][
  The line $L(x)=p(a)+p'(a)(x-a)$ is the unique line for which $p(x)-L(x)$ is divisible by $(x-a)^2$. Indeed,
  $ p(x)-L(x)=(x-a)(Q(x)-Q(a)). $
  The second factor vanishes at $a$. Any other slope $m$ would leave $Q(a)-m!=0$ and lose the second factor.
]

This definition also handles a polynomial that is itself a line. Taking the line as its own tangent gives zero difference, divisible by every nonzero polynomial.

== A rule for each power

For $p(x)=x^n$ and integer $n>=1$, the difference of powers factors as
$ x^n-a^n=(x-a)(x^(n-1)+x^(n-2)a+dots+a^(n-1)). $
For $n=1$ the sum in parentheses consists of one term, 1. For general $n$ it has $n$ terms, each becoming $a^(n-1)$ at $x=a$. Therefore the derivative of $x^n$ at $a$ equals $n a^(n-1)$. A constant contributes zero because its two values cancel.

Since the secant quotient of a sum splits into the sum of the individual quotients, we may apply this rule to each term and keep its coefficient. For example, $p(x)=2x^3-5x+6$ has derivative $p'(x)=6x^2-5$.

#worked[Build a tangent and check the gap][
  For this cubic at $a=1$, $p(1)=3$ and $p'(1)=1$. The line is $3+(x-1)=x+2$. Subtracting gives
  $ 2x^3-6x+4=2(x-1)^2(x+2). $
  The double factor at one verifies the tangent. The extra factor reveals another meeting at $x=-2$. A tangent can meet the curve elsewhere.
]

#block(breakable: false)[
== Recognize a repeated root

At a root $a$, we have $p(a)=0$. The horizontal line through the point is a tangent precisely when $p'(a)=0$. The two-factor test shows that a nonzero polynomial has a repeated root at $a$ exactly when *both* $p(a)$ and $p'(a)$ vanish. This lets us impose a position and a slope as two separate conditions.

Take $p(x)=x^3-3x^2+4$. The derivative $3x^2-6x=3x(x-2)$ vanishes at zero and two. Only the second is a root of $p$, since $p(0)=4$ and $p(2)=0$. Dividing twice by $x-2$ gives $p(x)=(x-2)^2(x+1)$. The zero slope at zero corresponds to a horizontal tangent away from the axis.
]

#practice[
+ For $p(x)=x^2+3x$, find $Q(x)$ in the identity $p(x)-p(1)=(x-1)Q(x)$. Give the slope at one and the tangent line.
+ Find the derivative of $p(x)=4x^5-3x^2+7x-9$ and evaluate it at $x=-1$.
+ Show that the tangent to $x^3$ at zero is horizontal. Does the curve stay above that line on both sides?
+ Choose $k$ so that $p(x)=x^3-3x+k$ has a repeated root at 1. Give the third root too.
+ Find the monic quadratic tangent to the line $y=5x-1$ at $x=2$. Use the squared-gap condition.
+ Could two different quadratics have the same values and slopes at both zero and one? Use divisibility to justify your answer.
][
+ Since $p(1)=4$, factor $x^2+3x-4=(x-1)(x+4)$. Thus $Q(x)=x+4$, the slope is five and the tangent is $4+5(x-1)=5x-1$.
+ Termwise differentiation gives $20x^4-6x+7$. At $-1$ this is $20+6+7=33$.
+ The derivative $3x^2$ is zero at zero, giving the line $y=0$. The gap $x^3$ is negative on the left and positive on the right. The tangent is crossed.
+ The derivative $3x^2-3$ vanishes at one. To get a root there require $1-3+k=0$, so $k=2$. Factoring gives $(x-1)^2(x+2)$ and the third root is $-2$.
+ Its difference from $5x-1$ must be a multiple of $(x-2)^2$. Since the quadratic is monic the multiplier is one. Therefore $p(x)=5x-1+(x-2)^2=x^2+x+3$.
+ Their difference would have repeated roots at zero and one unless it vanished. Four factors counted with multiplicity cannot fit in degree at most two. Hence the two quadratics would be identical.
]

= Design a smooth stage lift

A stage platform rises six meters in four seconds. It waits motionless before the cue and stays still when the motion ends. The simplest rule, constant speed, would jump from rest to 1.5 meters per second and then back to rest. The designer asks for a polynomial motion with no such jumps in speed.

Scale time to the fraction $u=t/4$ of the move that has elapsed. Write $s(u)$ for the fraction of the height reached, so the actual height in meters is $H(t)=6s(t/4)$ during the cue. Working with fractions puts both axes between zero and one.

#plate[
  #image("../art/polynomials-lift.svg", alt: "The height fraction rises from 0 to 1 as the time fraction u grows from 0 to 1. The cubic is below the diagonal until halfway and above it afterward.", width: 92%)
][The dashed line gives constant speed. A polynomial can start more slowly, catch up at the midpoint and flatten out at the finish.]

The four requirements on the normalized curve are
$ s(0)=0, quad s(1)=1, quad s'(0)=0, quad s'(1)=0. $
Why does the last pair express rest? A time change of $h$ seconds changes the normalized input by $h/4$. The height change is six times the corresponding change in $s$. Dividing by $h$ gives the normalized secant slope multiplied by $6/4$. Taking closer and closer times gives the same factor for the tangent slopes.

#block(breakable: false)[
== Find the least possible degree

A constant or linear rule cannot change height and have zero starting slope. Suppose we try a quadratic. The initial value and slope force both its constant and linear terms to vanish. The remaining form $a u^2$ needs $a=1$ to reach the top. Its final slope would be two. Thus we need degree at least three.
]

#worked[Use all four conditions][
  Start with $s(u)=a u^3+b u^2+c u+d$. The conditions at zero give $d=0$ and $c=0$. Since $s'(u)=3a u^2+2b u$, the conditions at one become
  $ a+b=1, quad 3a+2b=0. $
  Subtract twice the first equation from the second to obtain $a=-2$, then $b=3$. The resulting cubic is
  $ s(u)=3u^2-2u^3. $
  Its derivative $6u-6u^2=6u(1-u)$ vanishes at both ends as required.
]

The cubic is unique among polynomials of degree at most three. If two rules fitted, their difference would have both zero value and zero slope at 0 and at 1. It would need the factor $u^2(u-1)^2$ unless identically zero. Four degrees cannot fit inside three.

== Check the entire journey

Matching four conditions leaves a practical question. Could the platform overshoot or briefly reverse? There is a direct proof using only algebra. For $0<=a<b<=1$, factor the difference.
$ s(b)-s(a)=(b-a)(3(a+b)-2(a^2+a b+b^2)). $
The second factor equals
$ 2a(1-a)+2b(1-b)+a(1-b)+b(1-a). $
Every term is nonnegative and the last is strictly positive because $b>0$ and $a<1$. Thus $s(b)>s(a)$. The platform rises throughout and stays between its prescribed endpoint heights.

#idea[The largest speed][
  Completing the square gives $s'(u)=3/2-6(u-1/2)^2$. The greatest normalized slope is $3/2$ at $u=1/2$. Multiply by $6/4$ to get a greatest speed of $9/4$ meters per second, reached at two seconds.
]

#plate[
  #table(columns: 4,
    [Time in s], [$u$], [Height in m], [Speed in m/s],
    [0], [0], [0], [0],
    [1], [$1/4$], [$15/16$], [$27/16$],
    [2], [$1/2$], [3], [$9/4$],
    [3], [$3/4$], [$81/16$], [$27/16$],
    [4], [1], [6], [0],
  )
][The quarter-time and three-quarter-time heights add to six meters. The speeds match at those two instants.]

== What can another degree buy?

A second designer proposes $s_k (u)=s(u)+k u^2(1-u)^2$. The correction has double factors at both ends. Therefore every real $k$ preserves all four original requirements. Yet changing the curve between its endpoints can change the timing or cause overshoot. The tasks below use this freedom to test what the original requirements actually guarantee.

#practice[
+ Expand $H(t)=6s(t/4)$ as a polynomial in seconds. Calculate the height at $t=1$ without using the table.
+ Prove $s(1-u)=1-s(u)$ by expansion. Use the identity to predict the height at three seconds from the one-second value.
+ The designer now wants the same normalized cubic for a rise of eight meters over $T$ seconds. Express the greatest speed in terms of $T$. Find the shortest duration for a maximum speed of two meters per second.
+ Find $k$ so that the corrected rule $s_k$ places the platform at four meters after two seconds in the original six-meter cue.
+ Use the input $u=3/4$ to show that $k=8$ causes overshoot. Which tests did this rule pass despite the problem?
+ A new condition requires the second derivative of height to vanish at both ends as well. Verify that $w(u)=10u^3-15u^4+6u^5$ meets all six normalized conditions. Explain why a polynomial of degree at most five meeting all six is unique.
][
+ Substitution gives $H(t)=6(3t^2/16-2t^3/64)=9t^2/8-3t^3/16$. At one second it gives $18/16-3/16=15/16$ meter.
+ Expanding $3(1-u)^2-2(1-u)^3$ gives $1-3u^2+2u^3=1-s(u)$. The fractional heights at $1/4$ and $3/4$ add to one, so the height after three seconds is $6-15/16=81/16$ meters.
+ The speed scale is $8/T$. Multiplying by the greatest normalized slope gives $12/T$ meters per second. Require $12/T<=2$ with $T>0$, so $T>=6$ seconds. Six seconds attains the limit.
+ Four meters is a fraction $2/3$ of the height. At $u=1/2$ the cubic gives $1/2$ and the added term is $k/16$. Solving $1/2+k/16=2/3$ gives $k=8/3$.
+ At $3/4$ the cubic gives $27/32$. The correction for $k=8$ adds $8 dot 9/256=9/32$, giving $36/32=9/8$. The platform would reach $6 dot 9/8=6.75$ meters there. This rule still has the prescribed heights and zero slopes at both endpoints.
+ The values are $w(0)=0$ and $w(1)=10-15+6=1$. The first derivative is $30u^2(1-u)^2$ and its derivative is $60u(1-u)(1-2u)$. Both vanish at both ends. Write the difference of two solutions as $d(u)=a+b u+c u^2+dots$. The value, slope and second derivative at zero give $a=b=2c=0$. Hence $u^3$ divides $d$. Expanding in powers of $u-1$ proves that $(u-1)^3$ divides it too. A nonzero difference would need degree at least six from these two triple factors. Thus degree at most five forces uniqueness.
]
