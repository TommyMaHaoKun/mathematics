#import "../press.typ": *
#show: course.with("decimals", 9, 12, [Two runners finish in 12.08 and 12.8 seconds. How close was the race?])
#start[You can use place value in whole numbers, calculate with all four operations and read fractions such as one tenth.][You will measure and compare decimals, calculate with them, decide when to round and check the results of a sports day.]

#let pine=rgb("#278071")
#let mist=rgb("#cce2e3")
#let gold=rgb("#f3d39c")
#let blush=rgb("#efad85")
#let blank=box(rect(width:13pt,height:13pt,stroke:1pt+rust,radius:2pt))
#let strip(n,a:0,b:0,w:262pt,h:23pt,flip:false) = box(table(columns:n,inset:0pt,
  stroke:.8pt+ink,fill:(x,y)=>if x < a{if flip{gold}else{pine}}else if x < a+b{if flip{pine}else{gold}}else{white},
  ..range(n).map(i=>box(width:w/n,height:h))))
#let field(a,b:0,side:12pt) = box(table(columns:10,inset:0pt,
  stroke:.6pt+ink,fill:(x,y)=>if 10*y+x < a{pine}else if 10*y+x < a+b{gold}else{white},
  ..range(100).map(i=>box(width:side,height:side))))
#let chart(values,whole:1,f:3) = {
  let heads=([Hundreds],[Tens],[Ones],[$.$],[Tenths],[Hundredths],[Thousandths])
  let labels=heads.slice(3 - whole,4+f)
  set text(size:if whole+f>4 {11.6pt}else{12.5pt})
  table(columns:whole+f+1,align:center+horizon,inset:(x:5pt,y:5pt),
    fill:(x,y)=>if x==whole {gold}else if y==0{wash},
    ..labels,..values.map(s=>s.clusters()).flatten())
}
#let track(labels,marks:(),w:302pt) = {
  let n=labels.len() - 1
  let body=""
  for i in range(n+1){
    let x=str(50+1000*i/n)
    let y=if i in (0,n){"8"}else{"22"}
    body+="<path d='M"+x+" "+y+"V78' stroke='#20404b' stroke-width='4'/>"
    if i in marks{
      body+="<circle cx='"+x+"' cy='44' r='17' fill='#ab4727' stroke='white' stroke-width='3'/>"
    }
  }
  let axis="<path d='M50 44H1050' stroke='#20404b' stroke-width='4'/>"
  let s="<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 1100 85'>"+axis+body+"</svg>"
  grid(columns:1,align:center,row-gutter:3pt,image(bytes(s),format:"svg",width:1.1*w,alt:"A number line with "+str(n)+" equal intervals. Marked positions read "+marks.map(i=>if labels.at(i)=="" {str(i)+" steps after "+labels.first()} else {labels.at(i)}).join(", ")+"."),
    grid(columns:(w/n,)*(n+1),align:center+horizon,..labels.map(x=>text(size:12.2pt,x))))
}

= A jump shorter than a meter

A jumper starts at the white board and lands in the sand. The tape along the pit shows one meter from the first tall mark to the last. Count the equal spaces between the tall marks.

#plate[
  #image("../art/decimals-jump.svg",width:98%,alt:"A one-meter jumping pit scale. The measured distance covers seven of ten equal intervals.")
][The dotted lines show the start and the measured landing point. Ignore the short ticks for now.]

== Give each space a name

There are ten long spaces in a meter. Each is *one tenth of a meter*. The colored length covers seven long spaces, so the jump measures seven tenths of a meter. Write this as $7/10$ meter or *0.7 meter*.

#plate[
  #strip(10,a:7)
][Seven filled parts in a row of ten show 0.7 of a whole.]

#worked[Read the point][
  The small dot between 0 and 7 is the *decimal point*. The 0 tells how many whole meters the jump covers. The first place to the right of the point counts tenths. The 7 tells us to count seven tenths. Say “zero point seven” or “seven tenths.”
]

Both names refer to the same length. The decimal point lets us keep using place value even when our units get smaller than one.

== Where does 0.7 go?

Draw a line from 0 to 1. Split it into ten equal spaces. Place a finger on 0. Move one space for each tenth. Stop when you reach the seventh landing.

#plate[
  #track(("0","0.1","0.2","0.3","0.4","0.5","0.6","0.7","0.8","0.9","1"),marks:(7,))
][Count the spaces from zero. Halfway is five tenths, or 0.5.]

The point 0.7 lies between 0.6 and 0.8. It needs three more tenths to reach 1. When the tenth space fills, all ten tenths make one whole.
$ 10/10 = 1.0 = 1 $

== Keep going after one

The next jumper passes the one-meter mark and lands four tenths of a meter farther. How long is this jump?

#plate[
  #grid(columns:2,column-gutter:8pt,strip(10,a:10,w:146pt),strip(10,a:4,w:146pt))
][One full meter and four tenths of the next meter make fourteen tenths.]

#worked[Place value on both sides][
  Write 1 for the whole meter, a point and 4 for the tenths. The jump measures 1.4 meters.
  $ 1.4 = 1 + 4/10 = 14/10 $
]

Do not read 1.4 as fourteen meters. Look at the digit in the ones place, just left of the decimal point. A length of fourteen meters would need fourteen full tape lengths.

== Try a paper ruler

Make a strip with ten equal boxes. Label the left end 0 and the right end 1. Draw a second strip of the same length and tape it to the first. Label the far end 2. Use this ruler for the next questions.

#practice[
+ Mark 0.3 and 0.9 on your ruler. How many tenths separate them?
+ Write two tenths, ten tenths and seventeen tenths as decimals.
+ What do the two digits 2 mean in 2.2 meters? How many tenths of a meter is that?
+ A toy moves from 0.8 to 1.3. Count the spaces and give the distance as a decimal.
+ Which jump is longer, 0.9 meter or 1.1 meters? By how many tenths of a meter?
+ A sign reads “one meter and three tenths.” Jo writes 1.03. Point to the place where the 3 belongs and correct Jo's number.
][
+ The marks are three and nine spaces from zero. Count six intervals between them. The distance is six tenths.
+ Two tenths is 0.2. Ten tenths make one whole, or 1.0. Seventeen tenths make one whole and seven more tenths, or 1.7.
+ The first 2 counts whole meters. The second counts tenths of a meter. Two wholes give twenty tenths. Two more make 22 tenths.
+ Land on 0.9, 1.0, 1.1, 1.2 and 1.3. That is five steps of one tenth, a distance of 0.5.
+ The second jump covers eleven tenths. The first covers nine tenths. The second is longer by two tenths.
+ Three tenths needs the 3 in the first place after the point. Write 1.3. In 1.03 the digit in the tenths place would be zero.
]

= Zoom in on one tenth

A runner's watch shows 12.08 seconds. Another shows 12.8. Does the zero after the point make a difference? To read the watches, make a model of one second.

#plate[
  #grid(columns:2,column-gutter:19pt,row-gutter:6pt,align:center,
    field(10),field(8),
    [One tenth],[Eight hundredths])
][Each square grid stands for one second. Every row is a tenth of a second. Ten little squares fit in one row.]

== A tenth of a tenth

There are ten rows of ten squares. All 100 squares together make one. A single square is one *hundredth*, written 0.01. One full row is ten hundredths, or 0.10. The same row is also 0.1.

#worked[Read the watches][
  The runners both used twelve whole seconds. In 12.08 the 0 shows zero tenths and the 8 shows eight hundredths. In 12.8 the 8 shows eight tenths, or eighty hundredths. The first time is shorter.
]

Read 12.08 aloud as “twelve point zero eight” or “twelve and eight hundredths.” Say the digits one by one after the point. You can hear the place held by zero.

== Thousands of tiny steps

If each hundredth is split into ten equal pieces, the whole has a thousand pieces. Each tiny piece is one *thousandth*, written 0.001.

#plate[
  #grid(columns:3,column-gutter:13pt,align:center+horizon,
    field(1,side:10pt),[$arrow.r$],strip(10,a:3,w:140pt,h:41pt))
][Magnify just the one shaded square on the left. The three shaded pieces on the right show 0.003 of the original whole.]

Read 0.003 as three thousandths. It takes ten thousandths to make a hundredth, ten hundredths to make a tenth and ten tenths to make one. The same ten-for-one pattern also links ones, tens and hundreds.

#plate[
  #chart(("12.080","12.800"," 3.405"),whole:2)
][Keep the point between the ones and tenths. A digit one place to the left counts units ten times as large.]

#worked[Build 3.405][
  Start with three ones. Add four tenths, no hundredths and five thousandths.
  $ 3.405 = 3 + 4/10 + 5/1000 $
  The zero holds the hundredths place. If you took it away the 5 would move left into hundredths, making a larger number.
]

