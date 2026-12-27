#import "../press.typ": *
#show: course.with("ratios", 10, 13, [How many identical packs can you make at most if you use all twelve sun tiles and all eighteen moon tiles?])
#start[You can multiply and divide whole numbers, work with equivalent fractions, and measure with decimals.][You will scale patterns, compare mixtures and rates, share a total, draw to scale, and plan a tiled courtyard with a fixed budget.]

#let teal=rgb("#b7dddc")
#let gold=rgb("#f6d49c")
#let rose=rgb("#f1bba0")
#let olive=rgb("#dce4ae")
#let tile(s,sz) = if s=="s"{image("../art/ratios-sun.svg",width:sz,alt:"Sun")}else{image("../art/ratios-moon.svg",width:sz,alt:"Moon")}
#let row(s,sz:29pt)=box(grid(columns:s.len(),gutter:1pt,..s.clusters().map(x=>tile(x,sz))))
#let trail(rows,sz:29pt)=grid(columns:1,row-gutter:1pt,align:center,..rows.map(s=>row(s,sz:sz)))
#let bar(n,colors:(),labels:(),step:30pt,h:29pt)={
  box(table(columns:(step,)*n,rows:h,align:center+horizon,
    stroke:.7pt+ink,inset:0pt,fill:(x,y)=>colors.at(x,default:white),
    ..range(n).map(k=>labels.at(k,default:[]))))
}
#let band(a,b,step:30pt,h:29pt,labels:())=bar(a+b,colors:(gold,)*a+(teal,)*b,labels:labels,step:step,h:h)
#let bars(labels,counts,colors,step:29pt,values:())={
  let body=()
  for (i,n) in counts.enumerate(){
    let contents=if i < values.len(){(values.at(i),)*n}else{()}
    body+=(labels.at(i),bar(n,step:step,colors:(colors.at(i),)*n,labels:contents))
  }
  grid(columns:2,align:left+horizon,column-gutter:10pt,row-gutter:5pt,..body)
}

= Count the suns and moons

An artist is laying tiles on a garden wall. There are two designs, a gold sun and a blue moon. Count each kind in the first strip. How many tiles are there altogether?

#plate[
  #row("ssmsmmm",sz:43pt)
][Point to each sun first. Now try counting the moons without moving any tiles.]

You should find three suns and four moons, seven tiles in all. We can describe the mix by saying “three suns for every four moons.” The order of the tiles along the strip can change while the counts stay the same.

#plate[
  #row("sssmmmm",sz:43pt)
][Here the artist has put like tiles together. Compare the number of each design with the strip above.]

== A short way to write a comparison

The *ratio* of suns to moons is $3:4$. Read this as “three to four.” The first number counts the first kind named. The second counts the second kind named.

#worked[Read in the other direction][
  What is the ratio of moons to suns? Say the tile names in the new order. There are four moons and three suns. Write $4:3$. These numbers describe the same strip from the other direction.
]

A label that says only $3:4$ could describe many things. Include what the numbers compare, in order, even if you have already drawn the tiles.

== Three questions about one row

Lay out the same seven tiles again. The artist needs three labels. Read the second quantity in each question before choosing a number.

#plate[
  #table(columns:3,align:left+horizon,inset:6pt,
    [First],[Second],[Ratio],
    [Suns],[Moons],[$3:4$],
    [Suns],[All tiles],[$3:7$],
    [All tiles],[Moons],[$7:4$])
][The first comparison uses two parts. The last two include the whole strip.]

Every tile has just one design. The two parts cover the strip with no overlap, so adding them gives the total.

== Is a difference enough?

Here is another artist's strip. It also has one more moon than sun. Does it have the same mix?

#plate[
  #trail(("ssmmmmmss","sssmmmm"),sz:28pt)
][The longer strip contains four suns and five moons. The shorter one has three suns and four moons.]

Suns make up four ninths of the longer strip and three sevenths of the shorter. Let’s compare those fractions by using the same total.

#worked[Check using equal totals][
  Imagine seven copies of the nine-tile strip. That would give 63 tiles and $7 times 4 = 28$ suns. Nine copies of the seven-tile strip would give 63 tiles and $9 times 3 = 27$ suns. With the same total the first mix has one more sun.
]

== Make your own strip

Use two kinds of objects, such as paper circles and squares. Make a row with a ratio of five circles to two squares. Rearrange it without adding or removing any pieces. Read the ratio again. The order in which you name the two kinds matters. The order of objects on the table does not change the counts.

#practice[
+ Read the ratio of suns to moons in this row. Give the ratio of moons to suns as well.
  #align(center)[#row("msmmsm",sz:26pt)]
+ A jar holds eight blue beads and three red beads. Write the ratios of red to blue, red to all beads, and all beads to blue.
+ A strip has ten tiles, all suns or moons. Four are moons. Write the ratio of suns to moons using the actual counts.
+ A sign says “children to adults, $9:2$.” A visitor says there are nine adults for every two children. Correct the visitor.
+ A box contains six pencils and four pens. A second box contains five pencils and three pens. Give a comparison that is the same for both boxes and one that is different.
+ Of ten students, six sing and five play drums. Can you add six and five to count the students? Explain how the same person could appear twice.
][
+ Count two suns and four moons. Suns to moons is $2:4$. Start with the four moons to get $4:2$ for moons to suns.
+ There are $8 + 3 = 11$ beads. Red comes first in $3:8$ and $3:11$. The whole comes first in $11:8$.
+ Subtract the four moons from ten to find six suns. Suns come first, giving $6:4$.
+ Children are named first, so 9 belongs to the children. There are nine children for every two adults. Adults to children would be $2:9$.
+ Both boxes have two more pencils than pens. The mixes differ. Copy the first box four times and the second five times. Out of 40 objects the first mix gives 24 pencils and the second gives 25.
+ The counts add to eleven, more than ten. At least one student must both sing and play drums. A student in both groups is counted twice, so the sum counts activities by students and can exceed the number of different students.
]

= Repeat a recipe

The artist makes a border by repeating the same group of three suns and four moons. Lay the groups in rows so you can see where each new copy begins.

#plate[
  #trail(("sssmmmm",)*3,sz:31pt)
][One row is one complete group. Read down a column to see three copies of a single position.]

One row has three suns and four moons. Two rows have six suns and eight moons. Three rows have nine suns and twelve moons. Each row uses exactly the same mix.

#idea[Equivalent ratios][
  Ratios describing the same relative amounts are *equivalent*. Multiplying both quantities by the same positive number preserves their ratio. The number you multiply by is the *scale factor*.
]

#plate[
  #table(columns:4,inset:5pt,align:center+horizon,
    [Copies],[Suns],[Moons],[Ratio],
    [1],[3],[4],[$3:4$],
    [2],[6],[8],[$6:8$],
    [3],[9],[12],[$9:12$],
    [5],[15],[20],[$15:20$])
][This ratio table lists several matching orders. To reach the last row, multiply both counts in the first row by five.]

== Why does scaling work?

Think about moons in groups of four. Every such group needs three suns. If the artist doubles the number of moon groups, twice as many groups of suns are needed. Tripling both counts or taking half of both also preserves the pairing, provided the resulting counts work for the objects.

#worked[Start in the middle of a table][
  The workshop packs six suns with eight moons. A new order asks for 15 suns in the same mix. To get from six to fifteen, halve six to three and multiply three by five. Do both steps to the moons too.
  $ 6:8 quad arrow.r quad 3:4 quad arrow.r quad 15:20 $
  The order needs twenty moons. The overall multiplier is five halves, or 2.5.
]

We could also add two whole packs and half a pack. The suns give $6 + 6 + 3 = 15$. The moons give $8 + 8 + 4 = 20$. Adding complete matching groups is another way to scale.

== Adding the same number can spoil the mix

A helper begins with three suns and four moons. He adds three of each to get six suns and seven moons. Compare his result with two full groups.

#plate[
  #grid(columns:2,column-gutter:10pt,row-gutter:6pt,align:left+horizon,
    [Helper],row("ssssssmmmmmmm",sz:18pt),
    [Two groups],row("ssssssmmmmmmmm",sz:18pt))
][Line up the six suns in both rows. The helper is one moon short.]

A quick test is to see what happened to just one count. The suns doubled, so the moons should have doubled too. Adding three to four took the moons to seven. Doubling four would have given eight.

== Find a missing amount

A punch recipe uses two cups of juice for every five cups of water. How much water is needed with 14 cups of juice? The juice has gone from two to fourteen, a factor of seven. The water must go from five to $5 times 7 = 35$ cups.

#plate[
  #table(columns:5,align:center+horizon,inset:5pt,
    [Juice],[2],[4],[10],[14],
    [Water],[5],[10],[25],[35])
][Read down each column for a complete recipe. The last column can also be made by adding the two before it.]

#practice[
+ A set has four stars and three circles. Make a table for one, two, three and six sets. Give the ratio for six sets.
+ A recipe pairs five slices of pear with two slices of apple. How many apple slices go with 35 pear slices?
+ Are $6:9$ and $18:27$ equivalent? Give a scale factor.
+ A mix uses eight white beads and twelve black beads. Make a matching mix with two white beads, then one with ten white beads.
+ Which pair has the same ratio as $5:8$, the pair $10:13$ or $15:24$? Explain what happened in the other pair.
+ One batch uses three cups of flour and two cups of oats. How much of each goes into one and a half batches? Why can a fractional scale factor be easier with flour than with tiles?
][
+ Multiply both counts by each number of sets. Six sets give $24:18$.
  #align(center)[#table(columns:5,inset:3pt,align:center+horizon,[Sets],[1],[2],[3],[6],[Stars],[4],[8],[12],[24],[Circles], [3],[6],[9],[18])]
+ The pear count was multiplied by seven. Seven groups of two give fourteen apple slices.
+ Multiply six by three to get eighteen and nine by three to get twenty-seven. The same factor of three works for both, so the ratios are equivalent.
+ Divide both counts by four to get two white and three black beads. Multiply this smaller group by five to get ten white and fifteen black beads.
+ Tripling both counts gives $15:24$. The other pair adds five to both counts. Its first count doubled, so its second count would need to be sixteen to match.
+ A half batch uses 1.5 cups of flour and one cup of oats. Add these to one batch to get 4.5 cups of flour and three cups of oats. We can measure half a cup of flour. If the design needs unbroken tiles, half a tile may be unusable.
]

