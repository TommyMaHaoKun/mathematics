#import "../press.typ": *
#show: course.with("sorting-data", 6, 9, [Which pictures should we print for the next batch of stickers?])
#start[Count to twenty. Match a group to a written number. Use little cards or scraps of paper to make groups. A partner can read with you.][Turn a question into a record. Sort, tally and draw the results. Check the totals and use your chart to make a choice.]
#import "../harbor.typ": *

#let stickers = ("boat","bird","fish","fish","boat","boat","bird","boat","fish")
#let strip(items)=row(items,size:33pt,gap:3pt)
#let labels(a,b) = (text(font:sans,size:12pt,fill:accent,a),text(font:sans,size:12pt,fill:accent,b))
#let graph(rows,step:1,unit:28pt,end:0)={
  let maxval=calc.max(end,..rows.map(r=>r.last()))
  let ticks=range(0,maxval+1,step:step)
  let col=unit*(ticks.len() - 1)
  let axis(val)=block(width:col,height:28pt)[
    #for i in range(ticks.len()) {
      place(left+top,dx:i * unit,line(length:28pt,angle:90deg,stroke:if i==0{1.2pt+ink}else{.6pt+rulecolor}))
    }
    #place(left+top,dy:4pt,rect(width:unit*val/step,height:20pt,fill:accent))
  ]
  let nums=block(width:col,height:20pt)[
    #for (i,v) in ticks.enumerate() {
      place(left+top,dx:i*unit - 12pt,dy:2pt,box(width:24pt,align(center,text(font:sans,size:12pt,str(v)))))
    }
  ]
  grid(columns:2, align:right+horizon,gutter:0pt,column-gutter:12pt,
    ..rows.map(r=>(text(font:sans,size:13pt,r.first()),axis(r.last()))).flatten(),[],nums)
}

= The mixed-up stickers

Sam drops a box of stickers. Here they all are. Can you give a copy to each of nine children? Touch each picture once as you count.

#plate[#strip(stickers)][Make one little card for each sticker.]

You count nine. So there is one for each child. Now three children ask for boats. We need to know *what kind* each sticker is.

#worked[Make piles][
  Put boats together. Put birds together. Put fish together. Keep going until every sticker has a home.

  #align(center)[#row(("boat","boat","boat","boat","","bird","bird","","fish","fish","fish"),size:23pt)]
  Four boats. Three children can each have a boat. One boat will be left.
]

#pagebreak(weak:true)
== Name the groups

If you say “put the good ones here,” Sam may put different stickers in that pile. Try a rule that you can both check. Say the name of each pile before you start.

#plate[#strip(("key","star","key","fish","star","star","fish"))][Try making piles with these seven stickers.]

#practice[
+ Make a pile for each picture kind in the row above. How many piles? What names did you give them?
+ Which pile has three stickers?
+ Sam finds another key. Does it need a new pile?
+ A cat sticker turns up. Where would it go?
][
+ Make three piles named key, star and fish. Every picture matches one name.
+ Three stars go together. There are two keys and two fish.
+ It joins the key pile. Now it has three stickers too.
+ Start a new cat pile. None of the first three names fits a cat.
]

= Same stickers, new rule

Give each fish and bird its own card. Add a card for each boat. Now put the cards in two groups. Does the picture show a living thing?

#plate[#strip(stickers)][Use the same nine stickers as before.]

#worked[Read the question again][
  A bird is alive. So is a fish. Put those cards in one row. A boat has no life of its own. Put the boats in a second row.

  #grid(columns:2,gutter:8pt,align:left+horizon,
    [Living thing],toys("bird",2,size:26pt)+toys("fish",3,size:26pt),
    [Other],toys("boat",4,size:26pt))
]
We changed the rule. Did we change how many stickers we had?

#pagebreak(weak:true)
== One place for each card

Sam tries two labels, “animal” and “has wings.” Where should a bird go? It fits both labels. If Sam counts it twice, the total will be too big.

