#import "../press.typ": *
#show: course.with("multiplication", 8, 10, [How many pears did the orchard crew pick if every basket holds the same number?])
#start[You can add and subtract two-digit numbers, count by tens and read numbers with hundreds, tens and ones.][You will build a multiplication table, calculate larger products and use equal groups to plan a market day.]

#let peach = rgb("#f6d9bd")
#let sky = rgb("#c6dfe8")
#let cream = rgb("#f6ebbc")
#let ball(r,open:false) = circle(
  radius:r,fill:if open {white}else{accent},
  stroke:if open{1.8pt+rust}else{.7pt+ink})
#let array(m,n,r:5.5pt,split:0,cut:0) = grid(
  columns:n,gutter:4pt,align:center+horizon,
  ..range(m*n).map(i=>ball(r,open:(split>0 and i>=split*n) or (cut>0 and calc.rem(i,n)>=cut))))
#let bunch(n) = rect(radius:7pt,inset:6pt,stroke:.8pt+accent,fill:wash,
  grid(columns:calc.max(1,calc.ceil(n/2)),gutter:4pt,
    ..range(n).map(i=>ball(4.2pt))))
#let baskets(..groups) = grid(columns:groups.pos().len(),column-gutter:10pt,align:center+horizon,
  ..groups.pos().map(g=>bunch(g)))
#let blank = box(rect(width:13pt,height:13pt,stroke:1.1pt+rust,radius:2pt))
#let tiles(m,n,side:12pt,split:0,cut:0,shade:false,right:sky) = table(
  columns:n, inset:0pt, stroke:.7pt+accent,
  fill:(x,y)=>if split>0 and y>=split {if cut>0 and x>=cut{cream}else{peach}} else if cut>0 and x>=cut {right} else if shade {white} else {wash},
  ..range(m*n).map(i=>box(width:side,height:side)))
#let hopping(size,n,start:0) = {
  let svg = ""
  for i in range(n+1) {
    let x = str(36+80*i)
    svg += "<path d='M"+x+" 62v16' stroke='#1b3543' stroke-width='3.5'/>"
    svg += "<text text-anchor='middle' fill='#1b3543' x='"+x+"' y='111' font-size='31'>"+str(start+i*size)+"</text>"
    if i < n {
      svg += "<g transform='translate("+x+" 61)'><path d='M0 0Q38 -78 76 -5' fill='none' stroke='#a24423' stroke-width='4'/><path d='M80 0L60 -9L76 -18Z' fill='#a24423'/></g>"
    }
  }
  let axis="<path d='M36 70h"+str(80*n)+"' stroke='#1b3543' stroke-width='3.5'/>"
  image(bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 "+str(80*n+72)+" 118'>"+axis+svg+"</svg>"),
    format:"svg",width:(n+1)*37pt,alt:"Start at "+str(start)+". Take "+str(n)+" equal jumps of "+str(size)+" to the right.")
}

= Four baskets

Here are the first pears picked at the orchard. Cover three baskets. Count the pears in the basket you can see. Uncover another basket. What do you notice?

#plate[
  #image("../art/multiplication-pears.svg",width:100%,alt:"Four baskets in a row, each holding three pears.")
][Look for the stems. Each basket holds three pears.]

To find the total you can add all the groups.
$ 3 + 3 + 3 + 3 = 12 $

Try another way. Touch the baskets in turn and say “three, six, nine, twelve.” Each time you point to a new basket, you add three to the count.

== A shorter message

The fruit seller writes “4 groups of 3” on the basket tag. There is a shorter way to write the same thing.

#plate[
  #grid(columns:5,column-gutter:12pt,row-gutter:5pt,align:center+horizon,
    [$4$],[$times$],[$3$],[$=$],[$12$],
    [groups],[],[pears in each],[],[pears in all])
][Read this aloud as “four times three equals twelve.”]

The sign $times$ means *multiply*. In this book the first number will count the groups and the second will tell how many go in each group. We call the numbers we multiply *factors*. Their answer is the *product*.

#worked[What does the tag tell you?][
  A tag says $5 times 4$ apples. Set out five little boxes on paper. Draw four dots in each box. Now count in fours.
  $ 4 + 4 + 4 + 4 + 4 = 20 $
  The tag stands for twenty apples. Adding the numbers on the tag would give $5 + 4 = 9$, which counts one group of five and one of four.
]

#plate[
  #baskets(4,4,4,4,4)
][Each dot stands for one apple. The five boxes are a picture of the multiplication.]

== Are the groups equal?

#plate[
  #baskets(2,4,6)
][Three baskets, three different amounts. Would “three baskets of two” describe this picture?]

Count the fruit. The total is $2 + 4 + 6 = 12$. You cannot use the first basket as a guide to all three. If you do, $3 times 2$ counts only six pieces of fruit.

Try moving two from the last basket to the first. Now you have three groups of four. No fruit enters or leaves. You can use $3 times 4 = 12$ to count the new groups and learn the old total.

== Tell what is being counted

A packer puts three pears in each of four bags. The 4 counts bags. The 3 counts pears in one bag. There are twelve *pears* in all. Four bags still sit on the table.

#idea[Look inside a group][
  For each multiplication story, point to one whole group. Ask what repeats and how many times it repeats. Name the things in the total.
]

#practice[
+ Put two counters in each of six cups. Write an addition and a multiplication for the total.
+ A tray holds five muffins. A baker fills three trays. What does each factor count? Find the product.
+ Does $6 times 3$ describe a box of six pens beside a box of three pens? Give the two totals.
+ Four bags hold 5, 5, 5 and 3 apples. How many apples are there? Explain how to use a multiplication and one more step.
+ Make four equal groups from 16 small squares. Where would the next four squares go if you wanted to keep four equal groups?
][
+ Draw a pair in each of six cups. The total is $2 + 2 + 2 + 2 + 2 + 2 = 12$. The six pairs give $6 times 2 = 12$ counters.
+ Three counts trays. Five counts muffins in each. Add $5 + 5 + 5 = 15$. The product $3 times 5$ is 15 muffins.
+ The boxes have $6 + 3 = 9$ pens. Six groups of three would have $3 + 3 + 3 + 3 + 3 + 3 = 18$ pens. The multiplication describes a different arrangement and total.
+ Count the three full bags first. There are $3 times 5 = 15$ apples in those. Add the last three to get 18. Another way is to imagine four bags of five, then remove the two missing apples from 20.
+ Share the squares one at a time around four piles. After four rounds, each pile has four squares because $4 + 4 + 4 + 4 = 16$. Give one new square to each pile. Now $4 times 5 = 20$.
]

= Look from the other side

Place five counters in a row. Make two more rows just below it. Line up the counters in straight columns.

#plate[
  #array(3,5,r:8pt)
][An array of three rows of five. Move a finger across a row, then down a column.]

An *array* puts things in straight rows and columns. This one shows $3 times 5$. Count its rows by fives to find the product, 15.

== Turn your paper

Give the paper a quarter turn, keeping every counter in its place on the paper. The columns become rows. Count the rows again.

#plate[
  #grid(columns:3,align:center+horizon,column-gutter:24pt,row-gutter:6pt,
    array(3,5,r:7pt),[$arrow.r$],array(5,3,r:7pt),
    [$3 times 5$],[],[$5 times 3$])
][Five groups of three give the same fifteen counters.]

#worked[Count in a different order][
  The first count gives $5 + 5 + 5 = 15$. The next gives $3 + 3 + 3 + 3 + 3 = 15$. We just gave every counter a place in both counts.
]

Any rectangular array can turn. Switching factors keeps the same product. We call this the *commutative property* of multiplication.

== Keep the story straight

