#import "../press.typ": *
#show: course.with("fractions", 9, 12, [Can two quilt makers cover the same amount of cloth with different numbers of patches?])
#start[You can add, subtract, multiply and divide whole numbers, use a number line and count rows of squares.][You will measure with fractions, explain equivalent names, calculate with all four operations and design a quilt.]

#let leaf = rgb("#369083")
#let butter = rgb("#f6d89a")
#let clay = rgb("#cc6842")
#let pool = rgb("#cbe4e7")
#let light = rgb("#fff5e3")
#let blank = box(rect(width:14pt,height:14pt,radius:2pt,stroke:1pt+rust))
#let strip(n,a:0,b:0,w:264pt,h:22pt,shade:leaf,other:butter) = box(table(
  columns:n,inset:0pt,stroke:.9pt+ink,
  fill:(x,y)=>if x < a {shade}else if x < a+b {other}else{white},
  ..range(n).map(i=>box(width:w/n,height:h))))
#let bars(..data) = grid(columns:2,align:(right+horizon,left+horizon),
  column-gutter:11pt,row-gutter:10pt,..data.pos())
#let cloth(m,n,w:158pt,fill:(i,j)=>white,edge:.8pt+ink) = box(table(
  columns:n,inset:0pt,stroke:edge,fill:fill,
  ..range(m*n).map(i=>box(width:w/n,height:w/n))))
#let ftag(a,b) = $frac(#str(a),#str(b))$
#let path(n,units:1,marks:(),labels:(),scale:300pt,start:0) = {
  let count = n*units
  let dx=scale/count
  let svg=""
  for k in range(count+1) {
    let x=str(50+1000*k/count)
    let y=if calc.rem(k+start,n)==0{"8"}else{"23"}
    let h=if calc.rem(k+start,n)==0{"80"}else{"50"}
    svg+="<path d='M"+x+" "+y+"v"+h+"' stroke='#1f4450' stroke-width='5'/>"
    if k in marks {
      svg+="<circle cx='"+x+"' cy='48' r='17' fill='#ad4725' stroke='white' stroke-width='3'/>"
    }
  }
  let s="<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 1100 96'><path d='M50 48h1000' stroke='#1f4450' stroke-width='5'/>"+svg+"</svg>"
  let art=image(bytes(s),format:"svg",width:scale*1.1,alt:"A line with "+str(count)+" equal intervals, "+str(n)+" per unit."+(if marks.len()>0{" Marked positions in steps from the left endpoint are "+marks.map(str).join(", ")+"."}else{""}))
  grid(columns:1,align:center,row-gutter:2pt,art,
    grid(columns:(dx,)*(count+1),align:center+horizon,
      ..range(count+1).map(i=>{
        if labels.len()>0 {labels.at(i)}
        else if calc.rem(i+start,n)==0 {str(calc.floor((i+start)/n))}
        else {ftag(i+start,n)}
      })))
}
#let patch(n,a,w:84pt) = strip(n,a:a,w:w,h:19pt)
#let beads(n,a:0,split:0) = grid(columns:if split>0 {split}else{n},gutter:4pt,
  ..range(n).map(i=>circle(radius:5.5pt,fill:if i < a{leaf}else{white},stroke:1pt+ink)))

= What counts as one part?

Two quilt makers each use four pieces of cloth. On each panel one piece has a leaf pattern. A friend says “One piece out of four. The leaves cover one fourth of each panel.” Look closely before you agree.

#plate[
  #image("../art/fractions-quilt.svg",width:99%,alt:"Two panels, each with four pieces. The leaf piece on the left is one of four equal pieces. On the right it extends halfway across the whole panel.")
][The panels are the same size. The seams on the right make unequal pieces.]

== Choose the whole

Let one panel be the *whole*. In the left panel, four pieces of equal area fit together to cover the whole. Each piece is one fourth, also called one quarter.

In the right panel, the leaf piece stretches halfway across the full width. It reaches from top to bottom. It covers one half. Counting four pieces did not tell us how big any of them were.

#idea[Equal parts][
  To call each piece one fourth, all four must have the same size in the measurement you are using. With cloth we compare area. With ribbon we compare length.
]

== Try it with paper

Fold a strip of paper in half so the ends match. Fold it in half again. Open it. You should have four equal lengths. Shade three. Keep the fourth one blank.

#plate[
  #bars([One part],strip(4,a:1),[Three parts],strip(4,a:3))
][One equal length is a fourth. Three such lengths are three fourths.]

#worked[Read the fraction][
  Write three fourths as $3/4$. The bottom number, called the *denominator*, tells how many equal parts make one whole. The top number, called the *numerator*, tells how many of those parts you are counting.
  $ 3/4 = 1/4 + 1/4 + 1/4 $
  The unshaded length is another fourth. Four fourths make one whole.
]

A fraction with numerator 1, such as $1/4$ or $1/7$, is a *unit fraction*. Think of it as a small measuring unit. You can count one of that unit, two of it or many of it. You can count zero fourths too. Write $0/4 = 0$.

#pagebreak(weak:true)
== Equal size, different shape

Compare the area of the dark strip with the pale block. Count their squares.

#plate[
  #cloth(4,4,w:122pt,fill:(x,y)=>if y==0 {leaf}else if x < 2 and y < 3 {butter}else{white})
][One piece is a row of four squares. The other is a two-by-two block. Together they occupy eight of the sixteen squares.]

Each piece covers four squares. The whole has sixteen. Four groups of four make sixteen, so each piece covers one fourth of the whole. The empty space covers half.

== Keep the unit in sight

#plate[
  #bars([Long],strip(2,a:1,w:228pt),[Short],strip(2,a:1,w:114pt))
][Each strip has one half shaded. The shaded length depends on the whole strip.]

A half of a long ribbon can be longer than a half of a short one. Whenever you compare the actual lengths, check what you used as one whole.

#pagebreak(weak:true)
== When the whole changes

A long strip of cloth has four equal panels. You put a leaf pattern on two panels. Then someone cuts off the last, plain panel.

#plate[
  #bars([At first],strip(4,a:2,w:240pt),[After the cut],strip(3,a:2,w:180pt))
][Two patterned panels stay. Only the whole changes.]

#worked[Which fraction names the pattern?][
  Take the original strip as the whole. The pattern covers $2/4$ of that strip. Now use the shorter strip as the whole. The pattern covers $2/3$ of it.

  The pattern stays put. Which strip are you measuring against?
]

#practice[
+ Draw a rectangle with six equal columns. Shade two. Write the shaded and unshaded fractions.
+ In $5/8$, what is the unit fraction? How many copies do you count? How many more complete the whole?
+ A strip has three pieces with lengths two, two and four inches. Is each piece one third? What fraction of the strip is the longest piece?
+ A square has nine equal tiles. Mark two different shapes that each use three tiles. What fraction is each shape?
+ Uma eats half a six-slice loaf. Ben eats half a ten-slice loaf. All slices are the same size. Who eats more? By how many slices?
+ Make a strip with three dark panels and one plain panel, all equal. Sew one more equal plain panel on. Give the fraction that is dark before and after sewing.
][
+ Two of the six equal columns are shaded, so the shaded fraction is $2/6$. Four columns remain, giving $4/6$ unshaded. Together all six columns make a whole.
  #align(center)[#strip(6,a:2,w:156pt,h:15pt)]
+ The unit is $1/8$. Count five eighths. Each whole takes eight of these, so another $8 - 5 = 3$ eighths complete it.
+ The lengths differ, so the three pieces are unequal. They total eight inches. Two lengths of four inches would fill the strip. The longest piece is one half.
+ Try a row of three along the top and an L made of three tiles in a bottom corner. Each shape covers three of nine tiles. Three groups of three fit the whole, so each covers one third.
  #align(center)[#cloth(3,3,w:64pt,fill:(x,y)=>if y==0{leaf}else if x==0 or (x==1 and y==2){butter}else{white})]
+ Half of six is three. Half of ten is five. Since the slices are the same size, Ben eats two more slices. Both ate half of their own loaf.
+ Three of four equal panels are dark at first, so the fraction is $3/4$. After sewing, three of five are dark, so it is $3/5$. The dark section has stayed the same length.
]

= Measure on a line

A paper strip runs from 0 to 1 on a ruler. Fold the strip into four equal lengths. Line it up with the ruler again. Each fold marks a number.

#plate[
  #path(4)
][Four spaces fit between 0 and 1. The three folds give three new marks.]

== Count the spaces

A point on a number line tells how far you have gone from zero. Starting at zero, take one step of length $1/4$. The first mark is $1/4$. Take another quarter step to reach $2/4$. A third gets you to $3/4$.

#worked[Find a place for three fifths][
  Decide which length represents 1. Split that length into five equal spaces. Count three spaces from zero. Mark the endpoint of the third space.
]
#plate[
  #path(5,marks:(3,))
][Six marks make five equal spaces. The dot is at three fifths.]

If you count the zero mark as your first fifth, you will stop one step early. Touch zero before you begin. Say “one fifth” on the first landing.

#pagebreak(weak:true)
== Beyond the first whole

Tape two equal strips end to end. Give each strip three equal parts. Every step is now one third of a strip, even after you pass 1.

#plate[
  #path(3,units:2,marks:(5,))
][At three thirds you reach 1. At six thirds you reach 2.]