#idea[One question, two groups][
  “Has wings?” Put the card in Yes or No. Only a bird gets a Yes in our set. The No pile holds boats and fish.
]

#practice[
+ How many stickers show a living thing? How many are in the other row? Add the two counts.
+ Sort by wings. How many cards are in the No pile?
+ Could you use just “boat” and “bird” to give every card a place? What is missing?
+ Make two groups with four cards in the first and five in the next. Give the groups names.
][
+ Two birds and three fish make five. The other four are boats. Five and four make the same nine.
+ Four boats and three fish make seven with no wings.
+ The three fish have no home. Add a fish group, or use “boat” and “anything else.”
+ Try “boat” for four and “anything else” for the other five. Each card has one place.
]

= Ask a question you can count

The sticker shop can print a new sheet. Sam wants to know what the children at one table would pick.

#plate[#row(("boat","fish","bird"),size:60pt,gap:24pt)][Each child gets one pick.]

Ask, “If you could take one of these three stickers, which would you pick?” Let each child point in turn. A friend can draw one little picture for each answer.

#idea[What are data?][
  The answers we collect are *data*. Each picture in the record tells us what one child picked. We can look at them later, even after the children leave.
]

#pagebreak(weak:true)
== Who answered?

Six children at the table have picked. A seventh is still thinking.

#plate[#strip(("boat","bird","fish","fish","boat","fish","blank"))][One space for each child. Six have answered so far.]

First write each name under a space. An empty space shows who still needs a turn. Leave it empty until the child answers.

#practice[
+ How many children have picked a fish so far?
+ The last child picks a bird. Draw the full record.
+ Sam asks “You like boats best, right?” Give Sam another way to ask that lets people choose freely.
+ Can we tell what children at the next table would pick? How could we find out?
][
+ Three children. Look at pictures three, four and six.
+ Copy the six pictures and put one bird in the empty space. Check for seven answers, two boats, two birds and three fish.
+ Try “Which one do you want?” Show all three pictures together. No answer gets a head start.
+ Their choices are still unknown. Ask each of them the same question and keep a record for that table too.
]

= A stroke for each answer

The next table gives answers so fast that Sam has no time to draw little fish. Make a short line for each pick. That line is a *tally mark*.

#plate[#pair(marks(4),marks(5),gap:52pt)][At five, draw a stroke across the first four.]

#worked[Count the fish picks][
  #align(center)[#marks(7)]
  First find a full bunch of five. Touch each extra mark as you count on. Six, seven. Seven children chose a fish.
]

When the next answer is boat, move to the boat row. Draw a mark there. Use a finger to keep your place.

#pagebreak(weak:true)
== A tidy record

#plate[
  #table(columns:3,align:(left+horizon,center+horizon,center+horizon),
    [Pick],[Tallies],[How many],
    [Boat],marks(3),[3],
    [Fish],marks(7),[7],
    [Bird],marks(2),[2])
][Read across to match a name, its marks and its count.]

Each row is for one kind. Read the last column from top to bottom to find all three counts.

#practice[
+ Draw the tallies for six boat picks. Show a group of five.
+ How many children answered in the table above?
+ One more child picks a bird. How do the three rows change?
+ Make a tally table for five new votes in this order. Fish, bird, fish, fish, boat.
][
+ Draw four upright lines. Cross them with the fifth. Leave a gap and add one line for six.
+ Three and seven make ten. Two more make twelve children.
+ Add one mark beside Bird and change 2 to 3. Keep Boat at 3 and Fish at 7.
+ Fish gets three marks, Bird gets one and Boat gets one. There are five in all.
]

= Pictures in rows

The shop has a new record. It shows the stickers picked on the morning ferry. One picture stands for *one pick*. That is the key to this picture chart.

#plate[
  #grid(columns:2,gutter:9pt,align:left+horizon,
    [Boat],toys("boat",5,size:33pt),
    [Bird],toys("bird",2,size:33pt),
    [Fish],toys("fish",4,size:33pt))
][Morning ferry • Each picture stands for one pick.]

