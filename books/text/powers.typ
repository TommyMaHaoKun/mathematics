#import "../press.typ": *
#show: course.with("powers", 11, 14, [A display starts with one lamp and doubles at each step. When will it have more than a thousand lamps?])
#start[You can multiply and divide whole numbers, fractions and decimals. You know the sign rules for multiplying negative numbers and can read a simple equation.][You will use powers and roots, explain the exponent rules, calculate with very large and small numbers, and design a growing wall of lights.]

#let blue=rgb("#b6dcdb")
#let sea=rgb("#27816f")
#let gold=rgb("#f1cc8e")
#let coral=rgb("#e8a886")
#let olive=rgb("#d6e1ae")
#let cream=rgb("#fff8e7")
#let squares(n,w:90pt,palette:none)={
  let cellsize=w/n
  let color(x,y)=if palette==none{if calc.even(x+y){blue}else{gold}}else{palette(x,y)}
  box(table(columns:(cellsize,)*n,rows:cellsize,stroke:.6pt+ink,inset:0pt,fill:color,
    ..range(n*n).map(i=>[])))
}
#let pattern(step,w:105pt)={
  let n=calc.pow(2,step)
  let color(x,y)={
    let k=0
    for i in range(step){
      let p=calc.pow(2,i)
      let a=calc.rem(calc.floor(x/p),2)
      let b=calc.rem(calc.floor(y/p),2)
      k+=if a==b{0}else if a==0{1}else{2}
    }
    (blue,gold,sea,coral).at(calc.rem(k,4))
  }
  squares(n,w:w,palette:color)
}
#let cube(n,w:130pt,highlight:false)={
  let top="#f3d091"
  let left="#b4dbda"
  let right="#639b9d"
  let p(i,j,k)=str(52*n+50*(i - j))+" "+str(2*n+25*(i+j)+56*k)
  let tile(a,b,c,d,color)="<path d='M"+a+"L"+b+" "+c+" "+d+"Z' fill='"+color+"'/>"
  let drawing=""
  for i in range(n){
    for j in range(n){
      drawing+=tile(p(i,j,0),p(i+1,j,0),p(i+1,j+1,0),p(i,j+1,0),top)
      let a=if highlight and j==0{"#e8ab70"}else{left}
      let b=if highlight and j==0{"#c77d45"}else{right}
      drawing+=tile(p(i,n,j),p(i+1,n,j),p(i+1,n,j+1),p(i,n,j+1),a)
      drawing+=tile(p(n,i,j),p(n,i+1,j),p(n,i+1,j+1),p(n,i,j+1),b)
    }
  }
  let s="<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 "+str(104*n)+" "+str(110*n)+"'><g stroke='#1a3742' stroke-width='"+str(0.65*n+0.65)+"' stroke-linejoin='round'>"+drawing+"</g></svg>"
  image(bytes(s),format:"svg",width:w,alt:"A solid cube built from unit cubes with "+str(n)+" along each edge."+(if highlight{" The top layer is gold."}else{""}))
}

= Count the factors

Draw a square. Divide it into four equal squares by joining the midpoints of opposite sides. Now apply the same two cuts to *every* small square. Before making any more cuts, predict the number of small squares after the next step.

#plate[
  #grid(columns:3,column-gutter:15pt,row-gutter:7pt,align:center,
    pattern(0,w:91pt),pattern(1,w:91pt),pattern(2,w:91pt),
    [Start],[Step 1],[Step 2])
][Count only the smallest pieces in each picture. One square becomes four, and four become sixteen.]

At step 2 each of the sixteen pieces is ready for another split. Step 3 will give sixteen groups of four, or 64 pieces. Follow how the count is built.
$ 4 times 4 times 4 = 64 $

== A short name for repeated multiplication

A *factor* is a number in a multiplication. Each 4 in this example is a factor. When several factors are equal we can use a *power* to record how many there are.
$ 4^3 = 4 times 4 times 4 $

#idea[Base and exponent][
  In $4^3$ the large 4 is the *base*, the factor being repeated. The raised 3 is the *exponent*, the number of factors. Read the expression as “four to the third power” or “four cubed.”
]

The exponent counts factors. It takes two multiplication signs to link three factors. The first factor is already on the page before you write any multiplication signs.

== Four threes or three fours?

A student says $4^3$ and $3^4$ must agree because the same two numbers appear. Compare their expansions.

#plate[
  #table(columns:3,align:center+horizon,inset:6pt,
    [Power],[Expansion],[Value],
    [$4^3$],[$4 times 4 times 4$],[64],
    [$3^4$],[$3 times 3 times 3 times 3$],[81],
    [$4 times 3$],[$4 + 4 + 4$],[12])
][Multiplication can stand for repeated addition. A positive whole-number exponent stands for repeated multiplication.]

To calculate a power, start with the first factor and multiply by one more copy of the base at each step. One copy of any number gives the number itself, so $4^1 = 4$.

#worked[How many squares?][
  Keep a running total after each split. The first split gives four. Two splits give $4^2 = 16$. Multiply by four again to get $4^3 = 64$. The next two values are
  $ 4^4 = 64 times 4 = 256, quad 4^5 = 256 times 4 = 1024. $
  The first count above one thousand comes after the fifth split. The fourth was still well below a thousand.
]

== A base above one, a base below one

Compare two chains of products. In the first, keep doubling. In the second, take half of the current amount each time.

#plate[
  #table(columns:5,align:center+horizon,inset:6pt,
    [Exponent],[1],[2],[3],[4],
    [Base 2],[2],[4],[8],[16],
    [Base $1/2$],[$1/2$],[$1/4$],[$1/8$],[$1/16$])
][The same exponents lead in different directions. Each new multiplication uses the base shown at the left.]

A positive base larger than one makes each successive power larger. A positive base below one makes each successive power smaller. A base of one gives a special pattern. Multiplying one by one any number of times gives one.

#practice[
+ Expand $5^3$ and $3^5$. Find each value and count the multiplication signs in each expansion.
+ Write $7 times 7 times 7 times 7$ as a power. Write $7 + 7 + 7 + 7$ as a multiplication. Evaluate both.
+ A design begins with one triangle. At each step every triangle is replaced by three smaller triangles. How many triangles are there after two, four and six steps?
+ Write a power with base two and value 32. Which is larger, this power or $5^2$?
+ A student writes $6^1 = 1$ and $1^6 = 6$. Use factors to explain both errors.
+ Find $(1/3)^2$ and $(1/3)^3$. Which is smaller? Show why with a picture or a sentence.
+ Two different powers with whole-number bases greater than one and exponents greater than one both equal 16. Find them. Why does this leave no other possibilities?
][
+ The first is $5 times 5 times 5 = 125$, with two multiplication signs. The other is $3 times 3 times 3 times 3 times 3 = 243$, with four signs. In each expansion the number of signs is one less than the number of factors.
+ Four factors of seven give $7^4 = 49 times 49 = 2401$. Four equal addends give $4 times 7 = 28$.
+ Each step adds a factor of three. After two steps $3^2 = 9$. After four, $3^4 = 81$. After six, $3^6 = 81 times 9 = 729$ triangles.
+ Double through 2, 4, 8, 16 and 32. The last number is $2^5$. It is larger than $5^2 = 25$.
+ The exponent one asks for a single factor, so $6^1 = 6$. Six factors of one still multiply to one, so $1^6 = 1$. The student swapped the roles of base and exponent.
+ Two factors give $1/9$. Taking another third gives $1/27$, the smaller share. For example, a ninth of a strip cut into three equal parts gives one twenty-seventh per part.
+ The powers are $2^4$ and $4^2$. A base of five or more gives at least 25 with two factors. The base three jumps from nine to 27. A base of two reaches sixteen on the fourth factor and four reaches it on the second. Both keep increasing afterward.
]

= Squares and cubes

The names “squared” and “cubed” come from measuring shapes. Put four square tiles side by side. Lay three more rows just like the first. The large square has four tiles along each side.

#plate[
  #grid(columns:3,column-gutter:17pt,row-gutter:6pt,align:center+bottom,
    squares(2,w:47pt),squares(3,w:70.5pt),squares(4,w:94pt),
    [$2^2 = 4$],[$3^2 = 9$],[$4^2 = 16$])
][A square has as many rows as there are tiles in each row.]

A number of the form $n^2$ is the *square* of $n$. Here $n$ stands for the side length. The area of a square of side four centimeters is $4^2 = 16$ square centimeters. The small 2 tells us to multiply two lengths.

== One more row and column

Grow the last square to five by five. How many tiles must we add?

#plate[
  #squares(5,w:117.5pt,palette:(x,y)=>if x==4 and y==4{coral}else if x==4 or y==4{gold}else{blue})
][Four new tiles on the right and four below still leave one corner. That last tile completes the square.]

Now we have $16 + 4 + 4 + 1 = 25$ tiles. With $n$ tiles per side we add $n+n+1=2n+1$. Here $2n$ means $2 times n$. The gain is always odd.

== Stack the layers

Build a solid cube with three small cubes along each edge. One layer has three rows of three, or $3^2 = 9$ small cubes. We need three such layers for a cube three units tall.

#plate[
  #grid(columns:2,column-gutter:23pt,row-gutter:5pt,align:center+horizon,
    grid(columns:1,row-gutter:6pt,..range(3).map(i=>squares(3,w:44pt,palette:(x,y)=>if i==0{gold}else{blue}))),
    cube(3,w:151pt,highlight:true),
    [Three layers],[One solid cube])
][The gold layer on top contains nine small cubes. Two more complete layers fit beneath it, including cubes hidden from view.]

The product $3 times 3 times 3 = 27$ is written $3^3$, read “three cubed.” The *cube* of a number uses three copies as factors. A cube with edge length three centimeters has volume 27 cubic centimeters.

#worked[The hidden cube][
  A student counts 26 little cubes touching the outside of a solid three-by-three-by-three cube. Where is the missing one? Strip away the top layer and the bottom layer. Of the nine in the middle layer, eight touch a side. The one in the center touches no outer face. Count by layers to include it.
]

A *perfect square* is the square of a whole number. A *perfect cube* is the cube of a whole number. The number 64 is both. Eight rows of eight make a square, and four layers of sixteen make a cube.

#pagebreak(weak:true)
== Double the edge

Compare two solid cubes, one with an edge of two units, the other with an edge of four units. Both use the same small unit cubes.

#plate[
  #grid(columns:2,column-gutter:25pt,row-gutter:6pt,align:center+bottom,
    cube(2,w:68pt),cube(4,w:136pt),
    [Eight cubes],[Sixty-four cubes])
][Doubling the edge doubles the count across, the count back and the number of layers.]

Each layer needs four times as many little cubes and there are twice as many layers. The larger cube needs $2 times 2 times 2 = 8$ times as many unit cubes. Check $8 times 8 = 64$.