= Find the smallest whole group

A box contains twelve suns and eighteen moons. Can you split the tiles into identical packs with no leftovers? Start by making two packs. Each pack will need six suns and nine moons.

#plate[
  #grid(columns:2,gutter:10pt,align:center,
    trail(("ssssss","mmmmmmmmm"),sz:18pt),
    trail(("ssssss","mmmmmmmmm"),sz:18pt))
][Both halves of the box have the ratio $6:9$. The two packs together have the ratio $12:18$.]

There is a smaller pack hidden in each half. Both six and nine are multiples of three. Split each half into three packs with two suns and three moons in each.

#plate[
  #grid(columns:3,gutter:9pt,..range(6).map(i=>row("ssmmm",sz:20pt)))
][Six equal packs account for all twelve suns and all eighteen moons. Each little pack is one sixth of the original order.]

== Simplest form

The counts two and three share no whole-number factor greater than one. This makes $2:3$ the *simplest whole-number form* of the ratio. A smaller pack of unbroken tiles cannot have this mix.

We used two steps, dividing both counts by two, then by three. We can get the same result by dividing both counts directly by six.
$ 12:18 quad arrow.r quad 6:9 quad arrow.r quad 2:3 $

== Find a common factor

A *factor* of a positive whole number divides it with no remainder. To make identical packs, the number of packs must be a factor of each count. List the possibilities.

#plate[
  #table(columns:2,inset:6pt,
    [Tile count],[Possible numbers of packs],
    [12 suns],[1, 2, 3, 4, 6, 12],
    [18 moons],[1, 2, 3, 6, 9, 18],
    [Both kinds],[1, 2, 3, 6])
][Four packs would work for the suns, but eighteen moons cannot be split evenly among four packs.]

The largest number on both lists is the *greatest common factor*, sometimes called the GCF. Dividing both counts by it makes the most identical packs and the smallest contents per pack.

#worked[Lots of string][
  A club has 28 gold cords and 42 green cords. Both counts divide by seven. The ratio becomes $4:6$. Both still divide by two, giving $2:3$. Each of the $7 times 2 = 14$ packs gets two gold and three green cords. Check $14 times 2 = 28$ and $14 times 3 = 42$.
]

== Match the units first

Which is longer, a 1.5-meter ribbon or a 90-centimeter ribbon? The 90 might tempt you to choose the shorter ribbon. Give both lengths in centimeters.
$ 150:90 quad arrow.r quad 15:9 quad arrow.r quad 5:3 $

The first length has five parts for every three in the second. Here each part measures 30 centimeters. We can leave off the units in the final ratio because we compared lengths measured in the same unit.

Try measuring both in meters. The original ratio would read $1.5:0.9$. Multiplying both counts by ten gives $15:9$ in tenths of a meter and again $5:3$ in simplest form. Changing units scales both counts together.

== What if the numbers are fractions?

A small drink contains $1/2$ cup of apple juice and $3/4$ cup of water. Count both amounts in quarters of a cup.

#plate[
  #bars(([Juice],[Water]),(2,3),(gold,teal),step:51pt,values:([$1/4$],[$1/4$]))
][In quarter cups the recipe reads two parts juice to three parts water.]

Multiplying both of the original numbers by four counts the quarter cups. The same method clears decimal places. For $0.6:0.45$, multiply both numbers by 100 to get $60:45$, then divide both by fifteen to get $4:3$.

#practice[
+ Write $15:20$ in simplest whole-number form. How many small groups does this make?
+ Simplify $24:36$ in two different ways. List the numbers of identical packs that would work.
+ Write the ratio of 75 centimeters to 2 meters in simplest form. Explain the units you chose.
+ A recipe uses 0.35 liter of concentrate with 1.4 liters of water. Simplify the concentrate-to-water ratio.
+ Find the simplest whole-number ratio of $2/3$ cup to $5/6$ cup. Draw a bar for each amount.
+ A shop packs 48 red and 60 blue beads into the greatest possible number of identical bags with no beads left. How many bags are there? A helper suggests sixteen. Test that suggestion.
][
+ The common factors are 1 and 5. Dividing both by five gives $3:4$. There are five copies of that smallest group.
+ Divide both by twelve directly to get $2:3$. Or halve both twice to reach $12:18$ and then $6:9$, and divide both by three. The factors common to 24 and 36 are 1, 2, 3, 4, 6 and 12, so any of those pack counts works.
+ Write both lengths in centimeters, making $75:200$. Divide both by 25 to get $3:8$. This shows correctly that the first length is shorter.
+ Count in hundredths of a liter to get $35:140$. Since $35 times 4 = 140$, dividing both by 35 gives $1:4$.
+ The first quantity is $4/6$ cup and the second is $5/6$. Counting sixths gives $4:5$. Each box below is one sixth of a cup.
  #align(center)[#bars(([First],[Second]),(4,5),(gold,teal),step:28pt)]
+ Divide both counts by twelve to get four red and five blue per bag. Four and five share no factor above one, so twelve bags is the most. Sixteen bags would hold three red each but only 48 of the blue at three per bag, leaving twelve blue. Four blue per bag would need 64.
]

= From a ratio to a fraction

A packet holds only suns and moons, two suns for every five moons. Are two fifths of the tiles suns? Build the smallest group and mark the whole packet.

#plate[
  #grid(columns:1,align:center,row-gutter:6pt,
    row("ssmmmmm",sz:30pt),
    band(2,5,step:31pt,labels:([S],[S],[M],[M],[M],[M],[M])))
][The two sun parts sit inside a total of seven parts. The five moon parts make up the rest.]

The fraction of tiles that are suns is $2/7$. The fraction that are moons is $5/7$. Their sum is $7/7 = 1$, the whole packet.

== What does two fifths describe?

The ratio $2:5$ tells us the *number of suns* is two fifths of the *number of moons*. Here we are comparing one part with another.

#plate[
  #bars(([Suns],[Moons]),(2,5),(gold,teal),step:39pt)
][Use the moon bar as a measuring stick. The sun bar is two fifths as long.]

#worked[Try a full box][
  A box has eight suns and twenty moons. The sun count is $2/5$ of twenty, which gives eight. The whole box has 28 tiles. The sun fraction of the box is $8/28 = 2/7$. Both calculations describe exactly the same box.
]

== Turn the question around

In another design, three eighths of all tiles are suns. The rest are moons. To find the ratio of suns to moons, mark eight equal parts. Put suns in three parts. Five parts remain for moons.

#plate[
  #band(3,5,step:36pt,labels:([S],[S],[S],[M],[M],[M],[M],[M]))
][Suns to all tiles is $3:8$. Suns to moons is $3:5$. Name the second quantity before writing the ratio.]

If the design has 40 tiles, each eighth contains five. The three sun parts contain fifteen tiles. The five moon parts contain twenty-five. Their ratio $15:25$ simplifies to $3:5$.

#idea[Which quantity is one whole?][
  Read “of” carefully. In “three eighths of the tiles,” all tiles count as one whole. In “three eighths of the moons,” the moon count is the reference amount.
]

== A third design enters

An artist uses suns, moons and plain tiles in the ratio $3:4:2$. All tiles belong to exactly one of these groups. A complete set has nine equal parts.

#plate[
  #bar(9,step:32pt,colors:(gold,)*3+(teal,)*4+(olive,)*2,
    labels:([S],[S],[S],[M],[M],[M],[M],[P],[P]))
][Read three parts sun, four parts moon and two parts plain. Seven of the nine parts have a picture.]

The sun fraction of the whole is $3/9 = 1/3$. The sun fraction of just the picture tiles is $3/7$. Excluding the plain tiles changes the whole you are measuring against.

== Test a possible total

Could the three-design set contain exactly 50 unbroken tiles? Since $3:4:2$ is in simplest form, each full set needs nine tiles. Five such sets use 45 tiles and six need 54. Another way to spot the problem is that the sun count must equal exactly one third of 50, which is not a whole number.

#practice[
+ Red and blue buttons come in the ratio $4:7$. What fraction of the buttons are blue? What fraction of the blue count is the red count?
+ Two fifths of a choir sing the high part and the rest sing the low part. Give the ratio of high voices to low voices.
+ Three cats visit for every two dogs at a pet show with only these animals. A visitor says cats are $3/2$ of the animals. Explain the mix-up.
+ In a class, 18 students walk to school and 12 ride the bus. Everyone uses one of these two ways. Find the walking-to-bus ratio and the fraction who ride the bus.
+ A necklace has red, green and blue beads in the ratio $5:2:3$. What fraction are green? What fraction of the beads that are not red are green?
+ A two-color pattern calls for gold and silver in the ratio $6:8$. Can you make it with 35 whole tiles? Can you make it with 36? Show why simplifying first matters.
][
+ The whole contains eleven parts. Seven are blue, so the blue fraction is $7/11$. The red count is four parts compared with seven blue parts, or $4/7$ of the blue count.
+ The whole choir has five equal parts. Two sing high and $5 - 2 = 3$ sing low. The ratio is $2:3$.
+ Cats are three halves of the dog count. All animals together make five parts. The fraction of animals that are cats is $3/5$, which is below one as a part of the whole must be here.
+ Simplify $18:12$ by dividing both counts by six to get $3:2$. Of the 30 students, twelve ride the bus. That is $12/30 = 2/5$, matching two bus parts out of five.
+ The whole has $5 + 2 + 3 = 10$ parts, two green. That gives $2/10 = 1/5$. Without red there are five parts left, two green and three blue. Green now accounts for $2/5$.
+ The smallest group has $3 + 4 = 7$ tiles because $6:8$ reduces to $3:4$. Five groups make 35 tiles with fifteen gold and twenty silver. A total of 36 leaves one tile after five groups. Requiring full groups of fourteen would wrongly exclude 35.
]