#worked[Five thirds][
  Starting at 0, count five thirds. The first three thirds fill one strip. Two more thirds take you to $5/3$, the marked point.
  $ 5/3 = 3/3 + 2/3 = 1 + 2/3 $
  The denominator stays three. It tells how many steps fit in *one* unit of length.
]

Fractions belong on the number line just as whole numbers do. The point $5/3$ is greater than 1 and less than 2. It is closer to 2 because it needs just one more third to reach 2.

== A ruler with missing labels

#plate[
  #path(4,units:2,marks:(3,6),labels:([0],[],[],[A],[1],[],[B],[],[2]))
][Keep using the same space size on both sides of the mark labeled 1.]

Between 0 and 1 there are four spaces. Point A is three spaces from 0, so it is at $3/4$. Point B is six spaces from 0. Its coordinate is $6/4$. To measure the distance from A to B, count the three spaces between them. The distance is $3/4$ unit.

#idea[Use one unit at a time][
  The denominator counts equal steps in one whole. The numerator counts the steps you take. The full line on the page may show less than one whole or more than one.
]

== Start away from zero

#plate[
  #path(5,start:1,marks:(2,4),labels:([$1/5$],[],[P],[],[Q],[$6/5$]))
][This window shows just part of a longer line. The left end is already one fifth from zero.]

The five spaces add five fifths. Every step is still one fifth. Point P is two steps after $1/5$, so it is at $3/5$. Point Q is four steps after $1/5$. Its value is $5/5$, or 1. Imagine a step back from the left end to find zero.

#practice[
+ Draw a line from zero to one. Mark sixths and put a dot at $4/6$. How many marks did you need, including both ends?
+ A line from zero to two has ten equal spaces. What does each space measure? What number is seven spaces from zero?
+ Start at $2/5$ and step forward three fifths. Where do you land? Go forward two more fifths.
+ A student says that the point two spaces after 1 on a line marked in thirds is $2/3$. Explain the mistake.
+ Draw a number line in quarters and find the distance from $1/4$ to $7/4$. Write it in quarters. Is it longer than one unit?
+ A number line has equally spaced marks. The second mark is $1/4$ and the sixth is $5/4$. What is the first mark? Explain using distances.
][
+ Six equal spaces require seven marks because two neighboring spaces share an endpoint. Starting at 0, place the dot on the fourth landing.
  #align(center)[#path(6,marks:(4,),scale:225pt)]
+ Each whole contains half of the ten spaces, so each step is one fifth. Seven steps take you to $7/5$, two fifths past 1.
+ From the second fifth, three more steps take you to $5/5 = 1$. Two more land at $7/5$.
+ The student counted only the two steps after 1. The trip from zero includes three thirds to reach 1 first. The point is $5/3$.
+ There are six quarter steps between the points. The distance is $6/4$ units, longer than one unit because four steps make a whole.
+ From the second to the sixth mark there are four spaces. The distance from $1/4$ to $5/4$ is four quarters. Each space is one quarter, so the first mark is one quarter before $1/4$, at zero.
]

= One number, two ways to write it

The sewing club has eleven strips, each one fourth of a yard long. Lay them end to end. How many complete yards can the club make? How much ribbon is left after that?

#plate[
  #grid(columns:3,column-gutter:6pt,align:center+horizon,
    patch(4,4),patch(4,4),patch(4,3))
][Four quarters fill a yard. The last yard is shown as a guide with one part empty.]

#worked[Group the fourths][
  Four fourths make one yard. Eight fourths make two. That leaves three fourths, so the ribbon is two and three fourths yards long.
  $ 11/4 = 2 + 3/4 = 2 thin frac(3,4) $
]

The last way of writing the number is a *mixed number*. It puts a whole number beside a fraction smaller than one. The two parts are added. Read $2 thin frac(3,4)$ as “two and three fourths.”

== Use whole-number division

An *improper fraction* has a numerator at least as large as its denominator. It names a number at least one, as long as the denominator is positive. The name tells you how the number is written. It is a useful form for calculating.

#plate[
  #table(columns:3, [Fifths],[Full groups of 5],[Leftover fifths],
    [9],[1],[4],[10],[2],[0],[11],[2],[1],[17],[3],[2])
][The last column must be less than five. Otherwise you could make another whole.]

To write $17/5$ as a mixed number, divide 17 by 5. Three fives make 15 and two are left. That means three wholes and two *fifths*, written $3 thin frac(2,5)$. The leftover units still have their original size.

If the remainder is zero, there is no extra fraction to write. For instance, $10/5 = 2$.

== Take the wholes apart

A label says $3 thin frac(1,6)$ yards. How many sixths is that? Draw three whole strips and one sixth of the next strip.

#plate[
  #grid(columns:4,column-gutter:6pt,patch(6,6,w:72pt),patch(6,6,w:72pt),
    patch(6,6,w:72pt),patch(6,1,w:72pt))
][Each full strip contains six sixths. There are eighteen sixths in three full strips.]

#worked[Count all in the same unit][
  Multiply three by six to get the number of sixths in the whole yards. Add the extra sixth.
  $ 3 thin frac(1,6) = (3 times 6 + 1)/6 = 19/6 $
]

You can use the same approach if the whole part is zero. Zero wholes and three fifths mean just $3/5$.

== A fraction is a division too

Five equal sheets of paper are shared equally by three artists. Give each one sheet first, then cut each of the other two sheets into thirds. Every artist gets one third from each, making one sheet and two thirds.

Or cut every sheet into thirds from the start. Give each artist one third of each sheet. That is five thirds apiece.
$ 5 div 3 = 5/3 = 1 thin frac(2,3) $

This reasoning works for any positive number of artists. A fraction bar can mean division. We need a nonzero denominator because division by zero has no defined value.

#practice[
+ Turn $9/4$ into a mixed number. Sketch the fourths.
+ Write $24/6$ and $25/6$ using whole numbers and any leftover part.
+ Express $4 thin frac(2,7)$ as a fraction with denominator seven. Check by dividing.
+ How many eighths are in $2 thin frac(5,8)$? How many more eighths are needed to reach three?
+ A cook shares eleven identical rolls equally among five people. Give the amount per person in two forms. Describe how to cut the last roll.
+ A student writes $16/3 = 4 thin frac(4,3)$. Is the value correct? Finish grouping it as a mixed number.
][
+ Make two sets of four quarters, using eight quarters. One remains. This gives $9/4 = 2 thin frac(1,4)$.
  #align(center)[#grid(columns:3,column-gutter:5pt,patch(4,4),patch(4,4),patch(4,1))]
+ Four groups of six use 24 sixths. Thus $24/6 = 4$. One more sixth gives $25/6 = 4 thin frac(1,6)$.
+ Four whole groups of seven give 28 sevenths. Two more make $30/7$. Dividing 30 by 7 gives four with remainder two, as required.
+ Two wholes give sixteen eighths. Add five to get 21 eighths. Three wholes need 24 eighths, so three more eighths are needed.
+ Give each person two rolls, using ten. Cut the last roll into five equal pieces. Each gets one piece. The share is $2 thin frac(1,5)$ rolls, also written $11/5$ rolls.
+ The value is correct if the right side means $4 + 4/3$. That is twelve thirds and four thirds. Three of the four extra thirds make one more whole. The mixed number is $5 thin frac(1,3)$.
]

= More seams, same amount

Cut two strips of equal length. Fold both into thirds. Shade the first two thirds of each strip. Leave the first strip open. Fold the second back into thirds, then fold the packet in half. Open it to see each third split into two equal parts.

#plate[
  #bars([$2/3$],strip(3,a:2),[$4/6$],strip(6,a:4),[$6/9$],strip(9,a:6))
][The shading ends in the same place. Count both the small parts in the whole and the small parts in the shaded length.]

#worked[Why two thirds is four sixths][
  Each of the three parts turns into two parts, so the entire strip has six parts. Each of the two shaded parts also turns into two, giving four shaded parts.
  $ 2/3 = (2 times 2)/(3 times 2) = 4/6 $
  The folds changed the count of parts but kept the shaded length.
]

The third strip shows what happens when you cut each original third into *three* equal pieces. Six ninths, four sixths and two thirds are *equivalent fractions*. They name the same number.

== Find a missing numerator

An instruction calls for $3/5$ of a sheet. Your sheet is already marked in twentieths. How many of those twentieths will you need?

#plate[
  #bars([$3/5$],strip(5,a:3),[Twentieths],strip(20,a:12))
][Every fifth contains four twentieths. Trace the first three groups of four.]

Think $5 times 4 = 20$. Each old part now counts as four of the smaller parts, so the shaded count must also multiply by four. The new numerator is $3 times 4 = 12$.

#idea[Keep the value][
  Multiply the numerator and denominator by the same positive whole number to make smaller parts. Divide both by the same positive common factor to join parts. Neither move changes the fraction's value.
]

Adding the same number on top and bottom can change the value. Begin with $1/2$. If you add one to both numbers you get $2/3$. Put both in sixths. One half covers three sixths, while two thirds covers four sixths. The added ones changed the value.

== Join parts to simplify

A pattern has 18 equal squares. Twelve are dark. To describe $12/18$ in *simplest form*, we want a numerator and denominator with no common whole-number factor greater than one.