#practice[
+ Draw squares of side three and side four on the same grid. Count the extra tiles needed to enlarge the first into the second.
+ Find $6^2$ and $6^3$. How many layers of the square make the cube?
+ A solid cube has five unit cubes along each edge. Find the total number and the number in its top two layers.
+ Explain why $10^2 - 9^2$ is nineteen without first calculating either square.
+ Is 81 a perfect square, a perfect cube, both or neither? Check by comparing nearby values.
+ A square has side five centimeters. Its side is tripled. Compare the new perimeter and area with the old ones. Why do they change by different factors?
+ A solid four-by-four-by-four cube is painted only on its outside faces, then separated into unit cubes. How many have no paint? How many have some paint?
][
+ Surround nine tiles with three more to the right, three below and one at the corner. The increase is seven. Check $4^2 - 3^2 = 16 - 9 = 7$.
+ Six rows of six give $6^2 = 36$. Six such layers give $6^3 = 216$. The edge length counts the layers.
+ Each layer holds $5^2 = 25$. Five layers contain $5^3 = 125$. The first two layers contain $2 times 25 = 50$.
+ A nine-by-nine square gains nine tiles at the side, nine at the bottom and one in the corner. The added strip contains $9 + 9 + 1 = 19$ tiles.
+ Since $9^2 = 81$, it is a perfect square. Nearby cubes are $4^3 = 64$ and $5^3 = 125$. The cubes of whole numbers increase, so 81 is not a perfect cube.
+ The original perimeter is twenty centimeters and the new one is sixty. The area changes from $5^2 = 25$ to $15^2 = 225$ square centimeters. Each edge triples, so the perimeter triples. Area uses two lengths and grows by a factor of $3^2 = 9$.
+ Remove the outer layer from both ends of each direction. The hidden middle has edge $4 - 2 = 2$ and contains $2^3 = 8$ cubes with no paint. The whole contains $4^3 = 64$, so $64 - 8 = 56$ have some paint.
]

= What is being raised?

Two students have different answers to a puzzle. One squares negative three and gets nine. The other takes the negative of three squared and gets negative nine. Which calculation is written as $-3^2$?

#plate[
  #table(columns:3,inset:7pt,align:center+horizon,
    [Expression],[Read it as],[Value],
    [$(-3)^2$],[$(-3) times (-3)$],[$9$],
    [$-3^2$],[$-(3 times 3)$],[$-9$])
][In the first expression the parentheses make the negative sign part of the base. In the second the power is evaluated before the leading minus.]

The exponent acts on the number or group immediately beneath it. Parentheses can make a whole calculation the base. For example, $(2 + 3)^2$ means two copies of five multiplied together. In $2 + 3^2$ only the three is squared.

#worked[Point to the base][
  Compare $2 times 5^2$ and $(2 times 5)^2$. The first has two copies of five, then an outside factor of two. It gives $2 times 25 = 50$. The second has two copies of the complete product ten. It gives $10^2 = 100$.
]

== Negative bases in pairs

Two negative factors make a positive product. In a power of a negative base, pair off as many negative factors as you can.

#plate[
  #table(columns:4,align:center+horizon,inset:6pt,
    [Power],[Pairs],[Left over],[Value],
    [$(-2)^3$],[1],[$-2$],[$-8$],
    [$(-2)^4$],[2],[None],[$16$],
    [$(-2)^5$],[2],[$-2$],[$-32$],
    [$(-2)^6$],[3],[None],[$64$])
][Each pair gives positive four. A single negative factor left after pairing makes the final product negative.]

For a negative base and a positive whole-number exponent, an even exponent gives a positive result. An odd exponent gives a negative result. In particular, $(-1)^n$ is either 1 or $-1$ according to whether $n$ is even or odd.

Only the sign of the full expression is at issue in $-2^4$. The exponent acts on positive two, so the result is $-(2^4) = -16$. For an odd exponent such as three, $-2^3$ and $(-2)^3$ happen to give the same number. That coincidence can hide missing parentheses.

== Fractions as bases

Write a fraction in parentheses to show that every copy includes both its numerator and denominator. Compare these expressions.
$ (2/3)^2 = 2/3 times 2/3 = 4/9 $
$ 2/(3^2) = 2/9 $

The first has two factors of two on top. The second has just one. A decimal base works the same way. Squaring 0.4 gives $0.4 times 0.4 = 0.16$. Squaring $-0.4$ also gives 0.16.

#worked[Read three operations in order][
  Find $12 - 2 times (-3)^2$. The parentheses identify the base. Calculate the power to get nine, then the product to get eighteen. The expression becomes $12 - 18 = -6$. Subtracting two from twelve first would change the grouping.
]

#pagebreak(weak:true)
== How to read a stack of powers

Calculate grouped expressions first, then powers, then multiplication and division from left to right, then addition and subtraction from left to right. For a power with another power in the exponent, evaluate the exponent first.

#plate[
  #table(columns:3,align:center+horizon,inset:8pt,
    [Written],[Grouping],[Value],
    [$2^(3^2)$],[$2^9$],[512],
    [$(2^3)^2$],[$8^2$],[64])
][In the first row the little 2 belongs to the exponent 3. In the second, the parentheses make eight the base of the outer square.]

You can always add parentheses to make the grouping clear to a reader. When you check your work, expand the factors of just the part whose base is in doubt.

#practice[
+ Find $(-4)^2$, $-4^2$, $(-4)^3$ and $-4^3$. Which pairs agree?
+ Give the signs of $(-7)^18$, $(-7)^19$ and $-7^18$ without finding their full values.
+ Evaluate $(1 - 5)^2$ and $1 - 5^2$. Explain why they differ.
+ Find $(-2/5)^3$ and $(-0.2)^4$. Give the first as a fraction and the second as a decimal.
+ Evaluate $30 div 5 times 2^2 - 7$ and $30 div (5 times 2) + 2^2$. Mark the first operation in each expression.
+ Find $3^(2^2)$ and $(3^2)^2$. They agree. Does that mean you can usually move the parentheses? Try replacing the top exponent by 3.
+ Place one pair of parentheses in $-2 + 5^2$ to make the value nine. Explain which number you squared.
][
+ A pair of negative fours gives sixteen. A negative sign outside the square gives $-16$. The two cubed expressions both give $-64$. With a negative base one negative factor remains unpaired in the cube.
+ The first has nine negative pairs and is positive. The second has nine pairs and one negative left, so it is negative. The last has a minus outside a positive power and is negative.
+ In the first expression subtract inside the parentheses. Squaring $-4$ gives sixteen. In the second, square five first to get 25. Then $1 - 25 = -24$.
+ Three factors of $-2/5$ give $-8/125$. Four factors of $-0.2$ can be paired into $0.04 times 0.04 = 0.0016$.
+ Start with $2^2 = 4$ in the first. The remaining steps give $30 div 5 times 4 - 7 = 6 times 4 - 7 = 17$. In the second, start with $5 times 2 = 10$. Then $30 div 10 + 4 = 3 + 4 = 7$.
+ In the first expression $2^2 = 4$, so the result is $3^4 = 81$. The second squares nine and also gives 81. But $3^(2^3) = 3^8 = 6561$ while $(3^2)^3 = 9^3 = 729$. The matching values with twos do not justify changing the grouping.
+ Write $(-2 + 5)^2$. The sum in parentheses is three, so the square is nine.
]

#let factors(a,counts,colors,step:23pt)={
  let fills=()
  for (i,n) in counts.enumerate(){fills+=(colors.at(i),)*n}
  let data=()
  for (i,c) in fills.enumerate(){
    if i>0{data.push(box(width:15pt,align(center+horizon,[$times$])))}
    data.push(box(width:step,height:step,fill:c,radius:3pt,align(center+horizon,a)))
  }
  grid(columns:data.len(),align:center+horizon,..data)
}

= Join powers of the same base

A stage light can be switched on or off. With two lights there are four settings. Each setting of the first light can be paired with either setting of the second.

#let lights(states,w:20pt)=grid(columns:states.len(),gutter:4pt,..states.clusters().map(
  x=>circle(radius:w/2,stroke:1pt+ink,fill:if x=="1"{gold}else{ink})))
#plate[
  #grid(columns:4,column-gutter:21pt,row-gutter:6pt,align:center,
    lights("00"),lights("01"),lights("10"),lights("11"),
    [Both off],[Right on],[Left on],[Both on])
][Gold means on. Changing the left light and changing the right light give different settings.]

With three lights there are $2^3 = 8$ settings. Make two independent banks, one with two lights and one with three. For each of the four settings of the first bank, there are eight choices on the second. The combined count is $4 times 8 = 32$.

== Count the same choices another way

There are five lights in all. Each has two possible settings. The total is also $2^5 = 32$. The two counts describe the same choices.
$ 2^2 times 2^3 = 2^5 $

#plate[
  #factors([2],(2,3),(blue,gold),step:29pt)
][The first power contributes two factors. The second contributes three. Multiplying joins the two groups.]

We did not need to know that 32 was the answer before joining the factors. Two copies and three copies give five copies of the same factor. That observation works even when the powers are too large to expand conveniently.

== A rule, and why it works

Use letters $m$ and $n$ for positive whole numbers, and $a$ for the base. The power $a^m$ supplies $m$ factors of $a$. The power $a^n$ supplies $n$ more. The product is a string of $m+n$ factors, each equal to $a$.

#idea[Multiplication with a common base][
  $ a^m times a^n = a^(m+n) $
  Keep the base and add the counts of factors. For now the exponents are positive whole numbers. The base may be positive, negative or zero.
]

#worked[Three groups of factors][
  Simplify $5^4 times 5 times 5^2$. The middle five is $5^1$. The total count is $4 + 1 + 2 = 7$. The expression is $5^7$. Our reasoning also shows why changing the order of these groups gives the same answer.
]

The rule includes $0^2 times 0^3 = 0^5$. Every positive whole power of zero contains a factor of zero and has value zero. It also covers $(-3)^2 times (-3)^3 = (-3)^5$. The five negative factors leave a negative result.

== The bases must agree

In $2^3 times 5^2$ there are three factors of two and two of five. The total of five factors tells us the length of the product. A power with that exponent would need all five factors to match.

#plate[
  #factors([2],(3,),(blue,))
  #v(4pt)
  #factors([5],(2,),(gold,))
][A different base contributes a different kind of factor. Here the two groups can be paired into tens with one two left over.]

Two pairs of $2 times 5$ make two factors of ten. The extra two gives $2 times 10 times 10 = 200$. Grouping the factors is useful even when the common-base rule cannot be applied directly.

#pagebreak(weak:true)
== Addition asks a different question

A light board has two alternative panels. The operator chooses one panel and sets its lights. A panel choice counts as part of the setting. One panel has two lights and the other has three.

#worked[Either panel, or both?][
  When choosing one panel, there are four possibilities on the smaller panel and eight on the larger. The total is $2^2 + 2^3 = 4 + 8 = 12$.

  When setting both panels independently, each of the four possibilities can be paired with eight. The total is $2^2 times 2^3 = 2^5 = 32$. Only the product joins the strings of factors.
]

#practice[
+ Write $7^2 times 7^5$ as one power. Explain your exponent by counting factors.
+ Simplify $3 times 3^4 times 3^2$. Check the value by multiplying 3, 81 and 9.
+ Find the missing positive whole exponent in $6^3 times 6^n = 6^8$. How do you know it is unique?
+ Compare $(-2)^3 times (-2)^4$ with $2^3 times 2^4$. Give the sign and value of each.
+ A student writes $4^2 + 4^3 = 4^5$. Check both sides and suggest an operation that would make the equation true.
+ Two boards have four and three lights. How many settings use both boards independently? How many use exactly one board if the board choice is recorded? Include the all-off setting on each board.
+ Simplify $2^4 times 5^3$ by pairing factors. How many factors remain unpaired? Use the same idea on $2^6 times 5^8$.
][
+ Two sevens and five more sevens give seven factors of seven. The product is $7^(2+5) = 7^7$.
+ The first factor has exponent one. Add $1 + 4 + 2 = 7$, giving $3^7$. The check is $3 times 81 times 9 = 243 times 9 = 2187$.
+ The total number of sixes must be eight. Three are present already, leaving $n = 5$. Each extra factor of six strictly increases a positive power, so no other positive whole exponent gives the same value.
+ The first gives $(-2)^7 = -128$ because seven is odd. The second gives $2^7 = 128$ because all its factors are positive.
+ The sum is $16 + 64 = 80$. The right side is $4^5 = 1024$. Changing addition to multiplication gives $4^2 times 4^3 = 4^5$ by joining two and three factors.
+ Both boards give $2^4 times 2^3 = 2^7 = 128$ settings. Choosing one gives $2^4 + 2^3 = 16 + 8 = 24$. The all-off settings on different chosen boards count separately.
+ Three pairs of two and five make three tens with one two left. The result is $2 times 1000 = 2000$. The second product gives six tens and two fives left. Its value is $25 times 1000000 = 25000000$.
]