#worked[How many more?][
  Match the first bird with the first boat above it. Match the next bird with the next boat. Three boats have no match. There are three more boat picks than bird picks.
]

#pagebreak(weak:true)
== Make a fair picture

#plate[#grid(columns:1,row-gutter:5pt,align:left,
  toys("boat",3,size:60pt),toys("fish",5,size:27pt))][Something is strange about these two rows.]

Three big boats seem to win a race against five small fish. Count the pictures. To compare by length, draw in equal spaces. Start both rows at the same line.

#practice[
+ Which picture got the most picks on the morning ferry? How many?
+ How many more fish picks than bird picks were there that morning?
+ Draw a chart with three boats and five fish in equal spaces. Which row reaches farther now?
+ On the way home, one child picks a bird. No one picks a fish. How could you show the fish count?
][
+ Five boats. It is the longest row of equal spaces.
+ Four fish match two birds with two fish left. The difference is two.
+ Use squares on a sheet of paper. Fill three on the boat row and five on the fish row. Fish reaches two squares farther.
+ Keep the Fish label with no pictures beside it. You can write 0 beside that row.
]

= One picture for two

The shop sold many stickers. Sam wants the chart to fit on a small card. Each dot can stand for a *pair* of stickers sold. Write that key where everyone can see it.

#plate[
  #grid(columns:2,gutter:9pt,align:left+horizon,
    [Boat],toys("dot",4,size:28pt),
    [Bird],toys("dot",2,size:28pt),
    [Fish],toys("dot",5,size:28pt))
][Stickers sold on Monday • Each dot stands for two.]

#worked[Follow the key][
  Touch a dot on the boat row and say “two.” Keep counting in twos. Four, six, eight. Four dots stand for eight stickers.

  Draw two boats below each dot to check your count.
]

#pagebreak(weak:true)
== What about an extra sticker?

#plate[#row(("star","star","","star","star","","star"),size:41pt)][Try putting these stars into pairs.]

We have two pairs and one star alone. A whole dot for the last star would say that we had six. A simple fix is to start a new chart with one dot for each star. Change the key too.

#practice[
+ How many fish stickers did the shop sell on Monday?
+ How many more fish than bird stickers did it sell?
+ The shop sells six boat stickers on Tuesday. How many dots do we need if each dot still stands for two?
+ A chart has four dots but its key fell off. Could the dots stand for twelve stickers? Give a key that works.
][
+ Count in twos along the fish row. Two, four, six, eight, ten. Ten fish stickers.
+ There are three more dots. Each stands for two, so the shop sold six more fish stickers.
+ Make three pairs. Draw one dot for each pair. Three dots stand for six.
+ Yes. Let one dot stand for three stickers. Count three, six, nine, twelve. We need the key to know for sure.
]

= From squares to bars

Draw a square for each ticket sold at a stall. Line the squares up. A long row of squares makes a strip. Color the whole strip to make a *bar*.

#plate[
  #let tickets(n) = grid(columns:n, gutter:0pt, ..range(n).map(i=>rect(width:30pt,height:30pt,fill:rgb("#f9ca63"),stroke:.75pt + ink)))
#grid(columns:2,align:right+horizon,column-gutter:12pt,row-gutter:4pt,
    text(font:sans,size:13pt,[Bird]),grid(columns:2,tickets(3),box(width:90pt)),
    text(font:sans,size:13pt,[Fish]),tickets(6))
][One square for one ticket.]

#plate[#graph((("Bird",3),("Fish",6)),unit:30pt)][Tickets sold • Number of tickets]

Find zero on the bar chart. Slide a finger along the bottom numbers. They show how long each bar is in steps of one.

#pagebreak(weak:true)
== Read the end of the bar

#plate[#graph((("Boat",5),("Bird",3),("Fish",6)),unit:30pt)][All three stalls • Number of tickets]

#worked[Compare two bars][
  Look down from the end of Boat. It lines up with 5. Bird stops at 3. Count on from three to five. Two more tickets were sold at Boat.
]