== When can a zero go?

Look at 0.4, 0.40 and 0.400. Four tenths, forty hundredths and four hundred thousandths fill the same length. Each time you use a smaller unit, you get ten times as many pieces.

#plate[
  #grid(columns:2,column-gutter:10pt,row-gutter:9pt,align:left+horizon,
    [0.4],strip(10,a:4,w:210pt),
    [0.40],strip(100,a:40,w:210pt))
][Both rows end at the same point. The lower row is marked in hundredths.]

#idea[Look to the right of the point][
  You can write or remove zeros at the *end* of the decimal part without changing the value. A zero between nonzero digits holds a place. Compare 2.05 with 2.5 to see why that matters.
]

Do not drop a zero at the end of a whole number. In 40 the 4 counts tens. In 4 the 4 counts ones.

#practice[
+ Write six hundredths and six thousandths as decimals. How many thousandths are in six hundredths?
+ Name the value of each 5 in 5.505.
+ Which name the same number as 1.2? Try 1.02, 1.20, 1.200 and 1.002.
+ Draw or describe 0.37 on a hundred-square grid. How many squares would show 0.73?
+ Write the number with nine ones, two tenths, no hundredths and seven thousandths. Express it as a sum.
+ A student removes both zeros from 3.060 and writes 3.6. Which zero could be removed? How many hundredths follow the 3 in each number?
][
+ Six hundredths is 0.06. Six thousandths is 0.006. Each hundredth contains ten thousandths, so 0.06 is sixty thousandths.
+ The first 5 counts five ones. The next 5 is worth five tenths, or 0.5. The last is worth five thousandths, or 0.005.
+ Both 1.20 and 1.200 keep two tenths and add only empty places to the right. The other choices have zero tenths and a smaller part after the whole.
+ Fill three complete rows and seven squares of the next. That gives 37 of 100. For 0.73, fill seven rows and three more squares, making 73.
  #align(center)[#grid(columns:2,column-gutter:16pt,field(37,side:8pt),field(73,side:8pt))]
+ The number is 9.207. The sum $9 + 2/10 + 7/1000$ gives the same value. The zero holds the hundredths place.
+ Only the final zero can go. The number 3.060 is 3.06, with six hundredths after the whole part. In 3.6 there are sixty hundredths after the whole part.
]

= Decide which is greater

Two jumpers reach 2.9 meters and 2.14 meters. Nina looks at 9 and 14 and says the second jump wins. What would a ruler show?

#plate[
  #grid(columns:2,column-gutter:18pt,row-gutter:7pt,align:center,
    field(90,side:11pt),field(14,side:11pt),
    [0.90 more],[0.14 more])
][Both jumpers went two full meters. The grids show only the extra lengths in hundredths of a meter.]

Nina compared nine tenths with fourteen hundredths as if the parts were the same size. Nine tenths is ninety hundredths. Now the comparison is $2.90 > 2.14$.

== Find the first place that differs

#plate[
  #chart(("3.507","3.570","3.509"))
][Read from left to right. In all three numbers the ones and tenths agree.]

Which is greatest? In the hundredths place 3.570 has a 7 and both other numbers have a 0. That makes 3.570 greatest. To compare the remaining pair, use thousandths. Nine is greater than seven.
$ 3.507 < 3.509 < 3.570 $

#pagebreak(weak:true)
Why can we stop at the first different place? Write one more digit after 3.50. The largest number you can make is 3.509. Nine thousandths fall short of the hundredth needed to reach 3.510.

== Zoom in again

The line below runs from 2.10 to 2.20. Ten equal steps fill this tenth. Each step is one hundredth.

#plate[
  #track(("2.10","","2.12","","2.14","","2.16","","2.18","","2.20"),marks:(4,5))
][The two marked neighbors are 2.14 and 2.15. Some ticks have no printed label.]

Enlarge the space between those neighbors. The new line goes from 2.140 to 2.150. Each of its ten equal steps is now one thousandth.

#plate[
  #track(("2.140","","","","","2.145","","","","","2.150"),marks:(5,))
][Five steps from either end bring you to 2.145.]

#worked[Find a number between][
  Is there a number strictly between 2.14 and 2.15? Yes. The mark 2.145 is greater than 2.140 and less than 2.150. So is 2.141. Even neighboring hundredths have numbers between them.
]

== You can always make a smaller step

For 0.307 and 0.308, mark ten equal parts of the gap. Each is one ten-thousandth, written 0.0001. A point such as 0.3071 lies inside the gap. No matter how fine the marks, you can always split a space into tenths again.

#idea[Value and precision][
  The numbers 2.1 and 2.10 are equal. If a sports official records all jumps to the nearest hundredth of a meter, writing 2.10 keeps the same number of places on every result.
]

#practice[
+ Compare 0.62 and 0.7 using hundredths. Which is greater?
+ Put 4.105, 4.15, 4.051 and 4.5 in order from smallest to greatest.
+ A scale reads 1.009 kilograms. Is it below, above or equal to 1.01 kilograms? Explain using thousandths.
+ Draw a line from 0.4 to 0.5 with ten equal intervals. Mark 0.46 and the halfway point.
+ Give three different decimals strictly between 5.3 and 5.31. Explain how you found them.
+ Find the smallest number you can make by using 0, 3, 6 and 9 once each, with one digit before the point and three after it. Make the largest too.
][
+ Write 0.7 as 0.70. Seventy hundredths are more than sixty-two, so $0.7 > 0.62$.
+ In thousandths after the four ones, the counts are 105, 150, 51 and 500. Order the counts to get $4.051 < 4.105 < 4.15 < 4.5$.
+ The second reading is 1.010. Nine thousandths beyond 1 is less than ten thousandths beyond 1. The first reading is smaller by one thousandth of a kilogram.
+ Each interval is one hundredth. From 0.40 take six steps to 0.46. The halfway mark is the fifth step, at 0.45.
  #align(center)[#track(("0.40","","","","","0.45","0.46","","","","0.50"),marks:(5,6),w:266pt)]
+ The ends are 5.300 and 5.310. The thousandths between them include 5.301, 5.305 and 5.309. Any three of the nine inner marks work.
+ The first digit matters most. Use zero ones for the least, then the remaining digits in increasing order, giving 0.369. For the greatest use nine ones and the remaining digits in decreasing order, giving 9.630.
]

= The nearest mark

A coach measures a throw at 6.37 meters. The results board has space for only one digit after the point. Which tenth should she display, 6.3 or 6.4?

#plate[
  #track(("6.30","","","","","6.35","","6.37","","","6.40"),marks:(7,))
][The throw is seven hundredth-steps past 6.30 and three short of 6.40. It is closer to 6.4.]

To *round* is to choose a nearby value at a given place. The throw measures about 6.4 meters to the nearest tenth. The sign $approx$ means “is approximately equal to.” We can write $6.37 approx 6.4$.

== Find the halfway point

Between 6.3 and 6.4 the halfway point is 6.35. All throws above that point and below 6.4 round to 6.4. All throws below that point and above 6.3 round to 6.3.

What happens at 6.35 exactly? The two distances match. For nonnegative numbers in this book, choose the larger neighbor when there is a tie. With this rule, 6.35 rounds to 6.4.

#worked[To the nearest hundredth][
  Round 2.643 to the nearest hundredth. Find the neighboring hundredths first. They are 2.64 and 2.65. Their midpoint is 2.645. Since 2.643 is below the midpoint, the nearer hundredth is 2.64.
]

#pagebreak(weak:true)
== A shorter method

Look one digit to the right of your target place. For 0 to 4, keep the target digit. For 5 to 9, round up to the next mark. Leave off the digits after the target place.

#plate[
  #table(columns:3,inset:6pt, [Number],[Round to],[Result],
    [8.142],[Tenths],[8.1],
    [8.142],[Hundredths],[8.14],
    [8.152],[Tenths],[8.2],
    [8.952],[Tenths],[9.0])
][The target place matters. Read only one place to its right to decide which neighbor to use.]

For 8.952 the neighboring tenths are 8.9 and 9.0. The halfway point is 8.95. When nine tenths increases to ten tenths, it makes a new one. Keep the 0 in 9.0 to show you rounded to tenths.

== Round from the original number

#worked[An extra step changes the answer][
  Round 5.249 to the nearest tenth. The hundredths digit is 4, so the result is 5.2.

  Suppose you first rounded to 5.25. That new number is a tie between 5.2 and 5.3. Rounding it again would give 5.3. But 5.249 is below the midpoint. Return to the original measurement for each new rounding job.
]

#pagebreak(weak:true)
== What could the original be?

A board shows 7.2 seconds to the nearest tenth. The true recorded time might be 7.19 or 7.22. It could also be 7.15, the tie with 7.1 that rounds up. At the upper tie, 7.25 would round to 7.3.