#plate[
  #cloth(3,6,w:150pt,fill:(x,y)=>if y < 2{leaf}else{white})
][Treat each row of six squares as one part. There are three rows, and two of them are shaded.]

#worked[Find the largest group][
  The factors of 12 are 1, 2, 3, 4, 6 and 12. The factors of 18 are 1, 2, 3, 6, 9 and 18. The largest number on both lists is 6, the *greatest common factor*.
  $ 12/18 = (12 div 6)/(18 div 6) = 2/3 $
  Only 1 divides both 2 and 3, so we have finished.
]

You can also divide in stages. Divide top and bottom by two to get $6/9$. Divide by three to reach $2/3$. Both routes join the eighteen little squares into groups of six.

== How can we be sure?

Imagine you have divided both numbers by their greatest common factor. If another factor greater than one still divided both new numbers, you could join those groups again. You would have found a larger common factor of the original numbers. That would contradict the choice of the greatest one.

#practice[
+ Show $3/4$ in eighths and in twelfths. State how you split each original fourth.
+ Find a fraction equal to $5/6$ with denominator 30. Then find a fraction equal to $5/6$ with numerator 20.
+ Simplify $18/24$ by listing common factors. Try a second way using several smaller steps.
+ Are $14/21$ and $8/12$ equivalent? Show how to tell.
+ A student says $3/5 = 6/8$ because both numbers increased by three. Compare the fractions in fortieths.
+ If every piece of a strip is cut into five equal parts, a shaded section becomes $15/35$ of the strip. What fraction was written before the cuts? How do you know?
][
+ Cut each fourth into two to get $6/8$. Cut each fourth into three to get $9/12$. All three shaded lengths end together.
  #align(center)[#bars([$3/4$],strip(4,a:3,w:166pt,h:13pt),[$6/8$],strip(8,a:6,w:166pt,h:13pt),[$9/12$],strip(12,a:9,w:166pt,h:13pt))]
+ Six needs a factor of five to reach 30. Multiply both numbers by five to get $25/30$. The numerator five needs a factor of four to reach 20, so the other fraction is $20/24$.
+ The common factors of 18 and 24 are 1, 2, 3 and 6. Divide by six to get $3/4$. In smaller steps, first divide both by two for $9/12$, then by three for $3/4$.
+ Divide 14 and 21 by seven to get $2/3$. Divide 8 and 12 by four to get $2/3$ again. The fractions name the same number.
+ Multiply both parts of $3/5$ by eight to get $24/40$. Multiply both parts of $6/8$ by five to get $30/40$. The second fraction has six more fortieths.
+ Each original piece became five pieces. Divide 15 and 35 by five to find three shaded originals out of seven. The fraction was $3/7$.
]

= Which fraction is farther along?

You and a friend are reading copies of the same book. You have read five eighths and your friend has read three eighths. Who is farther along?

#plate[
  #bars([You],strip(8,a:5),[Friend],strip(8,a:3))
][The parts have the same size. Two extra eighths put you farther along.]

The sign $>$ means “greater than” and the sign $<$ means “less than.” With the same denominator, compare the counts. Five eighths is greater than three eighths, so $5/8 > 3/8$.

== Same count, different widths

Now compare $3/4$ with $3/7$. Each counts three parts. Which kind of part is larger?

#plate[
  #bars([$3/4$],strip(4,a:3),[$3/7$],strip(7,a:3))
][One fourth is wider than one seventh of the same strip. Three copies keep that order.]

When the positive numerators match, the fraction with the smaller denominator is larger. More equal parts in one whole means a smaller unit fraction. Counting the same number of those smaller parts gives a smaller total.

== Use a landmark

Halfway is a helpful landmark. Look at $5/12$ and $4/7$. For the first fraction, half of twelve is six. Five twelfths falls short of half a whole. For sevenths it is less obvious where halfway lies.

#worked[Double the amount][
  Double four sevenths to make eight sevenths. That is more than one whole. Two copies of a half would be exactly one whole. So $4/7$ must be greater than one half.
  $ 5/12 < 1/2 < 4/7 $
]

You can compare a fraction with one half by doubling its numerator and comparing the result with its denominator. If the doubled numerator equals the denominator, you have found a half.

== Make equal steps

What if both fractions are greater than one half? Compare $3/4$ and $5/6$. We need to count parts of the same size.

#plate[
  #bars([$3/4$],strip(4,a:3),[$9/12$],strip(12,a:9),
    [$10/12$],strip(12,a:10),[$5/6$],strip(6,a:5))
][Four and six both divide twelve. In twelfths, the gap is easy to see.]

A *common denominator* gives both fractions the same unit. Cut each fourth in three and each sixth in two. Then compare nine twelfths and ten twelfths. The second fraction is greater by one twelfth.

#worked[The product always gives a choice][
  To compare $4/5$ and $5/7$, use $5 times 7 = 35$ parts. Split every fifth into seven and every seventh into five.
  $ 4/5 = 28/35 quad 5/7 = 25/35 $
  Four fifths is greater. The numerators 28 and 25 came from multiplying across the two fractions.
]

The product works because both denominators divide it exactly. Sometimes a smaller common denominator is easier.

== Compare what is missing

Both $7/8$ and $9/10$ are close to one. The first lacks $1/8$, while the second lacks $1/10$. A tenth is a smaller gap, so $9/10$ is closer to one and is the larger fraction.

#practice[
+ Put $5/9$, $7/9$ and $2/9$ in order from smallest to largest. Explain your order.
+ Which is larger, $4/11$ or $4/9$? Which is larger, $0/11$ or $0/9$?
+ Use half as a landmark to compare $7/13$ and $5/11$.
+ Compare $5/8$ and $2/3$ by giving them the same denominator. How many of those equal parts separate them?
+ Compare $11/12$ with $8/9$ by looking at the missing pieces.
+ Put $3/4$, $2/3$, $7/8$ and $5/6$ in increasing order. Find one denominator that works for all four.
+ A walker covers $3/4$ of an eight-mile trail. Another covers $2/3$ of a twelve-mile trail. Who finishes the larger fraction? Who walks farther?
][
+ The units are all ninths. Two is the smallest count and seven the largest, so $2/9 < 5/9 < 7/9$.
+ A ninth is larger than an eleventh. Four of the larger pieces give $4/9 > 4/11$. With zero copies there is no difference. Both fractions are zero.
+ Double seven to get 14, greater than 13. Double five to get 10, less than 11. Therefore $5/11 < 1/2 < 7/13$.
+ Use twenty-fourths. Multiply the first pair of numbers by three and the second by eight. Then $5/8 = 15/24$ and $2/3 = 16/24$. Two thirds is larger by one twenty-fourth.
+ The missing parts are $1/12$ and $1/9$. One twelfth is smaller, so $11/12$ is the larger fraction.
+ Use twenty-fourths. The counts are 18, 16, 21 and 20 in the given order. Sorting them gives $2/3 < 3/4 < 5/6 < 7/8$.
+ The first fraction is larger because nine twelfths exceeds eight twelfths. On the first trail one fourth is two miles and three fourths is six miles. On the second one third is four miles and two thirds is eight miles. The second walker walks farther.
]

= Fractions of a collection

Lay out twenty buttons. The quilt maker wants three fifths of them for a border. Should you take three buttons? Start by deciding what a fifth of the *whole collection* would look like.

#plate[
  #grid(columns:5,column-gutter:8pt,align:center,
    ..range(5).map(i=>rect(inset:6pt,radius:3pt,stroke:.9pt+accent,
      fill:if i < 3 {wash}else{white},beads(4,a:if i < 3{4}else{0},split:2))))
][Five equal groups share twenty buttons. Select three whole groups.]

#worked[Find one part, then count parts][
  Divide $20 div 5 = 4$ to find the number in one fifth. Three of those groups give $3 times 4 = 12$. The border needs twelve buttons.
]

In the fraction $3/5$, the denominator tells how many groups to make. The numerator tells how many groups to use. If you split the buttons into groups of five instead, you get four groups. Those groups would be *fourths* of the collection.

== Find what stays

Two fifths of the buttons are outside the border. Each fifth has four buttons, so there are eight left. You can also subtract $20 - 12 = 8$. The second method checks the first.

#plate[
  #bars([Fifths],strip(5,a:3,b:2,w:234pt),[Buttons],strip(20,a:12,b:8,w:234pt))
][One large part matches four little parts. Twelve out of twenty gives the same fraction as three out of five.]

== Find the whole from a part

A helper has already sewn on 18 blue buttons. That is three fourths of all the buttons for a coat. How many buttons does the coat need?

#plate[
  #table(columns:(64pt,)*4,inset:6pt,stroke:.9pt+accent,
    table.cell(colspan:3,fill:pool)[18 blue], [?],
    [6],[6],[6],[6],
    table.cell(colspan:4,fill:wash)[All the buttons])
][The known count of eighteen covers three of the four equal parts.]

#worked[Work back to one fourth][
  The 18 comes from three equal groups. Divide by *three* to find one group, giving $18 div 3 = 6$. Four groups make the whole, so there are $4 times 6 = 24$ buttons.

  Check. One fourth of 24 is six. Three groups of six give the known 18.
]

Why did we divide by the numerator this time? We knew the value of three parts. Earlier we knew the value of all five parts. Always ask how many parts the given number covers.

== When the fraction exceeds one