= Raise a whole group to a power

Each of three lights can be set to one of four colors. Every light is set separately. The total number of color patterns is $4 times 4 times 4 = 4^3$. Suppose two switches per light select the colors, with a different color for each pair of on and off settings. How many patterns do all six switches give?

#plate[
  #grid(columns:3,column-gutter:15pt,row-gutter:7pt,align:center,
    [Light A],[Light B],[Light C],
    factors([2],(2,),(blue,)),factors([2],(2,),(gold,)),factors([2],(2,),(coral,)))
][Each light contributes two factors of two. Three independent lights contribute three groups of two factors.]

Each group has value $2^2 = 4$. Three copies of that group multiply to give
$ (2^2)^3 = 2^2 times 2^2 times 2^2 = 2^6 = 64. $

We can check by choosing colors directly. Four options on each of three lights give $4^3 = 64$ settings.

== Two different jobs for exponents

When one power is raised to another power, the inner exponent counts the size of a group. The outer exponent counts how many such groups occur as factors. The total number of factors is the group size times the number of groups.

#idea[Power of a power][
  For positive whole numbers $m$ and $n$,
  $ (a^m)^n = a^(m n). $
  There are $n$ copies of $a^m$, each containing $m$ factors of $a$. Side by side, the letters $m n$ mean $m times n$.
]

#worked[Distinguish a product from a power][
  Compare $3^4 times 3^2$ with $(3^4)^2$. The first joins four factors to two factors, giving $3^6$. The second joins two full groups of four factors, giving $3^8$. That is two extra factors of three, so the second result is nine times the first.
]

== Raise a product

How should we expand $(2 times 5)^3$? The entire product is the base. Repeat it as a factor three times. Adjacent pairs of parentheses also indicate multiplication.
$ (2 times 5)^3 = (2 times 5)(2 times 5)(2 times 5) $

Use the fact that multiplying in a different order gives the same product. Move the three twos together and the three fives together.

#plate[
  #grid(columns:1,row-gutter:7pt,align:center,
    grid(columns:11,column-gutter:3pt,align:center+horizon,
      ..range(11).map(i=>if calc.odd(i){[$times$]}else if calc.rem(i,4)==0{
        box(width:23pt,height:23pt,fill:blue,radius:3pt,align(center+horizon,[2]))
      }else{
        box(width:23pt,height:23pt,fill:gold,radius:3pt,align(center+horizon,[5]))
      })),
    [$arrow.b$],
    grid(columns:3,column-gutter:7pt,align:center+horizon,
      factors([2],(3,),(blue,)),[$times$],factors([5],(3,),(gold,))))
][The order of the six factors has changed. Their counts have stayed the same.]

The result is $2^3 times 5^3 = 8 times 125 = 1000$. In general, each group contributes one factor $a$ and one factor $b$. After $n$ groups, each appears $n$ times.
$ (a b)^n = a^n b^n $

This rule can also save work in the other direction. In $4^5 times 25^5$, pair each four with a 25. The result is $100^5$, which is one followed by ten zeros.

== Raise a quotient

A fraction used as a repeated factor has one numerator and one denominator in each copy. For example,
$ (3/5)^3 = 3/5 times 3/5 times 3/5 = (3^3)/(5^3) = 27/125. $
Thus $(a/b)^n = a^n/b^n$ when $b$ is nonzero and $n$ is a positive whole number. We have multiplied the numerators together and the denominators together.

#pagebreak(weak:true)
== What goes wrong with a sum?

A square with side $3 + 2$ has area $5^2 = 25$. If we square the separate lengths and add them we get $3^2 + 2^2 = 13$. Where are the missing twelve units of area?

#plate[
  #squares(5,w:119pt,palette:(x,y)=>if x < 3 and y < 3{blue}else if x>=3 and y>=3{gold}else{coral})
][The blue square has nine cells and the gold square has four. The two rectangles each have six cells.]

Both rectangles count too. Expanding $(3+2)(3+2)$ gives $3 times 3 + 3 times 2 + 2 times 3 + 2 times 2$. The two middle products are the missing rectangles. Squaring a sum includes the cross products.

#practice[
+ Write $(5^2)^4$ and $5^2 times 5^4$ as single powers. Explain the difference.
+ Write $8^4$ as a power of two and $9^3$ as a power of three.
+ Find $2^6 times 5^6$ without calculating either power separately.
+ Calculate $(-3/4)^3$ and $(0.2 times 15)^2$. Use the grouping that keeps the arithmetic short.
+ A student writes $(2 times 7)^3 = 2 times 7^3$. Which factors are missing? By what factor is the correct answer larger?
+ Draw a square of side $4 + 1$. Use it to explain the gap between $(4+1)^2$ and $4^2 + 1^2$. What is the gap for side $n+1$?
+ Which is greater, $4^9$ or $8^6$? Justify your answer without writing either as a long whole number.
][
+ The first has four copies of two factors, giving $5^8$. The second has two factors followed by four more, giving $5^6$. The groups have been combined in different ways.
+ Because $8 = 2^3$, the first becomes $(2^3)^4 = 2^12$. Since $9 = 3^2$, the second becomes $(3^2)^3 = 3^6$.
+ Pair six twos with six fives. Each pair gives ten. The result is $(2 times 5)^6 = 10^6 = 1000000$.
+ Cube the numerator and denominator of the fraction. Three negative factors give $-27/64$. In the second expression, multiply $0.2 times 15 = 3$ first. Then $3^2 = 9$.
+ The student included only one two. Three copies of the product need three twos. The missing two factors multiply to four, so the correct value is four times the proposed value.
+ The big square has area 25. The smaller squares have total area $16 + 1 = 17$. Two strips, each four by one, account for the gap of eight. With side $n+1$, the strips are each $n$ by one, giving a gap of $2n$.
+ Write $4^9 = (2^2)^9 = 2^18$ and $8^6 = (2^3)^6 = 2^18$. They are equal because both count eighteen factors of two.
]

= Divide powers and meet zero

A display board has $3^5$ small lights in all. A strip carries $3^2$ lights. How many full strips would supply the same number of lights? Dividing the total by the count on a strip gives $3^5 div 3^2$.

#plate[
  #grid(columns:2,column-gutter:11pt,row-gutter:7pt,align:left+horizon,
    [Total],factors([3],(2,3),(gold,blue),step:26pt),
    [Per strip],factors([3],(2,),(gold,),step:26pt))
][The first two factors above form exactly the product on the lower row. Their quotient is one. Three factors remain.]

Factor the total as $3^2 times 3^3$. Dividing by $3^2$ undoes the multiplication by $3^2$. The result is $3^3 = 27$ strips. Check that $27 times 9 = 243$ lights.

== Cancel equal factors

If $a$ is nonzero, dividing a factor $a$ by another factor $a$ gives one. This is called *canceling*. If $m$ and $n$ are positive whole numbers with $m>n$, there are $n$ matching pairs in the quotient $a^m/a^n$. The top still has $m-n$ factors.
$ (a^m)/(a^n) = a^(m-n) $

#worked[Cancel before calculating][
  The quotient $7^13 div 7^10$ would involve two large numbers. Cancel ten sevens from the numerator against the ten in the denominator. The result is $7^(13-10) = 7^3 = 343$.
]

== What if no factors remain?

Divide $5^3$ by itself. This is $125 div 125 = 1$. Following the exponent subtraction pattern gives $5^(3-3)$, or $5^0$. The only choice that keeps this pattern consistent is $5^0 = 1$.

#plate[
  #table(columns:6,inset:6pt,align:center+horizon,
    [Power],[$5^4$],[$5^3$],[$5^2$],[$5^1$],[$5^0$],
    [Value],[625],[125],[25],[5],[1])
][To decrease the exponent by one, divide by five at every step. The step from five to one is just like the others.]

#idea[The zero exponent][
  For every nonzero base $a$, define $a^0 = 1$. Then $a^m div a^n = a^(m-n)$ still works when $m=n$. The product rule works too, because multiplying by $a^0$ leaves every value unchanged.
]

The exponent zero also describes our original picture before its first split. We start with one square. Each step multiplies the count by four, so the count after zero steps is $4^0 = 1$. If the starting picture contained seven squares, the count after zero steps would be $7 times 4^0 = 7$.

== Keep the base and the exponent apart

Compare $0^5$, $5^0$ and $0^0$. Five factors of zero give $0^5 = 0$. A nonzero base with exponent zero gives $5^0 = 1$. We have not assigned a value to $0^0$. The reasoning above would require dividing a power of zero by itself, which would mean dividing by zero.

In this book we leave $0^0$ undefined. When using the zero-exponent rule, check the value inside any parentheses first.

#worked[Which number is zero?][
  Calculate $(2 - 5)^0$. The base is $-3$, which is nonzero. The result is one. In $(5 - 5)^2$ the base is zero and the exponent is positive, giving zero. The expression $(5 - 5)^0$ is the excluded case.
]

#pagebreak(weak:true)
== Cancel only factors

Consider $(3^4 + 3^2)/3^2$. Both terms in the numerator contain $3^2$ as a factor. To cancel it, first write the entire numerator as one product.
$ (3^4 + 3^2)/(3^2) = (3^2 (3^2 + 1))/(3^2) = 3^2 + 1 = 10 $

Canceling the denominator against just the second term and writing $3^4 + 1$ would leave the first term undivided. Check with ordinary numbers. The original expression is $(81 + 9)/9 = 10$.

#practice[
+ Find $6^8 div 6^6$ and $9^4 div 9^4$. Explain the difference in the number of factors left.
+ Compare $(-5)^0$, $-5^0$, $0^5$ and $(1-1)^0$. State which expression is excluded and why.
+ Simplify $(2^3 times 2^5)/2^4$ as one power, then evaluate it.
+ A display begins with five dots. Each minute every dot becomes three dots. Write a count involving a power for minute zero and for minute four. How many times as many dots are there at minute four as at minute two?
+ Find $8^5 div 4^6$ by changing both bases to powers of two.
+ Explain why subtracting the exponents in $6^4 div 3^2$ immediately would be a mistake. Use the product rule for powers to calculate correctly.
+ Simplify $(5^5 - 5^3)/5^3$. Show the full factor you cancel and check with ordinary numbers.
][
+ Six factors cancel from eight, giving $6^2 = 36$. In the second quotient all four pairs cancel and give factors of one. The result is $9^0 = 1$.
+ Negative five is a nonzero base, so $(-5)^0 = 1$. The outside negative in $-5^0$ gives $-1$. Five factors of zero give zero. The last expression is $0^0$, left undefined because dividing out zero factors would involve division by zero.
+ The numerator joins three factors to five, giving $2^8$. Cancel four pairs to leave $2^4 = 16$.
+ The count is $5 times 3^0 = 5$ at the start and $5 times 3^4 = 405$ after four minutes. At minute two it is $5 times 3^2 = 45$. Divide $405 div 45 = 9$, matching two additional factors of three.
+ Write $8^5 = 2^15$ and $4^6 = 2^12$. Cancel twelve twos to leave $2^3 = 8$.
+ The bases differ. Write $6^4 = (2 times 3)^4 = 2^4 times 3^4$. Cancel two factors of three. The quotient is $2^4 times 3^2 = 16 times 9 = 144$.
+ Factor the top as $5^3 (5^2 - 1)$. Cancel the whole factor $5^3$ to leave $25 - 1 = 24$. Check $(3125 - 125)/125 = 3000/125 = 24$.
]