#plate[
  #track(("7.15","","","","","7.20","","","","","7.25"),marks:(0,5))
][All values from 7.15 up to, but excluding, 7.25 round to 7.2. The right endpoint belongs to the next group.]

#practice[
+ Round 4.72 to the nearest tenth. Give the distances to both neighboring tenths.
+ Round 13.506 to the nearest whole, tenth and hundredth. Use the original number each time.
+ Use the tie rule to round 9.95 to the nearest tenth and 9.995 to the nearest hundredth.
+ A runner's time of 15.449 seconds must be reported to one decimal place. Explain why rounding twice might give a different result.
+ A measurement rounds to 2.6 meters to the nearest tenth. Can it be 2.55? 2.64? 2.65? Explain.
+ Give the smallest and largest numbers written with exactly two decimal places that round to 3.0 to the nearest tenth.
][
+ The distances from 4.72 to 4.70 and 4.80 are two hundredths and eight hundredths. The nearer tenth is 4.7.
+ For the whole number, the tenths digit 5 makes 14 the nearer whole. For tenths, the next digit is 0, giving 13.5. For hundredths, the next digit is 6, giving 13.51.
+ The first is exactly halfway from 9.9 to 10.0. Choose 10.0. The second is halfway from 9.99 to 10.00. Choose 10.00. The string of nines trades up to a ten.
+ The hundredths digit of 15.449 is 4, so the time rounds to 15.4. First rounding to hundredths gives 15.45 and then 15.5. The first rounding pushed the value up to the midpoint.
+ The lower tie 2.55 rounds to 2.6. The value 2.64 is closer to 2.6 than 2.7. The upper tie 2.65 rounds to 2.7, so only the first two work.
+ The midpoint with 2.9 is 2.95. The midpoint with 3.1 is 3.05, which rounds up to 3.1. In hundredths the smallest allowed value is 2.95 and the largest is 3.04.
]

= Add and subtract by place

A runner warms up for 0.85 kilometer and then runs 1.6 kilometers. A friend lines up the last digits and tries to add the 5 to the 6. What unit would that give?

#plate[
  #chart(("0.85","1.60"),f:2)
][The 5 counts hundredths. The 6 counts tenths. The 8 belongs in the same column as the 6.]

== Make the units match

The distances are 85 hundredths of a kilometer and 160 hundredths of a kilometer. Add them as whole counts of hundredths. You get 245 hundredths, or 2.45 kilometers.

#let calcstack(a,b,c,op:[$+$],notes:(),cut:()) = {
  let k=a.len()
  let point=a.position(".")
  let chars(s)=s.clusters().map(z=>if z=="."{text(fill:rust,weight:"bold",z)}else{z})
  box(table(columns:(24pt,)*(k+1),inset:(x:1pt,y:2.6pt),align:center+horizon,
    stroke:none,fill:(x,y)=>if x==point+1{gold}else if x>0 and calc.even(x){wash},
    ..(if notes.len()>0{([],)+notes.map(z=>text(size:.8em,fill:rust,z))}else{()}),
    [],..chars(a).enumerate().map(((i,z))=>if i in cut{strike(stroke:1pt+rust,z)}else{z}),
    op,..chars(b),table.hline(stroke:1pt+ink),[],..chars(c)))
}
#plate[
  #calcstack("0.85","1.60","2.45",notes:("1","","",""))
][Line up the points. Ten tenths regroup as a new one. The small 1 above the ones records the trade.]

#worked[Read from the right][
  Five hundredths and zero give five hundredths. Eight tenths and six tenths give fourteen tenths. Write four tenths and trade ten tenths for one. The ones column now has two ones.
  $ 0.85 + 1.6 = 2.45 $
]

Check the size. The first part is a little less than one kilometer, so the total must fall a little below 2.6 kilometers.

== How close was the race?

One runner finishes in 12.08 seconds and the other in 12.8 seconds. To find the gap, subtract the smaller time from the larger. First write 12.8 as 12.80.

#plate[
  #calcstack("12.80","12.08"," 0.72",op:[$-$],notes:("","","","7","10"),cut:(3,4))
][Turn one of the eight tenths into ten hundredths. The top amount is now 12 ones, seven tenths and ten hundredths.]

#worked[Trade across a place][
  Ten hundredths less eight leaves two hundredths. Seven tenths less zero leaves seven tenths. The whole seconds match.
  $ 12.80 - 12.08 = 0.72 $
  The first runner finished 72 hundredths of a second sooner.
]

Count up to check. From 12.08 add 0.02 to reach 12.10. Another 0.70 takes you to 12.80. Together those jumps cover 0.72 second.

== When more than one trade is needed

The coach has a five-meter roll of tape. She cuts off 2.36 meters. Write five as 5.00 to match the hundredths.

#plate[
  #calcstack("5.00","2.36","2.64",op:[$-$],notes:("4","","9","10"),cut:(0,2,3))
][Exchange a one for ten tenths. Then exchange one tenth for ten hundredths. These trades keep the same total length.]

Subtract six hundredths from ten hundredths to get four. Nine tenths less three tenths gives six tenths. Four ones less two gives two. Check $2.36 + 2.64 = 5.00$ meters.

== Three places after the point

A beam is 1.205 meters long. A second piece extends it by 0.47 meter. Add 1.205 and 0.470. The pieces total 1.675 meters. Writing 0.047 would mean adding forty-seven thousandths, only a tenth of the intended extension.

#practice[
+ Find $2.4 + 0.36$. Show the hundredths you used.
+ Add 3.095 and 1.27. Name every trade.
+ Find $8.1 - 3.74$. Check by adding back.
+ A long jump record rises from 3.96 meters to 4.12 meters. How much farther is the new jump? Count through 4.00.
+ A club has 10 meters of ribbon. It uses 2.85 meters, then 1.7 meters. How much remains?
+ A child calculates $4.7 + 0.08 = 4.15$. Find a way to reject this answer before working out the right one.
][
+ Write 2.4 as 2.40. Forty hundredths plus thirty-six hundredths give seventy-six hundredths. The sum is 2.76.
+ Add 3.095 and 1.270. Five thousandths stay five. Nine hundredths plus seven hundredths make sixteen hundredths. Write six and trade ten for one tenth. The tenths add to three. The ones give four. The total is 4.365.
+ In $8.10 - 3.74$, trade a tenth for ten hundredths to leave six hundredths after subtracting four. Exchange a one for ten tenths, leaving three tenths after subtracting seven. Seven ones less three give four. The result is 4.36. Check $4.36 + 3.74 = 8.10$.
+ The jump first adds 0.04 meter to reach 4.00, then 0.12 meter to reach 4.12. Together those give $0.04 + 0.12 = 0.16$ meter.
+ The two lengths used total $2.85 + 1.70 = 4.55$ meters. Remove those from 10.00 to leave 5.45 meters. Check $4.55 + 5.45 = 10$.
+ Adding a positive amount to 4.7 must give a number above 4.7. But 4.15 is below it. Write $4.70 + 0.08 = 4.78$. Eight hundredths join the seventy hundredths already there.
]

= Change the unit

An athlete runs ten laps of a 0.4-kilometer track. How far does she run? Each lap is four tenths of a kilometer. Ten laps give forty tenths, or four kilometers.

#plate[
  #chart((" 0.400"," 4.000","40.000"),whole:2)
][Each row is ten times the row above. Follow the digit 4 from tenths to ones to tens.]

== Every digit changes place

Write 2.36 as two ones, three tenths and six hundredths. Ten copies of two make twenty. Ten copies of three tenths make three. Ten copies of six hundredths make six tenths. Put those parts back together.
$ 10 times 2.36 = 20 + 3 + 0.6 = 23.6 $

Each digit now has a place worth ten times as much. For 100 copies, do that twice. For 1,000 copies, do it three times.

#plate[
  #table(columns:4,inset:6pt, [Start],[$times 10$],[$times 100$],[$times 1000$],
    [0.046],[0.46],[4.6],[46],
    [2.36],[23.6],[236],[2,360],
    [3.7],[37],[370],[3,700])
][Every product uses the starting number on the left. The zeros keep the place values of the other digits.]

Writing 2.360 for ten copies would leave the number at 2.36. The extra zero on the right is an empty thousandths place.

== Share by ten

Dividing by ten makes each digit worth one tenth as much. In $4.8 div 10$, the 4 ones become 4 tenths and the 8 tenths become 8 hundredths. That gives 0.48. Multiply by ten to check.
$ 0.48 times 10 = 4.8 $

#worked[Divide by one hundred][
  A box of 100 identical markers has a mass of 2.5 kilograms without its wrapping. Divide the mass by ten twice. The first result is 0.25 kilogram for ten markers. The next is 0.025 kilogram for one. The zero between the point and 2 holds the tenths place.
]