One spool of trim holds twelve yards. A design takes $5/4$ of a spool. First split the twelve yards into four equal lengths. Each part is three yards. Count five such parts to get $5 times 3 = 15$ yards. That uses one full spool and three yards from another.

You can cut ribbon to make equal lengths. When a collection contains things that must stay whole, check whether the equal groups are possible. One third of ten whole buttons would require splitting a button.

== Read what remains

A jar was full of buttons. After a quilt maker uses one fourth, fifteen buttons remain. How many were in the full jar?

#plate[
  #table(columns:(59pt,)*4,inset:5pt,stroke:.9pt+accent,
    [Used],table.cell(colspan:3,fill:wash)[15 buttons left],
    [5],[5],[5],[5])
][Three fourths are left. The number 15 belongs to those three groups.]

Share the fifteen equally among three groups to find five buttons per fourth. Four groups hold twenty buttons. The quilt maker used five, leaving fifteen as promised.

#practice[
+ Find $3/8$ of 32 beads. How many beads are outside that share?
+ A book has 72 pages. Campers read $5/9$ of it. Find the number of pages read and the number left.
+ A patch has twelve red squares. They make up $2/5$ of the patch. How many squares are in the whole patch?
+ A roll holds sixteen yards. Find the length of $7/4$ of a roll. Describe it in whole rolls and extra yards.
+ Can seven students be exactly half of a class? Could they be exactly two thirds of a class? Explain using whole students.
+ In a basket, $3/5$ of the fruit are apples and the remaining eight are pears. There is no other fruit. How many apples are in the basket? Draw the five groups.
][
+ One eighth of 32 is four. Three groups of four make twelve. There are $32 - 12 = 20$ outside the share.
+ Split 72 into nine groups of eight pages. Five groups give 40 pages read. Four groups remain, or 32 pages. Check $40 + 32 = 72$.
+ The twelve red squares fill two groups. Each group has six. Five such groups cover $5 times 6 = 30$ squares.
+ One fourth of sixteen is four yards. Seven parts give 28 yards. That is one whole roll of sixteen yards and twelve extra yards.
+ If seven is half, two matching groups make fourteen students. If seven were two thirds, two equal groups would have to make seven. An odd number of whole students cannot split into two equal groups. So seven students cannot be exactly two thirds.
+ The pears fill two fifths. Each fifth has $8 div 2 = 4$ fruit. Three fifths give twelve apples. Draw five groups of four, with apples in three of the groups and pears in the rest.
  #align(center)[#grid(columns:5,column-gutter:9pt,..range(5).map(i=>beads(4,a:if i < 3{4}else{0},split:2)))]
]

= Count pieces of one size

Lia sews a dark strip $3/8$ yard long to a gold strip $2/8$ yard long. For this model the ends touch without overlapping. How long is the joined strip?

#plate[
  #bars([Dark],strip(8,a:3,w:224pt),[Gold],strip(8,b:2,w:224pt),
    [Joined],strip(8,a:3,b:2,w:224pt))
][Each outline is one yard. Slide the two colored lengths next to one another in the last outline.]

== Add the counts

Three eighths and two eighths give five eighths. Each piece is still an eighth of a yard long.
$ 3/8 + 2/8 = (3+2)/8 = 5/8 $

#worked[Check by walking on the ruler][
  Start at the third eighth. Move two more eighths toward 1. You pass the fourth eighth and land at the fifth.
]
#plate[
  #path(8,marks:(3,5))
][The dots mark the start and end of the extra two eighths.]

If we added the denominators too, we would get $5/16$. Sixteenths are half the size of eighths. Five sixteenths would be even shorter than the first piece, which measures six sixteenths. Joining on more ribbon should make a longer piece.

== Subtract the counts

The pattern calls for a length of $7/8$ yard. You have $5/8$ yard. How much longer should the strip be?

#plate[
  #bars([Needed],strip(8,a:7,w:233pt),[Have and gap],strip(8,a:5,b:2,w:233pt))
][The two pale pieces fill the gap between five and seven eighths.]

Find the difference in eighths.
$ 7/8 - 5/8 = 2/8 = 1/4 $
The last step joins the eighths into pairs. You need a quarter yard more. Check that $5/8 + 2/8 = 7/8$.

== When the strip passes one whole

Nine people each cut off one sixth of a yard from a roll. Six of the pieces cover a whole yard. There are still three sixths left to count.

#plate[
  #grid(columns:2,column-gutter:7pt,
    strip(6,a:4,b:2,w:139pt),strip(6,b:3,w:139pt))
][The first four pieces are dark. The next five fill two spaces on the first yard and three on the next.]

#worked[Four pieces, then five][
  Add the counts. Keep the size of each piece.
  $ 4/6 + 5/6 = 9/6 = 1 thin frac(3,6) = 1 thin frac(1,2) $
  Together the pieces measure one and a half yards.
]

#pagebreak()
== A whole as a supply of pieces

To subtract $5/9$ from one whole, write the whole as nine ninths. Then remove five of them.
$ 1 - 5/9 = 9/9 - 5/9 = 4/9 $

#idea[Look for a useful pair][
  To add $5/12 + 8/12 + 7/12$, put the five and seven twelfths together first. Twelve twelfths make one. Add the remaining eight twelfths, or two thirds, for a total of $1 thin frac(2,3)$.
]

#practice[
+ Find $2/7 + 4/7$ and $6/7 - 4/7$. Explain the link between the answers.
+ Find $11/12 - 5/12$ in simplest form. Check by adding.
+ What part of one whole remains after using $7/10$? What remains after using another $2/10$ of the original whole?
+ Add $3/8 + 7/8$. Write the result as a mixed number in simplest form.
+ Find the length missing from $5/9 + #blank = 1$. Use the same idea to find the gap from $5/9$ to $11/9$.
+ Dana claims $2/5 + 2/5 = 4/10$. Show what is wrong with two strips or a number line.
+ Add $5/6 + 4/6 + 1/6$ in an order that makes a whole first.
][
+ Two sevenths and four sevenths give six sevenths. Taking the four sevenths away from six sevenths leaves two sevenths. The subtraction undoes the addition.
+ Eleven twelfths less five twelfths gives $6/12 = 1/2$. Check by adding six twelfths and five twelfths to return to eleven twelfths.
+ A whole is ten tenths. Taking seven leaves three tenths. Another two tenths leave one tenth. The parts used add to nine tenths of the original whole.
+ Add three and seven to get ten eighths. Eight eighths make a whole. The remaining two eighths simplify to one fourth. The answer is $1 thin frac(1,4)$.
+ One is nine ninths. Four ninths take you from five to nine ninths. To reach eleven ninths you need six ninths, or two thirds.
+ Two fifths already covers four tenths. Doubling it covers eight tenths, or four fifths. Dana's answer counts just one of the two lengths.
  #align(center)[#bars([Fifths],strip(5,a:2,b:2,w:165pt,h:14pt),[Tenths],strip(10,a:4,b:4,w:165pt,h:14pt))]
+ Five sixths and one sixth make one. Add the four sixths left over. They simplify to two thirds, giving $1 thin frac(2,3)$.
]

= Find a common unit

You have walked half a mile along a trail. Your friend says there is another third of a mile to go. How far is the whole walk?

#plate[
  #bars([$1/2$],strip(2,a:1,w:228pt),[$1/3$],strip(3,b:1,w:228pt))
][The halves and thirds have different widths. A count of “two pieces” does not yet tell us the distance.]

== Cut both into sixths

Let a paper strip stand for one mile. Fold the half that you walked into three equal pieces. Each stands for one sixth of a mile. Fold the third still to walk in half. Each piece also stands for one sixth of a mile.

#plate[
  #bars([Half mile],strip(6,a:3,w:228pt),[Third mile],strip(6,b:2,w:228pt),
    [Whole walk],strip(6,a:3,b:2,w:228pt))
][Now the same unit describes both lengths. Count the sixths in the last row.]

#worked[Only the names change][
  One half is three sixths. One third is two sixths.
  $ 1/2 + 1/3 = 3/6 + 2/6 = 5/6 $
  The trail is five sixths of a mile long. You are one sixth short of a mile.
]

== Choose a convenient denominator

For $5/6 - 1/4$, you could use twenty-fourths because $6 times 4 = 24$. But there is a smaller choice. List multiples of both denominators.

#plate[
  #table(columns:5,inset:5pt,
    [Sixes],[6],table.cell(fill:butter)[12],[18],[24],
    [Fours],[4],[8],table.cell(fill:butter)[12],[16])
][Twelve is the first positive number on both lists.]

The smallest positive multiple they share is the *least common multiple*. When the numbers are denominators, it gives the *least common denominator*. It keeps our piece counts small.

#worked[Subtract fourths from sixths][
  To get twelfths, split each sixth into two and each fourth into three.
  $ 5/6 - 1/4 = 10/12 - 3/12 = 7/12 $
  Check by adding three twelfths back. Ten twelfths simplifies to five sixths.
]

Would the larger choice work? In twenty-fourths the same difference is $20/24 - 6/24 = 14/24$. Divide numerator and denominator by two and you get $7/12$ again.

== When one unit already fits

Suppose you need $3/8 + 1/4$. Every fourth is two eighths. Keep the eighths as they are and rename only the fourth.
$ 3/8 + 1/4 = 3/8 + 2/8 = 5/8 $