= Below the zero exponent

A copy machine can enlarge a drawing by a factor of two or reduce it by a factor of two. Call the original width one unit. Two enlargements lead to four units. What happens if we begin at the original and take two reductions?

#plate[
  #grid(columns:3,column-gutter:11pt,row-gutter:7pt,align:left+horizon,
    [Action],[Width in units],[Drawing],
    [Double twice],[$2^2 = 4$],rect(width:164pt,height:19pt,fill:blue,stroke:.7pt+ink),
    [Double once],[$2^1 = 2$],rect(width:82pt,height:19pt,fill:blue,stroke:.7pt+ink),
    [Original],[$2^0 = 1$],rect(width:41pt,height:19pt,fill:gold,stroke:.7pt+ink),
    [Halve once],[$2^(-1) = 1/2$],rect(width:20.5pt,height:19pt,fill:coral,stroke:.7pt+ink),
    [Halve twice],[$2^(-2) = 1/4$],rect(width:10.25pt,height:19pt,fill:coral,stroke:.7pt+ink))
][Read down the width column. Each decrease of one in the exponent divides the width by two. The same pattern continues past zero.]

The value $2^(-2)$ is positive. The negative sign belongs to the exponent and tells us to reverse the multiplication. Starting from one, divide by two twice.

== The reciprocal

Two numbers whose product is one are *reciprocals*. For a nonzero number $b$, its reciprocal is $1/b$. For example, the reciprocal of eight is one eighth and the reciprocal of $2/3$ is $3/2$.

#idea[Negative integer exponents][
  If $a$ is nonzero and $n$ is a positive whole number, define
  $ a^(-n) = 1/(a^n). $
  This gives $a^n times a^(-n) = 1 = a^0$, so opposite exponents undo each other.
]

== More factors on the bottom

We can now divide powers in either order. In $3^2 div 3^5$, cancel two factors of three from both numerator and denominator. Three factors remain in the denominator.
$ (3^2)/(3^5) = 1/(3^3) = 3^(-3) = 1/27 $

This agrees with subtracting the exponents, $2 - 5 = -3$. If the denominator has more factors than the numerator, subtraction records exactly how many remain downstairs.

#worked[Deal with the sign of the base][
  Compare $(-2)^(-3)$ and $(-2)^(-4)$. Write each as a reciprocal. The first denominator is $(-2)^3 = -8$, so the first result is $-1/8$. The second denominator is $(-2)^4 = 16$, so the second result is $1/16$. The odd or even count of negative factors still determines the sign.
]

For $-2^(-4)$ the leading minus is outside the power, giving $-1/16$. For $0^(-4)$ we would need $1/0^4$, which requires division by zero. Never use zero as the base of a negative power.

== A fractional base

A negative exponent can produce a value above one. The number $2/3$ is between zero and one. Its reciprocal is larger than one. Square that reciprocal to get
$ (2/3)^(-2) = 1/((2/3)^2) = 1/(4/9) = 9/4. $

You can flip the base and then use a positive exponent. Repeating the reciprocal multiplies its top and bottom separately, giving exactly the reciprocal of the original power.

== Do the earlier rules still work?

For nonzero bases, the exponent rules extend to all integers, meaning the whole numbers and their negatives. If only the second exponent is negative, multiplying by $a^(-n)$ means dividing by $a^n$. This subtracts $n$ from the first exponent, just as adding $-n$ does.

#worked[Two negative exponents][
  Write both as reciprocals and combine the denominators.
  $ 5^(-2) times 5^(-3) = 1/(5^2 times 5^3) = 1/(5^5) = 5^(-5) $
  In general the two positive powers below the bar join their factor counts. Putting the result back above the bar gives the sum of the two negative exponents.
]

To divide by $a^n$, multiply by its reciprocal $a^(-n)$. Adding $-n$ subtracts $n$, even when $n$ is negative. For instance $2 - (-3) = 2 + 3 = 5$.

A negative outer exponent takes the reciprocal of the whole inner power. Thus $(3^(-2))^(-3)$ is the reciprocal of three copies of $3^(-2)$ multiplied together. Those three copies give $3^(-6)$, so the final result is $3^6$. The product of the exponents is $(-2) times (-3) = 6$, as expected.

#practice[
+ Evaluate $4^(-2)$, $10^(-3)$ and $(-5)^(-1)$ as fractions.
+ Find $2^4 div 2^7$ by canceling and by subtracting exponents. Check that both give the same result.
+ Which is greater, $2^(-3)$ or $3^(-2)$? Compare their denominators.
+ Simplify $(3/4)^(-2)$ and $(1/2)^(-4)$. Explain why both answers exceed one.
+ A student writes $6^(-2) = -36$. Correct the value. Give a different expression using 6 and 2 that really does equal $-36$.
+ Find $7^(-3) div 7^(-5)$ and $(2^(-3))^2$. Explain why the first exceeds one and the second does not.
+ Which of $0^3$, $0^(-3)$, $(-1)^(-3)$ and $(4-4)^0$ have values under our definitions? Evaluate every allowed expression.
][
+ Take the reciprocals of sixteen, a thousand and negative five. The values are $1/16$, $1/1000$ and $-1/5$.
+ Cancel four twos from the top and bottom to leave three twos below. That is $1/8$. Subtracting gives $2^(4-7) = 2^(-3) = 1/8$.
+ The first is $1/8$ and the second is $1/9$. An eighth of a whole is larger than a ninth of the same whole, so $2^(-3) > 3^(-2)$.
+ Flip the two fractions and use the positive exponents. The values are $(4/3)^2 = 16/9$ and $2^4 = 16$. Both reciprocals used as bases are greater than one.
+ The negative exponent takes the reciprocal of $6^2$. It gives $1/36$. Put a minus outside the power instead to get $-6^2 = -36$.
+ Subtract the negative exponent, $-3 - (-5) = 2$. The first value is $7^2 = 49$. In the second, multiply exponents to get $2^(-6) = 1/64$. Only that expression leaves its factors below the fraction bar.
+ Three zero factors give $0^3 = 0$. The reciprocal of $(-1)^3$ is $-1$, so $(-1)^(-3) = -1$. The expression $0^(-3)$ requires division by zero. The final one gives $0^0$, left undefined here.
]

= Find the side from the area

A square light panel contains 49 equal lamps, one in each square of a grid. There are as many rows as columns, with no gaps. How many lamps lie along one side?

#plate[
  #grid(columns:3,column-gutter:14pt,row-gutter:6pt,align:center+bottom,
    squares(6,w:72pt),squares(7,w:84pt),squares(8,w:96pt),
    [$6^2 = 36$],[$7^2 = 49$],[$8^2 = 64$])
][The area is known. Search for a side length whose square gives that area.]

The answer is seven. The *square root* sign $sqrt(49)$ asks for the nonnegative number whose square is 49. Here $sqrt(49) = 7$. A length must be nonnegative, so the picture singles out the positive choice.

== The square root and an equation

The equation $x^2 = 49$ asks for all numbers whose square is 49. Negative seven works too, since $(-7) times (-7) = 49$. The equation therefore has two solutions, $7$ and $-7$. The symbol $sqrt(49)$ names just seven.

#worked[Find the root of a square][
  Start with $-5$. Squaring gives 25. Taking the square root of 25 gives five, so $sqrt((-5)^2) = 5$. Starting with $5$ gives the very same result. The square loses the sign of the starting number.
]

For any real number $x$, the value $sqrt(x^2)$ equals the distance of $x$ from zero, called its *absolute value* and written $abs(x)$. In particular $sqrt(0) = 0$. A negative number has no real square root because squaring a real number always gives a nonnegative product.

#pagebreak(weak:true)
== Roots between whole numbers

A square stage has area 20 square meters. Since $4^2 < 20 < 5^2$, the side is between four and five meters. Test decimals to narrow the interval.

#plate[
  #table(columns:3,inset:6pt,align:center+horizon,
    [Trial side],[Square],[Compare with 20],
    [4.4],[19.36],[Below],
    [4.5],[20.25],[Above],
    [4.47],[19.9809],[Below],
    [4.48],[20.0704],[Above])
][Larger positive side lengths give larger squares. The last two rows trap the answer within one hundredth of a meter.]

We have $4.47 < sqrt(20) < 4.48$. Which is nearer? The midpoint is 4.475. Square it to decide which half of the interval contains the root.
$ 4.475^2 = 20.025625 $

The midpoint's square exceeds twenty, so $sqrt(20)$ lies below the midpoint. To the nearest hundredth the length is 4.47 meters. Write $sqrt(20) approx 4.47$. Keep $sqrt(20)$ as the exact value if later calculations depend on it.

#worked[Why the square test works][
  For any two lengths with $0 <= a < b$, the square of side $b$ contains the square of side $a$ and some extra area. Thus $a^2 < b^2$. Every trial length with a square too small lies below the required length.
]

#pagebreak(weak:true)
== Cube roots

A cube holds 125 unit cubes. What is its edge length? Now we need three matching factors. Since $5 times 5 times 5 = 125$, the answer is five. Write $root(3,125) = 5$. The small 3 tells us to undo cubing.

#plate[
  #grid(columns:3,column-gutter:19pt,row-gutter:7pt,align:center+bottom,
    cube(2,w:52pt),cube(3,w:78pt),cube(5,w:130pt),
    [$root(3,8) = 2$],[$root(3,27) = 3$],[$root(3,125) = 5$])
][The number inside the root counts small cubes. The answer counts the number along one edge.]

An actual edge cannot be negative, but a number can have a negative cube. The real cube root of $-64$ is $-4$ because $(-4)^3 = -64$. Positive numbers have positive cube roots, negative numbers have negative cube roots and zero has cube root zero.

#practice[
+ Find $sqrt(81)$, $sqrt(144)$ and $sqrt(0.09)$. Check every answer by squaring.
+ Solve $x^2 = 36$ and $x^2 = 0$ for real $x$. How many solutions does each have?
+ Evaluate $sqrt((-8)^2)$ and $-sqrt(8^2)$. Explain the different signs.
+ Between which neighboring whole numbers does $sqrt(70)$ lie? Find the nearest tenth by comparing with a midpoint.
+ A square has area 12 square meters. Test 3.46 and 3.47 as possible sides. State a pair of bounds for the exact side.
+ Find $root(3,216)$ and $root(3,-1/8)$. Does $sqrt(-1/8)$ have a real value?
+ A learner claims $sqrt(9 + 16) = sqrt(9) + sqrt(16)$. Compare both sides and use the areas of squares to explain the problem.
][
+ The roots are nine, twelve and 0.3. Check $9^2 = 81$, $12^2 = 144$ and $0.3^2 = 0.09$. All three roots are nonnegative.
+ Both $6$ and $-6$ square to 36, so the first equation has two solutions. Only zero squares to zero, giving one solution for the second.
+ The first expression gives $sqrt(64) = 8$. The second takes the negative of that root, giving $-8$. A minus inside a square disappears in the product. The outside minus remains.
+ The squares of eight and nine are 64 and 81, so the root lies between eight and nine. Next $8.3^2 = 68.89$ and $8.4^2 = 70.56$. The midpoint gives $8.35^2 = 69.7225$, below seventy. The root is above 8.35 and rounds to 8.4.
+ The trial squares are $3.46^2 = 11.9716$ and $3.47^2 = 12.0409$. Thus $3.46 < sqrt(12) < 3.47$ in meters.
+ Six cubed gives 216. Three copies of $-1/2$ give $-1/8$, so that cube root is $-1/2$. There is no real square root of a negative number.
+ The left side is $sqrt(25) = 5$. The right is $3 + 4 = 7$. A square of side seven has area 49, including two extra three-by-four rectangles beyond the two smaller squares. Adding the two areas alone gives only 25.
]