== Same distance, new label

One meter contains 100 centimeters. A smaller unit needs a larger count to describe the same length. A jumper reaches 2.36 meters. There are 200 centimeters in two meters and 36 centimeters in the last 0.36 meter.

#plate[
  #table(columns:2,[Distance],[Same distance],
    [1 kilometer],[1,000 meters],
    [1 meter],[100 centimeters],
    [1 meter],[1,000 millimeters],
    [1 centimeter],[10 millimeters])
][Moving from larger units to smaller ones increases the count. Reversing the trip divides the count.]

#worked[From millimeters to meters][
  A tape measures 735 millimeters. Grouping by thousands gives $735 div 1000 = 0.735$ meter. It must be under one meter because there are fewer than 1,000 millimeters.
]

== Compare in one unit

A relay needs a path at least 0.25 kilometer long. A field has a path of 246 meters. Convert the target to 250 meters. The field is four meters short. As a check, 246 meters is 0.246 kilometer, less than 0.250 kilometer.

#practice[
+ Find $0.307 times 10$, $0.307 times 100$ and $0.307 times 1000$. Name the place occupied by the 3 in each product.
+ Find $63 div 10$, $63 div 100$ and $63 div 1000$. Check the last answer by multiplying.
+ Convert 4.08 meters to centimeters and millimeters.
+ Which is longer, 725 millimeters or 0.73 meter? Give the difference in millimeters.
+ A team runs 5 kilometers. A second team runs 4,985 meters. How many meters apart are their distances?
+ A strip is 2.4 meters long. It is cut into 100 equal pieces. Find one length in meters and in centimeters. Give a reason why an answer of 24 centimeters is too large.
][
+ The products are 3.07, 30.7 and 307. The 3 moves from tenths into ones, then tens, then hundreds. Multiplying by ten each time changes every digit's place.
+ The answers are 6.3, 0.63 and 0.063. Each division by ten reduces all place values by one step. Check $0.063 times 1000 = 63$.
+ Each meter has 100 centimeters and 1,000 millimeters. Multiply by those counts to get 408 centimeters or 4,080 millimeters.
+ Convert 0.73 meter to 730 millimeters. That is longer by $730 - 725 = 5$ millimeters.
+ Five kilometers are 5,000 meters. The difference is $5000 - 4985 = 15$ meters.
+ One piece is $2.4 div 100 = 0.024$ meter, or 2.4 centimeters. A hundred pieces of 24 centimeters would need 2,400 centimeters, or 24 meters, ten times the original strip.
]

= Several copies of one length

Four teams each need 0.7 meter of tape to mark a lane. How long a strip will supply them all? Use a row of ten boxes for each meter. Start a new piece wherever the previous piece ends.

#plate[
  #grid(columns:3,column-gutter:5pt,
    strip(10,a:7,b:3,w:117pt),strip(10,a:4,b:6,w:117pt,flip:true),strip(10,a:1,b:7,w:117pt))
][Each strip of ten boxes is one meter. Alternate dark and light groups of seven. The second and third groups cross meter marks.]

You could add $0.7 + 0.7 + 0.7 + 0.7$. An easier count is four groups of seven tenths. That makes 28 tenths. Trade twenty tenths for two ones to get 2.8 meters.
$ 4 times 0.7 = 4 times 7/10 = 28/10 = 2.8 $

== A larger number of copies

Twelve teams each need a 1.35-meter length. Think of that length as 135 centimeters. The count of centimeters is a whole number. You already know how to multiply it.

#plate[
  #table(columns:3,inset:6pt,
    [Teams],[Centimeters],[Meters],
    [10],[$10 times 135 = 1350$],[13.50],
    [2],[$2 times 135 = 270$],[2.70],
    [12],[$1350 + 270 = 1620$],[16.20])
][Ten copies and two more give twelve. The last two columns describe the same tape in different units.]

We multiplied 135 by 12. Each of those 1,620 little units was one hundredth of a meter. So the product in meters is 16.20, or 16.2. The last zero can go once the point is in place.

== Count milliseconds

A lap takes 8.045 seconds in a toy-car race. The car makes six laps in exactly that time each. Estimate first. Six laps of eight seconds take 48 seconds. Expect a little more.

#worked[Keep the thousandths][
  One thousandth of a second is a *millisecond*. Each lap takes 8,045 milliseconds. Multiply $8045 times 6 = 48270$. There are three digits to the right of the point when we record that many thousandths as seconds.
  $ 8.045 times 6 = 48.270 = 48.27 $
  Check by parts. The six eights give 48 seconds. The six little parts give $45 times 6 = 270$ thousandths, or 0.27 second.
]

#idea[Multiply whole counts][
  Read the decimal as a count of small units. Multiply that whole count by the number of copies. Name the units again before writing the product as a decimal.
]

== A price in dollars and cents

One dollar is 100 cents. A roll of tape costs 2.05 dollars. Write the price as \$2.05. The two places after the point tell how many cents there are beyond the whole dollars.

#worked[The cost of eight rolls][
  Eight rolls cost $8 times 205 = 1640$ cents. That is \$16.40. It makes sense to keep both decimal places on the price label. Check it as eight lots of \$2 and eight lots of five cents.
]

A result of \$164.00 would mean each roll costs more than \$20. That is far above the label. A quick estimate can catch a misplaced decimal point.

#practice[
+ Show $3 times 0.6$ on two strips, each marked in tenths. Give the product.
+ Four jumps measure 2.08 meters each. Find the total length in centimeters, then in meters.
+ Find $7 times 0.009$. What place does the 6 occupy in the product?
+ A class buys 15 flags at \$1.24 each. Split 15 into two groups to find the bill.
+ A robot covers 1.075 meters on each of 12 turns. Is 13 meters of track enough? Find the exact length used.
+ A learner calculates $306 times 5 = 1530$ and concludes that $3.06 times 5 = 1.53$. Explain the mistake and check the correct answer by estimation.
+ For twelve teams you need twelve unbroken pieces of tape, each 1.35 meters long. You have three separate rolls of 5.40 meters. Will this work? What if the rolls measure 5.30, 5.40 and 5.50 meters?
][
+ Three groups of six give 18 tenths. Fill the first ten boxes and eight on the next strip. The product is 1.8.
  #align(center)[#grid(columns:2,column-gutter:5pt,strip(10,a:6,b:4,w:133pt),strip(10,a:2,b:6,w:133pt,flip:true))]
+ Each jump covers 208 centimeters. Four cover $4 times 208 = 832$ centimeters. Group those by hundreds to get 8.32 meters.
+ There are $7 times 9 = 63$ thousandths. Write 0.063. The 6 is in the hundredths place because sixty thousandths make six hundredths.
+ Ten flags cost \$12.40. Five more cost half of that, or \$6.20. The total is $\$12.40 + \$6.20 = \$18.60$.
+ Ten turns use 10.75 meters. Two turns use 2.15 meters. The total is 12.90 meters. The track is long enough, with 0.10 meter to spare.
+ The 1,530 count is in hundredths. Record two places to the right of the point before removing a final zero. The product is 15.30, or 15.3. Five threes already give 15, so 1.53 is too small.
+ Four pieces take $4 times 1.35 = 5.40$ meters. Each equal roll supplies four pieces, giving twelve in all. The shorter roll in the second set supplies only three pieces. The longer one still supplies only four, since five need 6.75 meters. That gives just eleven pieces even though the total length is unchanged.
]

#let overlap(a,b,s:13pt)={
  let cell(x,y)=if x < a and y < b{pine}else if x < a{mist}else if y < b{gold}else{white}
  box(table(columns:10,inset:0pt,stroke:0.65pt+ink,fill:cell,
    ..range(100).map(i=>box(width:s,height:s))))
}

= A part of a part

Paint a rectangular target 0.6 meter wide and 0.4 meter tall. How much of a square meter will it cover? Draw a square one meter on each side. Divide each edge into tenths of a meter.

#plate[
  #grid(columns:2,align:left+top,column-gutter:8pt,row-gutter:4pt,
    [],box(width:78pt,align(center)[0.6 m]),
    box(height:52pt,align(horizon)[0.4 m]),overlap(6,4))
][The first six columns show the width. The top four rows show the height. Where the bands cross, the 24 dark squares make the target.]

== Each tiny square has two small sides

Ten rows of ten small squares cover one square meter. Each little square covers one hundredth of that area. Multiply six columns by four rows to get 24 hundredths of a square meter.
$ 0.6 times 0.4 = 6/10 times 4/10 = 24/100 = 0.24 $

A tenth of a tenth is a hundredth. This explains why the answer has two places after the point, even though each starting number has just one.