One quick check is to use a half. Three eighths is a little less than a half. A quarter more should bring us past a half but keep us below three quarters. Five eighths is in that range.

== Three lengths

A kite tail has a half-yard strip, a third-yard strip and a quarter-yard strip. The strips meet end to end. Can a single yard of ribbon supply all three?

#worked[Compare with one yard][
  Two, three and four all divide twelve. The lengths in twelfths are six, four and three. Their sum is thirteen twelfths.
  $ 1/2 + 1/3 + 1/4 = 13/12 = 1 thin frac(1,12) $
  A single yard is short by one twelfth of a yard.
]

#practice[
+ Add $1/4 + 1/6$. Draw a strip in a common unit.
+ Find $7/10 - 1/5$. Which fraction can keep its name?
+ Find $5/8 + 2/3$. Write the answer as a mixed number.
+ Compare two ways of finding $3/4 - 1/6$, using the denominators 12 and 24. Why do they agree?
+ Find $1/2 + 3/10 + 1/5$. Look for a whole.
+ A bottle is full. A cook uses $1/3$ of the full bottle, then $1/4$ of the full bottle. How much of the bottle is left?
+ Mila writes $2/3 + 1/6 = 2/6 + 1/6$. Use a comparison with a half to catch the mistake, then repair it.
][
+ In twelfths, a fourth is three pieces and a sixth is two. The sum is $3/12 + 2/12 = 5/12$.
  #align(center)[#strip(12,a:3,b:2,w:197pt,h:16pt)]
+ Keep seven tenths. A fifth is two tenths. Subtract to get $7/10 - 2/10 = 5/10 = 1/2$.
+ Use twenty-fourths. Five eighths are fifteen twenty-fourths and two thirds are sixteen twenty-fourths. The sum $31/24$ contains one whole and seven twenty-fourths, so the answer is $1 thin frac(7,24)$.
+ In twelfths, the difference is $9/12 - 2/12 = 7/12$. In twenty-fourths, it is $18/24 - 4/24 = 14/24$. The second pieces are half as large and there are twice as many, so both name the same length.
+ Rename the fractions as $5/10$, $3/10$ and $2/10$. The numerators sum to ten, so the total is $10/10 = 1$.
+ The two amounts used total $4/12 + 3/12 = 7/12$ of the bottle. Subtract from twelve twelfths to find $5/12$ left.
+ Two thirds already exceeds one half. Mila's right side gives three sixths, only a half. Two thirds needs four sixths, so the correct sum is $4/6 + 1/6 = 5/6$.
]

= Trade a whole for parts

A tailor has two lengths of braid. One is $1 thin frac(3,4)$ yards long and the other is $2 thin frac(2,3)$ yards long. What is their total length?

#plate[
  #grid(columns:4,column-gutter:6pt,row-gutter:8pt,align:left+horizon,
    [First],patch(4,4),patch(4,3),[],
    [Second],patch(3,3),patch(3,3),patch(3,2))
][Together there are three complete yards and two pieces. Can those two pieces make another whole?]

== Collect the whole yards

Add the whole yards first. The pieces left over are three fourths and two thirds. Use twelfths to add them.

#plate[
  #grid(columns:2,column-gutter:6pt,
    strip(12,a:9,b:3,w:157pt),strip(12,b:5,w:157pt))
][Nine twelfths and eight twelfths fill a yard and five more twelfths.]

#worked[One more whole][
  The pieces give $9/12 + 8/12 = 17/12$. Trade twelve twelfths for one whole yard. We had three whole yards, so the sum is $4 thin frac(5,12)$ yards.
]

Check the size. The extra three fourths and two thirds are each more than half a yard but less than a yard. Along with the three full yards they must give more than four yards and less than five.

#pagebreak(weak:true)
== When a piece is too short

Cut $1 thin frac(5,6)$ yards from $3 thin frac(1,3)$ yards of fabric. In sixths the whole supply is $3 thin frac(2,6)$ yards. There are only two sixths outside the full yards. How can we remove five sixths?

#plate[
  #grid(columns:5,column-gutter:5pt,row-gutter:9pt,align:left+horizon,
    [Before],patch(6,6,w:67pt),patch(6,6,w:67pt),patch(6,6,w:67pt),patch(6,2,w:67pt),
    [After],patch(6,6,w:67pt),patch(6,6,w:67pt),strip(6,b:6,w:67pt,h:19pt),strip(6,b:2,w:67pt,h:19pt))
][The last whole yard changes into six separate sixths. With the two you already had, that makes eight sixths.]

#worked[Make room to subtract][
  Keep two full yards and count the other whole as six sixths. The total amount is still $2 + 8/6$ yards.
  $ (2 + 8/6) - (1 + 5/6) = 1 + 3/6 $
  Simplify the fraction. We have $1 thin frac(1,2)$ yards left.
]

When you gain those extra six sixths, the count of full yards must drop by one. Writing three full yards and eight sixths would add a yard of fabric.

== Check in one unit

A second method changes everything to sixths from the beginning. Three whole yards make eighteen sixths. The two extra sixths give twenty sixths. The piece you want to cut has six sixths and five more, or eleven sixths.
$ 20/6 - 11/6 = 9/6 = 1 thin frac(1,2) $

The two routes agree because both count the same lengths. Try adding the cut piece back. Half a yard and five sixths make eight sixths, which contain one whole and a third. Along with two full yards that restores $3 thin frac(1,3)$ yards.

== Begin with a whole number

#worked[Five yards minus two and three eighths][
  Split one of the five whole yards into eight eighths. There are now four whole yards and eight eighths. Take two whole yards and three eighths away.
  $ 5 - 2 thin frac(3,8) = (4 - 2) + (8/8 - 3/8) = 2 thin frac(5,8) $
]

#practice[
+ Add $2 thin frac(1,5) + 1 thin frac(2,5)$. Do the pieces fill another whole?
+ Find $1 thin frac(5,6) + 2 thin frac(3,4)$. Show where a new whole appears.
+ Subtract $3 thin frac(2,5)$ from 6. Check by adding back.
+ Subtract $1 thin frac(7,8)$ from $4 thin frac(1,4)$. Show the trade in eighths and check by using improper fractions.
+ A runner plans to cover five miles. She runs $1 thin frac(3,8)$ miles in the morning and $2 thin frac(1,4)$ after lunch. How far does she still need to run?
+ Theo subtracts $1 thin frac(3,4)$ from $3 thin frac(1,4)$ and reports $2 thin frac(2,4)$ because he took the smaller top number away from the larger one. Use a length or an estimate to catch the error.
][
+ The whole parts give three. The pieces give three fifths, less than one. The sum is $3 thin frac(3,5)$.
+ Add the whole parts to get three. In twelfths the pieces give $10/12 + 9/12 = 19/12$. Twelve twelfths make another whole. The answer is $4 thin frac(7,12)$.
+ Write six as $5 + 5/5$. Take three whole units and two fifths. The difference is $2 thin frac(3,5)$. Adding back the three wholes and two fifths gives five wholes and five fifths, or six.
+ In eighths, begin with $4 + 2/8$. Trade to get $3 + 10/8$. Remove one whole and seven eighths to leave $2 thin frac(3,8)$. Check $34/8 - 15/8 = 19/8$, the same length.
+ One quarter is two eighths. The two runs give three miles and five eighths. Write five miles as four miles and eight eighths. Subtract to get $1 thin frac(3,8)$ miles still to run.
+ Taking away $1 thin frac(1,4)$ would leave two, so removing the longer piece must leave less than two. Trade a whole for four fourths to start at $2 + 5/4$. Take one whole and three fourths to leave $1 thin frac(2,4) = 1 thin frac(1,2)$.
]

= Copies and parts of a length

A music group needs four ribbons for a dance. Each ribbon is $3/5$ yard long. How much ribbon is needed altogether?

#plate[
  #grid(columns:1,row-gutter:6pt, ..range(4).map(i=>strip(5,a:3,w:178pt,h:15pt)))
][Each row shows one yard with three fifths marked. Count the dark pieces in all four rows.]

#worked[Four copies of three fifths][
  Every ribbon uses three pieces of size $1/5$ yard. Four ribbons need twelve pieces. That makes $12/5$ yards, or $2 thin frac(2,5)$ yards.
  $ 4 times 3/5 = (4 times 3)/5 = 12/5 $
]

The fifths keep their size because we are making copies of the same length. Multiplying both numerator and denominator by four would just rename the amount for *one* ribbon.

== Turn the question around

What if the group has one long ribbon of four yards and uses *three fifths of it*? The diagram shows the four yards, each marked into five equal parts.

#plate[
  #grid(columns:4,column-gutter:4pt,..range(4).map(i=>strip(5,a:3,w:76pt,h:26pt)))
][Taking three fifths of each yard selects twelve one-fifth-yard pieces in all.]

#pagebreak()
To see why this is three fifths of the whole four yards, separate all twenty little pieces. Make five groups with one piece from each yard in each group. One group has four fifths of a yard. Three such groups have twelve fifths.

$ 3/5 times 4 = 4 times 3/5 = 12/5 $

Multiplying by a fraction means taking that fraction *of* the starting amount. For a whole-number factor we can also think of repeated addition. Both pictures lead to the same result.

== Will it be longer or shorter?