= Half a step in the exponent

The powers $9^0 = 1$ and $9^1 = 9$ sit one exponent step apart. Suppose we want a value halfway along in the *exponent*. Two equal multiplication steps should then take us from one to nine. What positive multiplier would work?

#plate[
  #grid(columns:5,column-gutter:10pt,row-gutter:7pt,align:center+horizon,
    [$9^0$],[$arrow.r$],[$9^(1/2)$],[$arrow.r$],[$9^1$],
    [1],[$limits(arrow.r.long)^(times 3)$],[3],[$limits(arrow.r.long)^(times 3)$],[9])
][From one to three and then from three to nine, both multipliers are three. The changes by addition are different.]

Halfway by addition would be five, since one plus four and five plus four give two equal additions. But equal exponent steps ask for equal *multiplication* factors. Three is the positive number whose square is nine. We define $9^(1/2) = sqrt(9) = 3$.

== Why take a root?

Start with a positive base $a$. For the product law to keep working, two copies of $a^(1/2)$ multiplied together must give $a^(1/2+1/2) = a^1$. The positive square root does exactly that. Three copies of $a^(1/3)$ must give $a$, so we use the positive cube root.

#idea[Fractional exponents in this lesson][
  Use a positive base $a$ and a positive whole number $n$. The number $a^(1/n)$ is the positive $n$th root of $a$, written $root(n,a)$. It is the positive number whose $n$th power equals $a$.
]

For example, $16^(1/4) = 2$ because $2^4 = 16$. You can find a fourth root by taking two square roots. For 16 the first gives four and the next gives two. Squaring that answer twice takes you back to sixteen.

== Read both parts of the fraction

What does $27^(2/3)$ mean? Split the exponent into two copies of one third. Each copy gives a cube root. Multiply the two cube roots together.
$ 27^(2/3) = 27^(1/3) times 27^(1/3) = 3 times 3 = 9 $

#plate[
  #table(columns:4,align:center+horizon,inset:6pt,
    [Base],[Exponent],[First take],[Then compute],
    [27],[$2/3$],[$root(3,27)=3$],[$3^2=9$],
    [16],[$3/4$],[$root(4,16)=2$],[$2^3=8$],
    [25],[$3/2$],[$sqrt(25)=5$],[$5^3=125$])
][The denominator tells which root to take. The numerator tells which integer power to apply to that root.]

In symbols the rule is $a^(m/n) = (root(n,a))^m$. For a negative numerator, use the reciprocal as usual. For example,
$ 8^(-2/3) = 1/(8^(2/3)) = 1/((root(3,8))^2) = 1/4. $

#worked[Root first or power first?][
  Evaluate $16^(3/4)$ by taking the fourth root first. We get $2^3 = 8$. Raising sixteen to the third power first gives 4,096. Its fourth root is also eight, since $8^4 = 4096$.

  Let $b$ stand for the positive fourth root of sixteen. Then $(b^3)^4 = (b^4)^3 = 16^3$. So $b^3$ is the positive fourth root of $16^3$. The same argument works with any positive base and positive whole exponents.
]

== Why equivalent fractions work

Does $16^(2/4)$ give the same result as $16^(1/2)$? One method gives $2^2 = 4$ and the other gives $sqrt(16) = 4$. This is no accident.

Imagine a full step split into four equal multiplication steps. Taking two of them twice gives all four. The product from two steps must therefore be the positive square root. We have simply regrouped the smaller steps.

#plate[
  #table(columns:6,align:center+horizon,inset:6pt,
    [Exponent],[0],[$1/4$],[$2/4$],[$3/4$],[1],
    [Value],[1],[2],[4],[8],[16])
][A quarter step multiplies by two. A half step multiplies by four. The two routes reach the same value.]

Suppose each of $n$ steps is split into $k$ smaller ones with positive multiplier $r$. Then $(r^k)^n = r^(n k) = a$, so $r^k$ is the positive $n$th root of $a$. There is only one such root. A larger positive factor repeated $n$ times gives a larger product. Thus $k$ small steps do exactly what one original step did.

== Combine fractional powers

Use a common denominator for the exponents. Each fraction then counts steps of the same size, so multiplication adds their counts. For instance,
$ 64^(1/2) times 64^(1/3) = 64^(3/6+2/6) = 64^(5/6). $

A sixth step uses the factor two, since $2^6 = 64$. Five steps give $2^5 = 32$. Check directly with $sqrt(64) times root(3,64) = 8 times 4 = 32$.

Our positive-base choice matters. The real cube root of $-8$ exists, but an even root of a negative number has no real value. Rules using equivalent fractional exponents need extra care with negative bases. Use the root notation directly for a question such as $root(3,-8)$.

#practice[
+ Evaluate $36^(1/2)$, $125^(1/3)$ and $81^(1/4)$. Check by raising each result to a whole power.
+ Find $8^(2/3)$ and $64^(2/3)$. What operation is the same in both?
+ Find $25^(-3/2)$ and $(27/8)^(2/3)$. Use fractions for exact answers.
+ Write $sqrt(7)$ and $(root(3,5))^4$ with fractional exponents. Write $11^(2/5)$ using a root.
+ A student thinks $16^(1/2) = 8$ because half of sixteen is eight. Use the product law to test eight and give the correct result.
+ Evaluate $81^(3/4) div 81^(1/2)$ by subtracting the exponents. Check by finding the two values separately.
+ Show that $32^(2/5)$ and $32^(4/10)$ agree without approximating the tenth root. Explain how the smaller steps group together.
][
+ The answers are six, five and three. Check $6^2 = 36$, $5^3 = 125$ and $3^4 = 81$. Each is positive.
+ Take the cube root and square it in both cases. The cube roots are two and four. Their squares are four and sixteen.
+ Take the square root of 25 to get five. Cube and take the reciprocal to get $1/125$. The cube root of $27/8$ is $3/2$. Squaring gives $9/4$.
+ A square root is a half power, so the first is $7^(1/2)$. The second uses four copies of a cube root, giving $5^(4/3)$. A denominator of five gives $(root(5,11))^2$ for the last one.
+ Two half powers must multiply to give $16^1 = 16$. But $8 times 8 = 64$. The correct positive factor is four, since $4 times 4 = 16$.
+ Subtract $3/4 - 1/2 = 1/4$, leaving $81^(1/4) = 3$. Separately the numerator is $3^3 = 27$ and the denominator is nine. The quotient is $27 div 9 = 3$.
+ The fifth root of 32 is two, so $32^(2/5) = 2^2 = 4$. Two tenth steps give one fifth step. Four tenth steps make two such pairs and therefore have value $2 times 2 = 4$.
]

= Ten and the place-value system

The digit 6 appears three times in 606.06. What is the value of each copy? The digits look identical, but each occupies a different place. The place values themselves are powers of ten.

#plate[
  #table(columns:6,inset:6pt,align:center+horizon,
    [Hundreds],[Tens],[Ones],[$.$],[Tenths],[Hundredths],
    [$10^2$],[$10^1$],[$10^0$],[$.$],[$10^(-1)$],[$10^(-2)$],
    [6],[0],[6],[.],[0],[6])
][The ones place has exponent zero. Moving one place left multiplies the unit by ten. Moving one place right divides it by ten.]

The first 6 means six hundreds. The middle one means six ones and the last means six hundredths. Put the contributions together.
$ 606.06 = 6 times 10^2 + 6 times 10^0 + 6 times 10^(-2) $

== Count steps from the ones place

Positive powers of ten are easy to write in ordinary digits. Every multiplication by ten adds one zero to a whole power of ten. The number $10^6$ is 1,000,000, a one followed by six zeros.

For negative powers, the 1 moves to the right of the decimal point. The exponent counts steps from the ones place. In $10^(-4) = 0.0001$, the 1 is the fourth digit after the point. There are only three zeros between the point and the 1.

#worked[Read a long decimal][
  The number 0.000007 has a 7 in the sixth decimal place. It means seven millionths, or $7 times 10^(-6)$. Multiplying by $10^6$ must give seven because the two exponents cancel.
]

#pagebreak(weak:true)
== Shift the value of every digit

Multiplying by $10^3$ raises every place value by three powers of ten. The decimal point separates ones and tenths throughout. Each digit takes a new position relative to it.

#plate[
  #table(columns:3,inset:7pt,align:center+horizon,
    [Start],[Factor],[Result],
    [3.42],[$10^3$],[3,420],
    [3.42],[$10^(-2)$],[0.0342],
    [0.048],[$10^2$],[4.8],
    [560],[$10^(-3)$],[0.56])
][For a negative exponent, divide by the matching positive power of ten. Predict the direction of the change before placing any zeros.]

#worked[Follow one digit][
  In 0.048 the digit 4 counts hundredths. Multiplying by 100 turns those hundredths into ones. The digit 8 moves from thousandths to tenths. In powers of ten,
  $ (4 times 10^(-2) + 8 times 10^(-3)) times 10^2 $
  $ = 4 times 10^0 + 8 times 10^(-1) = 4.8. $
]

== Scientific notation

A panel contains 6,400,000 tiny dots. We can write this as $64 times 10^5$ or $6.4 times 10^6$. Both are correct. A standard choice makes numbers easier to compare.

#idea[One nonzero digit before the point][
  In *scientific notation*, write a positive number as $c times 10^n$, where $1 <= c < 10$ and $n$ is an integer. The number $c$ is the coefficient. For a negative quantity, put a minus sign in front of its positive magnitude.
]

For the panel, the standard choice is $6.4 times 10^6$. Moving from 6.4 to the original number takes six places to the left for every digit, so the exponent is positive six. The coefficient 64 would exceed the allowed range.

#pagebreak(weak:true)
== Small numbers use the same form

Write 0.00052 in scientific notation. Start with 5.2. To get back to the original, the 5 must move from ones to the fourth place after the point. That requires division by $10^4$.
$ 0.00052 = 5.2 times 10^(-4) $

A small positive number still has a *positive coefficient*. The negative exponent tells how small the place value is. Zero itself has no coefficient between one and ten that would work, so we write zero directly.

#worked[Compare by size][
  Which is greater, $9.8 times 10^(-5)$ or $1.1 times 10^(-4)$? The second has the greater exponent. Check by giving them the same power of ten.
  $ 1.1 times 10^(-4) = 11 times 10^(-5) $
  Eleven of these tiny units exceed 9.8 of them. For positive numbers in scientific notation, compare exponents first. If they are equal, compare coefficients.
]