#worked[Check by size][
  The target fits in a square meter. A product of 2.4 square meters is impossible. It even fits inside a 0.6-meter strip of full height. Taking 0.4 of that strip gives less than 0.6 square meter.
]

== How many decimal places?

A banner is 1.25 meters long and 0.8 meter wide. Imagine the same square meter divided into 100 columns and ten rows. There would be 1,000 pieces in a square meter. The banner needs 125 columns of this size and eight rows.

#plate[
  #table(columns:3,inset:5pt,align:center+horizon,
    [Length],[Width],[Area],
    [125 hundredths],[8 tenths],[1,000 thousandths],
    [$1.25$],[$0.8$],[$1.000$])
][A hundredth times a tenth gives a thousandth. The banner has exactly one square meter of area.]

#idea[Count the places in both factors][
  Multiply the whole counts. Before dropping any final zeros, give the product as many decimal places as the two factors have altogether. Every place contributes a factor of ten to the number of small parts in a whole.
]

For the banner, 1.25 has two decimal places and 0.8 has one. That gives $2 + 1 = 3$ places in 1.000.

== A product with leading zeros

#worked[Multiply 0.03 by 0.07][
  Three hundredths taken seven hundredths of the way gives $3 times 7 = 21$ ten-thousandths. Count four places from the right. Use two zeros to fill the empty places.
  $ 0.03 times 0.07 = 21/10000 = 0.0021 $
  Check against $0.03 times 0.1 = 0.003$. The answer should be even smaller. It is.
]

== The unit changes the count

One square meter is $100 times 100 = 10000$ square centimeters. You need a factor of 100 for each direction.

Check the painted target. Its sides are 60 centimeters and 40 centimeters. Its area is 2,400 square centimeters, or $2400 div 10000 = 0.24$ square meter.

#practice[
+ Draw a grid for $0.3 times 0.8$. What fraction of the big square is shaded twice?
+ Multiply 0.45 by 0.2. Give the product first with all its places and then in its shortest decimal form.
+ Find $2.4 times 1.35$. Estimate with $2.4 times 1$ and $2.4 times 2$ to check.
+ Is $0.06 times 0.04$ equal to 0.24, 0.024 or 0.0024? Explain each zero in the correct choice.
+ A patch measures 0.75 meter by 0.4 meter. Find its area in square meters and check in square centimeters.
+ A student says, “Multiplying a positive number always makes it larger.” Use 3.6 and three other factors, one below 1, one equal to 1 and one above 1, to investigate.
][
+ #block(breakable:false)[Shade three columns and eight rows. The overlap has $3 times 8 = 24$ little squares out of 100, giving $24/100 = 0.24$.
  #align(center)[#overlap(3,8,s:9pt)]]
+ Whole counts give $45 times 2 = 90$. Allow three decimal places for hundredths times tenths. The result is 0.090, or 0.09.
+ Multiply $24 times 135 = 3240$. The three decimal places give 3.240, or 3.24. This falls between 2.4 and 4.8 as expected.
+ Both factors have two places. The 24 from $6 times 4$ must count ten-thousandths. Write 0.0024. The zeros show no whole ones, no tenths and no hundredths.
+ Multiply $75 times 4 = 300$. Three places give 0.300 square meter. In centimeters the sides are 75 and 40, giving $75 times 40 = 3000$ square centimeters. Dividing by 10,000 gives 0.3 square meter again.
+ For example, $3.6 times 0.5 = 1.8$, $3.6 times 1 = 3.6$ and $3.6 times 2 = 7.2$. Half a copy is smaller, one copy is unchanged and two copies give more. The first two results each disprove “always.”
]

= Share beyond the point

Four teams split a roll of tape 5.4 meters long. What length does each team receive? Give each team one full meter. This uses four meters. There are 1.4 meters left to share.

#plate[
  #grid(columns:2,row-gutter:5pt,column-gutter:10pt,align:center+horizon,
    strip(10,a:10,w:130pt),strip(10,a:4,w:130pt))
][Break the extra meter into tenths. Add the four tenths already there. You have fourteen tenths to share.]

Three tenths for each team uses twelve tenths. That leaves two tenths. Trade them for twenty hundredths. Now each team can have five hundredths more.

#plate[
  #table(columns:4,inset:4pt,align:center+horizon,
    [Unit],[To share],[Each gets],[Left],
    [Ones],[5],[1],[1],
    [Tenths],[14],[3],[2],
    [Hundredths],[20],[5],[0])
][One leftover in the first row makes ten smaller pieces for the next row. Two leftovers in the second make twenty.]

Read down the column for one team. Each receives one meter, three tenths and five hundredths. Write 1.35 meters. Four copies of 1.35 make 5.40. The extra zero in 5.40 gave us a place to record the last trade.

#pagebreak(weak:true)
== Put the point above the point

In long division, a digit in the answer belongs directly above the place you just shared. Put the decimal point of the answer above the point of the amount being shared.

#let shares(top,by,inside,steps)={
  let data=()
  for (k,e,row,nextrow) in steps{
    data += row.clusters()
    data.push(table.hline(start:k,end:e,stroke:.8pt+ink))
    data += nextrow.clusters()
  }
  box(table(columns:(28pt,23pt,14pt,23pt,23pt),inset:2pt,align:center+horizon,
    fill:(x,y)=>if x==2 and y < 2{gold}else if x>0 and y==0{wash},stroke:none,[],..top.clusters(),
    table.hline(start:1,stroke:1pt+accent),table.cell(stroke:(right:1pt+accent),by),..inside.clusters(),..data))
}
#plate[
  #shares("1.35","4","5.40",((1,2,"−4   "," 1 4 "),(1,4,"−1 2 ","   20"),(3,5,"  −20","    0")))
][Read the rows below the bar in the unit you are sharing. For example, the 1 and 4 brought together mean fourteen tenths.]

#worked[Make room for a zero][
  Three runners split 6.15 kilometers equally. Each gets two whole kilometers. There is only one tenth to split, so each gets zero full tenths. Write that 0 in the answer. Bring the tenth into hundredths to join the five already there.
  $ 15 div 3 = 5 $
  Each gets 2.05 kilometers. Check $3 times 2.05 = 6.15$. Writing 2.5 would give each runner five tenths instead of five hundredths.
]

#pagebreak(weak:true)
== A share smaller than one

How can five friends share two liters of juice? Begin with zero whole liters each. Two liters make twenty tenths of a liter. Share by five to get four tenths each. The answer to $2 div 5$ is 0.4.

#plate[
  #let part(offset)=table(columns:10,stroke:.7pt+ink,inset:0pt,
    fill:(x,y)=>if calc.even(calc.floor((x+offset)/4)){pine}else{gold},
    ..range(10).map(i=>box(width:14pt,height:24pt)))
  #grid(columns:2,column-gutter:7pt,part(0),part(10))
][Follow equal groups of four tenths. One share uses the last two tenths on the first strip and the first two on the second.]

A whole number can be written with as many zero places after the point as you need. For $1 div 8$ begin with 1.000. Share ten tenths by eight. Give out one tenth each and change the two tenths left into twenty hundredths. Give out two hundredths each. Trade the four remaining hundredths for forty thousandths, giving five each. The quotient is 0.125.

#practice[
+ Find $4.8 div 6$. Think in tenths and check your answer.
+ Two children share 3.5 meters of ribbon. How much does each receive? Show each trade.
+ Find $8.16 div 4$. Explain which digit holds the tenths place.
+ Divide 7 by 4. Record the answer as a decimal. Check it by multiplication.
+ A six-meter rope is cut into eight equal lengths. Find each length in meters and in centimeters.
+ Eight equal weights have a total mass of 3.04 kilograms. A student says each weight is 3.8 kilograms. Correct the answer and give a quick test that rejects 3.8.
+ Draw an eight-section strip to represent one meter shared among eight. Shade three sections. Use the strip to solve $3 div 8$ and explain why the same drawing helps.
][
+ In 4.8 there are 48 tenths. Six groups get eight tenths each, or 0.8. Check $6 times 0.8 = 4.8$.
+ Each child gets one meter. The remaining meter becomes ten tenths, joining five more. Each gets seven tenths from the fifteen. The last tenth becomes ten hundredths, giving five each. Each length is 1.75 meters.
+ Four groups can have two ones each. One tenth cannot give four full tenths, so write zero tenths. Exchange the tenth and add six hundredths to get sixteen hundredths. Each share gets four of these. The answer is 2.04.
+ Each group gets one whole. The three left make thirty tenths, giving seven to each group with two left. Twenty hundredths give five each. The answer is 1.75. Check $4 times 1.75 = 7$.
+ Trade six ones for sixty tenths. Give out seven each and trade the last four tenths for forty hundredths. Five of these go to each piece. Each length is 0.75 meter, or 75 centimeters. Eight pieces make 600 centimeters.
+ One weight would then be heavier than all eight. Divide 304 hundredths by eight. Since $8 times 38 = 304$, each weight is 38 hundredths of a kilogram, or 0.38 kilogram.
+ Each eighth is $1 div 8 = 0.125$ meter. Taking one eighth from each of three meters gives the same length as taking three eighths from one meter. Three shares of 0.125 give $3 div 8 = 0.375$.
  #align(center)[#strip(8,a:3,w:208pt)]
]