#practice[
+ Which stall sold the most tickets?
+ How many tickets did Boat and Fish sell together?
+ How many extra tickets would Bird need to sell to tie Fish?
+ Add a Shell stall with four tickets sold. Where does its bar start? Where does it stop?
][
+ Fish stops at six, beyond five and three. Fish sold the most.
+ Start with the five Boat tickets. Count six more to reach eleven.
+ Count from three to six. Four, five, six. Bird needs three more.
+ Start at zero with the others. End at four, between the ends of Bird and Boat.
]

= Look at the steps

Two days of sales fit on one chart if a step stands for two stickers. Each gap between the numbers now stands for two.

#plate[#graph((("Boat",8),("Bird",4),("Fish",12)),step:2,unit:34pt)][Stickers sold over two days]

#worked[Count the gaps][
  The boat bar covers four gaps. Read the labels as you move from zero. Two, four, six, eight.

  The fish bar covers two more gaps. Each is worth two. The shop sold four more fish than boat stickers.
]

#pagebreak(weak:true)
== A bar that stops between marks

#plate[#graph((("Shell",7),("Star",10)),step:2,unit:38pt)][New designs • Number sold]

Shell stops halfway from six to eight. For the missing step, say the number just after six. It is seven. You could draw a little mark there and label it.

#practice[
+ How many star stickers were sold?
+ How many more stars than shells were sold?
+ Draw a number line with labels 0, 2, 4, 6, 8, 10. Put a small mark where a bar for five would end.
+ A new chart has labels 0, 5, 10, 15. What number is two gaps from zero?
][
+ Follow the end of the Star bar down to ten. The five big spaces each stand for two.
+ Count up from seven. Eight, nine, ten. That is three more.
+ Five is one past four and one before six. Place the mark halfway between four and six.
+ Go from zero to five, then to ten. Two gaps on this new chart stand for ten.
]

= A circle for the whole group

Eight friends are making badges. Four choose a star. Two choose a shell. Two choose a fish. Trace a circle and split it into eight equal slices, one for each person.

#plate[
#graphic(360,158,"<circle cx='94' cy='79' r='72' fill='#e9ac45'/><path d='M94 79V7A72 72 0 0 0 22 79Z' fill='#9ad4cd'/><path d='M94 79H22A72 72 0 0 0 94 151Z' fill='#f1a68c'/><path d='M94 7V151M22 79H166M43.09 28.09L144.91 129.91M43.09 129.91L144.91 28.09' stroke-width='1.5'/><path d='M211 28h22v22h-22Z' fill='#e9ac45'/><path d='M211 68h22v22h-22Z' fill='#9ad4cd'/><path d='M211 108h22v22h-22Z' fill='#f1a68c'/><g fill='#193946' stroke='none' font-size='17' font-family='DM Sans 9pt'><text x='248' y='45'>Star</text><text x='248' y='85'>Shell</text><text x='248' y='125'>Fish</text></g>","Star takes the right half, shell the upper left quarter and fish the lower left quarter.")
][A pie chart of all eight choices.]

Color four slices side by side for Star. Together they cover half the circle. Each other choice takes two slices. Each covers a quarter of the circle.

#idea[Read the whole first][The whole circle stands for all the people who picked. Check that every slice has a home.]

#pagebreak(weak:true)
== Fold a chart

Fold a square of paper in half. Fold it the same way once more. Now turn it sideways and fold it in half. Open the paper. You have eight equal parts.

#plate[
  #grid(columns:4,gutter:1pt,..range(8).map(i=>rect(width:40pt,height:80pt,fill:if i < 4{rgb("#e9ac45")}else if i < 6{rgb("#9ad4cd")}else{rgb("#f1a68c")})))
][The same choices fit in a square too. Count the equal parts.]

