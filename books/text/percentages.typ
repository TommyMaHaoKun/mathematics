#import "../press.typ": *
#show: course.with("percentages", 10, 13, [A theater is 64% full. What else would you need to know to count the empty seats?])
#start[You can multiply and divide whole numbers and decimals, and find equivalent fractions. You know what a tenth and a hundredth mean.][You will find parts, rates and missing totals, explain changes, read audience surveys, and check the plans for a theater performance.]

#let ocean=rgb("#227267")
#let ice=rgb("#b2deda")
#let gold=rgb("#f2ce8b")
#let rose=rgb("#f0b696")
#let grape=rgb("#d6c5e5")
#let field(a,b:0,s:12pt)=box(table(columns:10,inset:0pt,stroke:.55pt+ink,
  fill:(x,y)=>if 10*y+x < a{ocean}else if 10*y+x < a+b{gold}else{white},
  ..range(100).map(i=>box(width:s,height:s))))
#let band(n,a,b:0,w:290pt,h:28pt,labels:(),pal:(ice,gold,white))={
  box(table(columns:(w/n,)*n,rows:h,inset:0pt,stroke:.7pt+ink,align:center+horizon,
    fill:(x,y)=>if x < a{pal.at(0)}else if x < a+b{pal.at(1)}else{pal.at(2)},
    ..range(n).map(k=>labels.at(k,default:[]))))
}
#let seats(k,cols:10,rows:10,w:190pt)={
  let body=""
  for i in range(cols*rows){
    let x=calc.rem(i,cols)
    let y=calc.floor(i/cols)
    let cx=4+32*x+if x>=cols/2{16}else{0}
    let cy=4+31*y
    let color=if i < k{"#26796f"}else{"#fffaf1"}
    let back=if i < k{"#195157"}else{"#edd8bc"}
    body+="<g transform='translate("+str(cx)+" "+str(cy)+")'><rect x='1' y='1' width='24' height='23' rx='5' fill='"+color+"'/><path d='M3 14V20Q3 25 8 25H18Q23 25 23 20V14H27V22Q27 29 19 29H7Q-1 29-1 22V14Z' fill='"+back+"'/></g>"
  }
  let s="<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 "+str(cols*32+18)+" "+str(rows*31+6)+"'><g stroke='#173944' stroke-width='1.55'>"+body+"</g></svg>"
  image(bytes(s),format:"svg",width:w,alt:"A seating plan with "+str(rows)+" rows of "+str(cols)+" seats. The first "+str(k)+" seats are dark and the rest are free.")
}
#let splitbar(parts,labels,palette,h:31pt,w:300pt)={
  let s=parts.sum()
  box(table(columns:parts.map(k=>k*w/s),rows:h,inset:0pt,stroke:.75pt+ink,align:center+horizon,
    fill:(x,y)=>palette.at(x),..labels))
}

= Seats out of a hundred

The theater has opened its small hall for a rehearsal. Each dark seat is taken. Each pale seat is free. Before counting them one by one, look for rows you can count in a single step.

#plate[
  #seats(63,w:201pt)
][There are ten rows. Each row has five seats on either side of the aisle. How many seats are in a complete row?]

A full row has ten seats. The hall has $10 times 10 = 100$ seats. Six full rows are taken, plus three more seats in the next row. That makes $60 + 3 = 63$ seats out of 100.

== A name for hundredths

The word *percent* means “per hundred.” The sign $%$ stands for percent. Write $63%$ and read “sixty-three percent.” Sixty-three seats taken out of every hundred gives a fraction, a decimal and a percentage for the same part of the hall.
$ 63/100 = 0.63 = 63% $

Each seat occupies one hundredth of this hall's seating capacity. In this hall, one seat accounts for one percent.

== How much is free?

Use a square for every seat. Start with the 63 taken seats and count up to 100. Seven more finish the partly filled row. Three empty rows contain another thirty seats.

#plate[
  #grid(columns:2,column-gutter:17pt,row-gutter:6pt,align:center,
    field(63,s:11pt),field(63,b:37,s:11pt),
    [Taken],[Taken and free])
][The gold squares show the 37 free seats. The two parts cover every square once.]

If $63%$ of the seats are taken, $37%$ are free. The whole hall is $100%$. No seats taken means $0%$. A *whole* is the complete amount we choose as our reference.

#worked[Stop at halfway][
  Imagine the hall is empty. An usher closes five rows for cleaning. Each row has ten seats, so fifty seats are closed. This is $50/100$, or $50%$ of the hall. The other five rows make the other half. Half of a whole is always $50%$.
]

== What if the whole changes?

Another hall has only twenty seats. Ten are taken. Does this mean $10%$ of the seats are taken? Look at the share of that hall.

#plate[
  #seats(10,cols:10,rows:2,w:232pt)
][One row of ten is taken and one is free. These ten seats make half the smaller hall.]

Imagine five exact copies of the small hall. That gives 100 seats with fifty taken. Copies preserve the fraction taken. The small hall is $50%$ full, just like the hundred-seat hall with fifty people.

#idea[Find the whole before the percent][
  A percentage tells how large a part is compared with a chosen whole. One person in a group of a hundred is $1%$. One person in a group of twenty is $5%$, since five copies give five people out of a hundred.
]

Try shading a hundred-square grid to show $25%$. Fill two rows and five more squares. A second way is to shade a block five squares by five. The shape changes. The shaded count remains 25.

#practice[
+ A hundred-seat hall has seven full rows of ten and six more people seated. What percentage is taken? What percentage is free?
+ Draw two different ways to shade $40%$ of a ten-by-ten grid. Explain why both show the same percentage.
+ A student says that one full row of ten in the first hall is $1%$. What does one square represent? What does one full row represent?
+ A room has fifty chairs. Fifteen are occupied. Make copies to find the percentage occupied.
+ In a room of twenty-five people, eight wear glasses. How many per hundred would that be at the same rate?
+ In one hall, twenty people fill half the seats. In a second hall, twenty people fill only a quarter. Find each hall's capacity. Why can the same count give different percentages?
][
+ Seven rows and six seats give 76 out of 100, or $76%$. Subtract $100 - 76 = 24$. The free seats make up $24%$.
+ Shade four complete rows or four complete columns. Both have $4 times 10 = 40$ of the same 100 squares. Each pattern covers $40%$.
  #align(center)[#grid(columns:2,column-gutter:16pt,field(40,s:6pt),rotate(90deg,field(40,s:6pt)))]
+ One square is one out of 100, or $1%$. A row has ten squares, so one full row represents $10%$.
+ Two copies of the room have 100 chairs and $2 times 15 = 30$ occupied. The share is $30%$.
+ Multiply by four to reach a hundred people. Then $4 times 8 = 32$ would wear glasses, a rate of $32%$.
+ If twenty is half, the whole is $2 times 20 = 40$ seats. If twenty is a quarter, the whole is $4 times 20 = 80$ seats. The reference amounts differ. Twenty takes $50%$ of the first and $25%$ of the second.
]

= Three ways to name a share

A theater poster shows a row divided into four equal sections. Three are reserved for students. How could the designer mark the same part on a hundred-square chart?

#plate[
  #grid(columns:2,column-gutter:17pt,align:center+horizon,
    band(4,3,w:139pt,h:37pt),field(75,s:10pt))
][Each quarter of a whole is 25 hundredths. Three quarters cover 75 squares of a hundred.]

Start with $3/4$. Multiply the top and bottom by 25. The equivalent fraction is $75/100$, the decimal is 0.75 and the percentage is $75%$.

== A few points to remember

#plate[
  #table(columns:3,inset:(x:11pt,y:4pt),align:center+horizon,
    [Fraction],[Decimal],[Percent],
    [$1/10$],[0.1],[$10%$],
    [$1/5$],[0.2],[$20%$],
    [$1/4$],[0.25],[$25%$],
    [$1/2$],[0.5],[$50%$],
    [$3/4$],[0.75],[$75%$],
    [$1$],[1],[$100%$])
][Ten tenths, five fifths, four quarters and two halves all make one whole. Use those counts to rebuild the table.]

== Percent to decimal

A percent sign means divide the number in front by 100. So $7% = 7/100 = 0.07$. The zero matters. A decimal of 0.7 would mean seventy hundredths.

#worked[Write a percent as a fraction][
  Start with $36% = 36/100$. Divide the top and bottom by four to get $9/25$. To check, multiply both by four again. The same amount as a decimal is 0.36.
]

== Decimal to percent

The decimal 0.8 means eight tenths. Each tenth is ten hundredths, so 0.8 means eighty hundredths. To count the hundredths in a decimal, multiply by 100. Write the percent sign after that count.
$ 0.8 times 100 = 80 quad "so" quad 0.8 = 80% $

The signs matter. Writing $0.8 = 80$ would change the size by a factor of 100. Writing $80%$ gives us the original value because $80%$ means $80 div 100$.

#worked[Between two whole percents][
  The decimal 0.125 is 125 thousandths. Each hundredth has ten thousandths. There are twelve and a half hundredths in 0.125, giving $12.5%$. Check $12.5 div 100 = 0.125$.
]

== When hundredths are hard to make

For a fraction such as $3/8$, no whole number times eight equals 100. Divide three by eight to get 0.375. Multiply the decimal by 100 to count 37.5 hundredths. Then $3/8 = 37.5%$.

#plate[
  #band(8,3,w:288pt,h:28pt)
][One eighth is $12.5%$. Three shaded eighths give $3 times 12.5 = 37.5$ hundredths.]