= How many lengths fit?

A 1.8-meter cord will be cut into 0.3-meter lengths. How many pieces fit? On the line, count jumps of three tenths all the way to eighteen tenths.

#plate[
  #track(("0","0.3","0.6","0.9","1.2","1.5","1.8"),marks:(0,1,2,3,4,5,6))
][There are seven marked ends and six spaces. Each space is one length of cord.]

You could subtract 0.3 over and over. Or count the tenths in both lengths. There are 18 tenths of cord, with 3 tenths in each piece. Six pieces fit.
$ 1.8 div 0.3 = 18 div 3 = 6 $

== Why both numbers change

A group contains three tenths of a meter. Describe it in centimeters and the group contains thirty centimeters. Describe the whole cord in centimeters too.

#plate[
  #table(columns:4,align:center+horizon,inset:5pt,
    [Unit],[Total],[One piece],[Pieces],
    [Meters],[1.8],[0.3],[6],
    [Tenths of a meter],[18],[3],[6],
    [Centimeters],[180],[30],[6])
][The unit changes. The number of pieces stays the same.]

The *divisor* is the length of one group here. Multiplying the total and the divisor by the same positive factor keeps the quotient. For example, six groups of 0.3 give 1.8. Enlarge every length ten times and the same six groups of 3 give 18.

== Make the divisor whole

For $4.62 div 0.14$, the divisor counts fourteen hundredths. Count both numbers in hundredths by multiplying each by 100. Now use whole-number division.

#worked[Fit pieces into a roll][
  $ 4.62 div 0.14 = 462 div 14 $
  Thirty groups use 420. The remaining 42 gives three more groups. There are 33 pieces.

  Multiply to check. Thirty copies of 0.14 give 4.20. Three copies give 0.42. Together these make 4.62.
]

What if the total still has a decimal part? Once the divisor is whole, use the sharing method from the last lesson. For $0.75 div 0.6$, multiplying both numbers by ten gives $7.5 div 6$. One copy takes six, leaving 1.5. The remaining fifteen tenths give two tenths each, with three tenths to trade. Thirty hundredths give five hundredths each. The quotient is 1.25.

#plate[
  #grid(columns:1,row-gutter:6pt,
    strip(15,a:12,b:3,w:270pt),
    grid(columns:(216pt,54pt),align:center,[One group of 0.6],[$1/4$]))
][Each box represents 0.05. A group of twelve boxes uses 0.6 of the 0.75. The last three boxes make a quarter of another group.]

If you are cutting unbroken pieces, report one full piece and 0.15 left. If the question asks what multiple of 0.6 gives 0.75, report 1.25. Check by multiplying $1.25 times 0.6 = 0.75$.

#pagebreak(weak:true)
== Can division give a larger number?

Look at $3 div 0.5$. There are two halves per whole. Six halves fit in three, so the answer is 6. A positive divisor below one makes more groups fit than counting in ones would. A divisor of zero gives no group length and is never allowed.

#practice[
+ A path is 2.4 kilometers long. Count how many sections of 0.4 kilometer it contains. Show the matching whole-number division.
+ Find $3.15 div 0.09$. Multiply to check.
+ Choose the smallest of 10, 100 and 1,000 that makes the divisor whole in $0.096 div 0.8$. Finish the division.
+ A student changes $5.6 div 0.07$ to $56 div 7$. Which number changed by the wrong factor? Find the correct quotient.
+ From 3.5 meters of ribbon, how many complete 0.4-meter pieces can you cut? How much remains? Also give the decimal quotient.
+ Put $6 div 1.2$, $6 div 0.6$ and $6 div 1$ in increasing order. Explain your prediction before calculating.
+ A machine winds 0.025 meter of cord on each full turn. How many turns use 3 meters? Use two different units to check your calculation.
][
+ Count in tenths. The division becomes $24 div 4 = 6$. There are six sections.
+ Multiply both by 100 to get $315 div 9 = 35$. Check $35 times 0.09 = 3.15$, since 35 nines give 315 hundredths.
+ Multiply by ten. Divide 0.96 by eight to give twelve hundredths, or 0.12. Check $0.12 times 0.8 = 0.096$.
+ The divisor was multiplied by 100, but the total only by ten. Multiply both by 100 to get $560 div 7 = 80$. Eighty groups of seven hundredths use 560 hundredths, or 5.6.
+ In tenths, $35 div 4$ gives eight groups and three tenths left. Eight complete pieces use 3.2 meters and leave 0.3 meter. The leftover is three fourths of a piece. The quotient is 8.75, since $3 div 4 = 0.75$.
+ With the same total, the largest group gives the fewest groups. Thus $6 div 1.2 < 6 div 1 < 6 div 0.6$. Multiply both numbers in each decimal division by ten to check. The quotients in order are $60 div 12 = 5$, $6 div 1 = 6$ and $60 div 6 = 10$.
+ In millimeters, divide 3,000 by 25. Four turns use 100 millimeters. Thirty sets of four make 120 turns. Each turn uses 2.5 centimeters. Check $120 times 2.5 = 300$ centimeters.
]

= Two names for one number

A long-jump chart lists lengths to the nearest hundredth of a meter. A friend records a jump as two and three quarters of a meter. Can you enter it exactly on the chart?

#plate[
  #grid(columns:2,row-gutter:8pt,column-gutter:10pt,align:right+horizon,
    [$3/4$],strip(4,a:3,w:224pt),
    [$75/100$],strip(100,a:75,w:224pt))
][Look just at the part beyond two meters. Each quarter covers 25 hundredths. Both rows reach the same mark.]

One quarter becomes $25/100$ when you split each fourth into 25 equal parts. Three quarters become $75/100$. Enter 2.75 meters. No rounding is needed.

== Start with a decimal

A decimal that ends is called a *terminating decimal*. Its places tell us how to write a fraction. In 0.36 the final digit counts hundredths. The whole number of hundredths is 36. We can shorten the fraction by dividing both counts by four.
$ 0.36 = 36/100 = 9/25 $

Imagine grouping 100 squares into 25 blocks of four. The 36 squares fill nine whole blocks. Changing the block size keeps the same area.

#worked[Keep the zeros in mind][
  In 0.045 the final place is thousandths. Write $45/1000$. Divide both numbers by five to get $9/200$. Writing $45/100$ would make the fraction ten times too large.
]

== Start with a fraction

Sometimes it is easy to make the bottom number, the denominator, into 10, 100 or 1,000. Enlarge the top and bottom by the same factor.

#plate[
  #table(columns:3,align:center+horizon,inset:7pt,
    [Fraction],[Change both],[Decimal],
    [$2/5$],[$(2 times 2)/(5 times 2)=4/10$],[0.4],
    [$7/20$],[$(7 times 5)/(20 times 5)=35/100$],[0.35],
    [$3/8$],[$(3 times 125)/(8 times 125)=375/1000$],[0.375])
][Eighths need a finer scale than hundredths. Eight equal groups of 125 make 1,000.]

You can always find the digits by dividing the top by the bottom. For $3/8$, eight people share three strips. Each receives one eighth of each strip, making three eighths of a strip.

#worked[Divide to find the same number][
  Divide 3.000 by 8. There are zero whole ones per person. Thirty tenths give three tenths each with six left. Sixty hundredths give seven each with four left. Forty thousandths give five each. Read 0.375. Check $8 times 0.375 = 3$.
]

== Which fractions can end?

Look at the denominators in the table. They all divide some number in the list 10, 100, 1,000, 10,000 and so on. Each new zero adds another pair of factors, a 2 and a 5.
$ 100 = (2 times 5) times (2 times 5) $

If a denominator breaks into just twos and fives, supply any missing partners. Multiply the top and bottom alike. Each pair makes a ten.

For $3/40$, write $40 = 2 times 2 times 2 times 5$. Two fives are missing. Supply them by multiplying both top and bottom by 25. This gives $75/1000 = 0.075$.

What about a denominator of three? Any terminating decimal starts as a fraction with a denominator built only from twos and fives. Reducing the fraction can remove factors, but it cannot introduce a factor of three. So a three still present in the simplest denominator rules out an ending.

The same argument works for any *prime* besides two and five. A prime is a whole number above one with just two positive divisors, one and itself. To test a fraction, simplify first. Divide the denominator by two and five as many times as you can. If the result is 1, the decimal ends. Otherwise a different prime factor remains.