#practice[
+ Which two designs have the same share of the pie?
+ How many people chose a shell or a fish? What part of the circle do they fill together?
+ Another group has four people. Half pick stars. How many stars do they need?
+ Four of eight friends choose Star. Draw a different chart in which Star still has half but Shell has more than Fish.
][
+ Shell and Fish each have two of the eight slices. Their shares are equal.
+ Two and two make four. They fill the left half of the pie.
+ Two. Split four into two equal pairs. Each pair is half the new group.
+ Give Star four slices, Shell three and Fish one. The eight slices are full. Three is more than one.
]

= Make groups by length

Here are the lengths of eight paper strips. Each number tells how many little squares long a strip is.

#plate[#row((badge(2),badge(3),badge(2),badge(4),badge(6),badge(1),badge(3),badge(3)),gap:10pt)][Read each strip’s length once.]

Put short strips in one pile and longer strips in other piles. To agree on “short,” give each pile a pair of lengths.

#plate[
 #table(columns:3,[1 or 2],[3 or 4],[5 or 6],
   [1, 2, 2],[3, 3, 3, 4],[6])
][The three groups have equal steps in length.]

#worked[Which pile gets the 4?][
  Look at the *label* above each pile. The middle one takes lengths 3 and 4. It holds four strips in all.
]

#pagebreak(weak:true)
== A chart with touching bars

#plate[
  #grid(columns:3,gutter:0pt,align:center+bottom,
    ..(3,4,1).map(n=>rect(width:68pt,height:n*22pt,fill:wash,stroke:1pt+accent,inset:4pt,align(top+center)[#n])),
    [1 or 2],[3 or 4],[5 or 6])
][Length in squares below • Number of strips inside]

This kind of chart is a *histogram*. The bars touch because the length groups run right up to each other. Here each group covers two lengths. A taller bar means more strips.

#practice[
+ Which lengths does the tallest bar cover?
+ A strip is five squares long. Which bar will grow? What will its new count be?
+ Use just the chart above. How many strips have length 1 or 2? Can you tell how many are exactly 1?
+ Where would you put a strip seven squares long? Keep the same pattern of length groups.
][
+ The tallest bar covers lengths three and four. It counts four strips.
+ The right bar covers five or six. One more strip takes its count from one to two.
+ There are three in that group. The chart joins both lengths. We need the original list to see that one strip has length one.
+ Add a new bar for seven or eight on the right. Give it a count of one.
]

= Which row? Which column?

The children can choose a small sticker or a big one. Sam wants to pack the right sizes. A table can keep two things about each choice together.

#plate[
  #table(columns:3,
    [Picture],[Small],[Big],
    [Boat],[4],[2],
    [Fish],[1],[3],
    [Bird],[2],[0])
][One choice for each child.]

#worked[Make a corner with your fingers][
  Find Fish on the left. Follow the row across. Find Big at the top. Follow that column down. Where your fingers meet, you see 3. Three children want big fish.
]

#pagebreak(weak:true)
== Two ways to check

Read along Boat to find all the boats. Four small and two big make six boats. Read down Small to find all the small stickers. Four, one and two make seven small stickers.

#plate[
  #table(columns:4,
    [Picture],[Small],[Big],[All],
    [Boat],[4],[2],[6],
    [Fish],[1],[3],[4],
    [Bird],[2],[0],[2],
    [All],[7],[5],[12])
][The bottom corner gives the whole count.]

#practice[
+ How many children want a big bird? What tells you?
+ Look down the Big column. Check the 5 at the bottom.
+ Add the three picture totals. Then add the two size totals. Do they agree?
+ One child trades a small fish for a big fish. What happens to the fish total? What happens to the size totals?
][
+ None. The Bird row has a zero in the Big column.
+ Two boats, three fish and zero birds give five big stickers.
+ Six and four and two give twelve. Seven and five also give twelve. Each way counts every child once.
+ There are still four fish. Small drops from seven to six. Big rises from five to six.
  #plate[#table(columns:4,[Picture],[Small],[Big],[All],
    [Boat],[4],[2],[6], [Fish],[0],[4],[4], [Bird],[2],[0],[2], [All],[6],[6],[12])][The new table after the trade]
]