Three boxes of five pears and five boxes of three pears both have fifteen pears. The second order needs two extra boxes. If you are packing the pears, check which arrangement was ordered.

== One row or no rows

#plate[
  #grid(columns:3,align:center+horizon,column-gutter:28pt,row-gutter:5pt,
    array(1,4,r:6pt),array(4,1,r:6pt),grid(columns:1,row-gutter:2pt,..range(4).map(i=>rect(width:49pt,height:13pt,stroke:.9pt+accent))),
    [$1 times 4$],[$4 times 1$],[$4 times 0$])
][The last picture shows four empty trays. There are no counters in any of them.]

One row of four has four counters. Four rows of one also have four. Multiplying by one leaves the other factor as the product.

If four trays each hold zero pears, the total is $0 + 0 + 0 + 0 = 0$. If an order calls for zero trays of four, you send no pears either. Multiplying a whole number by zero gives zero.

== A rectangle hunt

How many ways can you make a full rectangle with twelve counters? Count a turned rectangle as the same shape. Begin with one row. Next try two equal rows, then three.

#plate[
  #grid(columns:1,row-gutter:10pt,align:center,
    array(1,12),array(2,6),array(3,4))
][The rectangles get taller as their rows get shorter.]

A fourth row would give four rows of three, a turn of the last picture. Could both sides be at least four? That would take at least $4 times 4 = 16$ counters. Our three shapes are all the possibilities.

#practice[
+ Draw two rows of six. Write a multiplication for both ways to view the array.
+ A tray holds seven rows of three cookies. How can you count them with just three groups?
+ Find $0 times 9$, $9 times 1$ and $1 times 9$. Give a reason for each.
+ The florist packs two boxes of eight and eight boxes of two. Do the orders use the same number of flowers? Do they use the same number of boxes?
+ Make all the different rectangular shapes you can with 18 counters. Count a turn as the same shape. Tell why you can stop.
][
+ Two rows of six show $2 times 6 = 12$. Turn the paper. Six rows of two show $6 times 2 = 12$. Each counter is on the paper both times.
  #align(center)[#grid(columns:3,column-gutter:14pt,align:center+horizon,
    array(2,6,r:4pt),[$arrow.r$],array(6,2,r:4pt))]
+ Look down each column. Each holds seven cookies. Three columns make $7 + 7 + 7 = 21$, so $7 times 3 = 3 times 7 = 21$.
+ Zero trays of nine hold no items. Nine trays each with one have nine items. One tray with nine has nine items. The products are 0, 9 and 9.
+ Both orders use 16 flowers because a two-by-eight array turns into an eight-by-two array. The first order uses two boxes, and the second uses eight.
+ The shapes are $1 times 18$, $2 times 9$ and $3 times 6$. Four rows of four use 16 and four rows of five need 20, so four equal rows cannot fit 18. If both sides were at least five, you would need at least 25. Every taller, narrower choice is a turn.
]

= Jumps of two, five and ten

Walk along an imaginary path. Take six jumps, landing two steps farther along each time. Where do you stop?

#plate[
  #hopping(2,6)
][Start at zero. Count the arches to find the number of jumps. Each arch covers two steps.]

A jump is a group of steps. The number of jumps is the first factor. The size of each jump is the second. Your path shows $6 times 2 = 12$.

== Make a list by jumping

The answers to $0 times 2$, $1 times 2$, $2 times 2$ and so on are *multiples of two*. Each new jump adds two to the previous answer.

#plate[
  #table(columns:7, inset:5pt,
    [Jumps],[0],[1],[2],[3],[4],[5],
    [By twos],[0],[2],[4],[6],[8],[10],
    [By fives],[0],[5],[10],[15],[20],[25],
    [By tens],[0],[10],[20],[30],[40],[50])
][Read down the column for four jumps. The jump size tells you which row to read.]

At each landing point on the twos path, you can group the steps into pairs. These multiples of two are called *even numbers*. Their last digits are 0, 2, 4, 6 or 8. Two more after a number ending in 8 takes you to the next ten. The last digits repeat.

== Hands and gloves

One glove has five finger spaces, counting the thumb. Two gloves have ten. Set out seven gloves. How many finger spaces do they have together?

#plate[
  #hopping(5,7)
][Land on 5, 10, 15 and so on. The last digits take turns, 5 and 0.]

#worked[Make pairs of gloves][
  Six gloves make three pairs, each with ten spaces. The last glove adds another five.
  $ 7 times 5 = 30 + 5 = 35 $
  The jump path agrees.
]

This trick works for any number of fives. Two fives always make ten. An unpaired five leaves a last digit of 5.

== Tens in a row

A shop sells stickers in strips of ten. Eight strips give eight tens, or 80 stickers. To work out $8 times 10$, you can count eight jumps by tens.

You can also think of $8 times 5$ as half of $8 times 10$. Cut every strip of ten into two equal parts. Give the first half of each strip to one friend and the second half to another.

#plate[
  #tiles(8,10,cut:5)
][Each side has eight rows of five. Two copies of 40 make 80.]

#idea[Build the next fact][
  If you know $8 times 5 = 40$, take one more jump of five for $9 times 5 = 45$. Add the group size when you increase the number of groups by one.
]

#practice[
+ Draw four jumps of five from zero. Name the four landing numbers. Which multiplication does the trip show?
+ Use pairs of fives to find $6 times 5$ and $9 times 5$.
+ Find $8 times 2$ and $2 times 8$. What changes about the jumps?
+ A box holds ten pins. How many pins are in nine full boxes? How many would be in nine half-full boxes with five pins each?
+ A child says 47 is a multiple of five because 45 is. Check the claim using two nearby jumps.
+ A dancer starts at mark 3 and takes five jumps of two. Is her landing mark $5 times 2$? Explain what the product measures.
][
+ Land on 5, 10, 15 and 20. There are four equal jumps of five, so the trip shows $4 times 5 = 20$.
+ Six fives make three pairs, or 30. Nine fives make four pairs and one extra five, or $40 + 5 = 45$.
+ Eight jumps of two give sixteen. Two jumps of eight give $8 + 8 = 16$. The distance is the same. The length of each jump and the count of jumps switch places.
+ Nine full boxes hold nine tens, giving $9 times 10 = 90$. Each half-full box has half as many pins. Four pairs of fives and one more five make 45.
+ Nine jumps from zero land on 45. The next jump lands on 50. The number 47 lies between these landing points, so it is not a multiple of five.
+ The distance covered is $5 times 2 = 10$ steps. Add the three already on the path to land at $3 + 10 = 13$. Starting at zero would make the landing mark equal to the product.
]

= Cut a hard fact in two

Here is a tray of pears. You already know how to count pairs. Can you use pairs to count the tray, even though there are three rows?

#plate[
  #array(3,8,r:6pt,split:2)
][Cover the row of rings. There are two full rows of eight solid dots.]

== Two rows and one more

Count the first two rows to get $2 times 8 = 16$. The row of rings adds eight. So $3 times 8 = 16 + 8 = 24$.

Turning the array tells us that $8 times 3$ is also 24. Try counting the threes aloud. One count should land on each of these numbers.

#plate[
  #hopping(3,8)
][Start at zero and make eight jumps of three. The last jump takes you from 21 to 24.]

#worked[A second cut][
  Cover the last three columns of the tray. The part showing has three rows of five. That gives fifteen pears. Uncover three rows of three more.
  $ 3 times 8 = (3 times 5) + (3 times 3) $
  The two parts give $15 + 9 = 24$ pears again.
]

The curved marks in this sum are *parentheses*. Work out what is inside each pair first. They help you see the two smaller arrays.