Suppose a machine makes a copy of a six-inch pattern. It can produce a copy that is one half as long, exactly as long or one and a half times as long.

#plate[
  #bars([$1/2 times 6$],strip(3,a:3,w:81pt),[$1 times 6$],strip(6,a:6,w:162pt),
    [$3/2 times 6$],strip(9,a:9,w:243pt))
][Each small box stands for one inch. The lengths are three, six and nine inches.]

#idea[Use one as a landmark][
  For a positive length, multiplying by a number between zero and one gives a shorter length. Multiplying by one leaves it unchanged. Multiplying by a number greater than one gives a longer length. A factor of zero gives zero length.
]

Why does that work? The factor tells how much of one copy you take. Less than a copy covers less length. A whole copy and some extra covers more.

== When division does not come out evenly

How can you find $3/4$ of seven yards? If you split seven into four equal parts, each is $7/4$ yards. Keep three of those parts.

#worked[Seven times three quarters][
  Think in quarters the whole way. Seven yards have $7 times 4 = 28$ quarters. Share the 28 quarters among four groups. Each group has seven quarters, so three groups give 21 quarters. That is $5 thin frac(1,4)$ yards. The result is less than seven, as expected.
]

#practice[
+ Six dancers each need $2/3$ yard of ribbon. Find the total in thirds and in whole yards.
+ Find $5 times 3/8$. Explain why the denominator stays eight when you count the pieces.
+ Find $5/6$ of 18 inches. Compare it with 18 copies of $5/6$ inch.
+ A design is ten squares wide. Find its width when copied at scale factors $3/5$, $1$ and $7/5$.
+ Max claims that a product must be larger than either factor. Use a whole number and a fraction to give a counterexample.
+ One walking stride is $3/4$ meter long. A robot takes eleven equal strides. Estimate a range, then give the exact distance as a mixed number.
][
+ Six copies of two thirds use $6 times 2 = 12$ thirds. Three thirds make a yard. Twelve thirds make four yards.
+ Each copy contains three eighths. Five copies give fifteen pieces. Each piece still measures one eighth, so the result is $15/8 = 1 thin frac(7,8)$.
+ One sixth of eighteen is three. Five such parts make fifteen inches. In eighteen copies, there are $18 times 5 = 90$ sixths of an inch, also fifteen inches.
+ One fifth of ten is two. Three fifths gives six squares. One copy keeps all ten. Seven fifths gives $7 times 2 = 14$ squares.
+ For example, $1/2 times 8 = 4$. The product is smaller than eight because we took only half a copy of eight.
+ Each stride is longer than half a meter but shorter than one meter. The distance is between $5 thin frac(1,2)$ and 11 meters. Eleven copies of three quarters give $33/4 = 8 thin frac(1,4)$ meters.
]

= A fraction of a fraction

A quilting class has a rectangular piece of cloth. Three fifths of it has a printed pattern. The class uses two thirds of the printed part. What fraction of the original rectangle does it use?

#plate[
  #grid(columns:2,column-gutter:28pt,row-gutter:6pt,align:center,
    cloth(3,5,w:133pt,fill:(x,y)=>if x < 3 {pool}else{white}),
    cloth(3,5,w:133pt,fill:(x,y)=>if x>=3 {white}else if y < 2 {leaf}else{pool}),
    [Printed part],[Part used])
][The drawings show the same cloth. Read each small rectangle as one of fifteen equal pieces.]

== Notice the changing whole

Three of the five columns are printed. To find two thirds *of the printed part*, split that part into three equal rows and take two rows. Count the little pieces in those two rows. There are six.

Now the question asks for a fraction of the *original* piece. That whole has fifteen little pieces, so the answer is $6/15$, or $2/5$.

#worked[Where the two products come from][
  The original piece has three rows of five parts. The used piece has two rows of three parts.
  $ 2/3 times 3/5 = (2 times 3)/(3 times 5) = 6/15 = 2/5 $
]

Two thirds of the printed part should be smaller than the printed part. Two fifths is indeed less than three fifths.

== Make a new grid

What is three fourths of two sevenths? Make seven equal columns. Mark two. Cut every column into four equal parts. Keep three rows inside those two marked columns.

#plate[
  #cloth(4,7,w:196pt,fill:(x,y)=>if x>=2 {white}else if y < 3 {leaf}else{pool})
][Three rows of two dark pieces give six. Four rows of seven pieces give twenty-eight in the whole.]

#idea[Multiply the counts and the partitions][
  The denominators tell how many columns and rows partition the whole. Their product counts all the small pieces. The numerators tell how many columns and rows to keep. Their product counts the selected pieces.
  $ 3/4 times 2/7 = (3 times 2)/(4 times 7) = 6/28 = 3/14 $
]

If a fraction exceeds one, continue the grid beyond the first whole. Each small part still has the same size. For example, $5/4$ of $2/7$ means five rows, each one fourth of the two sevenths. Five rows of two pieces make ten twenty-eighths.

#pagebreak()
== Simplify early

To multiply $5/8$ by $12/15$, we could first make $60/120$ and then simplify. There is a way to keep the numbers smaller.

#worked[Look through the fraction bar][
  Think of the product as one fraction.
  $ (5 times 12)/(8 times 15) $
  Divide the 5 on top and the 15 below by five. Divide the 12 on top and the 8 below by four.
  $ (1 times 3)/(2 times 3) = 3/6 = 1/2 $
  Each step divides the entire numerator and the entire denominator by the same number.
]

This works with factors of a product. It would change the sum $5/8 + 12/15$ to divide the first 5 and the second 15 by five. In a sum each term needs its own equivalent name.

== Mixed factors

A label is $1 thin frac(1,2)$ inches high and $2 thin frac(1,4)$ inches wide. Its area in square inches is the product of the side lengths. To see why, use a grid of half-inch rows and quarter-inch columns. Each little rectangle has area one eighth of a square inch.

#plate[
  #table(columns:9,inset:0pt,stroke:.75pt+accent,
    fill:(x,y)=>if x==8 {if y==2 {leaf}else{butter}}else if y==2 {pool}else{wash},
    table.vline(x:4,stroke:1.5pt+ink),table.vline(x:8,stroke:1.5pt+ink),
  table.hline(y:2,stroke:1.5pt+ink),
  ..range(27).map(i=>box(width:18pt,height:36pt)))
][Each outlined block of two rows and four columns is a square inch. Find two such blocks above the heavy line.]

There are three half-inch rows and nine quarter-inch columns. They make 27 pieces, each worth one eighth.
$ 1 thin frac(1,2) times 2 thin frac(1,4) = 3/2 times 9/4 = 27/8 = 3 thin frac(3,8) $

Convert mixed numbers to single fractions before multiplying. If you multiplied only the whole parts and only the fractional parts, you would miss strips along the edges of the rectangle.

#practice[
+ Draw a grid to find $1/2$ of $3/4$. Name the selected part of the whole.
+ Find $2/5 times 3/7$. Explain the meaning of the denominator in a grid.
+ Find $7/9 times 3/14$. Simplify before multiplying.
+ A garden has flowers on $5/8$ of its area. Two fifths of the flower area grows tulips. What fraction of the garden grows tulips?
+ Find the area of a rectangular tile measuring $1 thin frac(2,3)$ inches by $2 thin frac(1,2)$ inches.
+ Is $2/3$ of $3/4$ the same amount as $3/4$ of $2/3$ of the same unit? Explain with a grid.
+ A student reduces the two sixes in $6/7 + 1/6$ and gets $1/7 + 1$. Check both sums with denominator 42. Why does the shortcut fail?
][
+ Make four columns and keep three. Split across the middle. One row of three is kept out of eight pieces. The fraction is $3/8$.
  #align(center)[#cloth(2,4,w:110pt,fill:(x,y)=>if x>=3{white}else if y==0{leaf}else{pool})]
+ Use five rows and seven columns. The whole has 35 pieces and the selected part has two rows of three. This gives $6/35$.
+ Divide 7 and 14 by seven. Divide 3 and 9 by three. The product becomes $(1 times 1)/(3 times 2) = 1/6$.
+ The whole is the garden. Taking two fifths of the flower area gives $2/5 times 5/8 = 2/8 = 1/4$. The answer is a quarter of the garden.
+ Convert the lengths to $5/3$ and $5/2$. Multiply to get $25/6 = 4 thin frac(1,6)$ square inches.
+ Both products select a two-by-three group of cells from a three-by-four grid or its turn. Either way $6/12 = 1/2$ of the unit is selected.
+ The original sum is $36/42 + 7/42 = 43/42$. The changed sum is $6/42 + 42/42 = 48/42$. The sixes were in separate terms. Dividing one numerator and the other denominator changed the value of each term.
]

= Share a fraction or count pieces?

A group of three children share half a sheet of paper equally. How much of the original sheet does each child get?

#plate[
  #bars([Half a sheet],strip(2,a:1,w:236pt),
    [Three shares],strip(6,a:1,b:2,w:236pt))
][Cut the half into three equal shares. If you made the same cuts in the other half, one whole would have six equal parts.]

#worked[One half divided by three][
  Each share is one sixth of the original sheet. Check by adding the shares. Three sixths make one half.
  $ 1/2 div 3 = 1/6 $
]

Dividing into three equal shares gives one third of whatever you start with. Here we took one third of a half. Multiplication gives $1/3 times 1/2 = 1/6$, matching the sharing.