= Find the slip

Eight children pick a sticker. Sam copies the answers into a table. Check Sam’s work.

#plate[#strip(("bird","fish","boat","boat","fish","boat","bird","fish"))][Every child has picked once.]

#plate[
  #table(columns:3,
    [Boat],[Bird],[Fish],[3],[3],[3])
][Sam’s first table]

Three, three and three make nine. One too many! Move a finger along the row of pictures. Make a tally for each. Which group needs a change?

#pagebreak(weak:true)
== A trickier slip

#plate[
  #table(columns:3,[Boat],[Bird],[Fish],[4],[2],[2])
][Sam’s second table]

This table gives eight. Check the pictures again. Sam counted a fish as a boat this time. The total can be right even when two columns need fixing.

#idea[Two checks][
  Count all the answers. Then match each one to a mark in the right group. Cross it off on your copy as you go.
]

#practice[
+ What should the first table say for Bird?
+ Fix the second table. Which two numbers will you change?
+ Sam has eight choices and a table that adds to seven. Give one way this could happen.
+ Two friends count the same stickers in different orders. Should that change a correct table?
][
+ Two. The first picture and the seventh are birds. Sam put in an extra bird.
+ Change Boat from four to three and Fish from two to three. One sticker moved to the right group.
  #plate[#table(columns:3,[Boat],[Bird],[Fish],[3],[2],[3])][The groups now match all eight pictures.]
+ Sam might have skipped a choice while copying or missed a tally when adding.
+ No. Every sticker goes in the same group either way. Each gets counted once.
]

= Plan a sticker sheet

A new sheet holds twelve stickers. At a party each child will take one. Sam asks all twelve children in advance.

#plate[
  #grid(columns:1,row-gutter:8pt,
    strip(("boat","bird","fish","fish","boat","fish")),
    strip(("bird","fish","boat","fish","boat","fish")))
][Read the top row first. Each picture is one answer.]

Make three tally rows. Check the whole count. Draw a bar chart. Put a title above it and write the numbers below the bars. Can you print a sheet that will suit everyone?

#worked[Begin with the first row][
  Two boats, one bird, three fish. Check by adding. Two and one and three make six. There is still a row to go.
]

#pagebreak(weak:true)
== Make room for everyone

#plate[
  #grid(columns:1,row-gutter:6pt,
    toys("blank",4,size:31pt),toys("blank",4,size:31pt),toys("blank",4,size:31pt))
][Draw a copy of the sheet and fill the spaces.]

Show a friend the sheet. Let them check it with your chart. If a child changes a choice, what else must change?

#practice[
+ What are the three final counts? How do you know they fit the sheet?
+ Draw the chart. Which bar reaches farthest? How much longer is it than the shortest bar?
+ A child changes from fish to bird. Fix the sheet. What does the new chart show?
+ Ask a group of your own a question with three choices. Record each answer. How will you check your chart?
][
+ Four boats, two birds and six fish. Four and two make six. Six and six fill twelve spaces.
  #plate[#grid(columns:1,row-gutter:2pt,
    toys("boat",4,size:26pt),row(("bird","bird","fish","fish"),size:26pt),toys("fish",4,size:26pt))][A sheet for the party]
+ Fish reaches six, four more than Bird at two.
  #plate[#text(font:sans,size:13pt,[Party stickers before the swap])
#v(6pt)
#graph((("Boat",4),("Bird",2),("Fish",6)),unit:30pt)][Number of children]
+ Replace one fish with one bird. Boat still reaches four. Bird reaches three and Fish reaches five. The bars still count twelve.
  #plate[#text(font:sans,size:13pt,[Party stickers after the swap])
#v(6pt)
#graph((("Boat",4),("Bird",3),("Fish",5)),unit:30pt,end:6)][Number of children]
+ For instance, ask five friends to pick apple, pear or peach. Bars of two, one and two count five. Match every vote to a space on a bar.
]