#pagebreak(weak:true)
== A share that needs rounding

Some fractions never end as decimals. Divide 100 hundredths among three equal shares. Each gets 33 hundredths, with one hundredth left to split into thirds.

#plate[
  #splitbar((1,1,1),([$33 thin frac(1,3)%$],)*3,(ice,gold,rose))
][The single leftover hundredth contributes a third of a percent to every share.]

One third is $0.333…$, so its exact percentage is $33 thin frac(1,3)%$. The decimal percentage $33.3%$ is close. Three copies of that estimate add to only $99.9%$, while three exact thirds make $100%$. Use the sign $approx$ for a rounded answer, as in $1/3 approx 33.3%$.

#practice[
+ Write $9%$, $48%$ and $90%$ as decimals. Which two differ by a factor of ten?
+ Write 0.05, 0.5 and 0.505 as percentages. Arrange them in increasing order.
+ Write $45%$ and $72%$ as fractions in simplest form.
+ Convert $7/20$, $5/8$ and $3/5$ to percentages. Use two different methods across the three examples.
+ Which is greatest, $0.62$, $61%$ or $5/8$? Use a common form to show the order.
+ A student writes $1/3 = 33%$. Give the exact percentage. Show how much is missing when three of the student's shares are put together.
][
+ The decimals are 0.09, 0.48 and 0.90. Divide each percentage number by 100. The last decimal is ten times the first, so $90%$ is ten times $9%$.
+ Count hundredths by multiplying each decimal by 100. In increasing order these give $5%$, $50%$ and $50.5%$.
+ Divide both parts of $45/100$ by five to get $9/20$. Divide both parts of $72/100$ by four to get $18/25$.
+ Multiply the two counts of $7/20$ by five for $35/100 = 35%$. Divide five by eight to get $0.625 = 62.5%$. Multiply both counts of $3/5$ by twenty for $60/100 = 60%$.
+ In percentages, 0.62 is $62%$ and $5/8$ is $62.5%$. The order is $61% < 62% < 62.5%$, so $5/8$ is greatest.
+ Divide 100 hundredths among three shares. Each gets $33 thin frac(1,3)$ hundredths, or $33 thin frac(1,3)%$. The student's three shares total $3 times 33% = 99%$, short by $1%$ of the whole.
]

= Find a percent of an amount

A theater has 240 programs for tonight. It sets aside $30%$ for a group booking. A helper wants to count out thirty programs. Would that fill the order?

#plate[
  #grid(columns:1,row-gutter:6pt,align:center,
    [240 programs],
    band(10,3,w:320pt,labels:([24],)*10),
    grid(columns:(96pt,224pt),align:center,[$30%$],[$70%$]))
][Ten equal boxes share all 240 programs. Each contains one tenth of the total, or $10%$.]

Divide 240 by ten to find the size of each box. It holds 24 programs. Three boxes give $3 times 24 = 72$ programs. The $30%$ label tells us how many of a hundred equal parts to take. It tells us to take thirty programs only when the whole is 100 programs.

== Build up from familiar shares

#worked[Find $15%$ of 240][
  Ten percent is 24 programs. Half of ten percent is five percent, so $5%$ is twelve programs. Add the two shares.
  $ 15% " of " 240 = 24 + 12 = 36 $
]

Which fraction would help with $75%$? Three quarters of 240 is three groups of sixty, giving 180. Or take away one quarter of 240 from the whole. Both methods give 180 programs.

#pagebreak(weak:true)
== Start with one percent

The same theater has 350 paper tickets. A group asks for $18%$ of the tickets. What number should be reserved? Divide 350 by 100. One percent is 3.5 tickets. We can use this value to calculate, even though we need a whole number for the final order.

#plate[
  #table(columns:4,inset:7pt,align:center+horizon,
    [Share],[$1%$],[$10%$],[$18%$],
    [Tickets],[3.5],[35],[63])
][Eighteen lots of 3.5 make 63. Check with twenty lots of 3.5 less two lots of 3.5.]

#worked[A single multiplication][
  Write $18%$ as $18/100$. Finding eighteen hundredths of 350 means sharing it into a hundred equal parts and taking eighteen. We can do that with one multiplication.
  $ 350 times 18/100 = 350 times 0.18 = 63 $
  To estimate, one fifth of 350 is 70. Our answer should be just under that because $18%$ is a little less than $20%$.
]

#idea[The word “of”][
  To find a percentage of a whole, multiply the whole by the decimal or fractional value of the percentage. Keep the unit of the whole in the result. A percent of a length is a length. A percent of a price is a sum of money.
]

#pagebreak(weak:true)
== Choose an efficient route

A stage cloth is 16 meters long. The first $12.5%$ is green. We could multiply by 0.125. We could instead notice that $12.5%$ is half of $25%$, or one eighth. One eighth of 16 meters is two meters.

#plate[
  #band(8,1,labels:([2],)*8,w:288pt)
][Eight equal pieces cover 16 meters. The green piece is one of the eight.]

Some percentages are close to the whole. To find $98%$ of 350 tickets, remove two percent. One percent is 3.5, so two percent is seven tickets. That leaves $350 - 7 = 343$ tickets.

#practice[
+ Find $10%$, $5%$ and $15%$ of 160 chairs. Show how the first calculation helps with the other two.
+ A band plays for 80 minutes. One quarter of the time is for solos. What percentage and how many minutes are for solos?
+ Find $32%$ of 450 tickets using one percent. Check by multiplying by a decimal.
+ A roll of cloth is 6.4 meters long. Find $12.5%$ of the length in centimeters.
+ Find $97%$ of 600 by subtracting from the whole. Explain why the answer is close to 600.
+ A helper multiplies 80 by 35 and reserves 2,800 seats for a $35%$ share of an 80-seat hall. Use an estimate to reject this result, then correct it.
+ A theater gives $20%$ of its 180 programs to a school and $15%$ of the same 180 to a club. The two groups receive separate programs. How many are left? Solve in two ways.
][
+ One tenth of 160 is sixteen. Half of sixteen gives eight for $5%$. Add sixteen and eight for $15%$, giving 24 chairs.
+ One quarter equals $25%$. Divide eighty minutes by four. The solos take twenty minutes.
+ Divide 450 by 100 to get 4.5 tickets per percent. Thirty-two lots give $32 times 4.5 = 144$ tickets. Check $0.32 times 450 = 144$.
+ The percentage is one eighth. Divide 6.4 by eight to get 0.8 meter. Multiply by 100 for eighty centimeters.
+ Three percent is missing. One percent of 600 is six, so three percent is eighteen. Subtract $600 - 18 = 582$. Only three of every hundred are missing.
+ Thirty-five percent is less than half. Fewer than forty seats should be reserved. The helper forgot that $35%$ means 35 divided by 100. Multiply $80 times 0.35 = 28$ seats.
+ The school receives $0.20 times 180 = 36$ and the club $0.15 times 180 = 27$. Subtract $180 - 36 - 27 = 117$. Or combine the shares to get $35%$, leaving $65%$. Then $0.65 times 180 = 117$ programs.
]

= What percent is that?

The main theater sells 84 of its 120 seats. Is it at least three quarters sold? Count the sold seats in groups of twelve. Every group of twelve is one tenth of this theater.

#plate[
  #seats(84,cols:12,rows:10,w:218pt)
][Seven of the ten rows are sold. The final three rows are still free. Each row now contains twelve seats.]

The fraction sold is seven tenths, or $70%$. Three quarters would be $75%$. So the theater is still short of that goal. We can even find the number missing. Three quarters of 120 is ninety. Six more sales would reach the goal.

== Part divided by whole

To find the percentage sold without a picture, use the fraction of all seats that have sold. Put 84 on top and 120 on the bottom. Divide both by twelve to see the seven tenths.
$ 84/120 = 7/10 = 0.7 = 70% $

The whole belongs on the bottom. It tells us what all the sold and unsold seats add up to. A fraction of 84 out of 120 means 84 compared with that whole.

== Three questions, two possible wholes

From these sales, 21 tickets were for children. The rest were for adults. We can describe the same 21 tickets as a percentage of two different groups.

#plate[
  #splitbar((21,63,36),([21],[63],[36]),(gold,ice,white))
][From left to right, the bar counts seats sold to children, seats sold to adults and seats still free. The whole bar counts 120 seats.]

#worked[Compare the 21 with ticket holders][
  There are 84 ticket holders. The fraction of them who are children is $21/84 = 1/4 = 25%$. It makes sense that children hold one in every four tickets sold.
]

#worked[Compare the 21 with all seats][
  The whole is now 120. The fraction $21/120$ simplifies to $7/40$. Divide seven by forty to get $0.175 = 17.5%$. Children have taken $17.5%$ of the theater's capacity.
]

What percentage of the sold tickets are for adults? There are $84 - 21 = 63$ such tickets, or $63/84 = 75%$ of sales. That pairs with the children's $25%$ of sales. Both percentages use the same whole.

== A part measured in another unit

A sewing team uses 75 centimeters of a two-meter roll. To find a fraction of the length, measure both lengths in the same unit. Two meters is 200 centimeters.
$ 75/200 = 0.375 = 37.5% $

Dividing 75 by two gives 37.5 centimeters per meter. Treating that as a decimal fraction and multiplying by 100 would give an impossible $3750%$ of a roll.

#idea[Ask “out of what?”][
  Start with a part and a positive reference amount measured in the same unit. Divide the part by that amount. Convert the quotient to a percent. If the part lies inside the whole, the answer must be between $0%$ and $100%$, including the endpoints.
]