== Four comes from two doubles

To find $4 times 7$, double seven to get fourteen, then double fourteen. Why does that make four sevens?

#plate[
  #grid(columns:1,row-gutter:8pt,array(2,7),array(2,7,split:0,cut:0))
][Each piece holds fourteen dots. Stack them to make four rows of seven.]

Two copies of two rows give four rows. You have $14 + 14 = 28$ dots. Try the same method for four rows of nine. Double nine makes 18. Double 18 makes 36.

== Six comes from five and one

The shop needs six boxes of eight pears. You know that five eights make forty. Draw five rows. Now add a row for the sixth box.

#plate[
  #array(6,8,r:5pt,split:5)
][The first five rows give 40. One more row gives eight more pears.]

#worked[Six eights, two ways][
  Count five eights and one more. $40 + 8 = 48$.

  Or split the six rows down the middle into three rows and three rows. We counted three eights earlier and got 24. Two such groups give $24 + 24 = 48$.
]

== A rule for any cut

Keep every dot on one side of the cut or the other. Each part still has as many columns as the whole tray if you cut between rows.

#idea[The distributive property][
  Split a factor into a sum. Multiply *each part* by the other factor. Then add the products. For example,
  $ (4 + 2) times 7 = (4 times 7) + (2 times 7). $
]

Nell writes $(4 + 2) times 7 = 28 + 2$. Draw the cut. There are still seven dots in *each* of the two extra rows. Those rows add fourteen, so the sum is $28 + 14 = 42$.

#practice[
+ Find $3 times 7$ with a pair and one more row. Turn the array and write another fact.
+ Use two doubles to find $4 times 6$ and $4 times 8$.
+ Six rows of nine dots fill a page. Split at five rows and add the last row. How many dots?
+ Draw a rectangle showing $5 times 7$. Cut each row into a group of four and a group of three. Show that the two new products fit the original.
+ Find the missing part in $6 times 8 = (4 times 8) +$ #blank. Give the number of rows as well as the number of dots in that part.
+ Explain why $6 times 4$ and $3 times 8$ are equal without doing two separate sums.
][
+ Two rows of seven make 14. Add one more seven to get $3 times 7 = 21$. A turn gives $7 times 3 = 21$.
+ Double six to get twelve, then double twelve for $4 times 6 = 24$. Double eight to get sixteen, then double sixteen for $4 times 8 = 32$.
+ Five rows hold $5 times 9 = 45$ dots. The last adds nine. There are $45 + 9 = 54$ dots.
+ The two parts have $5 times 4 = 20$ and $5 times 3 = 15$ dots. Together they give $20 + 15 = 35$, the same as five sevens.
  #align(center)[#array(5,7,cut:4)]
+ Cutting away four rows leaves two rows of eight. Their $2 times 8 = 16$ dots fill the missing part. Check $32 + 16 = 48$.
+ Cut six rows of four into two sets of three rows of four. Put those rectangles side by side. The new array has three rows of eight and all the original dots.
]

= Build the whole table

A multiplication table keeps track of many arrays. Look down the left edge for one factor and across the top for the other. There is a product where the row meets the column.

#let chart(n,highlight:(7,8)) = {
  let p=highlight.at(0)
  let q=highlight.at(1)
  set text(size:if n>9 {11.7pt}else{13.2pt})
  table(columns:(if n>9 {26pt}else{35pt},)*(n+1), align:center+horizon,
    inset:(x:1.2pt,y:4pt),stroke:.55pt+rulecolor,
    fill:(x,y)=>if x==0 or y==0{wash}else if (x==p and y==q) or (x==q and y==p){peach}else if x==y{cream},
    ..range((n+1)*(n+1)).map(i=>{
      let x=calc.rem(i,n+1)
      let y=calc.floor(i/(n+1))
      if x==0 and y==0 {[$times$]} else if x==0 or y==0 {text(weight:"bold",fill:accent,str(x+y))}
      else {str(x*y)}
    }))
}
#plate[
  #chart(5,highlight:(3,4))
][Look for 12 in row 3, column 4. Find its partner in row 4, column 3.]

Try drawing your own table. Write the factors first. Fill the first row with single groups. Make the next row by adding each number at the top to the product just above your empty square.

== Seven and eight

For $7 times 8$, use five eights and two eights. Five eights make 40 and two eights make 16.

#plate[
  #tiles(7,8,split:5)
][The top five rows and the last two rows give $40 + 16 = 56$ squares.]

Eight rows can also be made by doubling four rows. Four sevens make 28. Double 28 to find eight sevens, or 56. A table has to agree on both sides of the line of square arrays.

== Nine is ten with a row gone

#plate[
  #grid(columns:2,row-gutter:6pt,column-gutter:36pt,align:center+horizon,
    tiles(10,7,side:10pt),tiles(9,7,side:10pt),[Ten sevens],[Nine sevens])
][Take one row of seven off the first rectangle to get the second.]

#worked[Which number do we take away?][
  Ten sevens give 70. Taking one *group* away means taking seven dots away.
  $ 9 times 7 = 70 - 7 = 63 $
  Check by adding one row to eight sevens. $56 + 7 = 63$.
]

== Beyond ten

Eleven groups are ten groups and one extra. To make $11 times 6$, start at 60 and add six. Twelve groups have two extra. For $12 times 6$, add twelve to 60.

How about $12 times 12$? Turn ten rows of twelve to get twelve tens, or 120. Two more twelves give 24. Put them together for 144.

#worked[Remember the twelves][
  To find twelve sevens, start with 70 for ten sevens. Double seven to get 14 for two sevens. Now add $70 + 14 = 84$. Try the same plan with twelve nines. Ninety and eighteen give 108.
]

#plate[
  #chart(12)
][The marked 56s go together. Follow the other marked cells diagonally to see the products of a number and itself.]

== Use the table to learn a fact

Pick a hard fact, say $8 times 9$. Before looking it up, use nine eights. Ten eights are 80, so nine eights give $80 - 8 = 72$. Check the table. Cover it. Draw an array or describe the row you took away.

Come back later and mix this fact with two you know. If you forget the answer, rebuild it from a nearby fact. Try to say both the product and a reason.

== One step down the diagonal

The diagonal of the table contains *square numbers*. Take the 25 in row 5, column 5. Its array has five rows of five. What does it take to grow this square into the next square?

#plate[
  #tiles(6,6,side:14pt,split:5,cut:5)
][A strip of five on the right, a strip of five below and one corner square make the new edge.]

There are eleven new squares. The next diagonal entry is $25 + 11 = 36$. If you count a whole row of six and a whole column of six, their shared corner appears twice. Count it just once.

#practice[
+ Read row 7 of the large table. Why does its next square always add seven when you move one place to the right?
+ Build $7 times 7$, $8 times 8$ and $9 times 9$ without looking. Check the diagonal.
+ Make $9 times 6$ from ten sixes, then make $9 times 8$ from ten eights. Describe the row removed each time.
+ Find $11 times 8$, $12 times 8$ and $12 times 11$. Use tens and smaller products.
+ Find every place where 24 occurs in the body of the large table. What do those squares tell you about packing 24 pears?
+ A product sits in row 8. The cell just above it says 49. Which column is it in, and what is the product?
+ Start with 36 squares in six rows of six. How many more squares will you need to build seven rows of seven? Label the new pieces.
][
+ The row reads 7, 14, 21, 28, 35, 42, 49, 56, 63, 70, 77, 84. A step to the right adds a new column to an array seven rows tall. That column holds seven dots.
+ Five sevens and two sevens give $35 + 14 = 49$. Double four eights to get $32 + 32 = 64$. Ten nines less one nine give $90 - 9 = 81$.
+ Remove a row of six from sixty to get $9 times 6 = 54$. Remove a row of eight from eighty to get $9 times 8 = 72$. The row length changes with the second factor.
+ Eleven eights give $80 + 8 = 88$. Twelve eights give $80 + 16 = 96$. Twelve elevens give $110 + 22 = 132$.
+ The pairs are $2 times 12$, $3 times 8$, $4 times 6$, $6 times 4$, $8 times 3$ and $12 times 2$. Each first number gives a box count and each second number the pears in each box. One box of 24 and 24 boxes of one both lie outside this table.
+ The row above is 7. Seven sevens give 49, so we are in column 7. Add one group of seven for row 8. The product is $49 + 7 = 56$.
+ Place six on the right and six beneath the old square. Add one corner. You need $6 + 6 + 1 = 13$ more. The total is $36 + 13 = 49$, matching seven sevens.
]