#practice[
+ Expand 4,005.08 as a sum of nonzero digits times powers of ten.
+ Write $10^7$, $10^(-3)$ and $6 times 10^(-5)$ in ordinary notation.
+ Find $0.031 times 10^4$ and $72.5 times 10^(-3)$. Describe the new place of the 3 or the 7.
+ Write 85,900,000, 0.00603 and 7.2 in scientific notation.
+ Rewrite $47 times 10^6$ and $0.083 times 10^(-2)$ in scientific notation without changing the values.
+ Put $4 times 10^(-3)$, $3.9 times 10^(-2)$, $8 times 10^(-4)$ and $4.1 times 10^(-3)$ in increasing order.
+ A learner writes $0.000081 = 8.1 times 10^(-4)$ after counting four zeros. Find the mistake and give a multiplication check.
][
+ The digits 4, 5 and 8 occupy the thousands, ones and hundredths places. The expansion is $4 times 10^3 + 5 times 10^0 + 8 times 10^(-2)$.
+ Seven zeros follow one in 10,000,000. Moving the 1 three places right from ones gives 0.001. Moving 6 five places right gives 0.00006.
+ In the first, 3 begins in hundredths. Four places left take it to hundreds, giving 310. In the second, 7 begins in tens. Three places right take it to hundredths, giving 0.0725.
+ Put just one nonzero digit before the point. The answers are $8.59 times 10^7$, $6.03 times 10^(-3)$ and $7.2 times 10^0$. The last coefficient already has the right size.
+ Divide 47 by ten and increase the exponent by one, giving $4.7 times 10^7$. Multiply 0.083 by 100 and decrease the exponent by two, giving $8.3 times 10^(-4)$.
+ Compare exponents $-4$, $-3$ and $-2$, then order the two coefficients with exponent $-3$. The order is $8 times 10^(-4) < 4 times 10^(-3) < 4.1 times 10^(-3) < 3.9 times 10^(-2)$.
+ Four zeros after the point put the 8 in the fifth place. Use $8.1 times 10^(-5)$. Check that $0.000081 times 100000 = 8.1$.
]

= Calculate in scientific notation

A studio displays a grid of dots 3,000 columns wide and 2,000 rows tall. How many dots should appear? There are two factors even before we use scientific notation. Each can be expressed as a small number of thousands.

#plate[
  #grid(columns:3,column-gutter:8pt,row-gutter:6pt,align:center,
    ..range(6).map(i=>squares(10,w:67pt,palette:(x,y)=>if calc.even(i){blue}else{gold})))
][Each small square stands for 100 rows of 100 dots. A block ten squares across and ten down therefore represents 1,000 rows of 1,000 dots.]

Each large block has $10^3 times 10^3 = 10^6$ dots. There are six blocks, giving six million dots altogether. We can recover the same grouping directly from the arithmetic.
$ (3 times 10^3)(2 times 10^3) = (3 times 2) times 10^(3+3) = 6 times 10^6 $

== Multiply and adjust

Group the coefficients and multiply the powers of ten separately. Then check the coefficient of the result. If it reaches ten or more, express the number using a larger power of ten.

#worked[Count all the frames][
  One frame contains $6 times 10^6$ dots. A sequence shows $2.5 times 10^2$ frames. The total number of dots counted across all frames is
  $ (6 times 2.5) times 10^(6+2) = 15 times 10^8. $
  Use $15 = 1.5 times 10$ to bring the coefficient into range. The final count in scientific notation is $1.5 times 10^9$. Dividing the coefficient by ten goes with multiplying the power of ten by ten.
]

== Divide and adjust

A row of printed dots is $4.8 times 10^(-1)$ meter long. Each dot and its spacing occupy $2 times 10^(-4)$ meter. The number of positions across the row is a quotient of two lengths.

#worked[Compare using powers of ten][
  Divide the coefficients to get $4.8 div 2 = 2.4$. Subtract the exponents in the same order as the division.
  $ (-1) - (-4) = 3 $
  The quotient is $2.4 times 10^3 = 2400$. Check by multiplication. A row of 2,400 positions at 0.0002 meter each measures 0.48 meter.
]

What if the coefficient comes out less than one? In $(3 times 10^8) div (6 times 10^3)$ it is one half. The answer $0.5 times 10^5$ equals $5 times 10^4$. Multiplying the coefficient by ten now goes with lowering the exponent by one.

#plate[
  #table(columns:3,inset:6pt,align:center+horizon,
    [First result],[Adjust coefficient],[Standard form],
    [$15 times 10^8$],[$div 10$],[$1.5 times 10^9$],
    [$0.5 times 10^5$],[$times 10$],[$5 times 10^4$],
    [$32 times 10^(-6)$],[$div 10$],[$3.2 times 10^(-5)$])
][In the last row, increasing the exponent from negative six to negative five makes the place value ten times as large.]

== Add quantities with matching units

Imagine two stacked sheets. Their thicknesses are $3.2 times 10^(-4)$ meter and $7 times 10^(-5)$ meter. These are counts of different powers of ten. Before adding them, count both in the same unit.
$ 3.2 times 10^(-4) = 32 times 10^(-5) $
$ 32 times 10^(-5) + 7 times 10^(-5) = 39 times 10^(-5) $

In scientific notation the combined thickness is $3.9 times 10^(-4)$ meter. Check the size by adding 0.00032 and 0.00007. Adding the exponents here would give a power far smaller than either thickness, which cannot be right for a sum of positive thicknesses.

== Estimate before trusting a result

A printer places $1.98 times 10^3$ dots along one edge and $3.01 times 10^3$ along the other. Round the coefficients to two and three to estimate the product. The result should be about six million.

#worked[Use a second check][
  The exact coefficient product is $1.98 times 3.01 = 5.9598$. Add the exponents to get $5.9598 times 10^6$ dots. The estimate and exact answer agree in size. A result such as $5.9598 times 10^5$ would be about a tenth of the estimate.
]

#practice[
+ Calculate $(4 times 10^3)(7 times 10^5)$. Write the result in scientific notation.
+ Calculate $(6 times 10^(-4))(5 times 10^2)$. Check by writing the result as an ordinary decimal.
+ Divide $8.4 times 10^7$ by $2.1 times 10^(-2)$. Explain the sign of the exponent in the quotient.
+ Divide $1.2 times 10^(-5)$ by $4 times 10^3$. Adjust the coefficient if necessary.
+ Add $8.2 times 10^6$ and $4.5 times 10^5$. Then subtract the smaller from the larger. Show the shared power of ten.
+ A display has $1.92 times 10^3$ columns and $1.08 times 10^3$ rows. Estimate the total number of dots before finding the exact count.
+ One piece of ribbon has length $6 times 10^(-2)$ meter. Another measures $4 times 10^1$ millimeters. Express their combined length in meters using scientific notation. Use 1,000 millimeters per meter.
][
+ Multiply four by seven to get 28. The powers give $10^(3+5) = 10^8$. The product $28 times 10^8$ becomes $2.8 times 10^9$.
+ Multiply to get $30 times 10^(-2) = 3 times 10^(-1)$. This is 0.3. In ordinary decimals $0.0006 times 500 = 0.3$.
+ The coefficients give $8.4 div 2.1 = 4$. The exponent is $7 - (-2) = 9$. Dividing by a hundredth multiplies by a hundred, so the power of ten increases. The result is $4 times 10^9$.
+ The coefficients give $1.2 div 4 = 0.3$. Subtract the exponents to get $-5 - 3 = -8$. The quotient $0.3 times 10^(-8)$ becomes $3 times 10^(-9)$.
+ Write the second number as $0.45 times 10^6$. Add or subtract 0.45 from 8.2. The sum is $8.65 times 10^6$ and the difference is $7.75 times 10^6$.
+ Rounding the coefficients to two and one suggests about two million. The exact product is $1.92 times 1.08 times 10^6 = 2.0736 times 10^6$, or 2,073,600 dots.
+ Divide forty millimeters by 1,000 to get 0.04 meter, or $4 times 10^(-2)$ meter. Add the first length to obtain $10 times 10^(-2) = 1 times 10^(-1)$ meter.
]

#let growthgraph()={
  let lines=""
  for i in range(6){
    let x=str(12+80*i)
    lines+="<path d='M"+x+" 12V268'/>"
  }
  for i in range(5){
    let y=str(12+64*i)
    lines+="<path d='M12 "+y+"H412'/>"
  }
  let d="<path d='M12 12V268H412' stroke='#18343d' stroke-width='3' fill='none'/>"
  for i in range(6){
    let x=12+80*i
    let p=268 - 8*calc.pow(2,i)
    let q=268 - 8*(1+3*i)
    d+="<circle cx='"+str(x)+"' cy='"+str(p)+"' r='8' fill='#00645f'/>"
    d+="<rect x='"+str(x - 6)+"' y='"+str(q - 6)+"' width='12' height='12' stroke='#aa3a22' stroke-width='3' fill='none'/>"
  }
  let s="<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 424 280'><g stroke='#b4c7c6' stroke-width='2'>"+lines+"</g>"+d+"</svg>"
  grid(columns:2,column-gutter:2pt,row-gutter:4pt,align:center+horizon,
    [],[Lights],
    grid(columns:1,rows:(32pt,)*5,align:right+horizon,[32],[24],[16],[8],[0]),
    image(bytes(s),format:"svg",width:212pt,alt:"Lamp counts at steps zero through five. Doubling gives 1, 2, 4, 8, 16 and 32. Adding three gives 1, 4, 7, 10, 13 and 16."),
    [],grid(columns:(40pt,)*6,align:center,[0],[1],[2],[3],[4],[5]),
    [],[Step])
}

= Add each time or multiply?

Two light displays start with one lamp each. At every step, the first display doubles its number of lamps. The second display adds three lamps. Which will have more lamps after two steps? Which will have more after five?

#plate[
  #table(columns:7,inset:6pt,align:center+horizon,
    [Step],[0],[1],[2],[3],[4],[5],
    [Double],[1],[2],[4],[8],[16],[32],
    [Add three],[1],[4],[7],[10],[13],[16])
][Start at the column marked 0. It records the starting display. A step counts a change.]

After two steps the second display leads by three lamps. After five steps the first has twice as many as the second. Look for the first step where doubling pulls ahead.

#plate[
  #growthgraph()
][A filled circle marks doubling. A hollow square marks adding three. The symbols share the starting point and separate on the next step.]

At step four the first display has sixteen lamps and the second thirteen. From then on the first adds at least sixteen lamps at each step while the second adds just three. The lead can only grow.

== Two rules for the same step number

Let $n$ be the number of complete steps since the start. After $n$ doublings, the first display has $2^n$ lamps. The second has its starting lamp plus $n$ groups of three, or $1 + 3n$.

#worked[Predict step ten][
  Ten doublings from one give $2^10 = 2^5 times 2^5 = 32 times 32 = 1024$. One step earlier there were only $1024 div 2 = 512$ lamps. Step ten is the first to pass a thousand. The other display has $1 + 3 times 10 = 31$ lamps.
]

When a quantity changes by multiplying by the same positive factor at equal steps, we call the pattern *exponential*. With a starting amount $A$ and a factor $b$, the amount after $n$ steps is
$ A times b^n. $

At step zero we get $A times b^0 = A$. Each new step contributes one more factor of $b$. A factor greater than one produces growth for a positive starting amount. A factor between zero and one produces decay.

== Shrink the length

A copy starts at 96 centimeters wide. Every new version is half as wide as the one before. The copies are drawn with their left edges aligned.

#plate[
  #grid(columns:2,row-gutter:5pt,column-gutter:8pt,align:left+horizon,
    [96 cm],rect(width:228pt,height:13pt,fill:blue,stroke:.6pt+ink),
    [48 cm],rect(width:114pt,height:13pt,fill:blue,stroke:.6pt+ink),
    [24 cm],rect(width:57pt,height:13pt,fill:blue,stroke:.6pt+ink),
    [12 cm],rect(width:28.5pt,height:13pt,fill:blue,stroke:.6pt+ink))
][The first bar is the original. The fourth bar follows three halvings. Its width is one eighth of the original width.]