#practice[
+ Tickets have sold for 36 out of 60 seats. Find the percentage sold and the percentage still available.
+ A musician plays the correct notes on 42 of 48 attempts. What percentage of attempts are correct? Give the exact value.
+ Someone uses 450 grams of a 1.5-kilogram bag of sand for stage scenery. A kilogram contains 1,000 grams. What percentage is used?
+ A room has 80 seats. Sixty are occupied and 18 of the people seated are children. Find the percentage of occupied seats held by children and the percentage of all seats held by children.
+ Stand A sells 45 out of 75 programs. Stand B sells 56 out of 100. Which sells more programs? Which sells the larger percentage?
+ A reviewer writes “$80%$ enjoyed the show.” Find two different counts of favorable replies and total replies that fit. Explain why the percentage alone leaves the count open.
][
+ Divide $36/60 = 3/5 = 60%$. The remaining seats make up $100% - 60% = 40%$. Check that 24 out of sixty gives four tenths.
+ Divide both counts by six to get $42/48 = 7/8$. One eighth is $12.5%$, so seven eighths give $100% - 12.5% = 87.5%$.
+ Convert 1.5 kilograms to 1,500 grams. The share used is $450/1500 = 3/10 = 30%$.
+ Among occupied seats the fraction is $18/60 = 0.3 = 30%$. Among all seats the fraction is $18/80 = 0.225 = 22.5%$. The same eighteen seats form a smaller share of the larger whole.
+ B sells 56 programs, more than A's 45. But A sells $45/75 = 60%$ and B sells $56/100 = 56%$. A has the higher percentage.
+ For example, four favorable replies out of five give $4/5 = 80%$. Forty out of fifty give $40/50 = 80%$ too. Scaling both counts by the same number preserves the fraction.
]

= Recover the whole

A poster says, “Forty percent of the tickets have sold.” The box office counts 72 tickets sold. How many tickets did it start with? One number gives the part sold and the other tells what share that is. Which number tells us the count?

#plate[
  #grid(columns:1,row-gutter:6pt,align:center,
    grid(columns:(120pt,180pt),align:center,[72 sold],[Still for sale]),
    band(10,4,w:300pt,labels:([?],)*10),
    [All tickets])
][Four boxes make $40%$. The 72 tickets cover exactly those four boxes. The whole bar has ten boxes.]

The 72 is a part. Divide it among the four sold boxes. Each box contains $72 div 4 = 18$ tickets. The ten boxes together contain 180 tickets. Check that $40%$ of 180 is $0.4 times 180 = 72$.

== Work through one percent

Suppose 45 students are $15%$ of a school audience. One percent of that audience is $45 div 15 = 3$ students. One hundred percent is $100 times 3 = 300$ students.

#plate[
  #table(columns:3,inset:7pt,align:center+horizon,
    [Share],[$15%$],[$1%$],
    [Students],[45],[3])
][Divide both entries of the middle column by fifteen to find one percent. Multiply both entries of the last column by a hundred for the whole.]

This method works even when a one-percent share is a fraction of a person. The final audience count must still be a whole number.

== Undo the multiplication

Finding a part means multiplying the whole by the decimal form of the percent. To get back to the whole, divide the part by that same decimal, provided the percentage is positive.

#plate[
  #table(columns:3,inset:7pt,align:center+horizon,
    [Known whole],[Operation],[Known part],
    [180],[$arrow.r quad times 0.4 quad arrow.r$],[72],
    [180],[$arrow.l quad div 0.4 quad arrow.l$],[72])
][Read the second operation from right to left. Dividing by four tenths undoes multiplying by four tenths.]

#worked[One eighth of the budget][
  The costume cloth costs \$18. That is $12.5%$ of the costume budget. As a decimal, the share is 0.125. The budget is $18 div 0.125 = 144$ dollars. Check using eighths. If one eighth costs \$18, eight eighths cost $8 times 18 = 144$ dollars.
]

A surprising answer sometimes comes from multiplying the part by the percentage again. Finding $40%$ of 72 gives 28.8. That is smaller than the 72 tickets already sold. Look back at the bar. The whole must be larger than the four shaded boxes.

== Information about what is left

A club has used $65%$ of its poster paper. There are 28 sheets left. The 28 sheets represent the remaining $35%$, since $100% - 65% = 35%$.

#worked[Rebuild the supply][
  Divide $28 div 0.35 = 80$ sheets. Check in the original story. The club used $0.65 times 80 = 52$ sheets. Subtracting those from eighty leaves 28, as stated.
]

== Can zero tell us the whole?

When $0%$ of the tickets have sold, we know there are zero sales. A hundred-seat hall and a two-hundred-seat hall both fit that description. Multiplication by zero gives the same part for every total, so this information leaves the size of the whole open.

#practice[
+ A group of 54 people fills $30%$ of a hall. Find the number of seats by first finding $10%$.
+ Twenty-one minutes is $35%$ of a rehearsal. Find the full length in minutes. Check by multiplication.
+ A theater gives away 24 free tickets, or $12.5%$ of all its tickets. How many tickets are there? How many were not given away?
+ A tank for a stage fountain is $80%$ full. There is room for 14 more liters. What is its capacity? How much water is already inside?
+ A buyer spends $60%$ of a gift card and has \$16 left. A student writes $16 div 0.6$. Explain which percentage the \$16 represents and solve.
+ Could 17 students be exactly $25%$ of a class? Could they be exactly $20%$ of a class? Give both possible totals. Would a report of zero students at $0%$ tell you the class size?
+ A theater is $64%$ full. Give two different capacities that fit this statement. Find the number of empty seats for each. If 160 people are seated, how many seats are empty?
][
+ Three equal tenths hold 54 people, so one tenth holds eighteen. Ten tenths hold 180 people. The hall has 180 seats.
+ Divide $21 div 0.35 = 60$ minutes. Check $0.35 times 60 = 21$ minutes.
+ The 24 tickets represent one eighth. Eight groups give $8 times 24 = 192$ tickets. Subtract the free tickets to leave $192 - 24 = 168$ others.
+ The empty part is $20%$, or one fifth. Its fourteen liters give a capacity of $5 times 14 = 70$ liters. The tank holds $70 - 14 = 56$ liters of water.
+ The remainder is $100% - 60% = 40%$. Divide the remaining value by 0.4 to get $16 div 0.4 = 40$ dollars. Check that spending $60%$ uses \$24 and leaves \$16.
+ Yes to both. A quarter of a class of $4 times 17 = 68$ is seventeen. A fifth of a class of $5 times 17 = 85$ is seventeen. Zero percent gives zero for every positive class size, so it would leave many possibilities.
+ The empty share is $100% - 64% = 36%$. A hall of 100 seats has 36 empty. A hall of 200 has 72 empty. We need a count to fix the scale. With 160 seated, the total is $160 div 0.64 = 250$ seats. That leaves $250 - 160 = 90$ empty seats.
]

= Beyond a hundred, below one

A theater club sets a target of 80 advance ticket sales. It sells 100. What percentage of its target has it reached? The target is the reference amount, so the first eighty sales make $100%$ of the target. An extra twenty make another quarter of the target.

#plate[
  #grid(columns:2,row-gutter:6pt,column-gutter:10pt,align:left+horizon,
    [Target],band(4,4,w:176pt,labels:([20],)*4),
    [Sales],band(5,4,b:1,w:220pt,labels:([20],)*5),
    [],grid(columns:(176pt,44pt),align:center,[$100%$],[$25%$]))
][Four boxes reach the target. All five boxes together represent $125%$ of the target.]

#worked[The same division works][
  Compare sales with the target. The quotient is $100/80 = 5/4 = 1.25$. Written as a percentage, that is $125%$. Check $1.25 times 80 = 100$ sales.
]

The club has reached $125%$ *of* its target. It has sold $25%$ *more than* the target. One phrase includes the original eighty sales and the other measures only the extra twenty.

== What could exceed a hundred percent?

A theater with 80 seats can seat at most eighty people at one performance. The share of its seats taken cannot exceed $100%$. A sales target of eighty might be set for two performances together, with room to sell many more tickets. Reaching $125%$ of a target makes sense when extra sales are possible.

== Two and a half copies

A banner design is 60 centimeters wide. An enlarged copy is $250%$ of the original width. Two full copies make $200%$, and a half copy adds $50%$. The new width should be two and a half times as large.

#plate[
  #grid(columns:2,column-gutter:9pt,row-gutter:6pt,align:left+horizon,
    [Original],band(2,2,w:88pt,labels:([30],[30])),
    [Enlarged],band(5,4,b:1,w:220pt,labels:([30],)*5))
][Each box represents half the original width. The new width spans five such boxes.]

Multiply $60 times 2.5 = 150$ centimeters. The extra width is ninety centimeters. Divide the extra by the original and we get $90/60 = 1.5 = 150%$. The new width is $150%$ greater than the old one.

== A fraction of one percent

The club checks 800 printed tickets. It finds two without a row number. One percent of the print run would be eight tickets. Two is a quarter of eight, so the missing row numbers affect a quarter of one percent.

#worked[Distinguish $0.25%$ from $25%$][
  Divide two by eight hundred to get $2/800 = 0.0025$. This is $0.25%$, or a quarter of one percent. Compare that with $25%$ of 800, a full quarter of the print run, or 200 tickets.
]