= Packs inside boxes

The orchard shop makes gift boxes. Each box holds three bags. Each bag holds four pears. A customer buys two boxes. Find the total number of pears.

#plate[
  #grid(columns:2,column-gutter:14pt,align:center+horizon,
    ..range(2).map(i=>rect(stroke:1pt+ink,inset:9pt,radius:4pt,baskets(4,4,4))))
][The large borders show the two boxes. The rounded packs inside are the bags.]

== Start with the bags

Count the bags across both boxes. There are $2 times 3 = 6$ bags. Each has four pears, so six bags contain $6 times 4 = 24$ pears.
$ (2 times 3) times 4 = 6 times 4 = 24 $

== Start inside one box

One box contains $3 times 4 = 12$ pears. Two boxes then give $2 times 12 = 24$ pears.
$ 2 times (3 times 4) = 2 times 12 = 24 $

We counted the same pears both ways. In the first calculation, the six stands for bags. In the second, the twelve stands for pears in one box. The final answer counts pears in the order.

#idea[The associative property][
  When multiplying three factors, you may multiply either neighboring pair first. A picture with boxes, bags and things inside the bags works for any three positive whole numbers. If any factor is zero, both orders give zero.
]

== Find a ten before you multiply

A market has five stalls. Each stall displays seven cards. Each card has two gold stars. How many stars are on display?

#worked[Move and group][
  Write $5 times 7 times 2$. You can switch the last two factors, just as you could turn a seven-by-two array. Now use the five and two together.
  $ (5 times 2) times 7 = 10 times 7 = 70 $
  Check from the story. Each stall has fourteen stars and five fourteens give 70 stars.
]

The five and two became an easy pair after we changed the order. Putting the parentheses around them shows which multiplication to do first.

== Twice as long, half as many

Arrange six short rows of five squares. Cut the rectangle in half between the third and fourth rows. Slide the bottom piece beside the top piece.

#plate[
  #grid(columns:3,align:center+horizon,row-gutter:6pt,column-gutter:12pt,
    tiles(6,5,split:3),[$arrow.r$],tiles(3,10,cut:5,right:peach),
    [$6 times 5$],[],[$3 times 10$])
][Each new row uses two old rows. No square gets lost or counted twice.]

In $6 times 5$, one factor has been halved and the other doubled. The product stays 30. This works with whole rows whenever you can pair all the rows.

#worked[Eight packs of 25][
  Pair the packs. Each pair holds $25 + 25 = 50$. Four groups of 50 make 200. Or pair them again to make two groups of 100.
  $ 8 times 25 = 4 times 50 = 2 times 100 $
]

What happens if you double just the number of packs? You have two copies of your first order. The product doubles as well.

#practice[
+ Four bags hold two trays each. Each tray has five cakes. Count the cakes by finding the number of trays first, then by finding the number of cakes in one bag first.
+ Choose an easy pair to find $5 times 13 times 2$. What does the pair make?
+ Find $4 times 15$ by halving one factor and doubling the other. Do it again to check.
+ Rae says $6 times 7 = 3 times 7$ because she can cut the rows in half. What happened to the other half? Repair the equation.
+ Can you pair all the rows of a five-by-eight array? Show how to make four rows of ten with the same counters.
+ Three crates hold four boxes each, with six glasses per box. Two full boxes break in transit and all their glasses break. How many glasses are still whole? Show two ways.
][
+ There are $4 times 2 = 8$ trays, with $8 times 5 = 40$ cakes. Each bag holds $2 times 5 = 10$ cakes, so four bags hold $4 times 10 = 40$.
+ The five and two give ten. Change the order to get $10 times 13 = 130$, which is thirteen tens.
+ Pair the four rows to get two rows of 30. Pair again to get one row of 60. All three products $4 times 15$, $2 times 30$ and $1 times 60$ count the same squares.
+ Rae kept only three rows. Put the other three beside them to make each row twice as long. The repaired equation is $6 times 7 = 3 times 14 = 42$.
+ Five rows would leave one unpaired. Turn the array to make eight rows of five. Pair the eight rows to get four rows of ten. All 40 counters are still there.
+ There were $3 times 4 = 12$ boxes, and ten boxes remain whole. They hold $10 times 6 = 60$ glasses. Or begin with $12 times 6 = 72$ glasses and remove $2 times 6 = 12$ broken ones to get 60.
]

= Three times as many

Lena uses six beads for a small bracelet. Jo makes a bracelet with *three times as many* beads. Does Jo use nine beads or eighteen?

#let copies(k,number,width:56pt) = grid(
  columns:(width,)*k,
  ..range(k).map(i=>rect(width:width,inset:5pt,fill:if calc.odd(i){peach}else{wash},stroke:.8pt+accent,align(center,number))))
#plate[
  #grid(columns:2,align:left+horizon,column-gutter:10pt,row-gutter:8pt,
    [Lena], copies(1,[6]),
    [Jo],copies(3,[6]))
][One part stands for Lena's six beads. Jo has three parts of that size.]

#worked[Count copies][
  Fill each of Jo's parts with six beads. The three groups hold $6 + 6 + 6 = 18$ beads. The product $3 times 6 = 18$ tells how many beads Jo uses.
]

== Three more or three times as many?

Suppose Dana uses *three more* beads than Lena. This time we need a copy of Lena's six and just three extra beads.

#plate[
  #grid(columns:2,align:left+horizon,column-gutter:10pt,row-gutter:7pt,
    [Lena],array(1,6),[Dana],array(1,9,cut:6),
    [Jo],grid(columns:3,column-gutter:11pt,
      array(1,6),array(1,6),array(1,6)))
][Dana has nine beads. Jo has eighteen. Trace Jo's row in three groups of six.]

The expression “three more” names the extra amount. “Three times as many” names the number of copies of the original amount. To find how many *more* beads Jo uses than Lena, compare $18 - 6 = 12$. That is two extra groups of six.

== Grow a drawing

Draw a flag five squares wide and two squares high. Make another flag three times as wide. Keep the height at two squares.

#plate[
  #grid(columns:1,row-gutter:11pt,align:left,
    tiles(2,5,side:14pt),
    grid(columns:3,column-gutter:0pt,tiles(2,5,side:14pt),tiles(2,5,side:14pt,shade:true),tiles(2,5,side:14pt)))
][Lay three small flags side by side. The height stays two. The width becomes fifteen.]

A change made by taking equal copies of a length is a kind of *scaling*. The number that multiplies the length is the *scale factor*. Here the width has a scale factor of three. The new flag covers three lots of ten squares, or thirty squares.

#worked[Change the height too][
  Keep the new width of fifteen. Now make the height three times the original two. That gives six rows of fifteen. Each pair of rows contains thirty squares. Three pairs make $3 times 30 = 90$ squares.

  The flag now fits three small flags across and three down. All nine copies of the first flag cover $9 times 10 = 90$ squares.
]