== What if there are several pieces?

You have three fourths of a yard of ribbon for two bows. Each bow uses the same amount. Split *each* fourth in half. There are three little pieces for each bow.

#plate[
  #grid(columns:1,align:left,row-gutter:7pt,
    strip(4,a:3,w:240pt),
    table(columns:8,inset:0pt,stroke:.9pt+ink,
      ..range(8).map(i=>table.cell(fill:if i>=6 {white}else if calc.even(i){leaf}else{butter},
        box(width:30pt,height:20pt)))))
][Each dark eighth goes to one bow. Each pale eighth goes to the other. The blank fourth was outside the supply.]

One bow needs three eighths. The check is $3/8 + 3/8 = 6/8 = 3/4$. You can use the same idea to divide any fraction by a positive whole number. Take that share of the fraction.
$ 3/4 div 2 = 1/2 times 3/4 = 3/8 $

== Count pieces of a given size

Change the question. You have *three yards* of ribbon. Each bow needs *one fourth of a yard*. How many bows can you make?

#plate[
  #grid(columns:3,column-gutter:6pt,patch(4,4),patch(4,4),patch(4,4))
][Every whole yard makes four bows. Count fourths across all three yards.]

#worked[Three divided by a fourth][
  Three yards contain twelve pieces of length one fourth. That means twelve bows.
  $ 3 div (1/4) = 12 $
  Check $12 times 1/4 = 3$. Twelve pieces of the given size use the entire length.
]

The quotient can be bigger than the starting number. The answer counts small pieces. When each group is less than a whole unit, several groups can fit into one unit.

== Compare the two jobs

#plate[
  #table(columns:3,inset:6pt,
    [Question],[Calculation],[Answer],
    [Share 3 yards four ways],[$3 div 4$],[$3/4$ yard each],
    [Count quarter yards],[$3 div (1/4)$],[12 pieces])
][The same 3 and 4 appear twice. Read what each divisor measures.]

What if the supply is itself a fraction? There are six eighths in three fourths. If each little tag needs an eighth of a yard, then $3/4 div (1/8) = 6$ tags. Rename the supply in the unit you need to count.

#practice[
+ Share $2/3$ of a sandwich between two friends. How much of a whole sandwich does each friend get?
+ Four people share $3/5$ of a pie equally. Sketch the pieces. How much of the whole pie does one person get?
+ How many one-sixth-yard strips can you make from two yards? Check with multiplication.
+ A jug holds $5/6$ liter. A measure holds $1/12$ liter. How many times can you fill the measure?
+ Write stories for $4 div 5$ and $4 div (1/5)$. Include the units of both answers.
+ A child says that dividing by four is the same as multiplying by one fourth. Does the idea work when the amount is $7/8$? Justify with the size of one share.
][
+ Give each person one of the two thirds. That is $1/3$ of a whole sandwich each. Two shares add back to $2/3$.
+ Cut each of the three fifths into four. That makes twentieths of the whole pie. Each person receives one piece from each of three fifths, giving $3/20$. Check $4 times 3/20 = 3/5$.
  #align(center)[#cloth(4,5,w:93pt,fill:(x,y)=>if x>=3{white}else if y==0{leaf}else{butter})]
+ Each yard supplies six pieces, so two yards give twelve pieces. Check $12 times 1/6 = 2$ yards.
+ Rename $5/6$ as $10/12$. Ten pieces of one twelfth fill that amount, so there are ten full measures.
+ Four bars shared equally among five people give $4 div 5 = 4/5$ bar per person. Four bars cut into pieces one fifth of a bar long give $4 div (1/5) = 20$ pieces.
+ Yes. Dividing seven eighths into four shares means cutting each eighth into four. Each share gets seven thirty-seconds. Multiplying $1/4 times 7/8$ gives the same $7/32$.
]

= How many groups fit?

A roll has $3/4$ yard of ribbon. A full bow uses $2/5$ yard. The club wants to know two things. How many complete bows can be made? What part of another bow's length will be left?

#plate[
  #bars([Supply],strip(20,a:15,w:244pt),[One bow],strip(20,b:8,w:244pt))
][Measure both lengths in twentieths. Fifteen little pieces are available. Eight are needed per bow.]

== Count a fraction of a group

One complete bow uses eight twentieths. Seven twentieths of a yard stay on the roll. The second bow would need eight little pieces. Seven of those eight are available.

#worked[Two different units][
  The leftover is $7/20$ of a *yard*. It is $7/8$ of a *bow length*. Count the full bow and the partial bow to get
  $ 3/4 div (2/5) = 15/8 = 1 thin frac(7,8). $
  You can tie one complete bow. You have enough ribbon for seven eighths of the next one.
]

This is the main idea of division by a fraction. Use a common unit and ask how many of the divisor's groups can be made. With pieces of the same size, divide the number available by the number needed per group. Fifteen pieces shared in groups of eight give fifteen eighths of a group.

== Why turn a fraction over?

Take the same example and change the unit of measurement. If $2/5$ yard is one bow length, how many bow lengths are in a whole yard?

#plate[
  #strip(5,a:2,b:2,w:240pt)
][Two fifths make one bow. Two more fifths make a second bow. The last fifth is half a bow.]

One yard holds $5/2$ bow lengths. To find how many fit in $3/4$ yard, take three fourths of that number.
$ 3/4 times 5/2 = (3 times 5)/(4 times 2) = 15/8 $

The fraction $5/2$ is the *reciprocal* of $2/5$. Their product is one. Turn a nonzero fraction over to find its reciprocal.

#idea[Why the rule works in general][
  Suppose each group is $a/b$ of a unit, where $a$ and $b$ are positive whole numbers. A whole unit holds $b$ little pieces of size $1/b$. One group takes $a$ pieces. So a whole unit holds $b/a$ groups. For any amount, multiply the number of units by $b/a$ to count the groups.
]

Keep the starting amount. Use the reciprocal of the *divisor*. Zero has no reciprocal, since multiplying zero by any number cannot give one.

== Try a mixed number

A rope is $2 thin frac(1,2)$ meters long. Each decoration needs $3/4$ meter. Find the number of decoration lengths, then the number you can finish.

#pagebreak()
#worked[Measure and interpret][
  Convert the rope length to $5/2$ meters. Multiply by the reciprocal of three fourths.
  $ 5/2 div (3/4) = 5/2 times 4/3 = 10/3 $
  That is three and one third decoration lengths. Three whole decorations use nine fourths of a meter. The rope had ten fourths, leaving a quarter meter. This is one third of the length for one more decoration.
]

== Check the direction

Dividing a positive amount by a number between zero and one gives a larger number. Dividing by a number greater than one gives a smaller number. One group then takes more than one unit. To check an exact quotient, multiply it by the divisor.

#practice[
+ Use sixths to find $5/6 div (1/3)$. How many whole groups and what part of another group?
+ Find $3/5 div (9/10)$ by a common unit and by the reciprocal. Why is your answer below one?
+ A bottle has $2 thin frac(1,4)$ liters of juice. A glass holds $3/8$ liter. How many full glasses can you pour?
+ Find $1 thin frac(2,3) div (2 thin frac(1,2))$. Check your answer by multiplication.
+ A builder cuts $4/7$-meter pieces from a two-meter board. Ignore the width of the cuts. How many full pieces? Give the leftover in meters and as a fraction of one piece.
+ Alex flips the first fraction in $2/3 div (4/5)$ and gets $6/5$. Use size to rule out the answer. Then calculate correctly.
][
+ One third is two sixths. Five sixths hold two groups of two sixths and one sixth more. The last sixth is half a group. The quotient is $5/2 = 2 thin frac(1,2)$.
+ In tenths the counts are six and nine. The quotient is $6/9 = 2/3$. By the reciprocal, $3/5 times 10/9 = 2/3$. Six tenths falls short of one group of nine tenths.
+ Write the juice as nine fourths, or eighteen eighths. Each glass uses three eighths, so $18 div 3 = 6$ full glasses. Check $6 times 3/8 = 9/4$ liters.
+ Change the mixed numbers into $5/3$ and $5/2$. Multiply $5/3 times 2/5 = 2/3$. Check $2/3 times 5/2 = 5/3$.
+ Two meters are fourteen sevenths. Groups of four sevenths give three full pieces and two sevenths of a meter left. Two of the four required sevenths make half of one piece.
+ The amount $2/3$ is smaller than a full group of $4/5$, so the quotient must be below one. Keep two thirds and use the reciprocal of four fifths. The result is $2/3 times 5/4 = 5/6$.
]

= Keep track of the whole

A painter covers one third of a wall before lunch. After lunch he paints *half of what is left*. Has he painted five sixths of the wall?

#plate[
  #bars([Before lunch],strip(3,a:1,w:223pt),[After lunch],strip(3,a:1,b:1,w:223pt))
][The second job takes half of the two blank thirds. Only one third is still blank.]

== What does “of” point to?

Half of the entire wall would be $1/2$. Half of the *remaining* wall uses a smaller whole. At lunchtime the unpainted part is $1 - 1/3 = 2/3$. Take half of that.
$ 1/2 times (1 - 1/3) = 1/2 times 2/3 = 1/3 $

#worked[Collect the two jobs][
  The painter covered one third before lunch and another third after lunch. That makes two thirds. If the job description had said “another half of the original wall,” then the sum would have been $1/3 + 1/2 = 5/6$.
]