= Share a total in a given ratio

The wall needs a mosaic of 84 tiles with three suns for every four moons. How many suns and moons should the artist order? A helper suggests dividing 84 by three. Another suggests dividing by four. What does 84 count?

#plate[
  #grid(columns:1,row-gutter:5pt,align:center,
    [84 tiles in all],
    band(3,4,step:40pt,labels:([?],[?],[?],[?],[?],[?],[?])),
    grid(columns:(120pt,160pt),align:center,[Suns],[Moons]))
][A single total covers the three sun parts and the four moon parts together. All seven boxes have the same value.]

The number 84 covers seven parts. Each part holds $84 div 7 = 12$ tiles. Fill in the diagram with twelve per box.

#plate[
  #bars(([Suns],[Moons]),(3,4),(gold,teal),step:44pt,values:([12],[12]))
][In this drawing the two shares begin at the same point. The moon share is one box longer.]

#worked[Turn parts into tile counts][
  Three parts of twelve give $3 times 12 = 36$ suns. Four parts give $4 times 12 = 48$ moons.

  Check both conditions. The sum $36 + 48 = 84$ accounts for every tile. Dividing both counts by twelve gives $3:4$, the mix we wanted.
]

If you had divided 84 by three you would have treated the entire order as just the sun share. Always point to the boxes covered by the known number before you divide.

== When one share is known

What if the artist knows there are 45 suns? Now the number 45 labels just the first three boxes. They determine the value of one box.
$ 45 div 3 = 15 $

There must be $4 times 15 = 60$ moons. The total order is $45 + 60 = 105$ tiles. Check by multiplying all seven parts by fifteen.

== When the gap is known

A frame uses blue and white tiles in the ratio $7:4$. It contains 18 more blue tiles than white tiles. How many of each are in the frame?

#plate[
  #grid(columns:2,column-gutter:9pt,row-gutter:4pt,align:left+horizon,
    [Blue],bar(7,step:34pt,colors:(teal,)*4+(gold,)*3),
    [White],bar(4,step:34pt),
    [],grid(columns:(136pt,102pt),align:center,[Matching parts],[18 extra]))
][The last three blue parts are marked in gold to show the difference. The first four match the white parts.]

#worked[Use the extra boxes][
  The gap of 18 covers $7 - 4 = 3$ parts. One part holds $18 div 3 = 6$ tiles. There are $7 times 6 = 42$ blue tiles and $4 times 6 = 24$ white tiles. The difference is eighteen.
]

If the two counts were equal, there would be no extra boxes. A ratio of $1:1$ and a difference of zero could describe two tiles, twenty tiles or many other totals. The difference alone would give no size for a box.

Suppose we are also told the two equal groups have 34 tiles in all. That label covers both boxes. It tells us that each box has $34 div 2 = 17$ tiles. A useful number must describe at least one box or a known fraction of it.

== Three shares of a length

A 4.5-meter cord is cut into lengths in the ratio $2:3:5$. The whole has ten parts, so each part measures $4.5 div 10 = 0.45$ meter. The lengths are 0.90 meter, 1.35 meters and 2.25 meters.

#plate[
  #bar(10,step:31pt,h:24pt,colors:(rose,)*2+(gold,)*3+(teal,)*5)
][The last share takes five of the ten parts. It should be as long as the other two pieces together.]

#practice[
+ Share 63 shells in the ratio $2:7$. Check the total and the ratio.
+ A band has only flutes and drums, in the ratio $5:3$. There are 12 drums. Find the number of flutes and the total number of instruments.
+ Two bags have beads in the ratio $9:5$. The larger bag contains 28 more beads. Find both counts.
+ Split 96 minutes among three activities in the ratio $3:4:1$. Which activity takes half the time?
+ A 2.7-meter strip is cut in the ratio $4:5$. A student divides 2.7 by four. Explain which parts 2.7 actually covers and correct the calculation.
+ A box holds 28 red and yellow tiles. Someone says their ratio is $5:3$. Could this be true with whole tiles? What changes if the total is 32?
+ Two sacks of sand have masses in the ratio $3:2$. One weighs 12 kilograms. Find every possible total and explain why there is more than one answer.
][
+ There are $2 + 7 = 9$ parts. One has $63 div 9 = 7$ shells. The shares are 14 and 49. They add to 63 and both divide by seven to give $2:7$.
+ Twelve drums cover three parts, so each part has four instruments. Five parts give twenty flutes. The total is $20 + 12 = 32$ instruments.
+ The gap of four parts contains 28 beads. One part holds seven. The larger bag holds $9 times 7 = 63$ and the smaller $5 times 7 = 35$. The difference is 28.
+ The eight parts are $96 div 8 = 12$ minutes each. The times are 36, 48 and 12 minutes. The second activity uses four of the eight parts, exactly half.
+ The length 2.7 covers all $4 + 5 = 9$ parts. One part measures 0.3 meter. The pieces are $4 times 0.3 = 1.2$ meters and $5 times 0.3 = 1.5$ meters.
+ Eight parts of 28 tiles would give 3.5 tiles per part. The shares would be 17.5 and 10.5, impossible with whole tiles. With 32 tiles each part has four tiles. Twenty red and twelve yellow work.
+ The 12 kilograms could cover three parts or two. In the first case one part is four kilograms, giving a total of twenty kilograms. In the second one part is six kilograms, giving thirty kilograms. We would need to know which sack weighs twelve to choose.
]

= Which drink has more juice?

At the garden fair, two stands make the same kind of juice drink. The only ingredients are juice and water, poured with identical cups. Assume their volumes add exactly. The recipe with more juice in each cup of mixed drink has the greater *concentration* of juice.

#plate[
  #grid(columns:2,align:left+horizon,column-gutter:9pt,row-gutter:5pt,
    [Stand A],band(2,3,step:29pt,labels:([J],[J],[W],[W],[W])),
    [Stand B],band(3,5,step:29pt,labels:([J],[J],[J],[W],[W],[W],[W],[W])))
][Gold cups marked J hold juice. Blue cups marked W hold water. Each row shows one full batch.]

Stand A uses two cups of juice and three of water. Stand B uses three cups of juice and five of water. B uses more juice per batch. It also makes more drink. How can we compare equal amounts?

== Hold the drink total fixed

Stand A makes five cups in all. Stand B makes eight. A total of 40 cups can be made with either recipe. It takes eight batches at A and five at B.

#plate[
  #table(columns:5,align:center+horizon,inset:5pt,
    [Stand],[Batches],[Juice],[Water],[Total],
    [A],[8],[16],[24],[40],
    [B],[5],[15],[25],[40])
][Both jugs now hold the same amount of drink. The first contains one more cup of juice.]

A has the greater concentration. Expressed as fractions of the whole drink, the comparison is
$ 2/5 = 16/40 quad "and" quad 3/8 = 15/40. $

== Hold the juice fixed

Another fair comparison uses six cups of juice at both stands. This takes three batches at A and two at B.

#plate[
  #grid(columns:2,column-gutter:9pt,row-gutter:5pt,align:left+horizon,
    [Stand A],band(6,9,step:18pt),
    [Stand B],band(6,10,step:18pt))
][The same six gold boxes appear in each row. The bottom row needs an extra blue box of water.]

A uses nine cups of water for six of juice. B uses ten cups of water. With the same juice, less water leaves more juice in every cup of the finished drink. Both comparisons give the same result.

#worked[Hold the water fixed instead][
  With fifteen cups of water, A needs five batches. That is ten cups of juice. B needs three batches and nine cups of juice. With equal water, the larger juice count identifies the stronger mix. Again A wins.
]

== Compare in the same direction

Suppose a third recipe says “water to juice, $7:5$.” The first number now counts water. Put the ingredients in the same order as the earlier recipes. Juice to water is $5:7$.

Compare with A's $2:3$ by using ten cups of juice. A would add fifteen cups of water. The third would add fourteen. The third drink contains more juice per cup of drink than A's.

#idea[A plan for comparing ratios][
  Name what each number counts. Choose a quantity to keep equal. Make matching amounts, then ask what a larger or smaller value of the other quantity means.
]

== A different kind of contest

One basketball player makes six of ten shots. A second makes eight of fifteen shots. Compare the fraction made by each player. Here ten and fifteen already count *all* shots. There is no need to add successes to attempts.

Use thirty attempts as a common total for the fractions. The rates are $6/10 = 18/30$ and $8/15 = 16/30$. The first player has a larger success fraction in these records. The second made more shots in the games actually played.