The width after $n$ reductions is $96 times (1/2)^n$. This can also be written $96 times 2^(-n)$. After five reductions it measures $96 div 32 = 3$ centimeters. A sixth reduction would leave 1.5 centimeters. The ideal calculation always gives a positive width.

#pagebreak(weak:true)
== Repeat a percentage change

A drawing starts 50 cm wide. Each copy is $20%$ wider than the last. Percent means per hundred, so multiply the width by $1 + 20/100 = 1.2$.

#plate[
  #table(columns:4,inset:6pt,align:center+horizon,
    [Step],[Width before],[Increase],[Width after],
    [1],[50],[10],[60],
    [2],[60],[12],[72],
    [3],[72],[14.4],[86.4])
][The increase in centimeters grows as the base width grows.]

After three steps the width is $50 times 1.2^3 = 86.4$ cm. Adding a fixed ten centimeters three times would give eighty.

#practice[
+ For the lamp displays, compare the counts at steps six and eight. How much does the lead grow between those steps?
+ A display starts with four dots and triples at every step. Write a rule for step $n$. Find the number after five steps and explain why the exponent is five.
+ A machine shrinks a sixty-four-centimeter pattern to one quarter of its previous width each step. When does the width first reach one centimeter?
+ A strip starts 120 centimeters long. Each new version is $10%$ shorter than the previous version. Write the multiplier and find the length after three reductions.
+ A sequence begins 12, 18, 27, 40.5. Test whether a fixed addition or a fixed multiplication links the entries. Predict the next term if the same rule continues.
+ A game begins with 500 points. One rule adds 100 points per round. Another increases the current score by $20%$ per round. Compare the scores after one round and after three rounds.
+ A doubling pattern shows 384 dots after seven steps. Find its starting number. How many dots were there after four steps?
][
+ Step six gives $2^6 = 64$ and $1 + 3 times 6 = 19$, a lead of 45. Step eight gives $2^8 = 256$ and $1 + 3 times 8 = 25$, a lead of 231. The lead grows by $231 - 45 = 186$.
+ The rule is $4 times 3^n$. The starting four is already present at step zero. Five separate triplings give $4 times 3^5 = 4 times 243 = 972$ dots.
+ Each step divides by four. The lengths are 64, 16, 4 and 1 centimeters. It takes three reductions, matching $64 times (1/4)^3 = 1$.
+ Keeping ninety percent means multiplying by 0.9. The three lengths are 108, 97.2 and 87.48 centimeters. Check $120 times 0.9^3 = 120 times 0.729 = 87.48$.
+ The differences are 6, 9 and 13.5, which vary. The successive quotients are $18/12 = 27/18 = 40.5/27 = 1.5$. Continue the multiplication to get $40.5 times 1.5 = 60.75$.
+ Both give 600 points after one round because one fifth of 500 is 100. After three rounds the first gives $500 + 3 times 100 = 800$. The second gives $500 times 1.2^3 = 864$. The later percentage increases act on more points.
+ Undo seven doublings by dividing $384 div 2^7 = 384 div 128 = 3$. The count after four steps was $3 times 2^4 = 48$. Three more doublings of 48 recover 384.
]

= Add a pattern of powers

You have one red tile, three gold tiles, five blue tiles and seven green tiles. Is there a quick way to count them all? Try fitting each color along the outside of the square made by the earlier colors.

#plate[
  #let ring(x,y)=(coral,gold,blue,olive).at(calc.max(x,y))
  #grid(columns:4,column-gutter:14pt,row-gutter:7pt,align:center+bottom,
    ..range(1,5).map(n=>squares(n,w:n*24pt,palette:ring)),
    [1],[$1+3$],[$1+3+5$],[$1+3+5+7$])
][Each new color completes a larger square. Read the side length to find the total without adding the colors separately.]

The four groups fill a four-by-four square, giving sixteen tiles. Each time we enlarge a square of side $n$ by one unit, the extra row, column and corner take $2n+1$ new tiles. These are exactly the successive odd numbers.

== A rule for every size

Start with one. Each new odd number completes the next square. The first $n$ odd numbers therefore add to $n^2$. The last odd number needed to make a square of side $n$ is $2(n-1)+1$, which is $2n-1$.
$ 1 + 3 + 5 + dots + (2n-1) = n^2 $

Start at one and add two to get each new term. Stop as soon as you reach $2n-1$. For $n=1$ the entire sum is just one. The picture explains why the rule works for any positive whole number of terms.

#worked[End at 39][
  To count the odd numbers from one to 39, solve $2n-1=39$. Add one to give $2n=40$ and divide by two to get $n=20$. Their sum is $20^2 = 400$. Check the count by pairing each odd number with the next even number. The pairs through forty number twenty.
]

== Now double each group

A strip of paper has groups of one, two, four and eight squares along it. Instead of growing by two squares, each new group is twice as long as the previous one. What total length do those four groups reach?

#plate[
  #grid(columns:1,align:left,row-gutter:8pt,
    grid(columns:4,gutter:0pt,
      ..(1,2,4,8).enumerate().map(((i,n))=>rect(width:n*19pt,height:26pt,fill:(coral,gold,blue,olive).at(i),stroke:.7pt+ink,align(center+horizon,str(n))))),
    grid(columns:16,gutter:0pt,..range(16).map(i=>rect(width:19pt,height:18pt,stroke:.55pt+ink,fill:if i==15{white}else{blue})) ))
][The four groups cover fifteen of the sixteen boxes below. One more square would reach the next power of two.]

The sum $1 + 2 + 4 + 8$ is fifteen, one less than sixteen. Add the next group of sixteen and you get 31, one less than 32. Why does the gap always stay at one?

== Double the whole sum

Let $S$ name the total through sixteen. Doubling the total doubles each of its terms. Line up the equal terms in the two rows.

#plate[
  #table(columns:7,inset:6pt,align:center+horizon,stroke:none,
    fill:(x,y)=>if x>=2 and x<=5 and y < 2{wash},
    [$2S$],[],[2],[4],[8],[16],[32],
    [$S$],[1],[2],[4],[8],[16],[],
    table.hline(stroke:1pt+ink),
    [$2S-S$],[$-1$],[0],[0],[0],[0],[32])
][Subtract the second row from the first. All shaded terms match. Only 32 from the top and one from the bottom survive.]

The difference $2S-S$ is just $S$, so the answer is $32-1=31$. If the last term had been $2^n$, the doubled row would have ended with $2^(n+1)$. The first row's unmatched term is always the next power of two. The second row always begins with one.
$ 1 + 2 + 2^2 + dots + 2^n = 2^(n+1) - 1 $

== A different multiplier

A sum of terms with a fixed multiplier from one term to the next is a *geometric sum*. To try the method again, start with one and multiply by four each time. The first four terms are $1,4,16,64$.

Let $T$ be their sum. Multiply every term by four to align each term with its next neighbor. Which two end terms will survive the subtraction?

#worked[One square becomes four][
  $ T = 1 + 4 + 16 + 64 $
  $ 4T = 4 + 16 + 64 + 256 $
  Subtract the original from the new row. We get $4T-T = 256-1$, so $3T = 255$. Divide by three to get $T=85$. Check directly with $1+4+16+64 = 85$.
]

With four as the multiplier, the difference is *three* copies of the original sum. This is why the doubling shortcut needs a change. For all powers of four from $4^0$ through $4^n$, multiply the sum by four, subtract the original and divide by three. The result is
$ 1 + 4 + dots + 4^n = (4^(n+1)-1)/3. $

#practice[
+ Find the sum of the first twelve odd numbers. Which number ends the sum?
+ Add $1 + 3 + 5 + dots + 59$ using a square. Explain how you found the side length.
+ A student says $1 + 2 + 4 + dots + 64 = 64 - 1$. Find the missing step and calculate the correct answer.
+ Find the sum $1 + 2 + 2^2 + dots + 2^9$. How many terms are in the sum? What does the initial 1 represent?
+ Add $2^4 + 2^5 + dots + 2^8$ by first including the missing smaller powers, then removing them.
+ Use the multiply-and-subtract argument with multiplier three to find $1 + 3 + 9 + 27 + 81$. Why is a division by two needed?
+ A student builds stage zero through stage four of the square-splitting picture on separate cards. Find the number of smallest pieces on the last card and the total number of pieces across all five cards.
][
+ The sum is $12^2 = 144$. The final odd number is $2 times 12 - 1 = 23$. It completes the twelfth square.
+ Set $2n-1 = 59$. Then $2n=60$, giving $n=30$. The first thirty odd numbers fill a square with $30^2 = 900$ cells.
+ Double the last term first. The unmatched term in the doubled row is 128. Subtract one from that, giving $128 - 1 = 127$.
+ The terms run from $2^0$ through $2^9$, including both ends. That gives ten terms. The first is $2^0 = 1$. The total is $2^10 - 1 = 1023$.
+ The sum through $2^8$ is $2^9 - 1 = 511$. The unwanted sum through $2^3$ is $2^4 - 1 = 15$. Remove it to get $511 - 15 = 496$.
+ Let $T$ be the sum. Then $3T$ has terms 3, 9, 27, 81 and 243. Subtract $T$ to get $2T=243-1=242$. Since two copies remain, divide by two to get $T=121$.
+ The last card alone contains $4^4 = 256$ pieces. The five cards together contain $(4^5-1)/3 = 1023/3 = 341$. Check that the first four cards use 85 pieces, then add 256.
]

= Scale lengths, areas and volumes

A designer makes a model of a square light box, then enlarges every length by a factor of three. A side of the square top grows from two centimeters to six centimeters. How many small tops would fit over the enlarged top?

#plate[
  #grid(columns:2,column-gutter:20pt,row-gutter:6pt,align:center+bottom,
    squares(2,w:56pt,palette:(x,y)=>gold),
    squares(6,w:168pt,palette:(x,y)=>if calc.even(calc.floor(x/2)+calc.floor(y/2)){gold}else{blue}),
    [Two by two],[Six by six])
][Nine old tops fit in the new square. Each colored block is one old top. There are three across and three down.]

Each side triples. The area grows by a factor of $3^2=9$. Check with the actual measurements. The first area is four square centimeters and the new area is 36 square centimeters. Their quotient is nine.

== Any rectangular face

Let a rectangle have length $a$ and width $b$. A scale factor $k$ changes its sides to $k a$ and $k b$. Here and in the rest of this lesson all lengths and scale factors are positive. The old area is $a b$. The new area is
$ (k a)(k b) = k^2 a b. $

Two factors of $k$ appear because two independent lengths were scaled. For perimeter, each side is multiplied by $k$ and the sides are then added. That gives $k$ times the old perimeter. We measure a perimeter in length units, even though it goes around a two-dimensional shape.

== A third direction

Now build the entire box. Start with a cube of edge two centimeters. Tripling every edge gives a cube with edge six centimeters. In a single layer of old cubes we can fit nine. There are three layers.

#plate[
  #grid(columns:2,column-gutter:23pt,row-gutter:6pt,align:center+bottom,
    cube(1,w:54pt),cube(3,w:162pt,highlight:true),
    [One old box],[Twenty-seven old boxes])
][Each little block on the right represents a complete old box. The highlighted layer alone contains nine.]

The volume factor is $3^3 = 27$. For any rectangular box with lengths $a$, $b$ and $c$, the new volume is
$ (k a)(k b)(k c) = k^3 a b c. $

#worked[Find a length factor from a volume][
  A new storage box has the same proportions as an old box. Its volume is eight times as large. The length factor is a positive number whose cube equals eight. Take $root(3,8) = 2$. Each edge doubles. The area of the base grows by a factor of $2^2 = 4$.
]