#practice[
+ A toy cart is four blocks long. A train is five times as long. Draw a strip for each. How many blocks long is the train?
+ Rosa has nine tickets. Lin has four more than Rosa. Seth has four times as many as Rosa. How many tickets do Lin and Seth each have?
+ A tree was two feet tall. Now it is four times as tall. How much height has it gained?
+ A sign is four squares wide and three high. Double its height only. How many squares does it cover now? Then double both original lengths. How many squares then?
+ Sami uses 12 stickers. Noor uses twice as many as Sami. Tess uses three times as many as Noor. How many times as many as Sami does Tess use? Give the sticker count too.
][
+ Draw one part of length four and a strip of five such parts. The train is $5 times 4 = 20$ blocks long.
+ Add four to get Lin's $9 + 4 = 13$ tickets. For Seth make four copies of nine. Double nine gives 18, and doubling again gives $4 times 9 = 36$ tickets.
+ Four copies of two feet give $4 times 2 = 8$ feet now. The tree was already two feet tall, so it gained $8 - 2 = 6$ feet.
+ Double three to get six rows. Six rows of four cover 24 squares. With both lengths doubled you get six rows of eight, covering 48 squares. There are four copies of the original twelve-square sign.
+ Noor uses two copies of Sami's twelve, or 24. Tess has three groups of those two copies. That makes $3 times 2 = 6$ copies of Sami's amount, or $6 times 12 = 72$ stickers.
]

= Measure a floor with squares

A shopkeeper wants a mat to go under a stand. She draws a rectangle on square paper. How many squares of material will it take to cover the rectangle?

#plate[
  #tiles(4,7,side:21pt)
][Seven squares fit across. The next row fits another seven. Count all four rows.]

The *area* of a flat shape tells how much surface it covers. Fit equal squares over the shape without gaps or overlaps. Their count gives the area in square units.

#worked[From rows to area][
  Use a square one foot long on each side. We call its area one *square foot*. The mat is seven feet wide and four feet tall. Each of the four rows takes seven squares.
  $ 4 times 7 = 28 $
  The mat covers 28 square feet.
]

With whole numbers of feet, one length tells how many squares fit in each row. The other counts the rows. Multiplying the two lengths gives the area in square feet.

== The edge is a different job

Ribbon goes around the *perimeter*, the distance around the outside. Start at a corner. Travel across seven steps, down four, back seven and up four.

#plate[
  #grid(columns:3,align:center+horizon,gutter:6pt,
    [],[7 feet],[], [4 feet],tiles(4,7,side:18pt),[4 feet], [],[7 feet],[])
][Each step along a square edge measures one foot. The inside edges need no ribbon.]

Add the four lengths. The ribbon must be $7 + 4 + 7 + 4 = 22$ feet long to go around exactly once. Write “feet” for a distance and “square feet” for an area.

== A corner for a post

One corner of the floor holds a post. The mat must fit around it. Three squares across and two rows down have to come off the top right of a rectangle eight squares across and five rows deep.

#let cutout(n,m,w,h) = table(columns:n,stroke:none,inset:0pt,
  ..range(n*m).map(i=>{
    let c = calc.rem(i,n)
    let r = calc.floor(i/n)
    let gap = r < h and c>=n - w
    let edge = if gap {(x:.45pt+rulecolor,y:.45pt+rulecolor)} else {.9pt+accent}
    table.cell(fill:if gap{white}else if r < h {peach}else{wash},
      stroke:edge,box(width:19pt,height:19pt))
  }))
#plate[
  #cutout(8,5,3,2)
][The pale corner is space for the post. Count only the shaded squares.]

#worked[Start large, then remove][
  The full rectangle has $5 times 8 = 40$ squares. The post takes up $2 times 3 = 6$ squares. The new mat covers $40 - 6 = 34$ square units.
]

#worked[Build the shape in two pieces][
  Across the bottom there are three complete rows of eight, giving 24 squares. The top has two shorter rows. Each has $8 - 3 = 5$ squares. Those rows give ten more, so $24 + 10 = 34$.
]

Both methods work because each needed square is counted once. You can even draw a vertical cut and find a third method.

== Use area to check a product

For $8 times 7$, picture eight rows of seven. Cover the first six rows. They hold $6 times 7 = 42$ squares. The last two rows have fourteen. A product of 54 would be too small. The count must be $42 + 14 = 56$.

#practice[
+ A rectangle has three rows of nine one-inch squares. Find the area in square inches and the perimeter in inches.
+ Use twelve squares to make a two-by-six rectangle and a three-by-four rectangle. Compare the areas and the perimeters.
+ Cut a corner of three rows of two squares out of a seven-by-nine rectangle. Find the remaining area in square units.
+ For the pictured mat around the post, split with a vertical line. Find the two smaller areas and check the total.
+ A gardener says “My patch measures five feet by six feet, so I need 30 feet of fence.” How much fence does the whole rectangle need? What does the 30 measure?
+ A long row of eight unit squares has the same area as a rectangle with two rows of four. Draw both. Which shape has more unit edges around the outside, and how many more?
][
+ Three rows of nine cover $3 times 9 = 27$ square inches. Add four sides for the perimeter, $9 + 3 + 9 + 3 = 24$ inches.
+ Both areas are twelve square units. The first perimeter is $2 + 6 + 2 + 6 = 16$ units. The second is $3 + 4 + 3 + 4 = 14$ units. The longer, thinner rectangle has two more units around its edge.
+ The full area is $7 times 9 = 63$. Remove $3 times 2 = 6$ squares. The remaining area is $63 - 6 = 57$ square units.
+ Split just to the left of the missing corner. The left rectangle has five rows of five, giving 25 squares. On the right there are three rows of three below the post. The total is $25 + 9 = 34$ square units.
+ The four sides together need $5 + 6 + 5 + 6 = 22$ feet of fence. The product $5 times 6 = 30$ measures the area in square feet.
+ The long row has eight unit edges above and eight below, with one at each end. That gives 18. The two-by-four rectangle has $4 + 2 + 4 + 2 = 12$ outside edges. The long row has six more.
  #align(center)[#grid(columns:1,row-gutter:8pt,align:center,tiles(1,8),tiles(2,4))]
]

= Tens, hundreds and estimates

Each tray holds 30 apples. The apples are lined up in three rows of ten. How many apples are on four trays?

#plate[
  #grid(columns:2,gutter:11pt, ..range(4).map(i=>tiles(3,10,side:9pt)))
][Every little row stands for a ten. Count the rows across all four trays.]

#worked[Give the answer its unit][
  Each tray has three tens. Four trays hold $4 times 3 = 12$ tens. Ten tens make a hundred, leaving two tens. Twelve tens are 120 apples.
  $ 4 times 30 = 120 $
]

The facts $4 times 3 = 12$ and $4 times 30 = 120$ belong together. With 30 in a group, each thing you counted in the smaller fact is now a *ten*.

== Ten copies of any whole number

One packet contains 24 stickers. Ten packets contain ten copies of 24, which you can also see as 24 tens by turning an array. Make two hundreds from twenty of the tens. The last four tens give forty.

#plate[
  #table(columns:4, [Amount],[Hundreds],[Tens],[Ones],
    [24],[0],[2],[4],
    [$10 times 24$],[2],[4],[0])
][Each digit of 24 moves to a place worth ten times as much. There are no single ones left.]

Read the product as 240. If you start with 40, ten copies give 40 tens, or 400. The zero in 40 keeps its job in the next place to the left. The new ones place is empty, so we write a zero there too.

== A ten times a ten