#practice[
+ Mix A uses juice and water in the ratio $3:5$. Mix B uses $3:4$. Which has the greater juice concentration? Identify the amount held fixed.
+ A blue paint recipe uses two parts blue to seven parts white. Another uses three parts blue to ten parts white. Use six parts blue in each to compare the blue concentrations.
+ Compare a drink with four cups of juice and six of water against one with six cups of juice and nine of water. Are the concentrations the same?
+ Which jar has the larger fraction of red beads, one with five red and seven white or one with seven red and ten white? Use a common total or a common red count.
+ Tea to milk is $5:2$ at one stall. Milk to tea is $3:8$ at another. Which drink has more milk per cup? Show both ratios in the same order.
+ A keeper saves 13 out of 20 shots in one game and 18 out of 30 in another. In which game was the save fraction higher? Explain why the larger number of saves does not decide it.
][
+ Both start with three parts juice. B adds four parts water instead of five. With juice fixed, less water makes B more concentrated.
+ The first recipe triples to $6:21$. The second doubles to $6:20$. With equal blue, the second uses less white, giving a higher blue concentration.
+ Divide $4:6$ by two and $6:9$ by three. Both give $2:3$, or two cups of juice per five cups of drink.
+ Use 35 red beads each. The first mix needs $7 times 7 = 49$ white beads. The second needs $10 times 5 = 50$. With one fewer white bead for the same red count, the first jar has the larger red fraction.
+ Milk to tea is $2:5$ at the first stall and $3:8$ at the second. For six milk parts the first uses fifteen tea parts and the second sixteen. The first uses less tea and has the higher milk fraction.
+ Compare $13/20 = 39/60$ with $18/30 = 36/60$. The first fraction is larger. The second game had more saves and more attempts.
]

= Find the price for one

To finish a sign, the artist needs a length of narrow cord. One shop offers six meters for \$4.50. Another offers eight meters for \$5.60. Both sell any length at the price per meter shown by each offer. Which will cost less for the same length?

#plate[
  #grid(columns:2,align:left+horizon,column-gutter:10pt,row-gutter:5pt,
    [\$4.50],bar(6,colors:(gold,)*6,step:32pt,labels:([?],)*6),
    [\$5.60],bar(8,colors:(teal,)*8,step:32pt,labels:([?],)*8))
][Each box stands for one meter of cord. The total cost is spread evenly across that shop's boxes.]

The first shop charges fewer dollars for its offer, but it gives less cord too. To compare, hold the length fixed at one meter. Share each price equally among its meters.

#worked[Compare in cents per meter][
  The first shop asks 450 cents for six meters. Divide $450 div 6 = 75$ cents per meter. The second asks 560 cents for eight meters. Divide $560 div 8 = 70$ cents per meter.

  The second shop costs five cents less per meter. On a twelve-meter order the saving is $12 times 5 = 60$ cents.
]

A *rate* compares quantities in different units. A *unit rate* tells how much of one quantity goes with one unit of the other. Here 70 cents per meter means 70 cents for one meter of cord.

Rates need their labels. Seventy cents per meter and seventy cents per roll could lead to quite different bills.

#pagebreak(weak:true)
== Keep the units in order

A printer makes 48 cards in twelve minutes at a steady pace. What is its rate? Two different answers are useful.

#plate[
  #table(columns:3,inset:6pt,align:center+horizon,
    [Question],[Divide],[Rate],
    [Cards each minute],[$48 div 12$],[4 cards/minute],
    [Minutes per card],[$12 div 48$],[0.25 minute/card])
][The slash in a rate stands for “per.” The unit after it is the quantity set to one.]

The first rate tells us how many cards to expect in a given time. The other tells us how long to allow for each card. One minute has sixty seconds, so one fourth of a minute is fifteen seconds. Four such intervals make a minute.

#worked[Use either direction][
  How many minutes for 70 cards at the same pace? Count groups of four cards. There are $70 div 4 = 17.5$ groups of a minute each. Or count 70 intervals of a quarter minute. That gives $70 times 0.25 = 17.5$ minutes, the same answer.
]

When you divide time by cards, the result tells time per card. Writing 0.25 cards per minute would describe a much slower printer. Read the unit aloud as a sentence to test it.

#pagebreak(weak:true)
== When a unit is only a comparison

One shop sells eight clips for \$1.60, or 20 cents each. Another sells ten for \$2.20, or 22 cents each. Both sell sealed bags only. Where can you buy at least ten clips for less?

#plate[
  #table(columns:4,align:center+horizon,inset:5pt,
    [Shop],[Bags needed],[Clips bought],[Paid],
    [First],[2],[16],[\$3.20],
    [Second],[1],[10],[\$2.20])
][The lower unit price belongs to the first shop. For this particular order the smaller bill belongs to the second.]

The unit price helps you compare packs. To find the bill, include every pack you must buy.

#practice[
+ Five notebooks cost \$8.75. Find the cost per notebook and the cost of eight if the rate stays fixed.
+ A roll of 12 meters costs \$9.60. A roll of 15 meters costs \$11.25. Which is cheaper per meter, and by how much?
+ A machine makes 90 tickets in six minutes. Find the tickets per minute and the seconds per ticket. Assume a steady pace and 60 seconds in a minute.
+ Sam reads 30 pages in 45 minutes. He divides 45 by 30 and reports a rate of 1.5 pages per minute. State what his result really means. How many pages per minute does he average?
+ A bottle holds 0.75 liter and costs \$1.80. Find the cost per liter by first finding the price per quarter liter.
+ Buy whole packs of markers from one shop. A sells six for \$3 and B sells four for \$2.20. Which costs less per marker? Which costs less for at least eight markers? For twelve?
][
+ Divide 875 cents by five to get 175 cents, or \$1.75 per notebook. Eight cost $8 times 1.75 = 14$ dollars.
+ The first price is $960 div 12 = 80$ cents per meter. The second is $1125 div 15 = 75$ cents per meter. The second is cheaper by five cents per meter.
+ There are $90 div 6 = 15$ tickets per minute. Split 60 seconds among fifteen tickets to get four seconds per ticket. Check $15 times 4 = 60$.
+ He divided minutes by pages, giving 1.5 minutes per page. Divide the other way for $30/45 = 2/3$ page per minute. In three minutes he averages two pages.
+ Three quarters of a liter cost 180 cents. One quarter costs sixty cents. Four cost $4 times 60 = 240$ cents, or \$2.40 per liter.
+ A costs 50 cents per marker and B costs 55. For eight markers buy two packs at either shop. B wins at \$4.40 against \$6. For twelve, A still costs \$6 and beats B's three packs at \$6.60.
]

#let rategraph(extra:false)={
  let back=""
  for i in range(6){
    let x=str(8+90*i)
    back+="<path d='M"+x+" 8V296'/>"
  }
  for i in range(7){
    let y=str(8+48*i)
    back+="<path d='M8 "+y+"H458'/>"
  }
  let front="<path d='M8 8V296H458' fill='none' stroke='#192d36' stroke-width='3'/>"
  front+="<path d='M8 296L458 56' fill='none' stroke='#00645f' stroke-width='5'/>"
  if extra{
    front+="<path d='M8 248L458 8' fill='none' stroke='#a24423' stroke-width='5' stroke-dasharray='13 8'/>"
  }
  for i in range(6){
    let x=8+90*i
    let y=296 - 48*i
    front+="<circle cx='"+str(x)+"' cy='"+str(y)+"' r='7' fill='#00645f'/>"
    if extra{
      front+="<rect x='"+str(x - 6)+"' y='"+str(y - 54)+"' width='12' height='12' fill='#a24423'/>"
    }
  }
  let svg="<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 466 304'><g stroke='#aac3c2' stroke-width='2'>"+back+"</g>"+front+"</svg>"
  set text(size:12pt)
  grid(columns:2,column-gutter:4pt,row-gutter:1pt,align:center+horizon,
    [],[Price in dollars],
    grid(columns:1,rows:(24pt,)*7,align:right+horizon,[12],[10],[8],[6],[4],[2],[0]),
    image(bytes(svg),format:"svg",width:233pt,alt:"A line for a price of two dollars per meter runs from zero to ten dollars for five meters."+(if extra{" A dashed line starts at two dollars and reaches twelve dollars for five meters."}else{""})),
    [],grid(columns:(45pt,)*6,align:center,[0],[1],[2],[3],[4],[5]),
    [],box(inset:(top:4pt))[Length in meters])
}

= Is the rate constant?

A fabric shop charges two dollars for each meter of ribbon and has no other fee. You can buy part of a meter. A friend says, “Whenever I triple the length, the price triples.” Test that claim for lengths of one meter and half a meter.

#plate[
  #table(columns:6,align:center+horizon,inset:6pt,
    [Meters],[0.5],[1],[1.5],[3],[5],
    [Dollars],[1],[2],[3],[6],[10])
][Half a meter triples to 1.5 meters. Its price triples from one dollar to three dollars.]

The rule is to multiply every length in meters by two to get its price in dollars. If the length triples, the cost of every copy is the same. The new total is three times the old total. The reasoning works for any positive scale factor.

#idea[Direct proportion][
  Two quantities are *directly proportional* when you can always get the second by multiplying the first by the same fixed number. That number is the unit rate. Zero of the first quantity gives zero of the second.
]

== Test a table

For every nonzero length, divide price by length. The quotients should match. For example, $3 div 1.5 = 2$ and $10 div 5 = 2$. Here we also know the shop's price rule, so we can predict any length. A table alone tells us only about the entries shown.

Why leave zero length out of this division test? Its price is zero, and $0 div 0$ would ask for a number that gives zero when multiplied by zero. Every number would fit. To find the unit rate, pick a positive length.

== Plot every pair

Mark length along a horizontal axis and price along a vertical axis. To plot three meters for six dollars, go right to 3 and up to 6. Mark a dot where those lines meet. This point is written $(3,6)$, horizontal number first.

#plate[
  #rategraph()
][Each step of one meter goes with a rise of two dollars. The graph starts at the origin, the point $(0,0)$.]

The points lie along a straight line through the origin. Each equal step to the right gives an equal rise, because the same length always costs the same amount. The line includes lengths between the dots. A length of 2.5 meters belongs halfway from 2 to 3. Its five-dollar price lies halfway from 4 to 6.

#worked[Read the graph backward][
  What length can you buy for \$7? Start at 7 on the price axis, halfway between 6 and 8. Move horizontally to the line and then down. The length is 3.5 meters. Check $7 div 2 = 3.5$.
]

A shop selling only whole rolls might have a fixed price per roll too. You would plot separate points at whole numbers of rolls. Drawing every point between them would suggest that the shop cuts rolls.