If a percent already contains a decimal point, it still means a count per hundred. Dividing 0.25 by 100 gives 0.0025. An answer such as 0.25 would count a hundred times as much.

== A close look at one square

#plate[
  #grid(columns:3,column-gutter:14pt,align:center+horizon,
    field(1,s:11pt),[$arrow.r$],
    table(columns:(52pt,52pt),rows:52pt,stroke:.8pt+ink,fill:(x,y)=>if x+y==0{ice},
      [],[],[],[]))
][The single dark square on the left represents $1%$ of a whole. The enlarged square on the right is split into four equal parts. One is $0.25%$ of the original whole.]

We can also compare with a larger count. If eight hundred tickets include two printing errors, then 10,000 tickets at the same rate would include 25. The fraction $25/10000$ is the same as $0.25/100$. A percent smaller than one is often easier to picture per thousand or per ten thousand.

#practice[
+ A goal is 60 tickets and 90 are sold. What percent of the goal was reached? What percent more than the goal was sold?
+ Find $120%$, $200%$ and $225%$ of 48 meters. Build each result from familiar parts.
+ A poster is $150%$ of its former width of 36 centimeters. Find the new width. Compare this with an increase of $150%$.
+ A basket holds 2,000 buttons. Six have a chipped edge. What percentage are chipped? Check using one percent.
+ Find $0.5%$ of 360 liters. How does this compare with $50%$ of the same amount?
+ Decide which statement could be true. “At a single show, $110%$ of the seats have a person seated in them.” “Advance sales reached $110%$ of a goal of fifty tickets.” Explain each decision.
][
+ Ninety divided by sixty gives 1.5, or $150%$ of the goal. The extra thirty is half of sixty, so sales are $50%$ above the goal.
+ One fifth of 48 is 9.6. Add that to 48 for $120%$, giving 57.6 meters. Twice 48 gives 96 meters for $200%$. Add another quarter of 48, or twelve, for $225%$, giving 108 meters.
+ One and a half times 36 gives 54 centimeters. An increase of $150%$ adds 54 centimeters to the old 36, giving ninety centimeters. The word “increase” makes the $150%$ an extra amount.
+ Divide $6/2000 = 0.003 = 0.3%$. One percent of the buttons would be twenty. Six is three tenths of twenty, or three tenths of one percent.
+ One percent of 360 is 3.6 liters. Half of that is 1.8 liters. Fifty percent is 180 liters, a hundred times as much.
+ The first counts occupied seats as a part of all seats. Each seat counts once and at most all of them can be occupied. The second compares with a target. The value $1.1 times 50 = 55$ sales can be reached if enough tickets are available.
]

= Measure a change

Advance sales rose from 60 tickets to 75. Another show rose from 150 to 165. Both gained fifteen tickets. Did sales grow by the same percentage?

#plate[
  #grid(columns:2,row-gutter:8pt,column-gutter:9pt,align:left+horizon,
    [Show A],band(5,4,b:1,w:120pt,h:26pt),
    [Show B],band(11,10,b:1,w:264pt,h:26pt))
][Each box is fifteen tickets. The gold box is the gain. Compare it with the row of blue boxes that came before it.]

For show A, fifteen is one quarter of sixty. That is a $25%$ increase. For show B, fifteen is one tenth of 150. The increase is $10%$. The same change makes a larger fraction of a smaller starting amount.

#idea[Use the starting amount][
  Find the size of the change by subtracting the smaller number from the larger. Divide that change by the positive starting amount and write the result as a percentage. State whether the amount rose or fell.
]

#worked[A shorter running time][
  A director cuts a 120-minute show to 105 minutes. The change is a decrease of fifteen minutes. The starting amount is 120 minutes. The fraction removed is $15/120 = 1/8 = 12.5%$. The running time fell by $12.5%$.
]

The new running time is $87.5%$ of the original. Adding the original share kept and the share removed gives $100%$.

== A return trip has a different base

A ticket price falls from \$20 to \$16, then returns to \$20. Both changes are four dollars. Is each a $20%$ change?

#plate[
  #table(columns:4,align:center+horizon,inset:6pt,
    [Start],[End],[Change],[Percent change],
    [\$20],[\$16],[Down \$4],[$4/20 = 20%$],
    [\$16],[\$20],[Up \$4],[$4/16 = 25%$])
][Each row uses its own starting amount. Four dollars is a larger share of sixteen than of twenty.]

The return trip needs a larger percentage because its base is smaller. A $20%$ increase from \$16 would add only \$3.20, which would take the price to \$19.20.

== When the amount is already a percent

A hall was $60%$ full on Friday and $75%$ full on Saturday. The two marks on the percentage scale are fifteen *percentage points* apart.

#plate[
  #grid(columns:2,align:left+horizon,column-gutter:8pt,row-gutter:7pt,
    [Friday],band(20,12,w:251pt,h:23pt),
    [Saturday],band(20,12,b:3,w:251pt,h:23pt))
][Each small box is five percentage points. The three gold boxes add fifteen points to the occupancy rate.]

How big is the change relative to Friday's rate? The fifteen extra points are a quarter of the starting sixty. So the occupancy rate rose by $25%$, or fifteen percentage points.

#worked[Another change in a rate][
  A survey result drops from $40%$ to $30%$. The drop is ten percentage points. Compared with the starting rate, it is $10/40 = 25%$. A report can say the rate fell by a quarter, from forty percent to thirty percent.
]

== What if the start is zero?

A ticket office makes no sales before noon and then sells ten tickets. The gain of ten is clear. A relative percentage change would require division by the starting count of zero. That division is undefined. State the actual change, from zero to ten.

#practice[
+ The number of seats reserved rose from 80 to 96. Find the increase as a count and a percentage.
+ A rehearsal used to last ninety minutes and now lasts 72 minutes. Find the percentage decrease and the fraction of the old time still used.
+ A pass costs \$24, then \$30, then \$24 again. Compare the percentage changes on the two trips.
+ An audience approval rate goes from $72%$ to $81%$. Find the increase in percentage points and the relative percentage increase.
+ A student says a drop from $50%$ to $40%$ is a decrease of $10%$. State a correct claim about the ten and find the relative change.
+ A club's attendance grows from twenty to 35. A second grows from sixty to ninety. Which club gained more people? Which grew faster relative to its own start?
+ A new show sells zero tickets on its first day and 32 on its second. Explain why a report of a $100%$ increase is mistaken. Give an informative replacement sentence.
][
+ The gain is $96 - 80 = 16$ seats. Divide $16/80 = 1/5 = 20%$ for the increase.
+ The decrease is eighteen minutes. With ninety as the base, $18/90 = 20%$. The new time is $72/90 = 4/5$ of the old time, or $80%$.
+ The six-dollar rise is $6/24 = 25%$. The six-dollar fall is $6/30 = 20%$. The starting price of the second change is higher.
+ Subtract $81 - 72 = 9$ percentage points. Divide nine by the starting 72. That gives $1/8 = 12.5%$ growth in the rate.
+ The rate dropped ten percentage points. Relative to the start the decrease is $10/50 = 20%$. A $10%$ relative decrease from fifty percent would take away only five points.
+ The first gained fifteen people, the second thirty. The second gained more people. Relative gains are $15/20 = 75%$ and $30/60 = 50%$, so the first grew faster relative to its start.
+ The original count is zero, so a percentage change would require dividing 32 by zero. An increase of $100%$ would add the original amount, which is zero. Say “Daily sales rose from zero tickets to 32 tickets.”
]

#let ticket(title,value)=box(width:174pt,height:63pt)[
  #place(left+top,image("../art/percentages-ticket.svg",width:174pt,alt:"A ticket with a gold star."))
  #place(left+horizon,dx:49pt,box(width:113pt,align(center)[
    #text(size:11.3pt,weight:"bold",fill:accent,title)
    #v(2pt)
    #text(size:15pt,weight:"bold",value)
  ]))
]

= Discounts and extra charges

A theater offers a student discount of $25%$ on a \$32 ticket. What goes on the student ticket, \$8 or \$24? Decide what each amount measures.

#plate[
  #grid(columns:2,column-gutter:9pt,ticket([Full price],[\$32]),ticket([Student price],[?]))
][A discount is the amount taken off. What price should replace the question mark on the student ticket?]

One quarter of \$32 is \$8. This is the amount saved. Take \$8 off the full price to find the price paid. The student pays \$24.

#plate[
  #splitbar((3,1),([Pay \$24],[Save \$8]),(ice,gold))
][The discount takes $25%$ of the price. The other $75%$ is still due.]

== Keep the part that remains

We can get the price in one multiplication. A $25%$ discount leaves $100% - 25% = 75%$ of the full price. Multiply by 0.75 to find that remaining amount.
$ 32 times 0.75 = 24 $

The number 0.75 is a *multiplier*. It turns an original price into the reduced price. A discount of $10%$ gives the multiplier 0.90. A discount of $35%$ leaves $65%$, so use 0.65.

#pagebreak(weak:true)
== Add a charge

Another booking costs \$50 before a service charge. The theater adds $8%$ of the booking price. The charge is $0.08 times 50 = 4$ dollars. The customer pays \$54 in all.

#plate[
  #grid(columns:1,row-gutter:7pt,align:left,
    splitbar((100,8),([\$50],[ ]),(ice,gold),w:270pt),
    grid(columns:(250pt,20pt),align:center,[$100%$],[$8%$]))
][The blue section is the original booking. The small gold section extends the bar beyond the original price.]