#practice[
+ Write 0.8, 0.08 and 0.008 as fractions in simplest form.
+ Write $11/25$ as a decimal by making hundredths.
+ Express $2 thin frac(7,8)$ as a decimal. Then write 2.65 as a mixed number with the fraction in simplest form.
+ Which is larger, $3/5$ or 0.58? How far apart are they?
+ Write $7/40$ as a decimal. Explain which factors are needed to make the denominator 1,000.
+ Sort $3/12$, $5/12$, $7/16$ and $13/50$ by whether their decimal digits end. Why does reducing first matter?
][
+ Write $8/10$, $8/100$ and $8/1000$. Divide the first pair of counts by two, the second pair by four and the last by eight. The fractions are $4/5$, $2/25$ and $1/125$.
+ Each twenty-fifth is four hundredths. Multiply both counts by four to get $44/100 = 0.44$.
+ Each eighth is 0.125. Seven eighths give $7 times 0.125 = 0.875$, so the number is 2.875. For 2.65, reduce $65/100$ by five to $13/20$. The mixed number is $2 thin frac(13,20)$.
+ Three fifths is six tenths, or 0.60. That is larger by $0.60 - 0.58 = 0.02$.
+ The prime factors of 40 are three twos and one five. Two more fives make three pairs. Multiply both counts by $5 times 5 = 25$. The result is $175/1000 = 0.175$.
+ First reduce $3/12$ to $1/4$. That ends since four is two twos. The denominator of $5/12$ still has a three, so this one does not end. The denominator 16 has four twos and 50 has one two and two fives. The last two end. A factor that cancels, like the three in $3/12$, does not prevent an ending.
]

= When the digits keep coming

Three friends share one meter of ribbon equally. Divide 1.000 by 3. Each friend gets three tenths. One tenth remains. Trade it for ten hundredths. Each friend gets three hundredths. One hundredth remains. Can you predict what comes next?

#plate[
  #table(columns:4,align:center+horizon,inset:4pt,
    [Place],[To split],[Each gets],[Left],
    [Tenths],[10],[3],[1],
    [Hundredths],[10],[3],[1],
    [Thousandths],[10],[3],[1],
    [Ten-thousandths],[10],[3],[1])
][Each remainder of one makes ten pieces of the next smaller size. The same division returns at every step.]

== A repeating decimal

There will always be another 3. Write three dots to show that the pattern continues, or draw a bar above the repeating digit.
$ 1/3 = 0.333… = 0.overline(3) $

Stopping at 0.33 gives only an estimate. Three shares of 0.33 meter use 0.99 meter, leaving 0.01 meter. Stopping at 0.333 gives a closer estimate. Three shares now leave only 0.001 meter. The fraction and the decimal with the bar both give the exact share.

#worked[Round a repeating answer][
  One third to the nearest hundredth is 0.33. The next digit is 3. Two thirds has a 6 at every decimal place because $20 div 3$ gives six with two left at every step. To the nearest hundredth, $2/3 approx 0.67$.
]

== A whole block can repeat

Try $4 div 11$. Forty tenths give three tenths each with seven left. Seventy hundredths give six each with four left. Look carefully at that four.

#plate[
  #table(columns:3,inset:6pt,align:center+horizon,
    [Divide],[Digit],[Remainder],
    [$40 div 11$],[3],[7],
    [$70 div 11$],[6],[4],
    [$40 div 11$],[3],[7],
    [$70 div 11$],[6],[4])
][Once the remainder 4 returns, each following step must match the earlier one. The block 36 repeats.]

The exact value is $4/11 = 0.overline(36)$. The bar covers both digits. A bar over only the 6 would mean $0.36666…$, a different number.

== Why repetition is certain

When you divide whole numbers by 11, the only possible remainders are 0 through 10. Zero ends the calculation. If zero never occurs and you continue bringing down zeros, some nonzero remainder must appear again. That remainder gives exactly the same next digit and remainder as before. The whole cycle repeats.

The argument works for every positive whole-number divisor. The list of possible remainders is always finite. Every fraction of whole numbers with a nonzero denominator therefore has a decimal that ends or eventually repeats.

#worked[The pattern can start later][
  For $1 div 6$, ten tenths give one each, leaving four. Forty hundredths give six each, leaving four again. Now the six repeats forever. Write $1/6 = 0.1overline(6)$. The first decimal digit lies outside the bar.
]

== A question about coins

Three friends share a dollar. The exact share in dollars is $1/3$. Can each receive the same number of whole cents and use all 100 cents? Dividing 100 by three gives 33 cents each with one cent left. Giving one friend the extra cent uses every cent, but the three payments are then unequal. Choose a rule for the spare cent before splitting the money.

#practice[
+ Write $5/9$ as a repeating decimal. Show a remainder that repeats.
+ Find $2/11$ as a decimal. Which digits belong under the bar?
+ Write the first six digits after the point in $0.4overline(27)$. Round it to the nearest thousandth.
+ Find $5/6$ to the nearest hundredth. How close do six copies of your rounded answer come to five wholes?
+ Divide 1 by 12. Which digits, if any, repeat? Why is a bar over all the digits you found a mistake?
+ A race timer records $4/7$ second. Use remainders to find its repeating block. Report a time to the nearest hundredth. How can you tell that the exact value is larger than the display?
][
+ Fifty tenths divided by nine gives five each, leaving five. Each time the five is exchanged, the count returns to fifty. Thus $5/9 = 0.overline(5)$.
+ Twenty divided by eleven gives one with nine left. Ninety divided by eleven gives eight with two left. The two returns us to twenty next time. The digits 18 repeat, so $2/11 = 0.overline(18)$.
+ Start with 4 and repeat the pair 27. The first six digits are 427272. The fourth digit is 2, so the nearest thousandth is 0.427.
+ Fifty tenths give eight each with two left. Twenty hundredths give three each with two left again. The value $0.8overline(3)$ rounds to 0.83. Six copies make $6 times 0.83 = 4.98$, short by 0.02.
+ Ten tenths give zero each, leaving ten. One hundred hundredths give eight each with four left. Forty thousandths give three with four left again. Only the 3 repeats. The result is $0.08overline(3)$. The opening 08 occurs just once.
+ Divide 40, 50, 10, 30, 20 and 60 in turn by seven. The digits are 5, 7, 1, 4, 2, 8. The remainders are 5, 1, 3, 2, 6 and 4. The starting four returns, so the answer is $0.overline(571428)$. The third digit is 1, giving 0.57 second on the display. The exact value has a positive extra part beyond 0.57.
]

= Decide when to round

A printer makes lane labels for sports day. A school can order any whole number of labels. The price is \$0.085 per label, exactly eight and a half cents. Payment is in whole cents, and the printer rounds the *total* to the nearest cent. What should 30 labels cost?

#plate[
  #table(columns:3,inset:6pt,align:center+horizon,
    [Labels],[Cents],[Dollars],
    [1],[8.5],[0.085],
    [10],[85],[0.85],
    [30],[255],[2.55])
][Ten groups of eight and a half cents make 85 cents. Three of these larger groups make \$2.55.]

== A little error can grow

Rounding each label to nine cents first would give $30 times 9 = 270$ cents. Half a cent seems small until thirty copies of it add up. The early rounding would add fifteen cents to the bill.

#worked[An order that needs rounding][
  For 13 labels, start with 10 at 85 cents and three more at 25.5 cents. The total is 110.5 cents, or \$1.105. The nearest-cent rule in this book gives \$1.11. The third place is 5, so choose the higher cent.
]

A different shop might sell labels one at a time for nine cents each. Its bill for 13 would be 117 cents. The price rule is part of the problem. Read it before choosing when to round.

== Decide whether an estimate settles it

Mia has \$5.00. She wants four packs of pins at \$0.89 each and ten labels at \$0.085 each. Can she be sure she has enough before finding the exact bill? Assume there are no other charges.

#worked[Use an estimate above the bill][
  Allow \$1 for each pack and ten cents for each label. That is $4 times 1 + 10 times 0.10 = 5$ dollars. Every estimated price is higher than the actual price. The bill will fit her budget.

  Check the exact result. The pins cost $4 times 0.89 = 3.56$ dollars. The labels cost \$0.85. The total is \$4.41, leaving \$0.59.
]

Suppose instead she has \$4.50. The same high estimate of \$5.00 is now too large to settle the question. The exact bill still fits. A high estimate helps prove there is enough money when even the estimate fits.

== A rounded display can hide a difference

Imagine two timers showing 18.6 seconds to the nearest tenth. One runner might have taken 18.56 seconds and the other 18.64. The display hides a gap of 0.08 second.