== A straight line can fool you

Another shop adds a two-dollar setup charge per order, even for a sample of zero length. Its ribbon also costs two dollars per meter. Compare the new prices with the original ones.

#plate[
  #rategraph(extra:true)
][Circles show the original prices. Squares show the prices including the setup charge. The dashed line starts two dollars above the origin.]

One meter now costs \$4 and two meters cost \$6. Doubling the length did not double the price. The price per meter fell from \$4 to \$3. Both lines are straight, but only the one through the origin represents a direct proportion.

== Solve for a missing number

Four meters of a different ribbon cost \$10 at a fixed rate with no setup fee. A customer pays \$15. How many meters did she buy? Call that unknown number $x$. Both orders have the same dollars per meter, giving an equality of ratios called a *proportion*.
$ 10/4 = 15/x $

One way is to divide ten by four to get \$2.50 per meter. Then divide fifteen by 2.5 to get six meters.

#worked[Why multiplying across works][
  We know $x$ is positive. Multiply both sides by $4 times x$. On the left the 4 cancels the division by 4. On the right the $x$ cancels the division by $x$. That leaves
  $ 10 times x = 15 times 4 = 60. $
  Divide both sides by ten to get $x = 6$. Check $10/4 = 15/6 = 2.5$ dollars per meter.
]

Keep the units in the same order on each side of a proportion. The equation $10/4 = x/15$ would compare dollars per meter on one side with meters per dollar on the other. The numbers could still be multiplied, but the equation would describe the wrong comparison.

#practice[
+ A table lists lengths of 2, 5 and 8 meters with prices of \$7, \$17.50 and \$28. Are the entries consistent with a direct proportion? If the rule continues, what will 11 meters cost?
+ Another shop charges \$6, \$9 and \$12 for lengths of one, two and three meters. Check whether these prices are proportional to length. Find a possible pricing rule.
+ On the graph of the original shop, read the price at 4.5 meters. Then find the length for a payment of \$3.50.
+ A runner covers 15 kilometers in 90 minutes at constant speed. Set up a proportion and find the distance in 42 minutes.
+ A sign painter charges \$18 for three identical letters and \$42 for seven. A student sets up $18/3 = 7/42$. Explain the mistake. Write a correct proportion in two ways.
+ Make a table with three positive pairs of numbers on a straight line that misses the origin. Show by division that your table is not proportional.
][
+ Divide price by length. The quotients $7 div 2$, $17.50 div 5$ and $28 div 8$ are all 3.5. The entries match a rate of \$3.50 per meter. At that rate eleven meters cost $11 times 3.5 = 38.5$ dollars.
+ The prices per meter are 6, 4.5 and 4 dollars. They differ. Each extra meter costs three dollars, and the first costs six. A rule that fits is a three-dollar setup fee plus three dollars per meter.
+ The point halfway from four to five meters gives a price halfway from eight to ten dollars, or \$9. Divide \$3.50 by two dollars per meter to get 1.75 meters.
+ Let $x$ count kilometers in 42 minutes. Compare kilometers per minute, $15/90 = x/42$. Multiplying both sides by $90 times 42$ gives $15 times 42 = 90 times x$. Since $15/90 = 1/6$, the distance is $42 div 6 = 7$ kilometers.
+ The student mixed dollars per letter with letters per dollar. In dollars per letter, $18/3 = 42/7 = 6$. In letters per dollar, $3/18 = 7/42 = 1/6$. Each equality compares like units.
+ One example uses the pairs $(1,3)$, $(2,5)$ and $(3,7)$. Each step right adds two to the second number, so the points lie on a straight line. Stepping back gives $(0,1)$. The quotients are $3$, $5/2$ and $7/3$, which differ.
]

#let dual(a,b,first,second,step:43pt)={
  let n=a.len()
  let segment=box(width:step,height:15pt)[
    #place(left+horizon,line(length:100%,stroke:1.2pt+accent))
    #place(left+horizon,line(start:(0pt,-6pt),end:(0pt,6pt),stroke:1.1pt+ink))
    #place(right+horizon,line(start:(0pt,-6pt),end:(0pt,6pt),stroke:1.1pt+ink))
  ]
  let track=grid(columns:n - 1,..(segment,)*(n - 1))
  grid(columns:2,column-gutter:4pt,row-gutter:2pt,align:center+horizon,
    first,grid(columns:(step,)*n,align:center,..a),
    [],track,[],track,
    second,grid(columns:(step,)*n,align:center,..b))
}

= Distance, time and average speed

A bicycle travels twelve kilometers in forty minutes. Imagine a ride at constant speed. How far would the bicycle travel every ten minutes? Draw two number lines and line up matching positions.

#plate[
  #dual(([0],[10],[20],[30],[40],[50],[60]),([0],[3],[6],[9],[12],[15],[18]),[Minutes],[Kilometers],step:39pt)
][The top line counts minutes. Four equal ten-minute gaps cover forty minutes. The same four gaps cover twelve kilometers.]

Each ten-minute gap goes with three kilometers. Keep going at the same speed. Six gaps cover an hour and eighteen kilometers. The speed is eighteen kilometers per hour, often written 18 km/h.

== Choose a useful unit of time

There are sixty minutes in one hour. The speed per minute is $12 div 40 = 0.3$ kilometer per minute. Multiply by sixty to find the speed per hour.
$ 0.3 times 60 = 18 $

Another way is to express forty minutes in hours. Forty sixtieths of an hour is two thirds of an hour. Divide the distance by this time.
$ 12 div (2/3) = 12 times 3/2 = 18 $

The two rates, 0.3 kilometer per minute and eighteen kilometers per hour, describe the same motion. At the same speed, more time means more distance.

You can check the double number line with any pair of marks. For instance, in fifty minutes the distance should be $50 times 0.3 = 15$ kilometers. The same rate links each pair because we assumed the cyclist kept a constant speed.

== When both units change

A toy car travels two meters per second. How fast is that in km/h? Each of the $60 times 60 = 3600$ seconds in an hour adds two meters.

#plate[
  #table(columns:3,inset:6pt,align:center+horizon,
    [Time],[Meters],[Kilometers],
    [1 second],[2],[0.002],
    [1 minute],[120],[0.12],
    [1 hour],[7,200],[7.2])
][Multiply by 3,600 to measure the distance in an hour. Divide meters by 1,000 to count that distance in kilometers.]

The speed is 7.2 km/h. The changes together multiply the starting number by $3600 div 1000 = 3.6$.

#worked[Go back the other way][
  A cyclist rides at 18 km/h. One hour of travel covers 18,000 meters. Share this among 3,600 seconds to find five meters per second. Check $5 times 3.6 = 18$.
]

== How long will it take?

At eighteen kilometers per hour, nine kilometers take half an hour. A 27-kilometer trip takes $27 div 18 = 1.5$ hours, or one hour and thirty minutes.

Writing one hour and thirty minutes as 1.30 hours is a common slip. The decimal 0.30 hour means three tenths of sixty minutes, or eighteen minutes. Divide the minutes by sixty before adding them to the whole hours.

#pagebreak(weak:true)
== A ride with two speeds

A cyclist rides twelve kilometers in one hour, then twelve back in two hours. Each leg has a steady speed. What single speed covers the same distance in the same total time?

#plate[
  #grid(columns:1,align:left,row-gutter:5pt,
    bar(3,step:92pt,h:31pt,colors:(gold,teal,teal),labels:([12 km],[6 km],[6 km])),
    bar(3,step:92pt,h:31pt,colors:(olive,)*3,labels:([8 km],[8 km],[8 km])))
][Each box is one hour. The lower strip spreads the entire 24 kilometers evenly across all three hours.]

The *average speed* is total distance divided by total elapsed time. Here it is $24 div 3 = 8$ km/h. Simply finding the middle of twelve and six would give nine. The rider spent twice as much time at the slower speed, so the slower speed counts twice in the average.

#practice[
+ At a steady pace, 1.5 kilometers take fifteen minutes. Find the distance in forty minutes and the speed in km/h.
+ A train travels 84 kilometers in one hour and twenty minutes. Find its average speed in km/h.
+ Convert 15 meters per second to km/h. Then convert 36 km/h to meters per second.
+ A rider travels 10.5 kilometers at 14 km/h. How many minutes does the ride take?
+ A trip consists of 36 kilometers in one hour, a half-hour stop and 24 kilometers in half an hour. Find the average speed for the entire trip. Find it for the moving time alone.
+ A runner spends twenty minutes at 9 km/h and twenty minutes at 12 km/h. Is the average speed halfway between the two rates? Explain why this case differs from the out-and-back example.
][
+ Divide 1.5 by fifteen to get 0.1 kilometer per minute. Multiply by forty for four kilometers and by sixty for six kilometers in an hour. The speed is 6 km/h.
+ Eighty minutes is $80/60 = 4/3$ hours. Divide $84 div (4/3) = 84 times 3/4 = 63$. The average is 63 km/h.
+ In an hour, fifteen meters per second gives $15 times 3600 = 54000$ meters, or 54 km/h. For the reverse change, $36000 div 3600 = 10$ meters per second.
+ Divide distance by speed to get $10.5 div 14 = 0.75$ hour. Multiply by sixty to get 45 minutes.
+ The distance totals $36 + 24 = 60$ kilometers. With the stop, the time is two hours. The average is $60 div 2 = 30$ km/h. Moving time is 1.5 hours, giving $60 div 1.5 = 40$ km/h while moving.
+ Each part takes one third of an hour. The distances are three and four kilometers. Divide seven by two thirds to get 10.5 km/h. This is halfway between nine and twelve because both speeds lasted the same time. The earlier ride used different times.
]

= Draw the garden to scale

A garden map has a scale of $1:500$. This means one unit of length on the original map represents 500 of the same units in the garden. One centimeter on the original represents 500 centimeters, or five meters.