If the boxes can have different proportions, the volume ratio alone leaves many possibilities. One box could be eight times as long but have the same width and height. The cube-root argument requires a single scale factor for all three lengths.

== Shrinking by a fraction

At one fifth of the original length in all directions, a model box has $(1/5)^2 = 1/25$ of each old face area and $(1/5)^3 = 1/125$ of the old volume.

#pagebreak(weak:true)
== Units are also scaled

A meter is $10^2$ centimeters. A square one meter on each side covers one square meter, or $(10^2)^2 = 10^4$ square centimeters. A cubic meter occupies $(10^2)^3 = 10^6$ cubic centimeters.

#plate[
  #table(columns:3,inset:6pt,align:center+horizon,
    [Measure],[One large unit],[Small units],
    [Length],[$1 "m"$],[$10^2 "cm"$],
    [Area],[$1 "m"^2$],[$10^4 "cm"^2$],
    [Volume],[$1 "m"^3$],[$10^6 "cm"^3$])
][Raise the conversion factor to the same power as the unit. The object stays the same size while the unit used to measure it changes.]

#worked[Convert a small volume][
  Multiply 0.0036 cubic meter by the conversion factor $10^6$ to get 3,600 cubic centimeters. Check using a block of sides 20, 15 and 12 centimeters. Its volume is $20 times 15 times 12 = 3600$ cubic centimeters.
]

#practice[
+ A square of side four centimeters is enlarged by a factor of five. Compare the old and new perimeters and areas.
+ Every edge of a cube doubles. By what factors do the area of one face, the total area of all six faces and the volume change?
+ Two rectangular pictures have the same proportions. One has 1.44 times the area of the other. Find the factor by which every length is scaled.
+ A model cube has $1/64$ of the original volume. Find the ratio of model edge to original edge and the fraction of original face area.
+ Convert 2.5 square meters to square centimeters and 12,000 cubic centimeters to cubic meters.
+ Use ten millimeters per centimeter to convert $0.4 "cm"^2$ to square millimeters and $0.4 "cm"^3$ to cubic millimeters.
+ A box changes from $2 times 3 times 5$ to $4 times 6 times 5$ in the same units. Does the volume grow eightfold? Explain.
][
+ Old and new sides are four and twenty centimeters. Perimeters are sixteen and eighty centimeters, a factor of five. Areas are sixteen and 400 square centimeters, a factor of $5^2 = 25$.
+ Each face grows by $2^2 = 4$. Adding six areas each four times as large makes the total surface area four times as large too. Volume uses three edge lengths, giving $2^3 = 8$.
+ Take the positive square root of 1.44. The factor is 1.2 because $1.2 times 1.2 = 1.44$. The same factor applies in both directions.
+ Since $(1/4)^3 = 1/64$, the length ratio is one to four. Each face covers $(1/4)^2 = 1/16$ of the original face.
+ Multiply 2.5 by $10^4$ for 25,000 square centimeters. Divide 12,000 by $10^6$ for 0.012 cubic meter. The volume conversion uses the length factor three times.
+ Area uses $10^2 = 100$ small units per square centimeter, so the count is forty square millimeters. Volume uses $10^3 = 1000$ per cubic centimeter, giving 400 cubic millimeters.
+ The first two lengths double and the last stays fixed. The volume factor is $2 times 2 times 1 = 4$. Check the volumes #box[$2 times 3 times 5 = 30$] and #box[$4 times 6 times 5 = 120$].
]

= The wall of lights

Return to the picture that began with one square. The art club will display every stage on its own square board. Each board is 1.6 meters on a side. At stage zero the whole board is one cell. At every new stage, each cell splits into four equal square cells. The boards are all the same size.

#plate[
  #grid(columns:3,column-gutter:10pt,row-gutter:7pt,align:center,
    pattern(0,w:98pt),pattern(1,w:98pt),pattern(2,w:98pt),
    [Stage 0],[Stage 1],[Stage 2],
    pattern(3,w:98pt),pattern(4,w:98pt),pattern(5,w:98pt),
    [Stage 3],[Stage 4],[Stage 5])
][Color is decoration. Every smallest cell on a board will get one reflective dot, a light that shines when a visitor points a flashlight at the display.]

== Set the limits

The club has a wall ten meters long and two meters high. The boards will hang in a single row in order, with a six-centimeter gap between neighboring boards. No gap is required beyond the first or last board. A cell needs a side of at least four centimeters so a dot and its plain margin can fit.

The club has 1,400 reflective dots. Once a dot goes on one board, it stays there. Find the highest stage the club can exhibit *together with all earlier stages*, and identify every limit that would prevent the next stage.

== Count in two directions

After each split the number of cells along one edge doubles. The total number over the square multiplies by four. These two observations give independent checks on the count.

#plate[
  #table(columns:4,inset:6pt,align:center+horizon,
    [Stage],[Per edge],[On the board],[Cell side in cm],
    [0],[1],[1],[160],
    [1],[2],[4],[80],
    [2],[4],[16],[40],
    [3],[8],[64],[20],
    [$n$],[$2^n$],[$(2^n)^2 = 4^n$],[$160 times 2^(-n)$])
][The total edge length is fixed. If the number along an edge doubles, every cell side must halve.]

#worked[Check one stage with area][
  On board three each cell has side twenty centimeters. Its area is $20^2 = 400$ square centimeters. Multiply by the 64 cells to get 25,600 square centimeters. That equals $160^2$, the area of the entire board. A smaller area per cell is balanced by more cells.
]

== Keep a second running total

The number on a single board is different from the number used on the wall so far. Through stage two the club uses $1+4+16 = 21$ dots. Through stage three it needs $21 + 64 = 85$. You can add one board at a time or use the geometric sum.

#plate[
  #grid(columns:4,column-gutter:12pt,row-gutter:6pt,align:center,
    [Stage],[$4^n$],[Used so far],[Dots left],
    [0],[1],[1],[1,399],
    [1],[4],[5],[1,395],
    [2],[16],[21],[1,379],
    [3],[64],[85],[1,315])
][Continue the table. For each new board, add its dot count to the running total. Subtract the running total from 1,400.]

== Measure the wall

Use the same unit for all the lengths. Each board takes 160 centimeters of wall and each gap takes six. Three boards have two gaps, one between the first two and one between the last two.

#plate[
  #grid(columns:3,column-gutter:3.225pt,row-gutter:5pt,align:center,
    pattern(0,w:86pt),pattern(1,w:86pt),pattern(2,w:86pt),
    [160 cm],[160 cm],[160 cm])
][The gap between one board and the next is six centimeters. Count the spaces between the boards to find the number of gaps.]

#worked[Three boards on the wall][
  The boards take $3 times 160 = 480$ centimeters and the gaps take $2 times 6 = 12$ centimeters. Together they take 492 centimeters. This fits in ten meters. Hanging just three boards would bring us up to stage two because the first board is stage zero.
]

== A second design

The club has also been offered sheets of stickers in four colors. It might let visitors select the color of each dot on a small sample board. To count possible designs, fix the board upright and assign each position a name. Two designs count as different whenever at least one named position changes color. All four colors are available at every position.

#plate[
  #grid(columns:2,column-gutter:17pt,row-gutter:5pt,align:center,
    squares(2,w:77pt,palette:(x,y)=>(gold,blue,olive,coral).at(x+2*y)),
    squares(2,w:77pt,palette:(x,y)=>(blue,gold,olive,coral).at(x+2*y)),
    [One arrangement],[A different arrangement])
][Only two positions changed, but the designs are different by the club's rule. Repeated colors are allowed too.]

For a board with just one position there are four designs. For two named positions there are $4 times 4 = 16$ choices. Each new position adds a factor of four because the same four colors can follow every previous selection.

== Your exhibition plan

Hand the club a table of the stages, a sketch showing the board and gap counts, and a short decision about where to stop. Include separate checks for dot supply, wall size and cell size. Finish with the color investigation for visitors.

#practice[
+ Complete the stage table for stages four, five and six. Give the cell count along an edge, the total cells and the side of each cell in centimeters. At which stage does the cell-size limit first fail?
+ For stage five, find the area of one cell in square centimeters and in square meters. Multiply by the number of cells to recover the full board area in square meters.
+ Find the total dots used through stage five by adding to 85. Check with the geometric sum. How many dots remain? What is the shortage if the club adds stage six?
+ How much wall length do all boards through stage five need? Check the height as well. Test the next stage and recommend the highest stage that meets every condition.
+ New dots come in packets of 64. If the club starts with no dots and buys packets for the recommended wall, how many packets must it buy? Show why one fewer fails.
+ In the color investigation, how many independent choices of color are made on stage one? How many possible designs does this give? Write the number of stage-two designs as a power of four and a power of two.
+ A student writes the number of designs on stage $n$ as $(4^4)^n$. Use stage zero to check the claim. Write a correct expression and identify the two different things counted by its exponents.
+ A camera stores a picture of every board as a grid of $2^10$ by $2^10$ dots. How many camera dots cover each cell on stage five if the grid lines match exactly? How many camera dots are stored altogether for the recommended wall? Give the total in scientific notation.
][
+ Double the edge count, square it for the cell count and divide 160 by the edge count for each cell side. Stage six first falls below four centimeters.
  #align(center,table(columns:4,inset:2pt,align:center+horizon,
    [Stage],[Per edge],[Cells],[Cell side in cm],
    [4],[16],[256],[10],
    [5],[32],[1,024],[5],
    [6],[64],[4,096],[2.5]))
+ Each stage-five cell covers $5^2 = 25$ square centimeters. Divide by $10^4$ to get 0.0025 square meter. Multiply $1024 times 0.0025 = 2.56$ square meters. Check with the board edge, $1.6^2 = 2.56$.
+ Through stage four the count is $85 + 256 = 341$. Through stage five it is $341 + 1024 = 1365$. The check is $(4^6-1)/3 = 4095/3 = 1365$. There are $1400 - 1365 = 35$ dots left. Stage six needs 4,096 more, so the shortage would be $4096 - 35 = 4061$ dots.
+ Stages zero through five need six boards and five gaps.
  #align(center,grid(columns:6,column-gutter:1.5pt,..range(6).map(n=>rect(width:40pt,height:40pt,fill:blue,stroke:.4pt+ink,align(center+horizon,str(n))))))
  They occupy $6 times 160 + 5 times 6 = 990$ centimeters, or 9.90 meters. The height is 1.6 meters, below two meters. Adding stage six gives $7 times 160 + 6 times 6 = 1156$ centimeters, too long. Stop at stage five. Stage six would exceed the wall length and dot supply, and its cells would be too small.
+ Twenty-one packets supply $21 times 64 = 1344$ dots, short of 1,365 by 21. Twenty-two packets supply 1,408 dots, leaving 43. Thus 22 is the least packet count.
+ Stage one has four positions, each with four choices. There are $4^4 = 256$ designs. Stage two has sixteen positions. Its design count is $4^16 = (2^2)^16 = 2^32$.
+ At stage zero $(4^4)^0 = 1$, but the single cell has four choices. Stage $n$ has $4^n$ cells and $4^(4^n)$ designs. The inner exponent counts rounds of splitting. The outer exponent counts cells to color.
+ At stage five $2^10 div 2^5 = 32$ camera dots fit along each cell edge, so each cell covers $32^2 = 1024$ dots. One picture takes $(2^10)^2 = 2^20 = 1048576$ dots. Six take $6 times 1048576 = 6291456$, or #box[$6.291456 times 10^6$] dots.
]