An increase of $8%$ leaves the full original amount in the price and adds eight hundredths. The new price is $108%$ of the original. Use the multiplier $1 + 0.08 = 1.08$.
$ 50 times 1.08 = 54 $

#worked[Choose the multiplier before the price][
  A costume shop marks a \$64 jacket down by $15%$. The buyer keeps $15%$ as savings and pays the other $85%$. Multiply $64 times 0.85 = 54.40$ dollars. Check that $15%$ of 64 is $6.40 + 3.20 = 9.60$ and that $64 - 9.60 = 54.40$.
]

== A flat fee is a different instruction

“Add \$5” adds the same five dollars to every order. “Add $5%$” depends on the starting price. A five-percent charge equals five dollars only on a \$100 order. On \$60 it is three dollars, while on \$200 it is ten dollars.

#pagebreak(weak:true)
== Decide when to round

This shop rounds the final price to the nearest cent. It rounds an exact half cent up.

#worked[Read the rounding rule][
  A \$9.50 costume piece is marked down by $15%$. The price multiplier is 0.85. The exact price is $9.50 times 0.85 = 8.075$ dollars. The final price rounds to \$8.08.

]

== A different rounding rule

Round the discount first. The saving of $9.50 times 0.15 = 1.425$ dollars rounds up to \$1.43. That larger saving leaves a smaller bill of \$8.07.

Round only when the shop's rule says to.

#practice[
+ A \$40 ticket is discounted by $30%$. Find the saving and the price paid. Check the answer with a multiplier.
+ A group order costs \$72 before a $12.5%$ service charge. Find the charge and the final bill.
+ Write multipliers for a $6%$ decrease, an $18%$ increase and a $2.5%$ decrease. Which produces the smallest result from the same positive starting price?
+ A poster costs \$18.75 and is discounted by $20%$. The checkout rounds the final amount to cents. What should appear on the receipt?
+ Compare a flat \$3 charge with a $6%$ charge on orders of \$30, \$50 and \$80. Which charge is smaller each time?
+ A \$7.50 program is discounted by $15%$. Compute the price if the final price is rounded to cents. Compare it with the result of rounding the discount first. Use the half-cent rule above.
][
+ The saving is $40 times 0.30 = 12$ dollars. The ticket costs $\$40 - \$12 = \$28$. Check using the remaining $70%$. The product $40 times 0.70 = 28$ agrees.
+ One eighth of 72 is nine, giving a \$9 charge. The bill is \$81. A check is $72 times 1.125 = 81$.
+ Keep $94%$, $118%$ and $97.5%$ in turn. The multipliers are 0.94, 1.18 and 0.975. The smallest multiplier, 0.94, gives the smallest result.
+ The buyer pays $80%$. Multiply $18.75 times 0.8 = 15$. The receipt shows \$15.00. The saving is a fifth of the price, or \$3.75.
+ Six percent of \$30 is \$1.80, below \$3. Six percent of \$50 is \$3, a tie. Six percent of \$80 is \$4.80, so the flat charge is smaller on the last order.
+ Multiply $7.50 times 0.85 = 6.375$ and round to \$6.38. The discount alone is $7.50 times 0.15 = 1.125$ dollars, which rounds to \$1.13. Taking \$1.13 from \$7.50 gives \$6.37. The two rules differ by a cent.
]

= One change after another

A costume originally costs \$80. A sign offers $25%$ off. On the last day an extra $20%$ comes off the reduced price. A shopper adds the two labels and expects $45%$ off. What amount is the second discount taken from?

#plate[
  #grid(columns:2,column-gutter:9pt,row-gutter:7pt,align:left+horizon,
    [Start],band(20,20,w:250pt,h:22pt),
    [First sale],band(20,15,b:5,w:250pt,h:22pt),
    [Last day],band(20,12,b:3,w:250pt,h:22pt))
][Each box is \$4. The gold boxes in each sale row show the amount removed at that step. White boxes have already gone.]

#worked[Follow the changing price][
  The first reduction removes $25%$ of \$80, which is \$20. That leaves \$60. Now remove $20%$ of \$60, which is \$12. The new price is \$48.

  The total saving is $\$80 - \$48 = \$32$. Compare this with the original price. The ratio $32/80 = 0.4$ gives a $40%$ discount overall.
]

The second saving of \$12 is $20%$ of the reduced price, but only $15%$ of the original \$80. On the original base the two savings add to $25% + 15% = 40%$.

== Multiply the multipliers

Keep three quarters of the first price, then four fifths of what remains. The final fraction kept is $3/4 times 4/5 = 3/5$. In decimals that calculation becomes
$ 80 times 0.75 times 0.80 = 80 times 0.60 = 48. $

The combined multiplier is $0.75 times 0.80 = 0.60$. It tells us the buyer pays $60%$ of the original. Subtract that from $100%$ to find the combined discount.

#worked[Does the order matter?][
  Start with \$80 and take $20%$ off first. That leaves \$64. A $25%$ reduction now removes \$16 and leaves \$48. The intermediate prices differ, but $0.80 times 0.75$ equals $0.75 times 0.80$. With exact arithmetic the same two percentage multipliers give the same final price in either order.
]

== One rise and one fall

A club has a \$200 prop budget. It increases that budget by $10%$ and later cuts the new amount by $10%$. Is it back to \$200?

#plate[
  #table(columns:3,inset:6pt,align:center+horizon,
    [Step],[Calculation],[Budget],
    [Start],[—],[\$200],
    [Rise],[$200 times 1.10$],[\$220],
    [Fall],[$220 times 0.90$],[\$198])
][The rise added twenty dollars. The fall removed twenty-two dollars. Equal percentages used different amounts as the base.]

The combined multiplier $1.10 times 0.90 = 0.99$ leaves $99%$ of the original budget. The overall decrease is $1%$. At \$200, one percent is exactly the two missing dollars.

#pagebreak(weak:true)
== What repeats?

Start with 400 flyers. Print $20%$ more each week for two weeks. The totals are $400 times 1.2 = 480$ and $480 times 1.2 = 576$. The same multiplier adds eighty flyers first and then 96.

#idea[Read the base each time][
  Multiply the *multipliers* when each change applies to the result of the step before it. You can add shares directly when every share uses the same base and the shares do not overlap.
]

If a discount applies to items only, add delivery last. Otherwise the discount would cover delivery too.

#practice[
+ A \$60 coat is discounted by $20%$, then by $25%$ of the reduced price. Find the final price and the overall discount.
+ Two successive $10%$ discounts apply to a \$100 order. Compare the result with a single $20%$ discount.
+ Attendance rises from 500 by $20%$, then by another $10%$ of the new count. What is the final attendance? What is the overall percentage increase?
+ A prop fund of \$150 falls by $20%$, then rises by $20%$. Check the result by multiplying the two multipliers before using the starting amount.
+ A \$50 order has a $10%$ discount on items only and a \$5 delivery fee. A student adds the fee before taking the discount. Compare both results and explain the difference.
+ A theater uses $30%$ of the original supply of tickets on Monday and $40%$ of the remaining supply on Tuesday. What percentage of the original remains? What if Tuesday's share were $40%$ of the original instead?
][
+ Multiply $60 times 0.8 = 48$ dollars, then $48 times 0.75 = 36$ dollars. The saving of \$24 out of \$60 is $24/60 = 40%$.
+ The first discount leaves \$90. The next removes \$9, leaving \$81. A single $20%$ discount leaves \$80. Two successive reductions of ten percent save \$19, or $19%$ of the original.
+ First $500 times 1.2 = 600$. Then $600 times 1.1 = 660$. The increase of 160 out of 500 is $160/500 = 32%$. The combined multiplier is 1.32.
+ The two multipliers give $0.80 times 1.20 = 0.96$. That leaves $150 times 0.96 = 144$ dollars. Directly, the cut leaves \$120 and the rise adds \$24.
+ Discount the items to \$45, then add \$5 for a total of \$50. The student gets $55 times 0.9 = 49.50$ dollars. The fifty-cent difference is the unintended $10%$ reduction on delivery.
+ After Monday $70%$ remains. Tuesday leaves $60%$ of that, so $0.70 times 0.60 = 0.42$ of the original remains, or $42%$. If both days use shares of the original, the shares used total $30% + 40% = 70%$ and $30%$ remains.
]

= Work backward from a new price

A theater marks a ticket down by $20%$. Its sale price is \$36. What was the original price? A buyer wants to increase \$36 by $20%$ to get back. Before trying it, ask which amount the discount used.

#plate[
  #grid(columns:1,align:center,row-gutter:6pt,
    grid(columns:(240pt,60pt),align:center,[Sale price \$36],[Off]),
    band(5,4,b:1,w:300pt,labels:([?],)*5),
    [Original price $100%$])
][The gold fifth was removed. The remaining four fifths cost \$36. Each fifth is one equal part of the original price.]

Four parts are worth \$36. Each part is worth \$9. Five parts make \$45. This is the original price. Check that twenty percent of \$45 is \$9, leaving \$36 after the discount.

#worked[Why adding $20%$ back goes wrong][
  Twenty percent of \$36 is \$7.20. Adding it back gives \$43.20. The real discount was $20%$ of the *original* \$45. The needed increase from \$36 is $\$9 div \$36 = 25%$.
]

== Undo the multiplier

The sale price is $80%$ of the old price. Going forward, multiply by 0.8. Going backward, divide by 0.8. This is the missing-whole calculation in another form.
$ 36 div 0.8 = 45 $

#pagebreak(weak:true)
== Start from a total with a fee