#plate[
  #image("../art/ratios-plan.svg",width:87%,alt:"A garden on an eight-by-five grid. The path goes five cells right from A to B, then three up to C.")
][On the original map each grid square has side one centimeter. Count squares on the copy shown here. The dashed route goes from A to B to C.]

== From the plan to the path

The route goes right five squares and up three. That makes eight grid lengths, or eight centimeters on the original map.

#worked[Convert the distance][
  A to B covers $5 times 5 = 25$ meters and B to C covers $3 times 5 = 15$ meters. The full path measures forty meters.

  Check in one step. Eight map centimeters represent $8 times 500 = 4000$ centimeters, or forty meters.
]

The printed page or screen may resize the drawing. The square count stays fixed. Measuring a resized copy with a ruler would use the wrong scale unless you recalibrated it.

== From the garden to the plan

The gardener wants a new bench two meters long. How long should its symbol be on the original plan? Change two meters to 200 centimeters. Each drawing centimeter represents 500 actual centimeters. Divide to find the map length.
$ 200 div 500 = 0.4 $

The bench should measure 0.4 centimeter, or four millimeters, on the original map. Since the bench is shorter than five meters, the symbol should indeed be shorter than one grid side.

#idea[Keep the order of the scale][
  For a scale written drawing to actual, compare matching lengths in the same unit. In a $1:500$ drawing, multiply a drawing length by 500 to recover the actual length. Divide an actual length by 500 to draw it.
]

== Copies of a map

Suppose a copier doubles every length on the original plan. Two centimeters on the enlarged map now stand for the same 500 centimeters. In simplest form the new scale is $2:500 = 1:250$.

#plate[
  #grid(columns:2,column-gutter:19pt,row-gutter:5pt,align:center+bottom,
    bar(4,colors:(gold,teal,gold,teal),step:20pt,h:14pt),
    bar(4,colors:(gold,teal,gold,teal),step:40pt,h:28pt),
    [Original],[Double size])
][Each strip represents twenty meters. Each colored section represents five meters, even after enlargement.]

A *scale bar* like this stays useful if the map and its bar change size together. To measure a path on a copy, compare its length with the bar on that same copy.

== What happens to area?

A rectangular flower bed is three meters long and two meters wide. A larger bed has both lengths doubled. Does it need twice the area?

#let bed(w,h,step:22pt)=box(table(columns:w,inset:0pt,stroke:.8pt+ink,
  fill:(x,y)=>(gold,teal,rose,olive).at(calc.floor(x/3)+2*calc.floor(y/2)),
  ..range(w*h).map(i=>box(width:step,height:step))))
#plate[
  #grid(columns:2,column-gutter:20pt,row-gutter:6pt,align:center+bottom,
    bed(3,2),bed(6,4),
    [3 by 2],[6 by 4])
][The larger rectangle fits two copies across and two rows of copies. There are four old rectangles inside it.]

The original area is six square meters. The new area is 24 square meters. A scale factor of two in each direction gives an area factor of $2 times 2 = 4$. The perimeter, or distance around the edge, doubles because each side doubles.

== Choose a scale that fits

You want to draw the garden on a card with a drawing space of twelve by eight centimeters. The garden is forty meters by twenty-five meters. At a scale of $1:250$ you would need $4000 div 250 = 16$ centimeters just for the long side. The drawing would run off the card.

#worked[Try a smaller drawing][
  At $1:400$ the long side needs $4000 div 400 = 10$ centimeters. The short side needs $2500 div 400 = 6.25$ centimeters. Both fit. At $1:500$ the drawing fits too. Choose $1:400$ if you want the larger of the two drawings that fit.
]

#practice[
+ Use the garden grid to find the actual length and width of the full rectangle. What distance would a walk once around its edge cover?
+ A path is 6.5 centimeters long on a $1:200$ plan. Find the actual length in meters.
+ A room measures eight meters by five meters. Give its drawing dimensions in centimeters at $1:100$ and $1:50$.
+ On a map, 4 centimeters represent 1 kilometer. Write its scale as $1:n$ with a whole number in place of $n$.
+ A copier halves all lengths on a $1:600$ plan. What scale should appear on the copy?
+ Add a courtyard three grid squares long and two wide to a copy of the garden plan. Find the actual area. Why would multiplying six by five give the wrong area?
+ A designer triples the lengths of all sides of a rectangular tile. By what factor do its perimeter and area change? Use one example to check.
+ Sketch a playground 24 meters long and 15 meters wide in a drawing space of ten by eight centimeters. Choose the largest drawing that fits from $1:200$, $1:250$ and $1:300$. Add a scale bar representing five meters.
][
+ Eight grid lengths represent $8 times 5 = 40$ meters. Five represent $5 times 5 = 25$ meters. Add the four sides to get $40 + 25 + 40 + 25 = 130$ meters.
+ Multiply $6.5 times 200 = 1300$ centimeters. Divide by 100 to get thirteen meters.
+ The actual dimensions are 800 and 500 centimeters. Divide both by 100 to get eight by five centimeters. Dividing both by fifty gives sixteen by ten centimeters for the larger drawing.
+ One kilometer is 1,000 meters, or 100,000 centimeters. Divide both counts of $4:100000$ by four. The scale is $1:25000$.
+ One old centimeter becomes half a centimeter on the copy. So $0.5:600$ becomes $1:1200$. One new centimeter represents twice the old distance.
+ The courtyard measures $3 times 5 = 15$ meters by $2 times 5 = 10$ meters. Its area is 150 square meters. Each grid square represents five meters by five meters, or 25 square meters. The six squares need a factor of 25.
+ Every side triples, so the perimeter triples. The area factor is $3 times 3 = 9$. A two-by-five rectangle becomes six by fifteen. The perimeter changes from fourteen to 42 and the area from ten to ninety.
+ The playground measures 2,400 by 1,500 centimeters. Dividing by 200 gives a length of twelve centimeters, too long. Dividing by 250 gives 9.6 by six centimeters, which fits. At $1:300$ the drawing would be smaller, eight by five centimeters. Use $1:250$. Draw a bar $500 div 250 = 2$ centimeters long for five meters.
]

= More rows, fewer tiles per row

Lay 24 tiles in a rectangle with four rows. There are six tiles in each row. Now make eight equal rows without adding any tiles. Predict what will happen to the length of a row.

#plate[
  #grid(columns:2,column-gutter:26pt,row-gutter:7pt,align:center+horizon,
    trail(("sssmmm",)*4,sz:20pt),
    trail(("sss","mmm")*4,sz:20pt),
    [Four rows of six],[Eight rows of three])
][Split each of the four old rows into two shorter rows. The number of rows doubles and the length of each row halves.]

The product stays fixed. Rows times tiles per row equals 24. Divide 24 by any possible row count to find how many tiles belong in one row.

#plate[
  #table(columns:7,inset:6pt,align:center+horizon,
    [Rows],[1],[2],[3],[4],[6],[8],
    [Tiles per row],[24],[12],[8],[6],[4],[3])
][Each column gives 24 tiles. Five rows would need 4.8 tiles each, so whole tiles cannot fill five equal rows.]

== A different proportion

When two positive quantities always have the same product, they are *inversely proportional*. If one doubles, the other halves. If one triples, the other becomes a third as large. To keep a product fixed, divide by the same factor used to multiply the other quantity.

A drop by itself is not enough to identify inverse proportion. Suppose the number of rows doubles from four to eight while the number per row falls from six to five. The total would rise from 24 to 40. The product test catches this.

== A fixed distance

A train travels a sixty-kilometer route at a steady speed. Compare four possible speeds. Each trip has the same length and no stops.

#plate[
  #table(columns:3,align:center+horizon,inset:5pt,
    [Speed in km/h],[Hours],[Kilometers],
    [12],[5],[$12 times 5 = 60$],
    [15],[4],[$15 times 4 = 60$],
    [20],[3],[$20 times 3 = 60$],
    [30],[2],[$30 times 2 = 60$])
][The distance stays fixed. A faster speed means less time. At twice the speed a trip takes half the time.]

#worked[Give the train a deadline][
  To finish the same route in two and a half hours, the speed must be $60 div 2.5 = 24$ km/h. Check the scale change. The first trip took five hours at 12 km/h. Half that time requires twice that speed.
]

If we fixed the speed instead, distance would be directly proportional to time. More time at a fixed speed gives more distance. A question about the same three quantities can use either relationship. Look for what stays fixed.

#pagebreak(weak:true)
== Share a job

Three identical printers take eight minutes to print 240 cards. How long for six working at the same steady rate, with equal shares?

#worked[Count the machine time][
  One printer working for a minute does one *printer-minute* of work. Share $3 times 8 = 24$ printer-minutes among six printers. Each takes four minutes. Check the rate. One prints $240 div 24 = 10$ cards per minute. Six print sixty per minute, or 240 in four minutes.
]

The printers work independently. Add a one-minute setup before printing. The two jobs now take nine minutes and five minutes. Printing time halves. Total time falls by less than half because setup time stays fixed.