What if a warehouse fills twenty trays with thirty apples each? One way is to make two stacks of ten trays. Each stack holds 300 apples. Two such stacks hold 600.

#plate[
  #grid(columns:3,gutter:5pt, ..range(6).map(i=>tiles(10,10,side:7pt)))
][Twenty rows of thirty little squares. Each separate ten-by-ten block holds one hundred.]

#worked[Group the tens][
  The 20 is two tens. The 30 is three tens. The rectangle has two rows of three big blocks. That makes $2 times 3 = 6$ hundreds, or 600.
]

== Thousands enter the picture

Ten hundreds make *one thousand*. Write it 1,000. A comma helps us see the last three places. In 2,400 there are two thousands and four hundreds.

Think of $6 times 400$. Six groups of four hundreds give 24 hundreds. Two sets of ten hundreds make two thousands. Four hundreds stay. The product is 2,400.

== Estimate before you write

There are 48 oranges on each of six trays. Is the total closer to 30 or 300? Try two nearby tens.

#plate[
  #table(columns:3,[In each],[Trays],[In all],
    [40],[6],[240],
    [48],[6],[?],
    [50],[6],[300])
][The middle answer must be above 240 and below 300.]

#worked[Find a close estimate][
  Forty-eight is two short of fifty. Six trays of fifty give an estimate of 300. The trays have two fewer each. Remove $6 times 2 = 12$ oranges. The exact count is $300 - 12 = 288$.
]

A useful estimate keeps the sizes of both factors in mind. You can often tell which side of the estimate the exact answer will be on.

#practice[
+ Fill in the units for $7 times 50$. How many tens? How many ones in all?
+ Find $10 times 63$ and $10 times 90$. Explain how the places change.
+ Draw the big blocks for $30 times 40$. How many hundreds does the product contain? Write the number.
+ Use a smaller fact to find $8 times 300$.
+ A van carries nine crates of 39 apples. Estimate with forty per crate. Use the estimate to find the exact count.
+ Kim counts 50 trays of 60 apples as five groups of 60 and gets 300. Which factor of ten has Kim missed? Fix the product.
][
+ Seven groups of five tens give $7 times 5 = 35$ tens. Thirty tens make three hundreds, so the total is 350 ones.
+ The six tens and three ones of 63 become six hundreds and three tens, or 630. Nine tens become nine hundreds for $10 times 90 = 900$.
+ Draw three rows of four blocks, each a ten-by-ten square. That gives twelve hundreds. Ten hundreds make a thousand and two more give 200, so the product is 1,200.
+ Eight threes make 24. Here the threes are hundreds, so the total is 24 hundreds, or 2,400.
+ At forty per crate, nine crates would hold exactly 360. Each crate has one fewer, so take away nine. The exact count is $360 - 9 = 351$ apples.
+ Kim has used just one factor of ten, as in $5 times 60 = 300$. There are ten times as many groups in $50 times 60$. The product is thirty hundreds, or 3,000.
]

= Multiply a column at a time

A gardener buys four trays. Each holds 263 small pots. Estimate the order first. Four groups of 200 make 800. Four groups of 300 make 1,200. We expect a product between those two numbers.

== Keep the parts in view

Split 263 into hundreds, tens and ones. Draw a long strip in three parts for each tray. Put the four strips together.

#let gridprod(xs,ys,ws,hs) = {
  let n=xs.len()
  let m=ys.len()
  table(columns:(40pt,)+ws, rows:(24pt,)+hs,align:center+horizon,inset:1pt,
    stroke:(x,y)=>if x>0 and y>0 {1pt+accent}else{none},
    fill:(x,y)=> if x>0 and y>0 { (wash,sky,peach,cream).at(calc.rem((y - 1)*n+x - 1,4)) },
    [],..xs.map(i=>text(weight:"bold",str(i))),
    ..range(m).map(i=>(text(weight:"bold",str(ys.at(i))),)+xs.map(j=>str(j*ys.at(i)))).flatten())
}
#let longprod(a,b,total,carry:(),rows:()) = {
  let k=total.len()
  let row(q)=range(k).map(i => if i< k - q.len() {[]}else{q.at(i+q.len() - k)})
  let parts=()
  for (i,d) in rows.enumerate() {
    parts.push(if i>0 {[$+$]}else{[]})
    parts += row(d)
  }
  if rows.len()>0 {parts.push(table.hline(stroke:1pt+ink))}
  table(columns:(22pt,)*(k+1),inset:2.5pt,
    align:center+horizon,stroke:none,fill:(x,y)=>if x>0 and calc.even(k - x){wash},
    ..(if carry.len()>0 {([],)+carry.map(s=>text(size:.8em,fill:rust,s))}else{()}),
    [],..row(a),[$times$],..row(b),table.hline(stroke:1pt+ink),..parts,[],..row(total))
}
#plate[
  #gridprod((200,60,3),(4,),(131pt,78pt,52pt),(48pt,))
][Read each top label for a part of 263. Each box gives four copies of that part. We widened the smaller boxes to fit the numbers.]

#worked[Three smaller products][
  The hundreds give $4 times 200 = 800$. The tens give $4 times 60 = 240$. The ones give $4 times 3 = 12$. These are called *partial products*. Add them to get the full product.
  $ 800 + 240 + 12 = 1052 $
  The order contains 1,052 pots, between our two estimates.
]

== Use less space on paper

In a column calculation, put 263 above 4. You can use this order because $263 times 4 = 4 times 263$. Start on the right with the ones. Like addition, this gives you a chance to trade ten ones for a ten before you finish the tens column.

#plate[
  #grid(columns:3,column-gutter:10pt,row-gutter:7pt,align:center+horizon,
    longprod("263","4","   2",carry:("","","1","")),
    longprod("263","4","  52",carry:("","2","1","")),
    longprod("263","4","1052",carry:("","2","1","")),
    [Ones],[Tens],[Hundreds])
][The small numbers are waiting to be added in the next column. A small 1 here is one ten. The small 2 is two hundreds.]

#worked[Read every mark][
  *Ones.* Four threes give 12 ones. Write 2 ones and put one new ten above the 6.

  *Tens.* Four sixes give 24 tens. Add the one waiting ten. Now you have 25 tens. Write 5 tens and put two hundreds above the 2.

  *Hundreds.* Four twos give eight hundreds. Add the two waiting hundreds. Ten hundreds make one thousand. Write 0 hundreds and 1 thousand.
]

We multiplied before adding the small mark. The extra ten already came from multiplying all four trays of ones. It needs to enter the total just once.

== A zero inside a number

Six boxes each hold 407 paper labels. Try the columns on paper before reading on.

#plate[
  #longprod("407","6","2442",carry:("","","4",""))
][The zero in 407 holds the tens place. It has work to do when four tens arrive from the ones.]

Six sevens give 42. Record two ones and carry four tens. The boxes have zero whole tens in their middle place, so six times that digit gives zero. Add the four waiting tens. Finally six fours give 24 hundreds. Read the total as 2,442.

#idea[Check with the parts][
  Six groups of four hundred make 2,400. Six sevens add 42. Their sum, 2,442, matches the column result. A missing place would change the size of the answer.
]