A group pays \$67.20 including a $12%$ booking fee. The fee is based on the ticket price before fees. How much went toward tickets?

#plate[
  #table(columns:3,inset:6pt,align:center+horizon,
    [Tickets],[Fee],[Full payment],
    [$100%$],[$12%$],[$112%$],
    [?],[?],[\$67.20])
][The amount we know covers 112 parts of a hundred. We want the value of one hundred parts.]

#worked[Recover the ticket price][
  Divide the full payment by the multiplier $1 + 0.12 = 1.12$.
  $ 67.20 div 1.12 = 6720 div 112 = 60 $
  The ticket price was \$60. The fee was \$7.20. Check that $0.12 times 60 = 7.20$ dollars.
]

When a price has increased, the original must be smaller than the new total. A result larger than \$67.20 would signal that you undid the wrong operation.

== Two steps in reverse order

A shop discounts a bag by $25%$, then adds \$3 for wrapping. The final bill is \$30. Find the original price. The wrapping was added last, so take it off first.

#plate[
  #table(columns:3,inset:6pt,align:center+horizon,
    [Original],[Discounted],[With wrap],
    [\$36],[$36 times 0.75 = 27$],[$27 + 3 = 30$],
    [$27 div 0.75 = 36$],[$30 - 3 = 27$],[\$30])
][Read the middle row from left to right. Follow the bottom row from right to left to undo the steps.]

== What information is left?

A shop takes $100%$ off a ticket. The new price is zero dollars, whatever the ticket used to cost. There is no way to recover a unique price from that information because the multiplier is zero.

== Two prices on the same label

A final price can hide the exact amount before rounding. For example, half of \$10.00 is \$5.00 and half of \$9.99 is \$4.995. If the shop rounds an exact half cent up, the displayed price is \$5.00 in both cases. In the problems below use exact amounts unless a rounding rule is given.

#practice[
+ A ticket is \$30 after a $25%$ discount. Draw a four-part bar and find the old price.
+ A bill of \$88 includes a $10%$ charge on the original amount. Find the original amount and the charge.
+ After losing $15%$ of its length, a strip measures 68 centimeters. What was the original length?
+ A club's attendance this week is 276, a $15%$ increase on last week. Find last week's count. Why would subtracting $15%$ of 276 give the wrong value?
+ A costume is reduced by $20%$, then by another $10%$, leaving \$54. Recover the starting price and check each step.
+ A shop discounts a poster by $40%$ and adds \$2 for a tube. You pay \$17. Find the price before the discount. How much of your payment covers just the poster?
+ Half-price tickets round to the nearest cent, with ties rounded up. Give two original prices in whole cents that could lead to a displayed half-price ticket of \$3.25.
][
+ Three quarters cost \$30. Each quarter costs \$10, so four quarters cost \$40.
  #align(center)[#band(4,3,b:1,w:224pt,labels:([\$10],)*4)]
+ The payment is $110%$ of the original. Divide $88 div 1.10 = 80$ dollars. The difference is \$8, which is $10%$ of \$80.
+ The remaining $85%$ measures 68 centimeters. Divide $68 div 0.85 = 80$ centimeters. Check that losing twelve centimeters, or $15%$ of eighty, leaves 68.
+ The new count is $115%$ of the old. Divide $276 div 1.15 = 240$. The gain was 36 people. Taking $15%$ of the new count would subtract 41.4 instead, using the wrong base.
+ Undo the last discount, $54 div 0.9 = 60$. Undo the first, $60 div 0.8 = 75$. The starting price was \$75. Check that $75 times 0.8 = 60$ and $60 times 0.9 = 54$.
+ Remove the fixed tube cost first. The poster itself costs $\$17 - \$2 = \$15$ after the discount. That is $60%$ of the original price. Divide $15 div 0.60 = 25$ dollars.
+ Half of \$6.50 is exactly \$3.25. Half of \$6.49 is \$3.245, which rounds up to \$3.25. Both original prices work.
]

= Combine two groups

Two halls sell tickets for the same production. The studio sells $90%$ of its twenty seats. The main hall sells $50%$ of its eighty seats. A manager takes the average of the two percentages and reports $70%$ of all seats sold. Look at the sizes of the halls before deciding whether this works.

#plate[
  #grid(columns:2,row-gutter:8pt,column-gutter:14pt,align:center+top,
    [Studio],[Main hall],
    seats(18,rows:2,w:137pt),seats(40,rows:8,w:137pt))
][The same dark symbol represents one sold seat in either hall. The main hall has four times as many seats.]

#worked[Return to counts][
  The studio sells $0.90 times 20 = 18$ seats. The main hall sells $0.50 times 80 = 40$. Put the halls together. There are $18 + 40 = 58$ sold seats out of $20 + 80 = 100$. The actual combined rate is $58%$.
]

The combined rate is closer to $50%$ than to $90%$. This makes sense because four out of every five available seats are in the main hall.

#pagebreak(weak:true)
== When does the middle work?

Imagine the same two rates in two equally large halls, with fifty seats in each. The first sells $0.90 times 50 = 45$ seats. The second sells $0.50 times 50 = 25$. Now the total is seventy sales out of a hundred.

#plate[
  #grid(columns:2,column-gutter:9pt,row-gutter:9pt,align:left+horizon,
    [Different sizes],grid(columns:2,column-gutter:6pt,
      splitbar((18,2),([18],[]),(ice,white),w:50pt),splitbar((40,40),([40],[]),(gold,white),w:200pt)),
    [Equal sizes],grid(columns:2,column-gutter:6pt,
      splitbar((45,5),([45],[]),(ice,white),w:125pt),splitbar((25,25),([25],[]),(gold,white),w:125pt)))
][Bar length shows hall capacity. The shaded parts show ticket sales, blue for the first hall and gold for the second. White is unused capacity.]

The middle of the two percentages works when the groups are equally large. If the groups differ, a group with more seats should count more. This gives a *weighted average*. The weight of a group here is its share of all available seats.

#worked[Use the group shares][
  In the original halls, the studio has one fifth of all seats and the main hall has four fifths. Multiply each rate by its own share.
  $ 1/5 times 90% + 4/5 times 50% = 18% + 40% = 58% $
  The first term is the share of *all* seats sold in the studio. The second is the share of *all* seats sold in the main hall.
]

The answer should always lie between the smallest and largest group rates, including an endpoint when the rates agree. Combining groups cannot put more than ninety out of every hundred seats into use here, since even the busier hall sells only ninety per hundred.

#pagebreak(weak:true)
== Find a missing group rate

A third hall with fifty seats brings the combined rate up to $68%$. How many seats did it sell?

#plate[
  #table(columns:3,inset:6pt,align:center+horizon,
    [Space],[Seats],[Sales],
    [First two halls],[100],[58],
    [Third hall],[50],[?],
    [All three],[150],[$0.68 times 150 = 102$])
][The combined rate covers all 150 seats.]

The new hall sold $102 - 58 = 44$ seats. Its higher rate of $44/50 = 88%$ pulled the overall rate up from $58%$ to $68%$.

#practice[
+ A class of 25 sells $80%$ of its 25 tickets. Another group sells $40%$ of 75 tickets. Find the overall percentage sold.
+ Two groups each receive forty invitations. The reply rates are $60%$ and $85%$. Show why the midpoint of the two rates gives the combined reply rate.
+ A shop sells $75%$ of 120 posters and $50%$ of eighty badges. Find the percentage of all items sold. Which rate should the answer be closer to?
+ In two rooms a total of 150 people vote on a song. Exactly $60%$ choose it. In the first room $80%$ of fifty people choose it. What percentage choose it in the second room?
+ Two shows have occupancy rates of $40%$ and $90%$. Someone reports a combined rate of $95%$. Could that be right? Explain without choosing specific hall sizes.
+ Two separate clubs of 24 and 60 members both have $75%$ attendance. Does combining them change the rate? Check by counting.
][
+ The sales counts are $0.8 times 25 = 20$ and $0.4 times 75 = 30$. The total is fifty out of a hundred, or $50%$.
+ The groups have 24 and 34 replies. Together that is $58/80 = 72.5%$. Each group supplies half the invitations. Taking half of each percentage gives $30% + 42.5% = 72.5%$, halfway between the rates.
+ The shop sells ninety posters and forty badges. That gives $130/200 = 65%$. The larger poster group pulls the answer closer to its $75%$ rate.
+ The total choosing the song is $0.60 times 150 = 90$. The first room contributes $0.80 times 50 = 40$. Fifty of the remaining hundred people choose the song, so the second rate is $50%$.
+ Both rates are at most $90%$. Even if both shows reached $90%$, only ninety per hundred seats would be filled overall. Having one lower rate makes the result lower, so $95%$ is impossible.
+ The first club has eighteen members present and the second 45. The combined rate is $63/84 = 3/4 = 75%$. Combining groups with the same rate keeps that rate, even with unequal sizes.
]