#practice[
+ A board contains 36 tiles. Make a table for 2, 3, 4, 6 and 9 equal rows. Which product stays fixed?
+ Twelve identical bags hold five balls each. If the same balls are divided equally among fifteen bags, how many does each get? What factor changed the bag count?
+ A trip of 96 kilometers takes four hours. What steady speed completes it in three hours? Check that the change is inverse.
+ Are the pairs $(2,18)$, $(3,12)$ and $(6,5)$ consistent with inverse proportion? Change the last number to make them fit.
+ Four identical printers finish an order in fifteen minutes. Predict the time for ten printers with equally divided work. If setup takes two minutes before printing, compare total times.
+ Halve the pages read per hour and reading time doubles. What stays fixed? Give an example. Would total time double with a fixed lunch break?
][
+ #block(breakable:false)[Divide 36 by the row count. Rows times tiles per row always gives 36.
  #align(center)[#table(columns:6,inset:4pt,align:center+horizon,[Rows],[2],[3],[4],[6],[9],[Tiles per row],[18],[12],[9],[6],[4])]]
+ The total is $12 times 5 = 60$ balls. Fifteen bags get $60 div 15 = 4$ each. The bag count changed by $15/12 = 5/4$. The number per bag was divided by $5/4$, taking five to four.
+ Four hours requires $96 div 4 = 24$ km/h. Three hours requires $96 div 3 = 32$ km/h. The time became $3/4$ as long and speed became $32/24 = 4/3$ as great. Both products give 96.
+ The first two products equal 36. The last is $6 times 5 = 30$. Replace five by $36 div 6 = 6$ so all three products agree.
+ Printing takes $4 times 15 = 60$ printer-minutes. Ten printers therefore take six minutes, assuming they can work independently. The two total times are seventeen and eight minutes. Their products with printer count are 68 and 80, so total time is no longer inversely proportional.
+ The page count is fixed. A 120-page book takes three hours at forty pages per hour or six hours at twenty pages per hour. Adding the same half-hour break gives 3.5 and 6.5 hours. The second is less than twice the first.
]

= Link two ratios

An order contains gold, blue and green tiles. For every two gold tiles there are three blue. For every four blue tiles there are five green. A helper writes $2:3:5$. Which of the two instructions does this satisfy?

#plate[
  #grid(columns:2,column-gutter:10pt,row-gutter:6pt,align:left+horizon,
    [Gold to blue],band(2,3,step:26pt,labels:([Go],[Go],[B],[B],[B])),
    [Blue to green],bar(9,step:26pt,colors:(teal,)*4+(olive,)*5,
      labels:([B],[B],[B],[B],[Gr],[Gr],[Gr],[Gr],[Gr])))
][The two blue groups have different sizes. Find a common count of blue tiles before joining the comparisons.]

The proposed $2:3:5$ has two gold for three blue. But it gives three blue for five green. We need four blue for five green. The shared quantity must count the very same blue tiles in both ratios.

== Choose a shared count

List the blue counts that come from copies of the first group. They are 3, 6, 9, 12 and so on. The second group gives 4, 8, 12 and so on. The smallest positive count on both lists is 12. It is the *least common multiple* of 3 and 4.

#plate[
  #table(columns:4,align:center+horizon,inset:6pt,
    [Scale],[Gold],[Blue],[Green],
    [First group times 4],[8],[12],[—],
    [Second group times 3],[—],[12],[15])
][Both rows now describe twelve blue tiles. A dash means that comparison gives no information about that color.]

Read across the two rows with a finger on the shared blue column. Four copies of the first pair give eight gold. Three copies of the second pair give fifteen green.

== Check before using the result

Gold, blue and green appear in the ratio $8:12:15$. Divide $8:12$ by four to recover $2:3$. Divide $12:15$ by three to recover $4:5$. Both comparisons match.

#plate[
  #bars(([Gold],[Blue],[Green]),(8,12,15),(gold,teal,olive),step:17pt)
][The blue row is used twice in comparisons. It is counted only once in the total.]

#worked[An order of 140 tiles][
  One combined group contains $8 + 12 + 15 = 35$ tiles. Divide $140 div 35 = 4$ to get the number of groups. The artist needs 32 gold, 48 blue and 60 green. Check their sum is 140. Gold to green is $32:60 = 8:15$.
]

Using 24 blue tiles gives $16:24:30$, twice the smallest group. Simplify before deciding which totals are possible.

== The common quantity moves

In a club, singers to dancers is $5:6$ and drummers to singers is $2:3$. Each member has one role. Singers come first in one ratio and last in the other.

#worked[Use names to line up the numbers][
  Fifteen is a multiple of five and three. Multiply the first ratio by three to get fifteen singers and eighteen dancers. Multiply the second by five to get ten drummers and fifteen singers. In the order singers, dancers, drummers, the ratio is $15:18:10$.
]

== Do fractions use the same whole?

At a second club, each member also has one role. Half sing, one third dance and the rest play drums. Here both fractions already refer to the same total membership. Use sixths of that total.

#plate[
  #bar(6,colors:(gold,)*3+(teal,)*2+(rose,),step:48pt,labels:([Sing],[Sing],[Sing],[Dance],[Dance],[Drum]))
][Three sixths sing and two sixths dance. The remaining sixth plays drums. The ratio is $3:2:1$.]

If one third of the *non-singers* danced instead, the second fraction would use a smaller whole. Out of six members, three sing and three remain. One third of those three would be just one dancer. Then two members would drum. The new ratio would be $3:1:2$.

#practice[
+ Gold to blue is $3:4$. Blue to green is $4:7$. Give the combined ratio in that order. What ratio compares green with gold?
+ Red to white is $2:5$. White to black is $3:4$. Find the smallest combined whole-number ratio.
+ Small to medium boxes are in the ratio $4:7$. Large to medium boxes are in the ratio $3:2$. Find the ratio of small to medium to large. How many of each are in a shipment of 86 boxes?
+ In a pattern $A:B = 3:2$ and $B:C = 5:6$. A student combines them as $3:2:6$. Use the original ratios to diagnose the mistake and fix it.
+ One quarter of the tiles in a box are gold and one third are green. The rest are blue. Give the ratio gold to green to blue.
+ One quarter of all tiles are gold. One third of the remaining tiles are green. The rest are blue. Draw a bar with twelve parts and compare with the previous question.
][
+ The two blue counts already agree. Put them together once to get $3:4:7$. Read the last and first counts in that order for green to gold, $7:3$.
+ Match the white counts at fifteen. Multiply the first pair by three to get $6:15$ and the second by five to get $15:20$. The combined ratio is $6:15:20$. No factor greater than one divides all three.
+ Use fourteen medium boxes. Doubling $4:7$ gives eight small and fourteen medium. Multiplying $3:2$ by seven gives 21 large and fourteen medium. The ratio is $8:14:21$. Its parts sum to 43. Double each count to get sixteen small, 28 medium and 42 large.
+ The student's last pair gives $2:6$, which differs from $5:6$. Use ten for $B$. Multiply the first ratio by five and the second by two. The result is $15:10:12$.
+ Both fractions use the full box. Use twelfths. Gold takes $3/12$ and green $4/12$. The five twelfths left are blue, so the ratio is $3:4:5$.
+ #block(breakable:false)[Of twelve parts, three are gold. A third of the other nine gives three green. Six are blue. The ratio $3:3:6$ simplifies to $1:1:2$. Green gets one fewer part because its fraction used a smaller whole.
  #align(center)[#bar(12,colors:(gold,)*3+(olive,)*3+(teal,)*6,step:21pt,h:20pt)]]
]

= Change a mix

A box begins with red and blue tiles in the ratio $2:3$. The artist adds six red tiles. The new ratio is $4:3$. How many tiles were in the box at the start?

#plate[
  #grid(columns:2,align:left+horizon,column-gutter:9pt,row-gutter:5pt,
    [Before],bar(5,step:33pt,colors:(rose,)*2+(teal,)*3,labels:([R],[R],[B],[B],[B])),
    [After],bar(7,step:33pt,colors:(rose,)*2+(gold,)*2+(teal,)*3,labels:([R],[R],[+],[+],[B],[B],[B])))
][The blue count stays at three parts. The two new red parts, marked with plus signs, contain the six added tiles.]

The blue count has not changed. Since the blue share has three parts in both drawings, every part in the second drawing is the same size as a part in the first.

#worked[Find one part from the change][
  Two extra parts contain six tiles. Each part contains three tiles. Before the change there were $2 times 3 = 6$ red and $3 times 3 = 9$ blue tiles, fifteen in all. Adding six red makes twelve red and nine blue, which gives $12:9 = 4:3$.
]

#pagebreak(weak:true)
== When the labels do not line up

A jar contains red and blue counters in the ratio $3:5$. We add eight red counters. Now the ratio is $1:1$. The old blue label was 5 and the new one is 1. How can we use the unchanged blue count?

Make the new ratio $5:5$. Now five blue parts mean the same number of blue counters in both rows.

#plate[
  #table(columns:4,inset:6pt,align:center+horizon,
    [Stage],[Red parts],[Blue parts],[Total parts],
    [Before],[3],[5],[8],
    [After],[5],[5],[10],
    [Change],[+2],[0],[+2])
][The whole jar grows. Only the blue share stays fixed. Lining up the blue labels gives equal-sized parts.]

A gain of two parts equals eight counters, so each part is four. The jar had twelve red and twenty blue. Adding eight red brings the red count up to twenty as required.

== When the total stays fixed

A board holds 30 tiles in the ratio two suns to three moons. The artist replaces some moons with the same number of suns. The new ratio is $3:2$. How many tiles were replaced?

#plate[
  #grid(columns:2,align:left+horizon,column-gutter:9pt,row-gutter:6pt,
    [Before],band(2,3,step:42pt,labels:([6],)*5),
    [After],band(3,2,step:42pt,labels:([6],)*5))
][Both rows span the same 30 tiles. One full part changes from moons to suns.]

There were twelve suns and eighteen moons. Now there are eighteen suns and twelve moons. Six moon tiles were replaced. The sun count grew by six and the moon count fell by six. Those are two ways to count the same six replacements.

#pagebreak(weak:true)
== When two drinks are combined

A jug holds four cups of drink mixed in the ratio one cup of juice to three of water. A second jug holds six cups mixed in the ratio one cup of juice to one of water. Pour the whole contents of both into a larger jug. Assume the volumes add exactly.