#practice[
+ Find $3 times 42$ by splitting into 40 and 2. Then use columns.
+ A tray has 38 cells. Find how many cells are in five trays. Explain the zero in your answer.
+ Calculate $6 times 147$. Tell how much each small mark is worth.
+ Find $7 times 306$. Why is the tens digit of your answer different from the tens digit of 306?
+ A helper tries $8 times 25$. After writing 0 ones and carrying 4 tens, he computes $8 times (2+4)$ for the tens. Explain what should happen and check the answer by pairing groups.
+ Eight teams need 125 tickets each. Estimate between two easy products and then find the exact total. Is one pack of 1,000 tickets enough?
][
+ Three forties make 120 and three twos make six, so the total is 126. In columns the ones give 6 and the tens give twelve tens. Record 126.
+ Five eights give forty ones. Write 0 for the single ones and carry four tens. Five threes give fifteen tens. Add four to get nineteen tens, or 190 cells.
+ Six sevens give 42. Keep two and carry four tens, worth 40. Six fours plus four give 28 tens. Keep eight and carry two hundreds, worth 200. Six hundreds plus two hundreds give eight hundreds, for a total of 882.
  #align(center)[#longprod("147","6","882",carry:("2","4",""))]
+ Seven sixes give forty-two ones. Keep two and carry four tens. Seven times zero tens gives zero, so the four waiting tens appear in the product. Seven threes give 21 hundreds. Altogether there are 2,142.
+ The 4 tens were made from all eight groups of five ones. Add them only once. Eight twos give 16 tens. Add four to get 20 tens, or 200. Pairing groups gives four fifties, also 200.
+ Eight hundreds give 800 and eight two-hundreds give 1,600. For the exact answer, add $8 times 25 = 200$ to 800. You get 1,000 tickets. One pack fits exactly.
]

= When both factors have two digits

The orchard packs fourteen crates of 23 apples each. Draw fourteen rows of 23 squares. Cut after the tenth row. Cut each row after the twentieth square.

#plate[
  #tiles(14,23,side:9pt,split:10,cut:20)
][Four pieces appear. Trace the cuts. A long row has twenty squares and three more.]

== Count each piece

#plate[
  #grid(columns:2, column-gutter:0pt, gridprod((20,3),(10,4),(180pt,27pt),(90pt,36pt)),box(width:40pt))
][The two top pieces have ten rows. The lower pieces have four. The labels show the number of squares inside each piece.]

#worked[Keep every part][
  The top pieces have $200 + 30 = 230$ apples. That counts ten full crates. The bottom pieces have $80 + 12 = 92$ apples. That counts four full crates.

  Together the fourteen crates have $230 + 92 = 322$ apples. Split either side first and you still count all four pieces.
]

== Two rows on paper

In columns, we often put the larger number on top. Here we multiply 23 by the four ones of 14, then by the one ten.

#plate[
  #grid(columns:2,row-gutter:4pt,column-gutter:18pt,align:center+horizon,
    longprod("23","14","322",rows:("92","230")),
    table(columns:2,inset:5pt, [Crates],[Apples],[4],[92],[10],[230],[14],[322]))
][The 92 belongs to four crates. The 230 belongs to ten crates. Line up the ones and add.]

Why write the zero in 230? The second step multiplies by *ten*. There are twenty-three tens, so there are no loose ones. Writing 23 on that line would count only one more crate. You would have counted five crates.

== Watch a larger one

Find $47 times 36$. Start with six copies of 47. Then find thirty copies of 47.

#plate[
  #grid(columns:3,align:center+horizon,row-gutter:6pt,column-gutter:10pt,
    longprod("47","6","282",carry:("","4","")),
    longprod("47","3","141",carry:("","2","")),
    longprod("47","36","1692",rows:("282","1410")),
    [Six copies],[Three copies],[All copies])
][Three copies make 141. Thirty copies make 141 tens, or 1,410. Keep the small marks for the two steps separate.]

#worked[Multiplying by tens][
  Six sevens give forty-two. Write 2 and carry 4. Six fours plus four make 28. The first partial product is 282.

  Start again with fresh marks. Three sevens give 21. Write 1 and carry 2. Three fours plus two give 14. This gives 141. For *thirty* copies we need 1,410.

  Now add $282 + 1410 = 1692$. The product is 1,692.
]

== A quick size check

Replace 47 by 40 and 36 by 30. Both factors are now smaller, so our answer should be above $40 times 30 = 1200$. Increase them to 50 and 40 instead. The answer should be below $50 times 40 = 2000$.

For a closer check, work out $50 times 36 = 1800$. That is three extra groups of 36. Remove $3 times 36 = 108$ to get 1,692 again.

#practice[
+ Split a rectangle with 12 rows of 16 squares. Write the four small products and the total.
+ Find $34 times 22$ using two rows on paper. What is the value of the 2 on the left in 22?
+ A helper writes 185 and 74 as the two partial products for $37 times 25$. Fix the second row and add.
+ Find $58 times 43$. Estimate first with nearby tens. Check by using 60 and taking off two groups.
+ A school orders 24 boxes of 106 pencils. Use the same two-row plan. Show where the zeros belong.
+ A plant nursery has 19 racks with 28 pots on each. Find the count two ways. Which way uses fewer steps?
][
+ Split 12 into 10 and 2. Split 16 into 10 and 6. The pieces are $10 times 10 = 100$, $10 times 6 = 60$, $2 times 10 = 20$ and $2 times 6 = 12$. Adding gives 192.
+ The right 2 gives $2 times 34 = 68$. The left 2 means twenty, so its row is $20 times 34 = 680$. The product is $68 + 680 = 748$.
+ Five copies give 185. The other factor is twenty. Two copies of 37 give 74, so twenty copies give 740. The product is $185 + 740 = 925$.
+ Use $60 times 40 = 2400$ as an estimate. The ones row gives $3 times 58 = 174$. The tens row gives $40 times 58 = 2320$. Add to get 2,494. Check by removing $2 times 43 = 86$ from $60 times 43 = 2580$, leaving 2,494.
+ Four copies of 106 give 424. Twenty copies give 2,120. The first zero in 106 shows there are no whole tens in that column of each box count. The final zero in 2,120 holds the ones place in the tens row. Add for 2,544 pencils.
  #align(center)[#longprod("106","24","2544",rows:("424","2120"))]
+ Use $9 times 28 = 252$ and $10 times 28 = 280$. Adding gives 532 pots. A shorter route is to take one rack away from twenty. That gives $560 - 28 = 532$.
]

= Count the choices

A snack stand packs one fruit and one baked item in each bag. Choose an apple or a pear. Then choose a cracker, muffin or bagel. All the choices are in stock.

#plate[
  #image("../art/multiplication-menu.svg",width:96%,alt:"The fruits are an apple and a pear. The baked items are a cracker, a muffin and a bagel.")
][Choose one item from the left and one item from the right. Two bags are different if either item changes.]

There are five items on the menu. Are there five different snack bags? Try listing the bags. Keep the apple fixed first. Go through every baked item before you switch fruits.

#plate[
  #table(columns:4,inset:5pt, [Fruit],[Cracker],[Muffin],[Bagel],
    [Apple],[A and C],[A and M],[A and B],
    [Pear],[P and C],[P and M],[P and B])
][In the table, A stands for apple and P for pear. Follow a fruit's row to see every bag you can make with it.]

#worked[Count without repeating][
  There are three bags with an apple and three with a pear. The two rows share no bag. That gives $3 + 3 = 2 times 3 = 6$ choices.

  You could also count by columns. Each baked item goes with two fruits. That gives $3 times 2 = 6$.
]

The product counts *kinds of bags*. A stand with enough food can sell many bags of any one kind.

== Add a third choice

Every bag comes with one drink, water or milk. For every pair of foods, there are two ways to choose the drink.

#plate[
  #table(columns:3, [Foods with apple], [Water], [Milk],
    [Apple and cracker], [ACW],[ACM],
    [Apple and muffin], [AMW],[AMM],
    [Apple and bagel], [ABW],[ABM])
][Each code lists fruit, baked item, drink, in that order. This table covers only the apple bags.]