#let sectors(parts,colors,s:165pt)={
  let start=-90deg
  let drawing=""
  let pt(theta)=str(110+100*calc.cos(theta))+" "+str(110+100*calc.sin(theta))
  for (i,k) in parts.enumerate(){
    let finish=start+k*3.6deg
    let big=if k>50{"1"}else{"0"}
    drawing+="<path d='M110 110L"+pt(start)+"A100 100 0 "+big+" 1 "+pt(finish)+"Z' fill='"+colors.at(i)+"' stroke='#18343d' stroke-width='2.2'/>"
    start=finish
  }
  let svg="<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 220 220'>"+drawing+"<circle cx='110' cy='110' r='3.2' fill='#18343d'/></svg>"
  image(bytes(svg),format:"svg",width:s,alt:"Pie chart with "+str(parts.len())+" slices. Percentage shares clockwise from the top are "+parts.map(v=>str(calc.round(v,digits:1))).join(", ")+".")
}
#let menu=(( "#b2deda","#f2ce8b","#f0b696","#d6c5e5" ))
#let keycard(entries,colors:menu)={
  let data=()
  for (i,e) in entries.enumerate(){
    data+=(rect(width:13pt,height:13pt,stroke:.7pt+ink,fill:rgb(colors.at(i))),e)
  }
  grid(columns:2,column-gutter:7pt,row-gutter:9pt,align:left+horizon,..data)
}

= Read the audience chart

A theater asks forty visitors how they arrived. Each visitor chooses exactly one answer. The results are drawn in a circle, with one slice for each way of traveling. This is a *pie chart*.

#plate[
  #grid(columns:2,column-gutter:12pt,align:left+horizon,
    sectors((50,25,15,10),menu,s:176pt),
    keycard(([Walk $50%$],[Bus $25%$],[Bike $15%$],[Car $10%$])))
][Start at the top and travel clockwise. The right half shows walking. The next quarter shows the bus. The two smaller slices complete the circle.]

== Check the whole

Add the percentages. They make $50% + 25% + 15% + 10% = 100%$. Every person is counted once, so all forty people should appear in the slices.

#worked[Find the actual visitors][
  Half of forty is twenty walkers. A quarter of forty is ten bus riders. Ten percent is four car riders. For the bikes, $0.15 times 40 = 6$ people. Check $20 + 10 + 6 + 4 = 40$.
]

A pie chart shows the size of each part relative to a whole. Without the total of forty people, we could still tell twice as many visitors walked as came by bus. The counts would be unknown.

== Draw slices by angle

A full turn around the center of a circle measures 360 degrees, written $360 degree$. The angle occupied by a slice is the same fraction of the turn as the percentage of the whole. A half turn is $180 degree$. A quarter turn is $90 degree$.

#plate[
  #table(columns:4,inset:6pt,align:center+horizon,
    [Travel],[People],[Share],[Angle],
    [Walk],[20],[$50%$],[$180 degree$],
    [Bus],[10],[$25%$],[$90 degree$],
    [Bike],[6],[$15%$],[$54 degree$],
    [Car],[4],[$10%$],[$36 degree$])
][Multiply each decimal share by 360. For the bike slice, $0.15 times 360 = 54$ degrees. The four angles add to a full turn.]

To draw the chart, mark a center and draw a circle. Draw a line from the center to the top. Place a protractor with its midpoint at the center and its zero line along this radius. Measure the first angle clockwise and mark the endpoint. Draw a second radius to that mark. Start the next angle from this new radius. The last slice should close the circle. For a slice over $180 degree$, mark a half turn first. Then measure the remaining angle.

#pagebreak(weak:true)
== Two charts, two totals

A second survey asks eighty visitors. Only $40%$ walk. Has the number of walkers fallen?

#plate[
  #grid(columns:2,column-gutter:15pt,row-gutter:6pt,align:center,
    sectors((50,50),menu,s:117pt),sectors((40,60),menu,s:117pt),
    [40 visitors],[80 visitors])
][Blue shows walkers in each survey. The circles have the same printed size. Read the totals under them.]

The first group has $0.50 times 40 = 20$ walkers. The second has $0.40 times 80 = 32$. The walking share is lower in the second survey and the number of walkers is higher. Each circle stands for a different number of visitors.

== More than one choice

Another survey asks which shows people like. Visitors can tick any number of boxes. Of forty visitors, 28 tick comedy and twenty tick musicals. Those are $70%$ and $50%$ of the visitors. The percentages total $120%$ because some people must have ticked both.

#plate[
  #grid(columns:2,align:left+horizon,column-gutter:8pt,row-gutter:6pt,
    [Comedy],band(10,7,w:218pt,h:20pt),
    [Musicals],band(10,5,w:218pt,h:20pt))
][Each bar has its own full length of forty visitors. Separate bars can show overlapping choices without trying to fit both inside one circle.]

Asking for *one favorite* gives separate groups. Asking for *all favorites* can count a visitor several times.

#practice[
+ A pie chart represents sixty people. A slice covers $35%$ of the circle. Find the number of people and the angle of that slice.
+ A show has three groups of ticket holders, with each person in one group. Adults make up $55%$, students $30%$ and children the rest. Find the remaining percentage and all three angles.
+ A slice measures $72 degree$. What percentage of a full turn is this? How many people does it represent in a survey of 150?
+ A chart says $30%$ of fifty visitors came by bus. A second chart says $25%$ of eighty came by bus. Which group has the larger number of bus riders?
+ Forty people answer a question with two possible choices. Twenty-six choose A, 21 choose B and everyone chooses at least one. How many choose both? Would the two percentages fit into one pie chart of people?
+ A theater reports that $80%$ of the twenty people who returned a postcard liked the music. A poster says “$80%$ of all 200 visitors liked the music.” What count is known? Write a statement using the right whole.
][
+ Multiply $0.35 times 60 = 21$ people. Multiply the same fraction by 360 for $0.35 times 360 = 126$ degrees.
+ The remaining share is $100% - 55% - 30% = 15%$. Multiply each share by 360. The angles are $198 degree$, $108 degree$ and $54 degree$. Their sum is $360 degree$.
+ Divide $72/360 = 1/5 = 20%$. One fifth of 150 gives thirty people.
+ The first count is $0.30 times 50 = 15$. The second is $0.25 times 80 = 20$. The second group has more bus riders despite the smaller percentage.
+ The two counts total 47. Forty distinct people are included, so seven have been counted twice. Those seven chose both. The shares $26/40 = 65%$ and $21/40 = 52.5%$ total $117.5%$. A pie chart would need separate slices for A only, B only and both.
+ The known count is $0.80 times 20 = 16$. We have no replies from the other 180 visitors. Say “Sixteen of the twenty postcard respondents liked the music.” The poster used all 200 visitors as its base.
]

= When a percentage is rounded

A theater surveys thirty visitors. Eleven choose the afternoon show. A sign reports $37%$. A student multiplies $0.37 times 30$ and gets 11.1 people. Where did that tenth of a person come from?

#plate[
  #grid(columns:1,align:center,row-gutter:6pt,
    band(30,11,w:300pt,h:29pt),
    [Eleven choices out of thirty])
][Each narrow box counts one person. The first eleven cover a little more than a third of the whole.]

#worked[Keep the fraction until the end][
  The exact fraction is $11/30$. Multiply the fraction by 100 to count hundredths. The result is $110/3 = 36 thin frac(2,3)$. The exact percentage is $36 thin frac(2,3)%$. Rounded to the nearest whole percent this becomes $37%$.
]

The displayed percentage is a convenient estimate. Multiplying an estimate by the original total can give a non-integer. If you know the actual counts, use them for further calculations.

== Why the displayed shares can miss 100

Suppose three answers get ten votes each out of thirty. Each share is exactly one third. Round each percentage to the nearest whole percent. The display reads $33%$, $33%$ and $33%$. The sum is $99%$. The missing point comes from three small rounding changes. All thirty votes are present.

== Work out what a label permits

For nonnegative values in these problems, an exact halfway point rounds up. If a display says $37%$ to the nearest whole percent, the exact value is at least $36.5%$ and below $37.5%$. The lower tie rounds to 37. The upper tie rounds to 38.

#plate[
  #grid(columns:1,align:center+horizon,row-gutter:4pt,
    grid(columns:(95pt,)*3,align:center,[Included],[],[Excluded]),
    image(bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 404 29'><path d='M12 14H392' stroke='#127063' stroke-width='4'/><path d='M202 5V23' stroke='#173237' stroke-width='2'/><circle cx='12' cy='14' r='9' fill='#173237'/><circle cx='392' cy='14' r='9' fill='white' stroke='#173237' stroke-width='3'/></svg>"),format:"svg",width:202pt,alt:"A number line from 36.5 percent inclusive to 37.5 percent exclusive, with 37 percent at the middle."),
    grid(columns:(95pt,)*3,align:center,[$36.5%$],[$37%$],[$37.5%$]))
][The filled circle includes the left endpoint. The open circle leaves out the right endpoint. Every value inside the interval rounds to $37%$.]

#worked[Could more than one count fit?][
  Suppose the survey had 200 visitors. The lower limit for a $37%$ label is $0.365 times 200 = 73$ people. The upper limit is $0.375 times 200 = 75$ people, but 75 is excluded. Both 73 and 74 fit the display. Their exact rates are $36.5%$ and $37%$.
]

For thirty visitors the limits are $0.365 times 30 = 10.95$ and $0.375 times 30 = 11.25$. Only eleven people fit. Sometimes a rounded percentage and a known total recover a unique count. Sometimes they allow several.

== A target requires a different decision

A club wants at least $80%$ of its 47 members to vote. The product $0.8 times 47 = 37.6$. No one can cast six tenths of a vote. The minimum whole count reaching the target is 38.

#plate[
  #table(columns:3,inset:6pt,align:center+horizon,
    [Votes],[Fraction],[Compare with $80%$],
    [37],[$37/47$],[Below],
    [38],[$38/47$],[Above])
][The exact threshold lies between the two counts. Thirty-seven falls short and thirty-eight clears it.]