#worked[Add actual amounts][
  The first jug contains one cup of juice and three of water. Half of the second jug is juice, so it has three cups of juice and three of water. Together the jugs give $1 + 3 = 4$ cups of juice and $3 + 3 = 6$ cups of water. The combined ratio is $4:6 = 2:3$.
]

Adding the two printed ratios to get $2:4$ would give the second jug only two cups. First recover quantities measured in the same unit. Then add ingredient amounts.

#practice[
+ A box has eight blue and twelve gold counters. Add four blue. Simplify the ratio of blue to gold before and after.
+ Red to white is $2:5$. Six new red beads make the ratio $4:5$. How many beads of each color were there at the start?
+ Red to blue is $3:4$. Adding fifteen red counters makes the ratio $2:1$. Match the blue parts, then find the original counts.
+ A board has 48 tiles in the ratio $3:5$ of suns to moons. Swap some moons for suns to make the ratio $1:1$. How many swaps are needed?
+ A basket has apples and pears in the ratio $5:3$. After eight apples are removed, the numbers are equal. How many fruits remain?
+ Combine six cups mixed in the ratio one juice to two water with eight cups mixed in the ratio three juice to one water. Find the final ratio. Is the new juice fraction between the two starting fractions?
][
+ Initially $8:12$ divides by four to give $2:3$. Adding four blue gives $12:12$, or $1:1$. The gold count stays twelve.
+ The five white parts do not change. Two extra red parts make six beads, so each part holds three. The starting counts are six red and fifteen white. Check that $12:15 = 4:5$ afterward.
+ Write the new ratio as $8:4$. The red count grew from three to eight parts. Those five parts contain fifteen counters, so one part contains three. The original counts are nine red and twelve blue. The new counts $24:12$ give $2:1$.
+ Eight parts in 48 tiles give six per part. The first sun count is eighteen. Equal counts need 24 suns and 24 moons. Six swaps raise the sun count by six and lower the moon count by six.
+ The pear share remains three parts. The apple share falls from five parts to three. The two removed parts equal eight apples. One part contains four fruits. Twelve apples and twelve pears remain, a total of 24.
+ The first batch contains two cups of juice and four of water. The second contains six cups of juice and two of water. The combined ratio is $8:6 = 4:3$. Juice makes up $4/7$ of the drink. In eighty-fourths the fractions are $28/84$, $48/84$ and $63/84$, so the new fraction lies between $1/3$ and $3/4$.
]

#let patio()={
  let tilecell(x,y)={
    let outside=x==0 or x==13 or y==0 or y==7
    if outside{
      box(width:21pt,height:21pt,fill:rgb("#f4edde"),stroke:.7pt+ink,
        align(center+horizon,rect(width:7pt,height:7pt,fill:rgb("#e8d5b8"),stroke:none)))
    }else{
      box(width:21pt,height:21pt,fill:wash,stroke:.65pt+rulecolor)
    }
  }
  grid(columns:14,gutter:0pt,..range(112).map(i=>tilecell(calc.rem(i,14),calc.floor(i/14))))
}

= Plan the courtyard mosaic

A garden club has a rectangular courtyard 4.2 meters long and 2.4 meters wide. The club wants square tiles exactly 30 centimeters on a side. For this plan, the 30 centimeters include the spacing needed for each tile. Use uncut tiles and cover the whole rectangle.

#plate[
  #patio()
][The border is one tile deep, including the corners. Small marks identify plain border tiles. The inside is ready for the sun and moon designs.]

The border must use only plain tiles. Inside it, the ratio of suns to moons must be $5:7$. The artist would like each row of the inner rectangle to have that mix. You may choose where the suns go within each row.

== Check the long edge first

#worked[Use a plan at $1:30$][
  The long edge measures 420 centimeters. On the plan this becomes $420 div 30 = 14$ centimeters. A tile occupies one centimeter of drawing length. We should see fourteen positions across, including a plain tile at each end.
]

Use the short edge to finish your grid, then count both regions.

== Order from the workshop

The workshop sells sealed packs of one design at a time. These are the complete prices per pack. A single delivery costs \$8.50 for the whole order. The club can spend at most \$125 on tiles and delivery.

#plate[
  #table(columns:3,inset:7pt,align:center+horizon,
    [Design],[Tiles per pack],[Price per pack],
    [Plain],[8],[\$6.40],
    [Sun],[6],[\$7.20],
    [Moon],[7],[\$7.70])
][A pack price is a rate per pack. Compare rates per tile before deciding which design costs most for one tile.]

#worked[Try a small order][
  If a repair needed ten plain tiles, one pack would be short. Two packs give sixteen tiles at a cost of \$12.80. Six remain as spares. Delivery would bring the bill for this order alone to \$21.30.
]

For the courtyard, first find the actual number of each design needed. Divide by the number in a pack and round up whenever a part of a pack would be needed. Charge delivery once.

== A sample row

Can a row be rearranged and still give the same ratio?

#plate[
  #trail(("sssssmmmmmmm","smsmsmmsmsmm"),sz:21pt)
][Both rows contain five suns and seven moons. Try a different arrangement for your own plan.]

#pagebreak(weak:true)
== Schedule the work

The club will test the design by laying picture cards in a dry room. The cards represent all the tiles, including the border. Each helper places one card every three minutes.

Assume helpers work steadily, the cards are sorted and different helpers can work at the same time without waiting for each other.

One twelve-minute setup happens before anyone starts placing cards. The club has 100 minutes in all. It can ask up to five helpers. Only whole cards count as finished. If the workload is uneven, the last helper to finish determines the finishing time.

#worked[Three helpers and ten cards][
  Divide ten by three to get three cards each with one left over. One helper must place a fourth card. The shortest possible placing time is therefore $4 times 3 = 12$ minutes. Add twelve minutes of setup to get 24 minutes in all.
]

#plate[
  #grid(columns:2,column-gutter:8pt,row-gutter:5pt,align:left+horizon,
    [Helper A],bar(4,step:40pt,colors:(gold,)*4,labels:([1],[4],[7],[10])),
    [Helper B],bar(3,step:40pt,colors:(teal,)*3,labels:([2],[5],[8])),
    [Helper C],bar(3,step:40pt,colors:(olive,)*3,labels:([3],[6],[9])))
][Read down each column to see which cards are placed together. Only helper A has a card left for the last three minutes.]

A calculation using $30 div 3 = 10$ minutes for the placing time would assume the last card could be split between helpers. This job needs four separate turns of three minutes each.

#pagebreak(weak:true)
== Prepare a proposal

Draw the plan on one-centimeter grid paper with one square per tile. Label the scale and show the pattern you have chosen. Write an order list, a delivery total and a proposed schedule. The questions below guide the checks for your plan.

#practice[
+ Find the short edge of the scale drawing. How many tiles are needed in the whole rectangle? Check the count by comparing the courtyard area with the area covered by one tile.
+ Count the border tiles in two ways. Explain how to avoid counting the corners twice.
+ How many picture tiles belong in each inside row? Find the numbers of suns and moons in the whole design. Show a possible row and explain how to fill the rest.
+ Find the price per tile of each design. How many sealed packs of each should the club order? Calculate the cost including delivery and the money left.
+ The artist wants one spare sun and one spare moon. Can the club afford them under the pack rule? What if the workshop sells single spares at the unit prices with the same delivery fee?
+ Find the smallest number of helpers who can finish the test layout within 100 minutes. Give a schedule that works. Explain why fewer helpers would miss the deadline.
+ Suppose the courtyard stays the same size but all tiles change to 15-centimeter squares. Keep the border 30 centimeters deep. Compare the old and new counts of each design. Can each inner row still have the ratio $5:7$?
][
+ #block(breakable:false)[The short edge is 240 centimeters, so the drawing needs $240 div 30 = 8$ centimeters. The grid is fourteen by eight, giving 112 tiles. The area is $4.2 times 2.4 = 10.08$ square meters. Each tile covers $0.3 times 0.3 = 0.09$ square meter. The quotient $10.08 div 0.09 = 112$ agrees.]
+ #block(breakable:false)[Count fourteen across the top and fourteen across the bottom. Each side has six more between the corners, giving $28 + 12 = 40$. Or subtract the twelve-by-six interior from the full grid. That leaves $112 - 72 = 40$ plain tiles.]
+ Each inner row has twelve positions, exactly one group of five suns and seven moons. Repeat a row six times for thirty suns and 42 moons. For example, the five suns can be in positions 2, 4, 6, 8 and 10. All other positions show moons.
  #align(center)[#row("msmsmsmsmsmm",sz:22pt)]
+ Plain tiles cost $640 div 8 = 80$ cents each, suns cost $720 div 6 = 120$ cents each and moons cost $770 div 7 = 110$ cents each. Buy $40 div 8 = 5$ plain packs, $30 div 6 = 5$ sun packs and $42 div 7 = 6$ moon packs. The prices are \$32.00, \$36.00 and \$46.20. Add \$8.50 once to get \$122.70. There is \$2.30 left.
+ The original packs leave no spare tiles. One extra pack of each picture design costs $\$7.20 + \$7.70 = \$14.90$, more than the \$2.30 left. Single spares would cost $\$1.20 + \$1.10 = \$2.30$, exactly the remaining money. The new total would be \$125.
+ After setup there are $100 - 12 = 88$ minutes. One helper can finish at most 29 cards since thirty would take ninety minutes. Three helpers can finish at most 87. Four helpers can each take 28 cards, for instance two full rows. They need $28 times 3 = 84$ minutes plus twelve for setup, finishing in 96 minutes. Four is the least.
+ Each old square holds four new squares. The border is now two tiles deep. There are $4 times 40 = 160$ plain, $4 times 30 = 120$ sun and $4 times 42 = 168$ moon tiles if the same design is copied square by square. The new interior is 24 tiles by twelve. Each row has ten suns and fourteen moons, still $5:7$. Check $160 + 120 + 168 = 448$, matching $28 times 16$.
]