#plate[
  #track(("18.55","18.56","","","","18.60","","","","18.64","18.65"),marks:(1,9),w:310pt)
][Both times lie inside the same rounding interval. The two dots are eight hundredth-steps apart.]

A tie on the board may disappear when you read the original times. If only the rounded times survive, the missing digits cannot be recovered from the display.

Try another pair of times. If you choose 18.55 and 18.65, the first rounds to 18.6 but the second rounds to 18.7. The two endpoints look equally far from 18.6. The tie rule puts them in different groups.

== Which order would you choose?

A timing machine records two parts of a race as 8.174 and 7.234 seconds. The team asks for the total to the nearest hundredth. Add the original times first.
$ 8.174 + 7.234 = 15.408 approx 15.41 $

Adding 8.17 and 7.23 would give 15.40. The two discarded parts, each four thousandths, together make eight thousandths. That is large enough to change the final hundredth.

#practice[
+ An order contains 42 labels at \$0.085 each. Find the bill when only the total is rounded. Compare with paying nine cents each.
+ A store charges \$1.375 per meter of banner tape and rounds the final bill to cents. Find the cost of three meters, then four meters.
+ You have \$10 for five packs of pencils at \$1.87 each. Give an upper estimate that settles whether you can afford them. How much change will you receive?
+ Two race times are 9.146 and 8.146 seconds. Add first and round the total to hundredths. Compare with adding the two rounded times.
+ A board shows 5.4 meters to the nearest tenth. If the original length was recorded to hundredths, give the two most widely separated lengths that could have produced that display.
+ A shop rounds a total to \$7.20. The original total was recorded to thousandths of a dollar. Is \$7.194 possible? Is \$7.204 possible? What is the smallest possible original total?
][
+ Forty labels cost \$3.40 and two cost \$0.17, making \$3.57. Nine cents each would cost $42 times 9 = 378$ cents, or \$3.78. Early rounding adds 21 cents.
+ Three meters cost $3 times 1.375 = 4.125$ dollars. The tie rounds to \$4.13. Four meters cost $4 times 1.375 = 5.500$ dollars, or \$5.50.
+ Five lots of \$2 give \$10, already within budget. The actual packs cost $5 times 1.87 = 9.35$ dollars, leaving $10 - 9.35 = 0.65$ dollar in change.
+ The sum is $9.146 + 8.146 = 17.292$ seconds, which rounds to 17.29. The rounded times give $9.15 + 8.15 = 17.30$. Each was rounded up by 0.004, enough together to change the total.
+ The rounding interval begins at 5.35 and ends just before 5.45. The first hundredth allowed is 5.35 and the last is 5.44. The difference is 0.09 meter.
+ The lower tie is \$7.195 and rounds up to \$7.20. That is the smallest possible value. The amount \$7.194 rounds down to \$7.19. The amount \$7.204 rounds to \$7.20 because the third digit is 4.
]

= Set up the relay

A school wants four runners to share three complete laps equally. The track is 0.24 kilometer around the marked route. White gates divide the course into four equal sections. Start at A and run clockwise. Follow the same route on every lap.

#plate[
  #grid(columns:3,align:center+horizon,column-gutter:6pt,row-gutter:2pt,
    [],[*A*],[],
    [*D*],image("../art/decimals-relay.svg",width:291pt,alt:"A clockwise oval track with four equally spaced gates. A at the top, B at the right, C at the bottom and D at the left."),[*B*],
    [],[*C*],[])
][Going from A to B, B to C, C to D or D to A covers one section. A handoff happens after every third section until the finish.]

== Plan one leg

The distance run by one member of a relay team is a *leg*. One leg can go past several gates. Count the sections to see how far each runner goes. Three laps of four sections give twelve sections. Split them equally among the four runners. Each leg covers three sections.

#worked[Find the first handoff][
  Start at A. One section goes to B, two reach C and three reach D. The first runner gives the baton to the second runner at D. Each section measures $0.24 div 4 = 0.06$ kilometer, so the first runner covers 0.18 kilometer.
]

Check against the total route. Each runner should cover less than a lap. Four equal legs should take the baton back to A exactly.

== Read the timing desk

A clock records each leg separately, in seconds. The four times include the handoffs, with no gaps or overlaps. The smallest exact total wins. The board shows only two decimal places. These are the clock records, before rounding.

#plate[
  #table(columns:5,align:center+horizon,inset:(x:6pt,y:7pt),
    [Team],[Leg 1],[Leg 2],[Leg 3],[Leg 4],
    [Hawks],[32.705],[33.800],[34.125],[35.400],
    [Otters],[34.055],[35.100],[32.675],[34.204])
][Keep the thousandths in the record. Line up each time by place before adding.]

#worked[What has happened halfway?][
  The Hawks have taken $32.705 + 33.800 = 66.505$ seconds. The Otters have taken $34.055 + 35.100 = 69.155$ seconds. The Hawks lead by $69.155 - 66.505 = 2.650$ seconds.

  At the halfway point the teams have covered equal distances. A smaller time means the team passed this gate sooner.
]

The Otters run a quick third leg. Can they close the gap? Before calculating, look at the differences in legs three and four. Estimate how much of the lead each leg might remove.

== Prepare a report

For the organizer, sketch the track, make a results table and list the costs. Include units. The school can spend \$10.00 on flag cloth and printed labels together. Labels cost \$0.085 each. Round the total label charge once, to the nearest cent. There are no other charges.

#pagebreak(weak:true)
== Make the gate flags

Each gate needs two flags, each 0.45 meter by 0.3 meter. The roll is 0.3 meter wide. Buy exactly the length you need at \$2.35 per meter. Allow no extra cloth for seams or waste.

#plate[
  #grid(columns:2,align:center+horizon,column-gutter:9pt,row-gutter:6pt,
    [],grid(columns:(72pt,)*4,align:center,[0.45],[0.45],[0.45],[0.45]),
    [0.3],strip(4,a:2,b:2,w:288pt,h:48pt))
][Four flag rectangles fit across this drawing of part of the roll. All lengths are in meters. Each pair supplies one gate.]





#practice[
+ Trace the baton through all four legs. List the starting gate of each runner and the final gate. Find the race distance in kilometers and in meters.
+ What fraction of a lap does each runner cover? Give that fraction as a decimal. Check the leg distance in meters using it.
+ Find the gap after three legs, then the exact total for each team. Which team wins and by how much?
+ What times appear on the board? Explain why the timing desk should keep its extra digit. What would happen if you rounded each leg to hundredths before adding?
+ How many meters of cloth should the school order? Find the area in square meters in two ways. What does the cloth cost?
+ Each of the eight runners needs two printed labels. Find the bill for cloth and labels. Will \$10 cover it?
+ How many labels at most fit the budget with the cloth order? Are there enough extras for one on each gate?
][
+ Three sections per leg take the baton from A to D, then D to C, C to B and B to A. The starts are A, D, C and B. The finish is A. Three laps give $3 times 0.24 = 0.72$ kilometer. Multiply by 1,000 to get 720 meters.
+ Three sections out of four make $3/4 = 0.75$ lap. One lap is 240 meters. Multiply $0.75 times 240 = 180$ meters. Four legs make 720 meters as required.
+ Add the third leg to each halfway time. The Hawks reach $66.505 + 34.125 = 100.630$ seconds and the Otters reach $69.155 + 32.675 = 101.830$ seconds. The Hawks lead by 1.200 seconds. Final times are $100.630 + 35.400 = 136.030$ for the Hawks and $101.830 + 34.204 = 136.034$ for the Otters. The Hawks win by 0.004 second.
+ Both totals round to 136.03 seconds. The thousandths show who won. Rounding each leg first gives $32.71 + 33.80 + 34.13 + 35.40 = 136.04$ for the Hawks and $34.06 + 35.10 + 32.68 + 34.20 = 136.04$ for the Otters. Those sums would hide the winner and give both teams the wrong displayed time.
+ Eight rectangles take $8 times 0.45 = 3.6$ meters of roll. The area of the strip is $3.6 times 0.3 = 1.08$ square meters. One flag has area $0.45 times 0.3 = 0.135$ square meter, giving $8 times 0.135 = 1.08$ square meters again. The cost is $3.6 times 2.35 = 8.46$ dollars.
+ Sixteen labels cost $16 times 0.085 = 1.360$ dollars. The bill is $\$8.46 + \$1.36 = \$9.82$. The budget covers it and leaves \$0.18.
+ After paying for the cloth, $10.00 - 8.46 = 1.54$ dollars remain. Eighteen labels cost $18 times 0.085 = 1.530$ dollars. Nineteen would cost \$1.615, rounded to \$1.62. Each additional label increases the bill, so eighteen is the maximum. After using sixteen for the runners, the school can label two of the four gates.
]