When a rule says *at least*, go up to the next whole count if the threshold is fractional. For *at most*, stay at or below the threshold. A display rounded to the nearest percent can hide a small shortfall. Decide using the exact numbers.

#practice[
+ Seven of twelve voters choose comedy. Give the percentage to the nearest whole percent. Why does multiplying the displayed value by twelve give only an estimate?
+ A pie chart shows three shares of $17%$, $17%$ and $67%$. Could they come from counts of one, one and four out of six? Check each share and their rounded sum.
+ A result is displayed as $42%$ to the nearest whole percent. Which exact values fit, $41.49%$, $41.5%$, $42.2%$ or $42.5%$?
+ A survey has 400 replies. A choice gets $42%$ to the nearest whole percent. Find the smallest and largest possible counts.
+ A hall with 83 seats wants to sell at least $65%$. Find the minimum number. If at most $15%$ can be given away, find the maximum number of free tickets.
+ A club needs at least $75%$ of 300 votes. It receives 224. What will the nearest-whole-percent display show? Has it met the rule?
][
+ Divide seven by twelve and multiply by 100 to get $58 thin frac(1,3)$. The rate rounds to $58%$. The displayed result gives $0.58 times 12 = 6.96$. Rounding dropped a third of a percentage point.
+ Each sixth is $16 thin frac(2,3)%$, which rounds to $17%$. Four sixths is $66 thin frac(2,3)%$, rounded to $67%$. The rounded sum is $101%$. The original fractions total exactly one.
+ The lower endpoint is included and the upper is excluded. The values $41.5%$ and $42.2%$ fit. The lower value $41.49%$ rounds to $41%$ and the upper tie $42.5%$ rounds to $43%$.
+ The lower limit is $0.415 times 400 = 166$ replies, included. The upper limit is $0.425 times 400 = 170$, excluded. The whole counts run from 166 through 169.
+ For sales, $0.65 times 83 = 53.95$. At least 54 seats must sell. For free tickets, $0.15 times 83 = 12.45$. The largest allowed whole count is twelve.
+ The actual rate is $224/300 = 74 thin frac(2,3)%$. The display says $75%$. The exact target is $0.75 times 300 = 225$ votes, so 224 misses by one vote.
]

= Open the matinee

The theater is opening an afternoon performance, a matinee. Its lower level has 180 seats and its balcony has 120. The box office wants to sell at least $85%$ of all seats and keep at least \$3,500 after a booking service takes its fee. The two conditions must both be met.

#plate[
  #grid(columns:2,align:center+top,column-gutter:14pt,row-gutter:5pt,
    [Lower level],[Balcony],
    seats(144,cols:18,rows:10,w:184pt),seats(90,cols:12,rows:10,w:124pt))
][Dark seats have sold. Each row of the lower level holds eighteen people. Each balcony row holds twelve.]

== The morning record

The lower level is $80%$ sold and the balcony is $75%$ sold. Every ticket is for a separate seat. A third of all tickets sold by morning are student tickets. Everyone else pays full price. There are no complimentary tickets.

#worked[Check one row of the account][
  One tenth of the lower level is eighteen seats, so $80%$ is eight lots of eighteen. The lower level has sold 144 tickets. There are $180 - 144 = 36$ seats left there. This matches the last two pale rows in the plan.
]

An assistant reports the overall occupancy as $77.5%$, the midpoint of the two levels' percentages. Test the report using the counts in the plan.

== The price rules

A full ticket costs \$16. A student ticket has a $25%$ discount. The booking service collects $5%$ of the total money paid for tickets. The theater keeps the other $95%$. In this project there are no other charges. Compute the fee on the combined ticket income.

#plate[
  #grid(columns:2,column-gutter:9pt,ticket([Full price],[\$16]),ticket([Student],[25% off]))
][The student discount changes what the customer pays. The booking fee changes how much of that payment reaches the theater.]

#worked[Track one full ticket][
  Five percent of \$16 is \$0.80, so the theater's share of one full sale is \$15.20. We can check with $16 times 0.95 = 15.20$. Since the same fee rate applies to every ticket, multiplying all sales by 0.95 gives the same total as adding the theater's share from each sale.
]

== The afternoon choice

Two school groups might buy more student tickets. One group has 21 students and the other has 22. At most one group will come. Every student needs one of the unsold seats. There will be no other sales and no changes to the morning tickets.

Which group, if either, would bring the performance up to *both* targets? Make a table with one row per choice. Record the total tickets sold, percentage sold, customer payments and theater income after the fee. Keep cents in the calculations.

#pagebreak(weak:true)
== How close is close enough?

The theater rounds its income after the fee to the nearest dollar on a public sign. Could a display of \$3,500 hide a shortfall? Use exact amounts for the target.

#plate[
  #table(columns:3,align:center+horizon,inset:6pt,
    [Decision],[Use this number],[Target],
    [Seat count],[Tickets sold],[$85%$ of seats],
    [Income],[After the fee],[\$3,500])
][Use the total of both levels for the first decision. Use ticket payments after the fee for the second.]

== Design the closing slide

For the larger group, show the full-price sales, student sales and empty seats. Together the categories cover the whole hall. Use a pie chart or draw a single bar. Check the percentages and explain the decision in a sentence the theater staff could act on.

If you label a slice with a rounded percentage, use the original count to draw the angle. One seat out of 300 takes $360 div 300 = 1.2$ degrees of a full turn. Multiplying the seat count by 1.2 gives each slice angle directly.

== Compare with an earlier show

Use last year's sales and the hall's capacity as two different bases.

#worked[Try the comparison on a smaller hall][
  Imagine a 200-seat hall that sold 120 seats last year and 126 this year. The extra six are $6/120 = 5%$ of the old sales. The share of seats sold went from $120/200 = 60%$ to $126/200 = 63%$, a gain of three percentage points.

  The same six tickets create both changes. The first calculation compares with last year's sales. The second uses the hall's full capacity.
]

#practice[
+ Find the morning ticket count for each level and the whole theater. Calculate the combined percentage sold. Explain why the assistant's midpoint misses.
+ How many more sales are needed for $85%$ occupancy? Would either group be too large for the remaining seats on the lower level?
+ Find the student price. Count the morning student and full-price sales. Calculate the morning ticket payments and the theater's share.
+ For each possible group, calculate the new number sold and the new ticket payments. Subtract the booking fee. Which targets are met? What could the rounded public display hide?
+ Ignore the two offered sizes for a moment. Starting from the morning figures, how many additional student tickets at minimum would meet the income target? Verify the count on either side of the threshold.
+ For the group of 22, find the fractions of all seats in each of the three display categories. Give the percentages to one decimal place and the exact slice angles for a pie chart.
+ Last year's matinee sold 240 tickets in the same hall. Compare the new count with the group of 22 to last year's count. Give the percentage change in ticket sales and the change in occupancy in percentage points. Round each to one decimal place and recommend a group.
][
+ The lower level sells $0.8 times 180 = 144$ seats. The balcony sells $0.75 times 120 = 90$. In total 234 of 300 seats have sold. The combined share is $234/300 = 78%$. The larger level has the higher rate and carries more weight. The midpoint would treat both levels as equally large.
+ The target is $0.85 times 300 = 255$ seats. Another $255 - 234 = 21$ sales are needed. The lower level has 36 seats left, so either group can sit there.
+ A quarter of \$16 is \$4, so the student price is \$12. One third of 234 is 78 student tickets. The remaining 156 are full price. Customers pay $78 times 12 + 156 times 16 = 936 + 2496 = 3432$ dollars. The theater keeps $3432 times 0.95 = 3260.40$ dollars after the \$171.60 fee.
+ Add $21 times 12 = 252$ or $22 times 12 = 264$ dollars to \$3,432. Subtract the $5%$ fees of \$184.20 and \$184.80 respectively.
  #align(center)[#table(columns:5,inset:4pt,align:center+horizon,
    [Group],[Sold],[Share],[Paid],[After fee],
    [21],[255],[$85%$],[\$3,684],[\$3,499.80],
    [22],[256],[$85 thin frac(1,3)%$],[\$3,696],[\$3,511.20])]
  Both meet the seat target. The first misses the income target by twenty cents even though the sign would say \$3,500. Only the larger group meets both targets.
+ The income gap is $3500 - 3260.40 = 239.60$ dollars. Each student contributes $12 times 0.95 = 11.40$ dollars after the fee. Twenty-one tickets provide $21 times 11.40 = 239.40$ dollars, twenty cents short of the gap. Twenty-two give \$250.80. Since each ticket adds the same positive amount, 22 is the minimum.
+ #block(breakable:false)[There are 156 full-price sales, $78 + 22 = 100$ students and $300 - 256 = 44$ empty seats. The shares are $156/300 = 52.0%$, $100/300 approx 33.3%$ and $44/300 approx 14.7%$. Multiply the exact fractions by 360 for angles of $187.2 degree$, $120 degree$ and $52.8 degree$. They add to $360 degree$.
  #align(center)[#grid(columns:2,column-gutter:9pt,align:left+horizon,
    sectors((52,100/3,44/3),menu,s:152pt),keycard(([Full price, 156],[Student, 100],[Empty, 44])))]]
+ There are $256 - 240 = 16$ extra sales. The relative increase is $16/240 = 1/15 approx 6.7%$. Last year's occupancy was $240/300 = 80%$. This year it is $256/300 approx 85.3%$, up about 5.3 percentage points. Accept the group of 22. It fits the hall and meets both the occupancy and income targets.
]