Before calculating, put a short label beside each fraction. Try “of the full wall” and “of the unpainted part.” A strip can show which label belongs to each.

#pagebreak(weak:true)
== Which operation first?

A group has three jars. Each holds $2/3$ cup of paint. The group uses half a cup in all. The amount left is
$ 3 times 2/3 - 1/2. $
Multiplication comes before addition and subtraction in an expression without grouping marks. Here all three jars contain two cups in total. Subtract half a cup to leave $1 thin frac(1,2)$ cups.

Now the instructions say to use half a cup from *each* jar. This time the three jars share a different repeated amount.
$ 3 times (2/3 - 1/2) = 3 times 1/6 = 1/2 $
Each jar has one sixth of a cup left. The parentheses tell you to find this amount first.

#idea[Read the grouping marks][
  Calculate inside parentheses first. Then perform multiplication and division from left to right. Finish additions and subtractions from left to right. A fraction bar groups its top and bottom separately.
]

#worked[Use the bar as a grouping mark][
  A supply contains $1/2$ cup of red paint and $1/4$ cup of white. Each sample uses $1/8$ cup of their mixture. Add the two amounts above the fraction bar before dividing.
  $ frac(1/2 + 1/4,1/8) = 3/4 div (1/8) = 6 $
  Six samples use six eighths of a cup, the full supply.
]

#pagebreak(weak:true)
== Use a bound

A club has $2 thin frac(1,4)$ yards of tape. A sign needs slightly less than half a yard, exactly $3/8$ yard. Before calculating, think about the count.

Four half-yard lengths would use two yards. So at least four signs will fit. Each sign needs more than a quarter yard. Nine quarter yards would use all the tape, so fewer than nine signs can fit.

#worked[Check the exact answer against the bounds][
  Two and a quarter yards are eighteen eighths. Each sign needs three eighths. Six signs fit. Six lies between our two bounds.
]

#practice[
+ Draw a strip for a tank that starts full. One fourth of the water is used, then one third of what remains. What fraction of the original amount is still in the tank?
+ Compute $2 times 3/4 - 1/2$ and $2 times (3/4 - 1/2)$. Explain the difference with two bottles of water.
+ A shop mixes $5/6$ pound of nuts with $1/3$ pound of raisins. How many full bags of $1/4$ pound can it make? How much is left over?
+ A walker travels $2/5$ of the route and then $1/4$ of the *whole* route. What fraction remains? Change the second part to one fourth of the *remaining* route. How does the answer change?
+ A student gives $7/20$ as the answer to $7/8 div (2/5)$. Use the divisor to explain why this is too small. Then find the exact answer.
+ A baker uses $3/4$ cup per loaf. She has $3 thin frac(1,2)$ cups. Estimate the number of full loaves by comparing with three and four cups. Then find the exact number of full loaves and the leftover amount.
][
+ After using a fourth, three fourths remain. A third of that is $1/3 times 3/4 = 1/4$ of the full tank. The two colored fourths are used up. The two blank fourths leave $2/4 = 1/2$.
  #align(center)[#strip(4,a:1,b:1,w:144pt,h:14pt)]
+ Two bottles at three quarters of a liter each hold one and a half liters. Remove half a liter in all to leave one liter. If you take half a liter from each, you leave one quarter in each, or half a liter together.
+ The mixture weighs $5/6 + 2/6 = 7/6$ pound. Four quarter-pound bags use one pound, leaving $1/6$ pound. Since one sixth is smaller than a quarter, a fifth bag cannot be filled.
+ For the whole route, use twentieths. The walker covers $8/20 + 5/20 = 13/20$, leaving $7/20$. For the changed route, $3/5$ remains at first. Keep three fourths of that to get $3/4 times 3/5 = 9/20$ left.
+ Since $2/5$ is less than one, dividing a positive amount by it gives a larger number. The proposed $7/20$ is smaller than $7/8$. Use the reciprocal to get $7/8 times 5/2 = 35/16 = 2 thin frac(3,16)$.
+ Three cups make four loaves. Four cups would allow five full loaves, since five take $15/4$ cups and six need $18/4$. The supply is between three and four cups. In quarters there are fourteen, giving four groups of three with two left. She makes four full loaves and keeps $2/4 = 1/2$ cup.
]

= A quilt for the reading room

Design a quilt for a reading bench. The plan uses square patches in three designs. Every finished patch measures $3/4$ foot along each side. The measurements already allow for seams.

#plate[
  #image("../art/fractions-garden.svg",width:77%,alt:"Six rows of eight squares. The left four columns have leaves. On the right are four rows of flowers and two rows of plain patches.")
][The bench quilt uses leaves, flowers and plain squares. Count rows and columns before counting designs.]

== Read the design

#worked[The whole surface][
  Six rows of eight make 48 patches. Every patch has the same area. That lets us use a fraction of the patch count to name the same fraction of the quilt's area.
]

Half the quilt is for leaves. The designer says the flowers should cover two thirds of the part left after the leaves. Check her claim with the picture. Work out the plain part before you count it square by square.

== How much cloth?

All fabric is measured by area. One patch is three quarters of a foot wide and three quarters of a foot tall. To find its area, draw a square foot and mark both directions in fourths.

#plate[
  #cloth(4,4,w:112pt,fill:(x,y)=>if x < 3 and y < 3 {leaf}else{white})
][The full grid is one square foot. The nine shaded sixteenths make one patch.]

#worked[Two ways to measure][
  You can multiply the number of patches by $9/16$ square foot per patch. Or find the full width and height of the finished quilt and multiply those two lengths. Both calculations cover the same surface.
]

== A narrow trim

The trim follows all four edges of the finished quilt. It adds no extra width to our model. The shop sells trim in rolls of $2 thin frac(1,4)$ feet. You can join pieces end to end, using every inch. Only whole rolls are sold.

Find the edge length in feet before dividing by the length per roll. A fraction of a roll in the calculation tells how much of the last roll to use. Decide how many full rolls to buy.

#pagebreak()
== Try a new arrangement

Now rearrange the same 48 patches into four rows of twelve. Keep each patch the same size. Will the amount of fabric change? Will the edge take the same trim?

#plate[
  #cloth(4,12,w:210pt,fill:(x,y)=>if x < 6 {leaf}else if x < 10 {clay}else{butter})
][Compare this long arrangement with the original. Count the patch edges on the outside of each quilt.]

#practice[
+ In the original drawing, how many patches have leaves? How many have flowers? Use the remaining area to check the designer's two-thirds claim.
+ Give each design's fraction of the whole in simplest form. Check that the three fractions add to one.
+ Find the original quilt's width and height in feet. Calculate the total area two ways.
+ How many square feet of flower fabric and of plain fabric are visible? Use the answers to find the leaf area by subtraction.
+ Find the length of trim needed around the original quilt. How many rolls must you buy? Give the unused trim in feet and as a fraction of a roll.
+ For the four-by-twelve arrangement, calculate the area and the length around the edge. Find how much more trim it needs and how many rolls to buy for that quilt alone.
+ Draw a third design with six rows of eight. Keep the leaf count at one half. This time put flowers on only one fourth of the remaining squares. Give the three counts and show how the plain fraction of the whole changes.
][
+ The left four columns have $6 times 4 = 24$ leaves. Of the 24 squares left, four rows of four have flowers, giving 16. The fraction $16/24$ simplifies to $2/3$, matching the plan. The other eight are plain.
+ Leaves cover $24/48 = 1/2$, flowers cover $16/48 = 1/3$, and plain fabric covers $8/48 = 1/6$. In sixths the sum is $3/6 + 2/6 + 1/6 = 6/6 = 1$.
+ The width is $8 times 3/4 = 6$ feet. The height is $6 times 3/4 = 9/2$ feet. Their product is $6 times 9/2 = 27$ square feet. Or take 48 patches of $9/16$ square foot each. Since 48 contains three sixteens, $48 times 9/16 = 27$.
+ Sixteen flower patches use $16 times 9/16 = 9$ square feet. Eight plain ones take half as much, $4 thin frac(1,2)$ square feet. From 27 subtract nine and then four and a half. The leaves cover $13 thin frac(1,2)$ square feet, half the whole.
+ Two widths make twelve feet and two heights make nine feet. The trim measures 21 feet. Divide $21 div (9/4) = 84/9 = 9 thin frac(1,3)$ roll lengths. Buy ten rolls. Their $22 thin frac(1,2)$ feet leave $1 thin frac(1,2)$ feet unused. This is two thirds of a roll since one third of the last roll was used.
+ The new width is $12 times 3/4 = 9$ feet and the height is $4 times 3/4 = 3$ feet. The same patches still cover 27 square feet. The edge measures $9 + 3 + 9 + 3 = 24$ feet, three feet more. Divide by $9/4$ to get $96/9 = 10 thin frac(2,3)$ roll lengths. Buy eleven rolls.
+ Keep the first four columns for the 24 leaves. A quarter of the other 24 squares gives six flowers. Fill one more column with them. The last three columns give eighteen plain squares. Their fraction changes from $1/6$ to $18/48 = 3/8$.
  #align(center)[#cloth(6,8,w:111pt,fill:(x,y)=>if x < 4{leaf}else if x==4{clay}else{butter})]
]