There are six choices with an apple and six with a pear. Or use all six food pairs and multiply by two drinks. Both counts give $2 times 3 times 2 = 12$ choices.

== When one choice is missing

The baker runs out of muffins. Now each fruit goes with two baked items. Two fruits, two baked items and two drinks give $2 times 2 times 2 = 8$ choices.

What if there are muffins after all, but the stand offers them *only with pears*? Go back to the original list. Cross out the apple-and-muffin food pair. Cross out both drink choices for that pair.

#worked[Different numbers in the rows][
  The apple row now gives $2 times 2 = 4$ choices with drinks. The pear row still gives $3 times 2 = 6$. Add them to get ten choices. Check by removing two of the original twelve.
]

#idea[When a product counts choices][
  Start with the first choices. Count the options that go with *each* one. When that count is always the same, multiply. When it varies, split the list into equal groups where you can, then add their totals.
]

== Does order make a new choice?

A helper lists “apple with bagel” and then “bagel with apple.” Open the bags. The contents match. In this problem each bag has one fruit and one baked item. Listing the fruit first keeps you from counting the same bag twice.

For a two-letter code, order can matter. The letter A then B is a different code from B then A. Read the question before you count.

#practice[
+ A label has one of three shapes and one of four colors. How many labels are possible if every shape can have every color?
+ Five shirts can each be worn with three pairs of pants. How many outfits? What changes if you add a choice of two hats and wear one?
+ For the full snack menu with drinks, how many bags include a muffin? How many include water?
+ Keep all the fruit and baked items. Milk is offered only with a cracker. Water still goes with everything. How many choices are there now?
+ Choose a two-letter code from A, B and C. Repeating a letter is allowed. List the codes in rows. How many if the two letters must be different?
+ There are three paths from the orchard to a gate and four from that gate to the market. A fourth path from the orchard goes straight to the market. How many different trips, always moving toward the market?
][
+ Each of three shape rows has four colors. All the labels occur once, so $3 times 4 = 12$.
+ Each shirt gives three outfits. Five shirts give $5 times 3 = 15$. Each outfit can go with two hats, making $15 times 2 = 30$ outfits with hats.
+ With muffin fixed, choose one of two fruits and one of two drinks, giving $2 times 2 = 4$. With water fixed, choose one of two fruits and one of three baked items for six.
+ Water gives all six food pairs. For milk, the cracker is fixed and there are two fruits. This gives $6 + 2 = 8$.
+ The rows in this grid show $3 times 3 = 9$ codes. Remove AA, BB and CC, the three marked cells. Two choices remain in each row, giving six.
  #align(center)[#table(columns:3,fill:(x,y)=>if x==y{peach},inset:5pt,
    [AA],[AB],[AC],[BA],[BB],[BC],[CA],[CB],[CC])]
+ For each of the three ways to the gate there are four ways on to the market. That gives twelve trips. The direct path is one more, so there are $12 + 1 = 13$ trips.
]

= Open the orchard market

It is the morning of the fruit market. Your crew must lay out tables, fill baskets and make signs before the doors open. You have a floor plan and an order sheet. Will everything fit?

#let market = {
  let n=15
  let m=10
  table(columns:n,inset:0pt,stroke:.55pt+rulecolor,
    ..range(n*m).map(i=>{
      let x=calc.rem(i,n)
      let y=calc.floor(i/n)
      let tabletop=calc.rem(x,4) < 3 and calc.rem(y,4) < 2
      table.cell(fill:if tabletop {peach}else{white},box(width:17pt,height:17pt))
    }))
}
#plate[
  #market
][Each small square is one square foot. A shaded rectangle is a table. The white spaces form paths between the tables.]

The room is 15 feet across and 10 feet deep. Each table is three feet across and two feet deep. There are no extra gaps at the edges. Count the tables by rows. There are three rows, each with four tables, giving twelve tables.

#worked[Check the width][
  Four table widths give $4 times 3 = 12$ feet. There are three gaps one foot wide between the four tables. Add those three feet to get fifteen. The row fits.
]

== Fill the baskets

Each table needs three baskets, each with eight good pears. Pears arrive in crates. Each crate has a tray of four rows of four pears.

#plate[
  #table(columns:2,
    [Order sheet],[Count],
    [Tables],[12],
    [Baskets per table],[3],
    [Pears per basket],[8],
    [Crates delivered],[19],
    [Bruised pears in all],[11])
][The bruised pears are already included in the delivery. Set them aside before filling the baskets.]

#worked[Count one table first][
  A table needs $3 times 8 = 24$ pears. For all twelve tables you need twelve copies of 24. A check is to count all the baskets first, then multiply by eight.
]

== Make the signs

Every table will get two signs, one at the front and one at the back. You have enough materials for all the signs. The crew wants a different design for each sign.

#plate[
  #table(columns:2,
    [Choose one], [Choices],
    [Border],[Spots, stripes, waves],
    [Picture],[Pear, apple, plum, peach],
    [Ribbon],[Green, gold])
][You can combine any border, picture and ribbon.]

#pagebreak()
== Help the cashier

Boxes of fruit cost 35 cents each. A neighbor buys 28 boxes. A helper writes a bill for 280 cents. A second helper says the bill must be close to 1,000 cents.

Find the exact bill. Keep the units of money in cents throughout. The boxes for sale come from a separate supply. The display pears stay on the tables.

#practice[
+ Use the floor plan to check the room's depth. Include both gaps between table rows.
+ Find the whole floor area and the table area. How many square feet are left for walking? Check by counting white rows and columns without counting any square twice.
+ How many pears do all the baskets need? Use both methods from the order sheet.
+ Estimate the delivery with 20 crates. Then find the actual delivered count and the number of good pears. Can the crew fill every basket? Find the shortage or spare amount.
+ Can every sign have a different design? Show an orderly plan that would use all the possible designs without repeats.
+ Who is closer on the bill? Calculate it using two partial products and check by starting with 30 boxes.
+ A late inspection finds six more bruised pears among the good ones. The crew must still put the same number of pears in every basket. What is the largest number each basket can now have? Explain how you know.
][
+ Three rows, each two feet deep, take six feet. Two gaps, each two feet deep, take four more. The depth is $6 + 4 = 10$ feet, matching the room.
+ Ten rows of fifteen give 150 square feet. Each table covers $2 times 3 = 6$ square feet and twelve cover 72. The paths have $150 - 72 = 78$ square feet. Count the four full white rows for $4 times 15 = 60$. In each of the six other rows there are three white squares, another 18. That gives 78 again.
+ Twelve tables need $12 times 24 = 240 + 48 = 288$ pears. Or use $12 times 3 = 36$ baskets. Thirty baskets need 240 pears and six need 48, giving 288.
+ Each crate has $4 times 4 = 16$ pears. Twenty crates would have 320. One fewer means $320 - 16 = 304$ delivered. Set aside eleven bruised pears to get 293 good ones. The 288 needed leave five spare.
+ Twelve tables need $12 times 2 = 24$ signs. There are $3 times 4 times 2 = 24$ designs. For each border use the four pictures in order. Make a green and a gold version of each. Then move to the next border. Each design appears once.
+ Eight boxes cost $8 times 35 = 280$ cents. Twenty more cost $20 times 35 = 700$ cents. The bill is 980 cents, close to the second helper's estimate. Thirty boxes would cost 1,050 cents. Remove 70 cents for two boxes to get 980 again.
+ Now there are $293 - 6 = 287$ good pears. Eight per basket would take 288, one too many. Seven per basket takes $36 times 7 = 252$, which fits. Seven is the largest possible equal count. There are 35 spare, one short of a full extra round.
]
